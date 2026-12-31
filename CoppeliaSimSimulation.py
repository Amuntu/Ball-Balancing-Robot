import math
import threading
import time
from math import pi

import numpy as np
from coppeliasim_zmqremoteapi_client import RemoteAPIClient

from robotKinematics import BallBalancingIK


class Simulation:
    def __init__(self):
        client = RemoteAPIClient()
        self.sim = client.require('sim')
        self.sim.setStepping(False)
        self.r = 0.08
        self.theta = {1:0, 2:0, 3:0}
        self.j_names = {1:'/q1', 2:'/q2', 3:'/q3'}
        self.ball_handle = self.sim.getObject('/ball')
        self.base_handle = self.sim.getObject('/table2_visual')  # A hidden dummy object for resetting the ball position
        try:
            self.platform_handle = self.sim.getObject('/platform')
        except:  # noqa: E722
            self.platform_handle = None 
            
        self.joint = {key: self.sim.getObject(self.j_names[key]) for key in self.j_names}
        self.setMaxTorque()
        v = 100*pi/180
        self.setMaxVelocities({1:v, 2:v, 3:v})
        self.running = True
    
    def getBallPose(self): 
        return self.sim.getObjectPosition(self.ball_handle, self.base_handle)
            
    def getPlatformOrientation(self):
        if self.platform_handle:
            return self.sim.getObjectOrientation(self.platform_handle, self.sim.handle_world)
        return [0, 0, 0]
    
    def setMaxTorque(self, torque={1:1.0, 2:1.0, 3:1.0}):  # noqa: B006
        for key in torque:
            self.sim.setJointTargetForce(self.joint[key], torque[key])
    
    def setMaxVelocities(self, v_max={1:2*pi, 2:2*pi, 3:2*pi}):  # noqa: B006
        for key in v_max:
            self.sim.setObjectFloatParam(self.joint[key], self.sim.jointfloatparam_upper_limit, v_max[key])
    
    def setJointTargetPose(self, pose={1:0.0, 2:0.0, 3:0.0}):  # noqa: B006
        for key in pose:
            self.sim.setJointTargetPosition(self.joint[key], pose[key])
    
    def startSim(self): 
        self.sim.startSimulation()
    
    def stopSim(self): 
        self.running = False
        time.sleep(0.05)
        self.sim.stopSimulation()
    
    def step(self): 
        self.sim.step()

class SlidingModeController:
    def __init__(self, c=3.0, K=5.0, Phi=0.05, max_output_deg=20, alpha=0.6):

        self.c = c  
        self.K = K  
        self.Phi = Phi 
        self.max_output = np.radians(max_output_deg)
        self.alpha = alpha
        # Track previous position to estimate velocity
        self.prev_pos = None
        self.filtered_velocity = 0.0

    def compute(self, current_pos, target_pos, dt=0.03):
        # 1. Estimate velocity (derivative)
        if self.prev_pos is None:
            self.prev_pos = current_pos
            self.filtered_velocity = 0.0
        
        raw_velocity = (current_pos - self.prev_pos) / dt
        
        self.filtered_velocity = (self.alpha * self.filtered_velocity) + ((1.0 - self.alpha) * raw_velocity)
        self.prev_pos = current_pos

        # 2. Calculate errors
        error = current_pos - target_pos
        error_dot = self.filtered_velocity # Target velocity is 0

        # 3. Define the sliding surface (s)
        # s = e_dot + c * e
        s = error_dot + self.c * error

        # 4. Sliding control law with a boundary layer (sat or tanh) to prevent chattering
        # Instead of a harsh sign(s), we use tanh(s / Phi) for smooth motor actions
        u = -self.K * math.tanh(s / self.Phi)

        # 5. Clip to physical motor limits
        output = np.clip(u, -self.max_output, self.max_output)
        return output

    def reset(self):
        self.prev_pos = None
        self.filtered_velocity = 0.0

def coppeliasim_worker_thread():
    sim = Simulation()
    ik = BallBalancingIK()
    
    smc_x = SlidingModeController(c=1.5, K=1, Phi=1, max_output_deg=20)
    smc_y = SlidingModeController(c=1.5, K=1, Phi=1, max_output_deg=20)
    h = 0.03
    l = 0.08

    dt = 1/1000
    #x_min, x_max = -l/2, l/2
    #y_min, y_max = -l/2, l/2
    #speed =  1 # Movement speed in meters/second
    #target_x = x_min
    #target_y = y_min
    #state = 0
    #theta = 0
    #R = l/2
    #angular_speed = np.radians(1800)
    target_x = 0
    target_y = 0
    t = time.time()
    try:
        sim.startSim()
        print("\nSimulation started. Balancing ball...")        
        while True:
            
            #target_x = R*np.cos(theta)
            #target_y = R*np.sin(theta)
            #theta += angular_speed * dt
            #theta %= (2 * np.pi)
            #if state == 0:
            #    target_x += speed * dt
            #    if target_x >= x_max:
            #        target_x = x_max
            #        state = 1
            #elif state == 1:
            #    target_y += speed * dt
            #    if target_y >= y_max:
            #        target_y = y_max
            #        state = 2
            #elif state == 2:
            #    target_x -= speed * dt
            #    if target_x <= x_min:
            #        target_x = x_min
            #        state = 3
            #elif state == 3:
            #    target_y -= speed * dt
            #    if target_y <= y_min:
            #        target_y = y_min
            #        state = 0
                    
            ball_pose = sim.getBallPose()
            dt_ = time.time() - t
            t = time.time()
            if abs(ball_pose[1]) > ik.p or abs(ball_pose[0]) > ik.p or abs(ball_pose[2]) <0.001:
                sim.sim.setObjectPosition(sim.ball_handle, sim.base_handle, [0, 0, 0.01])
                smc_x.reset()
                smc_y.reset()
            current_x, current_y = ball_pose[0], ball_pose[1]
            wx = -smc_x.compute(current_x, target_x, dt=dt_) 
            wy = -smc_y.compute(current_y, target_y, dt=dt_)
            # 5. SOLVE IK & COMMAND MOTORS
            ik_solutions = ik.inverse_position_analysis(h, wx, wy)
            if ik_solutions:
                target_angles = ik_solutions[0]
                angles_dict = {1: target_angles[0], 2: target_angles[1], 3: target_angles[2]}
                sim.setJointTargetPose(angles_dict)
                #print(f"dx = {(target_x[i]-current_x)*1000:.4f}, dy = {(target_y[i]-current_y)*1000:.4f} | wx = {np.degrees(wx):.2f}°, wy = {np.degrees(wy):.2f}°\t {target_angles}")

            sim.step()
            
    except KeyboardInterrupt:
        sim.stopSim()
    except Exception as e:  # noqa: BLE001
        print(f"\nSimulation stopped or failed: {e}")
        try:
            sim.stopSim()
        except:  # noqa: E722, S110
            pass

if __name__ == '__main__':
    sim_thread = threading.Thread(target=coppeliasim_worker_thread, daemon=True)
    sim_thread.start()
    while True:
        time.sleep(1)
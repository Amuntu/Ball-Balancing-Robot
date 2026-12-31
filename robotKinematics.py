import numpy as np


class BallBalancingIK:
    def __init__(self, b=0.04672, p=0.0855, l1=0.0450, l2=0.04672):
        self.b  = b
        self.p  = p
        self.l1 = l1
        self.l2 = l2
    def get_alpha_angles(self):
        """
        Returns the fixed geometric angles for the base and platform joints (in radians).
        """
        x = 0
        alpha_1 = np.radians(0 + x)
        alpha_2 = np.radians(240.0 + x)
        alpha_3 = np.radians(120.0 + x)

        alpha_4 = alpha_1
        alpha_5 = alpha_2
        alpha_6 = alpha_3
        return [alpha_1, alpha_2, alpha_3], [alpha_4, alpha_5, alpha_6]

    def compute_rotation_matrix(self, wx, wy):
        psi_y = np.arcsin(wx)
        sy = np.sin(psi_y)
        cy = np.cos(psi_y)
        
        if np.isclose(np.abs(sy), 1.0):
            raise ValueError("Singularity encountered: sy is +/- 1.")
            
        wz = np.sqrt(1.0 - wx**2 - wy**2)
        psi_x = np.arctan2(-wy, wz)
        sx = np.sin(psi_x)
        cx = np.cos(psi_x)
        
        psi_z = np.arctan2(-sx * sy, cx + cy)
        sz = np.sin(psi_z)
        cz = np.cos(psi_z)
        
        R = np.zeros((3, 3))
        R[0, 0] = cy * cz
        R[0, 1] = sx * sy * cz + cx * sz
        R[0, 2] = sx * sz - cx * sy * cz
        R[1, 0] = -cy * sz
        R[1, 1] = cx * cz - sx * sy * sz
        R[1, 2] = sx * cz + cx * sy * sz
        R[2, 0] = sy
        R[2, 1] = -sx * cy
        R[2, 2] = cx * cy
        return R

    def inverse_position_analysis(self, O7z, wx, wy):
        alpha_base, alpha_plat = self.get_alpha_angles()
        R = self.compute_rotation_matrix(wx, wy)
        
        uy = R[1, 0]
        vx = R[0, 1]
        if not np.isclose(uy, vx, atol=1e-5):
            print(f"Warning: constraint uy == vx violated (uy={uy}, vx={vx}). Check workspace inputs.")
            
        ux = R[0, 0]
        uy = R[1, 0]
        vy = R[1, 1]
        O7y = -uy * self.p
        O7x = self.p * (ux - vy) / 2
        O7 = np.array([O7x, O7y, O7z])
        
        O7j_list = []
        for idx in range(3):
            a_j = alpha_plat[idx]
            plat_vec = np.array([self.p * np.cos(a_j), self.p * np.sin(a_j), 0.0])
            O7j = O7 + R.dot(plat_vec)
            O7j_list.append(O7j)
            
        limb_thetas = []
        for i in range(3):
            a_1i = alpha_base[i]
            O7jx = O7j_list[i][0]
            O7jz = O7j_list[i][2]
            
            Ai = 2 * self.l1 * np.cos(a_1i) * (-O7jx + self.b * np.cos(a_1i))
            Bi = 2 * self.l1 * O7jz * (np.cos(a_1i)**2)
            Ci = (O7jx**2) - 2 * self.b * O7jx * np.cos(a_1i) + (np.cos(a_1i)**2) * (self.b**2 + self.l1**2 - self.l2**2 + O7jz**2)
            
            if np.isclose(Ai, Ci):
                continue
            discriminant = Ai**2 + Bi**2 - Ci**2
            if discriminant < 0:
                return []
                
            sqrt_disc = np.sqrt(discriminant)
            theta_i_pos = 2 * np.arctan2(-Bi + sqrt_disc, Ci - Ai)
            theta_i_neg = 2 * np.arctan2(-Bi - sqrt_disc, Ci - Ai)
            limb_thetas.append([theta_i_pos, theta_i_neg])
            
        solutions = []
        if len(limb_thetas) == 3:
            for t1 in limb_thetas[0]:
                for t2 in limb_thetas[1]:
                    for t3 in limb_thetas[2]:
                        solutions.append((t1, t2, t3))
        return solutions
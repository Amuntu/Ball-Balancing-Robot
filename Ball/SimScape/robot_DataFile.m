% Simscape(TM) Multibody(TM) version: 7.7

% This is a model data file derived from a Simscape Multibody Import XML file using the smimport function.
% The data in this file sets the block parameter values in an imported Simscape Multibody model.
% For more information on this file, see the smimport function help page in the Simscape Multibody documentation.
% You can modify numerical values, but avoid any other changes to this file.
% Do not add code to this file. Do not edit the physical units shown in comments.

%%%VariableName:smiData


%============= RigidTransform =============%

%Initialize the RigidTransform structure array by filling in null values.
smiData.RigidTransform(254).translation = [0.0 0.0 0.0];
smiData.RigidTransform(254).angle = 0.0;
smiData.RigidTransform(254).axis = [0.0 0.0 0.0];
smiData.RigidTransform(254).ID = "";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(1).translation = [0 0 1.2500000000000011];  % mm
smiData.RigidTransform(1).angle = 0;  % rad
smiData.RigidTransform(1).axis = [0 0 0];
smiData.RigidTransform(1).ID = "B[top_panel-1:-:BallJoint_2_Link2_sticker_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [-85.499999999999872 -9.9475983006414026e-14 6];  % mm
smiData.RigidTransform(2).angle = 2.0943951023932557;  % rad
smiData.RigidTransform(2).axis = [0 0 1];
smiData.RigidTransform(2).ID = "F[top_panel-1:-:BallJoint_2_Link2_sticker_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [-41.042468245266534 -73.587640268843899 1.2500000000000011];  % mm
smiData.RigidTransform(3).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(3).axis = [1 0 0];
smiData.RigidTransform(3).ID = "B[ring-1:-:BallJoint_2_Link2_sticker_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-1.2499999999971387 1.2500000000099778 3.5];  % mm
smiData.RigidTransform(4).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(4).axis = [0.49999999999997397 0.8660254037844537 0];
smiData.RigidTransform(4).ID = "F[ring-1:-:BallJoint_2_Link2_sticker_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [1.2499999999999998 1.2500000000000151 5.7500000000000053];  % mm
smiData.RigidTransform(5).angle = 0;  % rad
smiData.RigidTransform(5).axis = [0 0 0];
smiData.RigidTransform(5).ID = "B[BallJoint_2_Link2_sticker_upper-2:-:uni_ball_outter-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [18.250000000000085 1.2499999999999512 -1.2500000000001741];  % mm
smiData.RigidTransform(6).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(6).axis = [-6.0677823524655581e-16 1 -1.6421002542292905e-15];
smiData.RigidTransform(6).ID = "F[BallJoint_2_Link2_sticker_upper-2:-:uni_ball_outter-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [0 0 1.2500000000000011];  % mm
smiData.RigidTransform(7).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(7).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(7).ID = "B[top_panel-1:-:BallJoint_2_Link2_sticker_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [-1.4210854715202004e-14 -85.500000000000256 6];  % mm
smiData.RigidTransform(8).angle = 3.1415926535897523;  % rad
smiData.RigidTransform(8).axis = [-0.70710678118654757 -2.029745519490682e-14 -0.70710678118654757];
smiData.RigidTransform(8).ID = "F[top_panel-1:-:BallJoint_2_Link2_sticker_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [86.75 -1.2499999999999998 1.2500000000000011];  % mm
smiData.RigidTransform(9).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(9).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(9).ID = "B[ring-1:-:BallJoint_2_Link2_sticker_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [1.2499999999949845 1.2499999999998157 3.5000000000000147];  % mm
smiData.RigidTransform(10).angle = 2.094395102393229;  % rad
smiData.RigidTransform(10).axis = [-0.57735026918960364 -0.57735026918963683 0.57735026918963683];
smiData.RigidTransform(10).ID = "F[ring-1:-:BallJoint_2_Link2_sticker_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(11).translation = [-0.99999999999999634 -1.2500000000000151 5.7500000000000053];  % mm
smiData.RigidTransform(11).angle = 0;  % rad
smiData.RigidTransform(11).axis = [0 0 0];
smiData.RigidTransform(11).ID = "B[BallJoint_2_Link2_sticker_upper-3:-:uni_ball_outter-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(12).translation = [6.7500000000000018 0.99999999999993028 -1.2500000000000107];  % mm
smiData.RigidTransform(12).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(12).axis = [0.57735026918962606 -0.57735026918962529 -0.57735026918962606];
smiData.RigidTransform(12).ID = "F[BallJoint_2_Link2_sticker_upper-3:-:uni_ball_outter-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(13).translation = [0 0 1.2500000000000011];  % mm
smiData.RigidTransform(13).angle = 0;  % rad
smiData.RigidTransform(13).axis = [0 0 0];
smiData.RigidTransform(13).ID = "B[top_panel-1:-:BallJoint_2_Link2_sticker_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(14).translation = [-4.9737991503207013e-12 -85.499999999996959 -5.9999999999999964];  % mm
smiData.RigidTransform(14).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(14).axis = [-1 2.8579492161420518e-32 -2.0586268759132129e-16];
smiData.RigidTransform(14).ID = "F[top_panel-1:-:BallJoint_2_Link2_sticker_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(15).translation = [-44.457531754733395 74.502703778295057 1.2500000000000011];  % mm
smiData.RigidTransform(15).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(15).axis = [1 0 0];
smiData.RigidTransform(15).ID = "B[ring-1:-:BallJoint_2_Link2_sticker_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(16).translation = [1.2500000000051639 1.2500000000000633 -3.4999999999999725];  % mm
smiData.RigidTransform(16).angle = 2.6179938779915539;  % rad
smiData.RigidTransform(16).axis = [2.4306152111644119e-16 8.366719580627189e-17 -1];
smiData.RigidTransform(16).ID = "F[ring-1:-:BallJoint_2_Link2_sticker_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(17).translation = [-10.199999999999994 37.799999999999997 0];  % mm
smiData.RigidTransform(17).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(17).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(17).ID = "B[MG995 Assembly-1:-:Link2 v9-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(18).translation = [2.2828960943854781e-14 8.8817841970012523e-15 8.5799999999999397];  % mm
smiData.RigidTransform(18).angle = 1.5176451178989566e-15;  % rad
smiData.RigidTransform(18).axis = [-0.29275046971566715 -0.95618887385351659 2.1241320900547149e-16];
smiData.RigidTransform(18).ID = "F[MG995 Assembly-1:-:Link2 v9-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(19).translation = [-24.250000000000007 30.300000000000001 -4.9999999999999938];  % mm
smiData.RigidTransform(19).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(19).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(19).ID = "B[MG995 Assembly-1:-:servo_fixer_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(20).translation = [-3.949999999999894 4.9999999999999893 3.9999999999997558];  % mm
smiData.RigidTransform(20).angle = 1.5700924586837749e-16;  % rad
smiData.RigidTransform(20).axis = [0.99998466532893471 -0.005537969571828635 -4.3474954621389685e-19];
smiData.RigidTransform(20).ID = "F[MG995 Assembly-1:-:servo_fixer_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(21).translation = [-24.250000000000007 30.300000000000001 -4.9999999999999938];  % mm
smiData.RigidTransform(21).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(21).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(21).ID = "B[MG995 Assembly-1:-:servo_fixer-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(22).translation = [-3.9499999999999034 5.0000000000000338 -2.3000000000002432];  % mm
smiData.RigidTransform(22).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(22).axis = [-7.8504622934188758e-17 -7.8504622934188758e-17 -1];
smiData.RigidTransform(22).ID = "F[MG995 Assembly-1:-:servo_fixer-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(23).translation = [24.250000000000004 30.300000000000001 -4.9999999999999938];  % mm
smiData.RigidTransform(23).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(23).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(23).ID = "B[MG995 Assembly-1:-:servo_fixer-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(24).translation = [-3.9499999999998767 5.0000000000000053 6.2999999999999909];  % mm
smiData.RigidTransform(24).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(24).axis = [-1 8.1852022636457421e-34 -9.3199458602562133e-18];
smiData.RigidTransform(24).ID = "F[MG995 Assembly-1:-:servo_fixer-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(25).translation = [-10.200000000000001 42.380000000000003 0];  % mm
smiData.RigidTransform(25).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(25).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(25).ID = "B[MG995 Assembly-1:-:Servo_MG995_Star_horn-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(26).translation = [-2.4868995751603507e-14 7.0743411129114975e-13 3.0000000000000817];  % mm
smiData.RigidTransform(26).angle = 2.110154030260182e-15;  % rad
smiData.RigidTransform(26).axis = [0.76294010181285343 0.64646918027528044 5.2038219683170237e-16];
smiData.RigidTransform(26).ID = "F[MG995 Assembly-1:-:Servo_MG995_Star_horn-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(27).translation = [-10.200000000000001 37.800000000000004 0];  % mm
smiData.RigidTransform(27).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(27).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(27).ID = "B[MG995 Assembly-2:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(28).translation = [-2.8386182293616002e-12 -8.1179507560591446e-12 8.5800000000001742];  % mm
smiData.RigidTransform(28).angle = 3.4205861483291632e-15;  % rad
smiData.RigidTransform(28).axis = [0.046249759620453877 -0.99892990731835152 -7.9015998540851064e-17];
smiData.RigidTransform(28).ID = "F[MG995 Assembly-2:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(29).translation = [-10.200000000000008 42.380000000000017 0];  % mm
smiData.RigidTransform(29).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(29).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(29).ID = "B[MG995 Assembly-2:-:Servo_MG995_Star_horn-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(30).translation = [8.4350304518920893e-12 -8.9306340100847592e-13 2.9999999999998708];  % mm
smiData.RigidTransform(30).angle = 3.1440316069229084e-15;  % rad
smiData.RigidTransform(30).axis = [0.9966328831460981 0.08199326943046012 1.2846071175381612e-16];
smiData.RigidTransform(30).ID = "F[MG995 Assembly-2:-:Servo_MG995_Star_horn-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(31).translation = [-10.199999999999994 42.380000000000003 0];  % mm
smiData.RigidTransform(31).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(31).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(31).ID = "B[MG995 Assembly-3:-:Servo_MG995_Star_horn-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(32).translation = [1.1546319456101628e-14 7.4695805096780532e-13 2.9999999999944569];  % mm
smiData.RigidTransform(32).angle = 2.9667321830339973e-15;  % rad
smiData.RigidTransform(32).axis = [0.54891452297890508 -0.83587848785744034 -6.8060669508990059e-16];
smiData.RigidTransform(32).ID = "F[MG995 Assembly-3:-:Servo_MG995_Star_horn-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(33).translation = [43.750000000000014 7.2499999999999929 1.9999999999999987];  % mm
smiData.RigidTransform(33).angle = 0;  % rad
smiData.RigidTransform(33).axis = [0 0 0];
smiData.RigidTransform(33).ID = "B[Link_2-8:-:BallJoint_2_Link2_sticker_horiz-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(34).translation = [-1.2499999999999818 7.3274719625260332e-15 -1.9999999999999987];  % mm
smiData.RigidTransform(34).angle = 3.1415926535897922;  % rad
smiData.RigidTransform(34).axis = [1 1.3877787807814457e-16 3.3306690738754696e-16];
smiData.RigidTransform(34).ID = "F[Link_2-8:-:BallJoint_2_Link2_sticker_horiz-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(35).translation = [0 0 2.0000000000000018];  % mm
smiData.RigidTransform(35).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(35).axis = [1 0 0];
smiData.RigidTransform(35).ID = "B[Link_2-8:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(36).translation = [44.999999999998352 -9.7770680440589786e-12 -10.900000000009118];  % mm
smiData.RigidTransform(36).angle = 9.2263808474350236e-16;  % rad
smiData.RigidTransform(36).axis = [0.43294640324040784 -0.9014196647073961 -1.8003732267685204e-16];
smiData.RigidTransform(36).ID = "F[Link_2-8:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(37).translation = [0 0 2.0000000000000018];  % mm
smiData.RigidTransform(37).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(37).axis = [1 0 0];
smiData.RigidTransform(37).ID = "B[Link_2-8:-:hex nut style 1_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(38).translation = [5.4134474680722633e-12 -4.2774672692758031e-12 -6.3999999999999959];  % mm
smiData.RigidTransform(38).angle = 8.4725457565815767e-16;  % rad
smiData.RigidTransform(38).axis = [-0.96214931485974142 -0.27252283558434165 1.110783196594102e-16];
smiData.RigidTransform(38).ID = "F[Link_2-8:-:hex nut style 1_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(39).translation = [54.020066914544337 -5.6111453030353031 1.9999999999999982];  % mm
smiData.RigidTransform(39).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(39).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(39).ID = "B[Link_2-8:-:BallJoint_2_Link2_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(40).translation = [-1.9999999999999849 1.5099033134902129e-14 5.6111453030352703];  % mm
smiData.RigidTransform(40).angle = 2.0943951023931962;  % rad
smiData.RigidTransform(40).axis = [-0.57735026918962606 -0.57735026918962529 -0.57735026918962606];
smiData.RigidTransform(40).ID = "F[Link_2-8:-:BallJoint_2_Link2_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(41).translation = [0 0 -2.0000000000000018];  % mm
smiData.RigidTransform(41).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(41).axis = [1 0 0];
smiData.RigidTransform(41).ID = "B[Link_2-8:-:BallJoint_2_Link2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(42).translation = [-45.000000000000021 2.3092638912203256e-14 1.0000000000000071];  % mm
smiData.RigidTransform(42).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(42).axis = [-1 -8.3266726846886728e-17 -1.3877787807814454e-17];
smiData.RigidTransform(42).ID = "F[Link_2-8:-:BallJoint_2_Link2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(43).translation = [0 0 2.0000000000000018];  % mm
smiData.RigidTransform(43).angle = 0;  % rad
smiData.RigidTransform(43).axis = [0 0 0];
smiData.RigidTransform(43).ID = "B[Link_2-8:-:BallJoint_2_Link2-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(44).translation = [-45.000000000000014 1.7763568394002505e-15 0.99999999999999289];  % mm
smiData.RigidTransform(44).angle = 3.1415926535897922;  % rad
smiData.RigidTransform(44).axis = [1 -8.3266726846886728e-17 2.2204460492503126e-16];
smiData.RigidTransform(44).ID = "F[Link_2-8:-:BallJoint_2_Link2-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(45).translation = [0 0 2.0000000000000018];  % mm
smiData.RigidTransform(45).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(45).axis = [1 0 0];
smiData.RigidTransform(45).ID = "B[Link_2-8:-:flat head screw_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(46).translation = [1.7000000000000197 1.0047518372857667e-12 6.8278091968190948e-12];  % mm
smiData.RigidTransform(46).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(46).axis = [0.57735026918962595 0.57735026918962584 0.57735026918962551];
smiData.RigidTransform(46).ID = "F[Link_2-8:-:flat head screw_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(47).translation = [-1.2500000000000047 2.500000000000016 3.75];  % mm
smiData.RigidTransform(47).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(47).axis = [1 0 0];
smiData.RigidTransform(47).ID = "B[BallJoint_2_Link2_sticker_horiz-10:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(48).translation = [43.749999999999993 4.7499999999999378 -3.7499999999999929];  % mm
smiData.RigidTransform(48).angle = 1.6364024549834961e-15;  % rad
smiData.RigidTransform(48).axis = [0.94983494417386161 -0.30530408919874125 -0.067845353155275831];
smiData.RigidTransform(48).ID = "F[BallJoint_2_Link2_sticker_horiz-10:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(49).translation = [45 0 1.9999999999999991];  % mm
smiData.RigidTransform(49).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(49).axis = [1 0 0];
smiData.RigidTransform(49).ID = "B[Link2 v9-9:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(50).translation = [-1.0658141036401503e-14 -1.7763568394002505e-15 -10.90000000000064];  % mm
smiData.RigidTransform(50).angle = 2.5522994224766161e-16;  % rad
smiData.RigidTransform(50).axis = [-0.33800468488305663 -0.94114442727835645 4.0595754865494541e-17];
smiData.RigidTransform(50).ID = "F[Link2 v9-9:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(51).translation = [0 0 1.9999999999999991];  % mm
smiData.RigidTransform(51).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(51).axis = [1 0 0];
smiData.RigidTransform(51).ID = "B[Link_2-9:-:hex nut style 1_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(52).translation = [-3.9551151965175612e-15 1.7763568394002505e-14 -6.3999999999999986];  % mm
smiData.RigidTransform(52).angle = 1.3144572777610262e-16;  % rad
smiData.RigidTransform(52).axis = [0.2602698724520488 -0.96553590999703076 -1.6516149657949047e-17];
smiData.RigidTransform(52).ID = "F[Link_2-9:-:hex nut style 1_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(53).translation = [-3.7500000000000004 0 -1.2500000000000151];  % mm
smiData.RigidTransform(53).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(53).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(53).ID = "B[BallJoint_2_Link2_upper-2:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(54).translation = [54.020066914544316 1.2500000000000382 3.7500000000000071];  % mm
smiData.RigidTransform(54).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(54).axis = [-0.57735026918962529 -0.57735026918962595 0.57735026918962606];
smiData.RigidTransform(54).ID = "F[BallJoint_2_Link2_upper-2:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(55).translation = [1.2500000000000047 1.2500000000000011 0.99999999999999956];  % mm
smiData.RigidTransform(55).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(55).axis = [0.57735026918962584 -0.57735026918962573 0.57735026918962573];
smiData.RigidTransform(55).ID = "B[BallJoint_2_Link2-3:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(56).translation = [46.25 1.2499999999999885 -2];  % mm
smiData.RigidTransform(56).angle = 2.094395102393197;  % rad
smiData.RigidTransform(56).axis = [0.57735026918962618 -0.57735026918962573 0.57735026918962551];
smiData.RigidTransform(56).ID = "F[BallJoint_2_Link2-3:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(57).translation = [1.2500000000000011 -1.2500000000000011 1];  % mm
smiData.RigidTransform(57).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(57).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(57).ID = "B[BallJoint_2_Link2-4:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(58).translation = [46.25 1.2499999999999796 2];  % mm
smiData.RigidTransform(58).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(58).axis = [0.57735026918962551 0.57735026918962606 -0.57735026918962562];
smiData.RigidTransform(58).ID = "F[BallJoint_2_Link2-4:-:Link_2-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(59).translation = [0 0 1.9999999999999991];  % mm
smiData.RigidTransform(59).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(59).axis = [1 0 0];
smiData.RigidTransform(59).ID = "B[Link_2-9:-:flat head screw_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(60).translation = [1.6999999999999993 -2.886579864025407e-15 1.7315765232084788e-14];  % mm
smiData.RigidTransform(60).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(60).axis = [0.57735026918962584 0.57735026918962562 0.57735026918962584];
smiData.RigidTransform(60).ID = "F[Link_2-9:-:flat head screw_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(61).translation = [11.270066914544325 -3.7500000000000036 -0.99999999999999478];  % mm
smiData.RigidTransform(61).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(61).axis = [1 0 0];
smiData.RigidTransform(61).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(62).translation = [11.270066914544332 11.000000000000036 3.9999999999999938];  % mm
smiData.RigidTransform(62).angle = 1.3736206050129617e-15;  % rad
smiData.RigidTransform(62).axis = [-0.86886418791073761 -0.49505052567007174 2.9541886442403908e-16];
smiData.RigidTransform(62).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(63).translation = [-1.2500000000000011 -1.2500000000000011 1.0000000000000078];  % mm
smiData.RigidTransform(63).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(63).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(63).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(64).translation = [-1.2500000000000053 2.5000000000000053 1.9999999999999827];  % mm
smiData.RigidTransform(64).angle = 2.0943951023931948;  % rad
smiData.RigidTransform(64).axis = [-0.57735026918962573 0.57735026918962551 -0.57735026918962606];
smiData.RigidTransform(64).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(65).translation = [-1.2500000000000047 -7.2500000000000062 1.0000000000000009];  % mm
smiData.RigidTransform(65).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(65).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(65).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(66).translation = [-1.2500000000000075 -7.5495165674510645e-15 2.0000000000000031];  % mm
smiData.RigidTransform(66).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(66).axis = [9.4205547521026475e-16 1 3.9252311467094368e-16];
smiData.RigidTransform(66).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(67).translation = [7.2499999999999991 -1.2500000000000011 1.0000000000000073];  % mm
smiData.RigidTransform(67).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(67).axis = [-0.57735026918962584 -0.57735026918962573 -0.57735026918962573];
smiData.RigidTransform(67).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(68).translation = [-1.2500000000000007 2.5000000000000098 2.0000000000000111];  % mm
smiData.RigidTransform(68).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(68).axis = [3.3364464747030218e-16 1 2.3551386880256624e-16];
smiData.RigidTransform(68).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(69).translation = [-7.2500000000000062 -1.2500000000000011 1.0000000000000082];  % mm
smiData.RigidTransform(69).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(69).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(69).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(70).translation = [-1.2499999999999929 -1.0658141036401503e-14 1.9999999999999711];  % mm
smiData.RigidTransform(70).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(70).axis = [4.5140158187158533e-16 1 9.4205547521026495e-16];
smiData.RigidTransform(70).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(71).translation = [-1.2499999999999976 2.5000000000000022 3.7499999999999996];  % mm
smiData.RigidTransform(71).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(71).axis = [-0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(71).ID = "B[BallJoint_2_Link2_sticker_horiz-6:-:BallJoint_2_Link2-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(72).translation = [-1.2499999999999947 -1.2500000000000138 -0.75];  % mm
smiData.RigidTransform(72).angle = 2.0943951023931962;  % rad
smiData.RigidTransform(72).axis = [0.57735026918962551 -0.57735026918962595 -0.57735026918962606];
smiData.RigidTransform(72).ID = "F[BallJoint_2_Link2_sticker_horiz-6:-:BallJoint_2_Link2-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(73).translation = [-1.2500000000000011 -7.2500000000000062 0.99999999999999956];  % mm
smiData.RigidTransform(73).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(73).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(73).ID = "B[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(74).translation = [-1.2500000000000362 -2.6645352591003757e-15 2.0000000000000027];  % mm
smiData.RigidTransform(74).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(74).axis = [-1 -6.7557670181589334e-16 6.9197421022086272e-16];
smiData.RigidTransform(74).ID = "F[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(75).translation = [7.2499999999999929 -1.2500000000000151 0.99999999999999956];  % mm
smiData.RigidTransform(75).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(75).axis = [-0.57735026918962584 -0.57735026918962573 -0.57735026918962573];
smiData.RigidTransform(75).ID = "B[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(76).translation = [-1.2500000000000344 2.4999999999999947 2];  % mm
smiData.RigidTransform(76).angle = 1.5707963267948963;  % rad
smiData.RigidTransform(76).axis = [-7.8013969040850082e-16 1 5.7406505520625536e-16];
smiData.RigidTransform(76).ID = "F[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(77).translation = [-7.2499999999999991 -1.2500000000000151 0.99999999999999956];  % mm
smiData.RigidTransform(77).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(77).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(77).ID = "B[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(78).translation = [-1.2500000000000073 1.7763568394002505e-15 2.0000000000000018];  % mm
smiData.RigidTransform(78).angle = 1.5707963267948966;  % rad
smiData.RigidTransform(78).axis = [-9.5186855307703863e-16 1 9.0525643320986407e-16];
smiData.RigidTransform(78).ID = "F[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(79).translation = [-3.9999999999999982 -13.999999999999998 4];  % mm
smiData.RigidTransform(79).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(79).axis = [0.57735026918962584 -0.57735026918962573 0.57735026918962573];
smiData.RigidTransform(79).ID = "B[servo_fixer-2:-:Base_upper_lower-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(80).translation = [24.306437978061901 -17.466902177310679 -3.5527136788005009e-15];  % mm
smiData.RigidTransform(80).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(80).axis = [1 -1.2286372313840874e-32 -2.023249329793676e-16];
smiData.RigidTransform(80).ID = "F[servo_fixer-2:-:Base_upper_lower-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(81).translation = [11.270066914544318 -3.7499999999999893 -0.99999999999999956];  % mm
smiData.RigidTransform(81).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(81).axis = [1 0 0];
smiData.RigidTransform(81).ID = "B[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(82).translation = [11.27006691454433 10.999999999999936 3.9999999999999964];  % mm
smiData.RigidTransform(82).angle = 1.2412670766236366e-16;  % rad
smiData.RigidTransform(82).axis = [-0.89442719099991608 -0.44721359549995754 2.4825341532472711e-17];
smiData.RigidTransform(82).ID = "F[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(83).translation = [-1.2500000000000047 2.5000000000000022 3.7499999999999982];  % mm
smiData.RigidTransform(83).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(83).axis = [-0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(83).ID = "B[BallJoint_2_Link2_sticker_horiz-11:-:BallJoint_2_Link2-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(84).translation = [-1.2500000000000089 -1.2499999999999962 -0.75000000000000988];  % mm
smiData.RigidTransform(84).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(84).axis = [0.57735026918962606 -0.57735026918962551 -0.57735026918962584];
smiData.RigidTransform(84).ID = "F[BallJoint_2_Link2_sticker_horiz-11:-:BallJoint_2_Link2-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(85).translation = [-1.250000000000008 -7.2500000000000062 0.99999999999999911];  % mm
smiData.RigidTransform(85).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(85).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(85).ID = "B[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-12]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(86).translation = [-1.2500000000000004 -1.4543921622589551e-14 1.9999999999999951];  % mm
smiData.RigidTransform(86).angle = 1.5707963267948961;  % rad
smiData.RigidTransform(86).axis = [-1 -0 -6.8691545067415171e-16];
smiData.RigidTransform(86).ID = "F[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-12]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(87).translation = [7.2499999999999929 -1.2500000000000011 1.0000000000000022];  % mm
smiData.RigidTransform(87).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(87).axis = [-0.57735026918962562 -0.57735026918962573 -0.57735026918962573];
smiData.RigidTransform(87).ID = "B[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-13]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(88).translation = [-1.2499999999999956 2.4999999999999947 1.9999999999999851];  % mm
smiData.RigidTransform(88).angle = 1.5707963267948963;  % rad
smiData.RigidTransform(88).axis = [-0 1 -6.0841082773996292e-16];
smiData.RigidTransform(88).ID = "F[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-13]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(89).translation = [-7.2499999999999964 -1.2500000000000011 1.0000000000000004];  % mm
smiData.RigidTransform(89).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(89).axis = [-0.57735026918962584 -0.57735026918962573 -0.57735026918962573];
smiData.RigidTransform(89).ID = "B[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-14]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(90).translation = [-1.2499999999999867 -2.2204460492503131e-16 1.9999999999999774];  % mm
smiData.RigidTransform(90).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(90).axis = [-0 1 6.8691545067415152e-16];
smiData.RigidTransform(90).ID = "F[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-14]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(91).translation = [11.270066914544318 -3.7499999999999893 -1.0000000000000027];  % mm
smiData.RigidTransform(91).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(91).axis = [-1 -0 -0];
smiData.RigidTransform(91).ID = "B[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-15]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(92).translation = [11.270066914544307 10.999999999999993 4.0000000000000089];  % mm
smiData.RigidTransform(92).angle = 7.3013519885455922e-16;  % rad
smiData.RigidTransform(92).axis = [0.98837169765061716 0.1520571842539416 5.4865650780978618e-17];
smiData.RigidTransform(92).ID = "F[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-15]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(93).translation = [0 0 2.0000000000000018];  % mm
smiData.RigidTransform(93).angle = 1.063288790138932e-16;  % rad
smiData.RigidTransform(93).axis = [-0 -1 0];
smiData.RigidTransform(93).ID = "B[Link2 v9-8:-:hex nut style 1_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(94).translation = [15.094135894553553 42.393007225207533 -2.3999999999999986];  % mm
smiData.RigidTransform(94).angle = 4.0029660424867215e-16;  % rad
smiData.RigidTransform(94).axis = [-0.93289614633924323 0.36014549857715739 -6.7245495851512478e-17];
smiData.RigidTransform(94).ID = "F[Link2 v9-8:-:hex nut style 1_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(95).translation = [0 0 4.9999999999999973];  % mm
smiData.RigidTransform(95).angle = 0;  % rad
smiData.RigidTransform(95).axis = [0 0 0];
smiData.RigidTransform(95).ID = "B[Servo_MG995_Star_horn-7:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(96).translation = [6.3016258877723885e-13 -3.6304292905242619e-13 2.0000000000000284];  % mm
smiData.RigidTransform(96).angle = 3.1415926535897918;  % rad
smiData.RigidTransform(96).axis = [-0.50000000000000555 0.86602540378443549 6.6613381477509392e-16];
smiData.RigidTransform(96).ID = "F[Servo_MG995_Star_horn-7:-:Link2 v9-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(97).translation = [45.000000000000007 0 1.9999999999999827];  % mm
smiData.RigidTransform(97).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(97).axis = [1 0 5.31644395069466e-17];
smiData.RigidTransform(97).ID = "B[Link2 v9-8:-:instrument ball bearing_68_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(98).translation = [-2.4999999999999947 -2.461142400989047e-12 1.6640910871501546e-11];  % mm
smiData.RigidTransform(98).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(98).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962562];
smiData.RigidTransform(98).ID = "F[Link2 v9-8:-:instrument ball bearing_68_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(99).translation = [45 0 1.9999999999999991];  % mm
smiData.RigidTransform(99).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(99).axis = [1 0 0];
smiData.RigidTransform(99).ID = "B[Link2 v9-9:-:hex nut style 1_am-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(100).translation = [-1.0532680368157027e-14 1.1546319456101628e-14 -2.3999999999999995];  % mm
smiData.RigidTransform(100).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(100).axis = [-1 2.2579037341348638e-36 -1.4235248610221262e-17];
smiData.RigidTransform(100).ID = "F[Link2 v9-9:-:hex nut style 1_am-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(101).translation = [45 0 1.9999999999999991];  % mm
smiData.RigidTransform(101).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(101).axis = [1 0 0];
smiData.RigidTransform(101).ID = "B[Link2 v9-9:-:hex nut style 1_am-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(102).translation = [4.402389789748692e-15 -5.3290705182007514e-15 -6.3999999999999986];  % mm
smiData.RigidTransform(102).angle = 3.2587410087813156e-17;  % rad
smiData.RigidTransform(102).axis = [-0.5144637275709546 0.85751214161304956 -7.1881128769686363e-18];
smiData.RigidTransform(102).ID = "F[Link2 v9-9:-:hex nut style 1_am-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(103).translation = [9.0932667397365403 5.2500000000001021 3.0000000000000009];  % mm
smiData.RigidTransform(103).angle = 0;  % rad
smiData.RigidTransform(103).axis = [0 0 0];
smiData.RigidTransform(103).ID = "B[Servo_MG995_Star_horn-8:-:Link2 v9-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(104).translation = [-9.0932667397359594 -5.2500000000003766 3.9999999999999982];  % mm
smiData.RigidTransform(104).angle = 3.1415926535897918;  % rad
smiData.RigidTransform(104).axis = [-0.50000000000000544 0.86602540378443549 4.4755865680201623e-16];
smiData.RigidTransform(104).ID = "F[Servo_MG995_Star_horn-8:-:Link2 v9-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(105).translation = [45 0 1.9999999999999991];  % mm
smiData.RigidTransform(105).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(105).axis = [1 0 0];
smiData.RigidTransform(105).ID = "B[Link2 v9-9:-:instrument ball bearing_68_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(106).translation = [-2.4999999999999991 4.4408920985006262e-15 3.1432442537213632e-15];  % mm
smiData.RigidTransform(106).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(106).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(106).ID = "F[Link2 v9-9:-:instrument ball bearing_68_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(107).translation = [-1.2500000000000011 0 1.2500000000000011];  % mm
smiData.RigidTransform(107).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(107).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(107).ID = "B[BallJoint_2_Link2_upper-1:-:BallJoint_2_Link2_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(108).translation = [1.2500000000000069 1.0880185641326534e-14 -3.2499999999999969];  % mm
smiData.RigidTransform(108).angle = 2.0943951023931966;  % rad
smiData.RigidTransform(108).axis = [-0.5773502691896254 -0.57735026918962595 -0.57735026918962595];
smiData.RigidTransform(108).ID = "F[BallJoint_2_Link2_upper-1:-:BallJoint_2_Link2_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(109).translation = [-1.2499999999999925 16 -1.2500000000000011];  % mm
smiData.RigidTransform(109).angle = 0;  % rad
smiData.RigidTransform(109).axis = [0 0 0];
smiData.RigidTransform(109).ID = "B[uni_ball_inner-1:-:BallJoint_2_Link2_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(110).translation = [1.250000000000008 9.7699626167013776e-15 -0.74999999999999467];  % mm
smiData.RigidTransform(110).angle = 2.0943951023931962;  % rad
smiData.RigidTransform(110).axis = [-0.57735026918962595 -0.57735026918962562 0.57735026918962573];
smiData.RigidTransform(110).ID = "F[uni_ball_inner-1:-:BallJoint_2_Link2_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(111).translation = [1.2499999999999871 2.4999999999999996 2.9999999999999956];  % mm
smiData.RigidTransform(111).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(111).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(111).ID = "B[BallJoint_2_Link2_sticker-2:-:BallJoint_2_Link2_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(112).translation = [1.2500000000000018 6.2500000000000071 1.2500000000000142];  % mm
smiData.RigidTransform(112).angle = 1.9397156336316169e-15;  % rad
smiData.RigidTransform(112).axis = [-0.4865092359773211 -0.45789104562571398 0.74407294914178523];
smiData.RigidTransform(112).ID = "F[BallJoint_2_Link2_sticker-2:-:BallJoint_2_Link2_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(113).translation = [-1.0000000000000009 2.4999999999999996 2.9999999999999956];  % mm
smiData.RigidTransform(113).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(113).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(113).ID = "B[BallJoint_2_Link2_sticker-2:-:uni_ball_inner-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(114).translation = [1.2500000000000036 12.25 0.99999999999999822];  % mm
smiData.RigidTransform(114).angle = 2.0943951023931962;  % rad
smiData.RigidTransform(114).axis = [-0.57735026918962629 0.57735026918962562 -0.57735026918962551];
smiData.RigidTransform(114).ID = "F[BallJoint_2_Link2_sticker-2:-:uni_ball_inner-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(115).translation = [1.2500000000000011 2.4999999999999982 3.0000000000000027];  % mm
smiData.RigidTransform(115).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(115).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(115).ID = "B[BallJoint_2_Link2_sticker-3:-:BallJoint_2_Link2_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(116).translation = [1.2499999999999907 6.2499999999999982 1.2500000000000053];  % mm
smiData.RigidTransform(116).angle = 1.5891127534195122e-15;  % rad
smiData.RigidTransform(116).axis = [-0.087330416158020965 0.99556674420143909 -0.034932166463208389];
smiData.RigidTransform(116).ID = "F[BallJoint_2_Link2_sticker-3:-:BallJoint_2_Link2_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(117).translation = [-1.0000000000000147 2.5000000000000053 3.0000000000000027];  % mm
smiData.RigidTransform(117).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(117).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(117).ID = "B[BallJoint_2_Link2_sticker-3:-:uni_ball_inner-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(118).translation = [1.249999999999984 12.249999999999996 1.0000000000000142];  % mm
smiData.RigidTransform(118).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(118).axis = [-0.57735026918962573 0.57735026918962529 -0.57735026918962629];
smiData.RigidTransform(118).ID = "F[BallJoint_2_Link2_sticker-3:-:uni_ball_inner-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(119).translation = [-8.5 10.6 -0.24999999999998851];  % mm
smiData.RigidTransform(119).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(119).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(119).ID = "B[ESP32-CAM (OV2640)-1:-:cam_range-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(120).translation = [0.49999999999999867 2.2204460492503131e-16 -1.6653345369377348e-15];  % mm
smiData.RigidTransform(120).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(120).axis = [-0.57735026918962584 -0.57735026918962584 0.57735026918962562];
smiData.RigidTransform(120).ID = "F[ESP32-CAM (OV2640)-1:-:cam_range-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(121).translation = [16.000001000000001 0 0];  % mm
smiData.RigidTransform(121).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(121).axis = [0.57735026918962573 0.57735026918962584 0.57735026918962573];
smiData.RigidTransform(121).ID = "B[flat head screw_am-2:-:hex nut style 1_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(122).translation = [1.2434497875801753e-14 2.7200464103316335e-14 -0.99999900000911934];  % mm
smiData.RigidTransform(122).angle = 5.3026952758058473e-16;  % rad
smiData.RigidTransform(122).axis = [-0.98948421679975673 0.14464088185631294 -3.7946052846824319e-17];
smiData.RigidTransform(122).ID = "F[flat head screw_am-2:-:hex nut style 1_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(123).translation = [-20.637500000000014 0 0];  % mm
smiData.RigidTransform(123).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(123).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(123).ID = "B[instrument ball bearing_68_am-2:-:hex nut style 1_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(124).translation = [-3.5527136788005009e-15 -3.5527136788005009e-15 -24.537500000000001];  % mm
smiData.RigidTransform(124).angle = 1.2412670766236366e-16;  % rad
smiData.RigidTransform(124).axis = [-0.83451193012069935 0.55098987149150491 -2.8537203084796106e-17];
smiData.RigidTransform(124).ID = "F[instrument ball bearing_68_am-2:-:hex nut style 1_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(125).translation = [-7.8799999999999981 -2.5000000000000004 11.43];  % mm
smiData.RigidTransform(125).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(125).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(125).ID = "B[ESP32-CAM (OV2640)-1:-:Breadboard 400-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(126).translation = [38.390000000000001 8.3999999999999915 71.359999999999985];  % mm
smiData.RigidTransform(126).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(126).axis = [1 -7.8504622934188746e-17 -3.9252311467094373e-17];
smiData.RigidTransform(126).ID = "F[ESP32-CAM (OV2640)-1:-:Breadboard 400-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(127).translation = [0 0 -1.2500000000000011];  % mm
smiData.RigidTransform(127).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(127).axis = [1 0 0];
smiData.RigidTransform(127).ID = "B[ring-1:-:uni_ball_outter-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(128).translation = [13.500000000000014 85.5000000000027 5.2899906677339459e-12];  % mm
smiData.RigidTransform(128).angle = 2.7734925708570692;  % rad
smiData.RigidTransform(128).axis = [-0.69474659060686283 -0.18615678789740717 0.69474659060686272];
smiData.RigidTransform(128).ID = "F[ring-1:-:uni_ball_outter-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(129).translation = [0 0 0];  % mm
smiData.RigidTransform(129).angle = 0;  % rad
smiData.RigidTransform(129).axis = [0 0 0];
smiData.RigidTransform(129).ID = "B[uni_ball_inner-1:-:uni_ball_outter-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(130).translation = [6.3238303482648925e-12 4.4398168647062145e-12 -5.0751911183743501e-12];  % mm
smiData.RigidTransform(130).angle = 0;  % rad
smiData.RigidTransform(130).axis = [0 0 0];
smiData.RigidTransform(130).ID = "F[uni_ball_inner-1:-:uni_ball_outter-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(131).translation = [0 0 -1.2500000000000011];  % mm
smiData.RigidTransform(131).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(131).axis = [1 0 0];
smiData.RigidTransform(131).ID = "B[ring-1:-:uni_ball_outter-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(132).translation = [13.5 -85.500000000000327 4.9737991503207013e-14];  % mm
smiData.RigidTransform(132).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(132).axis = [-0.57735026918962618 -0.57735026918962562 0.5773502691896254];
smiData.RigidTransform(132).ID = "F[ring-1:-:uni_ball_outter-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(133).translation = [0 0 0];  % mm
smiData.RigidTransform(133).angle = 0;  % rad
smiData.RigidTransform(133).axis = [0 0 0];
smiData.RigidTransform(133).ID = "B[uni_ball_outter-2:-:uni_ball_inner-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(134).translation = [5.0004445029117067e-12 1.4002163402763127e-13 3.017642468482227e-13];  % mm
smiData.RigidTransform(134).angle = 0;  % rad
smiData.RigidTransform(134).axis = [0 0 0];
smiData.RigidTransform(134).ID = "F[uni_ball_outter-2:-:uni_ball_inner-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(135).translation = [0 0 -1.2500000000000011];  % mm
smiData.RigidTransform(135).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(135).axis = [1 0 0];
smiData.RigidTransform(135).ID = "B[ring-1:-:uni_ball_outter-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(136).translation = [13.499999999999972 5.0022208597511053e-12 -85.499999999996973];  % mm
smiData.RigidTransform(136).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(136).axis = [-0.57735026918962595 -0.57735026918962584 0.57735026918962562];
smiData.RigidTransform(136).ID = "F[ring-1:-:uni_ball_outter-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(137).translation = [0 0 0];  % mm
smiData.RigidTransform(137).angle = 0;  % rad
smiData.RigidTransform(137).axis = [0 0 0];
smiData.RigidTransform(137).ID = "B[uni_ball_outter-3:-:uni_ball_inner-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(138).translation = [5.4079624045709699e-12 -3.5666330880890131e-14 -1.6617545156340589e-13];  % mm
smiData.RigidTransform(138).angle = 0;  % rad
smiData.RigidTransform(138).axis = [0 0 0];
smiData.RigidTransform(138).ID = "F[uni_ball_outter-3:-:uni_ball_inner-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(139).translation = [0 0 -1.2500000000000011];  % mm
smiData.RigidTransform(139).angle = 0;  % rad
smiData.RigidTransform(139).axis = [0 0 0];
smiData.RigidTransform(139).ID = "B[ring-1:-:top_panel-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(140).translation = [9.8990075886365434e-15 0 -3.75];  % mm
smiData.RigidTransform(140).angle = 0;  % rad
smiData.RigidTransform(140).axis = [0 0 0];
smiData.RigidTransform(140).ID = "F[ring-1:-:top_panel-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(141).translation = [11.270066914544325 -3.7500000000000036 1.0000000000000069];  % mm
smiData.RigidTransform(141).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(141).axis = [-0.57735026918962562 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(141).ID = "B[BallJoint_2_Link2-1:-:BallJoint_2_Link2_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(142).translation = [2.0000000000000044 2.2499999999999964 3.7500000000000124];  % mm
smiData.RigidTransform(142).angle = 2.0943951023931966;  % rad
smiData.RigidTransform(142).axis = [0.57735026918962606 0.57735026918962529 -0.57735026918962595];
smiData.RigidTransform(142).ID = "F[BallJoint_2_Link2-1:-:BallJoint_2_Link2_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(143).translation = [11.270066914544318 -3.7500000000000036 0.99999999999999956];  % mm
smiData.RigidTransform(143).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(143).axis = [-0.57735026918962562 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(143).ID = "B[BallJoint_2_Link2-3:-:BallJoint_2_Link2_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(144).translation = [2.0000000000000089 2.250000000000004 3.7500000000000235];  % mm
smiData.RigidTransform(144).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(144).axis = [0.57735026918962518 0.57735026918962618 -0.57735026918962606];
smiData.RigidTransform(144).ID = "F[BallJoint_2_Link2-3:-:BallJoint_2_Link2_upper-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(145).translation = [11.270066914544325 -3.7499999999999893 1.000000000000006];  % mm
smiData.RigidTransform(145).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(145).axis = [-0.57735026918962562 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(145).ID = "B[BallJoint_2_Link2-5:-:BallJoint_2_Link2_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(146).translation = [2.0000000000000093 2.2499999999999876 3.7500000000000115];  % mm
smiData.RigidTransform(146).angle = 2.0943951023931979;  % rad
smiData.RigidTransform(146).axis = [0.57735026918962462 0.5773502691896264 -0.5773502691896264];
smiData.RigidTransform(146).ID = "F[BallJoint_2_Link2-5:-:BallJoint_2_Link2_upper-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(147).translation = [-1.2499999999999976 2.4999999999999885 3.7499999999999982];  % mm
smiData.RigidTransform(147).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(147).axis = [1 0 -0];
smiData.RigidTransform(147).ID = "B[BallJoint_2_Link2_sticker_horiz-15:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(148).translation = [43.750000000000021 4.7500000000000071 -3.7499999999999858];  % mm
smiData.RigidTransform(148).angle = 2.075228167851501e-15;  % rad
smiData.RigidTransform(148).axis = [-0.026749420661887475 0.9964159196553084 0.080248261985662428];
smiData.RigidTransform(148).ID = "F[BallJoint_2_Link2_sticker_horiz-15:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(149).translation = [0 0 1.9999999999999949];  % mm
smiData.RigidTransform(149).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(149).axis = [1 0 0];
smiData.RigidTransform(149).ID = "B[Link_2-10:-:hex nut style 1_am-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(150).translation = [-3.1086244689504383e-14 -9.3258734068513149e-15 -6.3999999999999604];  % mm
smiData.RigidTransform(150).angle = 1.3922125900994126e-15;  % rad
smiData.RigidTransform(150).axis = [0.97483746194911269 0.22291685171967671 1.5126925650999882e-16];
smiData.RigidTransform(150).ID = "F[Link_2-10:-:hex nut style 1_am-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(151).translation = [-3.7499999999999964 0 -1.2500000000000011];  % mm
smiData.RigidTransform(151).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(151).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(151).ID = "B[BallJoint_2_Link2_upper-3:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(152).translation = [54.020066914544365 1.2500000000000391 3.7499999999999716];  % mm
smiData.RigidTransform(152).angle = 2.0943951023931944;  % rad
smiData.RigidTransform(152).axis = [-0.57735026918962551 -0.57735026918962551 0.57735026918962629];
smiData.RigidTransform(152).ID = "F[BallJoint_2_Link2_upper-3:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(153).translation = [1.2500000000000011 1.2499999999999871 1.0000000000000095];  % mm
smiData.RigidTransform(153).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(153).axis = [0.57735026918962584 -0.57735026918962573 0.57735026918962573];
smiData.RigidTransform(153).ID = "B[BallJoint_2_Link2-5:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(154).translation = [46.250000000000014 1.2499999999999964 -1.9999999999999929];  % mm
smiData.RigidTransform(154).angle = 2.0943951023931944;  % rad
smiData.RigidTransform(154).axis = [0.57735026918962662 -0.57735026918962584 0.57735026918962495];
smiData.RigidTransform(154).ID = "F[BallJoint_2_Link2-5:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(155).translation = [1.2499999999999942 -1.2500000000000151 1.0000000000000018];  % mm
smiData.RigidTransform(155).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(155).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(155).ID = "B[BallJoint_2_Link2-6:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(156).translation = [46.250000000000014 1.2500000000000302 1.9999999999999929];  % mm
smiData.RigidTransform(156).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(156).axis = [0.57735026918962595 0.57735026918962562 -0.57735026918962573];
smiData.RigidTransform(156).ID = "F[BallJoint_2_Link2-6:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(157).translation = [0 0 1.9999999999999949];  % mm
smiData.RigidTransform(157).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(157).axis = [1 0 0];
smiData.RigidTransform(157).ID = "B[Link_2-10:-:flat head screw_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(158).translation = [1.7000000000000302 3.3306690738754696e-14 1.9539925233402755e-14];  % mm
smiData.RigidTransform(158).angle = 2.0943951023931948;  % rad
smiData.RigidTransform(158).axis = [0.5773502691896264 0.57735026918962551 0.5773502691896254];
smiData.RigidTransform(158).ID = "F[Link_2-10:-:flat head screw_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(159).translation = [45 0 2.0000000000000018];  % mm
smiData.RigidTransform(159).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(159).axis = [1 0 0];
smiData.RigidTransform(159).ID = "B[Link2 v9-10:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(160).translation = [1.4210854715202004e-14 -1.2434497875801753e-14 -10.899999999999013];  % mm
smiData.RigidTransform(160).angle = 1.8327088756841171e-15;  % rad
smiData.RigidTransform(160).axis = [0.20247553265439747 -0.97928732181945344 -1.8169633599579975e-16];
smiData.RigidTransform(160).ID = "F[Link2 v9-10:-:Link_2-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(161).translation = [-10.199999999999987 37.700000000000003 0];  % mm
smiData.RigidTransform(161).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(161).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(161).ID = "B[MG995 Assembly-3:-:Link2 v9-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(162).translation = [-3.730349362740526e-14 -1.0658141036401503e-14 8.6800000000055615];  % mm
smiData.RigidTransform(162).angle = 3.8153569808939872e-15;  % rad
smiData.RigidTransform(162).axis = [0.58772499846901105 -0.80906076791215209 -9.0711111573871347e-16];
smiData.RigidTransform(162).ID = "F[MG995 Assembly-3:-:Link2 v9-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(163).translation = [45 0 2.0000000000000018];  % mm
smiData.RigidTransform(163).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(163).axis = [1 0 0];
smiData.RigidTransform(163).ID = "B[Link2 v9-10:-:hex nut style 1_am-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(164).translation = [-4.2188474935755949e-14 -1.9095836023552692e-14 -2.3999999999999835];  % mm
smiData.RigidTransform(164).angle = 3.1415926535897927;  % rad
smiData.RigidTransform(164).axis = [-1 2.3306914167694948e-31 -7.4843257074679652e-16];
smiData.RigidTransform(164).ID = "F[Link2 v9-10:-:hex nut style 1_am-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(165).translation = [45 0 2.0000000000000018];  % mm
smiData.RigidTransform(165).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(165).axis = [1 0 0];
smiData.RigidTransform(165).ID = "B[Link2 v9-10:-:hex nut style 1_am-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(166).translation = [-1.6875389974302379e-14 8.8817841970012523e-15 -6.3999999999999924];  % mm
smiData.RigidTransform(166).angle = 1.5378437200765044e-15;  % rad
smiData.RigidTransform(166).axis = [0.63156017613183146 -0.77532686263557904 -3.7651456082408822e-16];
smiData.RigidTransform(166).ID = "F[Link2 v9-10:-:hex nut style 1_am-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(167).translation = [9.0932667397365474 5.2500000000001021 2.9999999999999973];  % mm
smiData.RigidTransform(167).angle = 0;  % rad
smiData.RigidTransform(167).axis = [0 0 0];
smiData.RigidTransform(167).ID = "B[Servo_MG995_Star_horn-9:-:Link2 v9-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(168).translation = [-9.0932667397359701 -5.250000000000373 4.0000000000000089];  % mm
smiData.RigidTransform(168).angle = 3.1415926535897922;  % rad
smiData.RigidTransform(168).axis = [-0.50000000000000522 0.86602540378443571 2.2204460492503131e-16];
smiData.RigidTransform(168).ID = "F[Servo_MG995_Star_horn-9:-:Link2 v9-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(169).translation = [45 0 2.0000000000000018];  % mm
smiData.RigidTransform(169).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(169).axis = [1 0 0];
smiData.RigidTransform(169).ID = "B[Link2 v9-10:-:instrument ball bearing_68_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(170).translation = [-1.5000000000000009 -2.5202062658991053e-14 -1.0089151736281187e-14];  % mm
smiData.RigidTransform(170).angle = 2.0943951023931966;  % rad
smiData.RigidTransform(170).axis = [0.57735026918962606 0.57735026918962618 0.57735026918962506];
smiData.RigidTransform(170).ID = "F[Link2 v9-10:-:instrument ball bearing_68_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(171).translation = [0 0 0];  % mm
smiData.RigidTransform(171).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(171).axis = [0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(171).ID = "B[MG995 Assembly-1:-:Base_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(172).translation = [-55.280000000000051 -36.516541675856502 -9.9999999999999858];  % mm
smiData.RigidTransform(172).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(172).axis = [-0.70710678118654757 5.5511151231257839e-17 0.70710678118654757];
smiData.RigidTransform(172).ID = "F[MG995 Assembly-1:-:Base_upper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(173).translation = [0 0 4.0000000000000018];  % mm
smiData.RigidTransform(173).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(173).axis = [1 0 0];
smiData.RigidTransform(173).ID = "B[Base_upper-1:-:Base_upper_lower-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(174).translation = [2.8803967948257607e-13 5.3499583222250072e-13 27.999999999999989];  % mm
smiData.RigidTransform(174).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(174).axis = [-0.50000000000000011 -0.86602540378443871 0];
smiData.RigidTransform(174).ID = "F[Base_upper-1:-:Base_upper_lower-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(175).translation = [0 0 4.0000000000000018];  % mm
smiData.RigidTransform(175).angle = 0;  % rad
smiData.RigidTransform(175).axis = [0 0 0];
smiData.RigidTransform(175).ID = "B[Base_upper-1:-:ESP32-CAM (OV2640)-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(176).translation = [-8.5000000000000036 11.100000000000003 -0.24999999999998934];  % mm
smiData.RigidTransform(176).angle = 2.7734925708571114;  % rad
smiData.RigidTransform(176).axis = [-0.18615678789738541 -0.69474659060686583 -0.69474659060686583];
smiData.RigidTransform(176).ID = "F[Base_upper-1:-:ESP32-CAM (OV2640)-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(177).translation = [-20.980000000000057 -4.3165416758565325 0];  % mm
smiData.RigidTransform(177).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(177).axis = [-0.57735026918962584 -0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(177).ID = "B[Base_upper-1:-:servo_fixer_2-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(178).translation = [3.9999999999999138 9.9999999999999947 4.0000000000000009];  % mm
smiData.RigidTransform(178).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(178).axis = [-1 1.9428902930940237e-16 1.4252748740779893e-16];
smiData.RigidTransform(178).ID = "F[Base_upper-1:-:servo_fixer_2-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(179).translation = [0 0 4.0000000000000018];  % mm
smiData.RigidTransform(179).angle = 0;  % rad
smiData.RigidTransform(179).axis = [0 0 0];
smiData.RigidTransform(179).ID = "B[Base_upper-1:-:]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(180).translation = [0 3.7499999999999827 8.8817841970012523e-16];  % mm
smiData.RigidTransform(180).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(180).axis = [-0 -0 1];
smiData.RigidTransform(180).ID = "F[Base_upper-1:-:]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(181).translation = [-27.280000000000058 -68.716541675856533 0];  % mm
smiData.RigidTransform(181).angle = 2.0943951023931935;  % rad
smiData.RigidTransform(181).axis = [-0.57735026918962506 -0.57735026918962717 -0.57735026918962506];
smiData.RigidTransform(181).ID = "B[Base_upper-1:-:servo_fixer-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(182).translation = [4.0000000000001137 10.000000000000025 -2.5401902803423582e-13];  % mm
smiData.RigidTransform(182).angle = 2.0943951023931935;  % rad
smiData.RigidTransform(182).axis = [-0.57735026918962518 -0.57735026918962506 0.57735026918962717];
smiData.RigidTransform(182).ID = "F[Base_upper-1:-:servo_fixer-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(183).translation = [-27.280000000000051 -4.3165416758565458 0];  % mm
smiData.RigidTransform(183).angle = 2.0943951023931935;  % rad
smiData.RigidTransform(183).axis = [0.57735026918962506 -0.57735026918962717 0.57735026918962506];
smiData.RigidTransform(183).ID = "B[Base_upper-1:-:servo_fixer-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(184).translation = [4.0000000000000782 9.9999999999999929 3.9999999999999991];  % mm
smiData.RigidTransform(184).angle = 2.094395102393197;  % rad
smiData.RigidTransform(184).axis = [-0.57735026918962651 -0.5773502691896264 0.5773502691896244];
smiData.RigidTransform(184).ID = "F[Base_upper-1:-:servo_fixer-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(185).translation = [57.157676649772839 -33.000000000000277 0];  % mm
smiData.RigidTransform(185).angle = 0;  % rad
smiData.RigidTransform(185).axis = [0 0 0];
smiData.RigidTransform(185).ID = "B[Base_bottom-1:-:Leg-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(186).translation = [-5.1660759003979706e-13 15.999999999999993 3.1619151741324458e-13];  % mm
smiData.RigidTransform(186).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(186).axis = [-0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(186).ID = "F[Base_bottom-1:-:Leg-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(187).translation = [0 0 4];  % mm
smiData.RigidTransform(187).angle = 0;  % rad
smiData.RigidTransform(187).axis = [0 0 0];
smiData.RigidTransform(187).ID = "B[Base_upper_lower-1:-:bottom_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(188).translation = [5.773159728050814e-14 -35.552777669262355 14.000000000000011];  % mm
smiData.RigidTransform(188).angle = 0;  % rad
smiData.RigidTransform(188).axis = [0 0 0];
smiData.RigidTransform(188).ID = "F[Base_upper_lower-1:-:bottom_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(189).translation = [0 0 0];  % mm
smiData.RigidTransform(189).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(189).axis = [1 0 0];
smiData.RigidTransform(189).ID = "B[Base_bottom-1:-:bottom_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(190).translation = [5.8619775700208265e-14 -35.552777669262355 -13.999999999999993];  % mm
smiData.RigidTransform(190).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(190).axis = [-0.98682322174410775 0.16180212923994403 -0];
smiData.RigidTransform(190).ID = "F[Base_bottom-1:-:bottom_sticker-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(191).translation = [0 0 0];  % mm
smiData.RigidTransform(191).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(191).axis = [1 0 0];
smiData.RigidTransform(191).ID = "B[Base_bottom-1:-:bottom_sticker-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(192).translation = [65.878676368002047 6.0000000000065654 -13.999999999999993];  % mm
smiData.RigidTransform(192).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(192).axis = [-0.99339422272114852 -0.11475155016053179 -0];
smiData.RigidTransform(192).ID = "F[Base_bottom-1:-:bottom_sticker-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(193).translation = [0 0 0];  % mm
smiData.RigidTransform(193).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(193).axis = [1 0 0];
smiData.RigidTransform(193).ID = "B[Base_bottom-1:-:bottom_sticker-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(194).translation = [2.5650592760939617e-12 -49.00000000000351 -14];  % mm
smiData.RigidTransform(194).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(194).axis = [-0.78357739054784026 0.62129419200748803 0];
smiData.RigidTransform(194).ID = "F[Base_bottom-1:-:bottom_sticker-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(195).translation = [0 0 0];  % mm
smiData.RigidTransform(195).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(195).axis = [1 0 0];
smiData.RigidTransform(195).ID = "B[Base_bottom-1:-:bottom_sticker-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(196).translation = [-15.327483809325848 2.0000000000000062 -14];  % mm
smiData.RigidTransform(196).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(196).axis = [-1 -1.5543122344752192e-15 -0];
smiData.RigidTransform(196).ID = "F[Base_bottom-1:-:bottom_sticker-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(197).translation = [0 0 4];  % mm
smiData.RigidTransform(197).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(197).axis = [1 0 0];
smiData.RigidTransform(197).ID = "B[Base_upper_lower-1:-:Base_bottom-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(198).translation = [-3.1177695685002009e-16 -6.9279455966676497e-16 28.000000000000004];  % mm
smiData.RigidTransform(198).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(198).axis = [-1 0 -0];
smiData.RigidTransform(198).ID = "F[Base_upper_lower-1:-:Base_bottom-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(199).translation = [-19.200000000000003 0 0];  % mm
smiData.RigidTransform(199).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(199).axis = [-0 -1 -0];
smiData.RigidTransform(199).ID = "AssemblyGround[MG995 Assembly-3:Wires-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(200).translation = [-17.949999999999999 0 -7.75];  % mm
smiData.RigidTransform(200).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(200).axis = [0 0 1];
smiData.RigidTransform(200).ID = "AssemblyGround[MG995 Assembly-3:pan head tapping screw_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(201).translation = [-17.949999999999999 0 7.75];  % mm
smiData.RigidTransform(201).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(201).axis = [0 0 1];
smiData.RigidTransform(201).ID = "AssemblyGround[MG995 Assembly-3:pan head tapping screw_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(202).translation = [-10.199999999999994 42.380000000000003 0];  % mm
smiData.RigidTransform(202).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(202).axis = [-0.22860602170854966 4.0265256323277958e-17 -0.97351902233011867];
smiData.RigidTransform(202).ID = "AssemblyGround[MG995 Assembly-3:Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(203).translation = [17.949999999999992 0 7.7500000000000071];  % mm
smiData.RigidTransform(203).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(203).axis = [0 0 1];
smiData.RigidTransform(203).ID = "AssemblyGround[MG995 Assembly-3:pan head tapping screw_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(204).translation = [0 0 0];  % mm
smiData.RigidTransform(204).angle = 0;  % rad
smiData.RigidTransform(204).axis = [0 0 0];
smiData.RigidTransform(204).ID = "AssemblyGround[MG995 Assembly-3:MG995-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(205).translation = [-19.200000000000003 0 0];  % mm
smiData.RigidTransform(205).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(205).axis = [-0 -1 -0];
smiData.RigidTransform(205).ID = "AssemblyGround[MG995 Assembly-3:Wire Boot-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(206).translation = [17.950000000000003 0 -7.7499999999999929];  % mm
smiData.RigidTransform(206).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(206).axis = [0 0 1];
smiData.RigidTransform(206).ID = "AssemblyGround[MG995 Assembly-3:pan head tapping screw_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(207).translation = [-19.200000000000003 0 0];  % mm
smiData.RigidTransform(207).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(207).axis = [-0 -1 -0];
smiData.RigidTransform(207).ID = "AssemblyGround[MG995 Assembly-2:Wires-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(208).translation = [-17.949999999999999 0 -7.75];  % mm
smiData.RigidTransform(208).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(208).axis = [0 0 1];
smiData.RigidTransform(208).ID = "AssemblyGround[MG995 Assembly-2:pan head tapping screw_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(209).translation = [-17.949999999999999 0 7.75];  % mm
smiData.RigidTransform(209).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(209).axis = [0 0 1];
smiData.RigidTransform(209).ID = "AssemblyGround[MG995 Assembly-2:pan head tapping screw_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(210).translation = [-10.200000000000008 42.380000000000017 0];  % mm
smiData.RigidTransform(210).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(210).axis = [-0.22860602170854966 3.3901056362321184e-17 -0.97351902233011878];
smiData.RigidTransform(210).ID = "AssemblyGround[MG995 Assembly-2:Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(211).translation = [17.949999999999996 0 7.7500000000000071];  % mm
smiData.RigidTransform(211).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(211).axis = [0 0 1];
smiData.RigidTransform(211).ID = "AssemblyGround[MG995 Assembly-2:pan head tapping screw_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(212).translation = [0 0 0];  % mm
smiData.RigidTransform(212).angle = 0;  % rad
smiData.RigidTransform(212).axis = [0 0 0];
smiData.RigidTransform(212).ID = "AssemblyGround[MG995 Assembly-2:MG995-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(213).translation = [-19.200000000000003 0 0];  % mm
smiData.RigidTransform(213).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(213).axis = [-0 -1 -0];
smiData.RigidTransform(213).ID = "AssemblyGround[MG995 Assembly-2:Wire Boot-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(214).translation = [17.949999999999999 0 -7.7499999999999929];  % mm
smiData.RigidTransform(214).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(214).axis = [0 0 1];
smiData.RigidTransform(214).ID = "AssemblyGround[MG995 Assembly-2:pan head tapping screw_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(215).translation = [0 0 0];  % mm
smiData.RigidTransform(215).angle = 0;  % rad
smiData.RigidTransform(215).axis = [0 0 0];
smiData.RigidTransform(215).ID = "AssemblyGround[Model(2)-1:Base_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(216).translation = [0 0 2.1000000000000001];  % mm
smiData.RigidTransform(216).angle = 0;  % rad
smiData.RigidTransform(216).axis = [0 0 0];
smiData.RigidTransform(216).ID = "AssemblyGround[Model(2)-1:Electronics-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(217).translation = [-19.199999999999996 0 0];  % mm
smiData.RigidTransform(217).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(217).axis = [-0 -1 -0];
smiData.RigidTransform(217).ID = "AssemblyGround[MG995 Assembly-1:Wires-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(218).translation = [-17.949999999999992 0 -7.75];  % mm
smiData.RigidTransform(218).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(218).axis = [0 0 1];
smiData.RigidTransform(218).ID = "AssemblyGround[MG995 Assembly-1:pan head tapping screw_am-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(219).translation = [-17.949999999999992 0 7.7499999999999982];  % mm
smiData.RigidTransform(219).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(219).axis = [0 0 1];
smiData.RigidTransform(219).ID = "AssemblyGround[MG995 Assembly-1:pan head tapping screw_am-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(220).translation = [-10.200000000000001 42.380000000000003 0];  % mm
smiData.RigidTransform(220).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(220).axis = [-0.22860602170854974 3.4368470979711832e-17 -0.97351902233011878];
smiData.RigidTransform(220).ID = "AssemblyGround[MG995 Assembly-1:Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(221).translation = [17.949999999999992 0 7.7500000000000053];  % mm
smiData.RigidTransform(221).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(221).axis = [0 0 1];
smiData.RigidTransform(221).ID = "AssemblyGround[MG995 Assembly-1:pan head tapping screw_am-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(222).translation = [0 0 0];  % mm
smiData.RigidTransform(222).angle = 0;  % rad
smiData.RigidTransform(222).axis = [0 0 0];
smiData.RigidTransform(222).ID = "AssemblyGround[MG995 Assembly-1:MG995-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(223).translation = [-19.199999999999996 0 0];  % mm
smiData.RigidTransform(223).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(223).axis = [-0 -1 -0];
smiData.RigidTransform(223).ID = "AssemblyGround[MG995 Assembly-1:Wire Boot-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(224).translation = [17.949999999999999 0 -7.7499999999999929];  % mm
smiData.RigidTransform(224).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(224).axis = [0 0 1];
smiData.RigidTransform(224).ID = "AssemblyGround[MG995 Assembly-1:pan head tapping screw_am-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(225).translation = [3.6757707693223989e-12 3.7500000000003104 76.506773398171504];  % mm
smiData.RigidTransform(225).angle = 0;  % rad
smiData.RigidTransform(225).axis = [0 0 0];
smiData.RigidTransform(225).ID = "RootGround[top_panel-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(226).translation = [-5.4640111119853563 0.97791094776381426 3.2771632139632589];  % mm
smiData.RigidTransform(226).angle = 0;  % rad
smiData.RigidTransform(226).axis = [0 0 0];
smiData.RigidTransform(226).ID = "RootGround[Model(2)-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(227).translation = [-50.555052089598078 -41.853918798473821 -13.955944020203995];  % mm
smiData.RigidTransform(227).angle = 2.4116141187808879;  % rad
smiData.RigidTransform(227).axis = [0.37484886648557397 -0.65764143814855303 -0.65344936003058673];
smiData.RigidTransform(227).ID = "SixDofRigidTransform[servo_fixer_2-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(228).translation = [17.475043748607284 23.442336362923538 -13.999999999999996];  % mm
smiData.RigidTransform(228).angle = 1.8234765819369794;  % rad
smiData.RigidTransform(228).axis = [0.77459666924147996 -0.44721359549996098 -0.4472135954999607];
smiData.RigidTransform(228).ID = "SixDofRigidTransform[servo_fixer_2-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(229).translation = [-25.791585424463531 9.0376636370764381 -13.999999999999996];  % mm
smiData.RigidTransform(229).angle = 1.8234765819369734;  % rad
smiData.RigidTransform(229).axis = [0.77459666924148507 0.44721359549995632 0.4472135954999566];
smiData.RigidTransform(229).ID = "SixDofRigidTransform[servo_fixer_2-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(230).translation = [-14.216626146801675 70.333918798474443 -13.955944020203995];  % mm
smiData.RigidTransform(230).angle = 2.426115940829602;  % rad
smiData.RigidTransform(230).axis = [0.38106399272527264 0.65166098603497258 0.65584159118509755];
smiData.RigidTransform(230).ID = "SixDofRigidTransform[servo_fixer_2-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(231).translation = [-66.000000000000057 3.7500000000005773 -67.999999999999986];  % mm
smiData.RigidTransform(231).angle = 2.4231633372324506;  % rad
smiData.RigidTransform(231).axis = [0.37550650807225461 -0.65536053527633997 -0.65536053527634008];
smiData.RigidTransform(231).ID = "SixDofRigidTransform[Leg-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(232).translation = [46.903359937634903 17.930085562542462 -37.999999999999993];  % mm
smiData.RigidTransform(232).angle = 1.277207339386178;  % rad
smiData.RigidTransform(232).axis = [0 0 -1];
smiData.RigidTransform(232).ID = "SixDofRigidTransform[bottom_sticker-15]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(233).translation = [-46.554346121051935 19.037015969169513 -37.999999999999993];  % mm
smiData.RigidTransform(233).angle = 1.2535200760056051;  % rad
smiData.RigidTransform(233).axis = [0 0 1];
smiData.RigidTransform(233).ID = "SixDofRigidTransform[bottom_sticker-12]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(234).translation = [61.32348482709962 28.557865862676316 -38];  % mm
smiData.RigidTransform(234).angle = 2.8480036661810866;  % rad
smiData.RigidTransform(234).axis = [-0 -0 -1];
smiData.RigidTransform(234).ID = "SixDofRigidTransform[bottom_sticker-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(235).translation = [-33.691239277103804 -7.6034310220703283 -38];  % mm
smiData.RigidTransform(235).angle = 1.8958294732282466;  % rad
smiData.RigidTransform(235).axis = [0 0 1];
smiData.RigidTransform(235).ID = "SixDofRigidTransform[bottom_sticker-11]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(236).translation = [19.286322872442547 48.7948415477316 -37.999999999999993];  % mm
smiData.RigidTransform(236).angle = 0.40454271338901171;  % rad
smiData.RigidTransform(236).axis = [0 0 -1];
smiData.RigidTransform(236).ID = "SixDofRigidTransform[bottom_sticker-19]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(237).translation = [33.00000000000081 60.907676649772512 -67.999999999999986];  % mm
smiData.RigidTransform(237).angle = 2.4145581390240802;  % rad
smiData.RigidTransform(237).axis = [0.38042377069344951 0.65394103506790946 0.65394103506790957];
smiData.RigidTransform(237).ID = "SixDofRigidTransform[Leg-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(238).translation = [-12.273990354970502 13.145792712232065 -37.999999999999993];  % mm
smiData.RigidTransform(238).angle = 2.6179938779914846;  % rad
smiData.RigidTransform(238).axis = [0 0 1];
smiData.RigidTransform(238).ID = "SixDofRigidTransform[bottom_sticker-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(239).translation = [-41.635090498724139 -22.08639369500705 -37.999999999999993];  % mm
smiData.RigidTransform(239).angle = 2.1261847020027718;  % rad
smiData.RigidTransform(239).axis = [0 0 1];
smiData.RigidTransform(239).ID = "SixDofRigidTransform[bottom_sticker-14]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(240).translation = [22.931003792449179 26.592336362923636 -13.999999999999998];  % mm
smiData.RigidTransform(240).angle = 1.8234765819369794;  % rad
smiData.RigidTransform(240).axis = [0.77459666924147996 -0.44721359549996093 -0.44721359549996065];
smiData.RigidTransform(240).ID = "SixDofRigidTransform[servo_fixer-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(241).translation = [26.67797932377923 -19.750753587916705 -38];  % mm
smiData.RigidTransform(241).angle = 2.2929607315581393;  % rad
smiData.RigidTransform(241).axis = [-0 -0 -1];
smiData.RigidTransform(241).ID = "SixDofRigidTransform[bottom_sticker-10]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(242).translation = [-31.24754546830556 12.187663637076307 -13.999999999999998];  % mm
smiData.RigidTransform(242).angle = 1.8234765819369736;  % rad
smiData.RigidTransform(242).axis = [0.77459666924148507 0.44721359549995637 0.44721359549995665];
smiData.RigidTransform(242).ID = "SixDofRigidTransform[servo_fixer-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(243).translation = [-55.983443853168154 -38.656169136365619 -14.000000000000027];  % mm
smiData.RigidTransform(243).angle = 2.4188584057763807;  % rad
smiData.RigidTransform(243).axis = [0.37796447300922553 -0.65465367070797764 -0.65465367070797764];
smiData.RigidTransform(243).ID = "SixDofRigidTransform[servo_fixer-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(244).translation = [-9.3957927122320406 -8.5239903549705556 -37.999999999999993];  % mm
smiData.RigidTransform(244).angle = 2.0943951023932019;  % rad
smiData.RigidTransform(244).axis = [-0 -0 -1];
smiData.RigidTransform(244).ID = "SixDofRigidTransform[bottom_sticker-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(245).translation = [9.3957927122321259 16.023990354970454 -37.999999999999993];  % mm
smiData.RigidTransform(245).angle = 1.0471975511965848;  % rad
smiData.RigidTransform(245).axis = [0 0 1];
smiData.RigidTransform(245).ID = "SixDofRigidTransform[bottom_sticker-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(246).translation = [-9.1775003627956497 -61.761628640195973 -38];  % mm
smiData.RigidTransform(246).angle = 1.3407865386052995;  % rad
smiData.RigidTransform(246).axis = [0 0 1];
smiData.RigidTransform(246).ID = "SixDofRigidTransform[bottom_sticker-9]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(247).translation = [-48.65313852600157 -2.0699752207419406 -37.999999999999993];  % mm
smiData.RigidTransform(247).angle = 1.6898523890041881;  % rad
smiData.RigidTransform(247).axis = [0 0 1];
smiData.RigidTransform(247).ID = "SixDofRigidTransform[bottom_sticker-13]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(248).translation = [-8.7330978226878191 73.436169136366217 -14.000000000000027];  % mm
smiData.RigidTransform(248).angle = 2.4188584057763718;  % rad
smiData.RigidTransform(248).axis = [0.37796447300923064 0.65465367070797609 0.6546536707079762];
smiData.RigidTransform(248).ID = "SixDofRigidTransform[servo_fixer-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(249).translation = [-11.17136564381893 -43.959544010108324 -37.999999999999993];  % mm
smiData.RigidTransform(249).angle = 2.9115828654002081;  % rad
smiData.RigidTransform(249).axis = [0 0 1];
smiData.RigidTransform(249).ID = "SixDofRigidTransform[bottom_sticker-16]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(250).translation = [36.516117237885339 36.423738412819574 -37.999999999999993];  % mm
smiData.RigidTransform(250).angle = 0.84087502638759504;  % rad
smiData.RigidTransform(250).axis = [0 0 -1];
smiData.RigidTransform(250).ID = "SixDofRigidTransform[bottom_sticker-17]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(251).translation = [10.038228883166317 -44.210754381989396 -37.999999999999993];  % mm
smiData.RigidTransform(251).angle = 2.935270128780795;  % rad
smiData.RigidTransform(251).axis = [-0 -0 -1];
smiData.RigidTransform(251).ID = "SixDofRigidTransform[bottom_sticker-18]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(252).translation = [29.36681565355887 -35.47486632699006 -37.999999999999993];  % mm
smiData.RigidTransform(252).angle = 2.4989378157822117;  % rad
smiData.RigidTransform(252).axis = [-0 -0 -1];
smiData.RigidTransform(252).ID = "SixDofRigidTransform[bottom_sticker-20]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(253).translation = [-1.5574280326898946 52.725242908262736 -37.999999999999993];  % mm
smiData.RigidTransform(253).angle = 0.031789599609571742;  % rad
smiData.RigidTransform(253).axis = [0 0 1];
smiData.RigidTransform(253).ID = "SixDofRigidTransform[bottom_sticker-21]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(254).translation = [43.192518531414045 -19.388849213256115 -37.999999999999993];  % mm
smiData.RigidTransform(254).angle = 2.0626055027836285;  % rad
smiData.RigidTransform(254).axis = [-0 -0 -1];
smiData.RigidTransform(254).ID = "SixDofRigidTransform[bottom_sticker-22]";


%============= Solid =============%
%Center of Mass (CoM) %Moments of Inertia (MoI) %Product of Inertia (PoI)

%Initialize the Solid structure array by filling in null values.
smiData.Solid(30).mass = 0.0;
smiData.Solid(30).CoM = [0.0 0.0 0.0];
smiData.Solid(30).MoI = [0.0 0.0 0.0];
smiData.Solid(30).PoI = [0.0 0.0 0.0];
smiData.Solid(30).color = [0.0 0.0 0.0];
smiData.Solid(30).opacity = 0.0;
smiData.Solid(30).ID = "";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 0.00016654007586072053;  % kg
smiData.Solid(1).CoM = [-4.5495849070795593e-06 0.14075202809124038 11.94444806270918];  % mm
smiData.Solid(1).MoI = [0.0098053901783748797 0.0075390668479833845 0.0028971339716743275];  % kg*mm^2
smiData.Solid(1).PoI = [0.0041070351750965564 1.5092854327909854e-08 -8.261412909450012e-09];  % kg*mm^2
smiData.Solid(1).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = "Wires*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 2.6033174114894313e-05;  % kg
smiData.Solid(2).CoM = [1.9406006896028842 0.00070645408423898799 -0.0040591091163567003];  % mm
smiData.Solid(2).MoI = [3.4935456023421678e-05 7.6446744108868482e-05 7.6512820694043772e-05];  % kg*mm^2
smiData.Solid(2).PoI = [-8.8356022077853903e-09 2.862633214444087e-07 -5.025211172055296e-08];  % kg*mm^2
smiData.Solid(2).color = [1 0.94901960784313721 0.90980392156862744];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = "pan head tapping screw_am*:*PHT 2x4x3.6-type I-D-N";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.00010083389194121696;  % kg
smiData.Solid(3).CoM = [5.1077420980098694e-05 2.4320825688943026 6.6781842000579824e-05];  % mm
smiData.Solid(3).MoI = [0.00041898891494894513 0.00047375031160238045 0.00041897270723242094];  % kg*mm^2
smiData.Solid(3).PoI = [-9.5565017649908943e-08 1.5809873824023959e-08 2.4556126055204259e-08];  % kg*mm^2
smiData.Solid(3).color = [1 0.87058823529411766 0.52941176470588236];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = "Shaft*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 0.030262400399557309;  % kg
smiData.Solid(4).CoM = [-0.11269279281253022 19.148855588763098 -5.4502218474432647e-07];  % mm
smiData.Solid(4).MoI = [4.480464994885148 5.1751301534052043 7.6876184143005979];  % kg*mm^2
smiData.Solid(4).PoI = [2.2328574149345791e-07 9.9927880866415028e-08 0.073858958592808555];  % kg*mm^2
smiData.Solid(4).color = [0.11372549019607843 0.11372549019607843 0.11372549019607843];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = "MG995*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 3.9623124999999999e-05;  % kg
smiData.Solid(5).CoM = [0 5.4000000000000004 2.0972734070618486];  % mm
smiData.Solid(5).MoI = [0.00012326584313492817 0.00023089907907242817 0.00023210029010416647];  % kg*mm^2
smiData.Solid(5).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(5).color = [0.023529411764705882 0 0.21568627450980393];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = "Wire Boot*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 7.5000000000000007e-05;  % kg
smiData.Solid(6).CoM = [0 0 0];  % mm
smiData.Solid(6).MoI = [0.00093906250000000001 0.00093906250000000001 7.8125000000000002e-05];  % kg*mm^2
smiData.Solid(6).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(6).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(6).opacity = 1;
smiData.Solid(6).ID = "BallJoint_2_Link2_sticker_upper*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(7).mass = 0.00082350589455890057;  % kg
smiData.Solid(7).CoM = [0 0 3.68196990012216];  % mm
smiData.Solid(7).MoI = [0.034505353858208451 0.03450535385820841 0.067360117213915022];  % kg*mm^2
smiData.Solid(7).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(7).color = [0.071372549019607837 0.071372549019607837 0.071372549019607837];
smiData.Solid(7).opacity = 1;
smiData.Solid(7).ID = "Servo_MG995_Star_horn*:*Défaut";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(8).mass = 4.0625000000000005e-05;  % kg
smiData.Solid(8).CoM = [0 1.25 0];  % mm
smiData.Solid(8).MoI = [0.00016419270833333333 0.00016419270833333333 4.2317708333333348e-05];  % kg*mm^2
smiData.Solid(8).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(8).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(8).opacity = 1;
smiData.Solid(8).ID = "BallJoint_2_Link2_sticker*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(9).mass = 5.0999999999999993e-05;  % kg
smiData.Solid(9).CoM = [0 1.2499999999999998 0];  % mm
smiData.Solid(9).MoI = [0.00029856249999999984 0.00029856249999999984 5.3124999999999997e-05];  % kg*mm^2
smiData.Solid(9).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(9).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(9).opacity = 1;
smiData.Solid(9).ID = "BallJoint_2_Link2_sticker_horiz*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(10).mass = 0.0061266659533024985;  % kg
smiData.Solid(10).CoM = [19.852689405516184 0 0];  % mm
smiData.Solid(10).MoI = [0.23427540699466604 1.9825450610646591 2.2004826921838521];  % kg*mm^2
smiData.Solid(10).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(10).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(10).opacity = 1;
smiData.Solid(10).ID = "Link_2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(11).mass = 0.00071720842640738097;  % kg
smiData.Solid(11).CoM = [0.24105861777534712 0 0];  % mm
smiData.Solid(11).MoI = [0.019299292123708719 0.02211467780925036 0.040935830982020825];  % kg*mm^2
smiData.Solid(11).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(11).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(11).opacity = 1;
smiData.Solid(11).ID = "BallJoint_2_Link2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(12).mass = 0.00019004714586764432;  % kg
smiData.Solid(12).CoM = [0 1.2500000000000002 0];  % mm
smiData.Solid(12).MoI = [0.0024212034566507778 0.0031811024185959755 0.00095786473889066068];  % kg*mm^2
smiData.Solid(12).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(12).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(12).opacity = 1;
smiData.Solid(12).ID = "BallJoint_2_Link2_upper*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(13).mass = 0.07977879647620563;  % kg
smiData.Solid(13).CoM = [0 0 2];  % mm
smiData.Solid(13).MoI = [132.16019515314247 132.1601951531425 264.107646849015];  % kg*mm^2
smiData.Solid(13).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(13).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(13).opacity = 1;
smiData.Solid(13).ID = "Base_upper*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(14).mass = 0.0016574230197335359;  % kg
smiData.Solid(14).CoM = [0.46843588461716062 0 2];  % mm
smiData.Solid(14).MoI = [0.094898646298708464 0.032617682757496477 0.12309653433691552];  % kg*mm^2
smiData.Solid(14).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(14).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(14).opacity = 1;
smiData.Solid(14).ID = "servo_fixer_2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(15).mass = 0.0011377784157868293;  % kg
smiData.Solid(15).CoM = [-1.3652576993946173 0 2];  % mm
smiData.Solid(15).MoI = [0.069440396698173285 0.014753693522375055 0.081160014445116793];  % kg*mm^2
smiData.Solid(15).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(15).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(15).opacity = 1;
smiData.Solid(15).ID = "servo_fixer*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(16).mass = 0.0015912628592107678;  % kg
smiData.Solid(16).CoM = [3.6347236772655731 0 0];  % mm
smiData.Solid(16).MoI = [0.047570956855989568 0.061131846346950444 0.061131846346950458];  % kg*mm^2
smiData.Solid(16).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(16).color = [0.071372549019607837 0.071372549019607837 0.071372549019607837];
smiData.Solid(16).opacity = 1;
smiData.Solid(16).ID = "uni_ball_outter*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(17).mass = 0.00085354339609547533;  % kg
smiData.Solid(17).CoM = [-5.9761245781055545e-07 4.7082997681338563 0];  % mm
smiData.Solid(17).MoI = [0.035779853207205184 0.0071482115973783506 0.035779882886445652];  % kg*mm^2
smiData.Solid(17).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(17).color = [0.071372549019607837 0.071372549019607837 0.071372549019607837];
smiData.Solid(17).opacity = 1;
smiData.Solid(17).ID = "uni_ball_inner*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(18).mass = 0.0084808823497651304;  % kg
smiData.Solid(18).CoM = [18.930274779274242 0 0];  % mm
smiData.Solid(18).MoI = [0.56494495358096175 3.131695219255938 3.6740244865708593];  % kg*mm^2
smiData.Solid(18).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(18).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(18).opacity = 1;
smiData.Solid(18).ID = "Link2 v9*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(19).mass = 0.0072426387090629976;  % kg
smiData.Solid(19).CoM = [0 9.0389292693816419 0];  % mm
smiData.Solid(19).MoI = [0.45343572440873148 0.61700327908205521 0.45343572440873148];  % kg*mm^2
smiData.Solid(19).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(19).color = [0.10196078431372549 0.043137254901960784 0];
smiData.Solid(19).opacity = 1;
smiData.Solid(19).ID = "Leg*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(20).mass = 0.00053734247779607701;  % kg
smiData.Solid(20).CoM = [0 2.0000000000000004 0];  % mm
smiData.Solid(20).MoI = [0.035789583571597804 0.035788952999002421 0.0014322827015274854];  % kg*mm^2
smiData.Solid(20).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(20).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(20).opacity = 1;
smiData.Solid(20).ID = "bottom_sticker*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(21).mass = 0.076284451482232021;  % kg
smiData.Solid(21).CoM = [0 0 0];  % mm
smiData.Solid(21).MoI = [154.42402190854179 154.4240219085417 308.76858084678952];  % kg*mm^2
smiData.Solid(21).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(21).color = [1 1 1];
smiData.Solid(21).opacity = 0.34999999999999998;
smiData.Solid(21).ID = "top_panel*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(22).mass = 0.0022868543612557415;  % kg
smiData.Solid(22).CoM = [-2.112517071195485 1.4016096603079593 -0.036893741733295245];  % mm
smiData.Solid(22).MoI = [0.12454704516369289 0.34687316627678899 0.25650913591010799];  % kg*mm^2
smiData.Solid(22).PoI = [0.00099337810620445523 0.00068763859522274161 0.01236498491017001];  % kg*mm^2
smiData.Solid(22).color = [0.8666666666666667 0.90980392156862744 1];
smiData.Solid(22).opacity = 1;
smiData.Solid(22).ID = "ESP32-CAM (OV2640)*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(23).mass = 102.08172021665509;  % kg
smiData.Solid(23).CoM = [224.92783141624247 0 0];  % mm
smiData.Solid(23).MoI = [8284539.9663727172 4487459.1438607024 4487459.1438607099];  % kg*mm^2
smiData.Solid(23).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(23).color = [1 1 1];
smiData.Solid(23).opacity = 0.34999999999999998;
smiData.Solid(23).ID = "cam_range*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(24).mass = 0.012357998117010587;  % kg
smiData.Solid(24).CoM = [0 0 0];  % mm
smiData.Solid(24).MoI = [45.176633736870862 45.176633736870869 90.340394559036525];  % kg*mm^2
smiData.Solid(24).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(24).color = [0.098039215686274508 0.098039215686274508 0.098039215686274508];
smiData.Solid(24).opacity = 1;
smiData.Solid(24).ID = "ring*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(25).mass = 0.00010126470094691554;  % kg
smiData.Solid(25).CoM = [0 0 0];  % mm
smiData.Solid(25).MoI = [0.0009593897836471636 0.00054114887326325758 0.0005411488732632578];  % kg*mm^2
smiData.Solid(25).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(25).color = [1 0.94901960784313721 0.90980392156862744];
smiData.Solid(25).opacity = 1;
smiData.Solid(25).ID = "instrument ball bearing_68_am*:*AFBMA 12.1.4.1 - 0030-8 - 8,SI,NC,8_68";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(26).mass = 0.00011221995880294442;  % kg
smiData.Solid(26).CoM = [7.0151810932624548 0 0];  % mm
smiData.Solid(26).MoI = [0.00017134600882291081 0.002872771207491364 0.002872771207491364];  % kg*mm^2
smiData.Solid(26).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(26).color = [1 0.94901960784313721 0.90980392156862744];
smiData.Solid(26).opacity = 1;
smiData.Solid(26).ID = "flat head screw_am*:*B18.6.7M - M3 x 0.5 x 16 Type I Cross Recessed FHMS --16S";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(27).mass = 0.076307843712232454;  % kg
smiData.Solid(27).CoM = [0 0 1.9999999999999996];  % mm
smiData.Solid(27).MoI = [126.8468424843601 126.84684248436004 253.49019738548751];  % kg*mm^2
smiData.Solid(27).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(27).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(27).opacity = 1;
smiData.Solid(27).ID = "Base_upper_lower*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(28).mass = 0.0114306195304578;  % kg
smiData.Solid(28).CoM = [27.000003014481887 4.080421225273744 64.036613027306061];  % mm
smiData.Solid(28).MoI = [1.5958258821053086 2.7479990662325138 1.2829358454708446];  % kg*mm^2
smiData.Solid(28).PoI = [-0.001333359529538374 6.6488094189018568e-08 -1.4990188309444662e-07];  % kg*mm^2
smiData.Solid(28).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(28).opacity = 1;
smiData.Solid(28).ID = "Breadboard 400*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(29).mass = 5.0309757439819669e-05;  % kg
smiData.Solid(29).CoM = [0 1.0887897864000605e-06 -1.1987979660068979];  % mm
smiData.Solid(29).MoI = [0.00014902625833658996 0.00014902539741460283 0.00025103786062952507];  % kg*mm^2
smiData.Solid(29).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(29).color = [1 0.94901960784313721 0.90980392156862744];
smiData.Solid(29).opacity = 1;
smiData.Solid(29).ID = "hex nut style 1_am*:*B18.2.4.1M - Hex nut, Style 1,  M3 x 0.5 --D-N";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(30).mass = 0.078151043712232429;  % kg
smiData.Solid(30).CoM = [0 0 1.9999999999999996];  % mm
smiData.Solid(30).MoI = [129.45564375859308 129.45564375859306 258.70288473395357];  % kg*mm^2
smiData.Solid(30).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(30).color = [0.10196078431372549 0.10196078431372549 0.10196078431372549];
smiData.Solid(30).opacity = 1;
smiData.Solid(30).ID = "Base_bottom*:*Default";


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the CylindricalJoint structure array by filling in null values.
smiData.CylindricalJoint(5).Rz.Pos = 0.0;
smiData.CylindricalJoint(5).Pz.Pos = 0.0;
smiData.CylindricalJoint(5).ID = "";

smiData.CylindricalJoint(1).Rz.Pos = 91.276762050745944;  % deg
smiData.CylindricalJoint(1).Pz.Pos = 0;  % mm
smiData.CylindricalJoint(1).ID = "[MG995 Assembly-1:-:Link2 v9-9]";

smiData.CylindricalJoint(2).Rz.Pos = -90.000000000000014;  % deg
smiData.CylindricalJoint(2).Pz.Pos = 0;  % mm
smiData.CylindricalJoint(2).ID = "[MG995 Assembly-1:-:servo_fixer-2]";

smiData.CylindricalJoint(3).Rz.Pos = 91.276762050775062;  % deg
smiData.CylindricalJoint(3).Pz.Pos = 0;  % mm
smiData.CylindricalJoint(3).ID = "[MG995 Assembly-2:-:Link2 v9-8]";

smiData.CylindricalJoint(4).Rz.Pos = 110.87516081543146;  % deg
smiData.CylindricalJoint(4).Pz.Pos = 0;  % mm
smiData.CylindricalJoint(4).ID = "[flat head screw_am-2:-:hex nut style 1_am-1]";

smiData.CylindricalJoint(5).Rz.Pos = 91.276762050749809;  % deg
smiData.CylindricalJoint(5).Pz.Pos = 0;  % mm
smiData.CylindricalJoint(5).ID = "[MG995 Assembly-3:-:Link2 v9-10]";


%Initialize the PlanarJoint structure array by filling in null values.
smiData.PlanarJoint(16).Rz.Pos = 0.0;
smiData.PlanarJoint(16).Px.Pos = 0.0;
smiData.PlanarJoint(16).Py.Pos = 0.0;
smiData.PlanarJoint(16).ID = "";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(1).Rz.Pos = 90.000000000000014;  % deg
smiData.PlanarJoint(1).Px.Pos = 0;  % mm
smiData.PlanarJoint(1).Py.Pos = 0;  % mm
smiData.PlanarJoint(1).ID = "[ring-1:-:BallJoint_2_Link2_sticker_upper-2]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(2).Rz.Pos = -150.00000000000341;  % deg
smiData.PlanarJoint(2).Px.Pos = 0;  % mm
smiData.PlanarJoint(2).Py.Pos = 0;  % mm
smiData.PlanarJoint(2).ID = "[top_panel-1:-:BallJoint_2_Link2_sticker_upper-3]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(3).Rz.Pos = 28.723237949253331;  % deg
smiData.PlanarJoint(3).Px.Pos = 0;  % mm
smiData.PlanarJoint(3).Py.Pos = 0;  % mm
smiData.PlanarJoint(3).ID = "[MG995 Assembly-1:-:Servo_MG995_Star_horn-8]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(4).Rz.Pos = 28.723237949224185;  % deg
smiData.PlanarJoint(4).Px.Pos = 0;  % mm
smiData.PlanarJoint(4).Py.Pos = 0;  % mm
smiData.PlanarJoint(4).ID = "[MG995 Assembly-2:-:Servo_MG995_Star_horn-7]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(5).Rz.Pos = 28.723237949249469;  % deg
smiData.PlanarJoint(5).Px.Pos = 0;  % mm
smiData.PlanarJoint(5).Py.Pos = 0;  % mm
smiData.PlanarJoint(5).ID = "[MG995 Assembly-3:-:Servo_MG995_Star_horn-9]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(6).Rz.Pos = 179.99999999999997;  % deg
smiData.PlanarJoint(6).Px.Pos = 0;  % mm
smiData.PlanarJoint(6).Py.Pos = 0;  % mm
smiData.PlanarJoint(6).ID = "[Link_2-8:-:BallJoint_2_Link2_upper-1]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(7).Rz.Pos = 179.99999999999994;  % deg
smiData.PlanarJoint(7).Px.Pos = 0;  % mm
smiData.PlanarJoint(7).Py.Pos = 0;  % mm
smiData.PlanarJoint(7).ID = "[BallJoint_2_Link2_upper-2:-:Link_2-9]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(8).Rz.Pos = -2.5444437451708109e-14;  % deg
smiData.PlanarJoint(8).Px.Pos = 0;  % mm
smiData.PlanarJoint(8).Py.Pos = 0;  % mm
smiData.PlanarJoint(8).ID = "[BallJoint_2_Link2-1:-:BallJoint_2_Link2_sticker_horiz-1]";

smiData.PlanarJoint(9).Rz.Pos = 119.99999999999997;  % deg
smiData.PlanarJoint(9).Px.Pos = 0;  % mm
smiData.PlanarJoint(9).Py.Pos = 0;  % mm
smiData.PlanarJoint(9).ID = "[servo_fixer-2:-:Base_upper_lower-1]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(10).Rz.Pos = 5.4069429584879776e-14;  % deg
smiData.PlanarJoint(10).Px.Pos = 0;  % mm
smiData.PlanarJoint(10).Py.Pos = 0;  % mm
smiData.PlanarJoint(10).ID = "[BallJoint_2_Link2-3:-:BallJoint_2_Link2_sticker_horiz-10]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(11).Rz.Pos = -5.5659706925611536e-14;  % deg
smiData.PlanarJoint(11).Px.Pos = 0;  % mm
smiData.PlanarJoint(11).Py.Pos = 0;  % mm
smiData.PlanarJoint(11).ID = "[BallJoint_2_Link2-5:-:BallJoint_2_Link2_sticker_horiz-15]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(12).Rz.Pos = 109.5983987646563;  % deg
smiData.PlanarJoint(12).Px.Pos = 0;  % mm
smiData.PlanarJoint(12).Py.Pos = 0;  % mm
smiData.PlanarJoint(12).ID = "[Link2 v9-8:-:hex nut style 1_am-1]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(13).Rz.Pos = 3.1646678907026806e-12;  % deg
smiData.PlanarJoint(13).Px.Pos = 0;  % mm
smiData.PlanarJoint(13).Py.Pos = 0;  % mm
smiData.PlanarJoint(13).ID = "[ring-1:-:uni_ball_outter-2]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(14).Rz.Pos = -29.999999999996529;  % deg
smiData.PlanarJoint(14).Px.Pos = 0;  % mm
smiData.PlanarJoint(14).Py.Pos = 0;  % mm
smiData.PlanarJoint(14).ID = "[ring-1:-:uni_ball_outter-3]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(15).Rz.Pos = 179.99999999999983;  % deg
smiData.PlanarJoint(15).Px.Pos = 0;  % mm
smiData.PlanarJoint(15).Py.Pos = 0;  % mm
smiData.PlanarJoint(15).ID = "[BallJoint_2_Link2_upper-3:-:Link_2-10]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.PlanarJoint(16).Rz.Pos = 18.62302749248915;  % deg
smiData.PlanarJoint(16).Px.Pos = 0;  % mm
smiData.PlanarJoint(16).Py.Pos = 0;  % mm
smiData.PlanarJoint(16).ID = "[Base_upper_lower-1:-:bottom_sticker-1]";


%Initialize the PrismaticJoint structure array by filling in null values.
smiData.PrismaticJoint(12).Pz.Pos = 0.0;
smiData.PrismaticJoint(12).ID = "";

smiData.PrismaticJoint(1).Pz.Pos = 0;  % m
smiData.PrismaticJoint(1).ID = "[ring-1:-:BallJoint_2_Link2_sticker_upper-1]";

smiData.PrismaticJoint(2).Pz.Pos = 0;  % m
smiData.PrismaticJoint(2).ID = "[BallJoint_2_Link2_sticker_upper-2:-:uni_ball_outter-2]";

smiData.PrismaticJoint(3).Pz.Pos = 0;  % m
smiData.PrismaticJoint(3).ID = "[top_panel-1:-:BallJoint_2_Link2_sticker_upper-2]";

smiData.PrismaticJoint(4).Pz.Pos = 0;  % m
smiData.PrismaticJoint(4).ID = "[BallJoint_2_Link2_sticker_upper-3:-:uni_ball_outter-3]";

smiData.PrismaticJoint(5).Pz.Pos = 0;  % m
smiData.PrismaticJoint(5).ID = "[ring-1:-:BallJoint_2_Link2_sticker_upper-3]";

smiData.PrismaticJoint(6).Pz.Pos = 0;  % m
smiData.PrismaticJoint(6).ID = "[Link_2-8:-:BallJoint_2_Link2_sticker_horiz-1]";

smiData.PrismaticJoint(7).Pz.Pos = 0;  % m
smiData.PrismaticJoint(7).ID = "[BallJoint_2_Link2_sticker_horiz-10:-:Link_2-9]";

smiData.PrismaticJoint(8).Pz.Pos = 0;  % m
smiData.PrismaticJoint(8).ID = "[BallJoint_2_Link2-1:-:BallJoint_2_Link2_upper-1]";

smiData.PrismaticJoint(9).Pz.Pos = 0;  % m
smiData.PrismaticJoint(9).ID = "[BallJoint_2_Link2-3:-:BallJoint_2_Link2_upper-2]";

smiData.PrismaticJoint(10).Pz.Pos = 0;  % m
smiData.PrismaticJoint(10).ID = "[BallJoint_2_Link2-5:-:BallJoint_2_Link2_upper-3]";

smiData.PrismaticJoint(11).Pz.Pos = 0;  % m
smiData.PrismaticJoint(11).ID = "[BallJoint_2_Link2_sticker_horiz-15:-:Link_2-10]";

smiData.PrismaticJoint(12).Pz.Pos = 0;  % m
smiData.PrismaticJoint(12).ID = "[Base_upper_lower-1:-:Base_bottom-1]";


%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(21).Rz.Pos = 0.0;
smiData.RevoluteJoint(21).ID = "";

smiData.RevoluteJoint(1).Rz.Pos = 90.634607810912627;  % deg
smiData.RevoluteJoint(1).ID = "[MG995 Assembly-1:-:servo_fixer_2-1]";

smiData.RevoluteJoint(2).Rz.Pos = -93.631903919314823;  % deg
smiData.RevoluteJoint(2).ID = "[Link_2-8:-:Link2 v9-8]";

smiData.RevoluteJoint(3).Rz.Pos = 25.091334029910165;  % deg
smiData.RevoluteJoint(3).ID = "[Link_2-8:-:hex nut style 1_am-3]";

smiData.RevoluteJoint(4).Rz.Pos = -94.908665970089999;  % deg
smiData.RevoluteJoint(4).ID = "[Link_2-8:-:flat head screw_am-2]";

smiData.RevoluteJoint(5).Rz.Pos = -93.631903919342804;  % deg
smiData.RevoluteJoint(5).ID = "[Link2 v9-9:-:Link_2-9]";

smiData.RevoluteJoint(6).Rz.Pos = -94.908665970088862;  % deg
smiData.RevoluteJoint(6).ID = "[Link_2-9:-:hex nut style 1_am-4]";

smiData.RevoluteJoint(7).Rz.Pos = -94.908665970088791;  % deg
smiData.RevoluteJoint(7).ID = "[Link_2-9:-:flat head screw_am-4]";

smiData.RevoluteJoint(8).Rz.Pos = -178.72323794922491;  % deg
smiData.RevoluteJoint(8).ID = "[Link2 v9-8:-:instrument ball bearing_68_am-2]";

smiData.RevoluteJoint(9).Rz.Pos = 1.2767620507460447;  % deg
smiData.RevoluteJoint(9).ID = "[Link2 v9-9:-:hex nut style 1_am-5]";

smiData.RevoluteJoint(10).Rz.Pos = 1.2767620507458692;  % deg
smiData.RevoluteJoint(10).ID = "[Link2 v9-9:-:hex nut style 1_am-6]";

smiData.RevoluteJoint(11).Rz.Pos = -178.72323794925407;  % deg
smiData.RevoluteJoint(11).ID = "[Link2 v9-9:-:instrument ball bearing_68_am-3]";

smiData.RevoluteJoint(12).Rz.Pos = 12.20412283918105;  % deg
smiData.RevoluteJoint(12).ID = "[ESP32-CAM (OV2640)-1:-:cam_range-1]";

smiData.RevoluteJoint(13).Rz.Pos = -59.999999999999922;  % deg
smiData.RevoluteJoint(13).ID = "[instrument ball bearing_68_am-2:-:hex nut style 1_am-2]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.RevoluteJoint(14).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(14).ID = "[ring-1:-:top_panel-1]";

smiData.RevoluteJoint(15).Rz.Pos = 145.09133402990778;  % deg
smiData.RevoluteJoint(15).ID = "[Link_2-10:-:hex nut style 1_am-9]";

smiData.RevoluteJoint(16).Rz.Pos = -94.908665970092457;  % deg
smiData.RevoluteJoint(16).ID = "[Link_2-10:-:flat head screw_am-3]";

smiData.RevoluteJoint(17).Rz.Pos = -93.631903919342648;  % deg
smiData.RevoluteJoint(17).ID = "[Link2 v9-10:-:Link_2-10]";

smiData.RevoluteJoint(18).Rz.Pos = 121.27676205074945;  % deg
smiData.RevoluteJoint(18).ID = "[Link2 v9-10:-:hex nut style 1_am-7]";

smiData.RevoluteJoint(19).Rz.Pos = -118.72323794924981;  % deg
smiData.RevoluteJoint(19).ID = "[Link2 v9-10:-:hex nut style 1_am-8]";

smiData.RevoluteJoint(20).Rz.Pos = -178.72323794925035;  % deg
smiData.RevoluteJoint(20).ID = "[Link2 v9-10:-:instrument ball bearing_68_am-1]";

smiData.RevoluteJoint(21).Rz.Pos = -60.376567248968087;  % deg
smiData.RevoluteJoint(21).ID = "[Base_bottom-1:-:Leg-1]";


%Initialize the SphericalJoint structure array by filling in null values.
smiData.SphericalJoint(3).S.Pos.Angle = 0.0;
smiData.SphericalJoint(3).S.Pos.Axis = [0.0 0.0 0.0];
smiData.SphericalJoint(3).ID = "";

smiData.SphericalJoint(1).S.Pos.Angle = 122.87334665279661;  % deg
smiData.SphericalJoint(1).S.Pos.Axis = [-0.59314504411353508 0.54438764982973631 -0.59314504411350266];
smiData.SphericalJoint(1).ID = "[uni_ball_inner-1:-:uni_ball_outter-1]";

%This joint has been chosen as a cut joint. Simscape Multibody treats cut joints as algebraic constraints to solve closed kinematic loops. The imported model does not use the state target data for this joint.
smiData.SphericalJoint(2).S.Pos.Angle = 117.20761873180568;  % deg
smiData.SphericalJoint(2).S.Pos.Axis = [-0.56014286253093926 0.61031135259902614 0.56014286253097301];
smiData.SphericalJoint(2).ID = "[uni_ball_outter-2:-:uni_ball_inner-2]";

smiData.SphericalJoint(3).S.Pos.Angle = 90.105070047438758;  % deg
smiData.SphericalJoint(3).S.Pos.Axis = [0.042783881487674223 0.042783881487621966 0.99816786111841016];
smiData.SphericalJoint(3).ID = "[uni_ball_outter-3:-:uni_ball_inner-3]";


Chess with you is designed as an interactive framework that enables students, professors, and external industry representatives to understand not only the abilities of Abb's Yumi but also those of the lab residents at the University of Bridgeport. 

Chess with Yumi is designed in five segments:

1)  The first being the implementation of a scripted chess game with ABB's dual-armed Yumi.  
2)  The second is the updated code to be used in production with cameras rather than the simulation use of line sensors.
3)  Incorporation of the Yumi SDK framework with C# to allow for objects to be dynamically created for the incorporation of any grandmaster's game from chess.com.
4)  An AI model that allows for Yumi to play chess left vs right arm
5)  Allow Yumi to play live against an individual.


Physical Layout:

From left to right, Yumi is designed in three segments:
1) The right arm has a disposal bin and a queen bank for the white pieces. The disposal bin is 240 x 100 mm; this is where each discarded piece is assigned to go on the chess game. Each piece will have a designated spot in the disposal bin. The second is the Queen's Bank, which is an 80 x 100 mm designated location for holding two queens. This area is for when a white pawn reaches the other side; it can be promoted to a queen. 

2) The chessboard, which is a 320 x 320 mm board that is laid out with sixty-four 40x40 squares.  Containing 32 chess pieces, 16 white and 16 black. These chess pieces all have a diameter of 32 mm and a height of 60 mm. 

3) The right arm has a disposal bin and a queen bank for the black pieces. The disposal bin is 240 x 100 mm; this is where each discarded piece is assigned to go on the chess game. Each piece will have a designated spot in the disposal bin. The second is the Queen's Bank, which is an 80 x 100 mm designated location for holding two queens. This area is for when a white pawn reaches the other side; it can be promoted to a queen.  

Configuration:

Custom IO Configuration: 
Signals

RightGripperClose - Signal wrapper to close the right gripper
RightGripper_Open - Signal wrapper to open the right gripper

LeftGripperClose - 
LeftGripperOpen - 



Rapid Code
T_ROB_R
T_ROB_L

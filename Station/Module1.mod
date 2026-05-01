MODULE Module1
    CONST robtarget WP5_1_Up:=[[0,0,37],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1_Down:=[[0,0,0],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1T_Down:=[[0.164,80.425,0],[0,0.707106781,0.707106781,0],[0,-1,2,0],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget RightHome:=[[89.387946422,-156.622117956,147.913470217],[0.066010726,-0.842420918,-0.111214912,-0.523068661],[0,0,0,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget StartRight:=[[420.072074076,-21.035384608,165.840891918],[-0.000000051,0.707106667,0.707106895,-0.000000342],[0,-1,2,0],[97.279638628,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget Target_10:=[[89.387946422,-156.622117956,147.913470217],[0.066010726,-0.842420918,-0.111214912,-0.523068661],[1,-1,2,0],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget Target_20:=[[116.7041734,13.009257616,212.227629454],[0.991285168,0.111217633,0.014682754,0.069056284],[0,0,0,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1T_UP:=[[0.164,80.425,37],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    !***********************************************************
    !
    ! Module:  Module1
    !
    ! Description:
    !   <Insert description here>
    !
    ! Author: ENG-LT-SL-17
    !
    ! Version: 1.0
    !
    !***********************************************************
    
    
    !***********************************************************
    !
    ! Procedure main
    !
    !   This is the entry point of your program
    !
    !***********************************************************
    PROC main()
        !Add your code here
        white1e2e5;
    ENDPROC
    
    !Changed 
    PROC white1e2e5()
    SetDO RightGripperClose,0;
    SetDO RightGripper_Open,0;
    
    ! Travel point can keep the zone (z100)
    MoveJ WP5_1_Up,v1000,z100,Servo\WObj:=wObjWP5;
    
    SetDO RightGripper_Open,1;
    WaitTime 2;
    
    ! CHANGE z100 TO fine HERE - This is the pickup
    MoveJ WP5_1_Down,v500,fine,Servo\WObj:=wObjWP5; 
    
    WaitTime 1;
    SetDO RightGripper_Open,0;
    SetDO RightGripperClose,1;
    
    ! This WaitTime allows the Smart Component to "grab"
    WaitTime 3; 
    
    MoveJ WP5_1_Up,v500,z50,Servo\WObj:=wObjWP5;
    WaitTime 1;
    
    ! CHANGE z100 TO fine HERE - This is the drop-off
    MoveJ WP5_1T_Down,v500,fine,Servo\WObj:=wObjWP5;
    
    SetDO RightGripper_Open,1;
    
    ! Wait briefly so the piece detaches before moving away
    WaitTime 1; 
    
    MoveJ WP5_1T_UP,v1000,z100,Servo\WObj:=wObjWP5;
ENDPROC
ENDMODULE
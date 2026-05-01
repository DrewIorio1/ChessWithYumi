
MODULE Module1
    !
    !  Module1 - Is code for the test simulation of the University of Bridgeport's Chess with Yumi
    !
    ! Description - The left arm or black pieces are brokent down into two areas first the disposal area. The dispos 
    ! Black makes 8 board moves and 2 moves of pieces off the chess board.
    !
    RECORD chess_sync_str
        num move_number;
        syncident sync_turn;
    ENDRECORD
    
    !
    ! Move targets or way points to move pieces to grip and move above all the pieces
    !
    ! Note - targets with "down" are at : 63 mm above the base of the table in order to place the place or pick up a piece
    !        targets with "up" are 126 mm above the the base of the table in order to raise a piece above the rest of the pieces on the board
    !
    CONST robtarget BP5_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP5_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP5_1_e5_up:=[[-0.388,-78.789,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964433429,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP5__1_e5_down:=[[-0.388,-78.789,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964433429,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget Home:=[[89.387946423,156.622117957,147.913470217],[0.066010726,0.842420918,-0.111214912,0.523068661],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_2_c6_up:=[[39.368,-78.327,63],[0,-0.707106781,0.707106781,0],[-1,0,0,5],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_2_c6_down:=[[39.368,-78.327,0],[0,-0.707106781,0.707106781,0],[-1,0,0,5],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP1_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,0,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP1_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,0,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP1_2_a6_up:=[[-0.632,-38.327,63],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964417106,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP1_2_a6_down:=[[-0.632,-38.327,0],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964417106,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP2_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,2,1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP2_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,2,1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP2_4_b5_up:=[[0.001,-78.327,63],[0,-0.707106781,0.707106781,0],[-1,-2,1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP2_4_b5_down:=[[0.001,-78.327,0],[0,-0.707106781,0.707106781,0],[-1,-2,1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_6_d4_up:=[[79.612,-158.789,63],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_6_d4_down:=[[79.612,-158.789,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB1_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB1_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB1_7_b7_up:=[[-40,-40,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB1_7_b7_down:=[[-40,-40,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB2_up:=[[0,0,57],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB2_down:=[[0,0,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB2_8_c5_up:=[[-120.388,-118.789,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BB2_8_c5_down:=[[-120.388,-118.789,0],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_remove_up:=[[229.866,91.605,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BK1_remove_down:=[[229.866,91.605,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget B5_7_d4_up:=[[-41.005,-118.026,63],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget B5_7_d4_down:=[[-41.005,-118.026,0],[0,-0.707106781,0.707106781,0],[-1,-2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP6_8_f7_up:=[[40,0,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP6_8_f7_down:=[[40,0,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP6_remove_up:=[[-5.949,111.833,63],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget BP6_remove_down:=[[-5.949,111.833,0],[0,-0.707106781,0.707106781,0],[-1,2,-1,4],[101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    
    VAR chess_sync_str chess_sync;
    PERS tasks task_list{2} := [["T_ROB_R"], ["T_ROB_L"]];
    
    PROC black_removek1_d4rb()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BK1_6_d4_up,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BK1_6_d4_down,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BK1_6_d4_up,v1000,fine,Servo\WObj:=wObjBK1;
        MoveJ BK1_remove_up,v1000,fine,Servo\WObj:=wObjBK1;
        MoveJ BK1_remove_down,v1000,fine,Servo\WObj:=wObjBK1;
        WaitTime 1;
        SetDO LeftGripperOpen,1;
        SetDO LeftGripperClose,0;
        MoveJ BK1_remove_up,v1000,fine,Servo\WObj:=wObjBK1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black1_e7e5()
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,0;
        MoveJ BP5_up,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP5_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 2;
        MoveJ BP5_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 3;
        MoveJ BP5_1_e5_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 1;
        MoveJ BP5__1_e5_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,1;
        WaitTime 1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black2_b8c6()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BK1_up,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BK1_down,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BK1_2_c6_up,v1000,fine,Servo\WObj:=wObjBK1;
        WaitTime 1;
        MoveJ BK1_2_c6_down,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,1;
        MoveJ BK1_2_c6_up,v1000,fine,Servo\WObj:=wObjBK1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black3_a7a6()
        MoveJ BP1_up,v1000,fine,Servo\WObj:=wObjBP1;
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        WaitTime 1;
        SetDO LeftGripperOpen,1;
        MoveJ BP1_down,v1000,fine,Servo\WObj:=wObjBP1;
        WaitTime 2;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        MoveJ BP1_2_a6_up,v1000,fine,Servo\WObj:=wObjBP1;
        WaitTime 1;
        MoveJ BP1_2_a6_down,v1000,fine,Servo\WObj:=wObjBP1;
        SetDO LeftGripperOpen,1;
        MoveJ BP1_2_a6_up,v1000,fine,Servo\WObj:=wObjBP1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
        WaitTime 3;

    ENDPROC
    PROC black4_b7b5()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BP2_up,v1000,fine,Servo\WObj:=wObjBP2;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP2_down,v1000,fine,Servo\WObj:=wObjBP2;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BP2_4_b5_down,v1000,fine,Servo\WObj:=wObjBP2;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP2_4_b5_up,v1000,fine,Servo\WObj:=wObjBP2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
        WaitTime 1;

    ENDPROC
    PROC black5_c6d4()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BK1_2_c6_up,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BK1_2_c6_down,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperClose,1;
        MoveJ BK1_6_d4_up,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,0;
        WaitTime 1;
        MoveJ BK1_6_d4_down,v1000,fine,Servo\WObj:=wObjBK1;
        SetDO LeftGripperOpen,1;
        WaitTime 3;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black6_e5d4()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BP5_1_e5_up,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP5__1_e5_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BP5_1_e5_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 1;
        MoveJ B5_7_d4_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 1;
        MoveJ B5_7_d4_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,1;
        MoveJ B5_7_d4_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black7_c8b7()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BB1_up,v1000,fine,Servo\WObj:=wObjBB1;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BB1_down,v1000,fine,Servo\WObj:=wObjBB1;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BB1_up,v1000,fine,Servo\WObj:=wObjBB1;
        WaitTime 1;
        MoveJ BB1_7_b7_up,v1000,fine,Servo\WObj:=wObjBB1;
        MoveJ BB1_7_b7_down,v1000,fine,Servo\WObj:=wObjBB1;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BB1_7_b7_up,v1000,fine,Servo\WObj:=wObjBB1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC black8_f8c5()
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,0;
        MoveJ BB2_up,v1000,fine,Servo\WObj:=wObjBB2;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BB2_down,v1000,fine,Servo\WObj:=wObjBB2;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BB2_up,v1000,fine,Servo\WObj:=wObjBB2;
        WaitTime 1;
        MoveJ BB2_8_c5_up,v1000,fine,Servo\WObj:=wObjBB2;
        MoveJ BB2_8_c5_down,v1000,fine,Servo\WObj:=wObjBB2;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BB2_8_c5_up,v1000,fine,Servo\WObj:=wObjBB2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;

    ENDPROC
    
    !
    ! Main simulation of game to allow testing of game sequance
    !
    PROC main()
        black1_e7e5;
        black2_b8c6;
        black3_a7a6;
        black4_b7b5;
        black5_c6d4;
        black_removek1_d4rb;
        black6_e5d4;
        black7_c8b7;
        black8_f8c5;
        black_remove_p6;

    ENDPROC
    PROC temp()

    ENDPROC
    PROC black1_e7e5_new()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BP5_up,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP5_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BP5_1_e5_up,v1000,fine,Servo\WObj:=wObjBP5;
        WaitTime 1;
        MoveJ BP5__1_e5_down,v1000,fine,Servo\WObj:=wObjBP5;
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
    ENDPROC
    PROC black_remove_p6()
        SetDO LeftGripperClose,0;
        SetDO LeftGripperOpen,0;
        MoveJ BP6_8_f7_up,v1000,fine,Servo\WObj:=wObjBP6;
        SetDO LeftGripperOpen,1;
        WaitTime 2;
        MoveJ BP6_8_f7_down,v1000,fine,Servo\WObj:=wObjBP6;
        SetDO LeftGripperOpen,0;
        SetDO LeftGripperClose,1;
        WaitTime 3;
        MoveJ BP6_8_f7_up,v1000,fine,Servo\WObj:=wObjBP6;
        WaitTime 1;
        MoveJ BP6_remove_up,v1000,fine,Servo\WObj:=wObjBP6;
        MoveJ BP6_remove_down,v1000,fine,Servo\WObj:=wObjBP6;
        SetDO LeftGripperOpen,1;
        WaitTime 1;
        MoveJ BP6_remove_up,v1000,fine,Servo\WObj:=wObjBP6;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
    ENDPROC
    
    !
    ! Main simulation of black game simulation incorporates signals doBlackDone to notify white that the move has completed and wait until doWhiteDone
    ! 
    PROC main_withWaits()
        
    
        WaitTime 2;
        SetDO doBlackDone, 0;
        WaitTime 1;
        WaitUntil doWhiteDone = 1;
        black1_e7e5;
        Set doBlackDone;
        
        WaitTime 2;
        SetDO doBlackDone, 0;
        WaitUntil doWhiteDone = 1;
        black2_b8c6;
        Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        
        black3_a7a6;
        Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        black4_b7b5;
        Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        
        black5_c6d4;
        
        WaitTime 2;
        black_removek1_d4rb;
          Set doBlackDone;
        WaitTime 2;
        WaitUntil doWhiteDone = 1;
        SetDO doBlackDone,0;
        black6_e5d4;
        Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        
        black7_c8b7;
        Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        black8_f8c5;
        WaitTime 2;
        black_remove_p6;
         Set doBlackDone;
        WaitTime 2;
        SetDO doBlackDone,0;
        WaitUntil doWhiteDone = 1;
        
        
        
    ENDPROC
ENDMODULE
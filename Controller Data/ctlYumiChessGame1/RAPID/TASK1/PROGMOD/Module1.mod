MODULE Module1
    !
    !  Module1 - Is code for the test simulation of the University of Bridgeport's Chess with Yumi
    !
    ! Description - The left arm or black pieces are brokent down into two areas first the disposal area. The dispos 
    ! White makes 9 board moves and 2 moves of pieces off the chess board.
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
    CONST robtarget WP5_1_Up:=[[0,0,37],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1_Down:=[[0,0,0],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1T_Down:=[[0.164,80.425,0],[0,0.707106781,0.707106781,0],[0,-1,2,0],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WP5_1T_UP:=[[0.164,80.425,37],[0,0.707106781,0.707106781,0],[-2,1,0,5],[101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_g1_up:=[[0,0,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_2_g1_down:=[[0,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_2_f3_up:=[[-39.088,81.673,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_2_f3_down:=[[-39.088,81.673,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget Home:=[[89.387946422,-156.622117956,147.913470217],[0.066010726,-0.842420918,-0.111214912,-0.523068661],[1,-2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_3_f1_up:=[[0,0,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_3_f1_down:=[[0,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_3_b5_up:=[[-159.468,161.673,57],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_3_b5_down:=[[-159.468,161.673,0],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_4_down:=[[-199.393,121.673,0],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget wqueen_8_f3_up:=[[80.912,81.673,63],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_4_up:=[[-199.393,121.673,57],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964427132,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_5_B3_UP:=[[-159.088,81.673,57],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WB2_5_down:=[[-159.088,81.673,0],[0,0.707106781,0.707106781,0],[1,2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_6_d4up:=[[-119.857,121.211,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WK2_6_D4down:=[[-119.857,121.211,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget king_e1_up:=[[0,0,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget King_e1_down:=[[0,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WKing_7_g1_up:=[[80.531,0,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WKing_7_g1_down:=[[80.531,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WR2_7_h1_up:=[[0,0,63],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WR2_7_h1_down:=[[0,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WR2_7_f1_up:=[[-80,0,63],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget WR2_7_f1_down:=[[-80,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget queen_2_up:=[[0,0,57],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget queen_1_down:=[[0,0,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417119,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget wqueen_8_f3_down:=[[80.912,81.673,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget wqueen_9_f7_up:=[[80.531,240,63],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget wqueen_9_f7_down:=[[80.531,240,0],[0,0.707106781,0.707106781,0],[2,-2,1,4],[-101.964422599,9E+09,9E+09,9E+09,9E+09,9E+09]];
    
    ! Define the custom structure


    ! Create the actual persistent variable using that structure
    ! Note the initialization using [move_number, [syncident_data]]
    !PERS syncident white_move := [1, ["", 0]];
    !PERS syncident black_move := [1, ["", 0]];
    VAR chess_sync_str r_str;
    PERS tasks task_list{2} := [["T_ROB_R"], ["T_ROB_L"]];
    CONST robtarget remove_knight_up:=[[-48.989,-96.269,63],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget remove_knight_down:=[[-48.989,-96.269,0],[0,0.707106781,0.707106781,0],[1,-2,1,4],[-101.964417109,9E+09,9E+09,9E+09,9E+09,9E+09]];
    
    !
    ! Main simulation of game to allow testing of game sequance
    !
    PROC main()
        TPWrite "Starting Move 1";
        white1_e2e5;
        TPWrite "Starting Move 1";
        white2_g1f3;
        white3_f1b5;
        white4_b5a4;
        white5_a4b3;
        white6_takeblackk1_f3d4;
        white7_castle_e1g1_h1f1;
        white8_d1f3;
        white9_f3f7;
        !MoveJ wqueen_8_f3_up,v1000,fine,Servo\WObj:=wObjQueen;
    ENDPROC
    PROC white1_e2e5()
        SetDO RightGripperClose,0;
        SetDO RightGripper_Open,0;
        MoveJ WP5_1_Up,v1000,z100,Servo\WObj:=wObjWP5;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WP5_1_Down,v500,fine,Servo\WObj:=wObjWP5;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WP5_1_Up,v500,z50,Servo\WObj:=wObjWP5;
        WaitTime 1;
        MoveJ WP5_1T_Down,v500,fine,Servo\WObj:=wObjWP5;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WP5_1T_UP,v1000,z100,Servo\WObj:=wObjWP5;
        MoveJ WP5_1_Up,v1000,z100,Servo\WObj:=wObjWP5;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
    ENDPROC
    PROC white2_g1f3()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WK2_g1_up,v1000,z100,Servo\WObj:=wObjWK2;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WK2_2_g1_down,v1000,fine,Servo\WObj:=wObjWK2;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WK2_2_f3_up,v1000,z100,Servo\WObj:=wObjWK2;
        WaitTime 1;
        MoveJ WK2_2_f3_down,v1000,fine,Servo\WObj:=wObjWK2;
         
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WK2_2_f3_up,v1000,z100,Servo\WObj:=wObjWK2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
    ENDPROC
    PROC white3_f1b5()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WB2_3_f1_up,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WB2_3_f1_down,v1000,fine,Servo\WObj:=wObjWB2;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WB2_3_f1_up,v1000,fine,Servo\WObj:=wObjWB2;
        MoveJ WB2_3_b5_up,v1000,fine,Servo\WObj:=wObjWB2;
        MoveJ WB2_3_b5_down,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WB2_3_b5_up,v1000,fine,Servo\WObj:=wObjWB2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
    ENDPROC
    PROC white4_b5a4()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WB2_3_b5_up,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WB2_3_b5_down,v1000,fine,Servo\WObj:=wObjWB2;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WB2_4_down,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WB2_4_up,v1000,fine,Servo\WObj:=wObjWB2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC white5_a4b3()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WB2_4_up,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WB2_4_down,v1000,fine,Servo\WObj:=wObjWB2;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WB2_5_B3_UP,v1000,fine,Servo\WObj:=wObjWB2;
        MoveJ WB2_5_down,v1000,fine,Servo\WObj:=wObjWB2;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WB2_5_B3_UP,v1000,fine,Servo\WObj:=wObjWB2;
        WaitTime 1;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC white6_takeblackk1_f3d4()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WK2_2_f3_up,v1000,fine,Servo\WObj:=wObjWK2;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ WK2_2_f3_down,v1000,fine,Servo\WObj:=wObjWK2;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ WK2_6_d4up,v1000,fine,Servo\WObj:=wObjWK2;
        MoveJ WK2_6_D4down,v1000,fine,Servo\WObj:=wObjWK2;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WK2_6_d4up,v1000,fine,Servo\WObj:=wObjWK2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
   PROC white7_castle_e1g1_h1f1()
    ! Start safe
    SetDO RightGripper_Open,0;
    SetDO RightGripperClose,0;

    ! Pick king at e1
    MoveJ king_e1_up,v1000,fine,Servo\WObj:=wObjKing;
    SetDO RightGripper_Open,1;
    WaitTime 2;
    MoveJ King_e1_down,v1000,fine,Servo\WObj:=wObjKing;
    WaitTime 1;
    SetDO RightGripper_Open,0;
    SetDO RightGripperClose,1;
    WaitTime 1;
    MoveJ king_e1_up,v1000,fine,Servo\WObj:=wObjKing;

    ! Place king at g1
    WaitTime 3;
    MoveJ WKing_7_g1_up,v1000,fine,Servo\WObj:=wObjKing;
    WaitTime 1;
    MoveJ WKing_7_g1_down,v1000,fine,Servo\WObj:=wObjKing;

    ! Pick rook at h1
    WaitTime 1;
    SetDO RightGripperClose,0;
    SetDO RightGripper_Open,1;
    WaitTime 1;
    MoveJ WR2_7_h1_up,v1000,fine,Servo\WObj:=wObjWR2;
    WaitTime 1;
    MoveJ WR2_7_h1_down,v1000,fine,Servo\WObj:=wObjWR2;
    SetDO RightGripper_Open,0;
    SetDO RightGripperClose,1;
    WaitTime 1;
    WaitTime 1;
    MoveJ WR2_7_h1_up,v1000,fine,Servo\WObj:=wObjWR2;

    ! Place rook at f1
    MoveJ WR2_7_f1_up,v1000,fine,Servo\WObj:=wObjWR2;
    MoveJ WR2_7_f1_down,v1000,fine,Servo\WObj:=wObjWR2;
    SetDO RightGripper_Open,1;
    WaitTime 1;
    MoveJ WR2_7_f1_up,v1000,fine,Servo\WObj:=wObjWR2;
    WaitTime 1;
    MoveJ WR2_7_f1_up,v1000,fine,Servo\WObj:=wObjWR2;

    WaitTime 1;
    MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
ENDPROC

    PROC white8_d1f3()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ queen_2_up,v1000,fine,Servo\WObj:=wObjQueen;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ queen_1_down,v1000,fine,Servo\WObj:=wObjQueen;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 1;
        MoveJ queen_2_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ wqueen_8_f3_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ wqueen_8_f3_down,v1000,fine,Servo\WObj:=wObjQueen;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ wqueen_8_f3_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC white9_f3f7()
        SetDO RightGripperClose,0;
        SetDO RightGripper_Open,1;
        MoveJ wqueen_8_f3_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ wqueen_8_f3_down,v1000,fine,Servo\WObj:=wObjQueen;
        WaitTime 1;
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,1;
        WaitTime 3;
        MoveJ wqueen_8_f3_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ wqueen_9_f7_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ wqueen_9_f7_down,v1000,fine,Servo\WObj:=wObjQueen;
        WaitTime 1;
        SetDO RightGripperClose,0;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ wqueen_9_f7_up,v1000,fine,Servo\WObj:=wObjQueen;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;
        SetDO RightGripper_Open,0;

    ENDPROC
    PROC white_removek2()
        SetDO RightGripper_Open,0;
        SetDO RightGripperClose,0;
        MoveJ WK2_6_d4up,v1000,fine,Servo\WObj:=wObjWK2;
        SetDO RightGripper_Open,1;
        WaitTime 1;
        MoveJ WK2_6_D4down,v1000,fine,Servo\WObj:=wObjWK2;
        WaitTime 1;
        SetDO RightGripperClose,1;
        SetDO RightGripper_Open,0;
        WaitTime 3;
        MoveJ remove_knight_up,v1000,fine,Servo\WObj:=wObjWK2;
        MoveJ remove_knight_down,v1000,fine,Servo\WObj:=wObjWK2;
        WaitTime 1;
        SetDO RightGripperClose,0;
        SetDO RightGripper_Open,1;
        WaitTime 2;
        MoveJ Home,v1000,fine,Servo\WObj:=wobj0;

    ENDPROC
    PROC temp()
    
    ENDPROC

    !
    ! Main simulation of white game simulation incorporates signals doBlackDone to notify white that the move has completed and wait until doWhiteDone
    ! 
    PROC main_withWaits()
        SetDO doWhiteDone,0;
        WaitTime 2;
        white1_e2e5;
        Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
         WaitUntil doBlackDone = 1;
        
        white2_g1f3;
        Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
         
        white3_f1b5;
        Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
         
        white4_b5a4;
        Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
        white5_a4b3;
           Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
        
        
        white6_takeblackk1_f3d4;
         WaitTime 2;
         white_removek2;
         Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
        
        white7_castle_e1g1_h1f1;
         Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
        white8_d1f3;
         Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
        white9_f3f7;
        Set doWhiteDone;
        WaitTime 2;
        SetDO doWhiteDone,0;
        WaitUntil doBlackDone = 1;
    ENDPROC
    PROC main_wait()

    ENDPROC
ENDMODULE
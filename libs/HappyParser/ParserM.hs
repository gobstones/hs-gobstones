module ParserM where
import Char
import SourceLang

-- parser produced by Happy Version 1.17

data HappyAbsSyn t8 t25 t26 t27 t28 t29 t30 t31 t32 t41 t42 t43 t45
	= HappyTerminal Token
	| HappyErrorToken Int
	| HappyAbsSyn4 (Gobstones)
	| HappyAbsSyn6 (GMacro)
	| HappyAbsSyn7 (([GCmd], Maybe [VbleName]))
	| HappyAbsSyn8 t8
	| HappyAbsSyn9 ([GCmd])
	| HappyAbsSyn10 (([GCmd],[GExp]))
	| HappyAbsSyn11 (([GCmd],Maybe [VbleName]))
	| HappyAbsSyn14 (GCmd)
	| HappyAbsSyn16 ((ProcName,[GExp]))
	| HappyAbsSyn17 ((FuncName,[GExp]))
	| HappyAbsSyn18 ([GExp])
	| HappyAbsSyn20 ((GExp,GExp))
	| HappyAbsSyn21 ([Either ([GValue], GBlock) GBlock])
	| HappyAbsSyn22 ([GValue])
	| HappyAbsSyn23 (GExp)
	| HappyAbsSyn25 t25
	| HappyAbsSyn26 t26
	| HappyAbsSyn27 t27
	| HappyAbsSyn28 t28
	| HappyAbsSyn29 t29
	| HappyAbsSyn30 t30
	| HappyAbsSyn31 t31
	| HappyAbsSyn32 t32
	| HappyAbsSyn33 (RelOp)
	| HappyAbsSyn34 (ArithOp)
	| HappyAbsSyn36 (GValue)
	| HappyAbsSyn41 t41
	| HappyAbsSyn42 t42
	| HappyAbsSyn43 t43
	| HappyAbsSyn44 ([String])
	| HappyAbsSyn45 t45

action_0 (87) = happyShift action_5
action_0 (88) = happyShift action_6
action_0 (4) = happyGoto action_7
action_0 (5) = happyGoto action_2
action_0 (6) = happyGoto action_3
action_0 (7) = happyGoto action_4
action_0 _ = happyFail

action_1 (87) = happyShift action_5
action_1 (88) = happyShift action_6
action_1 (5) = happyGoto action_2
action_1 (6) = happyGoto action_3
action_1 (7) = happyGoto action_4
action_1 _ = happyFail

action_2 _ = happyReduce_1

action_3 (87) = happyShift action_5
action_3 (88) = happyShift action_6
action_3 (5) = happyGoto action_13
action_3 (6) = happyGoto action_3
action_3 (7) = happyGoto action_4
action_3 _ = happyFail

action_4 _ = happyReduce_2

action_5 (49) = happyShift action_11
action_5 (90) = happyShift action_12
action_5 (43) = happyGoto action_10
action_5 _ = happyFail

action_6 (49) = happyShift action_9
action_6 (42) = happyGoto action_8
action_6 _ = happyFail

action_7 (112) = happyAccept
action_7 _ = happyFail

action_8 (54) = happyShift action_17
action_8 (8) = happyGoto action_18
action_8 (44) = happyGoto action_16
action_8 _ = happyFail

action_9 _ = happyReduce_103

action_10 (54) = happyShift action_17
action_10 (8) = happyGoto action_15
action_10 (44) = happyGoto action_16
action_10 _ = happyFail

action_11 _ = happyReduce_104

action_12 (54) = happyShift action_14
action_12 _ = happyFail

action_13 _ = happyReduce_3

action_14 (55) = happyShift action_27
action_14 _ = happyFail

action_15 (56) = happyShift action_26
action_15 (9) = happyGoto action_25
action_15 _ = happyFail

action_16 _ = happyReduce_7

action_17 (49) = happyShift action_23
action_17 (55) = happyShift action_24
action_17 (41) = happyGoto action_21
action_17 (45) = happyGoto action_22
action_17 _ = happyFail

action_18 (56) = happyShift action_20
action_18 (10) = happyGoto action_19
action_18 _ = happyFail

action_19 _ = happyReduce_5

action_20 (49) = happyShift action_39
action_20 (54) = happyShift action_17
action_20 (56) = happyShift action_40
action_20 (77) = happyShift action_41
action_20 (80) = happyShift action_42
action_20 (82) = happyShift action_43
action_20 (84) = happyShift action_44
action_20 (85) = happyShift action_45
action_20 (86) = happyShift action_46
action_20 (91) = happyShift action_47
action_20 (92) = happyShift action_48
action_20 (93) = happyShift action_49
action_20 (94) = happyShift action_50
action_20 (95) = happyShift action_51
action_20 (12) = happyGoto action_30
action_20 (13) = happyGoto action_54
action_20 (14) = happyGoto action_32
action_20 (15) = happyGoto action_33
action_20 (16) = happyGoto action_34
action_20 (19) = happyGoto action_35
action_20 (41) = happyGoto action_36
action_20 (43) = happyGoto action_37
action_20 (44) = happyGoto action_38
action_20 _ = happyReduce_16

action_21 (60) = happyShift action_53
action_21 _ = happyReduce_107

action_22 (55) = happyShift action_52
action_22 _ = happyFail

action_23 _ = happyReduce_102

action_24 _ = happyReduce_105

action_25 _ = happyReduce_4

action_26 (49) = happyShift action_39
action_26 (54) = happyShift action_17
action_26 (56) = happyShift action_40
action_26 (77) = happyShift action_41
action_26 (80) = happyShift action_42
action_26 (82) = happyShift action_43
action_26 (84) = happyShift action_44
action_26 (85) = happyShift action_45
action_26 (86) = happyShift action_46
action_26 (91) = happyShift action_47
action_26 (92) = happyShift action_48
action_26 (93) = happyShift action_49
action_26 (94) = happyShift action_50
action_26 (95) = happyShift action_51
action_26 (12) = happyGoto action_30
action_26 (13) = happyGoto action_31
action_26 (14) = happyGoto action_32
action_26 (15) = happyGoto action_33
action_26 (16) = happyGoto action_34
action_26 (19) = happyGoto action_35
action_26 (41) = happyGoto action_36
action_26 (43) = happyGoto action_37
action_26 (44) = happyGoto action_38
action_26 _ = happyReduce_16

action_27 (56) = happyShift action_29
action_27 (11) = happyGoto action_28
action_27 _ = happyFail

action_28 _ = happyReduce_6

action_29 (49) = happyShift action_39
action_29 (54) = happyShift action_17
action_29 (56) = happyShift action_40
action_29 (77) = happyShift action_41
action_29 (80) = happyShift action_42
action_29 (82) = happyShift action_43
action_29 (84) = happyShift action_44
action_29 (85) = happyShift action_45
action_29 (86) = happyShift action_46
action_29 (91) = happyShift action_47
action_29 (92) = happyShift action_48
action_29 (93) = happyShift action_49
action_29 (94) = happyShift action_50
action_29 (95) = happyShift action_51
action_29 (12) = happyGoto action_30
action_29 (13) = happyGoto action_75
action_29 (14) = happyGoto action_32
action_29 (15) = happyGoto action_33
action_29 (16) = happyGoto action_34
action_29 (19) = happyGoto action_35
action_29 (41) = happyGoto action_36
action_29 (43) = happyGoto action_37
action_29 (44) = happyGoto action_38
action_29 _ = happyReduce_16

action_30 _ = happyReduce_37

action_31 (57) = happyShift action_74
action_31 _ = happyFail

action_32 (59) = happyShift action_73
action_32 _ = happyFail

action_33 _ = happyReduce_17

action_34 _ = happyReduce_26

action_35 _ = happyReduce_18

action_36 (73) = happyShift action_72
action_36 _ = happyFail

action_37 (54) = happyShift action_71
action_37 (18) = happyGoto action_69
action_37 (46) = happyGoto action_70
action_37 _ = happyFail

action_38 (73) = happyShift action_68
action_38 _ = happyFail

action_39 (73) = happyReduce_102
action_39 _ = happyReduce_104

action_40 (49) = happyShift action_39
action_40 (54) = happyShift action_17
action_40 (56) = happyShift action_40
action_40 (77) = happyShift action_41
action_40 (80) = happyShift action_42
action_40 (82) = happyShift action_43
action_40 (84) = happyShift action_44
action_40 (85) = happyShift action_45
action_40 (86) = happyShift action_46
action_40 (91) = happyShift action_47
action_40 (92) = happyShift action_48
action_40 (93) = happyShift action_49
action_40 (94) = happyShift action_50
action_40 (95) = happyShift action_51
action_40 (12) = happyGoto action_30
action_40 (13) = happyGoto action_67
action_40 (14) = happyGoto action_32
action_40 (15) = happyGoto action_33
action_40 (16) = happyGoto action_34
action_40 (19) = happyGoto action_35
action_40 (41) = happyGoto action_36
action_40 (43) = happyGoto action_37
action_40 (44) = happyGoto action_38
action_40 _ = happyReduce_16

action_41 (54) = happyShift action_66
action_41 _ = happyFail

action_42 (54) = happyShift action_65
action_42 _ = happyFail

action_43 (49) = happyShift action_23
action_43 (41) = happyGoto action_64
action_43 _ = happyFail

action_44 (54) = happyShift action_63
action_44 _ = happyFail

action_45 _ = happyReduce_19

action_46 (54) = happyShift action_62
action_46 _ = happyFail

action_47 (54) = happyShift action_61
action_47 _ = happyFail

action_48 (54) = happyShift action_60
action_48 _ = happyFail

action_49 (54) = happyShift action_59
action_49 _ = happyFail

action_50 (54) = happyShift action_58
action_50 _ = happyFail

action_51 (54) = happyShift action_57
action_51 _ = happyFail

action_52 _ = happyReduce_106

action_53 (49) = happyShift action_23
action_53 (41) = happyGoto action_21
action_53 (45) = happyGoto action_56
action_53 _ = happyFail

action_54 (89) = happyShift action_55
action_54 _ = happyFail

action_55 (54) = happyShift action_71
action_55 (46) = happyGoto action_129
action_55 _ = happyFail

action_56 _ = happyReduce_108

action_57 (55) = happyShift action_128
action_57 _ = happyFail

action_58 (55) = happyShift action_127
action_58 _ = happyFail

action_59 (48) = happyShift action_92
action_59 (49) = happyShift action_93
action_59 (51) = happyShift action_94
action_59 (52) = happyShift action_95
action_59 (53) = happyShift action_96
action_59 (54) = happyShift action_97
action_59 (62) = happyShift action_98
action_59 (79) = happyShift action_99
action_59 (98) = happyShift action_100
action_59 (99) = happyShift action_101
action_59 (100) = happyShift action_102
action_59 (101) = happyShift action_103
action_59 (102) = happyShift action_104
action_59 (103) = happyShift action_105
action_59 (104) = happyShift action_106
action_59 (105) = happyShift action_107
action_59 (106) = happyShift action_108
action_59 (107) = happyShift action_109
action_59 (108) = happyShift action_110
action_59 (109) = happyShift action_111
action_59 (110) = happyShift action_112
action_59 (111) = happyShift action_113
action_59 (17) = happyGoto action_79
action_59 (23) = happyGoto action_126
action_59 (24) = happyGoto action_81
action_59 (25) = happyGoto action_82
action_59 (26) = happyGoto action_83
action_59 (27) = happyGoto action_84
action_59 (28) = happyGoto action_85
action_59 (29) = happyGoto action_86
action_59 (30) = happyGoto action_87
action_59 (31) = happyGoto action_88
action_59 (32) = happyGoto action_89
action_59 (41) = happyGoto action_90
action_59 (42) = happyGoto action_91
action_59 _ = happyFail

action_60 (48) = happyShift action_92
action_60 (49) = happyShift action_93
action_60 (51) = happyShift action_94
action_60 (52) = happyShift action_95
action_60 (53) = happyShift action_96
action_60 (54) = happyShift action_97
action_60 (62) = happyShift action_98
action_60 (79) = happyShift action_99
action_60 (98) = happyShift action_100
action_60 (99) = happyShift action_101
action_60 (100) = happyShift action_102
action_60 (101) = happyShift action_103
action_60 (102) = happyShift action_104
action_60 (103) = happyShift action_105
action_60 (104) = happyShift action_106
action_60 (105) = happyShift action_107
action_60 (106) = happyShift action_108
action_60 (107) = happyShift action_109
action_60 (108) = happyShift action_110
action_60 (109) = happyShift action_111
action_60 (110) = happyShift action_112
action_60 (111) = happyShift action_113
action_60 (17) = happyGoto action_79
action_60 (23) = happyGoto action_125
action_60 (24) = happyGoto action_81
action_60 (25) = happyGoto action_82
action_60 (26) = happyGoto action_83
action_60 (27) = happyGoto action_84
action_60 (28) = happyGoto action_85
action_60 (29) = happyGoto action_86
action_60 (30) = happyGoto action_87
action_60 (31) = happyGoto action_88
action_60 (32) = happyGoto action_89
action_60 (41) = happyGoto action_90
action_60 (42) = happyGoto action_91
action_60 _ = happyFail

action_61 (48) = happyShift action_92
action_61 (49) = happyShift action_93
action_61 (51) = happyShift action_94
action_61 (52) = happyShift action_95
action_61 (53) = happyShift action_96
action_61 (54) = happyShift action_97
action_61 (62) = happyShift action_98
action_61 (79) = happyShift action_99
action_61 (98) = happyShift action_100
action_61 (99) = happyShift action_101
action_61 (100) = happyShift action_102
action_61 (101) = happyShift action_103
action_61 (102) = happyShift action_104
action_61 (103) = happyShift action_105
action_61 (104) = happyShift action_106
action_61 (105) = happyShift action_107
action_61 (106) = happyShift action_108
action_61 (107) = happyShift action_109
action_61 (108) = happyShift action_110
action_61 (109) = happyShift action_111
action_61 (110) = happyShift action_112
action_61 (111) = happyShift action_113
action_61 (17) = happyGoto action_79
action_61 (23) = happyGoto action_124
action_61 (24) = happyGoto action_81
action_61 (25) = happyGoto action_82
action_61 (26) = happyGoto action_83
action_61 (27) = happyGoto action_84
action_61 (28) = happyGoto action_85
action_61 (29) = happyGoto action_86
action_61 (30) = happyGoto action_87
action_61 (31) = happyGoto action_88
action_61 (32) = happyGoto action_89
action_61 (41) = happyGoto action_90
action_61 (42) = happyGoto action_91
action_61 _ = happyFail

action_62 (50) = happyShift action_123
action_62 _ = happyFail

action_63 (48) = happyShift action_92
action_63 (49) = happyShift action_93
action_63 (51) = happyShift action_94
action_63 (52) = happyShift action_95
action_63 (53) = happyShift action_96
action_63 (54) = happyShift action_97
action_63 (62) = happyShift action_98
action_63 (79) = happyShift action_99
action_63 (98) = happyShift action_100
action_63 (99) = happyShift action_101
action_63 (100) = happyShift action_102
action_63 (101) = happyShift action_103
action_63 (102) = happyShift action_104
action_63 (103) = happyShift action_105
action_63 (104) = happyShift action_106
action_63 (105) = happyShift action_107
action_63 (106) = happyShift action_108
action_63 (107) = happyShift action_109
action_63 (108) = happyShift action_110
action_63 (109) = happyShift action_111
action_63 (110) = happyShift action_112
action_63 (111) = happyShift action_113
action_63 (17) = happyGoto action_79
action_63 (23) = happyGoto action_122
action_63 (24) = happyGoto action_81
action_63 (25) = happyGoto action_82
action_63 (26) = happyGoto action_83
action_63 (27) = happyGoto action_84
action_63 (28) = happyGoto action_85
action_63 (29) = happyGoto action_86
action_63 (30) = happyGoto action_87
action_63 (31) = happyGoto action_88
action_63 (32) = happyGoto action_89
action_63 (41) = happyGoto action_90
action_63 (42) = happyGoto action_91
action_63 _ = happyFail

action_64 (83) = happyShift action_121
action_64 _ = happyFail

action_65 (48) = happyShift action_92
action_65 (49) = happyShift action_93
action_65 (51) = happyShift action_94
action_65 (52) = happyShift action_95
action_65 (53) = happyShift action_96
action_65 (54) = happyShift action_97
action_65 (62) = happyShift action_98
action_65 (79) = happyShift action_99
action_65 (98) = happyShift action_100
action_65 (99) = happyShift action_101
action_65 (100) = happyShift action_102
action_65 (101) = happyShift action_103
action_65 (102) = happyShift action_104
action_65 (103) = happyShift action_105
action_65 (104) = happyShift action_106
action_65 (105) = happyShift action_107
action_65 (106) = happyShift action_108
action_65 (107) = happyShift action_109
action_65 (108) = happyShift action_110
action_65 (109) = happyShift action_111
action_65 (110) = happyShift action_112
action_65 (111) = happyShift action_113
action_65 (17) = happyGoto action_79
action_65 (23) = happyGoto action_120
action_65 (24) = happyGoto action_81
action_65 (25) = happyGoto action_82
action_65 (26) = happyGoto action_83
action_65 (27) = happyGoto action_84
action_65 (28) = happyGoto action_85
action_65 (29) = happyGoto action_86
action_65 (30) = happyGoto action_87
action_65 (31) = happyGoto action_88
action_65 (32) = happyGoto action_89
action_65 (41) = happyGoto action_90
action_65 (42) = happyGoto action_91
action_65 _ = happyFail

action_66 (48) = happyShift action_92
action_66 (49) = happyShift action_93
action_66 (51) = happyShift action_94
action_66 (52) = happyShift action_95
action_66 (53) = happyShift action_96
action_66 (54) = happyShift action_97
action_66 (62) = happyShift action_98
action_66 (79) = happyShift action_99
action_66 (98) = happyShift action_100
action_66 (99) = happyShift action_101
action_66 (100) = happyShift action_102
action_66 (101) = happyShift action_103
action_66 (102) = happyShift action_104
action_66 (103) = happyShift action_105
action_66 (104) = happyShift action_106
action_66 (105) = happyShift action_107
action_66 (106) = happyShift action_108
action_66 (107) = happyShift action_109
action_66 (108) = happyShift action_110
action_66 (109) = happyShift action_111
action_66 (110) = happyShift action_112
action_66 (111) = happyShift action_113
action_66 (17) = happyGoto action_79
action_66 (23) = happyGoto action_119
action_66 (24) = happyGoto action_81
action_66 (25) = happyGoto action_82
action_66 (26) = happyGoto action_83
action_66 (27) = happyGoto action_84
action_66 (28) = happyGoto action_85
action_66 (29) = happyGoto action_86
action_66 (30) = happyGoto action_87
action_66 (31) = happyGoto action_88
action_66 (32) = happyGoto action_89
action_66 (41) = happyGoto action_90
action_66 (42) = happyGoto action_91
action_66 _ = happyFail

action_67 (57) = happyShift action_118
action_67 _ = happyFail

action_68 (49) = happyShift action_9
action_68 (17) = happyGoto action_117
action_68 (42) = happyGoto action_91
action_68 _ = happyFail

action_69 _ = happyReduce_29

action_70 _ = happyReduce_31

action_71 (48) = happyShift action_92
action_71 (49) = happyShift action_93
action_71 (51) = happyShift action_94
action_71 (52) = happyShift action_95
action_71 (53) = happyShift action_96
action_71 (54) = happyShift action_97
action_71 (55) = happyShift action_116
action_71 (62) = happyShift action_98
action_71 (79) = happyShift action_99
action_71 (98) = happyShift action_100
action_71 (99) = happyShift action_101
action_71 (100) = happyShift action_102
action_71 (101) = happyShift action_103
action_71 (102) = happyShift action_104
action_71 (103) = happyShift action_105
action_71 (104) = happyShift action_106
action_71 (105) = happyShift action_107
action_71 (106) = happyShift action_108
action_71 (107) = happyShift action_109
action_71 (108) = happyShift action_110
action_71 (109) = happyShift action_111
action_71 (110) = happyShift action_112
action_71 (111) = happyShift action_113
action_71 (17) = happyGoto action_79
action_71 (23) = happyGoto action_114
action_71 (24) = happyGoto action_81
action_71 (25) = happyGoto action_82
action_71 (26) = happyGoto action_83
action_71 (27) = happyGoto action_84
action_71 (28) = happyGoto action_85
action_71 (29) = happyGoto action_86
action_71 (30) = happyGoto action_87
action_71 (31) = happyGoto action_88
action_71 (32) = happyGoto action_89
action_71 (41) = happyGoto action_90
action_71 (42) = happyGoto action_91
action_71 (47) = happyGoto action_115
action_71 _ = happyFail

action_72 (48) = happyShift action_92
action_72 (49) = happyShift action_93
action_72 (51) = happyShift action_94
action_72 (52) = happyShift action_95
action_72 (53) = happyShift action_96
action_72 (54) = happyShift action_97
action_72 (62) = happyShift action_98
action_72 (79) = happyShift action_99
action_72 (98) = happyShift action_100
action_72 (99) = happyShift action_101
action_72 (100) = happyShift action_102
action_72 (101) = happyShift action_103
action_72 (102) = happyShift action_104
action_72 (103) = happyShift action_105
action_72 (104) = happyShift action_106
action_72 (105) = happyShift action_107
action_72 (106) = happyShift action_108
action_72 (107) = happyShift action_109
action_72 (108) = happyShift action_110
action_72 (109) = happyShift action_111
action_72 (110) = happyShift action_112
action_72 (111) = happyShift action_113
action_72 (17) = happyGoto action_79
action_72 (23) = happyGoto action_80
action_72 (24) = happyGoto action_81
action_72 (25) = happyGoto action_82
action_72 (26) = happyGoto action_83
action_72 (27) = happyGoto action_84
action_72 (28) = happyGoto action_85
action_72 (29) = happyGoto action_86
action_72 (30) = happyGoto action_87
action_72 (31) = happyGoto action_88
action_72 (32) = happyGoto action_89
action_72 (41) = happyGoto action_90
action_72 (42) = happyGoto action_91
action_72 _ = happyFail

action_73 (49) = happyShift action_39
action_73 (54) = happyShift action_17
action_73 (56) = happyShift action_40
action_73 (77) = happyShift action_41
action_73 (80) = happyShift action_42
action_73 (82) = happyShift action_43
action_73 (84) = happyShift action_44
action_73 (85) = happyShift action_45
action_73 (86) = happyShift action_46
action_73 (91) = happyShift action_47
action_73 (92) = happyShift action_48
action_73 (93) = happyShift action_49
action_73 (94) = happyShift action_50
action_73 (95) = happyShift action_51
action_73 (12) = happyGoto action_30
action_73 (13) = happyGoto action_78
action_73 (14) = happyGoto action_32
action_73 (15) = happyGoto action_33
action_73 (16) = happyGoto action_34
action_73 (19) = happyGoto action_35
action_73 (41) = happyGoto action_36
action_73 (43) = happyGoto action_37
action_73 (44) = happyGoto action_38
action_73 _ = happyReduce_16

action_74 _ = happyReduce_8

action_75 (57) = happyShift action_76
action_75 (89) = happyShift action_77
action_75 _ = happyFail

action_76 _ = happyReduce_11

action_77 (54) = happyShift action_17
action_77 (44) = happyGoto action_179
action_77 _ = happyFail

action_78 _ = happyReduce_15

action_79 _ = happyReduce_82

action_80 _ = happyReduce_27

action_81 _ = happyReduce_44

action_82 (71) = happyShift action_178
action_82 _ = happyReduce_45

action_83 (72) = happyShift action_177
action_83 _ = happyReduce_47

action_84 _ = happyReduce_50

action_85 (61) = happyShift action_169
action_85 (62) = happyShift action_170
action_85 (65) = happyShift action_171
action_85 (66) = happyShift action_172
action_85 (67) = happyShift action_173
action_85 (68) = happyShift action_174
action_85 (69) = happyShift action_175
action_85 (70) = happyShift action_176
action_85 (33) = happyGoto action_167
action_85 (34) = happyGoto action_168
action_85 _ = happyReduce_51

action_86 (63) = happyShift action_165
action_86 (64) = happyShift action_166
action_86 _ = happyReduce_53

action_87 _ = happyReduce_55

action_88 (76) = happyShift action_162
action_88 (96) = happyShift action_163
action_88 (97) = happyShift action_164
action_88 (35) = happyGoto action_161
action_88 _ = happyReduce_58

action_89 _ = happyReduce_60

action_90 _ = happyReduce_62

action_91 (54) = happyShift action_71
action_91 (18) = happyGoto action_160
action_91 (46) = happyGoto action_70
action_91 _ = happyFail

action_92 _ = happyReduce_63

action_93 (55) = happyReduce_102
action_93 (56) = happyReduce_102
action_93 (59) = happyReduce_102
action_93 (60) = happyReduce_102
action_93 (61) = happyReduce_102
action_93 (62) = happyReduce_102
action_93 (63) = happyReduce_102
action_93 (64) = happyReduce_102
action_93 (65) = happyReduce_102
action_93 (66) = happyReduce_102
action_93 (67) = happyReduce_102
action_93 (68) = happyReduce_102
action_93 (69) = happyReduce_102
action_93 (70) = happyReduce_102
action_93 (71) = happyReduce_102
action_93 (72) = happyReduce_102
action_93 (74) = happyReduce_102
action_93 (76) = happyReduce_102
action_93 (96) = happyReduce_102
action_93 (97) = happyReduce_102
action_93 _ = happyReduce_103

action_94 _ = happyReduce_64

action_95 _ = happyReduce_65

action_96 _ = happyReduce_66

action_97 (48) = happyShift action_92
action_97 (49) = happyShift action_93
action_97 (51) = happyShift action_94
action_97 (52) = happyShift action_95
action_97 (53) = happyShift action_96
action_97 (54) = happyShift action_97
action_97 (62) = happyShift action_98
action_97 (79) = happyShift action_99
action_97 (98) = happyShift action_100
action_97 (99) = happyShift action_101
action_97 (100) = happyShift action_102
action_97 (101) = happyShift action_103
action_97 (102) = happyShift action_104
action_97 (103) = happyShift action_105
action_97 (104) = happyShift action_106
action_97 (105) = happyShift action_107
action_97 (106) = happyShift action_108
action_97 (107) = happyShift action_109
action_97 (108) = happyShift action_110
action_97 (109) = happyShift action_111
action_97 (110) = happyShift action_112
action_97 (111) = happyShift action_113
action_97 (17) = happyGoto action_79
action_97 (23) = happyGoto action_159
action_97 (24) = happyGoto action_81
action_97 (25) = happyGoto action_82
action_97 (26) = happyGoto action_83
action_97 (27) = happyGoto action_84
action_97 (28) = happyGoto action_85
action_97 (29) = happyGoto action_86
action_97 (30) = happyGoto action_87
action_97 (31) = happyGoto action_88
action_97 (32) = happyGoto action_89
action_97 (41) = happyGoto action_90
action_97 (42) = happyGoto action_91
action_97 _ = happyFail

action_98 (48) = happyShift action_92
action_98 (49) = happyShift action_93
action_98 (51) = happyShift action_94
action_98 (52) = happyShift action_95
action_98 (53) = happyShift action_96
action_98 (54) = happyShift action_97
action_98 (62) = happyShift action_98
action_98 (98) = happyShift action_100
action_98 (99) = happyShift action_101
action_98 (100) = happyShift action_102
action_98 (101) = happyShift action_103
action_98 (102) = happyShift action_104
action_98 (103) = happyShift action_105
action_98 (104) = happyShift action_106
action_98 (105) = happyShift action_107
action_98 (106) = happyShift action_108
action_98 (107) = happyShift action_109
action_98 (108) = happyShift action_110
action_98 (109) = happyShift action_111
action_98 (110) = happyShift action_112
action_98 (111) = happyShift action_113
action_98 (17) = happyGoto action_79
action_98 (32) = happyGoto action_158
action_98 (41) = happyGoto action_90
action_98 (42) = happyGoto action_91
action_98 _ = happyFail

action_99 (48) = happyShift action_92
action_99 (49) = happyShift action_93
action_99 (51) = happyShift action_94
action_99 (52) = happyShift action_95
action_99 (53) = happyShift action_96
action_99 (54) = happyShift action_97
action_99 (62) = happyShift action_98
action_99 (98) = happyShift action_100
action_99 (99) = happyShift action_101
action_99 (100) = happyShift action_102
action_99 (101) = happyShift action_103
action_99 (102) = happyShift action_104
action_99 (103) = happyShift action_105
action_99 (104) = happyShift action_106
action_99 (105) = happyShift action_107
action_99 (106) = happyShift action_108
action_99 (107) = happyShift action_109
action_99 (108) = happyShift action_110
action_99 (109) = happyShift action_111
action_99 (110) = happyShift action_112
action_99 (111) = happyShift action_113
action_99 (17) = happyGoto action_79
action_99 (27) = happyGoto action_157
action_99 (28) = happyGoto action_85
action_99 (29) = happyGoto action_86
action_99 (30) = happyGoto action_87
action_99 (31) = happyGoto action_88
action_99 (32) = happyGoto action_89
action_99 (41) = happyGoto action_90
action_99 (42) = happyGoto action_91
action_99 _ = happyFail

action_100 (54) = happyShift action_156
action_100 _ = happyFail

action_101 (54) = happyShift action_155
action_101 _ = happyFail

action_102 (54) = happyShift action_154
action_102 _ = happyFail

action_103 (54) = happyShift action_153
action_103 _ = happyFail

action_104 (54) = happyShift action_152
action_104 _ = happyFail

action_105 (54) = happyShift action_151
action_105 _ = happyFail

action_106 (54) = happyShift action_150
action_106 _ = happyFail

action_107 (54) = happyShift action_149
action_107 _ = happyFail

action_108 (54) = happyShift action_148
action_108 _ = happyFail

action_109 (54) = happyShift action_147
action_109 _ = happyFail

action_110 (54) = happyShift action_146
action_110 _ = happyFail

action_111 (54) = happyShift action_145
action_111 _ = happyFail

action_112 (54) = happyShift action_144
action_112 _ = happyFail

action_113 (54) = happyShift action_143
action_113 _ = happyFail

action_114 (60) = happyShift action_142
action_114 _ = happyReduce_111

action_115 (55) = happyShift action_141
action_115 _ = happyFail

action_116 _ = happyReduce_109

action_117 _ = happyReduce_28

action_118 _ = happyReduce_14

action_119 (55) = happyShift action_140
action_119 _ = happyFail

action_120 (55) = happyShift action_139
action_120 _ = happyFail

action_121 (48) = happyShift action_92
action_121 (49) = happyShift action_93
action_121 (51) = happyShift action_94
action_121 (52) = happyShift action_95
action_121 (53) = happyShift action_96
action_121 (54) = happyShift action_97
action_121 (62) = happyShift action_98
action_121 (79) = happyShift action_99
action_121 (98) = happyShift action_100
action_121 (99) = happyShift action_101
action_121 (100) = happyShift action_102
action_121 (101) = happyShift action_103
action_121 (102) = happyShift action_104
action_121 (103) = happyShift action_105
action_121 (104) = happyShift action_106
action_121 (105) = happyShift action_107
action_121 (106) = happyShift action_108
action_121 (107) = happyShift action_109
action_121 (108) = happyShift action_110
action_121 (109) = happyShift action_111
action_121 (110) = happyShift action_112
action_121 (111) = happyShift action_113
action_121 (17) = happyGoto action_79
action_121 (20) = happyGoto action_137
action_121 (23) = happyGoto action_138
action_121 (24) = happyGoto action_81
action_121 (25) = happyGoto action_82
action_121 (26) = happyGoto action_83
action_121 (27) = happyGoto action_84
action_121 (28) = happyGoto action_85
action_121 (29) = happyGoto action_86
action_121 (30) = happyGoto action_87
action_121 (31) = happyGoto action_88
action_121 (32) = happyGoto action_89
action_121 (41) = happyGoto action_90
action_121 (42) = happyGoto action_91
action_121 _ = happyFail

action_122 (55) = happyShift action_136
action_122 _ = happyFail

action_123 (55) = happyShift action_135
action_123 _ = happyFail

action_124 (55) = happyShift action_134
action_124 _ = happyFail

action_125 (55) = happyShift action_133
action_125 _ = happyFail

action_126 (55) = happyShift action_132
action_126 _ = happyFail

action_127 _ = happyReduce_24

action_128 _ = happyReduce_25

action_129 (57) = happyShift action_130
action_129 (59) = happyShift action_131
action_129 _ = happyFail

action_130 _ = happyReduce_10

action_131 (57) = happyShift action_211
action_131 _ = happyFail

action_132 _ = happyReduce_22

action_133 _ = happyReduce_21

action_134 _ = happyReduce_23

action_135 _ = happyReduce_20

action_136 (56) = happyShift action_40
action_136 (12) = happyGoto action_210
action_136 _ = happyFail

action_137 (56) = happyShift action_40
action_137 (12) = happyGoto action_209
action_137 _ = happyFail

action_138 (74) = happyShift action_208
action_138 _ = happyFail

action_139 (81) = happyShift action_207
action_139 _ = happyFail

action_140 (56) = happyShift action_40
action_140 (12) = happyGoto action_206
action_140 _ = happyFail

action_141 _ = happyReduce_110

action_142 (48) = happyShift action_92
action_142 (49) = happyShift action_93
action_142 (51) = happyShift action_94
action_142 (52) = happyShift action_95
action_142 (53) = happyShift action_96
action_142 (54) = happyShift action_97
action_142 (62) = happyShift action_98
action_142 (79) = happyShift action_99
action_142 (98) = happyShift action_100
action_142 (99) = happyShift action_101
action_142 (100) = happyShift action_102
action_142 (101) = happyShift action_103
action_142 (102) = happyShift action_104
action_142 (103) = happyShift action_105
action_142 (104) = happyShift action_106
action_142 (105) = happyShift action_107
action_142 (106) = happyShift action_108
action_142 (107) = happyShift action_109
action_142 (108) = happyShift action_110
action_142 (109) = happyShift action_111
action_142 (110) = happyShift action_112
action_142 (111) = happyShift action_113
action_142 (17) = happyGoto action_79
action_142 (23) = happyGoto action_114
action_142 (24) = happyGoto action_81
action_142 (25) = happyGoto action_82
action_142 (26) = happyGoto action_83
action_142 (27) = happyGoto action_84
action_142 (28) = happyGoto action_85
action_142 (29) = happyGoto action_86
action_142 (30) = happyGoto action_87
action_142 (31) = happyGoto action_88
action_142 (32) = happyGoto action_89
action_142 (41) = happyGoto action_90
action_142 (42) = happyGoto action_91
action_142 (47) = happyGoto action_205
action_142 _ = happyFail

action_143 (55) = happyShift action_204
action_143 _ = happyFail

action_144 (55) = happyShift action_203
action_144 _ = happyFail

action_145 (55) = happyShift action_202
action_145 _ = happyFail

action_146 (55) = happyShift action_201
action_146 _ = happyFail

action_147 (55) = happyShift action_200
action_147 _ = happyFail

action_148 (55) = happyShift action_199
action_148 _ = happyFail

action_149 (48) = happyShift action_92
action_149 (49) = happyShift action_93
action_149 (51) = happyShift action_94
action_149 (52) = happyShift action_95
action_149 (53) = happyShift action_96
action_149 (54) = happyShift action_97
action_149 (62) = happyShift action_98
action_149 (79) = happyShift action_99
action_149 (98) = happyShift action_100
action_149 (99) = happyShift action_101
action_149 (100) = happyShift action_102
action_149 (101) = happyShift action_103
action_149 (102) = happyShift action_104
action_149 (103) = happyShift action_105
action_149 (104) = happyShift action_106
action_149 (105) = happyShift action_107
action_149 (106) = happyShift action_108
action_149 (107) = happyShift action_109
action_149 (108) = happyShift action_110
action_149 (109) = happyShift action_111
action_149 (110) = happyShift action_112
action_149 (111) = happyShift action_113
action_149 (17) = happyGoto action_79
action_149 (23) = happyGoto action_198
action_149 (24) = happyGoto action_81
action_149 (25) = happyGoto action_82
action_149 (26) = happyGoto action_83
action_149 (27) = happyGoto action_84
action_149 (28) = happyGoto action_85
action_149 (29) = happyGoto action_86
action_149 (30) = happyGoto action_87
action_149 (31) = happyGoto action_88
action_149 (32) = happyGoto action_89
action_149 (41) = happyGoto action_90
action_149 (42) = happyGoto action_91
action_149 _ = happyFail

action_150 (48) = happyShift action_92
action_150 (49) = happyShift action_93
action_150 (51) = happyShift action_94
action_150 (52) = happyShift action_95
action_150 (53) = happyShift action_96
action_150 (54) = happyShift action_97
action_150 (62) = happyShift action_98
action_150 (79) = happyShift action_99
action_150 (98) = happyShift action_100
action_150 (99) = happyShift action_101
action_150 (100) = happyShift action_102
action_150 (101) = happyShift action_103
action_150 (102) = happyShift action_104
action_150 (103) = happyShift action_105
action_150 (104) = happyShift action_106
action_150 (105) = happyShift action_107
action_150 (106) = happyShift action_108
action_150 (107) = happyShift action_109
action_150 (108) = happyShift action_110
action_150 (109) = happyShift action_111
action_150 (110) = happyShift action_112
action_150 (111) = happyShift action_113
action_150 (17) = happyGoto action_79
action_150 (23) = happyGoto action_197
action_150 (24) = happyGoto action_81
action_150 (25) = happyGoto action_82
action_150 (26) = happyGoto action_83
action_150 (27) = happyGoto action_84
action_150 (28) = happyGoto action_85
action_150 (29) = happyGoto action_86
action_150 (30) = happyGoto action_87
action_150 (31) = happyGoto action_88
action_150 (32) = happyGoto action_89
action_150 (41) = happyGoto action_90
action_150 (42) = happyGoto action_91
action_150 _ = happyFail

action_151 (48) = happyShift action_92
action_151 (49) = happyShift action_93
action_151 (51) = happyShift action_94
action_151 (52) = happyShift action_95
action_151 (53) = happyShift action_96
action_151 (54) = happyShift action_97
action_151 (62) = happyShift action_98
action_151 (79) = happyShift action_99
action_151 (98) = happyShift action_100
action_151 (99) = happyShift action_101
action_151 (100) = happyShift action_102
action_151 (101) = happyShift action_103
action_151 (102) = happyShift action_104
action_151 (103) = happyShift action_105
action_151 (104) = happyShift action_106
action_151 (105) = happyShift action_107
action_151 (106) = happyShift action_108
action_151 (107) = happyShift action_109
action_151 (108) = happyShift action_110
action_151 (109) = happyShift action_111
action_151 (110) = happyShift action_112
action_151 (111) = happyShift action_113
action_151 (17) = happyGoto action_79
action_151 (23) = happyGoto action_196
action_151 (24) = happyGoto action_81
action_151 (25) = happyGoto action_82
action_151 (26) = happyGoto action_83
action_151 (27) = happyGoto action_84
action_151 (28) = happyGoto action_85
action_151 (29) = happyGoto action_86
action_151 (30) = happyGoto action_87
action_151 (31) = happyGoto action_88
action_151 (32) = happyGoto action_89
action_151 (41) = happyGoto action_90
action_151 (42) = happyGoto action_91
action_151 _ = happyFail

action_152 (55) = happyShift action_195
action_152 _ = happyFail

action_153 (55) = happyShift action_194
action_153 _ = happyFail

action_154 (48) = happyShift action_92
action_154 (49) = happyShift action_93
action_154 (51) = happyShift action_94
action_154 (52) = happyShift action_95
action_154 (53) = happyShift action_96
action_154 (54) = happyShift action_97
action_154 (62) = happyShift action_98
action_154 (79) = happyShift action_99
action_154 (98) = happyShift action_100
action_154 (99) = happyShift action_101
action_154 (100) = happyShift action_102
action_154 (101) = happyShift action_103
action_154 (102) = happyShift action_104
action_154 (103) = happyShift action_105
action_154 (104) = happyShift action_106
action_154 (105) = happyShift action_107
action_154 (106) = happyShift action_108
action_154 (107) = happyShift action_109
action_154 (108) = happyShift action_110
action_154 (109) = happyShift action_111
action_154 (110) = happyShift action_112
action_154 (111) = happyShift action_113
action_154 (17) = happyGoto action_79
action_154 (23) = happyGoto action_193
action_154 (24) = happyGoto action_81
action_154 (25) = happyGoto action_82
action_154 (26) = happyGoto action_83
action_154 (27) = happyGoto action_84
action_154 (28) = happyGoto action_85
action_154 (29) = happyGoto action_86
action_154 (30) = happyGoto action_87
action_154 (31) = happyGoto action_88
action_154 (32) = happyGoto action_89
action_154 (41) = happyGoto action_90
action_154 (42) = happyGoto action_91
action_154 _ = happyFail

action_155 (48) = happyShift action_92
action_155 (49) = happyShift action_93
action_155 (51) = happyShift action_94
action_155 (52) = happyShift action_95
action_155 (53) = happyShift action_96
action_155 (54) = happyShift action_97
action_155 (62) = happyShift action_98
action_155 (79) = happyShift action_99
action_155 (98) = happyShift action_100
action_155 (99) = happyShift action_101
action_155 (100) = happyShift action_102
action_155 (101) = happyShift action_103
action_155 (102) = happyShift action_104
action_155 (103) = happyShift action_105
action_155 (104) = happyShift action_106
action_155 (105) = happyShift action_107
action_155 (106) = happyShift action_108
action_155 (107) = happyShift action_109
action_155 (108) = happyShift action_110
action_155 (109) = happyShift action_111
action_155 (110) = happyShift action_112
action_155 (111) = happyShift action_113
action_155 (17) = happyGoto action_79
action_155 (23) = happyGoto action_192
action_155 (24) = happyGoto action_81
action_155 (25) = happyGoto action_82
action_155 (26) = happyGoto action_83
action_155 (27) = happyGoto action_84
action_155 (28) = happyGoto action_85
action_155 (29) = happyGoto action_86
action_155 (30) = happyGoto action_87
action_155 (31) = happyGoto action_88
action_155 (32) = happyGoto action_89
action_155 (41) = happyGoto action_90
action_155 (42) = happyGoto action_91
action_155 _ = happyFail

action_156 (48) = happyShift action_92
action_156 (49) = happyShift action_93
action_156 (51) = happyShift action_94
action_156 (52) = happyShift action_95
action_156 (53) = happyShift action_96
action_156 (54) = happyShift action_97
action_156 (62) = happyShift action_98
action_156 (79) = happyShift action_99
action_156 (98) = happyShift action_100
action_156 (99) = happyShift action_101
action_156 (100) = happyShift action_102
action_156 (101) = happyShift action_103
action_156 (102) = happyShift action_104
action_156 (103) = happyShift action_105
action_156 (104) = happyShift action_106
action_156 (105) = happyShift action_107
action_156 (106) = happyShift action_108
action_156 (107) = happyShift action_109
action_156 (108) = happyShift action_110
action_156 (109) = happyShift action_111
action_156 (110) = happyShift action_112
action_156 (111) = happyShift action_113
action_156 (17) = happyGoto action_79
action_156 (23) = happyGoto action_191
action_156 (24) = happyGoto action_81
action_156 (25) = happyGoto action_82
action_156 (26) = happyGoto action_83
action_156 (27) = happyGoto action_84
action_156 (28) = happyGoto action_85
action_156 (29) = happyGoto action_86
action_156 (30) = happyGoto action_87
action_156 (31) = happyGoto action_88
action_156 (32) = happyGoto action_89
action_156 (41) = happyGoto action_90
action_156 (42) = happyGoto action_91
action_156 _ = happyFail

action_157 _ = happyReduce_49

action_158 _ = happyReduce_67

action_159 (55) = happyShift action_190
action_159 _ = happyFail

action_160 _ = happyReduce_30

action_161 (48) = happyShift action_92
action_161 (49) = happyShift action_93
action_161 (51) = happyShift action_94
action_161 (52) = happyShift action_95
action_161 (53) = happyShift action_96
action_161 (54) = happyShift action_97
action_161 (62) = happyShift action_98
action_161 (98) = happyShift action_100
action_161 (99) = happyShift action_101
action_161 (100) = happyShift action_102
action_161 (101) = happyShift action_103
action_161 (102) = happyShift action_104
action_161 (103) = happyShift action_105
action_161 (104) = happyShift action_106
action_161 (105) = happyShift action_107
action_161 (106) = happyShift action_108
action_161 (107) = happyShift action_109
action_161 (108) = happyShift action_110
action_161 (109) = happyShift action_111
action_161 (110) = happyShift action_112
action_161 (111) = happyShift action_113
action_161 (17) = happyGoto action_79
action_161 (31) = happyGoto action_189
action_161 (32) = happyGoto action_89
action_161 (41) = happyGoto action_90
action_161 (42) = happyGoto action_91
action_161 _ = happyFail

action_162 (48) = happyShift action_92
action_162 (49) = happyShift action_93
action_162 (51) = happyShift action_94
action_162 (52) = happyShift action_95
action_162 (53) = happyShift action_96
action_162 (54) = happyShift action_97
action_162 (62) = happyShift action_98
action_162 (98) = happyShift action_100
action_162 (99) = happyShift action_101
action_162 (100) = happyShift action_102
action_162 (101) = happyShift action_103
action_162 (102) = happyShift action_104
action_162 (103) = happyShift action_105
action_162 (104) = happyShift action_106
action_162 (105) = happyShift action_107
action_162 (106) = happyShift action_108
action_162 (107) = happyShift action_109
action_162 (108) = happyShift action_110
action_162 (109) = happyShift action_111
action_162 (110) = happyShift action_112
action_162 (111) = happyShift action_113
action_162 (17) = happyGoto action_79
action_162 (32) = happyGoto action_188
action_162 (41) = happyGoto action_90
action_162 (42) = happyGoto action_91
action_162 _ = happyFail

action_163 _ = happyReduce_92

action_164 _ = happyReduce_93

action_165 (48) = happyShift action_92
action_165 (49) = happyShift action_93
action_165 (51) = happyShift action_94
action_165 (52) = happyShift action_95
action_165 (53) = happyShift action_96
action_165 (54) = happyShift action_97
action_165 (62) = happyShift action_98
action_165 (98) = happyShift action_100
action_165 (99) = happyShift action_101
action_165 (100) = happyShift action_102
action_165 (101) = happyShift action_103
action_165 (102) = happyShift action_104
action_165 (103) = happyShift action_105
action_165 (104) = happyShift action_106
action_165 (105) = happyShift action_107
action_165 (106) = happyShift action_108
action_165 (107) = happyShift action_109
action_165 (108) = happyShift action_110
action_165 (109) = happyShift action_111
action_165 (110) = happyShift action_112
action_165 (111) = happyShift action_113
action_165 (17) = happyGoto action_79
action_165 (30) = happyGoto action_187
action_165 (31) = happyGoto action_88
action_165 (32) = happyGoto action_89
action_165 (41) = happyGoto action_90
action_165 (42) = happyGoto action_91
action_165 _ = happyFail

action_166 (48) = happyShift action_92
action_166 (49) = happyShift action_93
action_166 (51) = happyShift action_94
action_166 (52) = happyShift action_95
action_166 (53) = happyShift action_96
action_166 (54) = happyShift action_97
action_166 (62) = happyShift action_98
action_166 (98) = happyShift action_100
action_166 (99) = happyShift action_101
action_166 (100) = happyShift action_102
action_166 (101) = happyShift action_103
action_166 (102) = happyShift action_104
action_166 (103) = happyShift action_105
action_166 (104) = happyShift action_106
action_166 (105) = happyShift action_107
action_166 (106) = happyShift action_108
action_166 (107) = happyShift action_109
action_166 (108) = happyShift action_110
action_166 (109) = happyShift action_111
action_166 (110) = happyShift action_112
action_166 (111) = happyShift action_113
action_166 (17) = happyGoto action_79
action_166 (30) = happyGoto action_186
action_166 (31) = happyGoto action_88
action_166 (32) = happyGoto action_89
action_166 (41) = happyGoto action_90
action_166 (42) = happyGoto action_91
action_166 _ = happyFail

action_167 (48) = happyShift action_92
action_167 (49) = happyShift action_93
action_167 (51) = happyShift action_94
action_167 (52) = happyShift action_95
action_167 (53) = happyShift action_96
action_167 (54) = happyShift action_97
action_167 (62) = happyShift action_98
action_167 (98) = happyShift action_100
action_167 (99) = happyShift action_101
action_167 (100) = happyShift action_102
action_167 (101) = happyShift action_103
action_167 (102) = happyShift action_104
action_167 (103) = happyShift action_105
action_167 (104) = happyShift action_106
action_167 (105) = happyShift action_107
action_167 (106) = happyShift action_108
action_167 (107) = happyShift action_109
action_167 (108) = happyShift action_110
action_167 (109) = happyShift action_111
action_167 (110) = happyShift action_112
action_167 (111) = happyShift action_113
action_167 (17) = happyGoto action_79
action_167 (28) = happyGoto action_185
action_167 (29) = happyGoto action_86
action_167 (30) = happyGoto action_87
action_167 (31) = happyGoto action_88
action_167 (32) = happyGoto action_89
action_167 (41) = happyGoto action_90
action_167 (42) = happyGoto action_91
action_167 _ = happyFail

action_168 (48) = happyShift action_92
action_168 (49) = happyShift action_93
action_168 (51) = happyShift action_94
action_168 (52) = happyShift action_95
action_168 (53) = happyShift action_96
action_168 (54) = happyShift action_97
action_168 (62) = happyShift action_98
action_168 (98) = happyShift action_100
action_168 (99) = happyShift action_101
action_168 (100) = happyShift action_102
action_168 (101) = happyShift action_103
action_168 (102) = happyShift action_104
action_168 (103) = happyShift action_105
action_168 (104) = happyShift action_106
action_168 (105) = happyShift action_107
action_168 (106) = happyShift action_108
action_168 (107) = happyShift action_109
action_168 (108) = happyShift action_110
action_168 (109) = happyShift action_111
action_168 (110) = happyShift action_112
action_168 (111) = happyShift action_113
action_168 (17) = happyGoto action_79
action_168 (29) = happyGoto action_184
action_168 (30) = happyGoto action_87
action_168 (31) = happyGoto action_88
action_168 (32) = happyGoto action_89
action_168 (41) = happyGoto action_90
action_168 (42) = happyGoto action_91
action_168 _ = happyFail

action_169 _ = happyReduce_90

action_170 _ = happyReduce_91

action_171 _ = happyReduce_84

action_172 _ = happyReduce_85

action_173 _ = happyReduce_89

action_174 _ = happyReduce_86

action_175 _ = happyReduce_88

action_176 _ = happyReduce_87

action_177 (48) = happyShift action_92
action_177 (49) = happyShift action_93
action_177 (51) = happyShift action_94
action_177 (52) = happyShift action_95
action_177 (53) = happyShift action_96
action_177 (54) = happyShift action_97
action_177 (62) = happyShift action_98
action_177 (79) = happyShift action_99
action_177 (98) = happyShift action_100
action_177 (99) = happyShift action_101
action_177 (100) = happyShift action_102
action_177 (101) = happyShift action_103
action_177 (102) = happyShift action_104
action_177 (103) = happyShift action_105
action_177 (104) = happyShift action_106
action_177 (105) = happyShift action_107
action_177 (106) = happyShift action_108
action_177 (107) = happyShift action_109
action_177 (108) = happyShift action_110
action_177 (109) = happyShift action_111
action_177 (110) = happyShift action_112
action_177 (111) = happyShift action_113
action_177 (17) = happyGoto action_79
action_177 (25) = happyGoto action_183
action_177 (26) = happyGoto action_83
action_177 (27) = happyGoto action_84
action_177 (28) = happyGoto action_85
action_177 (29) = happyGoto action_86
action_177 (30) = happyGoto action_87
action_177 (31) = happyGoto action_88
action_177 (32) = happyGoto action_89
action_177 (41) = happyGoto action_90
action_177 (42) = happyGoto action_91
action_177 _ = happyFail

action_178 (48) = happyShift action_92
action_178 (49) = happyShift action_93
action_178 (51) = happyShift action_94
action_178 (52) = happyShift action_95
action_178 (53) = happyShift action_96
action_178 (54) = happyShift action_97
action_178 (62) = happyShift action_98
action_178 (79) = happyShift action_99
action_178 (98) = happyShift action_100
action_178 (99) = happyShift action_101
action_178 (100) = happyShift action_102
action_178 (101) = happyShift action_103
action_178 (102) = happyShift action_104
action_178 (103) = happyShift action_105
action_178 (104) = happyShift action_106
action_178 (105) = happyShift action_107
action_178 (106) = happyShift action_108
action_178 (107) = happyShift action_109
action_178 (108) = happyShift action_110
action_178 (109) = happyShift action_111
action_178 (110) = happyShift action_112
action_178 (111) = happyShift action_113
action_178 (17) = happyGoto action_79
action_178 (24) = happyGoto action_182
action_178 (25) = happyGoto action_82
action_178 (26) = happyGoto action_83
action_178 (27) = happyGoto action_84
action_178 (28) = happyGoto action_85
action_178 (29) = happyGoto action_86
action_178 (30) = happyGoto action_87
action_178 (31) = happyGoto action_88
action_178 (32) = happyGoto action_89
action_178 (41) = happyGoto action_90
action_178 (42) = happyGoto action_91
action_178 _ = happyFail

action_179 (57) = happyShift action_180
action_179 (59) = happyShift action_181
action_179 _ = happyFail

action_180 _ = happyReduce_13

action_181 (57) = happyShift action_232
action_181 _ = happyFail

action_182 _ = happyReduce_46

action_183 _ = happyReduce_48

action_184 (63) = happyShift action_165
action_184 (64) = happyShift action_166
action_184 _ = happyReduce_54

action_185 (61) = happyShift action_169
action_185 (62) = happyShift action_170
action_185 (34) = happyGoto action_168
action_185 _ = happyReduce_52

action_186 _ = happyReduce_56

action_187 _ = happyReduce_57

action_188 _ = happyReduce_61

action_189 (76) = happyShift action_162
action_189 _ = happyReduce_59

action_190 _ = happyReduce_83

action_191 (55) = happyShift action_231
action_191 _ = happyFail

action_192 (55) = happyShift action_230
action_192 _ = happyFail

action_193 (55) = happyShift action_229
action_193 _ = happyFail

action_194 _ = happyReduce_73

action_195 _ = happyReduce_74

action_196 (55) = happyShift action_228
action_196 _ = happyFail

action_197 (55) = happyShift action_227
action_197 _ = happyFail

action_198 (55) = happyShift action_226
action_198 _ = happyFail

action_199 _ = happyReduce_77

action_200 _ = happyReduce_78

action_201 _ = happyReduce_71

action_202 _ = happyReduce_72

action_203 _ = happyReduce_75

action_204 _ = happyReduce_76

action_205 _ = happyReduce_112

action_206 (78) = happyShift action_225
action_206 _ = happyReduce_33

action_207 (48) = happyShift action_220
action_207 (51) = happyShift action_221
action_207 (52) = happyShift action_222
action_207 (53) = happyShift action_223
action_207 (58) = happyShift action_224
action_207 (21) = happyGoto action_213
action_207 (22) = happyGoto action_214
action_207 (36) = happyGoto action_215
action_207 (37) = happyGoto action_216
action_207 (38) = happyGoto action_217
action_207 (39) = happyGoto action_218
action_207 (40) = happyGoto action_219
action_207 _ = happyFail

action_208 (48) = happyShift action_92
action_208 (49) = happyShift action_93
action_208 (51) = happyShift action_94
action_208 (52) = happyShift action_95
action_208 (53) = happyShift action_96
action_208 (54) = happyShift action_97
action_208 (62) = happyShift action_98
action_208 (79) = happyShift action_99
action_208 (98) = happyShift action_100
action_208 (99) = happyShift action_101
action_208 (100) = happyShift action_102
action_208 (101) = happyShift action_103
action_208 (102) = happyShift action_104
action_208 (103) = happyShift action_105
action_208 (104) = happyShift action_106
action_208 (105) = happyShift action_107
action_208 (106) = happyShift action_108
action_208 (107) = happyShift action_109
action_208 (108) = happyShift action_110
action_208 (109) = happyShift action_111
action_208 (110) = happyShift action_112
action_208 (111) = happyShift action_113
action_208 (17) = happyGoto action_79
action_208 (23) = happyGoto action_212
action_208 (24) = happyGoto action_81
action_208 (25) = happyGoto action_82
action_208 (26) = happyGoto action_83
action_208 (27) = happyGoto action_84
action_208 (28) = happyGoto action_85
action_208 (29) = happyGoto action_86
action_208 (30) = happyGoto action_87
action_208 (31) = happyGoto action_88
action_208 (32) = happyGoto action_89
action_208 (41) = happyGoto action_90
action_208 (42) = happyGoto action_91
action_208 _ = happyFail

action_209 _ = happyReduce_36

action_210 _ = happyReduce_35

action_211 _ = happyReduce_9

action_212 _ = happyReduce_38

action_213 _ = happyReduce_34

action_214 (75) = happyShift action_236
action_214 _ = happyFail

action_215 (60) = happyShift action_235
action_215 _ = happyReduce_42

action_216 _ = happyReduce_94

action_217 _ = happyReduce_95

action_218 _ = happyReduce_96

action_219 _ = happyReduce_97

action_220 _ = happyReduce_98

action_221 _ = happyReduce_99

action_222 _ = happyReduce_100

action_223 _ = happyReduce_101

action_224 (75) = happyShift action_234
action_224 _ = happyFail

action_225 (56) = happyShift action_40
action_225 (12) = happyGoto action_233
action_225 _ = happyFail

action_226 _ = happyReduce_81

action_227 _ = happyReduce_80

action_228 _ = happyReduce_79

action_229 _ = happyReduce_70

action_230 _ = happyReduce_68

action_231 _ = happyReduce_69

action_232 _ = happyReduce_12

action_233 _ = happyReduce_32

action_234 (56) = happyShift action_40
action_234 (12) = happyGoto action_239
action_234 _ = happyFail

action_235 (48) = happyShift action_220
action_235 (51) = happyShift action_221
action_235 (52) = happyShift action_222
action_235 (53) = happyShift action_223
action_235 (22) = happyGoto action_238
action_235 (36) = happyGoto action_215
action_235 (37) = happyGoto action_216
action_235 (38) = happyGoto action_217
action_235 (39) = happyGoto action_218
action_235 (40) = happyGoto action_219
action_235 _ = happyFail

action_236 (56) = happyShift action_40
action_236 (12) = happyGoto action_237
action_236 _ = happyFail

action_237 (48) = happyShift action_220
action_237 (51) = happyShift action_221
action_237 (52) = happyShift action_222
action_237 (53) = happyShift action_223
action_237 (58) = happyShift action_224
action_237 (59) = happyShift action_241
action_237 (21) = happyGoto action_240
action_237 (22) = happyGoto action_214
action_237 (36) = happyGoto action_215
action_237 (37) = happyGoto action_216
action_237 (38) = happyGoto action_217
action_237 (39) = happyGoto action_218
action_237 (40) = happyGoto action_219
action_237 _ = happyFail

action_238 _ = happyReduce_43

action_239 _ = happyReduce_39

action_240 _ = happyReduce_40

action_241 (48) = happyShift action_220
action_241 (51) = happyShift action_221
action_241 (52) = happyShift action_222
action_241 (53) = happyShift action_223
action_241 (58) = happyShift action_224
action_241 (21) = happyGoto action_242
action_241 (22) = happyGoto action_214
action_241 (36) = happyGoto action_215
action_241 (37) = happyGoto action_216
action_241 (38) = happyGoto action_217
action_241 (39) = happyGoto action_218
action_241 (40) = happyGoto action_219
action_241 _ = happyFail

action_242 _ = happyReduce_41

happyReduce_1 = happySpecReduce_1  4 happyReduction_1
happyReduction_1 (HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (happy_var_1
	)
happyReduction_1 _  = notHappyAtAll 

happyReduce_2 = happySpecReduce_1  5 happyReduction_2
happyReduction_2 (HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn4
		 (G [] (fst happy_var_1) (snd happy_var_1)
	)
happyReduction_2 _  = notHappyAtAll 

happyReduce_3 = happySpecReduce_2  5 happyReduction_3
happyReduction_3 (HappyAbsSyn4  happy_var_2)
	(HappyAbsSyn6  happy_var_1)
	 =  HappyAbsSyn4
		 (consDef happy_var_1 happy_var_2
	)
happyReduction_3 _ _  = notHappyAtAll 

happyReduce_4 = happyReduce 4 6 happyReduction_4
happyReduction_4 ((HappyAbsSyn9  happy_var_4) `HappyStk`
	(HappyAbsSyn8  happy_var_3) `HappyStk`
	(HappyAbsSyn43  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn6
		 (Proc happy_var_2 happy_var_3 happy_var_4
	) `HappyStk` happyRest

happyReduce_5 = happyReduce 4 6 happyReduction_5
happyReduction_5 ((HappyAbsSyn10  happy_var_4) `HappyStk`
	(HappyAbsSyn8  happy_var_3) `HappyStk`
	(HappyAbsSyn42  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn6
		 (Func happy_var_2 happy_var_3 (fst happy_var_4) (snd happy_var_4)
	) `HappyStk` happyRest

happyReduce_6 = happyReduce 5 7 happyReduction_6
happyReduction_6 ((HappyAbsSyn11  happy_var_5) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (happy_var_5
	) `HappyStk` happyRest

happyReduce_7 = happySpecReduce_1  8 happyReduction_7
happyReduction_7 (HappyAbsSyn44  happy_var_1)
	 =  HappyAbsSyn8
		 (happy_var_1
	)
happyReduction_7 _  = notHappyAtAll 

happyReduce_8 = happySpecReduce_3  9 happyReduction_8
happyReduction_8 _
	(HappyAbsSyn9  happy_var_2)
	_
	 =  HappyAbsSyn9
		 (happy_var_2
	)
happyReduction_8 _ _ _  = notHappyAtAll 

happyReduce_9 = happyReduce 6 10 happyReduction_9
happyReduction_9 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn18  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn10
		 ((happy_var_2,happy_var_4)
	) `HappyStk` happyRest

happyReduce_10 = happyReduce 5 10 happyReduction_10
happyReduction_10 (_ `HappyStk`
	(HappyAbsSyn18  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn10
		 ((happy_var_2,happy_var_4)
	) `HappyStk` happyRest

happyReduce_11 = happySpecReduce_3  11 happyReduction_11
happyReduction_11 _
	(HappyAbsSyn9  happy_var_2)
	_
	 =  HappyAbsSyn11
		 ((happy_var_2,Nothing)
	)
happyReduction_11 _ _ _  = notHappyAtAll 

happyReduce_12 = happyReduce 6 11 happyReduction_12
happyReduction_12 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn44  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn11
		 ((happy_var_2,Just happy_var_4)
	) `HappyStk` happyRest

happyReduce_13 = happyReduce 5 11 happyReduction_13
happyReduction_13 (_ `HappyStk`
	(HappyAbsSyn44  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn11
		 ((happy_var_2,Just happy_var_4)
	) `HappyStk` happyRest

happyReduce_14 = happySpecReduce_3  12 happyReduction_14
happyReduction_14 _
	(HappyAbsSyn9  happy_var_2)
	_
	 =  HappyAbsSyn9
		 (happy_var_2
	)
happyReduction_14 _ _ _  = notHappyAtAll 

happyReduce_15 = happySpecReduce_3  13 happyReduction_15
happyReduction_15 (HappyAbsSyn9  happy_var_3)
	_
	(HappyAbsSyn14  happy_var_1)
	 =  HappyAbsSyn9
		 (happy_var_1:happy_var_3
	)
happyReduction_15 _ _ _  = notHappyAtAll 

happyReduce_16 = happySpecReduce_0  13 happyReduction_16
happyReduction_16  =  HappyAbsSyn9
		 ([]
	)

happyReduce_17 = happySpecReduce_1  14 happyReduction_17
happyReduction_17 (HappyAbsSyn14  happy_var_1)
	 =  HappyAbsSyn14
		 (happy_var_1
	)
happyReduction_17 _  = notHappyAtAll 

happyReduce_18 = happySpecReduce_1  14 happyReduction_18
happyReduction_18 (HappyAbsSyn14  happy_var_1)
	 =  HappyAbsSyn14
		 (happy_var_1
	)
happyReduction_18 _  = notHappyAtAll 

happyReduce_19 = happySpecReduce_1  15 happyReduction_19
happyReduction_19 _
	 =  HappyAbsSyn14
		 (Bloque []
	)

happyReduce_20 = happyReduce 4 15 happyReduction_20
happyReduction_20 (_ `HappyStk`
	(HappyTerminal (TokenStr happy_var_3)) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SelfDestruct happy_var_3
	) `HappyStk` happyRest

happyReduce_21 = happyReduce 4 15 happyReduction_21
happyReduction_21 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (Poner happy_var_3
	) `HappyStk` happyRest

happyReduce_22 = happyReduce 4 15 happyReduction_22
happyReduction_22 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (Sacar happy_var_3
	) `HappyStk` happyRest

happyReduce_23 = happyReduce 4 15 happyReduction_23
happyReduction_23 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (Mover happy_var_3
	) `HappyStk` happyRest

happyReduce_24 = happySpecReduce_3  15 happyReduction_24
happyReduction_24 _
	_
	_
	 =  HappyAbsSyn14
		 (IrAlOrigen
	)

happyReduce_25 = happySpecReduce_3  15 happyReduction_25
happyReduction_25 _
	_
	_
	 =  HappyAbsSyn14
		 (VaciarTablero
	)

happyReduce_26 = happySpecReduce_1  15 happyReduction_26
happyReduction_26 (HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn14
		 (Call (fst happy_var_1) (snd happy_var_1)
	)
happyReduction_26 _  = notHappyAtAll 

happyReduce_27 = happySpecReduce_3  15 happyReduction_27
happyReduction_27 (HappyAbsSyn23  happy_var_3)
	_
	(HappyAbsSyn41  happy_var_1)
	 =  HappyAbsSyn14
		 (Assign [happy_var_1] happy_var_3
	)
happyReduction_27 _ _ _  = notHappyAtAll 

happyReduce_28 = happySpecReduce_3  15 happyReduction_28
happyReduction_28 (HappyAbsSyn17  happy_var_3)
	_
	(HappyAbsSyn44  happy_var_1)
	 =  HappyAbsSyn14
		 (Assign happy_var_1 (App (fst happy_var_3) (snd happy_var_3))
	)
happyReduction_28 _ _ _  = notHappyAtAll 

happyReduce_29 = happySpecReduce_2  16 happyReduction_29
happyReduction_29 (HappyAbsSyn18  happy_var_2)
	(HappyAbsSyn43  happy_var_1)
	 =  HappyAbsSyn16
		 ((happy_var_1,happy_var_2)
	)
happyReduction_29 _ _  = notHappyAtAll 

happyReduce_30 = happySpecReduce_2  17 happyReduction_30
happyReduction_30 (HappyAbsSyn18  happy_var_2)
	(HappyAbsSyn42  happy_var_1)
	 =  HappyAbsSyn17
		 ((happy_var_1,happy_var_2)
	)
happyReduction_30 _ _  = notHappyAtAll 

happyReduce_31 = happySpecReduce_1  18 happyReduction_31
happyReduction_31 (HappyAbsSyn18  happy_var_1)
	 =  HappyAbsSyn18
		 (happy_var_1
	)
happyReduction_31 _  = notHappyAtAll 

happyReduce_32 = happyReduce 7 19 happyReduction_32
happyReduction_32 ((HappyAbsSyn9  happy_var_7) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (If happy_var_3 happy_var_5 (Just happy_var_7)
	) `HappyStk` happyRest

happyReduce_33 = happyReduce 5 19 happyReduction_33
happyReduction_33 ((HappyAbsSyn9  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (If happy_var_3 happy_var_5 Nothing
	) `HappyStk` happyRest

happyReduce_34 = happyReduce 6 19 happyReduction_34
happyReduction_34 ((HappyAbsSyn21  happy_var_6) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (Case happy_var_3 (lefts happy_var_6) ((head . rights) happy_var_6)
	) `HappyStk` happyRest

happyReduce_35 = happyReduce 5 19 happyReduction_35
happyReduction_35 ((HappyAbsSyn9  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (While happy_var_3 happy_var_5
	) `HappyStk` happyRest

happyReduce_36 = happyReduce 5 19 happyReduction_36
happyReduction_36 ((HappyAbsSyn9  happy_var_5) `HappyStk`
	(HappyAbsSyn20  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn41  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (Repeat happy_var_2 (fst happy_var_4) (snd happy_var_4) Nothing happy_var_5
	) `HappyStk` happyRest

happyReduce_37 = happySpecReduce_1  19 happyReduction_37
happyReduction_37 (HappyAbsSyn9  happy_var_1)
	 =  HappyAbsSyn14
		 (Bloque happy_var_1
	)
happyReduction_37 _  = notHappyAtAll 

happyReduce_38 = happySpecReduce_3  20 happyReduction_38
happyReduction_38 (HappyAbsSyn23  happy_var_3)
	_
	(HappyAbsSyn23  happy_var_1)
	 =  HappyAbsSyn20
		 ((happy_var_1,happy_var_3)
	)
happyReduction_38 _ _ _  = notHappyAtAll 

happyReduce_39 = happySpecReduce_3  21 happyReduction_39
happyReduction_39 (HappyAbsSyn9  happy_var_3)
	_
	_
	 =  HappyAbsSyn21
		 ([Right happy_var_3]
	)
happyReduction_39 _ _ _  = notHappyAtAll 

happyReduce_40 = happyReduce 4 21 happyReduction_40
happyReduction_40 ((HappyAbsSyn21  happy_var_4) `HappyStk`
	(HappyAbsSyn9  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn22  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn21
		 ((Left (happy_var_1,happy_var_3)):happy_var_4
	) `HappyStk` happyRest

happyReduce_41 = happyReduce 5 21 happyReduction_41
happyReduction_41 ((HappyAbsSyn21  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn9  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn22  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn21
		 ((Left (happy_var_1,happy_var_3)):happy_var_5
	) `HappyStk` happyRest

happyReduce_42 = happySpecReduce_1  22 happyReduction_42
happyReduction_42 (HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn22
		 ([happy_var_1]
	)
happyReduction_42 _  = notHappyAtAll 

happyReduce_43 = happySpecReduce_3  22 happyReduction_43
happyReduction_43 (HappyAbsSyn22  happy_var_3)
	_
	(HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn22
		 (happy_var_1:happy_var_3
	)
happyReduction_43 _ _ _  = notHappyAtAll 

happyReduce_44 = happySpecReduce_1  23 happyReduction_44
happyReduction_44 (HappyAbsSyn23  happy_var_1)
	 =  HappyAbsSyn23
		 (happy_var_1
	)
happyReduction_44 _  = notHappyAtAll 

happyReduce_45 = happySpecReduce_1  24 happyReduction_45
happyReduction_45 (HappyAbsSyn25  happy_var_1)
	 =  HappyAbsSyn23
		 (happy_var_1
	)
happyReduction_45 _  = notHappyAtAll 

happyReduce_46 = happySpecReduce_3  24 happyReduction_46
happyReduction_46 (HappyAbsSyn23  happy_var_3)
	_
	(HappyAbsSyn25  happy_var_1)
	 =  HappyAbsSyn23
		 (BoolOp Or happy_var_1 happy_var_3
	)
happyReduction_46 _ _ _  = notHappyAtAll 

happyReduce_47 = happySpecReduce_1  25 happyReduction_47
happyReduction_47 (HappyAbsSyn26  happy_var_1)
	 =  HappyAbsSyn25
		 (happy_var_1
	)
happyReduction_47 _  = notHappyAtAll 

happyReduce_48 = happySpecReduce_3  25 happyReduction_48
happyReduction_48 (HappyAbsSyn25  happy_var_3)
	_
	(HappyAbsSyn26  happy_var_1)
	 =  HappyAbsSyn25
		 (BoolOp And happy_var_1 happy_var_3
	)
happyReduction_48 _ _ _  = notHappyAtAll 

happyReduce_49 = happySpecReduce_2  26 happyReduction_49
happyReduction_49 (HappyAbsSyn27  happy_var_2)
	_
	 =  HappyAbsSyn26
		 (Not happy_var_2
	)
happyReduction_49 _ _  = notHappyAtAll 

happyReduce_50 = happySpecReduce_1  26 happyReduction_50
happyReduction_50 (HappyAbsSyn27  happy_var_1)
	 =  HappyAbsSyn26
		 (happy_var_1
	)
happyReduction_50 _  = notHappyAtAll 

happyReduce_51 = happySpecReduce_1  27 happyReduction_51
happyReduction_51 (HappyAbsSyn28  happy_var_1)
	 =  HappyAbsSyn27
		 (happy_var_1
	)
happyReduction_51 _  = notHappyAtAll 

happyReduce_52 = happySpecReduce_3  27 happyReduction_52
happyReduction_52 (HappyAbsSyn28  happy_var_3)
	(HappyAbsSyn33  happy_var_2)
	(HappyAbsSyn28  happy_var_1)
	 =  HappyAbsSyn27
		 (RelOp happy_var_2 happy_var_1 happy_var_3
	)
happyReduction_52 _ _ _  = notHappyAtAll 

happyReduce_53 = happySpecReduce_1  28 happyReduction_53
happyReduction_53 (HappyAbsSyn29  happy_var_1)
	 =  HappyAbsSyn28
		 (happy_var_1
	)
happyReduction_53 _  = notHappyAtAll 

happyReduce_54 = happySpecReduce_3  28 happyReduction_54
happyReduction_54 (HappyAbsSyn29  happy_var_3)
	(HappyAbsSyn34  happy_var_2)
	(HappyAbsSyn28  happy_var_1)
	 =  HappyAbsSyn28
		 (ArithOp happy_var_2 happy_var_1 happy_var_3
	)
happyReduction_54 _ _ _  = notHappyAtAll 

happyReduce_55 = happySpecReduce_1  29 happyReduction_55
happyReduction_55 (HappyAbsSyn30  happy_var_1)
	 =  HappyAbsSyn29
		 (happy_var_1
	)
happyReduction_55 _  = notHappyAtAll 

happyReduce_56 = happySpecReduce_3  29 happyReduction_56
happyReduction_56 (HappyAbsSyn30  happy_var_3)
	_
	(HappyAbsSyn29  happy_var_1)
	 =  HappyAbsSyn29
		 (ArithOp Mul happy_var_1 happy_var_3
	)
happyReduction_56 _ _ _  = notHappyAtAll 

happyReduce_57 = happySpecReduce_3  29 happyReduction_57
happyReduction_57 (HappyAbsSyn30  happy_var_3)
	_
	(HappyAbsSyn29  happy_var_1)
	 =  HappyAbsSyn29
		 (ArithOp Div happy_var_1 happy_var_3
	)
happyReduction_57 _ _ _  = notHappyAtAll 

happyReduce_58 = happySpecReduce_1  30 happyReduction_58
happyReduction_58 (HappyAbsSyn31  happy_var_1)
	 =  HappyAbsSyn30
		 (happy_var_1
	)
happyReduction_58 _  = notHappyAtAll 

happyReduce_59 = happySpecReduce_3  30 happyReduction_59
happyReduction_59 (HappyAbsSyn31  happy_var_3)
	(HappyAbsSyn34  happy_var_2)
	(HappyAbsSyn31  happy_var_1)
	 =  HappyAbsSyn30
		 (ArithOp happy_var_2 happy_var_1 happy_var_3
	)
happyReduction_59 _ _ _  = notHappyAtAll 

happyReduce_60 = happySpecReduce_1  31 happyReduction_60
happyReduction_60 (HappyAbsSyn32  happy_var_1)
	 =  HappyAbsSyn31
		 (happy_var_1
	)
happyReduction_60 _  = notHappyAtAll 

happyReduce_61 = happySpecReduce_3  31 happyReduction_61
happyReduction_61 (HappyAbsSyn32  happy_var_3)
	_
	(HappyAbsSyn31  happy_var_1)
	 =  HappyAbsSyn31
		 (ArithOp Exp happy_var_1 happy_var_3
	)
happyReduction_61 _ _ _  = notHappyAtAll 

happyReduce_62 = happySpecReduce_1  32 happyReduction_62
happyReduction_62 (HappyAbsSyn41  happy_var_1)
	 =  HappyAbsSyn32
		 (Var happy_var_1
	)
happyReduction_62 _  = notHappyAtAll 

happyReduce_63 = happySpecReduce_1  32 happyReduction_63
happyReduction_63 (HappyTerminal (TokenInt happy_var_1))
	 =  HappyAbsSyn32
		 (Int happy_var_1
	)
happyReduction_63 _  = notHappyAtAll 

happyReduce_64 = happySpecReduce_1  32 happyReduction_64
happyReduction_64 (HappyTerminal (TokenBool happy_var_1))
	 =  HappyAbsSyn32
		 (Bool happy_var_1
	)
happyReduction_64 _  = notHappyAtAll 

happyReduce_65 = happySpecReduce_1  32 happyReduction_65
happyReduction_65 (HappyTerminal (TokenColor happy_var_1))
	 =  HappyAbsSyn32
		 (Color happy_var_1
	)
happyReduction_65 _  = notHappyAtAll 

happyReduce_66 = happySpecReduce_1  32 happyReduction_66
happyReduction_66 (HappyTerminal (TokenDir happy_var_1))
	 =  HappyAbsSyn32
		 (Dir happy_var_1
	)
happyReduction_66 _  = notHappyAtAll 

happyReduce_67 = happySpecReduce_2  32 happyReduction_67
happyReduction_67 (HappyAbsSyn32  happy_var_2)
	_
	 =  HappyAbsSyn32
		 (OpuestoSym happy_var_2
	)
happyReduction_67 _ _  = notHappyAtAll 

happyReduce_68 = happyReduce 4 32 happyReduction_68
happyReduction_68 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (NroBolitas happy_var_3
	) `HappyStk` happyRest

happyReduce_69 = happyReduce 4 32 happyReduction_69
happyReduction_69 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (HayBolitas happy_var_3
	) `HappyStk` happyRest

happyReduce_70 = happyReduce 4 32 happyReduction_70
happyReduction_70 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (PuedeMover happy_var_3
	) `HappyStk` happyRest

happyReduce_71 = happySpecReduce_3  32 happyReduction_71
happyReduction_71 _
	_
	_
	 =  HappyAbsSyn32
		 (MinBool
	)

happyReduce_72 = happySpecReduce_3  32 happyReduction_72
happyReduction_72 _
	_
	_
	 =  HappyAbsSyn32
		 (MaxBool
	)

happyReduce_73 = happySpecReduce_3  32 happyReduction_73
happyReduction_73 _
	_
	_
	 =  HappyAbsSyn32
		 (CantFilas
	)

happyReduce_74 = happySpecReduce_3  32 happyReduction_74
happyReduction_74 _
	_
	_
	 =  HappyAbsSyn32
		 (CantColumnas
	)

happyReduce_75 = happySpecReduce_3  32 happyReduction_75
happyReduction_75 _
	_
	_
	 =  HappyAbsSyn32
		 (MinDir
	)

happyReduce_76 = happySpecReduce_3  32 happyReduction_76
happyReduction_76 _
	_
	_
	 =  HappyAbsSyn32
		 (MaxDir
	)

happyReduce_77 = happySpecReduce_3  32 happyReduction_77
happyReduction_77 _
	_
	_
	 =  HappyAbsSyn32
		 (MinColor
	)

happyReduce_78 = happySpecReduce_3  32 happyReduction_78
happyReduction_78 _
	_
	_
	 =  HappyAbsSyn32
		 (MaxColor
	)

happyReduce_79 = happyReduce 4 32 happyReduction_79
happyReduction_79 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (Siguiente happy_var_3
	) `HappyStk` happyRest

happyReduce_80 = happyReduce 4 32 happyReduction_80
happyReduction_80 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (Previo happy_var_3
	) `HappyStk` happyRest

happyReduce_81 = happyReduce 4 32 happyReduction_81
happyReduction_81 (_ `HappyStk`
	(HappyAbsSyn23  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn32
		 (Opuesto happy_var_3
	) `HappyStk` happyRest

happyReduce_82 = happySpecReduce_1  32 happyReduction_82
happyReduction_82 (HappyAbsSyn17  happy_var_1)
	 =  HappyAbsSyn32
		 (App (fst happy_var_1) (snd happy_var_1)
	)
happyReduction_82 _  = notHappyAtAll 

happyReduce_83 = happySpecReduce_3  32 happyReduction_83
happyReduction_83 _
	(HappyAbsSyn23  happy_var_2)
	_
	 =  HappyAbsSyn32
		 (happy_var_2
	)
happyReduction_83 _ _ _  = notHappyAtAll 

happyReduce_84 = happySpecReduce_1  33 happyReduction_84
happyReduction_84 _
	 =  HappyAbsSyn33
		 (Eq
	)

happyReduce_85 = happySpecReduce_1  33 happyReduction_85
happyReduction_85 _
	 =  HappyAbsSyn33
		 (Neq
	)

happyReduce_86 = happySpecReduce_1  33 happyReduction_86
happyReduction_86 _
	 =  HappyAbsSyn33
		 (Lt
	)

happyReduce_87 = happySpecReduce_1  33 happyReduction_87
happyReduction_87 _
	 =  HappyAbsSyn33
		 (Leq
	)

happyReduce_88 = happySpecReduce_1  33 happyReduction_88
happyReduction_88 _
	 =  HappyAbsSyn33
		 (Geq
	)

happyReduce_89 = happySpecReduce_1  33 happyReduction_89
happyReduction_89 _
	 =  HappyAbsSyn33
		 (Gt
	)

happyReduce_90 = happySpecReduce_1  34 happyReduction_90
happyReduction_90 _
	 =  HappyAbsSyn34
		 (Add
	)

happyReduce_91 = happySpecReduce_1  34 happyReduction_91
happyReduction_91 _
	 =  HappyAbsSyn34
		 (Sub
	)

happyReduce_92 = happySpecReduce_1  35 happyReduction_92
happyReduction_92 _
	 =  HappyAbsSyn34
		 (Div
	)

happyReduce_93 = happySpecReduce_1  35 happyReduction_93
happyReduction_93 _
	 =  HappyAbsSyn34
		 (Mod
	)

happyReduce_94 = happySpecReduce_1  36 happyReduction_94
happyReduction_94 (HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn36
		 (happy_var_1
	)
happyReduction_94 _  = notHappyAtAll 

happyReduce_95 = happySpecReduce_1  36 happyReduction_95
happyReduction_95 (HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn36
		 (happy_var_1
	)
happyReduction_95 _  = notHappyAtAll 

happyReduce_96 = happySpecReduce_1  36 happyReduction_96
happyReduction_96 (HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn36
		 (happy_var_1
	)
happyReduction_96 _  = notHappyAtAll 

happyReduce_97 = happySpecReduce_1  36 happyReduction_97
happyReduction_97 (HappyAbsSyn36  happy_var_1)
	 =  HappyAbsSyn36
		 (happy_var_1
	)
happyReduction_97 _  = notHappyAtAll 

happyReduce_98 = happySpecReduce_1  37 happyReduction_98
happyReduction_98 (HappyTerminal (TokenInt happy_var_1))
	 =  HappyAbsSyn36
		 (N happy_var_1
	)
happyReduction_98 _  = notHappyAtAll 

happyReduce_99 = happySpecReduce_1  38 happyReduction_99
happyReduction_99 (HappyTerminal (TokenBool happy_var_1))
	 =  HappyAbsSyn36
		 (B happy_var_1
	)
happyReduction_99 _  = notHappyAtAll 

happyReduce_100 = happySpecReduce_1  39 happyReduction_100
happyReduction_100 (HappyTerminal (TokenColor happy_var_1))
	 =  HappyAbsSyn36
		 (C happy_var_1
	)
happyReduction_100 _  = notHappyAtAll 

happyReduce_101 = happySpecReduce_1  40 happyReduction_101
happyReduction_101 (HappyTerminal (TokenDir happy_var_1))
	 =  HappyAbsSyn36
		 (D happy_var_1
	)
happyReduction_101 _  = notHappyAtAll 

happyReduce_102 = happySpecReduce_1  41 happyReduction_102
happyReduction_102 (HappyTerminal (TokenVar happy_var_1))
	 =  HappyAbsSyn41
		 (happy_var_1
	)
happyReduction_102 _  = notHappyAtAll 

happyReduce_103 = happySpecReduce_1  42 happyReduction_103
happyReduction_103 (HappyTerminal (TokenVar happy_var_1))
	 =  HappyAbsSyn42
		 (happy_var_1
	)
happyReduction_103 _  = notHappyAtAll 

happyReduce_104 = happySpecReduce_1  43 happyReduction_104
happyReduction_104 (HappyTerminal (TokenVar happy_var_1))
	 =  HappyAbsSyn43
		 (happy_var_1
	)
happyReduction_104 _  = notHappyAtAll 

happyReduce_105 = happySpecReduce_2  44 happyReduction_105
happyReduction_105 _
	_
	 =  HappyAbsSyn44
		 ([]
	)

happyReduce_106 = happySpecReduce_3  44 happyReduction_106
happyReduction_106 _
	(HappyAbsSyn45  happy_var_2)
	_
	 =  HappyAbsSyn44
		 (happy_var_2
	)
happyReduction_106 _ _ _  = notHappyAtAll 

happyReduce_107 = happySpecReduce_1  45 happyReduction_107
happyReduction_107 (HappyAbsSyn41  happy_var_1)
	 =  HappyAbsSyn45
		 ([happy_var_1]
	)
happyReduction_107 _  = notHappyAtAll 

happyReduce_108 = happySpecReduce_3  45 happyReduction_108
happyReduction_108 (HappyAbsSyn45  happy_var_3)
	_
	(HappyAbsSyn41  happy_var_1)
	 =  HappyAbsSyn45
		 (happy_var_1:happy_var_3
	)
happyReduction_108 _ _ _  = notHappyAtAll 

happyReduce_109 = happySpecReduce_2  46 happyReduction_109
happyReduction_109 _
	_
	 =  HappyAbsSyn18
		 ([]
	)

happyReduce_110 = happySpecReduce_3  46 happyReduction_110
happyReduction_110 _
	(HappyAbsSyn18  happy_var_2)
	_
	 =  HappyAbsSyn18
		 (happy_var_2
	)
happyReduction_110 _ _ _  = notHappyAtAll 

happyReduce_111 = happySpecReduce_1  47 happyReduction_111
happyReduction_111 (HappyAbsSyn23  happy_var_1)
	 =  HappyAbsSyn18
		 ([happy_var_1]
	)
happyReduction_111 _  = notHappyAtAll 

happyReduce_112 = happySpecReduce_3  47 happyReduction_112
happyReduction_112 (HappyAbsSyn18  happy_var_3)
	_
	(HappyAbsSyn23  happy_var_1)
	 =  HappyAbsSyn18
		 (happy_var_1:happy_var_3
	)
happyReduction_112 _ _ _  = notHappyAtAll 

happyNewToken action sts stk
	= lexer(\tk -> 
	let cont i = action i i tk (HappyState action) sts stk in
	case tk of {
	TokenEOF -> action 112 112 tk (HappyState action) sts stk;
	TokenInt happy_dollar_dollar -> cont 48;
	TokenVar happy_dollar_dollar -> cont 49;
	TokenStr happy_dollar_dollar -> cont 50;
	TokenBool happy_dollar_dollar -> cont 51;
	TokenColor happy_dollar_dollar -> cont 52;
	TokenDir happy_dollar_dollar -> cont 53;
	TokenOB -> cont 54;
	TokenCB -> cont 55;
	TokenOCurlyB -> cont 56;
	TokenCCurlyB -> cont 57;
	TokenUnderscore -> cont 58;
	TokenSemiColon -> cont 59;
	TokenComma -> cont 60;
	TokenPlus -> cont 61;
	TokenMinus -> cont 62;
	TokenDivide -> cont 63;
	TokenTimes -> cont 64;
	TokenEqEq -> cont 65;
	TokenNEq -> cont 66;
	TokenGT -> cont 67;
	TokenLT -> cont 68;
	TokenGEq -> cont 69;
	TokenLEq -> cont 70;
	TokenBopOR -> cont 71;
	TokenBopAND -> cont 72;
	TokenAssignment -> cont 73;
	TokenRange -> cont 74;
	TokenArrow -> cont 75;
	TokenCap -> cont 76;
	TokenIf -> cont 77;
	TokenElse -> cont 78;
	TokenNot -> cont 79;
	TokenCase -> cont 80;
	TokenOf -> cont 81;
	TokenRepeatWith -> cont 82;
	TokenIn -> cont 83;
	TokenWhile -> cont 84;
	TokenSkip -> cont 85;
	TokenBOOM -> cont 86;
	TokenProcedure -> cont 87;
	TokenFunction -> cont 88;
	TokenReturn -> cont 89;
	TokenMain -> cont 90;
	TokenMover -> cont 91;
	TokenPoner -> cont 92;
	TokenSacar -> cont 93;
	TokenIrAlOrigen -> cont 94;
	TokenVaciarTablero -> cont 95;
	TokenDiv -> cont 96;
	TokenMod -> cont 97;
	TokenHayBolitas -> cont 98;
	TokenNroBolitas -> cont 99;
	TokenPuedeMover -> cont 100;
	TokenCantFilas -> cont 101;
	TokenCantColumnas -> cont 102;
	TokenSiguiente -> cont 103;
	TokenPrevio -> cont 104;
	TokenOpuesto -> cont 105;
	TokenMinColor -> cont 106;
	TokenMaxColor -> cont 107;
	TokenMinBool -> cont 108;
	TokenMaxBool -> cont 109;
	TokenMinDir -> cont 110;
	TokenMaxDir -> cont 111;
	_ -> happyError' tk
	})

happyError_ tk = happyError' tk

happyThen :: () => P a -> (a -> P b) -> P b
happyThen = (thenP)
happyReturn :: () => a -> P a
happyReturn = (returnP)
happyThen1 = happyThen
happyReturn1 :: () => a -> P a
happyReturn1 = happyReturn
happyError' :: () => Token -> P a
happyError' tk = errorP tk

parse = happySomeParser where
  happySomeParser = happyThen (happyParse action_0) (\x -> case x of {HappyAbsSyn4 z -> happyReturn z; _other -> notHappyAtAll })

happySeq = happyDontSeq


type LineNumber = Int
data ParseResult a
	= ParseOk a
	| ParseFail String
type P a = String -> LineNumber -> ParseResult a

thenP :: P a -> (a -> P b) -> P b
m `thenP` k = \str l -> 
  	 case m str l of
		ParseFail s -> ParseFail s
		ParseOk a -> k a str l
returnP :: a -> P a
returnP a = \s l -> ParseOk a
errorP :: Token -> P a
errorP token = failP ("Error at token '"++ show token ++ "'")
failP :: String -> P a
failP err = \s l -> ParseFail (err ++ " in line " ++ show (l::Int) ++ " -- Next 10 symbols to be read by the lexer are: " ++ show (take 10 s) ++ "\n")
getLineNo :: P LineNumber
getLineNo = \s l -> ParseOk l
happyError :: P a
happyError = failP "Parse error"
run :: String -> Gobstones
run s = case parse s 1 of
		ParseOk e -> e
		ParseFail s -> error s














consDef macro (G ms blk vars) = G (macro:ms) blk vars
lefts   :: [Either a b] -> [a]
lefts x = [a | Left a <- x]
rights   :: [Either a b] -> [b]
rights x = [a | Right a <- x]



data Token = 
         TokenEOF 
       | TokenInt Integer
	 | TokenVar String
	 | TokenStr String
	 | TokenBool Bool
	 | TokenColor Color
	 | TokenDir Dir
	 | TokenPlus
	 | TokenMinus
	 | TokenTimes
	 | TokenDivide
	 | TokenOB
	 | TokenCB
	 | TokenEqEq
	 | TokenNEq
	 | TokenLEq
	 | TokenGEq
	 | TokenBopOR
	 | TokenBopAND
	 | TokenAssignment
	 | TokenRange
	 | TokenArrow
	 | TokenCap
	 | TokenGT
	 | TokenLT
	 | TokenSemiColon
	 | TokenComma
	 | TokenUnderscore
	 | TokenOCurlyB
	 | TokenCCurlyB
	 | TokenIf
	 | TokenElse
	 | TokenNot
	 | TokenTrue
	 | TokenFalse
	 | TokenCase
	 | TokenOf
	 | TokenRepeatWith
	 | TokenIn
	 | TokenWhile
	 | TokenSkip
	 | TokenBOOM
	 | TokenProcedure
	 | TokenFunction
	 | TokenReturn
	 | TokenMain
	 | TokenMover
	 | TokenPoner
	 | TokenSacar
	 | TokenIrAlOrigen
	 | TokenVaciarTablero
	 | TokenDiv
	 | TokenMod
	 | TokenHayBolitas
	 | TokenNroBolitas
	 | TokenPuedeMover
	 | TokenCantFilas
	 | TokenCantColumnas
	 | TokenSiguiente
	 | TokenPrevio
	 | TokenOpuesto
	 | TokenMinColor
	 | TokenMaxColor
	 | TokenMinDir
	 | TokenMaxDir
	 | TokenMinBool
	 | TokenMaxBool
  deriving Eq
instance Show (Token) where
 show (TokenInt i)   = show i
 show (TokenVar s)   = show s
 show (TokenStr s)   = show s
 show (TokenBool b)  = show b
 show (TokenColor c) = show c
 show (TokenDir d)   = show d
 show (TokenPlus)    = "+"
 show (TokenMinus)   = "-"
 show (TokenDivide)  = "/"
 show (TokenTimes)   = "*"
 show (TokenOB)      = "("
 show (TokenCB)      = ")"
 show (TokenEqEq)    = "=="
 show (TokenNEq) = "/="
 show (TokenLEq) = "<="
 show (TokenGEq) = ">="
 show (TokenBopOR) = "||"
 show (TokenBopAND) = "&&"
 show (TokenAssignment) = ":="
 show (TokenRange) = ".."
 show (TokenArrow) = "->"
 show (TokenCap) = "^"
 show (TokenGT) = ">"
 show (TokenLT) = "<"
 show (TokenSemiColon) = ";"
 show (TokenComma) = ","
 show (TokenUnderscore) = "_"
 show (TokenOCurlyB) = "{"
 show (TokenCCurlyB) = "}"
 show (TokenIf) = "if"
 show (TokenElse) = "else"
 show (TokenNot) = "not"
 show (TokenTrue) = "True"
 show (TokenFalse) = "False"
 show (TokenCase) = "case"
 show (TokenOf) = "of"
 show (TokenRepeatWith) = "repeatWith"
 show (TokenIn) = "in"
 show (TokenWhile) = "while"
 show (TokenSkip) = "Skip"
 show (TokenBOOM) = "BOOM"
 show (TokenProcedure) = "procedure"
 show (TokenFunction) = "function"
 show (TokenReturn) = "return"
 show (TokenMain) = "Main"
 show (TokenMover) = "Mover"
 show (TokenPoner) = "Poner"
 show (TokenSacar) = "Sacar"
 show (TokenIrAlOrigen) = "IrAlOrigen"
 show (TokenVaciarTablero) = "VaciarTablero"
 show (TokenDiv) = "div"
 show (TokenMod) = "mod"
 show (TokenHayBolitas) = "hayBolitas"
 show (TokenNroBolitas) = "nroBolitas"
 show (TokenPuedeMover) = "puedeMover"
 show (TokenCantFilas) = "cantFilas"
 show (TokenCantColumnas) = "cantColumnas"
 show (TokenSiguiente) = "siguiente"
 show (TokenPrevio) = "previo"
 show (TokenOpuesto) = "opuesto"
 show (TokenMinColor) = "minColor"
 show (TokenMaxColor) = "maxColor"
 show (TokenMinDir) = "minDir"
 show (TokenMaxDir) = "maxDir"
 show (TokenMinBool) = "minBool"
 show (TokenMaxBool) = "maxBool"
 show (TokenEOF) = "EOF"

lexer :: (Token -> P a) -> P a
lexer k []        = k TokenEOF []
lexer k ('\n':cs) = \line -> lexer k cs (line+1)
lexer k (c:cs) 
	| isSpace c = lexer k cs
	| isAlpha c = lexVar k (c:cs)
	| isDigit c = lexNum k (c:cs)
      | (c=='\"') = lexStr k cs
lexer k ('=':'=':cs) = k TokenEqEq cs
lexer k ('/':'=':cs) = k TokenNEq cs
lexer k ('<':'=':cs) = k TokenLEq cs
lexer k ('>':'=':cs) = k TokenGEq cs
lexer k ('|':'|':cs) = k TokenBopOR cs
lexer k ('&':'&':cs) = k TokenBopAND  cs
lexer k (':':'=':cs) = k TokenAssignment cs
lexer k ('.':'.':cs) = k TokenRange cs
lexer k ('-':'>':cs) = k TokenArrow cs
lexer k ('/':'/':cs) = case (span (/='\n') cs) of
		         (comment,rest) -> lexer k rest
lexer k ('-':'-':cs) = case (span (/='\n') cs) of
		         (comment,rest) -> lexer k rest
lexer k ('{':'-':cs) = lexerMultiLineComment1 k cs
lexer k ('/':'*':cs) = lexerMultiLineComment2 k cs
lexer k ('+':cs) = k TokenPlus cs
lexer k ('-':cs) = k TokenMinus cs
lexer k ('*':cs) = k TokenTimes cs
lexer k ('/':cs) = k TokenDivide cs
lexer k ('(':cs) = k TokenOB cs
lexer k (')':cs) = k TokenCB cs
lexer k ('^':cs) = k TokenCap cs
lexer k ('>':cs) = k TokenGT cs
lexer k ('<':cs) = k TokenLT cs
lexer k (';':cs) = k TokenSemiColon cs
lexer k (',':cs) = k TokenComma cs
lexer k ('_':cs) = k TokenUnderscore cs
lexer k ('{':cs) = k TokenOCurlyB cs
lexer k ('}':cs) = k TokenCCurlyB cs

lexNum k cs = k (TokenInt (read num))  rest
	where (num,rest) = span isDigit cs

lexVar k cs =
   case span isAlpha cs of
	("if",rest)  -> k TokenIf rest
	("else",rest) -> k TokenElse rest
	("not",rest)  -> k TokenNot rest
	("True",rest)  -> k (TokenBool True) rest
	("False",rest)  -> k (TokenBool False) rest
	("case",rest) -> k TokenCase rest
	("of",rest)  -> k TokenOf rest
	("repeatWith",rest) -> k TokenRepeatWith rest
	("in",rest)  -> k TokenIn rest
	("while",rest)  -> k TokenWhile rest
	("Skip",rest)  -> k TokenSkip rest
	("BOOM",rest) -> k TokenBOOM rest
	("procedure",rest)  -> k TokenProcedure rest
	("function",rest)  -> k TokenFunction rest
	("return",rest)  -> k TokenReturn rest
	("Main",rest)  -> k TokenMain rest
	("Mover",rest) -> k TokenMover rest
	("Poner",rest)  -> k TokenPoner rest
	("Sacar",rest)  -> k TokenSacar rest
	("IrAlOrigen",rest)  -> k TokenIrAlOrigen rest
	("VaciarTablero",rest) -> k TokenVaciarTablero rest
	("div",rest)  -> k TokenDiv rest
	("mod",rest)  -> k TokenMod rest
	("hayBolitas",rest)  -> k TokenHayBolitas rest
	("nroBolitas",rest)  -> k TokenNroBolitas rest
	("puedeMover",rest)  -> k TokenPuedeMover rest
	("cantFilas",rest)  -> k TokenCantFilas rest
	("cantColumnas",rest)  -> k TokenCantColumnas rest
	("Norte",rest)  -> k (TokenDir Norte) rest
	("Sur",rest)  -> k (TokenDir Sur) rest
	("Este",rest)  -> k (TokenDir Este) rest
	("Oeste",rest)  -> k (TokenDir Oeste) rest
	("siguiente",rest)  -> k TokenSiguiente rest
	("previo",rest)  -> k TokenPrevio rest
	("opuesto",rest)  -> k TokenOpuesto rest
	("minColor",rest)  -> k TokenMinColor rest
	("maxColor",rest)  -> k TokenMaxColor rest
	("minDir",rest)  -> k TokenMinDir rest
	("maxDir",rest)  -> k TokenMaxDir rest
	("minBool",rest)  -> k TokenMinBool rest
	("maxBool",rest)  -> k TokenMaxBool rest
	("Azul",rest)  -> k (TokenColor Azul) rest
	("Rojo",rest)  -> k (TokenColor Rojo) rest
	("Verde",rest)  -> k (TokenColor Verde) rest
	("Negro",rest)  -> k (TokenColor Negro) rest
	(var,rest)   -> case (span (\c -> isAlphaNum c || c `elem` "_'") rest) of
		             (restOfVar,rest) -> k (TokenVar (var++restOfVar)) rest
lexStr k cs =
   case span (not . (=='\"')) cs of
      (str,'\"':rest) -> k (TokenStr str) rest

lexerMultiLineComment1 :: (Token -> P a) -> P a
lexerMultiLineComment1 k [] = k TokenEOF []
lexerMultiLineComment1 k ('-':'}':cs) = lexer k cs
lexerMultiLineComment1 k ('\n':cs) = \line -> lexerMultiLineComment1 k cs (line+1)
lexerMultiLineComment1 k (c:cs) = lexerMultiLineComment1 k cs

lexerMultiLineComment2 :: (Token -> P a) -> P a
lexerMultiLineComment2 k [] = k TokenEOF []
lexerMultiLineComment2 k ('*':'/':cs) = lexer k cs
lexerMultiLineComment2 k ('\n':cs) = \line -> lexerMultiLineComment2 k cs (line+1)
lexerMultiLineComment2 k (c:cs) = lexerMultiLineComment2 k cs
{-# LINE 1 "templates/GenericTemplate.hs" #-}
{-# LINE 1 "templates/GenericTemplate.hs" #-}
{-# LINE 1 "<built-in>" #-}
{-# LINE 1 "<command-line>" #-}
{-# LINE 1 "templates/GenericTemplate.hs" #-}
-- Id: GenericTemplate.hs,v 1.26 2005/01/14 14:47:22 simonmar Exp 

{-# LINE 28 "templates/GenericTemplate.hs" #-}








{-# LINE 49 "templates/GenericTemplate.hs" #-}

{-# LINE 59 "templates/GenericTemplate.hs" #-}

{-# LINE 68 "templates/GenericTemplate.hs" #-}

infixr 9 `HappyStk`
data HappyStk a = HappyStk a (HappyStk a)

-----------------------------------------------------------------------------
-- starting the parse

happyParse start_state = happyNewToken start_state notHappyAtAll notHappyAtAll

-----------------------------------------------------------------------------
-- Accepting the parse

-- If the current token is (1), it means we've just accepted a partial
-- parse (a %partial parser).  We must ignore the saved token on the top of
-- the stack in this case.
happyAccept (1) tk st sts (_ `HappyStk` ans `HappyStk` _) =
	happyReturn1 ans
happyAccept j tk st sts (HappyStk ans _) = 
	 (happyReturn1 ans)

-----------------------------------------------------------------------------
-- Arrays only: do the next action

{-# LINE 155 "templates/GenericTemplate.hs" #-}

-----------------------------------------------------------------------------
-- HappyState data type (not arrays)



newtype HappyState b c = HappyState
        (Int ->                    -- token number
         Int ->                    -- token number (yes, again)
         b ->                           -- token semantic value
         HappyState b c ->              -- current state
         [HappyState b c] ->            -- state stack
         c)



-----------------------------------------------------------------------------
-- Shifting a token

happyShift new_state (1) tk st sts stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--     trace "shifting the error token" $
     new_state i i tk (HappyState (new_state)) ((st):(sts)) (stk)

happyShift new_state i tk st sts stk =
     happyNewToken new_state ((st):(sts)) ((HappyTerminal (tk))`HappyStk`stk)

-- happyReduce is specialised for the common cases.

happySpecReduce_0 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_0 nt fn j tk st@((HappyState (action))) sts stk
     = action nt j tk st ((st):(sts)) (fn `HappyStk` stk)

happySpecReduce_1 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_1 nt fn j tk _ sts@(((st@(HappyState (action))):(_))) (v1`HappyStk`stk')
     = let r = fn v1 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_2 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_2 nt fn j tk _ ((_):(sts@(((st@(HappyState (action))):(_))))) (v1`HappyStk`v2`HappyStk`stk')
     = let r = fn v1 v2 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_3 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_3 nt fn j tk _ ((_):(((_):(sts@(((st@(HappyState (action))):(_))))))) (v1`HappyStk`v2`HappyStk`v3`HappyStk`stk')
     = let r = fn v1 v2 v3 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happyReduce k i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyReduce k nt fn j tk st sts stk
     = case happyDrop (k - ((1) :: Int)) sts of
	 sts1@(((st1@(HappyState (action))):(_))) ->
        	let r = fn stk in  -- it doesn't hurt to always seq here...
       		happyDoSeq r (action nt j tk st1 sts1 r)

happyMonadReduce k nt fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyMonadReduce k nt fn j tk st sts stk =
        happyThen1 (fn stk tk) (\r -> action nt j tk st1 sts1 (r `HappyStk` drop_stk))
       where sts1@(((st1@(HappyState (action))):(_))) = happyDrop k ((st):(sts))
             drop_stk = happyDropStk k stk

happyMonad2Reduce k nt fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyMonad2Reduce k nt fn j tk st sts stk =
       happyThen1 (fn stk tk) (\r -> happyNewToken new_state sts1 (r `HappyStk` drop_stk))
       where sts1@(((st1@(HappyState (action))):(_))) = happyDrop k ((st):(sts))
             drop_stk = happyDropStk k stk





             new_state = action


happyDrop (0) l = l
happyDrop n ((_):(t)) = happyDrop (n - ((1) :: Int)) t

happyDropStk (0) l = l
happyDropStk n (x `HappyStk` xs) = happyDropStk (n - ((1)::Int)) xs

-----------------------------------------------------------------------------
-- Moving to a new state after a reduction

{-# LINE 253 "templates/GenericTemplate.hs" #-}
happyGoto action j tk st = action j j tk (HappyState action)


-----------------------------------------------------------------------------
-- Error recovery ((1) is the error token)

-- parse error if we are in recovery and we fail again
happyFail  (1) tk old_st _ stk =
--	trace "failing" $ 
    	happyError_ tk

{-  We don't need state discarding for our restricted implementation of
    "error".  In fact, it can cause some bogus parses, so I've disabled it
    for now --SDM

-- discard a state
happyFail  (1) tk old_st (((HappyState (action))):(sts)) 
						(saved_tok `HappyStk` _ `HappyStk` stk) =
--	trace ("discarding state, depth " ++ show (length stk))  $
	action (1) (1) tk (HappyState (action)) sts ((saved_tok`HappyStk`stk))
-}

-- Enter error recovery: generate an error token,
--                       save the old token and carry on.
happyFail  i tk (HappyState (action)) sts stk =
--      trace "entering error recovery" $
	action (1) (1) tk (HappyState (action)) sts ( (HappyErrorToken (i)) `HappyStk` stk)

-- Internal happy errors:

notHappyAtAll = error "Internal Happy error\n"

-----------------------------------------------------------------------------
-- Hack to get the typechecker to accept our action functions







-----------------------------------------------------------------------------
-- Seq-ing.  If the --strict flag is given, then Happy emits 
--	happySeq = happyDoSeq
-- otherwise it emits
-- 	happySeq = happyDontSeq

happyDoSeq, happyDontSeq :: a -> b -> b
happyDoSeq   a b = a `seq` b
happyDontSeq a b = b

-----------------------------------------------------------------------------
-- Don't inline any functions from the template.  GHC has a nasty habit
-- of deciding to inline happyGoto everywhere, which increases the size of
-- the generated parser quite a bit.

{-# LINE 317 "templates/GenericTemplate.hs" #-}
{-# NOINLINE happyShift #-}
{-# NOINLINE happySpecReduce_0 #-}
{-# NOINLINE happySpecReduce_1 #-}
{-# NOINLINE happySpecReduce_2 #-}
{-# NOINLINE happySpecReduce_3 #-}
{-# NOINLINE happyReduce #-}
{-# NOINLINE happyMonadReduce #-}
{-# NOINLINE happyGoto #-}
{-# NOINLINE happyFail #-}

-- end of Happy Template.

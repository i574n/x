import gleam/bit_array
import gleam/erlang/atom
import gleam/list
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh13, type Uh37, type Uh36, type Uh39, Uh13Cons, Uh13Nil, Uh36Cons, Uh36Nil, Uh37Cons, Uh37Nil, Uh39Cons, Uh39Nil, Uh3Cons, Uh3Nil, Us2None, Us2Some, Us3None, Us3Some, Us99Byte, Us99Point}
import xsim_frames/part1.{closure1, count_of_text_10, erlang_term_apply, erlang_term_coerce, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2, unicode_erlang_characters_to_binary}
import xsim_frames/part2.{concat_balanced_22}
import xsim_frames/part24.{method466}
import xsim_frames/part9.{method259}

pub fn url_units_465(v0: Uh13, v1: Uh39) -> Uh39 {
    case v0  {
        Uh13Cons(v2, v3) -> {
            let v4 = v2 == 43
            case v4 {
                True -> {
                    let v6 = Us99Point(32)
                    let v7 = Uh39Cons(v6, v1)
                    url_units_465(v3, v7)
                }
                False -> {
                    case v3  {
                        Uh13Cons(v9, v10) -> {
                            case v10  {
                                Uh13Cons(v11, v12) -> {
                                    let v13 = v2 == 37
                                    let v30 =
                                        case v13 {
                                            True -> {
                                                let v14 = v9 >= 48
                                                let v16 =
                                                    case v14 {
                                                        True -> {
                                                            v9 <= 57
                                                        }
                                                        False -> False
                                                    }
                                                let v28 =
                                                    case v16 {
                                                        True -> {
                                                            spiral_wrap_signed(v9 - 48, 32)
                                                        }
                                                        False -> {
                                                            let v18 = v9 >= 97
                                                            let v20 =
                                                                case v18 {
                                                                    True -> {
                                                                        v9 <= 102
                                                                    }
                                                                    False -> False
                                                                }
                                                            case v20 {
                                                                True -> {
                                                                    spiral_wrap_signed(v9 - 87, 32)
                                                                }
                                                                False -> {
                                                                    let v22 = v9 >= 65
                                                                    let v24 =
                                                                        case v22 {
                                                                            True -> {
                                                                                v9 <= 70
                                                                            }
                                                                            False -> False
                                                                        }
                                                                    case v24 {
                                                                        True -> {
                                                                            spiral_wrap_signed(v9 - 55, 32)
                                                                        }
                                                                        False -> -1
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                v28 >= 0
                                            }
                                            False -> False
                                        }
                                    let v47 =
                                        case v30 {
                                            True -> {
                                                let v31 = v11 >= 48
                                                let v33 =
                                                    case v31 {
                                                        True -> {
                                                            v11 <= 57
                                                        }
                                                        False -> False
                                                    }
                                                let v45 =
                                                    case v33 {
                                                        True -> {
                                                            spiral_wrap_signed(v11 - 48, 32)
                                                        }
                                                        False -> {
                                                            let v35 = v11 >= 97
                                                            let v37 =
                                                                case v35 {
                                                                    True -> {
                                                                        v11 <= 102
                                                                    }
                                                                    False -> False
                                                                }
                                                            case v37 {
                                                                True -> {
                                                                    spiral_wrap_signed(v11 - 87, 32)
                                                                }
                                                                False -> {
                                                                    let v39 = v11 >= 65
                                                                    let v41 =
                                                                        case v39 {
                                                                            True -> {
                                                                                v11 <= 70
                                                                            }
                                                                            False -> False
                                                                        }
                                                                    case v41 {
                                                                        True -> {
                                                                            spiral_wrap_signed(v11 - 55, 32)
                                                                        }
                                                                        False -> -1
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                v45 >= 0
                                            }
                                            False -> False
                                        }
                                    case v47 {
                                        True -> {
                                            let v48 = v9 >= 48
                                            let v50 =
                                                case v48 {
                                                    True -> {
                                                        v9 <= 57
                                                    }
                                                    False -> False
                                                }
                                            let v62 =
                                                case v50 {
                                                    True -> {
                                                        spiral_wrap_signed(v9 - 48, 32)
                                                    }
                                                    False -> {
                                                        let v52 = v9 >= 97
                                                        let v54 =
                                                            case v52 {
                                                                True -> {
                                                                    v9 <= 102
                                                                }
                                                                False -> False
                                                            }
                                                        case v54 {
                                                            True -> {
                                                                spiral_wrap_signed(v9 - 87, 32)
                                                            }
                                                            False -> {
                                                                let v56 = v9 >= 65
                                                                let v58 =
                                                                    case v56 {
                                                                        True -> {
                                                                            v9 <= 70
                                                                        }
                                                                        False -> False
                                                                    }
                                                                case v58 {
                                                                    True -> {
                                                                        spiral_wrap_signed(v9 - 55, 32)
                                                                    }
                                                                    False -> -1
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            let v63 = spiral_wrap_signed(v62 * 16, 32)
                                            let v64 = v11 >= 48
                                            let v66 =
                                                case v64 {
                                                    True -> {
                                                        v11 <= 57
                                                    }
                                                    False -> False
                                                }
                                            let v78 =
                                                case v66 {
                                                    True -> {
                                                        spiral_wrap_signed(v11 - 48, 32)
                                                    }
                                                    False -> {
                                                        let v68 = v11 >= 97
                                                        let v70 =
                                                            case v68 {
                                                                True -> {
                                                                    v11 <= 102
                                                                }
                                                                False -> False
                                                            }
                                                        case v70 {
                                                            True -> {
                                                                spiral_wrap_signed(v11 - 87, 32)
                                                            }
                                                            False -> {
                                                                let v72 = v11 >= 65
                                                                let v74 =
                                                                    case v72 {
                                                                        True -> {
                                                                            v11 <= 70
                                                                        }
                                                                        False -> False
                                                                    }
                                                                case v74 {
                                                                    True -> {
                                                                        spiral_wrap_signed(v11 - 55, 32)
                                                                    }
                                                                    False -> -1
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            let v79 = spiral_wrap_signed(v63 + v78, 32)
                                            let v80 = Us99Byte(v79)
                                            let v81 = Uh39Cons(v80, v1)
                                            url_units_465(v12, v81)
                                        }
                                        False -> {
                                            let v83 = Us99Point(v2)
                                            let v84 = Uh39Cons(v83, v1)
                                            url_units_465(v3, v84)
                                        }
                                    }
                                }
                                _ -> {
                                    let v87 = Us99Point(v2)
                                    let v88 = Uh39Cons(v87, v1)
                                    url_units_465(v3, v88)
                                }
                            }
                        }
                        _ -> {
                            let v91 = Us99Point(v2)
                            let v92 = Uh39Cons(v91, v1)
                            url_units_465(v3, v92)
                        }
                    }
                }
            }
        }
        Uh13Nil -> {
            method466(v1, Uh39Nil)
        }
    }
}

pub fn points_of_467(v0: Uh39, v1: Uh13) -> Uh13 {
    case v0  {
        Uh39Cons(v2, v3) -> {
            case v2  {
                Us99Byte(v7) -> {
                    let v8 = v7 < 128
                    case v8 {
                        True -> {
                            let v9 = Uh13Cons(v7, v1)
                            points_of_467(v3, v9)
                        }
                        False -> {
                            case v3  {
                                Uh39Cons(v11, v12) -> {
                                    let v13 = v7 >= 192
                                    let v15 =
                                        case v13 {
                                            True -> {
                                                v7 < 224
                                            }
                                            False -> False
                                        }
                                    let v24 =
                                        case v15 {
                                            True -> {
                                                let v22 =
                                                    case v11  {
                                                        Us99Byte(v16) -> {
                                                            let v17 = v16 >= 128
                                                            let v19 =
                                                                case v17 {
                                                                    True -> {
                                                                        v16 < 192
                                                                    }
                                                                    False -> False
                                                                }
                                                            case v19 {
                                                                True -> {
                                                                    v16 % 64
                                                                }
                                                                False -> -1
                                                            }
                                                        }
                                                        _ -> -1
                                                    }
                                                v22 >= 0
                                            }
                                            False -> False
                                        }
                                    case v24 {
                                        True -> {
                                            let v31 =
                                                case v11  {
                                                    Us99Byte(v25) -> {
                                                        let v26 = v25 >= 128
                                                        let v28 =
                                                            case v26 {
                                                                True -> {
                                                                    v25 < 192
                                                                }
                                                                False -> False
                                                            }
                                                        case v28 {
                                                            True -> {
                                                                v25 % 64
                                                            }
                                                            False -> -1
                                                        }
                                                    }
                                                    _ -> -1
                                                }
                                            let v32 = v7 % 32
                                            let v33 = spiral_wrap_signed(v32 * 64, 32)
                                            let v34 = spiral_wrap_signed(v33 + v31, 32)
                                            let v35 = Uh13Cons(v34, v1)
                                            points_of_467(v12, v35)
                                        }
                                        False -> {
                                            case v12  {
                                                Uh39Cons(v37, v38) -> {
                                                    let v39 = v7 >= 224
                                                    let v41 =
                                                        case v39 {
                                                            True -> {
                                                                v7 < 240
                                                            }
                                                            False -> False
                                                        }
                                                    let v50 =
                                                        case v41 {
                                                            True -> {
                                                                let v48 =
                                                                    case v11  {
                                                                        Us99Byte(v42) -> {
                                                                            let v43 = v42 >= 128
                                                                            let v45 =
                                                                                case v43 {
                                                                                    True -> {
                                                                                        v42 < 192
                                                                                    }
                                                                                    False -> False
                                                                                }
                                                                            case v45 {
                                                                                True -> {
                                                                                    v42 % 64
                                                                                }
                                                                                False -> -1
                                                                            }
                                                                        }
                                                                        _ -> -1
                                                                    }
                                                                v48 >= 0
                                                            }
                                                            False -> False
                                                        }
                                                    let v59 =
                                                        case v50 {
                                                            True -> {
                                                                let v57 =
                                                                    case v37  {
                                                                        Us99Byte(v51) -> {
                                                                            let v52 = v51 >= 128
                                                                            let v54 =
                                                                                case v52 {
                                                                                    True -> {
                                                                                        v51 < 192
                                                                                    }
                                                                                    False -> False
                                                                                }
                                                                            case v54 {
                                                                                True -> {
                                                                                    v51 % 64
                                                                                }
                                                                                False -> -1
                                                                            }
                                                                        }
                                                                        _ -> -1
                                                                    }
                                                                v57 >= 0
                                                            }
                                                            False -> False
                                                        }
                                                    case v59 {
                                                        True -> {
                                                            let v66 =
                                                                case v11  {
                                                                    Us99Byte(v60) -> {
                                                                        let v61 = v60 >= 128
                                                                        let v63 =
                                                                            case v61 {
                                                                                True -> {
                                                                                    v60 < 192
                                                                                }
                                                                                False -> False
                                                                            }
                                                                        case v63 {
                                                                            True -> {
                                                                                v60 % 64
                                                                            }
                                                                            False -> -1
                                                                        }
                                                                    }
                                                                    _ -> -1
                                                                }
                                                            let v73 =
                                                                case v37  {
                                                                    Us99Byte(v67) -> {
                                                                        let v68 = v67 >= 128
                                                                        let v70 =
                                                                            case v68 {
                                                                                True -> {
                                                                                    v67 < 192
                                                                                }
                                                                                False -> False
                                                                            }
                                                                        case v70 {
                                                                            True -> {
                                                                                v67 % 64
                                                                            }
                                                                            False -> -1
                                                                        }
                                                                    }
                                                                    _ -> -1
                                                                }
                                                            let v74 = v7 % 16
                                                            let v75 = spiral_wrap_signed(v74 * 4096, 32)
                                                            let v76 = spiral_wrap_signed(v66 * 64, 32)
                                                            let v77 = spiral_wrap_signed(v75 + v76, 32)
                                                            let v78 = spiral_wrap_signed(v77 + v73, 32)
                                                            let v79 = Uh13Cons(v78, v1)
                                                            points_of_467(v38, v79)
                                                        }
                                                        False -> {
                                                            case v38  {
                                                                Uh39Cons(v81, v82) -> {
                                                                    let v83 = v7 >= 240
                                                                    let v92 =
                                                                        case v83 {
                                                                            True -> {
                                                                                let v90 =
                                                                                    case v11  {
                                                                                        Us99Byte(v84) -> {
                                                                                            let v85 = v84 >= 128
                                                                                            let v87 =
                                                                                                case v85 {
                                                                                                    True -> {
                                                                                                        v84 < 192
                                                                                                    }
                                                                                                    False -> False
                                                                                                }
                                                                                            case v87 {
                                                                                                True -> {
                                                                                                    v84 % 64
                                                                                                }
                                                                                                False -> -1
                                                                                            }
                                                                                        }
                                                                                        _ -> -1
                                                                                    }
                                                                                v90 >= 0
                                                                            }
                                                                            False -> False
                                                                        }
                                                                    let v101 =
                                                                        case v92 {
                                                                            True -> {
                                                                                let v99 =
                                                                                    case v37  {
                                                                                        Us99Byte(v93) -> {
                                                                                            let v94 = v93 >= 128
                                                                                            let v96 =
                                                                                                case v94 {
                                                                                                    True -> {
                                                                                                        v93 < 192
                                                                                                    }
                                                                                                    False -> False
                                                                                                }
                                                                                            case v96 {
                                                                                                True -> {
                                                                                                    v93 % 64
                                                                                                }
                                                                                                False -> -1
                                                                                            }
                                                                                        }
                                                                                        _ -> -1
                                                                                    }
                                                                                v99 >= 0
                                                                            }
                                                                            False -> False
                                                                        }
                                                                    let v110 =
                                                                        case v101 {
                                                                            True -> {
                                                                                let v108 =
                                                                                    case v81  {
                                                                                        Us99Byte(v102) -> {
                                                                                            let v103 = v102 >= 128
                                                                                            let v105 =
                                                                                                case v103 {
                                                                                                    True -> {
                                                                                                        v102 < 192
                                                                                                    }
                                                                                                    False -> False
                                                                                                }
                                                                                            case v105 {
                                                                                                True -> {
                                                                                                    v102 % 64
                                                                                                }
                                                                                                False -> -1
                                                                                            }
                                                                                        }
                                                                                        _ -> -1
                                                                                    }
                                                                                v108 >= 0
                                                                            }
                                                                            False -> False
                                                                        }
                                                                    case v110 {
                                                                        True -> {
                                                                            let v117 =
                                                                                case v11  {
                                                                                    Us99Byte(v111) -> {
                                                                                        let v112 = v111 >= 128
                                                                                        let v114 =
                                                                                            case v112 {
                                                                                                True -> {
                                                                                                    v111 < 192
                                                                                                }
                                                                                                False -> False
                                                                                            }
                                                                                        case v114 {
                                                                                            True -> {
                                                                                                v111 % 64
                                                                                            }
                                                                                            False -> -1
                                                                                        }
                                                                                    }
                                                                                    _ -> -1
                                                                                }
                                                                            let v124 =
                                                                                case v37  {
                                                                                    Us99Byte(v118) -> {
                                                                                        let v119 = v118 >= 128
                                                                                        let v121 =
                                                                                            case v119 {
                                                                                                True -> {
                                                                                                    v118 < 192
                                                                                                }
                                                                                                False -> False
                                                                                            }
                                                                                        case v121 {
                                                                                            True -> {
                                                                                                v118 % 64
                                                                                            }
                                                                                            False -> -1
                                                                                        }
                                                                                    }
                                                                                    _ -> -1
                                                                                }
                                                                            let v131 =
                                                                                case v81  {
                                                                                    Us99Byte(v125) -> {
                                                                                        let v126 = v125 >= 128
                                                                                        let v128 =
                                                                                            case v126 {
                                                                                                True -> {
                                                                                                    v125 < 192
                                                                                                }
                                                                                                False -> False
                                                                                            }
                                                                                        case v128 {
                                                                                            True -> {
                                                                                                v125 % 64
                                                                                            }
                                                                                            False -> -1
                                                                                        }
                                                                                    }
                                                                                    _ -> -1
                                                                                }
                                                                            let v132 = v7 % 8
                                                                            let v133 = spiral_wrap_signed(v132 * 262144, 32)
                                                                            let v134 = spiral_wrap_signed(v117 * 4096, 32)
                                                                            let v135 = spiral_wrap_signed(v133 + v134, 32)
                                                                            let v136 = spiral_wrap_signed(v124 * 64, 32)
                                                                            let v137 = spiral_wrap_signed(v135 + v136, 32)
                                                                            let v138 = spiral_wrap_signed(v137 + v131, 32)
                                                                            let v139 = Uh13Cons(v138, v1)
                                                                            points_of_467(v82, v139)
                                                                        }
                                                                        False -> {
                                                                            let v142 = Uh13Cons(65533, v1)
                                                                            points_of_467(v3, v142)
                                                                        }
                                                                    }
                                                                }
                                                                _ -> {
                                                                    let v146 = Uh13Cons(65533, v1)
                                                                    points_of_467(v3, v146)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                _ -> {
                                                    let v151 = Uh13Cons(65533, v1)
                                                    points_of_467(v3, v151)
                                                }
                                            }
                                        }
                                    }
                                }
                                _ -> {
                                    let v156 = Uh13Cons(65533, v1)
                                    points_of_467(v3, v156)
                                }
                            }
                        }
                    }
                }
                Us99Point(v4) -> {
                    let v5 = Uh13Cons(v4, v1)
                    points_of_467(v3, v5)
                }
            }
        }
        Uh39Nil -> {
            method259(v1, Uh13Nil)
        }
    }
}

pub fn method468(v0: Uh13, v1: Uh3) -> Uh3 {
    case v0  {
        Uh13Cons(v2, v3) -> {
            let v4 = method468(v3, v1)
            let v5 = v2 >= 0
            let v7 =
                case v5 {
                    True -> {
                        v2 <= 1114111
                    }
                    False -> False
                }
            let v11 =
                case v7 {
                    True -> {
                        let v8 = v2 < 55296
                        case v8 {
                            True -> True
                            False -> {
                                v2 > 57343
                            }
                        }
                    }
                    False -> False
                }
            let v14 =
                case v11 {
                    True -> {
                        unicode_erlang_characters_to_binary([v2])
                    }
                    False -> {
                        ""
                    }
                }
            Uh3Cons(v14, v4)
        }
        Uh13Nil -> v1
    }
}

pub fn first_value_464(v0: String, v1: Uh3) -> String {
    case v1  {
        Uh3Cons(v2, v3) -> {
            let v5 = option.from_result(result.map(string.split_once(v2, "="), pair.first))
            let v6 = closure1(Nil)
            let v7 = v5 |> option.map(v6)
            let v9 = v7 |> option.unwrap(Us2None)
            let v13 =
                case v9  {
                    Us2None -> -1
                    Us2Some(v10) -> {
                        bit_array.byte_size(bit_array.from_string(v10))
                    }
                }
            let v14 = v13 < 0
            let #(v25, v26) =
                case v14 {
                    True -> {
                        #(v2, "")
                    }
                    False -> {
                        let v16 = spiral_wrap_signed(v13 - 1, 32)
                        let v17 = spiral_string_slice(v2, 0, v16)
                        let v18 = spiral_wrap_signed(v13 + 1, 32)
                        let v19 = spiral_string_length(v2)
                        let v20 = spiral_wrap_signed(v19 - v13, 32)
                        let v21 = spiral_wrap_signed(v20 - 1, 32)
                        let v22 = spiral_wrap_signed(v18 + v21, 32)
                        let v23 = spiral_wrap_signed(v22 - 1, 32)
                        let v24 = spiral_string_slice(v2, v18, v23)
                        #(v17, v24)
                    }
                }
            let v27 = v26 != ""
            let v45 =
                case v27 {
                    True -> {
                        let v28 = string.to_utf_codepoints(v25)
                        let v29 = v28 |> list.reverse
                        let listm_fold = v29 |> list.fold (Uh13Nil, fn (acc, x) {
                        let v31 = x
                        let v32 = string.utf_codepoint_to_int(v31)
                        let v33 = acc
                        Uh13Cons(v32, v33)
                        })
                        let v35 = listm_fold
                        let v37 = url_units_465(v35, Uh39Nil)
                        let v39 = points_of_467(v37, Uh13Nil)
                        let v41 = method468(v39, Uh3Nil)
                        let v43 = concat_balanced_22("", v41)
                        v43 == v0
                    }
                    False -> False
                }
            let v64 =
                case v45 {
                    True -> {
                        let v46 = string.to_utf_codepoints(v26)
                        let v47 = v46 |> list.reverse
                        let listm_fold = v47 |> list.fold (Uh13Nil, fn (acc, x) {
                        let v49 = x
                        let v50 = string.utf_codepoint_to_int(v49)
                        let v51 = acc
                        Uh13Cons(v50, v51)
                        })
                        let v53 = listm_fold
                        let v55 = url_units_465(v53, Uh39Nil)
                        let v57 = points_of_467(v55, Uh13Nil)
                        let v59 = method468(v57, Uh3Nil)
                        let v61 = concat_balanced_22("", v59)
                        Us2Some(v61)
                    }
                    False -> Us2None
                }
            case v64  {
                Us2None -> first_value_464(v0, v3)
                Us2Some(v65) -> v65
            }
        }
        Uh3Nil -> {
            ""
        }
    }
}

pub fn method469(v0: Uh3, v1: Uh3) -> Uh3 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method469(v3, v1)
            let v5 = v2 != ""
            case v5 {
                True -> Uh3Cons(v2, v4)
                False -> v4
            }
        }
        Uh3Nil -> v1
    }
}

pub fn mix_of_470(v0: String) -> String {
    let v2 = v0 == ""
    let v6 =
        case v2 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v0)
            }
        }
    let v7 = first_value_464("mix", v6)
    let v8 = v7 == ""
    let v10 =
        case v8 {
            True -> {
                ""
            }
            False -> v7
        }
    let v11 = v10 == ""
    let v15 =
        case v11 {
            True -> Uh3Nil
            False -> {
                split_list_2(".", v10)
            }
        }
    let v17 = method469(v15, Uh3Nil)
    case v17  {
        Uh3Cons(v18, v19) -> v18
        Uh3Nil -> {
            ""
        }
    }
}

pub fn method471(v0: Uh3, v1: Uh13) -> Uh13 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method471(v3, v1)
            let v5 = count_of_text_10(v2)
            let v8 =
                case v5  {
                    Us3None -> 0
                    Us3Some(v6) -> v6
                }
            Uh13Cons(v8, v4)
        }
        Uh3Nil -> v1
    }
}

pub fn method472(v0: Uh3, v1: Uh3) -> Bool {
    case v1,v0  {
        Uh3Cons(v2, v3),Uh3Cons(v4, v5) -> {
            let v6 = v2 == v4
            case v6 {
                True -> method472(v5, v3)
                False -> False
            }
        }
        Uh3Nil,Uh3Nil -> True
        _,_ -> False
    }
}

pub fn method474(v0: String, v1: Uh37, v2: Int) -> Int {
    case v1  {
        Uh37Cons(v3, v4, v5) -> {
            let v7 = erlang_term_coerce("")
            let v9 = erlang_term_coerce("created_at")
            let v10 = erlang_term_coerce(v7)
            let v12 = atom.create("maps")
            let v14 = atom.create("get")
            let v15 = []
            let v16 = [v10, ..v15]
            let v17 = [v4, ..v16]
            let v18 = [v9, ..v17]
            let v19 = erlang_term_apply(v12, v14, v18)
            let v20 = erlang_term_coerce(v19)
            let v21 = erlang_term_coerce(v20)
            let v22 = erlang_term_coerce(v21)
            let v23 = erlang_term_coerce(v0)
            let v25 = atom.create("erlang")
            let v27 = atom.create(">=")
            let v28 = []
            let v29 = [v23, ..v28]
            let v30 = [v22, ..v29]
            let v31 = erlang_term_apply(v25, v27, v30)
            let v32 = erlang_term_coerce(v31)
            let v34 =
                case v32 {
                    True -> {
                        spiral_wrap_signed(v2 + 1, 32)
                    }
                    False -> v2
                }
            method474(v0, v5, v34)
        }
        Uh37Nil -> v2
    }
}

pub fn method473(v0: String, v1: Uh36, v2: Uh13) -> Uh13 {
    case v1  {
        Uh36Cons(v3, v4) -> {
            let v5 = method473(v0, v4, v2)
            let v7 = method474(v0, v3, 0)
            Uh13Cons(v7, v5)
        }
        Uh36Nil -> v2
    }
}

pub fn method477(v0: Uh37, v1: Uh37) -> Uh37 {
    case v0  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = Uh37Cons(v2, v3, v1)
            method477(v4, v5)
        }
        Uh37Nil -> v1
    }
}

pub fn method476(v0: Uh36, v1: Uh36) -> Uh36 {
    case v0  {
        Uh36Cons(v2, v3) -> {
            let v4 = method476(v3, v1)
            let v6 = method477(v2, Uh37Nil)
            Uh36Cons(v6, v4)
        }
        Uh36Nil -> v1
    }
}

pub fn dropped_480(v0: Int, v1: Uh37) -> Uh37 {
    case v1  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = v0 > 0
            case v5 {
                True -> {
                    let v6 = spiral_wrap_signed(v0 - 1, 32)
                    dropped_480(v6, v4)
                }
                False -> v1
            }
        }
        _ -> v1
    }
}

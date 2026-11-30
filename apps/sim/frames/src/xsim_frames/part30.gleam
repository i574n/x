import gleam/bit_array
import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh29, type Uh36, type Us112, type Us113, Uh29Cons, Uh29Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Us110None, Us110Some, Us112Elsewhere, Us112Following, Us112Lookup, Us112SearchAll, Us112SearchRecent, Us112Single, Us112Timeline, Us112UsersBy, Us112UsersByIds, Us113Error, Us113Ok, Us2None, Us2Some, Us3None, Us3Some}
import xsim_frames/part1.{closure1, count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{items_from_300, method299}
import xsim_frames/part25.{first_value_465}
import xsim_frames/part29.{method576, method577}

pub fn log_row_575(v0: String, v1: String, v2: String, _v3: String, v4: String, v5: String) -> Dynamic {
    let v6 = v0 == "POST"
    let v7 = "\r\n\r\n"
    let v8 = option.from_result(result.map(string.split_once(v4, v7), pair.first))
    let v9 = closure1(Nil)
    let v10 = v8 |> option.map(v9)
    let v12 = v10 |> option.unwrap(Us2None)
    let v16 =
        case v12  {
            Us2None -> -1
            Us2Some(v13) -> {
                bit_array.byte_size(bit_array.from_string(v13))
            }
        }
    let v17 = spiral_wrap_signed(v16 + 4, 32)
    let v18 = option.from_result(result.map(string.split_once(v4, v7), pair.first))
    let v19 = v18 |> option.map(v9)
    let v21 = v19 |> option.unwrap(Us2None)
    let v25 =
        case v21  {
            Us2None -> -1
            Us2Some(v22) -> {
                bit_array.byte_size(bit_array.from_string(v22))
            }
        }
    let v26 = v25 < 0
    let v33 =
        case v26 {
            True -> {
                ""
            }
            False -> {
                let v28 = spiral_string_length(v4)
                let v29 = spiral_wrap_signed(v28 - v17, 32)
                let v30 = spiral_wrap_signed(v17 + v29, 32)
                let v31 = spiral_wrap_signed(v30 - 1, 32)
                spiral_string_slice(v4, v17, v31)
            }
        }
    let v34 = erlang_term_coerce(v33)
    let v39 =
        case v6 {
            True -> {
                Uh37Cons("body", v34, Uh37Nil)
            }
            False -> Uh37Nil
        }
    let v40 = v5 != ""
    let v41 = erlang_term_coerce(v40)
    let v42 = v5 == ""
    let v47 =
        case v42 {
            True -> {
                let v44 = atom.create("null")
                erlang_term_coerce(v44)
            }
            False -> {
                erlang_term_coerce(v5)
            }
        }
    let v48 = erlang_term_coerce(v0)
    let v49 = erlang_term_coerce(v1)
    let v50 = erlang_term_coerce(v2)
    let v52 = method576(v39, Uh37Nil)
    let v54 = method577(v52, Uh29Nil)
    let v56 = atom.create("context")
    let v57 = erlang_term_coerce(v56)
    let v58 = []
    let v59 = [v47, ..v58]
    let v60 = [v57, ..v59]
    let v61 = erlang_term_tuple(v60)
    let v63 = atom.create("authorized")
    let v64 = erlang_term_coerce(v63)
    let v65 = []
    let v66 = [v41, ..v65]
    let v67 = [v64, ..v66]
    let v68 = erlang_term_tuple(v67)
    let v70 = atom.create("query")
    let v71 = erlang_term_coerce(v70)
    let v72 = []
    let v73 = [v50, ..v72]
    let v74 = [v71, ..v73]
    let v75 = erlang_term_tuple(v74)
    let v77 = atom.create("path")
    let v78 = erlang_term_coerce(v77)
    let v79 = []
    let v80 = [v49, ..v79]
    let v81 = [v78, ..v80]
    let v82 = erlang_term_tuple(v81)
    let v84 = atom.create("method")
    let v85 = erlang_term_coerce(v84)
    let v86 = []
    let v87 = [v48, ..v86]
    let v88 = [v85, ..v87]
    let v89 = erlang_term_tuple(v88)
    let v90 = []
    let v91 = method299(v54, v90)
    let v92 = [v61, ..v91]
    let v93 = [v68, ..v92]
    let v94 = [v75, ..v93]
    let v95 = [v82, ..v94]
    let v96 = [v89, ..v95]
    let v97 = erlang_term_coerce(v96)
    let v99 = atom.create("maps")
    let v101 = atom.create("from_list")
    let v102 = []
    let v103 = [v97, ..v102]
    erlang_term_apply(v99, v101, v103)
}

pub fn logged_574(v0: String, v1: String, v2: String, v3: String, v4: String, v5: String, v6: String) -> Nil {
    let v7 = log_row_575(v1, v2, v3, v4, v5, v6)
    let v9 = atom.create("json")
    let v11 = atom.create("encode")
    let v12 = []
    let v13 = [v7, ..v12]
    let v14 = erlang_term_apply(v9, v11, v13)
    let v16 = atom.create("erlang")
    let v18 = atom.create("iolist_to_binary")
    let v19 = []
    let v20 = [v14, ..v19]
    let v21 = erlang_term_apply(v16, v18, v20)
    let v22 = erlang_term_coerce(v21)
    let v23 = { v22 } <> { "\n" }
    let v24 = erlang_term_coerce(v0)
    let v25 = erlang_term_coerce(v23)
    let v27 = atom.create("append")
    let v28 = erlang_term_coerce(v27)
    let v29 = []
    let v30 = [v28, ..v29]
    let v31 = erlang_term_coerce(v30)
    let v33 = atom.create("file")
    let v35 = atom.create("write_file")
    let v36 = []
    let v37 = [v31, ..v36]
    let v38 = [v25, ..v37]
    let v39 = [v24, ..v38]
    let v40 = erlang_term_apply(v33, v35, v39)
    let v42 = atom.create("ok")
    let v43 = erlang_term_coerce(v42)
    let _v44 = v40 == v43
    Nil
}

pub fn ok_c153(capt: Nil) -> fn(Dynamic) -> Us113 {
    fn (v0) {
        Us113Ok(v0)
    }
}

pub fn method581() -> fn(Dynamic) -> Us113 {
    ok_c153(Nil)
}

pub fn error_c154(capt: Nil) -> fn(Nil) -> Us113 {
    fn (dom) {
        Us113Error
    }
}

pub fn method582() -> fn(Nil) -> Us113 {
    error_c154(Nil)
}

pub fn route_of_580(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), _v4: Int, _v5: dict.Dict(String, Dynamic), _v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, _v13: String, _v14: String, v15: String) -> Us112 {
    let v16 = v15 == ""
    let v20 =
        case v16 {
            True -> Uh3Nil
            False -> {
                split_list_2("/", v15)
            }
        }
    case v20  {
        Uh3Cons(v21, v22) -> {
            let v23 = "" == v21
            case v23 {
                True -> {
                    case v22  {
                        Uh3Cons(v24, v25) -> {
                            let v26 = "2" == v24
                            case v26 {
                                True -> {
                                    case v25  {
                                        Uh3Cons(v27, v28) -> {
                                            let v29 = "users" == v27
                                            case v29 {
                                                True -> {
                                                    case v28  {
                                                        Uh3Cons(v30, v31) -> {
                                                            let v32 = "by" == v30
                                                            case v32 {
                                                                True -> {
                                                                    case v31  {
                                                                        Uh3Cons(v34, v35) -> {
                                                                            case v35  {
                                                                                Uh3Nil -> {
                                                                                    let v36 = dict.has_key(v3, v30)
                                                                                    let v37 = v36 == False
                                                                                    case v37 {
                                                                                        True -> Us112Elsewhere
                                                                                        False -> {
                                                                                            let v39 = v34 == "following"
                                                                                            case v39 {
                                                                                                True -> {
                                                                                                    let v40 = dict.get(v3, v30)
                                                                                                    let v41 = method581()
                                                                                                    let v42 = method582()
                                                                                                    let v43 = case v40 { Ok(x) -> v41(x) Error(x) -> v42(x) }
                                                                                                    let v48 =
                                                                                                        case v43  {
                                                                                                            Us113Error -> Us110None
                                                                                                            Us113Ok(v44) -> Us110Some(v44)
                                                                                                        }
                                                                                                    let v52 =
                                                                                                        case v48  {
                                                                                                            Us110None -> panic as "dict.present: the key is not in the dict"
                                                                                                            Us110Some(v49) -> v49
                                                                                                        }
                                                                                                    Us112Following(v52)
                                                                                                }
                                                                                                False -> {
                                                                                                    let v54 = v34 == "tweets"
                                                                                                    case v54 {
                                                                                                        True -> {
                                                                                                            let v55 = dict.get(v3, v30)
                                                                                                            let v56 = method581()
                                                                                                            let v57 = method582()
                                                                                                            let v58 = case v55 { Ok(x) -> v56(x) Error(x) -> v57(x) }
                                                                                                            let v63 =
                                                                                                                case v58  {
                                                                                                                    Us113Error -> Us110None
                                                                                                                    Us113Ok(v59) -> Us110Some(v59)
                                                                                                                }
                                                                                                            let v67 =
                                                                                                                case v63  {
                                                                                                                    Us110None -> panic as "dict.present: the key is not in the dict"
                                                                                                                    Us110Some(v64) -> v64
                                                                                                                }
                                                                                                            Us112Timeline(v67)
                                                                                                        }
                                                                                                        False -> Us112Elsewhere
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                                _ -> Us112Elsewhere
                                                                            }
                                                                        }
                                                                        Uh3Nil -> Us112UsersBy
                                                                    }
                                                                }
                                                                False -> {
                                                                    case v31  {
                                                                        Uh3Cons(v77, v78) -> {
                                                                            case v78  {
                                                                                Uh3Nil -> {
                                                                                    let v79 = dict.has_key(v3, v30)
                                                                                    let v80 = v79 == False
                                                                                    case v80 {
                                                                                        True -> Us112Elsewhere
                                                                                        False -> {
                                                                                            let v82 = v77 == "following"
                                                                                            case v82 {
                                                                                                True -> {
                                                                                                    let v83 = dict.get(v3, v30)
                                                                                                    let v84 = method581()
                                                                                                    let v85 = method582()
                                                                                                    let v86 = case v83 { Ok(x) -> v84(x) Error(x) -> v85(x) }
                                                                                                    let v91 =
                                                                                                        case v86  {
                                                                                                            Us113Error -> Us110None
                                                                                                            Us113Ok(v87) -> Us110Some(v87)
                                                                                                        }
                                                                                                    let v95 =
                                                                                                        case v91  {
                                                                                                            Us110None -> panic as "dict.present: the key is not in the dict"
                                                                                                            Us110Some(v92) -> v92
                                                                                                        }
                                                                                                    Us112Following(v95)
                                                                                                }
                                                                                                False -> {
                                                                                                    let v97 = v77 == "tweets"
                                                                                                    case v97 {
                                                                                                        True -> {
                                                                                                            let v98 = dict.get(v3, v30)
                                                                                                            let v99 = method581()
                                                                                                            let v100 = method582()
                                                                                                            let v101 = case v98 { Ok(x) -> v99(x) Error(x) -> v100(x) }
                                                                                                            let v106 =
                                                                                                                case v101  {
                                                                                                                    Us113Error -> Us110None
                                                                                                                    Us113Ok(v102) -> Us110Some(v102)
                                                                                                                }
                                                                                                            let v110 =
                                                                                                                case v106  {
                                                                                                                    Us110None -> panic as "dict.present: the key is not in the dict"
                                                                                                                    Us110Some(v107) -> v107
                                                                                                                }
                                                                                                            Us112Timeline(v110)
                                                                                                        }
                                                                                                        False -> Us112Elsewhere
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                                _ -> Us112Elsewhere
                                                                            }
                                                                        }
                                                                        _ -> Us112Elsewhere
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Uh3Nil -> Us112UsersByIds
                                                    }
                                                }
                                                False -> {
                                                    let v124 = "tweets" == v27
                                                    case v124 {
                                                        True -> {
                                                            case v28  {
                                                                Uh3Cons(v126, v127) -> {
                                                                    case v127  {
                                                                        Uh3Nil -> Us112Single(v126)
                                                                        _ -> {
                                                                            let v129 = "search" == v126
                                                                            case v129 {
                                                                                True -> {
                                                                                    case v127  {
                                                                                        Uh3Cons(v130, v131) -> {
                                                                                            case v131  {
                                                                                                Uh3Nil -> {
                                                                                                    let v132 = v130 == "recent"
                                                                                                    case v132 {
                                                                                                        True -> Us112SearchRecent
                                                                                                        False -> {
                                                                                                            let v134 = v130 == "all"
                                                                                                            case v134 {
                                                                                                                True -> Us112SearchAll
                                                                                                                False -> Us112Elsewhere
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                                _ -> Us112Elsewhere
                                                                                            }
                                                                                        }
                                                                                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                                                                                    }
                                                                                }
                                                                                False -> Us112Elsewhere
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Uh3Nil -> Us112Lookup
                                                            }
                                                        }
                                                        False -> Us112Elsewhere
                                                    }
                                                }
                                            }
                                        }
                                        _ -> Us112Elsewhere
                                    }
                                }
                                False -> Us112Elsewhere
                            }
                        }
                        _ -> Us112Elsewhere
                    }
                }
                False -> Us112Elsewhere
            }
        }
        _ -> Us112Elsewhere
    }
}

pub fn method586(v0: Uh29, v1: Uh3) -> Uh3 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method586(v3, v1)
            let v5 = "erlang"
            let v6 = atom.create(v5)
            let v8 = atom.create("is_binary")
            let v9 = []
            let v10 = [v2, ..v9]
            let v11 = erlang_term_apply(v6, v8, v10)
            let v12 = erlang_term_coerce(v11)
            let v21 =
                case v12 {
                    True -> {
                        erlang_term_coerce(v2)
                    }
                    False -> {
                        let v14 = atom.create(v5)
                        let v16 = atom.create("integer_to_binary")
                        let v17 = []
                        let v18 = [v2, ..v17]
                        let v19 = erlang_term_apply(v14, v16, v18)
                        erlang_term_coerce(v19)
                    }
                }
            Uh3Cons(v21, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn method587(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh3, v16: Uh3) -> Uh3 {
    case v15  {
        Uh3Cons(v17, v18) -> {
            let v19 = method587(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = dict.has_key(v3, v17)
            case v20 {
                True -> Uh3Cons(v17, v19)
                False -> v19
            }
        }
        Uh3Nil -> v16
    }
}

pub fn method588(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh3, v16: Uh29) -> Uh29 {
    case v15  {
        Uh3Cons(v17, v18) -> {
            let v19 = method588(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = dict.get(v3, v17)
            let v21 = method581()
            let v22 = method582()
            let v23 = case v20 { Ok(x) -> v21(x) Error(x) -> v22(x) }
            let v28 =
                case v23  {
                    Us113Error -> Us110None
                    Us113Ok(v24) -> Us110Some(v24)
                }
            let v32 =
                case v28  {
                    Us110None -> panic as "dict.present: the key is not in the dict"
                    Us110Some(v29) -> v29
                }
            Uh29Cons(v32, v19)
        }
        Uh3Nil -> v16
    }
}

pub fn followed_585(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic) -> Uh29 {
    let v16 = []
    let v17 = erlang_term_coerce(v16)
    let v19 = erlang_term_coerce("following")
    let v20 = erlang_term_coerce(v17)
    let v22 = atom.create("maps")
    let v24 = atom.create("get")
    let v25 = []
    let v26 = [v20, ..v25]
    let v27 = [v15, ..v26]
    let v28 = [v19, ..v27]
    let v29 = erlang_term_apply(v22, v24, v28)
    let v30 = erlang_term_coerce(v29)
    let v32 = atom.create("lists")
    let v34 = atom.create("reverse")
    let v35 = []
    let v36 = [v30, ..v35]
    let v37 = erlang_term_apply(v32, v34, v36)
    let v39 = items_from_300(v37, Uh29Nil)
    let v41 = method586(v39, Uh3Nil)
    let v43 = method587(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v41, Uh3Nil)
    method588(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v43, Uh29Nil)
}

pub fn sliced_589(v0: Int, v1: Int, v2: Uh29) -> Uh29 {
    case v2  {
        Uh29Cons(v3, v4) -> {
            let v5 = v0 > 0
            case v5 {
                True -> {
                    let v6 = spiral_wrap_signed(v0 - 1, 32)
                    sliced_589(v6, v1, v4)
                }
                False -> {
                    let v8 = v1 > 0
                    case v8 {
                        True -> {
                            let v10 = spiral_wrap_signed(v1 - 1, 32)
                            let v11 = sliced_589(0, v10, v4)
                            Uh29Cons(v3, v11)
                        }
                        False -> Uh29Nil
                    }
                }
            }
        }
        _ -> Uh29Nil
    }
}

pub fn method590(v0: Uh29, v1: Int) -> Int {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = spiral_wrap_signed(v1 + 1, 32)
            method590(v3, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn method591(v0: Uh29, v1: Uh29) -> Uh29 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method591(v3, v1)
            let v5 = ""
            let v6 = erlang_term_coerce(v5)
            let v7 = "username"
            let v8 = erlang_term_coerce(v7)
            let v9 = erlang_term_coerce(v6)
            let v10 = "maps"
            let v11 = atom.create(v10)
            let v12 = "get"
            let v13 = atom.create(v12)
            let v14 = []
            let v15 = [v9, ..v14]
            let v16 = [v2, ..v15]
            let v17 = [v8, ..v16]
            let v18 = erlang_term_apply(v11, v13, v17)
            let v19 = erlang_term_coerce(v18)
            let v20 = erlang_term_coerce(v5)
            let v21 = "name"
            let v22 = erlang_term_coerce(v21)
            let v23 = erlang_term_coerce(v20)
            let v24 = atom.create(v10)
            let v25 = atom.create(v12)
            let v26 = []
            let v27 = [v23, ..v26]
            let v28 = [v2, ..v27]
            let v29 = [v22, ..v28]
            let v30 = erlang_term_apply(v24, v25, v29)
            let v31 = erlang_term_coerce(v30)
            let v32 = erlang_term_coerce(v5)
            let v33 = "id"
            let v34 = erlang_term_coerce(v33)
            let v35 = erlang_term_coerce(v32)
            let v36 = atom.create(v10)
            let v37 = atom.create(v12)
            let v38 = []
            let v39 = [v35, ..v38]
            let v40 = [v2, ..v39]
            let v41 = [v34, ..v40]
            let v42 = erlang_term_apply(v36, v37, v41)
            let v43 = erlang_term_coerce(v42)
            let v44 = atom.create(v7)
            let v45 = erlang_term_coerce(v44)
            let v46 = []
            let v47 = [v19, ..v46]
            let v48 = [v45, ..v47]
            let v49 = erlang_term_tuple(v48)
            let v50 = atom.create(v21)
            let v51 = erlang_term_coerce(v50)
            let v52 = []
            let v53 = [v31, ..v52]
            let v54 = [v51, ..v53]
            let v55 = erlang_term_tuple(v54)
            let v56 = atom.create(v33)
            let v57 = erlang_term_coerce(v56)
            let v58 = []
            let v59 = [v43, ..v58]
            let v60 = [v57, ..v59]
            let v61 = erlang_term_tuple(v60)
            let v62 = []
            let v63 = [v49, ..v62]
            let v64 = [v55, ..v63]
            let v65 = [v61, ..v64]
            let v66 = erlang_term_coerce(v65)
            let v67 = atom.create(v10)
            let v69 = atom.create("from_list")
            let v70 = []
            let v71 = [v66, ..v70]
            let v72 = erlang_term_apply(v67, v69, v71)
            Uh29Cons(v72, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn following_body_584(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic, v16: Int, v17: Int) -> Dynamic {
    let v18 = followed_585(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
    let v19 = sliced_589(v16, v17, v18)
    let v21 = method590(v19, 0)
    let v22 = spiral_wrap_signed(v16 + v17, 32)
    let v24 = method590(v18, 0)
    let v25 = v22 < v24
    let v33 =
        case v25 {
            True -> {
                let v26 = int.to_string(v22)
                let v27 = { "p" } <> { v26 }
                let v28 = erlang_term_coerce(v27)
                Uh37Cons("next_token", v28, Uh37Nil)
            }
            False -> Uh37Nil
        }
    let v34 = erlang_term_coerce(v21)
    let v36 = method577(v33, Uh29Nil)
    let v38 = atom.create("result_count")
    let v39 = erlang_term_coerce(v38)
    let v40 = []
    let v41 = [v34, ..v40]
    let v42 = [v39, ..v41]
    let v43 = erlang_term_tuple(v42)
    let v44 = []
    let v45 = method299(v36, v44)
    let v46 = [v43, ..v45]
    let v47 = erlang_term_coerce(v46)
    let v48 = "maps"
    let v49 = atom.create(v48)
    let v50 = "from_list"
    let v51 = atom.create(v50)
    let v52 = []
    let v53 = [v47, ..v52]
    let v54 = erlang_term_apply(v49, v51, v53)
    let v56 = method591(v19, Uh29Nil)
    let v64 =
        case v56  {
            Uh29Nil -> Uh37Nil
            _ -> {
                let v58 = []
                let v59 = method299(v56, v58)
                let v60 = erlang_term_coerce(v59)
                Uh37Cons("data", v60, Uh37Nil)
            }
        }
    let v67 = Uh37Cons("meta", v54, Uh37Nil)
    let v68 = method576(v64, v67)
    let v70 = method577(v68, Uh29Nil)
    let v71 = []
    let v72 = method299(v70, v71)
    let v73 = erlang_term_coerce(v72)
    let v74 = atom.create(v48)
    let v75 = atom.create(v50)
    let v76 = []
    let v77 = [v73, ..v76]
    erlang_term_apply(v74, v75, v77)
}

pub fn following_583(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic, v16: String) -> #(Int, Dynamic) {
    let v18 = v16 == ""
    let v22 =
        case v18 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v16)
            }
        }
    let v23 = first_value_465("max_results", v22)
    let v24 = v23 == ""
    let v26 =
        case v24 {
            True -> {
                "100"
            }
            False -> v23
        }
    let v27 = count_of_text_10(v26)
    let v33 =
        case v27  {
            Us3None -> False
            Us3Some(v28) -> {
                let v29 = v28 >= 1
                case v29 {
                    True -> {
                        v28 <= 1000
                    }
                    False -> False
                }
            }
        }
    case v33 {
        True -> {
            let v38 =
                case v18 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2("&", v16)
                    }
                }
            let v39 = first_value_465("pagination_token", v38)
            let v40 = v39 == ""
            let v42 =
                case v40 {
                    True -> {
                        "p0"
                    }
                    False -> v39
                }
            let v43 = spiral_string_length(v42)
            let v44 = spiral_wrap_signed(v43 - 1, 32)
            let v45 = spiral_wrap_signed(1 + v44, 32)
            let v46 = spiral_wrap_signed(v45 - 1, 32)
            let v47 = spiral_string_slice(v42, 1, v46)
            let v48 = count_of_text_10(v47)
            let v51 =
                case v48  {
                    Us3None -> 0
                    Us3Some(v49) -> v49
                }
            let v52 = count_of_text_10(v26)
            let v55 =
                case v52  {
                    Us3None -> 0
                    Us3Some(v53) -> v53
                }
            let v56 = v55 < v4
            let v57 =
                case v56 {
                    True -> v55
                    False -> v4
                }
            let v58 = following_body_584(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v51, v57)
            #(200, v58)
        }
        False -> {
            let v59 = { "max_results must be 1..1000, got " } <> { v26 }
            let v61 = erlang_term_coerce("Invalid Request")
            let v62 = erlang_term_coerce(v59)
            let v64 = erlang_term_coerce("about:blank")
            let v65 = erlang_term_coerce(400)
            let v67 = atom.create("status")
            let v68 = erlang_term_coerce(v67)
            let v69 = []
            let v70 = [v65, ..v69]
            let v71 = [v68, ..v70]
            let v72 = erlang_term_tuple(v71)
            let v74 = atom.create("type")
            let v75 = erlang_term_coerce(v74)
            let v76 = []
            let v77 = [v64, ..v76]
            let v78 = [v75, ..v77]
            let v79 = erlang_term_tuple(v78)
            let v81 = atom.create("detail")
            let v82 = erlang_term_coerce(v81)
            let v83 = []
            let v84 = [v62, ..v83]
            let v85 = [v82, ..v84]
            let v86 = erlang_term_tuple(v85)
            let v88 = atom.create("title")
            let v89 = erlang_term_coerce(v88)
            let v90 = []
            let v91 = [v61, ..v90]
            let v92 = [v89, ..v91]
            let v93 = erlang_term_tuple(v92)
            let v94 = []
            let v95 = [v72, ..v94]
            let v96 = [v79, ..v95]
            let v97 = [v86, ..v96]
            let v98 = [v93, ..v97]
            let v99 = erlang_term_coerce(v98)
            let v101 = atom.create("maps")
            let v103 = atom.create("from_list")
            let v104 = []
            let v105 = [v99, ..v104]
            let v106 = erlang_term_apply(v101, v103, v105)
            #(400, v106)
        }
    }
}

import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import xsim_frames/types.{type Uh3, type Us2, type Uh29, type Uh36, Uh29Cons, Uh29Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Uh53Cons, Uh53Nil, Us110None, Us110Some, Us113Error, Us113Ok, Us2None, Us2Some, Us3None, Us3Some}
import xsim_frames/part1.{count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{items_from_300, method299}
import xsim_frames/part25.{first_value_464}
import xsim_frames/part29.{method574, method575, method579, method580}

pub fn method584(v0: Uh29, v1: Uh3) -> Uh3 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method584(v3, v1)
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

pub fn method585(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh3, v16: Uh3) -> Uh3 {
    case v15  {
        Uh3Cons(v17, v18) -> {
            let v19 = method585(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = dict.has_key(v3, v17)
            case v20 {
                True -> Uh3Cons(v17, v19)
                False -> v19
            }
        }
        Uh3Nil -> v16
    }
}

pub fn method586(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh3, v16: Uh29) -> Uh29 {
    case v15  {
        Uh3Cons(v17, v18) -> {
            let v19 = method586(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = dict.get(v3, v17)
            let v21 = method579()
            let v22 = method580()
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

pub fn followed_583(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic) -> Uh29 {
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
    let v41 = method584(v39, Uh3Nil)
    let v43 = method585(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v41, Uh3Nil)
    method586(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v43, Uh29Nil)
}

pub fn sliced_587(v0: Int, v1: Int, v2: Uh29) -> Uh29 {
    case v2  {
        Uh29Cons(v3, v4) -> {
            let v5 = v0 > 0
            case v5 {
                True -> {
                    let v6 = spiral_wrap_signed(v0 - 1, 32)
                    sliced_587(v6, v1, v4)
                }
                False -> {
                    let v8 = v1 > 0
                    case v8 {
                        True -> {
                            let v10 = spiral_wrap_signed(v1 - 1, 32)
                            let v11 = sliced_587(0, v10, v4)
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

pub fn method588(v0: Uh29, v1: Int) -> Int {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = spiral_wrap_signed(v1 + 1, 32)
            method588(v3, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn method589(v0: Uh29, v1: Uh29) -> Uh29 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method589(v3, v1)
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

pub fn following_body_582(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic, v16: Int, v17: Int) -> Dynamic {
    let v18 = followed_583(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
    let v19 = sliced_587(v16, v17, v18)
    let v21 = method588(v19, 0)
    let v22 = spiral_wrap_signed(v16 + v17, 32)
    let v24 = method588(v18, 0)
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
    let v36 = method575(v33, Uh29Nil)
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
    let v56 = method589(v19, Uh29Nil)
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
    let v68 = method574(v64, v67)
    let v70 = method575(v68, Uh29Nil)
    let v71 = []
    let v72 = method299(v70, v71)
    let v73 = erlang_term_coerce(v72)
    let v74 = atom.create(v48)
    let v75 = atom.create(v50)
    let v76 = []
    let v77 = [v73, ..v76]
    erlang_term_apply(v74, v75, v77)
}

pub fn following_581(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Dynamic, v16: String) -> #(Int, Dynamic) {
    let v18 = v16 == ""
    let v22 =
        case v18 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v16)
            }
        }
    let v23 = first_value_464("max_results", v22)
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
            let v39 = first_value_464("pagination_token", v38)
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
            let v58 = following_body_582(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v51, v57)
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

pub fn timeline_fault_592(v0: Dynamic) -> Us2 {
    let v1 = "plain_status"
    let v2 = erlang_term_coerce(v1)
    let v3 = "maps"
    let v4 = atom.create(v3)
    let v5 = "is_key"
    let v6 = atom.create(v5)
    let v7 = []
    let v8 = [v0, ..v7]
    let v9 = [v2, ..v8]
    let v10 = erlang_term_apply(v4, v6, v9)
    let v11 = erlang_term_coerce(v10)
    case v11 {
        True -> {
            let v12 = erlang_term_coerce(v1)
            let v13 = erlang_term_coerce(0)
            let v14 = atom.create(v3)
            let v15 = "get"
            let v16 = atom.create(v15)
            let v17 = []
            let v18 = [v13, ..v17]
            let v19 = [v0, ..v18]
            let v20 = [v12, ..v19]
            let v21 = erlang_term_apply(v14, v16, v20)
            let v22 = erlang_term_coerce(v21)
            let v24 = erlang_term_coerce("")
            let v26 = erlang_term_coerce("plain_body")
            let v27 = erlang_term_coerce(v24)
            let v28 = atom.create(v3)
            let v29 = atom.create(v15)
            let v30 = []
            let v31 = [v27, ..v30]
            let v32 = [v0, ..v31]
            let v33 = [v26, ..v32]
            let v34 = erlang_term_apply(v28, v29, v33)
            let v35 = erlang_term_coerce(v34)
            let v36 = erlang_term_coerce(v35)
            let v37 = int.to_string(v22)
            let v38 = { "HTTP/1.1 " } <> { v37 }
            let v39 = { v38 } <> { " " }
            let v40 = 503 == v22
            let v45 =
                case v40 {
                    True -> {
                        Uh53Cons(503, "Service Unavailable", Uh53Nil)
                    }
                    False -> Uh53Nil
                }
            let v46 = 502 == v22
            let v49 =
                case v46 {
                    True -> {
                        Uh53Cons(502, "Bad Gateway", v45)
                    }
                    False -> v45
                }
            let v50 = 500 == v22
            let v53 =
                case v50 {
                    True -> {
                        Uh53Cons(500, "Internal Server Error", v49)
                    }
                    False -> v49
                }
            let v54 = 429 == v22
            let v57 =
                case v54 {
                    True -> {
                        Uh53Cons(429, "Too Many Requests", v53)
                    }
                    False -> v53
                }
            let v58 = 422 == v22
            let v61 =
                case v58 {
                    True -> {
                        Uh53Cons(422, "Unprocessable Entity", v57)
                    }
                    False -> v57
                }
            let v62 = 409 == v22
            let v65 =
                case v62 {
                    True -> {
                        Uh53Cons(409, "Conflict", v61)
                    }
                    False -> v61
                }
            let v66 = 404 == v22
            let v69 =
                case v66 {
                    True -> {
                        Uh53Cons(404, "Not Found", v65)
                    }
                    False -> v65
                }
            let v70 = 403 == v22
            let v73 =
                case v70 {
                    True -> {
                        Uh53Cons(403, "Forbidden", v69)
                    }
                    False -> v69
                }
            let v74 = 402 == v22
            let v77 =
                case v74 {
                    True -> {
                        Uh53Cons(402, "Payment Required", v73)
                    }
                    False -> v73
                }
            let v78 = 401 == v22
            let v81 =
                case v78 {
                    True -> {
                        Uh53Cons(401, "Unauthorized", v77)
                    }
                    False -> v77
                }
            let v82 = 400 == v22
            let v85 =
                case v82 {
                    True -> {
                        Uh53Cons(400, "Bad Request", v81)
                    }
                    False -> v81
                }
            let v86 = 204 == v22
            let v89 =
                case v86 {
                    True -> {
                        Uh53Cons(204, "No Content", v85)
                    }
                    False -> v85
                }
            let v90 = 201 == v22
            let v93 =
                case v90 {
                    True -> {
                        Uh53Cons(201, "Created", v89)
                    }
                    False -> v89
                }
            let v94 = 200 == v22
            let v97 =
                case v94 {
                    True -> {
                        Uh53Cons(200, "OK", v93)
                    }
                    False -> v93
                }
            let v103 =
                case v97  {
                    Uh53Cons(v98, v99, v100) -> v99
                    Uh53Nil -> {
                        "Status"
                    }
                }
            let v104 = { v39 } <> { v103 }
            let v105 = erlang_term_coerce(v36)
            let v107 = atom.create("erlang")
            let v109 = atom.create("byte_size")
            let v110 = []
            let v111 = [v105, ..v110]
            let v112 = erlang_term_apply(v107, v109, v111)
            let v113 = erlang_term_coerce(v112)
            let v114 = int.to_string(v113)
            let v115 = { "\r\nContent-Length: " } <> { v114 }
            let v116 = { "\r\nContent-Type: application/json; charset=utf-8" } <> { v115 }
            let v117 = { v116 } <> { "\r\nConnection: close\r\n\r\n" }
            let v118 = { v104 } <> { v117 }
            let v119 = { v118 } <> { v36 }
            Us2Some(v119)
        }
        False -> {
            let v121 = "status"
            let v122 = erlang_term_coerce(v121)
            let v123 = atom.create(v3)
            let v124 = atom.create(v5)
            let v125 = []
            let v126 = [v0, ..v125]
            let v127 = [v122, ..v126]
            let v128 = erlang_term_apply(v123, v124, v127)
            let v129 = erlang_term_coerce(v128)
            case v129 {
                True -> {
                    let v130 = erlang_term_coerce(v121)
                    let v131 = erlang_term_coerce(0)
                    let v132 = atom.create(v3)
                    let v133 = "get"
                    let v134 = atom.create(v133)
                    let v135 = []
                    let v136 = [v131, ..v135]
                    let v137 = [v0, ..v136]
                    let v138 = [v130, ..v137]
                    let v139 = erlang_term_apply(v132, v134, v138)
                    let v140 = erlang_term_coerce(v139)
                    let v141 = erlang_term_coerce(v121)
                    let v142 = erlang_term_coerce(0)
                    let v143 = atom.create(v3)
                    let v144 = atom.create(v133)
                    let v145 = []
                    let v146 = [v142, ..v145]
                    let v147 = [v0, ..v146]
                    let v148 = [v141, ..v147]
                    let v149 = erlang_term_apply(v143, v144, v148)
                    let v150 = erlang_term_coerce(v149)
                    let v151 = ""
                    let v152 = erlang_term_coerce(v151)
                    let v154 = erlang_term_coerce("problem_title")
                    let v155 = erlang_term_coerce(v152)
                    let v156 = atom.create(v3)
                    let v157 = atom.create(v133)
                    let v158 = []
                    let v159 = [v155, ..v158]
                    let v160 = [v0, ..v159]
                    let v161 = [v154, ..v160]
                    let v162 = erlang_term_apply(v156, v157, v161)
                    let v163 = erlang_term_coerce(v162)
                    let v164 = erlang_term_coerce(v163)
                    let v165 = erlang_term_coerce(v151)
                    let v167 = erlang_term_coerce("problem_detail")
                    let v168 = erlang_term_coerce(v165)
                    let v169 = atom.create(v3)
                    let v170 = atom.create(v133)
                    let v171 = []
                    let v172 = [v168, ..v171]
                    let v173 = [v0, ..v172]
                    let v174 = [v167, ..v173]
                    let v175 = erlang_term_apply(v169, v170, v174)
                    let v176 = erlang_term_coerce(v175)
                    let v177 = erlang_term_coerce(v176)
                    let v178 = erlang_term_coerce(v164)
                    let v179 = erlang_term_coerce(v177)
                    let v181 = erlang_term_coerce("about:blank")
                    let v182 = erlang_term_coerce(v150)
                    let v183 = atom.create(v121)
                    let v184 = erlang_term_coerce(v183)
                    let v185 = []
                    let v186 = [v182, ..v185]
                    let v187 = [v184, ..v186]
                    let v188 = erlang_term_tuple(v187)
                    let v190 = atom.create("type")
                    let v191 = erlang_term_coerce(v190)
                    let v192 = []
                    let v193 = [v181, ..v192]
                    let v194 = [v191, ..v193]
                    let v195 = erlang_term_tuple(v194)
                    let v197 = atom.create("detail")
                    let v198 = erlang_term_coerce(v197)
                    let v199 = []
                    let v200 = [v179, ..v199]
                    let v201 = [v198, ..v200]
                    let v202 = erlang_term_tuple(v201)
                    let v204 = atom.create("title")
                    let v205 = erlang_term_coerce(v204)
                    let v206 = []
                    let v207 = [v178, ..v206]
                    let v208 = [v205, ..v207]
                    let v209 = erlang_term_tuple(v208)
                    let v210 = []
                    let v211 = [v188, ..v210]
                    let v212 = [v195, ..v211]
                    let v213 = [v202, ..v212]
                    let v214 = [v209, ..v213]
                    let v215 = erlang_term_coerce(v214)
                    let v216 = atom.create(v3)
                    let v218 = atom.create("from_list")
                    let v219 = []
                    let v220 = [v215, ..v219]
                    let v221 = erlang_term_apply(v216, v218, v220)
                    let v223 = atom.create("json")
                    let v225 = atom.create("encode")
                    let v226 = []
                    let v227 = [v221, ..v226]
                    let v228 = erlang_term_apply(v223, v225, v227)
                    let v229 = "erlang"
                    let v230 = atom.create(v229)
                    let v232 = atom.create("iolist_to_binary")
                    let v233 = []
                    let v234 = [v228, ..v233]
                    let v235 = erlang_term_apply(v230, v232, v234)
                    let v236 = erlang_term_coerce(v235)
                    let v237 = int.to_string(v140)
                    let v238 = { "HTTP/1.1 " } <> { v237 }
                    let v239 = { v238 } <> { " " }
                    let v240 = 503 == v140
                    let v245 =
                        case v240 {
                            True -> {
                                Uh53Cons(503, "Service Unavailable", Uh53Nil)
                            }
                            False -> Uh53Nil
                        }
                    let v246 = 502 == v140
                    let v249 =
                        case v246 {
                            True -> {
                                Uh53Cons(502, "Bad Gateway", v245)
                            }
                            False -> v245
                        }
                    let v250 = 500 == v140
                    let v253 =
                        case v250 {
                            True -> {
                                Uh53Cons(500, "Internal Server Error", v249)
                            }
                            False -> v249
                        }
                    let v254 = 429 == v140
                    let v257 =
                        case v254 {
                            True -> {
                                Uh53Cons(429, "Too Many Requests", v253)
                            }
                            False -> v253
                        }
                    let v258 = 422 == v140
                    let v261 =
                        case v258 {
                            True -> {
                                Uh53Cons(422, "Unprocessable Entity", v257)
                            }
                            False -> v257
                        }
                    let v262 = 409 == v140
                    let v265 =
                        case v262 {
                            True -> {
                                Uh53Cons(409, "Conflict", v261)
                            }
                            False -> v261
                        }
                    let v266 = 404 == v140
                    let v269 =
                        case v266 {
                            True -> {
                                Uh53Cons(404, "Not Found", v265)
                            }
                            False -> v265
                        }
                    let v270 = 403 == v140
                    let v273 =
                        case v270 {
                            True -> {
                                Uh53Cons(403, "Forbidden", v269)
                            }
                            False -> v269
                        }
                    let v274 = 402 == v140
                    let v277 =
                        case v274 {
                            True -> {
                                Uh53Cons(402, "Payment Required", v273)
                            }
                            False -> v273
                        }
                    let v278 = 401 == v140
                    let v281 =
                        case v278 {
                            True -> {
                                Uh53Cons(401, "Unauthorized", v277)
                            }
                            False -> v277
                        }
                    let v282 = 400 == v140
                    let v285 =
                        case v282 {
                            True -> {
                                Uh53Cons(400, "Bad Request", v281)
                            }
                            False -> v281
                        }
                    let v286 = 204 == v140
                    let v289 =
                        case v286 {
                            True -> {
                                Uh53Cons(204, "No Content", v285)
                            }
                            False -> v285
                        }
                    let v290 = 201 == v140
                    let v293 =
                        case v290 {
                            True -> {
                                Uh53Cons(201, "Created", v289)
                            }
                            False -> v289
                        }
                    let v294 = 200 == v140
                    let v297 =
                        case v294 {
                            True -> {
                                Uh53Cons(200, "OK", v293)
                            }
                            False -> v293
                        }
                    let v303 =
                        case v297  {
                            Uh53Cons(v298, v299, v300) -> v299
                            Uh53Nil -> {
                                "Status"
                            }
                        }
                    let v304 = { v239 } <> { v303 }
                    let v305 = erlang_term_coerce(v236)
                    let v306 = atom.create(v229)
                    let v308 = atom.create("byte_size")
                    let v309 = []
                    let v310 = [v305, ..v309]
                    let v311 = erlang_term_apply(v306, v308, v310)
                    let v312 = erlang_term_coerce(v311)
                    let v313 = int.to_string(v312)
                    let v314 = { "\r\nContent-Length: " } <> { v313 }
                    let v315 = { "\r\nContent-Type: application/json; charset=utf-8" } <> { v314 }
                    let v316 = { v315 } <> { "\r\nConnection: close\r\n\r\n" }
                    let v317 = { v304 } <> { v316 }
                    let v318 = { v317 } <> { v236 }
                    Us2Some(v318)
                }
                False -> {
                    let v320 = erlang_term_coerce(False)
                    let v322 = erlang_term_coerce("protected")
                    let v323 = erlang_term_coerce(v320)
                    let v324 = atom.create(v3)
                    let v325 = "get"
                    let v326 = atom.create(v325)
                    let v327 = []
                    let v328 = [v323, ..v327]
                    let v329 = [v0, ..v328]
                    let v330 = [v322, ..v329]
                    let v331 = erlang_term_apply(v324, v326, v330)
                    let v332 = erlang_term_coerce(v331)
                    let v333 = erlang_term_coerce(v332)
                    case v333 {
                        True -> {
                            let v335 = erlang_term_coerce("https://api.x.com/2/problems/not-authorized-for-resource")
                            let v337 = erlang_term_coerce("Authorization Error")
                            let v339 = erlang_term_coerce("")
                            let v341 = erlang_term_coerce("username")
                            let v342 = erlang_term_coerce(v339)
                            let v343 = atom.create(v3)
                            let v344 = atom.create(v325)
                            let v345 = []
                            let v346 = [v342, ..v345]
                            let v347 = [v0, ..v346]
                            let v348 = [v341, ..v347]
                            let v349 = erlang_term_apply(v343, v344, v348)
                            let v350 = erlang_term_coerce(v349)
                            let v351 = erlang_term_coerce(v350)
                            let v352 = { "Sorry, you are not authorized to see the posts of @" } <> { v351 }
                            let v353 = { v352 } <> { "." }
                            let v354 = erlang_term_coerce(v353)
                            let v356 = atom.create("type")
                            let v357 = erlang_term_coerce(v356)
                            let v358 = []
                            let v359 = [v335, ..v358]
                            let v360 = [v357, ..v359]
                            let v361 = erlang_term_tuple(v360)
                            let v363 = atom.create("detail")
                            let v364 = erlang_term_coerce(v363)
                            let v365 = []
                            let v366 = [v354, ..v365]
                            let v367 = [v364, ..v366]
                            let v368 = erlang_term_tuple(v367)
                            let v370 = atom.create("title")
                            let v371 = erlang_term_coerce(v370)
                            let v372 = []
                            let v373 = [v337, ..v372]
                            let v374 = [v371, ..v373]
                            let v375 = erlang_term_tuple(v374)
                            let v376 = []
                            let v377 = [v361, ..v376]
                            let v378 = [v368, ..v377]
                            let v379 = [v375, ..v378]
                            let v380 = erlang_term_coerce(v379)
                            let v381 = atom.create(v3)
                            let v382 = "from_list"
                            let v383 = atom.create(v382)
                            let v384 = []
                            let v385 = [v380, ..v384]
                            let v386 = erlang_term_apply(v381, v383, v385)
                            let v387 = []
                            let v388 = [v386, ..v387]
                            let v389 = erlang_term_coerce(v388)
                            let v391 = atom.create("errors")
                            let v392 = erlang_term_coerce(v391)
                            let v393 = []
                            let v394 = [v389, ..v393]
                            let v395 = [v392, ..v394]
                            let v396 = erlang_term_tuple(v395)
                            let v397 = []
                            let v398 = [v396, ..v397]
                            let v399 = erlang_term_coerce(v398)
                            let v400 = atom.create(v3)
                            let v401 = atom.create(v382)
                            let v402 = []
                            let v403 = [v399, ..v402]
                            let v404 = erlang_term_apply(v400, v401, v403)
                            let v406 = atom.create("json")
                            let v408 = atom.create("encode")
                            let v409 = []
                            let v410 = [v404, ..v409]
                            let v411 = erlang_term_apply(v406, v408, v410)
                            let v412 = "erlang"
                            let v413 = atom.create(v412)
                            let v415 = atom.create("iolist_to_binary")
                            let v416 = []
                            let v417 = [v411, ..v416]
                            let v418 = erlang_term_apply(v413, v415, v417)
                            let v419 = erlang_term_coerce(v418)
                            let v420 = int.to_string(200)
                            let v421 = { "HTTP/1.1 " } <> { v420 }
                            let v422 = { v421 } <> { " " }
                            let v423 = { v422 } <> { "OK" }
                            let v424 = erlang_term_coerce(v419)
                            let v425 = atom.create(v412)
                            let v427 = atom.create("byte_size")
                            let v428 = []
                            let v429 = [v424, ..v428]
                            let v430 = erlang_term_apply(v425, v427, v429)
                            let v431 = erlang_term_coerce(v430)
                            let v432 = int.to_string(v431)
                            let v433 = { "\r\nContent-Length: " } <> { v432 }
                            let v434 = { "\r\nContent-Type: application/json; charset=utf-8" } <> { v433 }
                            let v435 = { v434 } <> { "\r\nConnection: close\r\n\r\n" }
                            let v436 = { v423 } <> { v435 }
                            let v437 = { v436 } <> { v419 }
                            Us2Some(v437)
                        }
                        False -> Us2None
                    }
                }
            }
        }
    }
}

pub fn method595(v0: Uh3, v1: Uh3) -> Uh3 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method595(v3, v1)
            let v5 = v2 != ""
            case v5 {
                True -> Uh3Cons(v2, v4)
                False -> v4
            }
        }
        Uh3Nil -> v1
    }
}

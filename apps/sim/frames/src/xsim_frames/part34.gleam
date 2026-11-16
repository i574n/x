import gleam/bit_array
import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh29, type Uh36, Uh29Cons, Uh29Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Us110None, Us110Some, Us113Error, Us113Ok, Us2None, Us2Some, Us3None, Us3Some}
import xsim_frames/part1.{closure1, count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{method299}
import xsim_frames/part25.{first_value_464}
import xsim_frames/part29.{method574, method575, method579, method580}
import xsim_frames/part30.{method588, method595, sliced_587}
import xsim_frames/part31.{method625, method626}
import xsim_frames/part32.{rendered_631}
import xsim_frames/part33.{expanded_615, users_by_663, users_by_ids_669}

pub fn users_reply_662(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, _v15: String, v16: String, v17: String, _v18: String, _v19: String) -> String {
    let v20 = v16 == "/2/users/by"
    let v23 =
        case v20 {
            True -> users_by_663(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v17)
            False -> users_by_ids_669(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v17)
        }
    let v25 = atom.create("json")
    let v27 = atom.create("encode")
    let v28 = []
    let v29 = [v23, ..v28]
    let v30 = erlang_term_apply(v25, v27, v29)
    let v31 = "erlang"
    let v32 = atom.create(v31)
    let v34 = atom.create("iolist_to_binary")
    let v35 = []
    let v36 = [v30, ..v35]
    let v37 = erlang_term_apply(v32, v34, v36)
    let v38 = erlang_term_coerce(v37)
    let v39 = int.to_string(200)
    let v40 = { "HTTP/1.1 " } <> { v39 }
    let v41 = { v40 } <> { " " }
    let v42 = { v41 } <> { "OK" }
    let v43 = erlang_term_coerce(v38)
    let v44 = atom.create(v31)
    let v46 = atom.create("byte_size")
    let v47 = []
    let v48 = [v43, ..v47]
    let v49 = erlang_term_apply(v44, v46, v48)
    let v50 = erlang_term_coerce(v49)
    let v51 = int.to_string(v50)
    let v52 = { "\r\nContent-Length: " } <> { v51 }
    let v53 = { "\r\nContent-Type: application/json; charset=utf-8" } <> { v52 }
    let v54 = { v53 } <> { "\r\nConnection: close\r\n\r\n" }
    let v55 = { v42 } <> { v54 }
    let v56 = { v55 } <> { v38 }
    v56
}

pub fn method674(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh3, v16: Uh3) -> Uh3 {
    case v15  {
        Uh3Cons(v17, v18) -> {
            let v19 = method674(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = dict.has_key(v5, v17)
            let v21 = v20 == False
            case v21 {
                True -> Uh3Cons(v17, v19)
                False -> v19
            }
        }
        Uh3Nil -> v16
    }
}

pub fn method675(v0: Uh3, v1: Uh29) -> Uh29 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method675(v3, v1)
            let v5 = erlang_term_coerce(v2)
            let v6 = { "Could not find post with ids: [" } <> { v2 }
            let v7 = { v6 } <> { "]." }
            let v8 = erlang_term_coerce(v7)
            let v10 = erlang_term_coerce("Not Found Error")
            let v12 = atom.create("title")
            let v13 = erlang_term_coerce(v12)
            let v14 = []
            let v15 = [v10, ..v14]
            let v16 = [v13, ..v15]
            let v17 = erlang_term_tuple(v16)
            let v19 = atom.create("detail")
            let v20 = erlang_term_coerce(v19)
            let v21 = []
            let v22 = [v8, ..v21]
            let v23 = [v20, ..v22]
            let v24 = erlang_term_tuple(v23)
            let v26 = atom.create("value")
            let v27 = erlang_term_coerce(v26)
            let v28 = []
            let v29 = [v5, ..v28]
            let v30 = [v27, ..v29]
            let v31 = erlang_term_tuple(v30)
            let v32 = []
            let v33 = [v17, ..v32]
            let v34 = [v24, ..v33]
            let v35 = [v31, ..v34]
            let v36 = erlang_term_coerce(v35)
            let v38 = atom.create("maps")
            let v40 = atom.create("from_list")
            let v41 = []
            let v42 = [v36, ..v41]
            let v43 = erlang_term_apply(v38, v40, v42)
            Uh29Cons(v43, v4)
        }
        Uh3Nil -> v1
    }
}

pub fn lookup_673(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: String) -> Dynamic {
    let v17 = v15 == ""
    let v21 =
        case v17 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v15)
            }
        }
    let v22 = first_value_464("ids", v21)
    let v23 = v22 == ""
    let v27 =
        case v23 {
            True -> Uh3Nil
            False -> {
                split_list_2(",", v22)
            }
        }
    let v29 = method595(v27, Uh3Nil)
    let v34 =
        case v17 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v15)
            }
        }
    let v35 = first_value_464("post.fields", v34)
    let v36 = v35 == ""
    let v40 =
        case v36 {
            True -> Uh3Nil
            False -> {
                split_list_2(",", v35)
            }
        }
    let v42 = method595(v40, Uh3Nil)
    let v47 =
        case v17 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v15)
            }
        }
    let v48 = first_value_464("expansions", v47)
    let v49 = v48 == ""
    let v53 =
        case v49 {
            True -> Uh3Nil
            False -> {
                split_list_2(",", v48)
            }
        }
    let v55 = method595(v53, Uh3Nil)
    let v60 =
        case v17 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v15)
            }
        }
    let v61 = first_value_464("media.fields", v60)
    let v62 = v61 == ""
    let v66 =
        case v62 {
            True -> Uh3Nil
            False -> {
                split_list_2(",", v61)
            }
        }
    let v68 = method595(v66, Uh3Nil)
    let v70 = method625(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v29, Uh3Nil)
    let v72 = method626(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v70, Uh29Nil)
    let v73 = expanded_615(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v42, v55, v68, v72)
    let v75 = method674(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v29, Uh3Nil)
    let v77 = method675(v75, Uh29Nil)
    let v85 =
        case v77  {
            Uh29Nil -> Uh37Nil
            _ -> {
                let v79 = []
                let v80 = method299(v77, v79)
                let v81 = erlang_term_coerce(v80)
                Uh37Cons("errors", v81, Uh37Nil)
            }
        }
    let v86 = method574(v73, v85)
    let v88 = method575(v86, Uh29Nil)
    let v89 = []
    let v90 = method299(v88, v89)
    let v91 = erlang_term_coerce(v90)
    let v93 = atom.create("maps")
    let v95 = atom.create("from_list")
    let v96 = []
    let v97 = [v91, ..v96]
    erlang_term_apply(v93, v95, v97)
}

pub fn single_676(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), _v3: dict.Dict(String, Dynamic), _v4: Int, v5: dict.Dict(String, Dynamic), _v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, _v13: String, _v14: String, v15: String, v16: String) -> Dynamic {
    let v17 = dict.has_key(v5, v15)
    case v17 {
        True -> {
            let v18 = dict.get(v5, v15)
            let v19 = method579()
            let v20 = method580()
            let v21 = case v18 { Ok(x) -> v19(x) Error(x) -> v20(x) }
            let v26 =
                case v21  {
                    Us113Error -> Us110None
                    Us113Ok(v22) -> Us110Some(v22)
                }
            let v30 =
                case v26  {
                    Us110None -> panic as "dict.present: the key is not in the dict"
                    Us110Some(v27) -> v27
                }
            let v32 = v16 == ""
            let v36 =
                case v32 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2("&", v16)
                    }
                }
            let v37 = first_value_464("post.fields", v36)
            let v38 = v37 == ""
            let v42 =
                case v38 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2(",", v37)
                    }
                }
            let v44 = method595(v42, Uh3Nil)
            let v45 = rendered_631(v30, v44)
            let v47 = atom.create("data")
            let v48 = erlang_term_coerce(v47)
            let v49 = []
            let v50 = [v45, ..v49]
            let v51 = [v48, ..v50]
            let v52 = erlang_term_tuple(v51)
            let v53 = []
            let v54 = [v52, ..v53]
            let v55 = erlang_term_coerce(v54)
            let v57 = atom.create("maps")
            let v59 = atom.create("from_list")
            let v60 = []
            let v61 = [v55, ..v60]
            erlang_term_apply(v57, v59, v61)
        }
        False -> {
            let v63 = erlang_term_coerce(v15)
            let v64 = { "Could not find post with id: [" } <> { v15 }
            let v65 = { v64 } <> { "]." }
            let v66 = erlang_term_coerce(v65)
            let v68 = erlang_term_coerce("Not Found Error")
            let v70 = erlang_term_coerce("post")
            let v72 = erlang_term_coerce("id")
            let v74 = atom.create("parameter")
            let v75 = erlang_term_coerce(v74)
            let v76 = []
            let v77 = [v72, ..v76]
            let v78 = [v75, ..v77]
            let v79 = erlang_term_tuple(v78)
            let v81 = atom.create("resource_type")
            let v82 = erlang_term_coerce(v81)
            let v83 = []
            let v84 = [v70, ..v83]
            let v85 = [v82, ..v84]
            let v86 = erlang_term_tuple(v85)
            let v88 = atom.create("title")
            let v89 = erlang_term_coerce(v88)
            let v90 = []
            let v91 = [v68, ..v90]
            let v92 = [v89, ..v91]
            let v93 = erlang_term_tuple(v92)
            let v95 = atom.create("detail")
            let v96 = erlang_term_coerce(v95)
            let v97 = []
            let v98 = [v66, ..v97]
            let v99 = [v96, ..v98]
            let v100 = erlang_term_tuple(v99)
            let v102 = atom.create("value")
            let v103 = erlang_term_coerce(v102)
            let v104 = []
            let v105 = [v63, ..v104]
            let v106 = [v103, ..v105]
            let v107 = erlang_term_tuple(v106)
            let v108 = []
            let v109 = [v79, ..v108]
            let v110 = [v86, ..v109]
            let v111 = [v93, ..v110]
            let v112 = [v100, ..v111]
            let v113 = [v107, ..v112]
            let v114 = erlang_term_coerce(v113)
            let v115 = "maps"
            let v116 = atom.create(v115)
            let v117 = "from_list"
            let v118 = atom.create(v117)
            let v119 = []
            let v120 = [v114, ..v119]
            let v121 = erlang_term_apply(v116, v118, v120)
            let v122 = []
            let v123 = [v121, ..v122]
            let v124 = erlang_term_coerce(v123)
            let v126 = atom.create("errors")
            let v127 = erlang_term_coerce(v126)
            let v128 = []
            let v129 = [v124, ..v128]
            let v130 = [v127, ..v129]
            let v131 = erlang_term_tuple(v130)
            let v132 = []
            let v133 = [v131, ..v132]
            let v134 = erlang_term_coerce(v133)
            let v135 = atom.create(v115)
            let v136 = atom.create(v117)
            let v137 = []
            let v138 = [v134, ..v137]
            erlang_term_apply(v135, v136, v138)
        }
    }
}

pub fn method679(v0: Uh3, v1: Uh3) -> Uh3 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method679(v3, v1)
            let v6 = option.from_result(result.map(string.split_once(v2, ":"), pair.first))
            let v7 = closure1(Nil)
            let v8 = v6 |> option.map(v7)
            let v10 = v8 |> option.unwrap(Us2None)
            let v14 =
                case v10  {
                    Us2None -> -1
                    Us2Some(v11) -> {
                        bit_array.byte_size(bit_array.from_string(v11))
                    }
                }
            let v15 = v14 >= 0
            case v15 {
                True -> Uh3Cons(v2, v4)
                False -> v4
            }
        }
        Uh3Nil -> v1
    }
}

pub fn method680(v0: Uh3, v1: dict.Dict(String, String)) -> dict.Dict(String, String) {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v5 = option.from_result(result.map(string.split_once(v2, ":"), pair.first))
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
            let v14 = spiral_wrap_signed(v13 + 1, 32)
            let v15 = v13 < 0
            let #(v24, v25) =
                case v15 {
                    True -> {
                        #(v2, "")
                    }
                    False -> {
                        let v17 = spiral_wrap_signed(v13 - 1, 32)
                        let v18 = spiral_string_slice(v2, 0, v17)
                        let v19 = spiral_string_length(v2)
                        let v20 = spiral_wrap_signed(v19 - v14, 32)
                        let v21 = spiral_wrap_signed(v14 + v20, 32)
                        let v22 = spiral_wrap_signed(v21 - 1, 32)
                        let v23 = spiral_string_slice(v2, v14, v22)
                        #(v18, v23)
                    }
                }
            let v26 = dict.insert(v1, v24, v25)
            method680(v3, v26)
        }
        Uh3Nil -> v1
    }
}

pub fn search_terms_678(v0: String) -> dict.Dict(String, String) {
    let v2 = v0 == ""
    let v6 =
        case v2 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v0)
            }
        }
    let v7 = first_value_464("query", v6)
    let v8 = v7 == ""
    let v10 =
        case v8 {
            True -> {
                ""
            }
            False -> v7
        }
    let v12 = " "
    let v13 = v10 |> string.replace("\t", v12)
    let v15 = v13 |> string.replace("\r", v12)
    let v17 = v15 |> string.replace("\n", v12)
    let v18 = v17 == ""
    let v21 =
        case v18 {
            True -> Uh3Nil
            False -> split_list_2(v12, v17)
        }
    let v23 = method679(v21, Uh3Nil)
    let v24 = dict.new()
    method680(v23, v24)
}

pub fn window_start_681(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), _v3: dict.Dict(String, Dynamic), _v4: Int, _v5: dict.Dict(String, Dynamic), v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, _v13: String, _v14: String, v15: Int) -> String {
    let v16 = erlang_term_coerce(v6)
    let v17 = "unicode"
    let v18 = atom.create(v17)
    let v19 = "characters_to_list"
    let v20 = atom.create(v19)
    let v21 = []
    let v22 = [v16, ..v21]
    let v23 = erlang_term_apply(v18, v20, v22)
    let v24 = "calendar"
    let v25 = atom.create(v24)
    let v27 = atom.create("rfc3339_to_system_time")
    let v28 = []
    let v29 = [v23, ..v28]
    let v30 = erlang_term_apply(v25, v27, v29)
    let v31 = erlang_term_coerce(v30)
    let v32 = spiral_wrap_signed(v15 * 86400, 32)
    let v33 = spiral_wrap_signed(v32, 64)
    let v34 = spiral_wrap_signed(v31 - v33, 64)
    let v35 = erlang_term_coerce(v34)
    let v37 = atom.create("offset")
    let v38 = erlang_term_coerce(v37)
    let v40 = erlang_term_coerce("Z")
    let v41 = atom.create(v17)
    let v42 = atom.create(v19)
    let v43 = []
    let v44 = [v40, ..v43]
    let v45 = erlang_term_apply(v41, v42, v44)
    let v46 = []
    let v47 = [v45, ..v46]
    let v48 = [v38, ..v47]
    let v49 = erlang_term_tuple(v48)
    let v50 = []
    let v51 = [v49, ..v50]
    let v52 = erlang_term_coerce(v51)
    let v53 = atom.create(v24)
    let v55 = atom.create("system_time_to_rfc3339")
    let v56 = []
    let v57 = [v52, ..v56]
    let v58 = [v35, ..v57]
    let v59 = erlang_term_apply(v53, v55, v58)
    let v60 = atom.create(v17)
    let v62 = atom.create("characters_to_binary")
    let v63 = []
    let v64 = [v59, ..v63]
    let v65 = erlang_term_apply(v60, v62, v64)
    let v66 = erlang_term_coerce(v65)
    spiral_string_slice(v66, 0, 18)
}

pub fn method683(v0: String, v1: Uh29, v2: Uh29) -> Uh29 {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = method683(v0, v4, v2)
            let v7 = v0 == ""
            let v11 =
                case v7 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2("&", v0)
                    }
                }
            let v12 = first_value_464("post.fields", v11)
            let v13 = v12 == ""
            let v17 =
                case v13 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2(",", v12)
                    }
                }
            let v19 = method595(v17, Uh3Nil)
            let v20 = rendered_631(v3, v19)
            Uh29Cons(v20, v5)
        }
        Uh29Nil -> v2
    }
}

pub fn method685(v0: Uh29, v1: Dynamic) -> Dynamic {
    case v0  {
        Uh29Cons(v2, v3) -> method685(v3, v2)
        Uh29Nil -> v1
    }
}

pub fn search_meta_684(v0: Uh29, v1: Int, v2: Bool) -> Dynamic {
    let v3 = int.to_string(v1)
    let v4 = erlang_term_coerce(v3)
    let v9 =
        case v2 {
            True -> {
                Uh37Cons("next_token", v4, Uh37Nil)
            }
            False -> Uh37Nil
        }
    let v11 = method588(v0, 0)
    let v12 = erlang_term_coerce(v11)
    let v49 =
        case v0  {
            Uh29Cons(v13, v14) -> {
                let v15 = ""
                let v16 = erlang_term_coerce(v15)
                let v17 = "id"
                let v18 = erlang_term_coerce(v17)
                let v19 = erlang_term_coerce(v16)
                let v20 = "maps"
                let v21 = atom.create(v20)
                let v22 = "get"
                let v23 = atom.create(v22)
                let v24 = []
                let v25 = [v19, ..v24]
                let v26 = [v13, ..v25]
                let v27 = [v18, ..v26]
                let v28 = erlang_term_apply(v21, v23, v27)
                let v29 = erlang_term_coerce(v28)
                let v30 = method685(v0, v13)
                let v31 = erlang_term_coerce(v15)
                let v32 = erlang_term_coerce(v17)
                let v33 = erlang_term_coerce(v31)
                let v34 = atom.create(v20)
                let v35 = atom.create(v22)
                let v36 = []
                let v37 = [v33, ..v36]
                let v38 = [v30, ..v37]
                let v39 = [v32, ..v38]
                let v40 = erlang_term_apply(v34, v35, v39)
                let v41 = erlang_term_coerce(v40)
                let v45 = Uh37Cons("oldest_id", v41, Uh37Nil)
                Uh37Cons("newest_id", v29, v45)
            }
            Uh29Nil -> Uh37Nil
        }
    let v51 = method574(v9, Uh37Nil)
    let v52 = method574(v49, v51)
    let v54 = method575(v52, Uh29Nil)
    let v56 = atom.create("result_count")
    let v57 = erlang_term_coerce(v56)
    let v58 = []
    let v59 = [v12, ..v58]
    let v60 = [v57, ..v59]
    let v61 = erlang_term_tuple(v60)
    let v62 = []
    let v63 = method299(v54, v62)
    let v64 = [v61, ..v63]
    let v65 = erlang_term_coerce(v64)
    let v67 = atom.create("maps")
    let v69 = atom.create("from_list")
    let v70 = []
    let v71 = [v65, ..v70]
    erlang_term_apply(v67, v69, v71)
}

pub fn search_body_682(v0: Uh29, v1: String) -> Dynamic {
    let v3 = v1 == ""
    let v7 =
        case v3 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v1)
            }
        }
    let v8 = first_value_464("next_token", v7)
    let v9 = v8 == ""
    let v11 =
        case v9 {
            True -> {
                "0"
            }
            False -> v8
        }
    let v12 = count_of_text_10(v11)
    let v15 =
        case v12  {
            Us3None -> 0
            Us3Some(v13) -> v13
        }
    let v20 =
        case v3 {
            True -> Uh3Nil
            False -> {
                split_list_2("&", v1)
            }
        }
    let v21 = first_value_464("max_results", v20)
    let v22 = v21 == ""
    let v24 =
        case v22 {
            True -> {
                "10"
            }
            False -> v21
        }
    let v25 = count_of_text_10(v24)
    let v28 =
        case v25  {
            Us3None -> 0
            Us3Some(v26) -> v26
        }
    let v29 = sliced_587(v15, v28, v0)
    let v31 = method683(v1, v29, Uh29Nil)
    let v39 =
        case v31  {
            Uh29Nil -> Uh37Nil
            _ -> {
                let v33 = []
                let v34 = method299(v31, v33)
                let v35 = erlang_term_coerce(v34)
                Uh37Cons("data", v35, Uh37Nil)
            }
        }
    let v40 = spiral_wrap_signed(v15 + v28, 32)
    let v42 = method588(v0, 0)
    let v43 = v40 < v42
    let v44 = search_meta_684(v29, v40, v43)
    let v47 = Uh37Cons("meta", v44, Uh37Nil)
    let v48 = method574(v39, v47)
    let v50 = method575(v48, Uh29Nil)
    let v51 = []
    let v52 = method299(v50, v51)
    let v53 = erlang_term_coerce(v52)
    let v55 = atom.create("maps")
    let v57 = atom.create("from_list")
    let v58 = []
    let v59 = [v53, ..v58]
    erlang_term_apply(v55, v57, v59)
}

pub fn method687(v0: dict.Dict(String, Dynamic), v1: Uh3, v2: Uh29) -> Uh29 {
    case v1  {
        Uh3Cons(v3, v4) -> {
            let v5 = dict.get(v0, v3)
            let v6 = method579()
            let v7 = method580()
            let v8 = case v5 { Ok(x) -> v6(x) Error(x) -> v7(x) }
            let v13 =
                case v8  {
                    Us113Error -> Us110None
                    Us113Ok(v9) -> Us110Some(v9)
                }
            let v17 =
                case v13  {
                    Us110None -> panic as "dict.present: the key is not in the dict"
                    Us110Some(v14) -> v14
                }
            let v18 = Uh29Cons(v17, v2)
            method687(v0, v4, v18)
        }
        Uh3Nil -> v2
    }
}

pub fn method688(v0: String, v1: String, v2: String, v3: Uh29, v4: Uh29) -> Uh29 {
    case v3  {
        Uh29Cons(v5, v6) -> {
            let v7 = method688(v0, v1, v2, v6, v4)
            let v8 = v1 == ""
            let v42 =
                case v8 {
                    True -> True
                    False -> {
                        let v10 = erlang_term_coerce("")
                        let v12 = erlang_term_coerce("author_id")
                        let v13 = erlang_term_coerce(v10)
                        let v15 = atom.create("maps")
                        let v17 = atom.create("get")
                        let v18 = []
                        let v19 = [v13, ..v18]
                        let v20 = [v5, ..v19]
                        let v21 = [v12, ..v20]
                        let v22 = erlang_term_apply(v15, v17, v21)
                        let v23 = erlang_term_coerce(v22)
                        let v24 = "erlang"
                        let v25 = atom.create(v24)
                        let v27 = atom.create("is_binary")
                        let v28 = []
                        let v29 = [v23, ..v28]
                        let v30 = erlang_term_apply(v25, v27, v29)
                        let v31 = erlang_term_coerce(v30)
                        let v40 =
                            case v31 {
                                True -> {
                                    erlang_term_coerce(v23)
                                }
                                False -> {
                                    let v33 = atom.create(v24)
                                    let v35 = atom.create("integer_to_binary")
                                    let v36 = []
                                    let v37 = [v23, ..v36]
                                    let v38 = erlang_term_apply(v33, v35, v37)
                                    erlang_term_coerce(v38)
                                }
                            }
                        v40 == v1
                    }
                }
            let v43 = ""
            let v44 = erlang_term_coerce(v43)
            let v46 = erlang_term_coerce("id")
            let v47 = erlang_term_coerce(v44)
            let v48 = "maps"
            let v49 = atom.create(v48)
            let v50 = "get"
            let v51 = atom.create(v50)
            let v52 = []
            let v53 = [v47, ..v52]
            let v54 = [v5, ..v53]
            let v55 = [v46, ..v54]
            let v56 = erlang_term_apply(v49, v51, v55)
            let v57 = erlang_term_coerce(v56)
            let v59 = erlang_term_coerce("conversation_id")
            let v60 = erlang_term_coerce(v57)
            let v61 = atom.create(v48)
            let v62 = atom.create(v50)
            let v63 = []
            let v64 = [v60, ..v63]
            let v65 = [v5, ..v64]
            let v66 = [v59, ..v65]
            let v67 = erlang_term_apply(v61, v62, v66)
            let v68 = erlang_term_coerce(v67)
            let v69 = "erlang"
            let v70 = atom.create(v69)
            let v72 = atom.create("is_binary")
            let v73 = []
            let v74 = [v68, ..v73]
            let v75 = erlang_term_apply(v70, v72, v74)
            let v76 = erlang_term_coerce(v75)
            let v85 =
                case v76 {
                    True -> {
                        erlang_term_coerce(v68)
                    }
                    False -> {
                        let v78 = atom.create(v69)
                        let v80 = atom.create("integer_to_binary")
                        let v81 = []
                        let v82 = [v68, ..v81]
                        let v83 = erlang_term_apply(v78, v80, v82)
                        erlang_term_coerce(v83)
                    }
                }
            let v86 = v85 == v0
            let v87 = v86 && v42
            let v112 =
                case v87 {
                    True -> {
                        let v88 = erlang_term_coerce(v43)
                        let v90 = erlang_term_coerce("created_at")
                        let v91 = erlang_term_coerce(v88)
                        let v92 = atom.create(v48)
                        let v93 = atom.create(v50)
                        let v94 = []
                        let v95 = [v91, ..v94]
                        let v96 = [v5, ..v95]
                        let v97 = [v90, ..v96]
                        let v98 = erlang_term_apply(v92, v93, v97)
                        let v99 = erlang_term_coerce(v98)
                        let v100 = erlang_term_coerce(v99)
                        let v101 = spiral_string_slice(v100, 0, 18)
                        let v102 = erlang_term_coerce(v101)
                        let v103 = erlang_term_coerce(v2)
                        let v104 = atom.create(v69)
                        let v106 = atom.create(">=")
                        let v107 = []
                        let v108 = [v103, ..v107]
                        let v109 = [v102, ..v108]
                        let v110 = erlang_term_apply(v104, v106, v109)
                        erlang_term_coerce(v110)
                    }
                    False -> False
                }
            case v112 {
                True -> Uh29Cons(v5, v7)
                False -> v7
            }
        }
        Uh29Nil -> v4
    }
}

pub fn closure172(capt: #(Dynamic)) -> fn(Dynamic) -> Bool {
    fn (v1) {
        let #(v0) = capt
        let v2 = ""
        let v3 = erlang_term_coerce(v2)
        let v4 = "id"
        let v5 = erlang_term_coerce(v4)
        let v6 = erlang_term_coerce(v3)
        let v7 = "maps"
        let v8 = atom.create(v7)
        let v9 = "get"
        let v10 = atom.create(v9)
        let v11 = []
        let v12 = [v6, ..v11]
        let v13 = [v1, ..v12]
        let v14 = [v5, ..v13]
        let v15 = erlang_term_apply(v8, v10, v14)
        let v16 = erlang_term_coerce(v15)
        let v17 = "erlang"
        let v18 = atom.create(v17)
        let v19 = "is_binary"
        let v20 = atom.create(v19)
        let v21 = []
        let v22 = [v16, ..v21]
        let v23 = erlang_term_apply(v18, v20, v22)
        let v24 = erlang_term_coerce(v23)
        let v33 =
            case v24 {
                True -> {
                    erlang_term_coerce(v16)
                }
                False -> {
                    let v26 = atom.create(v17)
                    let v28 = atom.create("integer_to_binary")
                    let v29 = []
                    let v30 = [v16, ..v29]
                    let v31 = erlang_term_apply(v26, v28, v30)
                    erlang_term_coerce(v31)
                }
            }
        let v34 = spiral_string_length(v33)
        let v35 = int.to_string(v34)
        let v36 = erlang_term_coerce(v35)
        let v37 = erlang_term_coerce(10)
        let v38 = "leading"
        let v39 = atom.create(v38)
        let v40 = erlang_term_coerce(v39)
        let v41 = "0"
        let v42 = erlang_term_coerce(v41)
        let v43 = "unicode"
        let v44 = atom.create(v43)
        let v45 = "characters_to_list"
        let v46 = atom.create(v45)
        let v47 = []
        let v48 = [v42, ..v47]
        let v49 = erlang_term_apply(v44, v46, v48)
        let v50 = "string"
        let v51 = atom.create(v50)
        let v52 = "pad"
        let v53 = atom.create(v52)
        let v54 = []
        let v55 = [v49, ..v54]
        let v56 = [v40, ..v55]
        let v57 = [v37, ..v56]
        let v58 = [v36, ..v57]
        let v59 = erlang_term_apply(v51, v53, v58)
        let v60 = atom.create(v17)
        let v61 = "iolist_to_binary"
        let v62 = atom.create(v61)
        let v63 = []
        let v64 = [v59, ..v63]
        let v65 = erlang_term_apply(v60, v62, v64)
        let v66 = erlang_term_coerce(v65)
        let v67 = { v66 } <> { "|" }
        let v68 = { v67 } <> { v33 }
        let v69 = erlang_term_coerce(v2)
        let v70 = erlang_term_coerce(v4)
        let v71 = erlang_term_coerce(v69)
        let v72 = atom.create(v7)
        let v73 = atom.create(v9)
        let v74 = []
        let v75 = [v71, ..v74]
        let v76 = [v0, ..v75]
        let v77 = [v70, ..v76]
        let v78 = erlang_term_apply(v72, v73, v77)
        let v79 = erlang_term_coerce(v78)
        let v80 = atom.create(v17)
        let v81 = atom.create(v19)
        let v82 = []
        let v83 = [v79, ..v82]
        let v84 = erlang_term_apply(v80, v81, v83)
        let v85 = erlang_term_coerce(v84)
        let v94 =
            case v85 {
                True -> {
                    erlang_term_coerce(v79)
                }
                False -> {
                    let v87 = atom.create(v17)
                    let v89 = atom.create("integer_to_binary")
                    let v90 = []
                    let v91 = [v79, ..v90]
                    let v92 = erlang_term_apply(v87, v89, v91)
                    erlang_term_coerce(v92)
                }
            }
        let v95 = spiral_string_length(v94)
        let v96 = int.to_string(v95)
        let v97 = erlang_term_coerce(v96)
        let v98 = erlang_term_coerce(10)
        let v99 = atom.create(v38)
        let v100 = erlang_term_coerce(v99)
        let v101 = erlang_term_coerce(v41)
        let v102 = atom.create(v43)
        let v103 = atom.create(v45)
        let v104 = []
        let v105 = [v101, ..v104]
        let v106 = erlang_term_apply(v102, v103, v105)
        let v107 = atom.create(v50)
        let v108 = atom.create(v52)
        let v109 = []
        let v110 = [v106, ..v109]
        let v111 = [v100, ..v110]
        let v112 = [v98, ..v111]
        let v113 = [v97, ..v112]
        let v114 = erlang_term_apply(v107, v108, v113)
        let v115 = atom.create(v17)
        let v116 = atom.create(v61)
        let v117 = []
        let v118 = [v114, ..v117]
        let v119 = erlang_term_apply(v115, v116, v118)
        let v120 = erlang_term_coerce(v119)
        let v121 = { v120 } <> { "|" }
        let v122 = { v121 } <> { v94 }
        let v123 = erlang_term_coerce(v68)
        let v124 = erlang_term_coerce(v122)
        let v125 = atom.create(v17)
        let v127 = atom.create(">=")
        let v128 = []
        let v129 = [v124, ..v128]
        let v130 = [v123, ..v129]
        let v131 = erlang_term_apply(v125, v127, v130)
        let v132 = erlang_term_coerce(v131)
        v132 == False
    }
}

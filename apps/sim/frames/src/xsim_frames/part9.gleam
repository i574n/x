import gleam/bit_array
import gleam/dict
import gleam/int
import gleam/list
import gleam/string
import xsim_frames/types.{type Uh3, type Us2, type Us17, type Us18, type Us16, type Uh13, type Uh15, type Us29, type Us30, type Us31, type Us33, type Us45, type Us47, type Us48, type Us50, type Us52, type Us54, type Us56, type Us57, type Us59, type Us61, Sha256, Uh13Cons, Uh13Nil, Uh15Cons, Uh15Nil, Uh3Cons, Uh3Nil, Us16Content, Us16Reaction, Us16Revision, Us17Framed, Us17Posted, Us18Deleted, Us18Edited, Us18FrameEdited, Us19Liked, Us19Unliked, Us2None, Us2Some, Us31None, Us31Some, Us33Error, Us33Ok, Us45Done, Us47Applied, Us47Waiting, Us48Error, Us48Ok, Us49None, Us49Some, Us50Error, Us50Ok, Us51None, Us51Some, Us52Error, Us52Ok, Us53None, Us53Some, Us54Error, Us54Ok, Us55None, Us55Some, Us56Error, Us56Ok, Us57Error, Us57Ok, Us58None, Us58Some, Us59Error, Us59Ok, Us60None, Us60Some, Us61Error, Us61Ok}
import xsim_frames/part1.{dictm_term_sorted, spiral_crypto_hash, spiral_string_length, spiral_string_slice, spiral_wrap_signed, unicode_erlang_characters_to_binary}
import xsim_frames/part2.{delimited_21}
import xsim_frames/part7.{restored_text_225}
import xsim_frames/part8.{closure34}

pub fn closure33(capt: #(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33 {
    fn (v20) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19) = capt
        closure34(#(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20))
    }
}

pub fn closure32(capt: Nil) -> fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33 {
    fn (dom) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19) = dom
        closure33(#(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
    }
}

pub fn valued_then_236(v0: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> Us31, v1: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33, v2: Uh3, v3: String, v4: Int, v5: Int, v6: Int, v7: String, v8: Bool, v9: Int, v10: Int, v11: Int, v12: Int, v13: Int, v14: String, v15: String, v16: Us29, v17: Int, v18: Us30, v19: Int, v20: Bool, v21: Bool, v22: String, v23: Uh3) -> Us33 {
    case v23  {
        Uh3Cons(v24, v25) -> {
            let v26 = v1(#(v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21))
            let v28 = v22 |> string.starts_with("--")
            let v35 =
                case v28 {
                    True -> {
                        let v29 = spiral_string_length(v22)
                        let v30 = spiral_wrap_signed(v29 - 2, 32)
                        let v31 = spiral_wrap_signed(2 + v30, 32)
                        let v32 = spiral_wrap_signed(v31 - 1, 32)
                        spiral_string_slice(v22, 2, v32)
                    }
                    False -> {
                        ""
                    }
                }
            let v36 = v26(v35)
            let v37 = v36(v24)
            continued_237(v0, v1, v37, v25)
        }
        Uh3Nil -> {
            let v40 = v22 |> string.starts_with("--")
            let v47 =
                case v40 {
                    True -> {
                        let v41 = spiral_string_length(v22)
                        let v42 = spiral_wrap_signed(v41 - 2, 32)
                        let v43 = spiral_wrap_signed(2 + v42, 32)
                        let v44 = spiral_wrap_signed(v43 - 1, 32)
                        spiral_string_slice(v22, 2, v44)
                    }
                    False -> {
                        ""
                    }
                }
            let v48 = { "--" } <> { v47 }
            let v49 = { v48 } <> { " needs a value" }
            Us33Error(v49)
        }
    }
}

pub fn arg_parsed_235(v0: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> Us31, v1: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33, v2: Uh3, v3: String, v4: Int, v5: Int, v6: Int, v7: String, v8: Bool, v9: Int, v10: Int, v11: Int, v12: Int, v13: Int, v14: String, v15: String, v16: Us29, v17: Int, v18: Us30, v19: Int, v20: Bool, v21: Bool, v22: String, v23: Uh3) -> Us33 {
    let v24 = v0(#(v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21))
    let v26 = v22 |> string.starts_with("--")
    let v33 =
        case v26 {
            True -> {
                let v27 = spiral_string_length(v22)
                let v28 = spiral_wrap_signed(v27 - 2, 32)
                let v29 = spiral_wrap_signed(2 + v28, 32)
                let v30 = spiral_wrap_signed(v29 - 1, 32)
                spiral_string_slice(v22, 2, v30)
            }
            False -> {
                ""
            }
        }
    let v34 = v24(v33)
    case v34  {
        Us31None -> valued_then_236(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23)
        Us31Some(v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54) -> flags_parsed_234(v0, v1, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v23)
    }
}

pub fn flags_parsed_234(v0: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> Us31, v1: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33, v2: Uh3, v3: String, v4: Int, v5: Int, v6: Int, v7: String, v8: Bool, v9: Int, v10: Int, v11: Int, v12: Int, v13: Int, v14: String, v15: String, v16: Us29, v17: Int, v18: Us30, v19: Int, v20: Bool, v21: Bool, v22: Uh3) -> Us33 {
    case v22  {
        Uh3Cons(v24, v25) -> {
            let v27 = v24 |> string.starts_with("--")
            let v34 =
                case v27 {
                    True -> {
                        let v28 = spiral_string_length(v24)
                        let v29 = spiral_wrap_signed(v28 - 2, 32)
                        let v30 = spiral_wrap_signed(2 + v29, 32)
                        let v31 = spiral_wrap_signed(v30 - 1, 32)
                        spiral_string_slice(v24, 2, v31)
                    }
                    False -> {
                        ""
                    }
                }
            let v35 = v34 == ""
            case v35 {
                True -> {
                    let v36 = { "unexpected argument '" } <> { v24 }
                    let v37 = { v36 } <> { "'" }
                    Us33Error(v37)
                }
                False -> arg_parsed_235(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v24, v25)
            }
        }
        Uh3Nil -> Us33Ok(v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21)
    }
}

pub fn continued_237(v0: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> Us31, v1: fn(#(Uh3, String, Int, Int, Int, String, Bool, Int, Int, Int, Int, Int, String, String, Us29, Int, Us30, Int, Bool, Bool)) -> fn(String) -> fn(String) -> Us33, v2: Us33, v3: Uh3) -> Us33 {
    case v2  {
        Us33Error(v25) -> Us33Error(v25)
        Us33Ok(v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23) -> flags_parsed_234(v0, v1, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v3)
    }
}

pub fn hash_text_238(v0: String) -> String {
    string.lowercase(bit_array.base16_encode(spiral_crypto_hash(Sha256, v0)))
}

pub fn closure35(capt: Nil) -> fn(Uh3) -> #(Us45, String) {
    fn (v0) {
        let v1 = unicode_erlang_characters_to_binary([0])
        let v2 = delimited_21(v1, v0)
        let v3 = hash_text_238(v2)
        let v4 = spiral_string_slice(v3, 0, 11)
        #(Us45Done, v4)
    }
}

pub fn closure36(capt: Nil) -> fn(Uh3) -> #(Us45, String) {
    fn (v0) {
        let v1 = unicode_erlang_characters_to_binary([0])
        let v2 = delimited_21(v1, v0)
        let v3 = hash_text_238(v2)
        let v4 = spiral_string_slice(v3, 0, 11)
        #(Us45Done, v4)
    }
}

pub fn closure37(capt: Nil) -> fn(Int) -> Uh3 {
    fn (v0) {
        Uh3Nil
    }
}

pub fn quiet_c38(capt: Nil) -> fn(Nil) -> Int {
    fn (dom) {
        0
    }
}

pub fn closure43(capt: #(String, Us2, Int, Int, String)) -> fn(String) -> Us16 {
    fn (v5) {
        let #(v0, v1, _v2, _v3, _v4) = capt
        let v6 = Us17Posted(v0, v1, v5)
        Us16Content(v6)
    }
}

pub fn closure44(capt: Nil) -> fn(#(Int, Int, Int, Int)) -> #(Int, Int, Int, Int) {
    fn (dom) {
        let #(v0, v1, v2, v3) = dom
        let v4 = spiral_wrap_signed(v0 + 1, 32)
        #(v4, v1, v2, v3)
    }
}

pub fn ok_c45(capt: Nil) -> fn(#(dict.Dict(Int, #(Int, Int, String)), Int)) -> Us48 {
    fn (dom) {
        let #(v0, v1) = dom
        Us48Ok(v0, v1)
    }
}

pub fn method244() -> fn(#(dict.Dict(Int, #(Int, Int, String)), Int)) -> Us48 {
    ok_c45(Nil)
}

pub fn error_c46(capt: Nil) -> fn(Nil) -> Us48 {
    fn (dom) {
        Us48Error
    }
}

pub fn method245() -> fn(Nil) -> Us48 {
    error_c46(Nil)
}

pub fn ok_c47(capt: Nil) -> fn(#(Int, Int, String)) -> Us50 {
    fn (dom) {
        let #(v0, v1, v2) = dom
        Us50Ok(v0, v1, v2)
    }
}

pub fn method249() -> fn(#(Int, Int, String)) -> Us50 {
    ok_c47(Nil)
}

pub fn error_c48(capt: Nil) -> fn(Nil) -> Us50 {
    fn (dom) {
        Us50Error
    }
}

pub fn method250() -> fn(Nil) -> Us50 {
    error_c48(Nil)
}

pub fn method248(v0: Int, v1: dict.Dict(Int, #(Int, Int, String)), v2: Int) -> Uh3 {
    let v3 = v2 < v0
    case v3 {
        True -> {
            let v4 = spiral_wrap_signed(v2 + 1, 32)
            let v5 = dict.get(v1, v4)
            let v6 = method249()
            let v7 = method250()
            let v8 = case v5 { Ok(x) -> v6(x) Error(x) -> v7(x) }
            let v15 =
                case v8  {
                    Us50Error -> Us51None
                    Us50Ok(v9, v10, v11) -> Us51Some(v9, v10, v11)
                }
            let #(_v25, _v26, v27) =
                case v15  {
                    Us51Some(v16, v17, v18) -> #(v16, v17, v18)
                    _ -> {
                        let #(v22, v23, v24) =
                            case v15  {
                                Us51None -> panic as "dict.present: the key is not in the dict"
                                _ -> panic as "spiral: union case ruled out by partial evaluation"
                            }
                        #(v22, v23, v24)
                    }
                }
            let v28 = method248(v0, v1, v4)
            Uh3Cons(v27, v28)
        }
        False -> Uh3Nil
    }
}

pub fn ok_c49(capt: Nil) -> fn(Uh3) -> Us52 {
    fn (v0) {
        Us52Ok(v0)
    }
}

pub fn method252() -> fn(Uh3) -> Us52 {
    ok_c49(Nil)
}

pub fn error_c50(capt: Nil) -> fn(Nil) -> Us52 {
    fn (dom) {
        Us52Error
    }
}

pub fn method253() -> fn(Nil) -> Us52 {
    error_c50(Nil)
}

pub fn ok_c51(capt: Nil) -> fn(#(Us2, dict.Dict(Int, String), Bool)) -> Us54 {
    fn (dom) {
        let #(v0, v1, v2) = dom
        Us54Ok(v0, v1, v2)
    }
}

pub fn method255() -> fn(#(Us2, dict.Dict(Int, String), Bool)) -> Us54 {
    ok_c51(Nil)
}

pub fn error_c52(capt: Nil) -> fn(Nil) -> Us54 {
    fn (dom) {
        Us54Error
    }
}

pub fn method256() -> fn(Nil) -> Us54 {
    error_c52(Nil)
}

pub fn ok_c53(capt: Nil) -> fn(String) -> Us56 {
    fn (v0) {
        Us56Ok(v0)
    }
}

pub fn method257() -> fn(String) -> Us56 {
    ok_c53(Nil)
}

pub fn error_c54(capt: Nil) -> fn(Nil) -> Us56 {
    fn (dom) {
        Us56Error
    }
}

pub fn method258() -> fn(Nil) -> Us56 {
    error_c54(Nil)
}

pub fn method259(v0: Uh13, v1: Uh13) -> Uh13 {
    case v0  {
        Uh13Cons(v2, v3) -> {
            let v4 = Uh13Cons(v2, v1)
            method259(v3, v4)
        }
        Uh13Nil -> v1
    }
}

pub fn method260(v0: dict.Dict(Int, String), v1: Uh13, v2: Int) -> Int {
    case v1  {
        Uh13Cons(v3, v4) -> {
            let v5 = dict.get(v0, v3)
            let v6 = method257()
            let v7 = method258()
            let v8 = case v5 { Ok(x) -> v6(x) Error(x) -> v7(x) }
            let v13 =
                case v8  {
                    Us56Error -> Us2None
                    Us56Ok(v9) -> Us2Some(v9)
                }
            let _v17 =
                case v13  {
                    Us2None -> panic as "dict.present: the key is not in the dict"
                    Us2Some(v14) -> v14
                }
            let v18 = v3 > v2
            let v19 =
                case v18 {
                    True -> v3
                    False -> v2
                }
            method260(v0, v4, v19)
        }
        Uh13Nil -> v2
    }
}

pub fn method261(v0: Uh3, v1: dict.Dict(Int, Nil), v2: Uh15, v3: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v4: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v5: dict.Dict(String, String), v6: dict.Dict(String, Uh3), v7: dict.Dict(String, dict.Dict(String, Nil)), v8: dict.Dict(String, #(Int, Bool)), v9: dict.Dict(String, Nil), v10: Int, v11: Int, v12: Int, v13: Int) -> #(dict.Dict(Int, Nil), Uh15, dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), dict.Dict(String, String), dict.Dict(String, Uh3), dict.Dict(String, dict.Dict(String, Nil)), dict.Dict(String, #(Int, Bool)), dict.Dict(String, Nil), Int, Int, Int, Int) {
    let #(v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67) =
        case v0  {
            Uh3Cons(v14, v15) -> {
                let #(v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28) = rekeyed_254(v14, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13)
                method261(v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28)
            }
            _ -> {
                let #(v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54) =
                    case v0  {
                        Uh3Nil -> #(v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13)
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54)
            }
        }
    #(v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67)
}

pub fn rekeyed_254(v0: String, v1: dict.Dict(Int, Nil), v2: Uh15, v3: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v4: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v5: dict.Dict(String, String), v6: dict.Dict(String, Uh3), v7: dict.Dict(String, dict.Dict(String, Nil)), v8: dict.Dict(String, #(Int, Bool)), v9: dict.Dict(String, Nil), v10: Int, v11: Int, v12: Int, v13: Int) -> #(dict.Dict(Int, Nil), Uh15, dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), dict.Dict(String, String), dict.Dict(String, Uh3), dict.Dict(String, dict.Dict(String, Nil)), dict.Dict(String, #(Int, Bool)), dict.Dict(String, Nil), Int, Int, Int, Int) {
    let v14 = dict.get(v6, v0)
    let v15 = method252()
    let v16 = method253()
    let v17 = case v14 { Ok(x) -> v15(x) Error(x) -> v16(x) }
    let v22 =
        case v17  {
            Us52Error -> Us53None
            Us52Ok(v18) -> Us53Some(v18)
        }
    let v23 = dict.get(v4, v0)
    let v24 = method255()
    let v25 = method256()
    let v26 = case v23 { Ok(x) -> v24(x) Error(x) -> v25(x) }
    let v33 =
        case v26  {
            Us54Error -> Us55None
            Us54Ok(v27, v28, v29) -> Us55Some(v27, v28, v29)
        }
    let #(v43, v44, _v45) =
        case v33  {
            Us55Some(v34, v35, v36) -> #(v34, v35, v36)
            _ -> {
                let #(v40, v41, v42) =
                    case v33  {
                        Us55None -> panic as "dict.present: the key is not in the dict"
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v40, v41, v42)
            }
        }
    let v62 =
        case v43  {
            Us2None -> {
                ""
            }
            Us2Some(v46) -> {
                let v47 = dict.get(v5, v46)
                let v48 = method257()
                let v49 = method258()
                let v50 = case v47 { Ok(x) -> v48(x) Error(x) -> v49(x) }
                let v55 =
                    case v50  {
                        Us56Error -> Us2None
                        Us56Ok(v51) -> Us2Some(v51)
                    }
                case v55  {
                    Us2None -> panic as "dict.present: the key is not in the dict"
                    Us2Some(v56) -> v56
                }
            }
        }
    let v63 = dict.keys(v44)
    let v64 = dictm_term_sorted(v63)
    let listm_fold = v64 |> list.fold (Uh13Nil, fn (acc, x) {
    let v66 = x
    let v67 = acc
    Uh13Cons(v66, v67)
    })
    let v69 = listm_fold
    let v71 = method259(v69, Uh13Nil)
    let v73 = method260(v44, v71, -1)
    let v74 = dict.get(v44, v73)
    let v75 = method257()
    let v76 = method258()
    let v77 = case v74 { Ok(x) -> v75(x) Error(x) -> v76(x) }
    let v82 =
        case v77  {
            Us56Error -> Us2None
            Us56Ok(v78) -> Us2Some(v78)
        }
    let v86 =
        case v82  {
            Us2None -> panic as "dict.present: the key is not in the dict"
            Us2Some(v83) -> v83
        }
    let v87 = unicode_erlang_characters_to_binary([0])
    let v88 = { v62 } <> { v87 }
    let v89 = { v88 } <> { v86 }
    let v90 = hash_text_238(v89)
    let v91 = spiral_string_slice(v90, 0, 15)
    let v92 = dict.insert(v5, v0, v91)
    let v93 = dict.insert(v9, v0, Nil)
    let #(v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133) =
        case v22  {
            Us53Some(v94) -> method261(v94, v1, v2, v3, v4, v92, v6, v7, v8, v93, v10, v11, v12, v13)
            _ -> {
                let #(v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120) =
                    case v22  {
                        Us53None -> #(v1, v2, v3, v4, v92, v6, v7, v8, v93, v10, v11, v12, v13)
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120)
            }
        }
    #(v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133)
}

pub fn ok_c55(capt: Nil) -> fn(#(Int, Bool)) -> Us57 {
    fn (dom) {
        let #(v0, v1) = dom
        Us57Ok(v0, v1)
    }
}

pub fn method262() -> fn(#(Int, Bool)) -> Us57 {
    ok_c55(Nil)
}

pub fn error_c56(capt: Nil) -> fn(Nil) -> Us57 {
    fn (dom) {
        Us57Error
    }
}

pub fn method263() -> fn(Nil) -> Us57 {
    error_c56(Nil)
}

pub fn ok_c57(capt: Nil) -> fn(dict.Dict(String, Nil)) -> Us59 {
    fn (v0) {
        Us59Ok(v0)
    }
}

pub fn method264() -> fn(dict.Dict(String, Nil)) -> Us59 {
    ok_c57(Nil)
}

pub fn error_c58(capt: Nil) -> fn(Nil) -> Us59 {
    fn (dom) {
        Us59Error
    }
}

pub fn method265() -> fn(Nil) -> Us59 {
    error_c58(Nil)
}

pub fn closure59(capt: #(String, Int, Int, Int, String)) -> fn(String) -> Us16 {
    fn (v5) {
        let #(v0, _v1, _v2, _v3, _v4) = capt
        let v6 = Us18Edited(v0, v5)
        Us16Revision(v6)
    }
}

pub fn closure60(capt: Nil) -> fn(#(Int, Int, Int, Int)) -> #(Int, Int, Int, Int) {
    fn (dom) {
        let #(v0, v1, v2, v3) = dom
        let v4 = spiral_wrap_signed(v1 + 1, 32)
        #(v0, v4, v2, v3)
    }
}

pub fn frame_edit_gathered_267(v0: Int, v1: String, v2: Int, v3: Int, v4: Int, v5: String, v6: dict.Dict(Int, Nil), v7: Uh15, v8: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v9: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v10: dict.Dict(String, String), v11: dict.Dict(String, Uh3), v12: dict.Dict(String, dict.Dict(String, Nil)), v13: dict.Dict(String, #(Int, Bool)), v14: dict.Dict(String, Nil), v15: Int, v16: Int, v17: Int, v18: Int) -> Us47 {
    let v19 = { "edit\n" } <> { v1 }
    let v20 = { v19 } <> { "\n" }
    let v21 = int.to_string(v2)
    let v22 = { v20 } <> { v21 }
    let v23 = closure59(#(v1, v2, v3, v4, v5))
    let v24 = closure60(Nil)
    frame_gathered_243(v22, v0, v3, v4, v5, v23, v24, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18)
}

pub fn revision_applied_266(v0: Int, v1: Us18, v2: dict.Dict(Int, Nil), v3: Uh15, v4: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v5: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v6: dict.Dict(String, String), v7: dict.Dict(String, Uh3), v8: dict.Dict(String, dict.Dict(String, Nil)), v9: dict.Dict(String, #(Int, Bool)), v10: dict.Dict(String, Nil), v11: Int, v12: Int, v13: Int, v14: Int) -> Us47 {
    case v1  {
        Us18Deleted(v56) -> {
            let v57 = dict.get(v5, v56)
            let v58 = method255()
            let v59 = method256()
            let v60 = case v57 { Ok(x) -> v58(x) Error(x) -> v59(x) }
            let v67 =
                case v60  {
                    Us54Error -> Us55None
                    Us54Ok(v61, v62, v63) -> Us55Some(v61, v62, v63)
                }
            case v67  {
                Us55None -> Us47Waiting
                Us55Some(v68, v69, v70) -> {
                    let v71 = dict.insert(v5, v56, #(v68, v69, True))
                    let v72 = dict.insert(v10, v56, Nil)
                    Us47Applied(v2, v3, v4, v71, v6, v7, v8, v9, v72, v11, v12, v13, v14)
                }
            }
        }
        Us18Edited(v15, v16) -> {
            let v17 = dict.get(v5, v15)
            let v18 = method255()
            let v19 = method256()
            let v20 = case v17 { Ok(x) -> v18(x) Error(x) -> v19(x) }
            let v27 =
                case v20  {
                    Us54Error -> Us55None
                    Us54Ok(v21, v22, v23) -> Us55Some(v21, v22, v23)
                }
            case v27  {
                Us55None -> Us47Waiting
                Us55Some(v28, v29, v30) -> {
                    let v31 = dict.insert(v29, v0, v16)
                    let v32 = dict.insert(v5, v15, #(v28, v31, v30))
                    let #(v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45) = rekeyed_254(v15, v2, v3, v4, v32, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                    Us47Applied(v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45)
                }
            }
        }
        Us18FrameEdited(v50, v51, v52, v53, v54) -> frame_edit_gathered_267(v0, v50, v51, v52, v53, v54, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    }
}

pub fn frame_done_247(v0: String, v1: dict.Dict(Int, #(Int, Int, String)), v2: Int, v3: fn(String) -> Us16, v4: fn(#(Int, Int, Int, Int)) -> #(Int, Int, Int, Int), v5: dict.Dict(Int, Nil), v6: Uh15, v7: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v8: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v9: dict.Dict(String, String), v10: dict.Dict(String, Uh3), v11: dict.Dict(String, dict.Dict(String, Nil)), v12: dict.Dict(String, #(Int, Bool)), v13: dict.Dict(String, Nil), v14: Int, v15: Int, v16: Int, v17: Int) -> Us47 {
    let v18 = dict.size(v1)
    let v20 = method248(v18, v1, 0)
    let v22 = delimited_21("", v20)
    let v23 = restored_text_225(v22)
    let v24 = v3(v23)
    let v25 = dict.delete(v7, v0)
    let #(v26, v27, v28, v29) = v4(#(v14, v15, v16, v17))
    completed_251(v2, v24, v5, v6, v25, v8, v9, v10, v11, v12, v13, v26, v27, v28, v29)
}

pub fn frame_step_246(v0: String, v1: dict.Dict(Int, #(Int, Int, String)), v2: Int, _v3: Int, v4: Int, _v5: String, v6: fn(String) -> Us16, v7: fn(#(Int, Int, Int, Int)) -> #(Int, Int, Int, Int), v8: dict.Dict(Int, Nil), v9: Uh15, v10: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v11: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v12: dict.Dict(String, String), v13: dict.Dict(String, Uh3), v14: dict.Dict(String, dict.Dict(String, Nil)), v15: dict.Dict(String, #(Int, Bool)), v16: dict.Dict(String, Nil), v17: Int, v18: Int, v19: Int, v20: Int) -> Us47 {
    let v21 = dict.size(v1)
    let v22 = v21 == v4
    case v22 {
        True -> frame_done_247(v0, v1, v2, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20)
        False -> {
            let v24 = dict.insert(v10, v0, #(v1, v2))
            Us47Applied(v8, v9, v24, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20)
        }
    }
}

pub fn frame_gathered_243(v0: String, v1: Int, v2: Int, v3: Int, v4: String, v5: fn(String) -> Us16, v6: fn(#(Int, Int, Int, Int)) -> #(Int, Int, Int, Int), v7: dict.Dict(Int, Nil), v8: Uh15, v9: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v10: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v11: dict.Dict(String, String), v12: dict.Dict(String, Uh3), v13: dict.Dict(String, dict.Dict(String, Nil)), v14: dict.Dict(String, #(Int, Bool)), v15: dict.Dict(String, Nil), v16: Int, v17: Int, v18: Int, v19: Int) -> Us47 {
    let v20 = dict.get(v9, v0)
    let v21 = method244()
    let v22 = method245()
    let v23 = case v20 { Ok(x) -> v21(x) Error(x) -> v22(x) }
    let v29 =
        case v23  {
            Us48Error -> Us49None
            Us48Ok(v24, v25) -> Us49Some(v24, v25)
        }
    let #(v35, v36) =
        case v29  {
            Us49Some(v30, v31) -> #(v30, v31)
            _ -> {
                let #(v33, v34) =
                    case v29  {
                        Us49None -> {
                            let v32 = dict.new()
                            #(v32, v1)
                        }
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v33, v34)
            }
        }
    let v37 = dict.insert(v35, v2, #(v2, v3, v4))
    let v38 = v1 < v36
    let v39 =
        case v38 {
            True -> v1
            False -> v36
        }
    frame_step_246(v0, v37, v39, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
}

pub fn content_applied_242(v0: Int, v1: Us17, v2: dict.Dict(Int, Nil), v3: Uh15, v4: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v5: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v6: dict.Dict(String, String), v7: dict.Dict(String, Uh3), v8: dict.Dict(String, dict.Dict(String, Nil)), v9: dict.Dict(String, #(Int, Bool)), v10: dict.Dict(String, Nil), v11: Int, v12: Int, v13: Int, v14: Int) -> Us47 {
    case v1  {
        Us17Framed(v76, v77, v78, v79, v80) -> {
            let v81 = { "post\n" } <> { v76 }
            let v82 = closure43(#(v76, v77, v78, v79, v80))
            let v83 = closure44(Nil)
            frame_gathered_243(v81, v0, v78, v79, v80, v82, v83, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
        }
        Us17Posted(v15, v16, v17) -> {
            case v16  {
                Us2Some(v18) -> {
                    let v19 = dict.has_key(v5, v18)
                    let v20 = v19 == False
                    case v20 {
                        True -> Us47Waiting
                        False -> {
                            let v22 = dict.new()
                            let v23 = dict.insert(v22, v0, v17)
                            let v24 = dict.insert(v5, v15, #(v16, v23, False))
                            let v25 = dict.get(v7, v18)
                            let v26 = method252()
                            let v27 = method253()
                            let v28 = case v25 { Ok(x) -> v26(x) Error(x) -> v27(x) }
                            let v33 =
                                case v28  {
                                    Us52Error -> Us53None
                                    Us52Ok(v29) -> Us53Some(v29)
                                }
                            let v37 =
                                case v33  {
                                    Us53None -> Uh3Nil
                                    Us53Some(v34) -> v34
                                }
                            let v38 = Uh3Cons(v15, v37)
                            let v39 = dict.insert(v7, v18, v38)
                            let #(v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52) = rekeyed_254(v15, v2, v3, v4, v24, v6, v39, v8, v9, v10, v11, v12, v13, v14)
                            Us47Applied(v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52)
                        }
                    }
                }
                _ -> {
                    let v55 = dict.new()
                    let v56 = dict.insert(v55, v0, v17)
                    let v57 = dict.insert(v5, v15, #(v16, v56, False))
                    let #(v58, v59, v60) =
                        case v16  {
                            Us2None -> #(v57, v6, v7)
                            _ -> panic as "spiral: union case ruled out by partial evaluation"
                        }
                    let #(v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73) = rekeyed_254(v15, v2, v3, v4, v58, v59, v60, v8, v9, v10, v11, v12, v13, v14)
                    Us47Applied(v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73)
                }
            }
        }
    }
}

pub fn applied_event_241(v0: Int, v1: Us16, v2: dict.Dict(Int, Nil), v3: Uh15, v4: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v5: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v6: dict.Dict(String, String), v7: dict.Dict(String, Uh3), v8: dict.Dict(String, dict.Dict(String, Nil)), v9: dict.Dict(String, #(Int, Bool)), v10: dict.Dict(String, Nil), v11: Int, v12: Int, v13: Int, v14: Int) -> Us47 {
    case v1  {
        Us16Content(v15) -> content_applied_242(v0, v15, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
        Us16Reaction(v19) -> {
            case v19  {
                Us19Liked(v20, v21) -> {
                    let v22 = dict.has_key(v5, v20)
                    let v23 = v22 == False
                    case v23 {
                        True -> Us47Waiting
                        False -> {
                            let v25 = { v20 } <> { "\n" }
                            let v26 = { v25 } <> { v21 }
                            let v27 = dict.get(v9, v26)
                            let v28 = method262()
                            let v29 = method263()
                            let v30 = case v27 { Ok(x) -> v28(x) Error(x) -> v29(x) }
                            let v36 =
                                case v30  {
                                    Us57Error -> Us58None
                                    Us57Ok(v31, v32) -> Us58Some(v31, v32)
                                }
                            let v41 =
                                case v36  {
                                    Us58None -> False
                                    Us58Some(v37, v38) -> {
                                        v37 > v0
                                    }
                                }
                            case v41 {
                                True -> Us47Applied(v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                False -> {
                                    let v43 = dict.new()
                                    let v44 = dict.get(v8, v20)
                                    let v45 = method264()
                                    let v46 = method265()
                                    let v47 = case v44 { Ok(x) -> v45(x) Error(x) -> v46(x) }
                                    let v52 =
                                        case v47  {
                                            Us59Error -> Us60None
                                            Us59Ok(v48) -> Us60Some(v48)
                                        }
                                    let v55 =
                                        case v52  {
                                            Us60None -> v43
                                            Us60Some(v53) -> v53
                                        }
                                    let v56 = dict.insert(v55, v21, Nil)
                                    let v57 = dict.insert(v8, v20, v56)
                                    let v58 = dict.insert(v9, v26, #(v0, True))
                                    let v59 = dict.insert(v10, v20, Nil)
                                    Us47Applied(v2, v3, v4, v5, v6, v7, v57, v58, v59, v11, v12, v13, v14)
                                }
                            }
                        }
                    }
                }
                Us19Unliked(v63, v64) -> {
                    let v65 = dict.has_key(v5, v63)
                    let v66 = v65 == False
                    case v66 {
                        True -> Us47Waiting
                        False -> {
                            let v68 = { v63 } <> { "\n" }
                            let v69 = { v68 } <> { v64 }
                            let v70 = dict.get(v9, v69)
                            let v71 = method262()
                            let v72 = method263()
                            let v73 = case v70 { Ok(x) -> v71(x) Error(x) -> v72(x) }
                            let v79 =
                                case v73  {
                                    Us57Error -> Us58None
                                    Us57Ok(v74, v75) -> Us58Some(v74, v75)
                                }
                            let v84 =
                                case v79  {
                                    Us58None -> False
                                    Us58Some(v80, v81) -> {
                                        v80 > v0
                                    }
                                }
                            case v84 {
                                True -> Us47Applied(v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                False -> {
                                    let v86 = dict.new()
                                    let v87 = dict.get(v8, v63)
                                    let v88 = method264()
                                    let v89 = method265()
                                    let v90 = case v87 { Ok(x) -> v88(x) Error(x) -> v89(x) }
                                    let v95 =
                                        case v90  {
                                            Us59Error -> Us60None
                                            Us59Ok(v91) -> Us60Some(v91)
                                        }
                                    let v98 =
                                        case v95  {
                                            Us60None -> v86
                                            Us60Some(v96) -> v96
                                        }
                                    let v99 = dict.delete(v98, v64)
                                    let v100 = dict.insert(v8, v63, v99)
                                    let v101 = dict.insert(v9, v69, #(v0, False))
                                    let v102 = dict.insert(v10, v63, Nil)
                                    Us47Applied(v2, v3, v4, v5, v6, v7, v100, v101, v102, v11, v12, v13, v14)
                                }
                            }
                        }
                    }
                }
            }
        }
        Us16Revision(v17) -> revision_applied_266(v0, v17, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    }
}

pub fn completed_251(v0: Int, v1: Us16, v2: dict.Dict(Int, Nil), v3: Uh15, v4: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v5: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v6: dict.Dict(String, String), v7: dict.Dict(String, Uh3), v8: dict.Dict(String, dict.Dict(String, Nil)), v9: dict.Dict(String, #(Int, Bool)), v10: dict.Dict(String, Nil), v11: Int, v12: Int, v13: Int, v14: Int) -> Us47 {
    let v15 = applied_event_241(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    case v15  {
        Us47Applied(v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28) -> Us47Applied(v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28)
        Us47Waiting -> {
            let v30 = spiral_wrap_signed(v14 + 1, 32)
            let v31 = Uh15Cons(v0, v1, v3)
            Us47Applied(v2, v31, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v30)
        }
    }
}

pub fn method270(v0: Int, v1: Uh15, v2: Uh15) -> Uh15 {
    case v1  {
        Uh15Cons(v3, v4, v5) -> {
            let v6 = method270(v0, v5, v2)
            let v7 = v3 != v0
            case v7 {
                True -> Uh15Cons(v3, v4, v6)
                False -> v6
            }
        }
        Uh15Nil -> v2
    }
}

pub fn drained_268(v0: dict.Dict(Int, Nil), v1: Uh15, v2: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v3: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v4: dict.Dict(String, String), v5: dict.Dict(String, Uh3), v6: dict.Dict(String, dict.Dict(String, Nil)), v7: dict.Dict(String, #(Int, Bool)), v8: dict.Dict(String, Nil), v9: Int, v10: Int, v11: Int, v12: Int) -> #(dict.Dict(Int, Nil), Uh15, dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), dict.Dict(String, String), dict.Dict(String, Uh3), dict.Dict(String, dict.Dict(String, Nil)), dict.Dict(String, #(Int, Bool)), dict.Dict(String, Nil), Int, Int, Int, Int) {
    let #(v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25) = drained_from_269(v1, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12)
    #(v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25)
}

pub fn drained_from_269(v0: Uh15, v1: dict.Dict(Int, Nil), v2: Uh15, v3: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v4: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v5: dict.Dict(String, String), v6: dict.Dict(String, Uh3), v7: dict.Dict(String, dict.Dict(String, Nil)), v8: dict.Dict(String, #(Int, Bool)), v9: dict.Dict(String, Nil), v10: Int, v11: Int, v12: Int, v13: Int) -> #(dict.Dict(Int, Nil), Uh15, dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), dict.Dict(String, String), dict.Dict(String, Uh3), dict.Dict(String, dict.Dict(String, Nil)), dict.Dict(String, #(Int, Bool)), dict.Dict(String, Nil), Int, Int, Int, Int) {
    let #(v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110) =
        case v0  {
            Uh15Nil -> #(v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13)
            _ -> {
                let #(v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97) =
                    case v0  {
                        Uh15Cons(v14, v15, v16) -> {
                            let v17 = applied_event_241(v14, v15, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13)
                            case v17  {
                                Us47Applied(v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30) -> {
                                    let v32 = method270(v14, v19, Uh15Nil)
                                    drained_268(v18, v32, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30)
                                }
                                _ -> {
                                    let #(v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71) =
                                        case v17  {
                                            Us47Waiting -> drained_from_269(v16, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13)
                                            _ -> panic as "spiral: union case ruled out by partial evaluation"
                                        }
                                    #(v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71)
                                }
                            }
                        }
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97)
            }
        }
    #(v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110)
}

pub fn delivered_240(v0: dict.Dict(Int, Nil), v1: Uh15, v2: dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), v3: dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), v4: dict.Dict(String, String), v5: dict.Dict(String, Uh3), v6: dict.Dict(String, dict.Dict(String, Nil)), v7: dict.Dict(String, #(Int, Bool)), v8: dict.Dict(String, Nil), v9: Int, v10: Int, v11: Int, v12: Int, v13: Int, v14: Us16) -> #(dict.Dict(Int, Nil), Uh15, dict.Dict(String, #(dict.Dict(Int, #(Int, Int, String)), Int)), dict.Dict(String, #(Us2, dict.Dict(Int, String), Bool)), dict.Dict(String, String), dict.Dict(String, Uh3), dict.Dict(String, dict.Dict(String, Nil)), dict.Dict(String, #(Int, Bool)), dict.Dict(String, Nil), Int, Int, Int, Int) {
    let v15 = dict.has_key(v0, v13)
    let #(v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85) =
        case v15 {
            True -> {
                let v16 = spiral_wrap_signed(v11 + 1, 32)
                #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v16, v12)
            }
            False -> {
                let v17 = dict.insert(v0, v13, Nil)
                let v18 = applied_event_241(v13, v14, v17, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12)
                let #(v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72) =
                    case v18  {
                        Us47Applied(v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31) -> drained_268(v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31)
                        _ -> {
                            let #(v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59) =
                                case v18  {
                                    Us47Waiting -> {
                                        let v45 = spiral_wrap_signed(v12 + 1, 32)
                                        let v46 = Uh15Cons(v13, v14, v1)
                                        #(v17, v46, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v45)
                                    }
                                    _ -> panic as "spiral: union case ruled out by partial evaluation"
                                }
                            #(v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59)
                        }
                    }
                #(v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72)
            }
        }
    #(v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85)
}

pub fn ok_c61(capt: Nil) -> fn(Int) -> Us61 {
    fn (v0) {
        Us61Ok(v0)
    }
}

pub fn method272() -> fn(Int) -> Us61 {
    ok_c61(Nil)
}

pub fn error_c62(capt: Nil) -> fn(Nil) -> Us61 {
    fn (dom) {
        Us61Error
    }
}

pub fn method273() -> fn(Nil) -> Us61 {
    error_c62(Nil)
}

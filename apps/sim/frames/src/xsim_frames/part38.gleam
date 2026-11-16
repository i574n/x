import gleam/bit_array
import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/string
import xsim_frames/types.{type Uh3, type Uh29, type Uh36, type Uh38, Uh13Nil, Uh29Cons, Uh29Nil, Uh36Nil, Uh38Cons, Uh38Nil, Uh3Cons, Uh3Nil, Us110None, Us110Some, Us111AppBearer, Us114UserBearer, Us115ClientBasic, Us56Error, Us56Ok, Us80Error, Us80Ok}
import xsim_frames/part1.{erlang_term_apply, erlang_term_coerce, spiral_fs_read_file, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{items_from_300}
import xsim_frames/part15.{method369, method370}
import xsim_frames/part24.{method451, method461, method463, request_of_450}
import xsim_frames/part25.{first_value_464, method469, method471, method472, method473, mix_of_470}
import xsim_frames/part27.{page_dir_475}
import xsim_frames/part28.{header_value_554, page_html_499}
import xsim_frames/part29.{cas_or_local_556}
import xsim_frames/part31.{method627}
import xsim_frames/part35.{reply_as_571}
import xsim_frames/part36.{reply_as_691}
import xsim_frames/part37.{reply_as_703, signed_reply_709}
import xsim_frames/part9.{method257, method258}

pub fn keyed_reply_702(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: String, v16: String, v17: String, v18: String, v19: String, v20: String, v21: String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let v22 = ""
    let v23 = erlang_term_coerce(v22)
    let v25 = erlang_term_coerce("oauth2")
    let v26 = erlang_term_coerce(v23)
    let v27 = "maps"
    let v28 = atom.create(v27)
    let v29 = "get"
    let v30 = atom.create(v29)
    let v31 = []
    let v32 = [v26, ..v31]
    let v33 = [v7, ..v32]
    let v34 = [v25, ..v33]
    let v35 = erlang_term_apply(v28, v30, v34)
    let v36 = erlang_term_coerce(v35)
    let v37 = erlang_term_coerce(v22)
    let v39 = erlang_term_coerce("client_id")
    let v40 = erlang_term_coerce(v37)
    let v41 = atom.create(v27)
    let v42 = atom.create(v29)
    let v43 = []
    let v44 = [v40, ..v43]
    let v45 = [v36, ..v44]
    let v46 = [v39, ..v45]
    let v47 = erlang_term_apply(v41, v42, v46)
    let v48 = erlang_term_coerce(v47)
    let v49 = erlang_term_coerce(v48)
    let v50 = { v49 } <> { ":" }
    let v51 = erlang_term_coerce(v22)
    let v53 = erlang_term_coerce("client_secret")
    let v54 = erlang_term_coerce(v51)
    let v55 = atom.create(v27)
    let v56 = atom.create(v29)
    let v57 = []
    let v58 = [v54, ..v57]
    let v59 = [v36, ..v58]
    let v60 = [v53, ..v59]
    let v61 = erlang_term_apply(v55, v56, v60)
    let v62 = erlang_term_coerce(v61)
    let v63 = erlang_term_coerce(v62)
    let v64 = { v50 } <> { v63 }
    let v65 = erlang_term_coerce(v64)
    let v67 = atom.create("base64")
    let v69 = atom.create("encode")
    let v70 = []
    let v71 = [v65, ..v70]
    let v72 = erlang_term_apply(v67, v69, v71)
    let v73 = erlang_term_coerce(v72)
    let v74 = { "Basic " } <> { v73 }
    let v75 = v21 == v74
    let v77 =
        case v75 {
            True -> {
                v17 == "/2/oauth2/token"
            }
            False -> False
        }
    case v77 {
        True -> {
            reply_as_703(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, Us115ClientBasic)
        }
        False -> signed_reply_709(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21)
    }
}

pub fn bearer_reply_570(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: String, v16: String, v17: String, v18: String, v19: String, v20: String, v21: String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let v22 = { "Bearer " } <> { v0 }
    let v23 = v21 == v22
    case v23 {
        True -> {
            reply_as_571(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, Us111AppBearer)
        }
        False -> {
            let v41 = { "Bearer " } <> { v1 }
            let v42 = v21 == v41
            case v42 {
                True -> {
                    reply_as_691(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, Us114UserBearer)
                }
                False -> keyed_reply_702(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21)
            }
        }
    }
}

pub fn replied_569(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: String, v16: String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let #(v17, v18, v19, v20, v21) = request_of_450(v16)
    let v23 = header_value_554("authorization", v20)
    bearer_reply_570(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v17, v18, v19, v20, v21, v23)
}

pub fn feed_or_api_449(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: String, v16: String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let #(_v17, v18, v19, v20, _v21) = request_of_450(v16)
    let v22 = v18 == "/timeline"
    case v22 {
        True -> {
            let v23 = v19 == ""
            let v25 =
                case v23 {
                    True -> {
                        v14 != ""
                    }
                    False -> False
                }
            let v26 = "millisecond"
            let v27 = atom.create(v26)
            let v28 = erlang_term_coerce(v27)
            let v29 = "erlang"
            let v30 = atom.create(v29)
            let v31 = "monotonic_time"
            let v32 = atom.create(v31)
            let v33 = []
            let v34 = [v28, ..v33]
            let v35 = erlang_term_apply(v30, v32, v34)
            let v36 = erlang_term_coerce(v35)
            let v38 =
                case v23 {
                    True -> {
                        v14 != ""
                    }
                    False -> False
                }
            let #(v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249, v250) =
                case v38 {
                    True -> #(v14, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                    False -> {
                        let #(v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79) =
                            case v12  {
                                Uh36Nil -> {
                                    let v39 = []
                                    let v40 = erlang_term_coerce(v39)
                                    let v42 = erlang_term_coerce("users")
                                    let v43 = erlang_term_coerce(v40)
                                    let v45 = atom.create("maps")
                                    let v47 = atom.create("get")
                                    let v48 = []
                                    let v49 = [v43, ..v48]
                                    let v50 = [v7, ..v49]
                                    let v51 = [v42, ..v50]
                                    let v52 = erlang_term_apply(v45, v47, v51)
                                    let v53 = erlang_term_coerce(v52)
                                    let v55 = atom.create("lists")
                                    let v57 = atom.create("reverse")
                                    let v58 = []
                                    let v59 = [v53, ..v58]
                                    let v60 = erlang_term_apply(v55, v57, v59)
                                    let v62 = items_from_300(v60, Uh29Nil)
                                    let v64 = method451(v62, v62, Uh36Nil)
                                    #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v64, v13, v14)
                                }
                                _ -> #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                            }
                        let v80 = []
                        let v81 = erlang_term_coerce(v80)
                        let v83 = erlang_term_coerce("users")
                        let v84 = erlang_term_coerce(v81)
                        let v86 = atom.create("maps")
                        let v88 = atom.create("get")
                        let v89 = []
                        let v90 = [v84, ..v89]
                        let v91 = [v72, ..v90]
                        let v92 = [v83, ..v91]
                        let v93 = erlang_term_apply(v86, v88, v92)
                        let v94 = erlang_term_coerce(v93)
                        let v96 = atom.create("lists")
                        let v98 = atom.create("reverse")
                        let v99 = []
                        let v100 = [v94, ..v99]
                        let v101 = erlang_term_apply(v96, v98, v100)
                        let v103 = items_from_300(v101, Uh29Nil)
                        let v105 = method463(v103, Uh3Nil)
                        let v110 =
                            case v23 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2("&", v19)
                                }
                            }
                        let v111 = first_value_464("d", v110)
                        let v112 = v111 == ""
                        let v114 =
                            case v112 {
                                True -> {
                                    ""
                                }
                                False -> v111
                            }
                        let v115 = v114 == ""
                        let v119 =
                            case v115 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2(".", v114)
                                }
                            }
                        let v121 = method469(v119, Uh3Nil)
                        let v126 =
                            case v121  {
                                Uh3Cons(v122, v123) -> v122
                                Uh3Nil -> {
                                    "down"
                                }
                            }
                        let v127 = mix_of_470(v19)
                        let v132 =
                            case v23 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2("&", v19)
                                }
                            }
                        let v133 = first_value_464("f", v132)
                        let v134 = v133 == ""
                        let v136 =
                            case v134 {
                                True -> {
                                    ""
                                }
                                False -> v133
                            }
                        let v137 = v136 == ""
                        let v141 =
                            case v137 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2(".", v136)
                                }
                            }
                        let v143 = method469(v141, Uh3Nil)
                        let v148 =
                            case v23 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2("&", v19)
                                }
                            }
                        let v149 = first_value_464("c", v148)
                        let v150 = v149 == ""
                        let v152 =
                            case v150 {
                                True -> {
                                    ""
                                }
                                False -> v149
                            }
                        let v153 = v152 == ""
                        let v157 =
                            case v153 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2(".", v152)
                                }
                            }
                        let v159 = method469(v157, Uh3Nil)
                        let v161 = method471(v159, Uh13Nil)
                        let v162 = method472(v105, v143)
                        let #(v164, v165) =
                            case v162 {
                                True -> #(v143, v161)
                                False -> {
                                    #(v105, Uh13Nil)
                                }
                            }
                        let v170 =
                            case v23 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2("&", v19)
                                }
                            }
                        let v171 = first_value_464("from", v170)
                        let v172 = v171 == ""
                        let v174 =
                            case v172 {
                                True -> {
                                    ""
                                }
                                False -> v171
                            }
                        let v175 = v174 == ""
                        let v179 =
                            case v175 {
                                True -> Uh3Nil
                                False -> {
                                    split_list_2(".", v174)
                                }
                            }
                        let v181 = method469(v179, Uh3Nil)
                        let v186 =
                            case v181  {
                                Uh3Cons(v182, v183) -> v182
                                Uh3Nil -> {
                                    ""
                                }
                            }
                        let #(v195, v196) =
                            case v165  {
                                Uh13Nil -> {
                                    let v187 = v186 == ""
                                    let v189 =
                                        case v187 {
                                            True -> True
                                            False -> {
                                                v126 == "up"
                                            }
                                        }
                                    case v189 {
                                        True -> #(v164, v165)
                                        False -> {
                                            let v190 = { v186 } <> { "T9" }
                                            let v192 = method473(v190, v77, Uh13Nil)
                                            #(v164, v192)
                                        }
                                    }
                                }
                                _ -> #(v164, v165)
                            }
                        let #(v198, v199) = page_dir_475(v127, v126, v77, v195, v196, 50)
                        let v200 = page_html_499(v127, v105, v126, v199, v198)
                        let v201 = int.to_string(200)
                        let v202 = { "HTTP/1.1 " } <> { v201 }
                        let v203 = { v202 } <> { " " }
                        let v204 = { v203 } <> { "OK" }
                        let v205 = erlang_term_coerce(v200)
                        let v206 = atom.create(v29)
                        let v208 = atom.create("byte_size")
                        let v209 = []
                        let v210 = [v205, ..v209]
                        let v211 = erlang_term_apply(v206, v208, v210)
                        let v212 = erlang_term_coerce(v211)
                        let v213 = int.to_string(v212)
                        let v214 = { "\r\nContent-Length: " } <> { v213 }
                        let v215 = { "\r\nContent-Type: text/html; charset=utf-8" } <> { v214 }
                        let v216 = { v215 } <> { "\r\nConnection: close\r\n\r\n" }
                        let v217 = { v204 } <> { v216 }
                        let v218 = { v217 } <> { v200 }
                        case v23 {
                            True -> #(v218, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v218)
                            False -> #(v218, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79)
                        }
                    }
                }
            let v251 = atom.create(v26)
            let v252 = erlang_term_coerce(v251)
            let v253 = atom.create(v29)
            let v254 = atom.create(v31)
            let v255 = []
            let v256 = [v252, ..v255]
            let v257 = erlang_term_apply(v253, v254, v256)
            let v258 = erlang_term_coerce(v257)
            let v259 = spiral_wrap_signed(v258 - v36, 64)
            let v262 =
                case v25 {
                    True -> {
                        "cached"
                    }
                    False -> {
                        "rendered"
                    }
                }
            let v263 = { "timeline " } <> { v262 }
            let v264 = { v263 } <> { " " }
            let v265 = erlang_term_coerce(v259)
            let v266 = atom.create(v29)
            let v268 = atom.create("integer_to_binary")
            let v269 = []
            let v270 = [v265, ..v269]
            let v271 = erlang_term_apply(v266, v268, v270)
            let v272 = erlang_term_coerce(v271)
            let v273 = { v264 } <> { v272 }
            let v274 = { v273 } <> { "\n" }
            let v275 = erlang_term_coerce(v15)
            let v276 = erlang_term_coerce(v274)
            let v278 = atom.create("append")
            let v279 = erlang_term_coerce(v278)
            let v280 = []
            let v281 = [v279, ..v280]
            let v282 = erlang_term_coerce(v281)
            let v284 = atom.create("file")
            let v286 = atom.create("write_file")
            let v287 = []
            let v288 = [v282, ..v287]
            let v289 = [v276, ..v288]
            let v290 = [v275, ..v289]
            let v291 = erlang_term_apply(v284, v286, v290)
            let v293 = atom.create("ok")
            let v294 = erlang_term_coerce(v293)
            let _v295 = v291 == v294
            #(v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249, v250)
        }
        False -> {
            let v297 = v18 |> string.starts_with("/media/")
            case v297 {
                True -> {
                    let v299 = header_value_554("range", v20)
                    let v300 = spiral_string_length(v18)
                    let v301 = spiral_wrap_signed(v300 - 7, 32)
                    let v302 = spiral_wrap_signed(7 + v301, 32)
                    let v303 = spiral_wrap_signed(v302 - 1, 32)
                    let v304 = spiral_string_slice(v18, 7, v303)
                    let v305 = v304 != ""
                    let v309 =
                        case v305 {
                            True -> {
                                let v307 = v304 |> string.contains("..")
                                v307 == False
                            }
                            False -> False
                        }
                    let v313 =
                        case v309 {
                            True -> {
                                let v311 = v304 |> string.starts_with("/")
                                v311 == False
                            }
                            False -> False
                        }
                    let v317 =
                        case v313 {
                            True -> {
                                let v315 = v304 |> string.starts_with("\\")
                                v315 == False
                            }
                            False -> False
                        }
                    let v321 =
                        case v317 {
                            True -> {
                                let v319 = v304 |> string.contains(":")
                                v319 == False
                            }
                            False -> False
                        }
                    let v343 =
                        case v321 {
                            True -> cas_or_local_556(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v304, v299)
                            False -> {
                                let v323 = int.to_string(404)
                                let v324 = { "HTTP/1.1 " } <> { v323 }
                                let v325 = { v324 } <> { " " }
                                let v326 = { v325 } <> { "Not Found" }
                                let v328 = erlang_term_coerce("not found")
                                let v330 = atom.create("erlang")
                                let v332 = atom.create("byte_size")
                                let v333 = []
                                let v334 = [v328, ..v333]
                                let v335 = erlang_term_apply(v330, v332, v334)
                                let v336 = erlang_term_coerce(v335)
                                let v337 = int.to_string(v336)
                                let v338 = { "\r\nContent-Length: " } <> { v337 }
                                let v339 = { "\r\nContent-Type: text/plain; charset=utf-8" } <> { v338 }
                                let v340 = { v339 } <> { "\r\nConnection: close\r\n\r\n" }
                                let v341 = { v326 } <> { v340 }
                                let v342 = { v341 } <> { "not found" }
                                v342
                            }
                        }
                    #(v343, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                }
                False -> replied_569(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16)
            }
        }
    }
}

pub fn closure145(capt: #(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String, String)) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    fn (v16) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15) = capt
        feed_or_api_449(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16)
    }
}

pub fn closure144(capt: #(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    fn (v15) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14) = capt
        closure145(#(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15))
    }
}

pub fn closure143(capt: Nil) -> fn(#(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    fn (dom) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14) = dom
        closure144(#(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
    }
}

pub fn method728(v0: String, v1: Uh29, v2: Uh38) -> Uh38 {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = method728(v0, v4, v2)
            let v6 = erlang_term_coerce(v0)
            let v8 = atom.create("filename")
            let v10 = atom.create("dirname")
            let v11 = []
            let v12 = [v6, ..v11]
            let v13 = erlang_term_apply(v8, v10, v12)
            let v15 = atom.create("unicode")
            let v17 = atom.create("characters_to_binary")
            let v18 = []
            let v19 = [v13, ..v18]
            let v20 = erlang_term_apply(v15, v17, v19)
            let v21 = erlang_term_coerce(v20)
            let v22 = { v21 } <> { "/" }
            let v23 = erlang_term_coerce(v3)
            let v24 = { v22 } <> { v23 }
            let v25 = { v24 } <> { ".etf" }
            let v26 = erlang_term_coerce(v25)
            let v27 = "filelib"
            let v28 = atom.create(v27)
            let v29 = "last_modified"
            let v30 = atom.create(v29)
            let v31 = []
            let v32 = [v26, ..v31]
            let v33 = erlang_term_apply(v28, v30, v32)
            let v34 = erlang_term_coerce(v24)
            let v35 = atom.create(v27)
            let v36 = atom.create(v29)
            let v37 = []
            let v38 = [v34, ..v37]
            let v39 = erlang_term_apply(v35, v36, v38)
            let v40 = "erlang"
            let v41 = atom.create(v40)
            let v43 = atom.create(">")
            let v44 = []
            let v45 = [v39, ..v44]
            let v46 = [v33, ..v45]
            let v47 = erlang_term_apply(v41, v43, v46)
            let v48 = erlang_term_coerce(v47)
            let v167 =
                case v48 {
                    True -> {
                        let v49 = erlang_term_coerce(v25)
                        let v50 = "file"
                        let v51 = atom.create(v50)
                        let v53 = atom.create("read_file")
                        let v54 = []
                        let v55 = [v49, ..v54]
                        let v56 = erlang_term_apply(v51, v53, v55)
                        let v57 = erlang_term_coerce(1)
                        let v58 = atom.create(v40)
                        let v59 = "element"
                        let v60 = atom.create(v59)
                        let v61 = []
                        let v62 = [v56, ..v61]
                        let v63 = [v57, ..v62]
                        let v64 = erlang_term_apply(v58, v60, v63)
                        let v66 = atom.create("ok")
                        let v67 = erlang_term_coerce(v66)
                        let v68 = v64 == v67
                        let v84 =
                            case v68 {
                                True -> {
                                    let v69 = erlang_term_coerce(2)
                                    let v70 = atom.create(v40)
                                    let v71 = atom.create(v59)
                                    let v72 = []
                                    let v73 = [v56, ..v72]
                                    let v74 = [v69, ..v73]
                                    let v75 = erlang_term_apply(v70, v71, v74)
                                    let v76 = atom.create(v40)
                                    let v78 = atom.create("binary_to_term")
                                    let v79 = []
                                    let v80 = [v75, ..v79]
                                    let v81 = erlang_term_apply(v76, v78, v80)
                                    Us110Some(v81)
                                }
                                False -> Us110None
                            }
                        case v84  {
                            Us110None -> {
                                let v86 = spiral_fs_read_file(v24)
                                let v87 = method369()
                                let v88 = method370()
                                let v89 = case v86 { Ok(x) -> v87(x) Error(x) -> v88(x) }
                                let v102 =
                                    case v89  {
                                        Us80Error(v99) -> panic as "file_system.read_all_text: file:read_file failed"
                                        Us80Ok(v90) -> {
                                            let v91 = bit_array.to_string(v90)
                                            let v92 = method257()
                                            let v93 = method258()
                                            let v94 = case v91 { Ok(x) -> v92(x) Error(x) -> v93(x) }
                                            case v94  {
                                                Us56Error -> panic as "file_system.read_all_text: the file is not UTF-8"
                                                Us56Ok(v95) -> v95
                                            }
                                        }
                                    }
                                let v103 = erlang_term_coerce(v102)
                                let v105 = atom.create("json")
                                let v107 = atom.create("decode")
                                let v108 = []
                                let v109 = [v103, ..v108]
                                let v110 = erlang_term_apply(v105, v107, v109)
                                let v111 = erlang_term_coerce(v25)
                                let v112 = atom.create(v40)
                                let v114 = atom.create("term_to_binary")
                                let v115 = []
                                let v116 = [v110, ..v115]
                                let v117 = erlang_term_apply(v112, v114, v116)
                                let v118 = atom.create(v50)
                                let v120 = atom.create("write_file")
                                let v121 = []
                                let v122 = [v117, ..v121]
                                let v123 = [v111, ..v122]
                                let _v124 = erlang_term_apply(v118, v120, v123)
                                v110
                            }
                            Us110Some(v85) -> v85
                        }
                    }
                    False -> {
                        let v127 = spiral_fs_read_file(v24)
                        let v128 = method369()
                        let v129 = method370()
                        let v130 = case v127 { Ok(x) -> v128(x) Error(x) -> v129(x) }
                        let v143 =
                            case v130  {
                                Us80Error(v140) -> panic as "file_system.read_all_text: file:read_file failed"
                                Us80Ok(v131) -> {
                                    let v132 = bit_array.to_string(v131)
                                    let v133 = method257()
                                    let v134 = method258()
                                    let v135 = case v132 { Ok(x) -> v133(x) Error(x) -> v134(x) }
                                    case v135  {
                                        Us56Error -> panic as "file_system.read_all_text: the file is not UTF-8"
                                        Us56Ok(v136) -> v136
                                    }
                                }
                            }
                        let v144 = erlang_term_coerce(v143)
                        let v146 = atom.create("json")
                        let v148 = atom.create("decode")
                        let v149 = []
                        let v150 = [v144, ..v149]
                        let v151 = erlang_term_apply(v146, v148, v150)
                        let v152 = erlang_term_coerce(v25)
                        let v153 = atom.create(v40)
                        let v155 = atom.create("term_to_binary")
                        let v156 = []
                        let v157 = [v151, ..v156]
                        let v158 = erlang_term_apply(v153, v155, v157)
                        let v160 = atom.create("file")
                        let v162 = atom.create("write_file")
                        let v163 = []
                        let v164 = [v158, ..v163]
                        let v165 = [v152, ..v164]
                        let _v166 = erlang_term_apply(v160, v162, v165)
                        v151
                    }
                }
            let v168 = []
            let v169 = erlang_term_coerce(v168)
            let v171 = erlang_term_coerce("users")
            let v172 = erlang_term_coerce(v169)
            let v174 = atom.create("maps")
            let v176 = atom.create("get")
            let v177 = []
            let v178 = [v172, ..v177]
            let v179 = [v167, ..v178]
            let v180 = [v171, ..v179]
            let v181 = erlang_term_apply(v174, v176, v180)
            let v182 = erlang_term_coerce(v181)
            let v184 = atom.create("lists")
            let v186 = atom.create("reverse")
            let v187 = []
            let v188 = [v182, ..v187]
            let v189 = erlang_term_apply(v184, v186, v188)
            let v191 = items_from_300(v189, Uh29Nil)
            Uh38Cons(v191, v5)
        }
        Uh29Nil -> v2
    }
}

pub fn included_users_727(v0: String, v1: Dynamic) -> Uh29 {
    let v2 = []
    let v3 = erlang_term_coerce(v2)
    let v5 = erlang_term_coerce("include")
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
    let v17 = "lists"
    let v18 = atom.create(v17)
    let v19 = "reverse"
    let v20 = atom.create(v19)
    let v21 = []
    let v22 = [v16, ..v21]
    let v23 = erlang_term_apply(v18, v20, v22)
    let v25 = items_from_300(v23, Uh29Nil)
    let v27 = method728(v0, v25, Uh38Nil)
    let v28 = []
    let v29 = erlang_term_coerce(v28)
    let v31 = erlang_term_coerce("users")
    let v32 = erlang_term_coerce(v29)
    let v33 = atom.create(v7)
    let v34 = atom.create(v9)
    let v35 = []
    let v36 = [v32, ..v35]
    let v37 = [v1, ..v36]
    let v38 = [v31, ..v37]
    let v39 = erlang_term_apply(v33, v34, v38)
    let v40 = erlang_term_coerce(v39)
    let v41 = atom.create(v17)
    let v42 = atom.create(v19)
    let v43 = []
    let v44 = [v40, ..v43]
    let v45 = erlang_term_apply(v41, v42, v44)
    let v47 = items_from_300(v45, Uh29Nil)
    let v49 = method627(v27, Uh29Nil)
    method461(v47, v49)
}

pub fn method730(v0: Uh29, v1: Uh3) -> Uh3 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method730(v3, v1)
            let v6 = erlang_term_coerce("")
            let v8 = erlang_term_coerce("created_at")
            let v9 = erlang_term_coerce(v6)
            let v11 = atom.create("maps")
            let v13 = atom.create("get")
            let v14 = []
            let v15 = [v9, ..v14]
            let v16 = [v2, ..v15]
            let v17 = [v8, ..v16]
            let v18 = erlang_term_apply(v11, v13, v17)
            let v19 = erlang_term_coerce(v18)
            let v20 = erlang_term_coerce(v19)
            let v21 = spiral_string_slice(v20, 0, 18)
            Uh3Cons(v21, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn method731(v0: Uh3, v1: String) -> String {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = erlang_term_coerce(v1)
            let v5 = erlang_term_coerce(v2)
            let v7 = atom.create("erlang")
            let v9 = atom.create(">=")
            let v10 = []
            let v11 = [v5, ..v10]
            let v12 = [v4, ..v11]
            let v13 = erlang_term_apply(v7, v9, v12)
            let v14 = erlang_term_coerce(v13)
            let v15 =
                case v14 {
                    True -> v1
                    False -> v2
                }
            method731(v3, v15)
        }
        Uh3Nil -> v1
    }
}

pub fn method733(v0: Dynamic, v1: Uh29, v2: dict.Dict(String, Dynamic)) -> dict.Dict(String, Dynamic) {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = ""
            let v6 = erlang_term_coerce(v5)
            let v7 = "id"
            let v8 = erlang_term_coerce(v7)
            let v9 = erlang_term_coerce(v6)
            let v10 = "maps"
            let v11 = atom.create(v10)
            let v12 = "get"
            let v13 = atom.create(v12)
            let v14 = []
            let v15 = [v9, ..v14]
            let v16 = [v3, ..v15]
            let v17 = [v8, ..v16]
            let v18 = erlang_term_apply(v11, v13, v17)
            let v19 = erlang_term_coerce(v18)
            let v20 = "erlang"
            let v21 = atom.create(v20)
            let v23 = atom.create("is_binary")
            let v24 = []
            let v25 = [v19, ..v24]
            let v26 = erlang_term_apply(v21, v23, v25)
            let v27 = erlang_term_coerce(v26)
            let v36 =
                case v27 {
                    True -> {
                        erlang_term_coerce(v19)
                    }
                    False -> {
                        let v29 = atom.create(v20)
                        let v31 = atom.create("integer_to_binary")
                        let v32 = []
                        let v33 = [v19, ..v32]
                        let v34 = erlang_term_apply(v29, v31, v33)
                        erlang_term_coerce(v34)
                    }
                }
            let v37 = erlang_term_coerce(v5)
            let v38 = erlang_term_coerce(v7)
            let v39 = erlang_term_coerce(v37)
            let v40 = atom.create(v10)
            let v41 = atom.create(v12)
            let v42 = []
            let v43 = [v39, ..v42]
            let v44 = [v0, ..v43]
            let v45 = [v38, ..v44]
            let v46 = erlang_term_apply(v40, v41, v45)
            let v47 = erlang_term_coerce(v46)
            let v49 = erlang_term_coerce("author_id")
            let v50 = erlang_term_coerce(v47)
            let v51 = atom.create(v10)
            let v53 = atom.create("put")
            let v54 = []
            let v55 = [v3, ..v54]
            let v56 = [v50, ..v55]
            let v57 = [v49, ..v56]
            let v58 = erlang_term_apply(v51, v53, v57)
            let v59 = dict.insert(v2, v36, v58)
            method733(v0, v4, v59)
        }
        Uh29Nil -> v2
    }
}

pub fn with_posts_732(v0: Dynamic, v1: dict.Dict(String, Dynamic)) -> dict.Dict(String, Dynamic) {
    let v2 = []
    let v3 = erlang_term_coerce(v2)
    let v5 = erlang_term_coerce("posts")
    let v6 = erlang_term_coerce(v3)
    let v8 = atom.create("maps")
    let v10 = atom.create("get")
    let v11 = []
    let v12 = [v6, ..v11]
    let v13 = [v0, ..v12]
    let v14 = [v5, ..v13]
    let v15 = erlang_term_apply(v8, v10, v14)
    let v16 = erlang_term_coerce(v15)
    let v18 = atom.create("lists")
    let v20 = atom.create("reverse")
    let v21 = []
    let v22 = [v16, ..v21]
    let v23 = erlang_term_apply(v18, v20, v22)
    let v25 = items_from_300(v23, Uh29Nil)
    method733(v0, v25, v1)
}

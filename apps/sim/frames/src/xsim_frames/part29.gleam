import gleam/bit_array
import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh29, type Uh37, type Uh36, type Us112, type Us113, Uh29Cons, Uh29Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Us109None, Us109Some, Us110None, Us110Some, Us112Elsewhere, Us112Following, Us112Lookup, Us112SearchAll, Us112SearchRecent, Us112Single, Us112Timeline, Us112UsersBy, Us112UsersByIds, Us113Error, Us113Ok, Us2None, Us2Some, Us3None, Us3Some}
import xsim_frames/part1.{closure1, count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, method4, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{method299}
import xsim_frames/part28.{cas_redirect_568, cas_table_557, cas_url_567}

pub fn cas_or_local_556(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), _v3: dict.Dict(String, Dynamic), _v4: Int, _v5: dict.Dict(String, Dynamic), _v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, v13: String, _v14: String, v15: String, v16: String) -> String {
    let v17 = { v13 } <> { "-cas.tsv" }
    let v18 = cas_table_557(v17)
    let v19 = cas_url_567(v18, v15)
    let v20 = v19 != ""
    case v20 {
        True -> cas_redirect_568(v19)
        False -> {
            let v22 = v15 == ""
            let v26 =
                case v22 {
                    True -> Uh3Nil
                    False -> {
                        split_list_2(".", v15)
                    }
                }
            let v28 = method4(v26, Uh3Nil)
            let v34 =
                case v28  {
                    Uh3Cons(v29, v30) -> {
                        v29 |> string.lowercase
                    }
                    Uh3Nil -> {
                        ""
                    }
                }
            let v35 = v34 == "jpg"
            let v37 =
                case v35 {
                    True -> True
                    False -> {
                        v34 == "jpeg"
                    }
                }
            let v58 =
                case v37 {
                    True -> {
                        "image/jpeg"
                    }
                    False -> {
                        let v39 = v34 == "png"
                        case v39 {
                            True -> {
                                "image/png"
                            }
                            False -> {
                                let v41 = v34 == "gif"
                                case v41 {
                                    True -> {
                                        "image/gif"
                                    }
                                    False -> {
                                        let v43 = v34 == "webp"
                                        case v43 {
                                            True -> {
                                                "image/webp"
                                            }
                                            False -> {
                                                let v45 = v34 == "mp4"
                                                case v45 {
                                                    True -> {
                                                        "video/mp4"
                                                    }
                                                    False -> {
                                                        let v47 = v34 == "webm"
                                                        case v47 {
                                                            True -> {
                                                                "video/webm"
                                                            }
                                                            False -> {
                                                                let v49 = v34 == "woff2"
                                                                case v49 {
                                                                    True -> {
                                                                        "font/woff2"
                                                                    }
                                                                    False -> {
                                                                        "application/octet-stream"
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            let v59 = { v13 } <> { "/" }
            let v60 = { v59 } <> { v15 }
            let v61 = erlang_term_coerce(v60)
            let v62 = "unicode"
            let v63 = atom.create(v62)
            let v64 = "characters_to_list"
            let v65 = atom.create(v64)
            let v66 = []
            let v67 = [v61, ..v66]
            let v68 = erlang_term_apply(v63, v65, v67)
            let v70 = atom.create("filelib")
            let v72 = atom.create("file_size")
            let v73 = []
            let v74 = [v68, ..v73]
            let v75 = erlang_term_apply(v70, v72, v74)
            let v76 = "erlang"
            let v77 = atom.create(v76)
            let v79 = atom.create("is_binary")
            let v80 = []
            let v81 = [v75, ..v80]
            let v82 = erlang_term_apply(v77, v79, v81)
            let v83 = erlang_term_coerce(v82)
            let v92 =
                case v83 {
                    True -> {
                        erlang_term_coerce(v75)
                    }
                    False -> {
                        let v85 = atom.create(v76)
                        let v87 = atom.create("integer_to_binary")
                        let v88 = []
                        let v89 = [v75, ..v88]
                        let v90 = erlang_term_apply(v85, v87, v89)
                        erlang_term_coerce(v90)
                    }
                }
            let v93 = count_of_text_10(v92)
            let v96 =
                case v93  {
                    Us3None -> 0
                    Us3Some(v94) -> v94
                }
            let v97 = v96 <= 0
            case v97 {
                True -> {
                    let v98 = int.to_string(404)
                    let v99 = { "HTTP/1.1 " } <> { v98 }
                    let v100 = { v99 } <> { " " }
                    let v101 = { v100 } <> { "Not Found" }
                    let v103 = erlang_term_coerce("not found")
                    let v104 = atom.create(v76)
                    let v106 = atom.create("byte_size")
                    let v107 = []
                    let v108 = [v103, ..v107]
                    let v109 = erlang_term_apply(v104, v106, v108)
                    let v110 = erlang_term_coerce(v109)
                    let v111 = int.to_string(v110)
                    let v112 = { "\r\nContent-Length: " } <> { v111 }
                    let v113 = { "\r\nContent-Type: text/plain; charset=utf-8" } <> { v112 }
                    let v114 = { v113 } <> { "\r\nConnection: close\r\n\r\n" }
                    let v115 = { v101 } <> { v114 }
                    let v116 = { v115 } <> { "not found" }
                    v116
                }
                False -> {
                    let v117 = v16 == ""
                    let v192 =
                        case v117 {
                            True -> Us109None
                            False -> {
                                let v120 = v16 |> string.starts_with("bytes=")
                                let v121 = v120 == False
                                case v121 {
                                    True -> Us109None
                                    False -> {
                                        let v123 = spiral_string_length(v16)
                                        let v124 = spiral_wrap_signed(v123 - 6, 32)
                                        let v125 = spiral_wrap_signed(6 + v124, 32)
                                        let v126 = spiral_wrap_signed(v125 - 1, 32)
                                        let v127 = spiral_string_slice(v16, 6, v126)
                                        let v129 = v127 |> string.contains(",")
                                        case v129 {
                                            True -> Us109None
                                            False -> {
                                                let v131 = v127 == ""
                                                let v135 =
                                                    case v131 {
                                                        True -> Uh3Nil
                                                        False -> {
                                                            split_list_2("-", v127)
                                                        }
                                                    }
                                                case v135  {
                                                    Uh3Cons(v136, v137) -> {
                                                        case v137  {
                                                            Uh3Cons(v138, v139) -> {
                                                                case v139  {
                                                                    Uh3Nil -> {
                                                                        let v140 = v136 == ""
                                                                        let v142 =
                                                                            case v140 {
                                                                                True -> {
                                                                                    v138 == ""
                                                                                }
                                                                                False -> False
                                                                            }
                                                                        case v142 {
                                                                            True -> Us109None
                                                                            False -> {
                                                                                case v140 {
                                                                                    True -> {
                                                                                        let v144 = count_of_text_10(v138)
                                                                                        case v144  {
                                                                                            Us3None -> Us109None
                                                                                            Us3Some(v145) -> {
                                                                                                let v146 = spiral_wrap_signed(v96 - v145, 32)
                                                                                                let v147 = v146 < 0
                                                                                                let v148 =
                                                                                                    case v147 {
                                                                                                        True -> 0
                                                                                                        False -> v146
                                                                                                    }
                                                                                                let v149 = spiral_wrap_signed(v96 - 1, 32)
                                                                                                Us109Some(v148, v149)
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                    False -> {
                                                                                        let v154 = v138 == ""
                                                                                        case v154 {
                                                                                            True -> {
                                                                                                let v155 = count_of_text_10(v136)
                                                                                                case v155  {
                                                                                                    Us3None -> Us109None
                                                                                                    Us3Some(v156) -> {
                                                                                                        let v157 = v156 < v96
                                                                                                        case v157 {
                                                                                                            True -> {
                                                                                                                let v158 = spiral_wrap_signed(v96 - 1, 32)
                                                                                                                Us109Some(v156, v158)
                                                                                                            }
                                                                                                            False -> Us109None
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                            False -> {
                                                                                                let v165 = count_of_text_10(v136)
                                                                                                case v165  {
                                                                                                    Us3None -> Us109None
                                                                                                    Us3Some(v167) -> {
                                                                                                        let v168 = count_of_text_10(v138)
                                                                                                        case v168  {
                                                                                                            Us3None -> Us109None
                                                                                                            Us3Some(v169) -> {
                                                                                                                let v170 = v167 <= v169
                                                                                                                let v172 =
                                                                                                                    case v170 {
                                                                                                                        True -> {
                                                                                                                            v169 < v96
                                                                                                                        }
                                                                                                                        False -> False
                                                                                                                    }
                                                                                                                case v172 {
                                                                                                                    True -> Us109Some(v167, v169)
                                                                                                                    False -> Us109None
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    _ -> Us109None
                                                                }
                                                            }
                                                            _ -> Us109None
                                                        }
                                                    }
                                                    _ -> Us109None
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    case v192  {
                        Us109None -> {
                            let v193 = erlang_term_coerce(v60)
                            let v194 = atom.create(v62)
                            let v195 = atom.create(v64)
                            let v196 = []
                            let v197 = [v193, ..v196]
                            let v198 = erlang_term_apply(v194, v195, v197)
                            let v200 = atom.create("file")
                            let v202 = atom.create("read_file")
                            let v203 = []
                            let v204 = [v198, ..v203]
                            let v205 = erlang_term_apply(v200, v202, v204)
                            let v206 = erlang_term_coerce(1)
                            let v207 = atom.create(v76)
                            let v208 = "element"
                            let v209 = atom.create(v208)
                            let v210 = []
                            let v211 = [v205, ..v210]
                            let v212 = [v206, ..v211]
                            let v213 = erlang_term_apply(v207, v209, v212)
                            let v215 = atom.create("ok")
                            let v216 = erlang_term_coerce(v215)
                            let v217 = v213 == v216
                            let v228 =
                                case v217 {
                                    True -> {
                                        let v218 = erlang_term_coerce(2)
                                        let v219 = atom.create(v76)
                                        let v220 = atom.create(v208)
                                        let v221 = []
                                        let v222 = [v205, ..v221]
                                        let v223 = [v218, ..v222]
                                        let v224 = erlang_term_apply(v219, v220, v223)
                                        let v225 = erlang_term_coerce(v224)
                                        Us2Some(v225)
                                    }
                                    False -> Us2None
                                }
                            case v228  {
                                Us2None -> {
                                    let v250 = int.to_string(404)
                                    let v251 = { "HTTP/1.1 " } <> { v250 }
                                    let v252 = { v251 } <> { " " }
                                    let v253 = { v252 } <> { "Not Found" }
                                    let v255 = erlang_term_coerce("not found")
                                    let v256 = atom.create(v76)
                                    let v258 = atom.create("byte_size")
                                    let v259 = []
                                    let v260 = [v255, ..v259]
                                    let v261 = erlang_term_apply(v256, v258, v260)
                                    let v262 = erlang_term_coerce(v261)
                                    let v263 = int.to_string(v262)
                                    let v264 = { "\r\nContent-Length: " } <> { v263 }
                                    let v265 = { "\r\nContent-Type: text/plain; charset=utf-8" } <> { v264 }
                                    let v266 = { v265 } <> { "\r\nConnection: close\r\n\r\n" }
                                    let v267 = { v253 } <> { v266 }
                                    let v268 = { v267 } <> { "not found" }
                                    v268
                                }
                                Us2Some(v229) -> {
                                    let v230 = int.to_string(200)
                                    let v231 = { "HTTP/1.1 " } <> { v230 }
                                    let v232 = { v231 } <> { " " }
                                    let v233 = { v232 } <> { "OK" }
                                    let v234 = { "\r\nContent-Type: " } <> { v58 }
                                    let v235 = { v234 } <> { "\r\nContent-Length: " }
                                    let v236 = erlang_term_coerce(v229)
                                    let v237 = atom.create(v76)
                                    let v239 = atom.create("byte_size")
                                    let v240 = []
                                    let v241 = [v236, ..v240]
                                    let v242 = erlang_term_apply(v237, v239, v241)
                                    let v243 = erlang_term_coerce(v242)
                                    let v244 = int.to_string(v243)
                                    let v245 = { v235 } <> { v244 }
                                    let v246 = { v245 } <> { "\r\nAccept-Ranges: bytes" }
                                    let v247 = { v246 } <> { "\r\nConnection: close\r\n\r\n" }
                                    let v248 = { v233 } <> { v247 }
                                    let v249 = { v248 } <> { v229 }
                                    v249
                                }
                            }
                        }
                        Us109Some(v271, v272) -> {
                            let v273 = spiral_wrap_signed(v272 - v271, 32)
                            let v274 = spiral_wrap_signed(v273 + 1, 32)
                            let v275 = erlang_term_coerce(v60)
                            let v276 = atom.create(v62)
                            let v277 = atom.create(v64)
                            let v278 = []
                            let v279 = [v275, ..v278]
                            let v280 = erlang_term_apply(v276, v277, v279)
                            let v282 = atom.create("read")
                            let v283 = erlang_term_coerce(v282)
                            let v285 = atom.create("binary")
                            let v286 = erlang_term_coerce(v285)
                            let v288 = atom.create("raw")
                            let v289 = erlang_term_coerce(v288)
                            let v290 = []
                            let v291 = [v289, ..v290]
                            let v292 = [v286, ..v291]
                            let v293 = [v283, ..v292]
                            let v294 = erlang_term_coerce(v293)
                            let v295 = "file"
                            let v296 = atom.create(v295)
                            let v298 = atom.create("open")
                            let v299 = []
                            let v300 = [v294, ..v299]
                            let v301 = [v280, ..v300]
                            let v302 = erlang_term_apply(v296, v298, v301)
                            let v303 = erlang_term_coerce(1)
                            let v304 = atom.create(v76)
                            let v305 = "element"
                            let v306 = atom.create(v305)
                            let v307 = []
                            let v308 = [v302, ..v307]
                            let v309 = [v303, ..v308]
                            let v310 = erlang_term_apply(v304, v306, v309)
                            let v311 = "ok"
                            let v312 = atom.create(v311)
                            let v313 = erlang_term_coerce(v312)
                            let v314 = v310 == v313
                            let v324 =
                                case v314 {
                                    True -> {
                                        let v315 = erlang_term_coerce(2)
                                        let v316 = atom.create(v76)
                                        let v317 = atom.create(v305)
                                        let v318 = []
                                        let v319 = [v302, ..v318]
                                        let v320 = [v315, ..v319]
                                        let v321 = erlang_term_apply(v316, v317, v320)
                                        Us110Some(v321)
                                    }
                                    False -> Us110None
                                }
                            let v365 =
                                case v324  {
                                    Us110None -> Us2None
                                    Us110Some(v325) -> {
                                        let v326 = erlang_term_coerce(v271)
                                        let v327 = erlang_term_coerce(v274)
                                        let v328 = atom.create(v295)
                                        let v330 = atom.create("pread")
                                        let v331 = []
                                        let v332 = [v327, ..v331]
                                        let v333 = [v326, ..v332]
                                        let v334 = [v325, ..v333]
                                        let v335 = erlang_term_apply(v328, v330, v334)
                                        let v336 = atom.create(v295)
                                        let v338 = atom.create("close")
                                        let v339 = []
                                        let v340 = [v325, ..v339]
                                        let _v341 = erlang_term_apply(v336, v338, v340)
                                        let v342 = erlang_term_coerce(1)
                                        let v343 = atom.create(v76)
                                        let v344 = atom.create(v305)
                                        let v345 = []
                                        let v346 = [v335, ..v345]
                                        let v347 = [v342, ..v346]
                                        let v348 = erlang_term_apply(v343, v344, v347)
                                        let v349 = atom.create(v311)
                                        let v350 = erlang_term_coerce(v349)
                                        let v351 = v348 == v350
                                        case v351 {
                                            True -> {
                                                let v352 = erlang_term_coerce(2)
                                                let v353 = atom.create(v76)
                                                let v354 = atom.create(v305)
                                                let v355 = []
                                                let v356 = [v335, ..v355]
                                                let v357 = [v352, ..v356]
                                                let v358 = erlang_term_apply(v353, v354, v357)
                                                let v359 = erlang_term_coerce(v358)
                                                Us2Some(v359)
                                            }
                                            False -> Us2None
                                        }
                                    }
                                }
                            case v365  {
                                Us2None -> {
                                    let v395 = int.to_string(404)
                                    let v396 = { "HTTP/1.1 " } <> { v395 }
                                    let v397 = { v396 } <> { " " }
                                    let v398 = { v397 } <> { "Not Found" }
                                    let v400 = erlang_term_coerce("not found")
                                    let v401 = atom.create(v76)
                                    let v403 = atom.create("byte_size")
                                    let v404 = []
                                    let v405 = [v400, ..v404]
                                    let v406 = erlang_term_apply(v401, v403, v405)
                                    let v407 = erlang_term_coerce(v406)
                                    let v408 = int.to_string(v407)
                                    let v409 = { "\r\nContent-Length: " } <> { v408 }
                                    let v410 = { "\r\nContent-Type: text/plain; charset=utf-8" } <> { v409 }
                                    let v411 = { v410 } <> { "\r\nConnection: close\r\n\r\n" }
                                    let v412 = { v398 } <> { v411 }
                                    let v413 = { v412 } <> { "not found" }
                                    v413
                                }
                                Us2Some(v366) -> {
                                    let v367 = int.to_string(v271)
                                    let v368 = { "\r\nAccept-Ranges: bytes\r\nContent-Range: bytes " } <> { v367 }
                                    let v369 = { v368 } <> { "-" }
                                    let v370 = int.to_string(v272)
                                    let v371 = { v369 } <> { v370 }
                                    let v372 = { v371 } <> { "/" }
                                    let v373 = int.to_string(v96)
                                    let v374 = { v372 } <> { v373 }
                                    let v375 = int.to_string(206)
                                    let v376 = { "HTTP/1.1 " } <> { v375 }
                                    let v377 = { v376 } <> { " " }
                                    let v378 = { v377 } <> { "Status" }
                                    let v379 = { "\r\nContent-Type: " } <> { v58 }
                                    let v380 = { v379 } <> { "\r\nContent-Length: " }
                                    let v381 = erlang_term_coerce(v366)
                                    let v382 = atom.create(v76)
                                    let v384 = atom.create("byte_size")
                                    let v385 = []
                                    let v386 = [v381, ..v385]
                                    let v387 = erlang_term_apply(v382, v384, v386)
                                    let v388 = erlang_term_coerce(v387)
                                    let v389 = int.to_string(v388)
                                    let v390 = { v380 } <> { v389 }
                                    let v391 = { v390 } <> { v374 }
                                    let v392 = { v391 } <> { "\r\nConnection: close\r\n\r\n" }
                                    let v393 = { v378 } <> { v392 }
                                    let v394 = { v393 } <> { v366 }
                                    v394
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

pub fn method574(v0: Uh37, v1: Uh37) -> Uh37 {
    case v0  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = method574(v4, v1)
            Uh37Cons(v2, v3, v5)
        }
        Uh37Nil -> v1
    }
}

pub fn method575(v0: Uh37, v1: Uh29) -> Uh29 {
    case v0  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = method575(v4, v1)
            let v6 = atom.create(v2)
            let v7 = erlang_term_coerce(v6)
            let v8 = []
            let v9 = [v3, ..v8]
            let v10 = [v7, ..v9]
            let v11 = erlang_term_tuple(v10)
            Uh29Cons(v11, v5)
        }
        Uh37Nil -> v1
    }
}

pub fn log_row_573(v0: String, v1: String, v2: String, _v3: String, v4: String, v5: String) -> Dynamic {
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
    let v52 = method574(v39, Uh37Nil)
    let v54 = method575(v52, Uh29Nil)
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

pub fn logged_572(v0: String, v1: String, v2: String, v3: String, v4: String, v5: String, v6: String) -> Nil {
    let v7 = log_row_573(v1, v2, v3, v4, v5, v6)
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

pub fn method579() -> fn(Dynamic) -> Us113 {
    ok_c153(Nil)
}

pub fn error_c154(capt: Nil) -> fn(Nil) -> Us113 {
    fn (dom) {
        Us113Error
    }
}

pub fn method580() -> fn(Nil) -> Us113 {
    error_c154(Nil)
}

pub fn route_of_578(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), _v4: Int, _v5: dict.Dict(String, Dynamic), _v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, _v13: String, _v14: String, v15: String) -> Us112 {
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
                                                                                                    let v41 = method579()
                                                                                                    let v42 = method580()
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
                                                                                                            let v56 = method579()
                                                                                                            let v57 = method580()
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
                                                                                                    let v84 = method579()
                                                                                                    let v85 = method580()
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
                                                                                                            let v99 = method579()
                                                                                                            let v100 = method580()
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

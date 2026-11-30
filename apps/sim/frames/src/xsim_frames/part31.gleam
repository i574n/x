import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import xsim_frames/types.{type Uh3, type Us2, type Uh29, type Uh36, Uh29Cons, Uh29Nil, Uh3Cons, Uh3Nil, Uh53Cons, Uh53Nil, Us2None, Us2Some}
import xsim_frames/part1.{erlang_term_apply, erlang_term_coerce, erlang_term_tuple, spiral_string_slice}
import xsim_frames/part11.{items_from_300}

pub fn timeline_fault_594(v0: Dynamic) -> Us2 {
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

pub fn method597(v0: Uh3, v1: Uh3) -> Uh3 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method597(v3, v1)
            let v5 = v2 != ""
            case v5 {
                True -> Uh3Cons(v2, v4)
                False -> v4
            }
        }
        Uh3Nil -> v1
    }
}

pub fn method598(v0: String, v1: String, v2: dict.Dict(String, Dynamic), v3: dict.Dict(String, Dynamic), v4: Int, v5: dict.Dict(String, Dynamic), v6: String, v7: Dynamic, v8: Uh3, v9: Dynamic, v10: dict.Dict(String, Nil), v11: Int, v12: Uh36, v13: String, v14: String, v15: Uh29, v16: Uh29) -> Uh29 {
    case v15  {
        Uh29Cons(v17, v18) -> {
            let v19 = method598(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v18, v16)
            let v20 = ""
            let v21 = erlang_term_coerce(v20)
            let v23 = erlang_term_coerce("id")
            let v24 = erlang_term_coerce(v21)
            let v25 = "maps"
            let v26 = atom.create(v25)
            let v27 = "get"
            let v28 = atom.create(v27)
            let v29 = []
            let v30 = [v24, ..v29]
            let v31 = [v17, ..v30]
            let v32 = [v23, ..v31]
            let v33 = erlang_term_apply(v26, v28, v32)
            let v34 = erlang_term_coerce(v33)
            let v35 = "erlang"
            let v36 = atom.create(v35)
            let v38 = atom.create("is_binary")
            let v39 = []
            let v40 = [v34, ..v39]
            let v41 = erlang_term_apply(v36, v38, v40)
            let v42 = erlang_term_coerce(v41)
            let v51 =
                case v42 {
                    True -> {
                        erlang_term_coerce(v34)
                    }
                    False -> {
                        let v44 = atom.create(v35)
                        let v46 = atom.create("integer_to_binary")
                        let v47 = []
                        let v48 = [v34, ..v47]
                        let v49 = erlang_term_apply(v44, v46, v48)
                        erlang_term_coerce(v49)
                    }
                }
            let v52 = dict.has_key(v5, v51)
            let v70 =
                case v52 {
                    True -> {
                        let v53 = erlang_term_coerce(v20)
                        let v55 = erlang_term_coerce("lost")
                        let v56 = erlang_term_coerce(v53)
                        let v57 = atom.create(v25)
                        let v58 = atom.create(v27)
                        let v59 = []
                        let v60 = [v56, ..v59]
                        let v61 = [v17, ..v60]
                        let v62 = [v55, ..v61]
                        let v63 = erlang_term_apply(v57, v58, v62)
                        let v64 = erlang_term_coerce(v63)
                        let v66 = atom.create("true")
                        let v67 = erlang_term_coerce(v66)
                        let v68 = v64 == v67
                        v68 == False
                    }
                    False -> False
                }
            case v70 {
                True -> Uh29Cons(v17, v19)
                False -> v19
            }
        }
        Uh29Nil -> v16
    }
}

pub fn closure155(capt: Nil) -> fn(String) -> Bool {
    fn (v0) {
        v0 == "replies"
    }
}

pub fn method600() -> fn(String) -> Bool {
    closure155(Nil)
}

pub fn method601(v0: fn(String) -> Bool, v1: Uh3) -> Bool {
    case v1  {
        Uh3Cons(v2, v3) -> {
            let v4 = v0(v2)
            case v4 {
                True -> True
                False -> {
                    let v5 = method600()
                    method601(v5, v3)
                }
            }
        }
        Uh3Nil -> False
    }
}

pub fn method602(v0: Uh29, v1: Uh3) -> Uh3 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method602(v3, v1)
            let v6 = erlang_term_coerce("")
            let v8 = erlang_term_coerce("type")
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
            Uh3Cons(v20, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn closure156(capt: Nil) -> fn(String) -> Bool {
    fn (v0) {
        v0 == "replied_to"
    }
}

pub fn method603() -> fn(String) -> Bool {
    closure156(Nil)
}

pub fn method604(v0: fn(String) -> Bool, v1: Uh3) -> Bool {
    case v1  {
        Uh3Cons(v2, v3) -> {
            let v4 = v0(v2)
            case v4 {
                True -> True
                False -> {
                    let v5 = method603()
                    method604(v5, v3)
                }
            }
        }
        Uh3Nil -> False
    }
}

pub fn closure157(capt: Nil) -> fn(String) -> Bool {
    fn (v0) {
        v0 == "retweets"
    }
}

pub fn method605() -> fn(String) -> Bool {
    closure157(Nil)
}

pub fn method606(v0: fn(String) -> Bool, v1: Uh3) -> Bool {
    case v1  {
        Uh3Cons(v2, v3) -> {
            let v4 = v0(v2)
            case v4 {
                True -> True
                False -> {
                    let v5 = method605()
                    method606(v5, v3)
                }
            }
        }
        Uh3Nil -> False
    }
}

pub fn closure158(capt: Nil) -> fn(String) -> Bool {
    fn (v0) {
        v0 == "reposted"
    }
}

pub fn method607() -> fn(String) -> Bool {
    closure158(Nil)
}

pub fn method608(v0: fn(String) -> Bool, v1: Uh3) -> Bool {
    case v1  {
        Uh3Cons(v2, v3) -> {
            let v4 = v0(v2)
            case v4 {
                True -> True
                False -> {
                    let v5 = method607()
                    method608(v5, v3)
                }
            }
        }
        Uh3Nil -> False
    }
}

pub fn method599(v0: Uh3, v1: Uh29, v2: Uh29) -> Uh29 {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = method599(v0, v4, v2)
            let v6 = method600()
            let v7 = method601(v6, v0)
            let v36 =
                case v7 {
                    True -> {
                        let v8 = []
                        let v9 = erlang_term_coerce(v8)
                        let v11 = erlang_term_coerce("refs")
                        let v12 = erlang_term_coerce(v9)
                        let v14 = atom.create("maps")
                        let v16 = atom.create("get")
                        let v17 = []
                        let v18 = [v12, ..v17]
                        let v19 = [v3, ..v18]
                        let v20 = [v11, ..v19]
                        let v21 = erlang_term_apply(v14, v16, v20)
                        let v22 = erlang_term_coerce(v21)
                        let v24 = atom.create("lists")
                        let v26 = atom.create("reverse")
                        let v27 = []
                        let v28 = [v22, ..v27]
                        let v29 = erlang_term_apply(v24, v26, v28)
                        let v31 = items_from_300(v29, Uh29Nil)
                        let v33 = method602(v31, Uh3Nil)
                        let v34 = method603()
                        method604(v34, v33)
                    }
                    False -> False
                }
            let v68 =
                case v36 {
                    True -> True
                    False -> {
                        let v37 = method605()
                        let v38 = method606(v37, v0)
                        case v38 {
                            True -> {
                                let v39 = []
                                let v40 = erlang_term_coerce(v39)
                                let v42 = erlang_term_coerce("refs")
                                let v43 = erlang_term_coerce(v40)
                                let v45 = atom.create("maps")
                                let v47 = atom.create("get")
                                let v48 = []
                                let v49 = [v43, ..v48]
                                let v50 = [v3, ..v49]
                                let v51 = [v42, ..v50]
                                let v52 = erlang_term_apply(v45, v47, v51)
                                let v53 = erlang_term_coerce(v52)
                                let v55 = atom.create("lists")
                                let v57 = atom.create("reverse")
                                let v58 = []
                                let v59 = [v53, ..v58]
                                let v60 = erlang_term_apply(v55, v57, v59)
                                let v62 = items_from_300(v60, Uh29Nil)
                                let v64 = method602(v62, Uh3Nil)
                                let v65 = method607()
                                method608(v65, v64)
                            }
                            False -> False
                        }
                    }
                }
            let v69 = v68 == False
            case v69 {
                True -> Uh29Cons(v3, v5)
                False -> v5
            }
        }
        Uh29Nil -> v2
    }
}

pub fn method609(v0: String, v1: Uh29, v2: Uh29) -> Uh29 {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = method609(v0, v4, v2)
            let v6 = v0 == ""
            let v36 =
                case v6 {
                    True -> True
                    False -> {
                        let v8 = erlang_term_coerce("")
                        let v10 = erlang_term_coerce("created_at")
                        let v11 = erlang_term_coerce(v8)
                        let v13 = atom.create("maps")
                        let v15 = atom.create("get")
                        let v16 = []
                        let v17 = [v11, ..v16]
                        let v18 = [v3, ..v17]
                        let v19 = [v10, ..v18]
                        let v20 = erlang_term_apply(v13, v15, v19)
                        let v21 = erlang_term_coerce(v20)
                        let v22 = erlang_term_coerce(v21)
                        let v23 = spiral_string_slice(v22, 0, 18)
                        let v24 = spiral_string_slice(v0, 0, 18)
                        let v25 = erlang_term_coerce(v23)
                        let v26 = erlang_term_coerce(v24)
                        let v28 = atom.create("erlang")
                        let v30 = atom.create(">=")
                        let v31 = []
                        let v32 = [v26, ..v31]
                        let v33 = [v25, ..v32]
                        let v34 = erlang_term_apply(v28, v30, v33)
                        erlang_term_coerce(v34)
                    }
                }
            case v36 {
                True -> Uh29Cons(v3, v5)
                False -> v5
            }
        }
        Uh29Nil -> v2
    }
}

pub fn method610(v0: String, v1: Uh29, v2: Uh29) -> Uh29 {
    case v1  {
        Uh29Cons(v3, v4) -> {
            let v5 = method610(v0, v4, v2)
            let v6 = v0 == ""
            let v37 =
                case v6 {
                    True -> True
                    False -> {
                        let v8 = erlang_term_coerce("")
                        let v10 = erlang_term_coerce("created_at")
                        let v11 = erlang_term_coerce(v8)
                        let v13 = atom.create("maps")
                        let v15 = atom.create("get")
                        let v16 = []
                        let v17 = [v11, ..v16]
                        let v18 = [v3, ..v17]
                        let v19 = [v10, ..v18]
                        let v20 = erlang_term_apply(v13, v15, v19)
                        let v21 = erlang_term_coerce(v20)
                        let v22 = erlang_term_coerce(v21)
                        let v23 = spiral_string_slice(v22, 0, 18)
                        let v24 = spiral_string_slice(v0, 0, 18)
                        let v25 = erlang_term_coerce(v23)
                        let v26 = erlang_term_coerce(v24)
                        let v28 = atom.create("erlang")
                        let v30 = atom.create(">=")
                        let v31 = []
                        let v32 = [v26, ..v31]
                        let v33 = [v25, ..v32]
                        let v34 = erlang_term_apply(v28, v30, v33)
                        let v35 = erlang_term_coerce(v34)
                        v35 == False
                    }
                }
            case v37 {
                True -> Uh29Cons(v3, v5)
                False -> v5
            }
        }
        Uh29Nil -> v2
    }
}

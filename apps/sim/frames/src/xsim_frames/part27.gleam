import gleam/erlang/atom
import gleam/string
import xsim_frames/types.{type Uh3, type Uh13, type Uh37, type Uh36, type Heap0, type Uh40, type Uh43, type Us105, type Uh46, type Uh45, type Uh47, type Us107, type Uh48, type Uh49, type Us108, type Uh51, Heap0, Uh13Cons, Uh13Nil, Uh29Nil, Uh36Cons, Uh36Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Uh40Cons, Uh40Nil, Uh41Nil, Uh42Nil, Uh43Cons, Uh43Nil, Uh44ShownPost, Uh45AutoLink, Uh45Code, Uh45Image, Uh45Link, Uh45LinkedImage, Uh45Strong, Uh45Text, Uh46Cons, Uh46Nil, Uh47Cons, Uh47Nil, Uh48Cons, Uh48Nil, Uh49Cons, Uh49Nil, Uh51Cons, Uh51Nil, Us101Original, Us101QuoteOf, Us101ReplyTo, Us101RepostOf, Us105H1, Us105H2, Us105H3, Us105H4, Us105H5, Us105H6, Us107AlignCenter, Us107AlignLeft, Us107AlignNone, Us107AlignRight, Us108Markup, Us3None, Us3Some}
import xsim_frames/part1.{count_of_text_10, erlang_term_apply, erlang_term_coerce, spiral_array_from_list, spiral_array_get, spiral_string_index, spiral_string_length, spiral_string_slice, spiral_wrap_signed}
import xsim_frames/part11.{items_from_300}
import xsim_frames/part25.{method477}
import xsim_frames/part26.{merged_from_479, method493, method494, method496, method497}

pub fn method495(v0: Uh43, v1: Uh40) -> Uh40 {
    case v0  {
        Uh43Cons(v2, v3, v4) -> {
            let v5 = method495(v4, v1)
            let #(v377, v378, v379, v380, v381, v382, v383, v384) =
                case v3  {
                    Uh44ShownPost(v6) -> {
                        let v7 = ""
                        let v8 = erlang_term_coerce(v7)
                        let v10 = erlang_term_coerce("kind")
                        let v11 = erlang_term_coerce(v8)
                        let v12 = "maps"
                        let v13 = atom.create(v12)
                        let v14 = "get"
                        let v15 = atom.create(v14)
                        let v16 = []
                        let v17 = [v11, ..v16]
                        let v18 = [v6, ..v17]
                        let v19 = [v10, ..v18]
                        let v20 = erlang_term_apply(v13, v15, v19)
                        let v21 = erlang_term_coerce(v20)
                        let v22 = erlang_term_coerce(v21)
                        let v23 = v22 == "retweet"
                        let v106 =
                            case v23 {
                                True -> {
                                    let v24 = erlang_term_coerce(v7)
                                    let v26 = erlang_term_coerce("retweet_author")
                                    let v27 = erlang_term_coerce(v24)
                                    let v28 = atom.create(v12)
                                    let v29 = atom.create(v14)
                                    let v30 = []
                                    let v31 = [v27, ..v30]
                                    let v32 = [v6, ..v31]
                                    let v33 = [v26, ..v32]
                                    let v34 = erlang_term_apply(v28, v29, v33)
                                    let v35 = erlang_term_coerce(v34)
                                    let v36 = erlang_term_coerce(v35)
                                    Us101RepostOf(v36)
                                }
                                False -> {
                                    let v38 = v22 == "reply"
                                    case v38 {
                                        True -> {
                                            let v39 = erlang_term_coerce(v7)
                                            let v41 = erlang_term_coerce("reply_to_user")
                                            let v42 = erlang_term_coerce(v39)
                                            let v43 = atom.create(v12)
                                            let v44 = atom.create(v14)
                                            let v45 = []
                                            let v46 = [v42, ..v45]
                                            let v47 = [v6, ..v46]
                                            let v48 = [v41, ..v47]
                                            let v49 = erlang_term_apply(v43, v44, v48)
                                            let v50 = erlang_term_coerce(v49)
                                            let v51 = erlang_term_coerce(v50)
                                            Us101ReplyTo(v51)
                                        }
                                        False -> {
                                            let v53 = v22 == "quote"
                                            case v53 {
                                                True -> {
                                                    let v54 = erlang_term_coerce(v7)
                                                    let v56 = erlang_term_coerce("quote")
                                                    let v57 = erlang_term_coerce(v54)
                                                    let v58 = atom.create(v12)
                                                    let v59 = atom.create(v14)
                                                    let v60 = []
                                                    let v61 = [v57, ..v60]
                                                    let v62 = [v6, ..v61]
                                                    let v63 = [v56, ..v62]
                                                    let v64 = erlang_term_apply(v58, v59, v63)
                                                    let v65 = erlang_term_coerce(v64)
                                                    let v67 = atom.create("erlang")
                                                    let v69 = atom.create("is_map")
                                                    let v70 = []
                                                    let v71 = [v65, ..v70]
                                                    let v72 = erlang_term_apply(v67, v69, v71)
                                                    let v73 = erlang_term_coerce(v72)
                                                    case v73 {
                                                        True -> {
                                                            let v74 = erlang_term_coerce(v7)
                                                            let v76 = erlang_term_coerce("author")
                                                            let v77 = erlang_term_coerce(v74)
                                                            let v78 = atom.create(v12)
                                                            let v79 = atom.create(v14)
                                                            let v80 = []
                                                            let v81 = [v77, ..v80]
                                                            let v82 = [v65, ..v81]
                                                            let v83 = [v76, ..v82]
                                                            let v84 = erlang_term_apply(v78, v79, v83)
                                                            let v85 = erlang_term_coerce(v84)
                                                            let v86 = erlang_term_coerce(v85)
                                                            let v87 = erlang_term_coerce(v7)
                                                            let v89 = erlang_term_coerce("text")
                                                            let v90 = erlang_term_coerce(v87)
                                                            let v91 = atom.create(v12)
                                                            let v92 = atom.create(v14)
                                                            let v93 = []
                                                            let v94 = [v90, ..v93]
                                                            let v95 = [v65, ..v94]
                                                            let v96 = [v89, ..v95]
                                                            let v97 = erlang_term_apply(v91, v92, v96)
                                                            let v98 = erlang_term_coerce(v97)
                                                            let v99 = erlang_term_coerce(v98)
                                                            Us101QuoteOf(v86, v99)
                                                        }
                                                        False -> Us101QuoteOf(v7, v7)
                                                    }
                                                }
                                                False -> Us101Original
                                            }
                                        }
                                    }
                                }
                            }
                        let v108 =
                            case v106  {
                                Us101RepostOf(v107) -> True
                                _ -> False
                            }
                        let v141 =
                            case v108 {
                                True -> v7
                                False -> {
                                    let v109 = erlang_term_coerce(v7)
                                    let v111 = erlang_term_coerce("author_id")
                                    let v112 = erlang_term_coerce(v109)
                                    let v113 = atom.create(v12)
                                    let v114 = atom.create(v14)
                                    let v115 = []
                                    let v116 = [v112, ..v115]
                                    let v117 = [v6, ..v116]
                                    let v118 = [v111, ..v117]
                                    let v119 = erlang_term_apply(v113, v114, v118)
                                    let v120 = erlang_term_coerce(v119)
                                    let v121 = erlang_term_coerce(v120)
                                    let v122 = v121 != ""
                                    let v137 =
                                        case v122 {
                                            True -> {
                                                let v123 = erlang_term_coerce(v7)
                                                let v125 = erlang_term_coerce("author_avatar")
                                                let v126 = erlang_term_coerce(v123)
                                                let v127 = atom.create(v12)
                                                let v128 = atom.create(v14)
                                                let v129 = []
                                                let v130 = [v126, ..v129]
                                                let v131 = [v6, ..v130]
                                                let v132 = [v125, ..v131]
                                                let v133 = erlang_term_apply(v127, v128, v132)
                                                let v134 = erlang_term_coerce(v133)
                                                let v135 = erlang_term_coerce(v134)
                                                v135 != ""
                                            }
                                            False -> False
                                        }
                                    case v137 {
                                        True -> {
                                            let v138 = { "/media/avatars/" } <> { v121 }
                                            let v139 = { v138 } <> { ".jpg" }
                                            v139
                                        }
                                        False -> v7
                                    }
                                }
                            }
                        let v142 = erlang_term_coerce(v7)
                        let v144 = erlang_term_coerce("favorite_count")
                        let v145 = erlang_term_coerce(v142)
                        let v146 = atom.create(v12)
                        let v147 = atom.create(v14)
                        let v148 = []
                        let v149 = [v145, ..v148]
                        let v150 = [v6, ..v149]
                        let v151 = [v144, ..v150]
                        let v152 = erlang_term_apply(v146, v147, v151)
                        let v153 = erlang_term_coerce(v152)
                        let v154 = "erlang"
                        let v155 = atom.create(v154)
                        let v156 = "is_binary"
                        let v157 = atom.create(v156)
                        let v158 = []
                        let v159 = [v153, ..v158]
                        let v160 = erlang_term_apply(v155, v157, v159)
                        let v161 = erlang_term_coerce(v160)
                        let v169 =
                            case v161 {
                                True -> True
                                False -> {
                                    let v162 = atom.create(v154)
                                    let v164 = atom.create("is_integer")
                                    let v165 = []
                                    let v166 = [v153, ..v165]
                                    let v167 = erlang_term_apply(v162, v164, v166)
                                    erlang_term_coerce(v167)
                                }
                            }
                        let v189 =
                            case v169 {
                                True -> {
                                    let v170 = atom.create(v154)
                                    let v171 = atom.create(v156)
                                    let v172 = []
                                    let v173 = [v153, ..v172]
                                    let v174 = erlang_term_apply(v170, v171, v173)
                                    let v175 = erlang_term_coerce(v174)
                                    let v184 =
                                        case v175 {
                                            True -> {
                                                erlang_term_coerce(v153)
                                            }
                                            False -> {
                                                let v177 = atom.create(v154)
                                                let v179 = atom.create("integer_to_binary")
                                                let v180 = []
                                                let v181 = [v153, ..v180]
                                                let v182 = erlang_term_apply(v177, v179, v181)
                                                erlang_term_coerce(v182)
                                            }
                                        }
                                    let v185 = count_of_text_10(v184)
                                    case v185  {
                                        Us3None -> 0
                                        Us3Some(v186) -> v186
                                    }
                                }
                                False -> 0
                            }
                        let v190 = erlang_term_coerce(v7)
                        let v192 = erlang_term_coerce("conversation_count")
                        let v193 = erlang_term_coerce(v190)
                        let v194 = atom.create(v12)
                        let v195 = atom.create(v14)
                        let v196 = []
                        let v197 = [v193, ..v196]
                        let v198 = [v6, ..v197]
                        let v199 = [v192, ..v198]
                        let v200 = erlang_term_apply(v194, v195, v199)
                        let v201 = erlang_term_coerce(v200)
                        let v202 = atom.create(v154)
                        let v203 = atom.create(v156)
                        let v204 = []
                        let v205 = [v201, ..v204]
                        let v206 = erlang_term_apply(v202, v203, v205)
                        let v207 = erlang_term_coerce(v206)
                        let v215 =
                            case v207 {
                                True -> True
                                False -> {
                                    let v208 = atom.create(v154)
                                    let v210 = atom.create("is_integer")
                                    let v211 = []
                                    let v212 = [v201, ..v211]
                                    let v213 = erlang_term_apply(v208, v210, v212)
                                    erlang_term_coerce(v213)
                                }
                            }
                        let v235 =
                            case v215 {
                                True -> {
                                    let v216 = atom.create(v154)
                                    let v217 = atom.create(v156)
                                    let v218 = []
                                    let v219 = [v201, ..v218]
                                    let v220 = erlang_term_apply(v216, v217, v219)
                                    let v221 = erlang_term_coerce(v220)
                                    let v230 =
                                        case v221 {
                                            True -> {
                                                erlang_term_coerce(v201)
                                            }
                                            False -> {
                                                let v223 = atom.create(v154)
                                                let v225 = atom.create("integer_to_binary")
                                                let v226 = []
                                                let v227 = [v201, ..v226]
                                                let v228 = erlang_term_apply(v223, v225, v227)
                                                erlang_term_coerce(v228)
                                            }
                                        }
                                    let v231 = count_of_text_10(v230)
                                    case v231  {
                                        Us3None -> 0
                                        Us3Some(v232) -> v232
                                    }
                                }
                                False -> 0
                            }
                        let v236 = erlang_term_coerce(v7)
                        let v238 = erlang_term_coerce("lang")
                        let v239 = erlang_term_coerce(v236)
                        let v240 = atom.create(v12)
                        let v241 = atom.create(v14)
                        let v242 = []
                        let v243 = [v239, ..v242]
                        let v244 = [v6, ..v243]
                        let v245 = [v238, ..v244]
                        let v246 = erlang_term_apply(v240, v241, v245)
                        let v247 = erlang_term_coerce(v246)
                        let v248 = erlang_term_coerce(v247)
                        let v249 = erlang_term_coerce(v7)
                        let v251 = erlang_term_coerce("id")
                        let v252 = erlang_term_coerce(v249)
                        let v253 = atom.create(v12)
                        let v254 = atom.create(v14)
                        let v255 = []
                        let v256 = [v252, ..v255]
                        let v257 = [v6, ..v256]
                        let v258 = [v251, ..v257]
                        let v259 = erlang_term_apply(v253, v254, v258)
                        let v260 = erlang_term_coerce(v259)
                        let v261 = atom.create(v154)
                        let v262 = atom.create(v156)
                        let v263 = []
                        let v264 = [v260, ..v263]
                        let v265 = erlang_term_apply(v261, v262, v264)
                        let v266 = erlang_term_coerce(v265)
                        let v275 =
                            case v266 {
                                True -> {
                                    erlang_term_coerce(v260)
                                }
                                False -> {
                                    let v268 = atom.create(v154)
                                    let v270 = atom.create("integer_to_binary")
                                    let v271 = []
                                    let v272 = [v260, ..v271]
                                    let v273 = erlang_term_apply(v268, v270, v272)
                                    erlang_term_coerce(v273)
                                }
                            }
                        let v276 = erlang_term_coerce(v7)
                        let v278 = erlang_term_coerce("created_at")
                        let v279 = erlang_term_coerce(v276)
                        let v280 = atom.create(v12)
                        let v281 = atom.create(v14)
                        let v282 = []
                        let v283 = [v279, ..v282]
                        let v284 = [v6, ..v283]
                        let v285 = [v278, ..v284]
                        let v286 = erlang_term_apply(v280, v281, v285)
                        let v287 = erlang_term_coerce(v286)
                        let v288 = erlang_term_coerce(v287)
                        let v289 = erlang_term_coerce(v7)
                        let v291 = erlang_term_coerce("text")
                        let v292 = erlang_term_coerce(v289)
                        let v293 = atom.create(v12)
                        let v294 = atom.create(v14)
                        let v295 = []
                        let v296 = [v292, ..v295]
                        let v297 = [v6, ..v296]
                        let v298 = [v291, ..v297]
                        let v299 = erlang_term_apply(v293, v294, v298)
                        let v300 = erlang_term_coerce(v299)
                        let v301 = erlang_term_coerce(v300)
                        let v302 = "0"
                        let v305 = Heap0(l0: v275, l1: v2, l2: v288, l3: v301, l4: v302, l5: v302, l6: v302, l7: Uh3Nil, l8: Uh41Nil)
                        let v306 = []
                        let v307 = erlang_term_coerce(v306)
                        let v308 = "media"
                        let v309 = erlang_term_coerce(v308)
                        let v310 = erlang_term_coerce(v307)
                        let v311 = atom.create(v12)
                        let v312 = atom.create(v14)
                        let v313 = []
                        let v314 = [v310, ..v313]
                        let v315 = [v6, ..v314]
                        let v316 = [v309, ..v315]
                        let v317 = erlang_term_apply(v311, v312, v316)
                        let v318 = erlang_term_coerce(v317)
                        let v319 = "lists"
                        let v320 = atom.create(v319)
                        let v321 = "reverse"
                        let v322 = atom.create(v321)
                        let v323 = []
                        let v324 = [v318, ..v323]
                        let v325 = erlang_term_apply(v320, v322, v324)
                        let v327 = items_from_300(v325, Uh29Nil)
                        let v329 = method496(v327, Uh29Nil)
                        let v331 = method497(v329, Uh42Nil)
                        let v332 = erlang_term_coerce(v7)
                        let v334 = erlang_term_coerce("quote")
                        let v335 = erlang_term_coerce(v332)
                        let v336 = atom.create(v12)
                        let v337 = atom.create(v14)
                        let v338 = []
                        let v339 = [v335, ..v338]
                        let v340 = [v6, ..v339]
                        let v341 = [v334, ..v340]
                        let v342 = erlang_term_apply(v336, v337, v341)
                        let v343 = erlang_term_coerce(v342)
                        let v344 = atom.create(v154)
                        let v346 = atom.create("is_map")
                        let v347 = []
                        let v348 = [v343, ..v347]
                        let v349 = erlang_term_apply(v344, v346, v348)
                        let v350 = erlang_term_coerce(v349)
                        let v351 = v350 == False
                        let v376 =
                            case v351 {
                                True -> Uh42Nil
                                False -> {
                                    let v353 = []
                                    let v354 = erlang_term_coerce(v353)
                                    let v355 = erlang_term_coerce(v308)
                                    let v356 = erlang_term_coerce(v354)
                                    let v357 = atom.create(v12)
                                    let v358 = atom.create(v14)
                                    let v359 = []
                                    let v360 = [v356, ..v359]
                                    let v361 = [v343, ..v360]
                                    let v362 = [v355, ..v361]
                                    let v363 = erlang_term_apply(v357, v358, v362)
                                    let v364 = erlang_term_coerce(v363)
                                    let v365 = atom.create(v319)
                                    let v366 = atom.create(v321)
                                    let v367 = []
                                    let v368 = [v364, ..v367]
                                    let v369 = erlang_term_apply(v365, v366, v368)
                                    let v371 = items_from_300(v369, Uh29Nil)
                                    let v373 = method496(v371, Uh29Nil)
                                    method497(v373, Uh42Nil)
                                }
                            }
                        #(v305, v106, v331, v376, v189, v235, v248, v141)
                    }
                }
            Uh40Cons(v377, v378, v379, v380, v381, v382, v383, v384, v5)
        }
        Uh43Nil -> v1
    }
}

pub fn length_from_499(v0: Int, v1: Uh37) -> Int {
    case v1  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = spiral_wrap_signed(v0 + 1, 32)
            length_from_499(v5, v4)
        }
        Uh37Nil -> v0
    }
}

pub fn consumed_498(v0: Uh36, v1: Uh36) -> Uh13 {
    case v0  {
        Uh36Cons(v3, v4) -> {
            let v6 = length_from_499(0, v3)
            let v12 =
                case v1  {
                    Uh36Cons(v8, v9) -> v8
                    Uh36Nil -> Uh37Nil
                }
            let v13 = length_from_499(0, v12)
            let v14 = spiral_wrap_signed(v6 - v13, 32)
            let v19 =
                case v1  {
                    Uh36Cons(v15, v16) -> v16
                    Uh36Nil -> Uh36Nil
                }
            let v20 = consumed_498(v4, v19)
            Uh13Cons(v14, v20)
        }
        Uh36Nil -> Uh13Nil
    }
}

pub fn page_dir_476(v0: String, v1: String, v2: Uh36, _v3: Uh3, v4: Uh13, v5: Int) -> #(Uh40, Uh13) {
    let v6 = v1 == "up"
    let v9 =
        case v6 {
            True -> {
                method477(v2, Uh36Nil)
            }
            False -> v2
        }
    let #(v10, v11) = merged_from_479(v0, v1, v9, v4, v5)
    let v13 = method493(v10, Uh43Nil)
    let v15 = method494(v13, Uh43Nil)
    let v17 = method495(v15, Uh40Nil)
    let v18 = consumed_498(v9, v11)
    #(v17, v18)
}

pub fn trusted_504(v0: String) -> Us108 {
    Us108Markup(v0)
}

pub fn entity_513(v0: String) -> String {
    let v1 = v0 == "&"
    case v1 {
        True -> {
            "&amp;"
        }
        False -> {
            let v3 = v0 == "<"
            case v3 {
                True -> {
                    "&lt;"
                }
                False -> {
                    let v5 = v0 == ">"
                    case v5 {
                        True -> {
                            "&gt;"
                        }
                        False -> {
                            let v7 = v0 == "\""
                            case v7 {
                                True -> {
                                    "&quot;"
                                }
                                False -> {
                                    ""
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

pub fn run_of_511(v0: String, v1: Int, v2: Int) -> String {
    let v3 = v2 <= v1
    case v3 {
        True -> {
            ""
        }
        False -> {
            let v5 = spiral_wrap_signed(v2 - 1, 32)
            spiral_string_slice(v0, v1, v5)
        }
    }
}

pub fn escape_step_512(v0: String, v1: Int, v2: Int, v3: String) -> #(Int, String) {
    let v4 = spiral_string_index(v0, v1)
    let v5 = entity_513(v4)
    let v6 = v5 == ""
    case v6 {
        True -> #(v2, v3)
        False -> {
            let v7 = spiral_wrap_signed(v1 + 1, 32)
            let v8 = run_of_511(v0, v2, v1)
            let v9 = { v3 } <> { v8 }
            let v10 = { v9 } <> { v5 }
            #(v7, v10)
        }
    }
}

pub fn escape_from_510(v0: String, v1: Int, v2: Int, v3: String) -> String {
    let v4 = spiral_string_length(v0)
    let v5 = v1 >= v4
    case v5 {
        True -> {
            let v6 = run_of_511(v0, v2, v1)
            let v7 = { v3 } <> { v6 }
            v7
        }
        False -> {
            let #(v8, v9) = escape_step_512(v0, v1, v2, v3)
            let v10 = spiral_wrap_signed(v1 + 1, 32)
            escape_from_510(v0, v10, v8, v9)
        }
    }
}

pub fn escape_509(v0: String) -> Us108 {
    let v4 = escape_from_510(v0, 0, 0, "")
    Us108Markup(v4)
}

pub fn markup_text_518(v0: Us108) -> String {
    case v0  {
        Us108Markup(v1) -> v1
    }
}

pub fn attribute_517(v0: String, v1: String) -> String {
    let v2 = { " " } <> { v1 }
    let v3 = { v2 } <> { "=\"" }
    let v4 = escape_509(v0)
    let v5 = markup_text_518(v4)
    let v6 = { v3 } <> { v5 }
    let v7 = { v6 } <> { "\"" }
    v7
}

pub fn attributes_516(v0: Uh51) -> String {
    case v0  {
        Uh51Cons(v1, v2, v3) -> {
            let v4 = attribute_517(v2, v1)
            let v5 = attributes_516(v3)
            let v6 = { v4 } <> { v5 }
            v6
        }
        Uh51Nil -> {
            ""
        }
    }
}

pub fn element_515(v0: String, v1: Uh51, v2: Us108) -> Us108 {
    let v3 = { "<" } <> { v0 }
    let v4 = attributes_516(v1)
    let v5 = { v3 } <> { v4 }
    let v6 = { v5 } <> { ">" }
    let v7 = markup_text_518(v2)
    let v8 = { v6 } <> { v7 }
    let v9 = { v8 } <> { "</" }
    let v10 = { v9 } <> { v0 }
    let v11 = { v10 } <> { ">" }
    Us108Markup(v11)
}

pub fn anchor_514(v0: String, v1: Us108) -> Us108 {
    let v5 = Uh51Cons("href", v0, Uh51Nil)
    element_515("a", v5, v1)
}

pub fn joined_524(v0: Us108, v1: Us108) -> Us108 {
    let v2 = markup_text_518(v0)
    let v3 = markup_text_518(v1)
    let v4 = { v2 } <> { v3 }
    Us108Markup(v4)
}

pub fn quoted_523(v0: String) -> Us108 {
    let v1 = "\""
    let v2 = trusted_504(v1)
    let v3 = escape_509(v0)
    let v4 = joined_524(v2, v3)
    let v5 = trusted_504(v1)
    joined_524(v4, v5)
}

pub fn image_522(v0: String, v1: String) -> Us108 {
    let v3 = trusted_504("<img src=")
    let v4 = quoted_523(v1)
    let v5 = joined_524(v3, v4)
    let v7 = trusted_504(" alt=")
    let v8 = joined_524(v5, v7)
    let v9 = quoted_523(v0)
    let v10 = joined_524(v8, v9)
    let v12 = trusted_504(">")
    joined_524(v10, v12)
}

pub fn badge_526(v0: String, v1: String, v2: String) -> Us108 {
    let v3 = image_522(v2, v1)
    anchor_514(v0, v3)
}

pub fn wrap_520(v0: String, v1: Us108) -> Us108 {
    element_515(v0, Uh51Nil, v1)
}

pub fn code_of_519(v0: String) -> Us108 {
    let v2 = escape_509(v0)
    wrap_520("code", v2)
}

pub fn linked_508(v0: String, v1: String) -> Us108 {
    let v2 = escape_509(v0)
    anchor_514(v1, v2)
}

pub fn link_html_525(v0: String, v1: String) -> Us108 {
    linked_508(v1, v0)
}

pub fn pic_521(v0: String, v1: String) -> Us108 {
    image_522(v1, v0)
}

pub fn strong_527(v0: Us108) -> Us108 {
    wrap_520("strong", v0)
}

pub fn inline_by_507(v0: fn(Uh46) -> Us108, v1: Uh45) -> Us108 {
    case v1  {
        Uh45AutoLink(v15) -> linked_508(v15, v15)
        Uh45Code(v4) -> code_of_519(v4)
        Uh45Image(v12, v13) -> pic_521(v13, v12)
        Uh45Link(v9, v10) -> link_html_525(v10, v9)
        Uh45LinkedImage(v17, v18, v19) -> badge_526(v19, v18, v17)
        Uh45Strong(v6) -> {
            let v7 = v0(v6)
            strong_527(v7)
        }
        Uh45Text(v2) -> escape_509(v2)
    }
}

pub fn inlines_html_506(v0: Uh46) -> Us108 {
    case v0  {
        Uh46Cons(v1, v2) -> {
            let v3 = closure152(Nil)
            let v4 = inline_by_507(v3, v1)
            let v5 = inlines_html_506(v2)
            joined_524(v4, v5)
        }
        Uh46Nil -> {
            trusted_504("")
        }
    }
}

pub fn closure152(capt: Nil) -> fn(Uh46) -> Us108 {
    fn (v0) {
        inlines_html_506(v0)
    }
}

pub fn items_html_505(v0: Uh47) -> Us108 {
    case v0  {
        Uh47Cons(v1, v2) -> {
            let v4 = trusted_504("<li>")
            let v5 = inlines_html_506(v1)
            let v6 = joined_524(v4, v5)
            let v8 = trusted_504("</li>\n")
            let v9 = joined_524(v6, v8)
            let v10 = items_html_505(v2)
            joined_524(v9, v10)
        }
        Uh47Nil -> {
            trusted_504("")
        }
    }
}

pub fn bullets_html_503(v0: Uh47) -> Us108 {
    let v2 = trusted_504("<ul>\n")
    let v3 = items_html_505(v0)
    let v4 = joined_524(v2, v3)
    let v6 = trusted_504("</ul>\n")
    joined_524(v4, v6)
}

pub fn code_open_529(v0: String) -> Us108 {
    let v1 = v0 == ""
    case v1 {
        True -> {
            trusted_504("<pre><code>")
        }
        False -> {
            let v5 = trusted_504("<pre><code class=\"language-")
            let v6 = escape_509(v0)
            let v7 = joined_524(v5, v6)
            let v9 = trusted_504("\">")
            joined_524(v7, v9)
        }
    }
}

pub fn code_html_530(v0: Uh3) -> Us108 {
    case v0  {
        Uh3Cons(v1, v2) -> {
            let v3 = escape_509(v1)
            let v5 = trusted_504("\n")
            let v6 = joined_524(v3, v5)
            let v7 = code_html_530(v2)
            joined_524(v6, v7)
        }
        Uh3Nil -> {
            trusted_504("")
        }
    }
}

pub fn pre_html_528(v0: String, v1: Uh3) -> Us108 {
    let v2 = code_open_529(v0)
    let v3 = code_html_530(v1)
    let v4 = joined_524(v2, v3)
    let v6 = trusted_504("</code></pre>\n")
    joined_524(v4, v6)
}

pub fn level_tag_532(v0: Us105) -> String {
    let v7 = spiral_array_from_list([ "H1", "H2", "H3", "H4", "H5", "H6" ])
    let v8 = case v0 { Us105H1 -> 0 Us105H2 -> 1 Us105H3 -> 2 Us105H4 -> 3 Us105H5 -> 4 Us105H6 -> 5 }
    let v9 = spiral_array_get(v7, v8)
    v9 |> string.lowercase
}

pub fn heading_html_531(v0: Uh46, v1: Us105) -> Us108 {
    let v2 = level_tag_532(v1)
    let v3 = inlines_html_506(v0)
    let v4 = wrap_520(v2, v3)
    let v6 = trusted_504("\n")
    joined_524(v4, v6)
}

pub fn digit_536(v0: Int) -> String {
    let v1 = spiral_wrap_signed(v0, 32)
    let v3 = spiral_wrap_signed(v1 + 1, 32)
    run_of_511("0123456789", v1, v3)
}

pub fn show_i64_535(v0: Int) -> String {
    let v1 = v0 < 10
    case v1 {
        True -> digit_536(v0)
        False -> {
            let v3 = v0 / 10
            let v4 = show_i64_535(v3)
            let v5 = v0 % 10
            let v6 = digit_536(v5)
            let v7 = { v4 } <> { v6 }
            v7
        }
    }
}

pub fn ordered_open_534(v0: Int) -> String {
    let v1 = v0 == 1
    case v1 {
        True -> {
            "<ol>\n"
        }
        False -> {
            let v3 = show_i64_535(v0)
            let v4 = { "<ol start=\"" } <> { v3 }
            let v5 = { v4 } <> { "\">\n" }
            v5
        }
    }
}

pub fn numbered_html_533(v0: Uh47, v1: Int) -> Us108 {
    let v2 = ordered_open_534(v1)
    let v3 = trusted_504(v2)
    let v4 = items_html_505(v0)
    let v5 = joined_524(v3, v4)
    let v7 = trusted_504("</ol>\n")
    joined_524(v5, v7)
}

pub fn para_html_537(v0: Uh46) -> Us108 {
    let v2 = trusted_504("<p>")
    let v3 = inlines_html_506(v0)
    let v4 = joined_524(v2, v3)
    let v6 = trusted_504("</p>\n")
    joined_524(v4, v6)
}

pub fn hr_538() -> Us108 {
    trusted_504("<hr>\n")
}

pub fn align_head_543(v0: Uh48) -> #(Us107, Uh48) {
    case v0  {
        Uh48Cons(v1, v2) -> #(v1, v2)
        Uh48Nil -> {
            #(Us107AlignNone, Uh48Nil)
        }
    }
}

pub fn align_attr_545(v0: Us107) -> String {
    case v0  {
        Us107AlignCenter -> {
            " style=\"text-align: center\""
        }
        Us107AlignLeft -> {
            " style=\"text-align: left\""
        }
        Us107AlignNone -> {
            ""
        }
        Us107AlignRight -> {
            " style=\"text-align: right\""
        }
    }
}

pub fn cell_html_544(v0: String, v1: Us107, v2: Uh46) -> Us108 {
    let v3 = { "<" } <> { v0 }
    let v4 = align_attr_545(v1)
    let v5 = { v3 } <> { v4 }
    let v6 = { v5 } <> { ">" }
    let v7 = trusted_504(v6)
    let v8 = inlines_html_506(v2)
    let v9 = joined_524(v7, v8)
    let v10 = { "</" } <> { v0 }
    let v11 = { v10 } <> { ">" }
    let v12 = trusted_504(v11)
    joined_524(v9, v12)
}

pub fn cells_html_542(v0: String, v1: Uh48, v2: Uh47) -> Us108 {
    case v2  {
        Uh47Cons(v5, v6) -> {
            let #(v7, v8) = align_head_543(v1)
            let v9 = cell_html_544(v0, v7, v5)
            let v10 = cells_html_542(v0, v8, v6)
            joined_524(v9, v10)
        }
        Uh47Nil -> {
            trusted_504("")
        }
    }
}

pub fn row_html_541(v0: String, v1: Uh48, v2: Uh47) -> Us108 {
    let v4 = trusted_504("<tr>")
    let v5 = cells_html_542(v0, v1, v2)
    let v6 = joined_524(v4, v5)
    let v8 = trusted_504("</tr>\n")
    joined_524(v6, v8)
}

pub fn rows_html_546(v0: Uh48, v1: Uh49) -> Us108 {
    case v1  {
        Uh49Cons(v2, v3) -> {
            let v5 = row_html_541("td", v0, v2)
            let v6 = rows_html_546(v0, v3)
            joined_524(v5, v6)
        }
        Uh49Nil -> {
            trusted_504("")
        }
    }
}

pub fn table_html_540(v0: Uh48, v1: Uh47, v2: Uh49) -> Us108 {
    let v4 = trusted_504("<table>\n<thead>\n")
    let v6 = row_html_541("th", v0, v1)
    let v7 = joined_524(v4, v6)
    let v9 = trusted_504("</thead>\n<tbody>\n")
    let v10 = joined_524(v7, v9)
    let v11 = rows_html_546(v0, v2)
    let v12 = joined_524(v10, v11)
    let v14 = trusted_504("</tbody>\n</table>\n")
    joined_524(v12, v14)
}

pub fn table_of_539(v0: Uh49, v1: Uh47, v2: Uh48) -> Us108 {
    table_html_540(v2, v1, v0)
}

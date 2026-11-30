import gleam/bit_array
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh13, type Uh42, type Uh40, type Us106, type Uh50, type Us108, type Uh52, Uh13Cons, Uh13Nil, Uh3Cons, Uh3Nil, Uh40Cons, Uh40Nil, Uh42Cons, Uh42Nil, Uh45Strong, Uh45Text, Uh46Cons, Uh46Nil, Uh50Cons, Uh50Nil, Uh51Cons, Uh51Nil, Uh52Cons, Uh52Nil, Us101Original, Us101QuoteOf, Us101ReplyTo, Us101RepostOf, Us106Bullets, Us106CodeBlock, Us106Heading, Us106Numbered, Us106Paragraph, Us106Rule, Us106Table, Us108Markup, Us2None, Us2Some}
import xsim_frames/part1.{closure1, spiral_string_length, spiral_string_slice, spiral_wrap_signed}
import xsim_frames/part27.{bullets_html_503, element_515, escape_509, heading_html_531, hr_538, joined_524, numbered_html_533, para_html_537, pre_html_528, table_of_539, trusted_504}

pub fn block_html_502(v0: Us106) -> Us108 {
    case v0  {
        Us106Bullets(v6) -> bullets_html_503(v6)
        Us106CodeBlock(v11, v12) -> pre_html_528(v11, v12)
        Us106Heading(v1, v2) -> heading_html_531(v2, v1)
        Us106Numbered(v8, v9) -> numbered_html_533(v9, v8)
        Us106Paragraph(v4) -> para_html_537(v4)
        Us106Rule -> hr_538()
        Us106Table(v15, v16, v17) -> table_of_539(v17, v16, v15)
    }
}

pub fn blocks_html_501(v0: Uh50) -> Us108 {
    case v0  {
        Uh50Cons(v1, v2) -> {
            let v3 = block_html_502(v1)
            let v4 = blocks_html_501(v2)
            joined_524(v3, v4)
        }
        Uh50Nil -> {
            trusted_504("")
        }
    }
}

pub fn concat_548(v0: Uh52) -> Us108 {
    case v0  {
        Uh52Cons(v1, v2) -> {
            let v3 = concat_548(v2)
            joined_524(v1, v3)
        }
        Uh52Nil -> {
            Us108Markup("")
        }
    }
}

pub fn method549(v0: Uh42, v1: Bool) -> Bool {
    case v0  {
        Uh42Cons(v2, v3, v4, v5) -> {
            let v7 =
                case v1 {
                    True -> True
                    False -> {
                        v3 != "photo"
                    }
                }
            method549(v5, v7)
        }
        Uh42Nil -> v1
    }
}

pub fn method550(v0: Uh42, v1: Uh42) -> Uh42 {
    case v0  {
        Uh42Cons(v2, v3, v4, v5) -> {
            let v6 = method550(v5, v1)
            let v7 = v3 == "photo"
            case v7 {
                True -> Uh42Cons(v2, v3, v4, v6)
                False -> v6
            }
        }
        Uh42Nil -> v1
    }
}

pub fn method551(v0: Uh42, v1: Uh52) -> Uh52 {
    case v0  {
        Uh42Cons(v2, v3, v4, v5) -> {
            let v6 = method551(v5, v1)
            let v8 = { "/media/" } <> { v2 }
            let v14 = Uh51Cons("alt", v4, Uh51Nil)
            let v15 = Uh51Cons("src", v8, v14)
            let v16 = Uh51Cons("loading", "lazy", v15)
            let v18 = trusted_504("")
            let v19 = element_515("img", v16, v18)
            Uh52Cons(v19, v6)
        }
        Uh42Nil -> v1
    }
}

pub fn method547(v0: Uh40, v1: Uh52) -> Uh52 {
    case v0  {
        Uh40Cons(v2, v3, v4, v5, v6, v7, v8, v9, v10) -> {
            let v11 = method547(v10, v1)
            let v24 =
                case v3  {
                    Us101Original -> {
                        "post"
                    }
                    Us101QuoteOf(v18, v19) -> {
                        "post quote"
                    }
                    Us101ReplyTo(v14) -> {
                        "post reply"
                    }
                    Us101RepostOf(v16) -> {
                        "post repost"
                    }
                }
            let v25 = "class"
            let v27 = Uh51Cons(v25, v24, Uh51Nil)
            let v28 = "div"
            let v31 = Uh51Cons(v25, "row", Uh51Nil)
            let v34 = Uh51Cons(v25, "avatar", Uh51Nil)
            let v35 = v9 == ""
            let v50 =
                case v35 {
                    True -> {
                        trusted_504("")
                    }
                    False -> {
                        let v43 = ""
                        let v45 = Uh51Cons("alt", v43, Uh51Nil)
                        let v46 = Uh51Cons("src", v9, v45)
                        let v47 = Uh51Cons("loading", "lazy", v46)
                        let v48 = trusted_504(v43)
                        element_515("img", v47, v48)
                    }
                }
            let v51 = element_515(v28, v34, v50)
            let v54 = Uh51Cons(v25, "content", Uh51Nil)
            let v55 = "p"
            let v59 = v2.l1
            let v60 = { "@" } <> { v59 }
            let v61 = escape_509(v60)
            let v62 = element_515("strong", Uh51Nil, v61)
            let v64 = trusted_504(" · ")
            let v65 = v2.l2
            let v69 = Uh51Cons("datetime", v65, Uh51Nil)
            let v70 = spiral_string_length(v65)
            let v71 = v70 >= 10
            let v74 =
                case v71 {
                    True -> {
                        let v72 = spiral_string_slice(v65, 4, 4)
                        v72 == "-"
                    }
                    False -> False
                }
            let v77 =
                case v74 {
                    True -> {
                        let v75 = spiral_string_slice(v65, 7, 7)
                        v75 == "-"
                    }
                    False -> False
                }
            let v85 =
                case v77 {
                    True -> {
                        let v78 = v70 >= 19
                        let v81 =
                            case v78 {
                                True -> {
                                    let v79 = spiral_string_slice(v65, 10, 10)
                                    v79 == "T"
                                }
                                False -> False
                            }
                        case v81 {
                            True -> {
                                v65 |> string.ends_with("Z")
                            }
                            False -> False
                        }
                    }
                    False -> False
                }
            let v412 =
                case v85 {
                    True -> {
                        let v86 = spiral_string_slice(v65, 0, 1)
                        let v87 = spiral_string_slice(v86, 0, 0)
                        let v88 = v87 == ""
                        let v99 =
                            case v88 {
                                True -> 0
                                False -> {
                                    let v90 = option.from_result(result.map(string.split_once("0123456789", v87), pair.first))
                                    let v91 = closure1(Nil)
                                    let v92 = v90 |> option.map(v91)
                                    let v94 = v92 |> option.unwrap(Us2None)
                                    case v94  {
                                        Us2None -> -1
                                        Us2Some(v95) -> {
                                            bit_array.byte_size(bit_array.from_string(v95))
                                        }
                                    }
                                }
                            }
                        let v100 = spiral_wrap_signed(v99 * 10, 32)
                        let v101 = spiral_string_slice(v86, 1, 1)
                        let v102 = v101 == ""
                        let v113 =
                            case v102 {
                                True -> 0
                                False -> {
                                    let v104 = option.from_result(result.map(string.split_once("0123456789", v101), pair.first))
                                    let v105 = closure1(Nil)
                                    let v106 = v104 |> option.map(v105)
                                    let v108 = v106 |> option.unwrap(Us2None)
                                    case v108  {
                                        Us2None -> -1
                                        Us2Some(v109) -> {
                                            bit_array.byte_size(bit_array.from_string(v109))
                                        }
                                    }
                                }
                            }
                        let v114 = spiral_wrap_signed(v100 + v113, 32)
                        let v115 = spiral_wrap_signed(v114 * 100, 32)
                        let v116 = spiral_string_slice(v65, 2, 3)
                        let v117 = spiral_string_slice(v116, 0, 0)
                        let v118 = v117 == ""
                        let v129 =
                            case v118 {
                                True -> 0
                                False -> {
                                    let v120 = option.from_result(result.map(string.split_once("0123456789", v117), pair.first))
                                    let v121 = closure1(Nil)
                                    let v122 = v120 |> option.map(v121)
                                    let v124 = v122 |> option.unwrap(Us2None)
                                    case v124  {
                                        Us2None -> -1
                                        Us2Some(v125) -> {
                                            bit_array.byte_size(bit_array.from_string(v125))
                                        }
                                    }
                                }
                            }
                        let v130 = spiral_wrap_signed(v129 * 10, 32)
                        let v131 = spiral_string_slice(v116, 1, 1)
                        let v132 = v131 == ""
                        let v143 =
                            case v132 {
                                True -> 0
                                False -> {
                                    let v134 = option.from_result(result.map(string.split_once("0123456789", v131), pair.first))
                                    let v135 = closure1(Nil)
                                    let v136 = v134 |> option.map(v135)
                                    let v138 = v136 |> option.unwrap(Us2None)
                                    case v138  {
                                        Us2None -> -1
                                        Us2Some(v139) -> {
                                            bit_array.byte_size(bit_array.from_string(v139))
                                        }
                                    }
                                }
                            }
                        let v144 = spiral_wrap_signed(v130 + v143, 32)
                        let v145 = spiral_wrap_signed(v115 + v144, 32)
                        let v146 = spiral_string_slice(v65, 5, 6)
                        let v147 = spiral_string_slice(v146, 0, 0)
                        let v148 = v147 == ""
                        let v159 =
                            case v148 {
                                True -> 0
                                False -> {
                                    let v150 = option.from_result(result.map(string.split_once("0123456789", v147), pair.first))
                                    let v151 = closure1(Nil)
                                    let v152 = v150 |> option.map(v151)
                                    let v154 = v152 |> option.unwrap(Us2None)
                                    case v154  {
                                        Us2None -> -1
                                        Us2Some(v155) -> {
                                            bit_array.byte_size(bit_array.from_string(v155))
                                        }
                                    }
                                }
                            }
                        let v160 = spiral_wrap_signed(v159 * 10, 32)
                        let v161 = spiral_string_slice(v146, 1, 1)
                        let v162 = v161 == ""
                        let v173 =
                            case v162 {
                                True -> 0
                                False -> {
                                    let v164 = option.from_result(result.map(string.split_once("0123456789", v161), pair.first))
                                    let v165 = closure1(Nil)
                                    let v166 = v164 |> option.map(v165)
                                    let v168 = v166 |> option.unwrap(Us2None)
                                    case v168  {
                                        Us2None -> -1
                                        Us2Some(v169) -> {
                                            bit_array.byte_size(bit_array.from_string(v169))
                                        }
                                    }
                                }
                            }
                        let v174 = spiral_wrap_signed(v160 + v173, 32)
                        let v175 = spiral_string_slice(v65, 8, 9)
                        let v176 = spiral_string_slice(v175, 0, 0)
                        let v177 = v176 == ""
                        let v188 =
                            case v177 {
                                True -> 0
                                False -> {
                                    let v179 = option.from_result(result.map(string.split_once("0123456789", v176), pair.first))
                                    let v180 = closure1(Nil)
                                    let v181 = v179 |> option.map(v180)
                                    let v183 = v181 |> option.unwrap(Us2None)
                                    case v183  {
                                        Us2None -> -1
                                        Us2Some(v184) -> {
                                            bit_array.byte_size(bit_array.from_string(v184))
                                        }
                                    }
                                }
                            }
                        let v189 = spiral_wrap_signed(v188 * 10, 32)
                        let v190 = spiral_string_slice(v175, 1, 1)
                        let v191 = v190 == ""
                        let v202 =
                            case v191 {
                                True -> 0
                                False -> {
                                    let v193 = option.from_result(result.map(string.split_once("0123456789", v190), pair.first))
                                    let v194 = closure1(Nil)
                                    let v195 = v193 |> option.map(v194)
                                    let v197 = v195 |> option.unwrap(Us2None)
                                    case v197  {
                                        Us2None -> -1
                                        Us2Some(v198) -> {
                                            bit_array.byte_size(bit_array.from_string(v198))
                                        }
                                    }
                                }
                            }
                        let v203 = spiral_wrap_signed(v189 + v202, 32)
                        let v204 = spiral_string_slice(v65, 11, 12)
                        let v205 = spiral_string_slice(v204, 0, 0)
                        let v206 = v205 == ""
                        let v217 =
                            case v206 {
                                True -> 0
                                False -> {
                                    let v208 = option.from_result(result.map(string.split_once("0123456789", v205), pair.first))
                                    let v209 = closure1(Nil)
                                    let v210 = v208 |> option.map(v209)
                                    let v212 = v210 |> option.unwrap(Us2None)
                                    case v212  {
                                        Us2None -> -1
                                        Us2Some(v213) -> {
                                            bit_array.byte_size(bit_array.from_string(v213))
                                        }
                                    }
                                }
                            }
                        let v218 = spiral_wrap_signed(v217 * 10, 32)
                        let v219 = spiral_string_slice(v204, 1, 1)
                        let v220 = v219 == ""
                        let v231 =
                            case v220 {
                                True -> 0
                                False -> {
                                    let v222 = option.from_result(result.map(string.split_once("0123456789", v219), pair.first))
                                    let v223 = closure1(Nil)
                                    let v224 = v222 |> option.map(v223)
                                    let v226 = v224 |> option.unwrap(Us2None)
                                    case v226  {
                                        Us2None -> -1
                                        Us2Some(v227) -> {
                                            bit_array.byte_size(bit_array.from_string(v227))
                                        }
                                    }
                                }
                            }
                        let v232 = spiral_wrap_signed(v218 + v231, 32)
                        let v233 = spiral_wrap_signed(v232 + -4, 32)
                        let v234 = v233 >= 0
                        case v234 {
                            True -> {
                                let v235 = v174 < 1
                                let v237 =
                                    case v235 {
                                        True -> True
                                        False -> {
                                            v174 > 12
                                        }
                                    }
                                let v239 =
                                    case v237 {
                                        True -> True
                                        False -> {
                                            v203 < 1
                                        }
                                    }
                                let v248 =
                                    case v239 {
                                        True -> v65
                                        False -> {
                                            let v240 = int.to_string(v203)
                                            let v241 = { v240 } <> { " de " }
                                            let v242 = spiral_wrap_signed(v174 - 1, 32)
                                            let v243 = spiral_wrap_signed(3 * v242, 32)
                                            let v244 = spiral_wrap_signed(v243 + 3, 32)
                                            let v245 = spiral_wrap_signed(v244 - 1, 32)
                                            let v246 = spiral_string_slice("janfevmarabrmaijunjulagosetoutnovdez", v243, v245)
                                            let v247 = { v241 } <> { v246 }
                                            v247
                                        }
                                    }
                                let v249 = { v248 } <> { " de " }
                                let v250 = int.to_string(v145)
                                let v251 = { v249 } <> { v250 }
                                let v252 = { v251 } <> { ", " }
                                let v253 = v233 < 10
                                let v257 =
                                    case v253 {
                                        True -> {
                                            let v254 = int.to_string(v233)
                                            let v255 = { "0" } <> { v254 }
                                            v255
                                        }
                                        False -> {
                                            int.to_string(v233)
                                        }
                                    }
                                let v258 = { v252 } <> { v257 }
                                let v259 = spiral_string_slice(v65, 13, 18)
                                let v260 = { v258 } <> { v259 }
                                v260
                            }
                            False -> {
                                let v261 = v203 > 1
                                let #(v288, v289, v290) =
                                    case v261 {
                                        True -> {
                                            let v262 = spiral_wrap_signed(v203 - 1, 32)
                                            #(v145, v174, v262)
                                        }
                                        False -> {
                                            let v263 = v174 > 1
                                            case v263 {
                                                True -> {
                                                    let v264 = spiral_wrap_signed(v174 - 1, 32)
                                                    let v265 = v264 == 2
                                                    let v283 =
                                                        case v265 {
                                                            True -> {
                                                                let v266 = v145 % 4
                                                                let v267 = v266 == 0
                                                                let v270 =
                                                                    case v267 {
                                                                        True -> {
                                                                            let v268 = v145 % 100
                                                                            v268 != 0
                                                                        }
                                                                        False -> False
                                                                    }
                                                                let v273 =
                                                                    case v270 {
                                                                        True -> True
                                                                        False -> {
                                                                            let v271 = v145 % 400
                                                                            v271 == 0
                                                                        }
                                                                    }
                                                                case v273 {
                                                                    True -> 29
                                                                    False -> 28
                                                                }
                                                            }
                                                            False -> {
                                                                let v275 = v264 == 4
                                                                let v277 =
                                                                    case v275 {
                                                                        True -> True
                                                                        False -> {
                                                                            v264 == 6
                                                                        }
                                                                    }
                                                                let v279 =
                                                                    case v277 {
                                                                        True -> True
                                                                        False -> {
                                                                            v264 == 9
                                                                        }
                                                                    }
                                                                let v281 =
                                                                    case v279 {
                                                                        True -> True
                                                                        False -> {
                                                                            v264 == 11
                                                                        }
                                                                    }
                                                                case v281 {
                                                                    True -> 30
                                                                    False -> 31
                                                                }
                                                            }
                                                        }
                                                    #(v145, v264, v283)
                                                }
                                                False -> {
                                                    let v284 = spiral_wrap_signed(v145 - 1, 32)
                                                    #(v284, 12, 31)
                                                }
                                            }
                                        }
                                    }
                                let v291 = spiral_wrap_signed(v233 + 24, 32)
                                let v292 = v289 < 1
                                let v294 =
                                    case v292 {
                                        True -> True
                                        False -> {
                                            v289 > 12
                                        }
                                    }
                                let v296 =
                                    case v294 {
                                        True -> True
                                        False -> {
                                            v290 < 1
                                        }
                                    }
                                let v305 =
                                    case v296 {
                                        True -> v65
                                        False -> {
                                            let v297 = int.to_string(v290)
                                            let v298 = { v297 } <> { " de " }
                                            let v299 = spiral_wrap_signed(v289 - 1, 32)
                                            let v300 = spiral_wrap_signed(3 * v299, 32)
                                            let v301 = spiral_wrap_signed(v300 + 3, 32)
                                            let v302 = spiral_wrap_signed(v301 - 1, 32)
                                            let v303 = spiral_string_slice("janfevmarabrmaijunjulagosetoutnovdez", v300, v302)
                                            let v304 = { v298 } <> { v303 }
                                            v304
                                        }
                                    }
                                let v306 = { v305 } <> { " de " }
                                let v307 = int.to_string(v288)
                                let v308 = { v306 } <> { v307 }
                                let v309 = { v308 } <> { ", " }
                                let v310 = v291 < 10
                                let v314 =
                                    case v310 {
                                        True -> {
                                            let v311 = int.to_string(v291)
                                            let v312 = { "0" } <> { v311 }
                                            v312
                                        }
                                        False -> {
                                            int.to_string(v291)
                                        }
                                    }
                                let v315 = { v309 } <> { v314 }
                                let v316 = spiral_string_slice(v65, 13, 18)
                                let v317 = { v315 } <> { v316 }
                                v317
                            }
                        }
                    }
                    False -> {
                        let v321 =
                            case v71 {
                                True -> {
                                    let v319 = spiral_string_slice(v65, 4, 4)
                                    v319 == "-"
                                }
                                False -> False
                            }
                        let v324 =
                            case v321 {
                                True -> {
                                    let v322 = spiral_string_slice(v65, 7, 7)
                                    v322 == "-"
                                }
                                False -> False
                            }
                        let v397 =
                            case v324 {
                                True -> {
                                    let v325 = spiral_string_slice(v65, 5, 6)
                                    let v326 = spiral_string_slice(v325, 0, 0)
                                    let v327 = v326 == ""
                                    let v338 =
                                        case v327 {
                                            True -> 0
                                            False -> {
                                                let v329 = option.from_result(result.map(string.split_once("0123456789", v326), pair.first))
                                                let v330 = closure1(Nil)
                                                let v331 = v329 |> option.map(v330)
                                                let v333 = v331 |> option.unwrap(Us2None)
                                                case v333  {
                                                    Us2None -> -1
                                                    Us2Some(v334) -> {
                                                        bit_array.byte_size(bit_array.from_string(v334))
                                                    }
                                                }
                                            }
                                        }
                                    let v339 = spiral_wrap_signed(v338 * 10, 32)
                                    let v340 = spiral_string_slice(v325, 1, 1)
                                    let v341 = v340 == ""
                                    let v352 =
                                        case v341 {
                                            True -> 0
                                            False -> {
                                                let v343 = option.from_result(result.map(string.split_once("0123456789", v340), pair.first))
                                                let v344 = closure1(Nil)
                                                let v345 = v343 |> option.map(v344)
                                                let v347 = v345 |> option.unwrap(Us2None)
                                                case v347  {
                                                    Us2None -> -1
                                                    Us2Some(v348) -> {
                                                        bit_array.byte_size(bit_array.from_string(v348))
                                                    }
                                                }
                                            }
                                        }
                                    let v353 = spiral_wrap_signed(v339 + v352, 32)
                                    let v354 = spiral_string_slice(v65, 8, 9)
                                    let v355 = spiral_string_slice(v354, 0, 0)
                                    let v356 = v355 == ""
                                    let v367 =
                                        case v356 {
                                            True -> 0
                                            False -> {
                                                let v358 = option.from_result(result.map(string.split_once("0123456789", v355), pair.first))
                                                let v359 = closure1(Nil)
                                                let v360 = v358 |> option.map(v359)
                                                let v362 = v360 |> option.unwrap(Us2None)
                                                case v362  {
                                                    Us2None -> -1
                                                    Us2Some(v363) -> {
                                                        bit_array.byte_size(bit_array.from_string(v363))
                                                    }
                                                }
                                            }
                                        }
                                    let v368 = spiral_wrap_signed(v367 * 10, 32)
                                    let v369 = spiral_string_slice(v354, 1, 1)
                                    let v370 = v369 == ""
                                    let v381 =
                                        case v370 {
                                            True -> 0
                                            False -> {
                                                let v372 = option.from_result(result.map(string.split_once("0123456789", v369), pair.first))
                                                let v373 = closure1(Nil)
                                                let v374 = v372 |> option.map(v373)
                                                let v376 = v374 |> option.unwrap(Us2None)
                                                case v376  {
                                                    Us2None -> -1
                                                    Us2Some(v377) -> {
                                                        bit_array.byte_size(bit_array.from_string(v377))
                                                    }
                                                }
                                            }
                                        }
                                    let v382 = spiral_wrap_signed(v368 + v381, 32)
                                    let v383 = v353 < 1
                                    let v385 =
                                        case v383 {
                                            True -> True
                                            False -> {
                                                v353 > 12
                                            }
                                        }
                                    let v387 =
                                        case v385 {
                                            True -> True
                                            False -> {
                                                v382 < 1
                                            }
                                        }
                                    case v387 {
                                        True -> v65
                                        False -> {
                                            let v388 = int.to_string(v382)
                                            let v389 = { v388 } <> { " de " }
                                            let v390 = spiral_wrap_signed(v353 - 1, 32)
                                            let v391 = spiral_wrap_signed(3 * v390, 32)
                                            let v392 = spiral_wrap_signed(v391 + 3, 32)
                                            let v393 = spiral_wrap_signed(v392 - 1, 32)
                                            let v394 = spiral_string_slice("janfevmarabrmaijunjulagosetoutnovdez", v391, v393)
                                            let v395 = { v389 } <> { v394 }
                                            v395
                                        }
                                    }
                                }
                                False -> v65
                            }
                        let v398 = v397 == v65
                        case v398 {
                            True -> v65
                            False -> {
                                let v399 = { v397 } <> { " de " }
                                let v400 = spiral_string_slice(v65, 0, 3)
                                let v401 = { v399 } <> { v400 }
                                let v402 = v70 >= 19
                                let v405 =
                                    case v402 {
                                        True -> {
                                            let v403 = spiral_string_slice(v65, 10, 10)
                                            v403 == "T"
                                        }
                                        False -> False
                                    }
                                let v409 =
                                    case v405 {
                                        True -> {
                                            let v406 = spiral_string_slice(v65, 11, 18)
                                            let v407 = { ", " } <> { v406 }
                                            v407
                                        }
                                        False -> {
                                            ""
                                        }
                                    }
                                let v410 = { v401 } <> { v409 }
                                v410
                            }
                        }
                    }
                }
            let v413 = escape_509(v412)
            let v414 = element_515("time", v69, v413)
            let v416 = Uh52Cons(v414, Uh52Nil)
            let v417 = Uh52Cons(v64, v416)
            let v418 = Uh52Cons(v62, v417)
            let v419 = concat_548(v418)
            let v420 = element_515(v55, Uh51Nil, v419)
            let v438 =
                case v3  {
                    Us101Original -> {
                        ""
                    }
                    Us101QuoteOf(v429, v430) -> {
                        let v431 = v429 == ""
                        case v431 {
                            True -> {
                                "Quoting"
                            }
                            False -> {
                                let v433 = { "Quoting @" } <> { v429 }
                                v433
                            }
                        }
                    }
                    Us101ReplyTo(v422) -> {
                        ""
                    }
                    Us101RepostOf(v424) -> {
                        let v425 = v424 == ""
                        case v425 {
                            True -> {
                                "Repost of"
                            }
                            False -> {
                                let v427 = { "Repost of @" } <> { v424 }
                                v427
                            }
                        }
                    }
                }
            let v439 = v438 == ""
            let v450 =
                case v439 {
                    True -> Uh50Nil
                    False -> {
                        let v441 = Uh45Text(v438)
                        let v443 = Uh46Cons(v441, Uh46Nil)
                        let v444 = Uh45Strong(v443)
                        let v446 = Uh46Cons(v444, Uh46Nil)
                        let v447 = Us106Paragraph(v446)
                        Uh50Cons(v447, Uh50Nil)
                    }
                }
            let v451 = blocks_html_501(v450)
            let v452 = joined_524(v420, v451)
            let v453 = v2.l3
            let v454 = "&lt;"
            let v455 = "<"
            let v456 = v453 |> string.replace(v454, v455)
            let v457 = "&gt;"
            let v458 = ">"
            let v459 = v456 |> string.replace(v457, v458)
            let v460 = "&quot;"
            let v461 = "\""
            let v462 = v459 |> string.replace(v460, v461)
            let v463 = "&#39;"
            let v464 = "'"
            let v465 = v462 |> string.replace(v463, v464)
            let v466 = "&amp;"
            let v467 = "&"
            let v468 = v465 |> string.replace(v466, v467)
            let v469 = Uh45Text(v468)
            let v471 = Uh46Cons(v469, Uh46Nil)
            let v472 = Us106Paragraph(v471)
            let v474 = Uh50Cons(v472, Uh50Nil)
            let v475 = blocks_html_501(v474)
            let v489 =
                case v3  {
                    Us101RepostOf(v476) -> Uh42Nil
                    _ -> {
                        let v478 = v2.l3
                        let v480 = v478 |> string.starts_with("RT @")
                        let v483 =
                            case v480 {
                                True -> True
                                False -> {
                                    method549(v4, False)
                                }
                            }
                        let v484 = v483 == False
                        case v484 {
                            True -> {
                                method550(v4, Uh42Nil)
                            }
                            False -> Uh42Nil
                        }
                    }
                }
            let v491 = method551(v489, Uh52Nil)
            let v492 = concat_548(v491)
            let v495 = Uh51Cons(v25, "actions", Uh51Nil)
            let v496 = v6 == 0
            let v498 =
                case v496 {
                    True -> {
                        v7 == 0
                    }
                    False -> False
                }
            let v511 =
                case v498 {
                    True -> {
                        trusted_504("")
                    }
                    False -> {
                        let v503 = Uh51Cons(v25, "counts", Uh51Nil)
                        let v504 = int.to_string(v6)
                        let v505 = { v504 } <> { " likes · " }
                        let v506 = int.to_string(v7)
                        let v507 = { v505 } <> { v506 }
                        let v508 = { v507 } <> { " replies" }
                        let v509 = trusted_504(v508)
                        element_515(v55, v503, v509)
                    }
                }
            let v512 = element_515(v28, v495, v511)
            let v513 = v8 == ""
            let v526 =
                case v513 {
                    True -> {
                        trusted_504("")
                    }
                    False -> {
                        let v516 = v8 == "en"
                        case v516 {
                            True -> {
                                trusted_504("")
                            }
                            False -> {
                                let v522 = Uh51Cons(v25, "lang", Uh51Nil)
                                let v523 = escape_509(v8)
                                element_515("span", v522, v523)
                            }
                        }
                    }
                }
            let v551 =
                case v3  {
                    Us101QuoteOf(v527, v528) -> {
                        let v532 = Uh51Cons(v25, "quoted", Uh51Nil)
                        let v533 = { "@" } <> { v527 }
                        let v534 = { v533 } <> { ": " }
                        let v535 = v528 |> string.replace(v454, v455)
                        let v536 = v535 |> string.replace(v457, v458)
                        let v537 = v536 |> string.replace(v460, v461)
                        let v538 = v537 |> string.replace(v463, v464)
                        let v539 = v538 |> string.replace(v466, v467)
                        let v540 = { v534 } <> { v539 }
                        let v541 = Uh45Text(v540)
                        let v543 = Uh46Cons(v541, Uh46Nil)
                        let v544 = Us106Paragraph(v543)
                        let v546 = Uh50Cons(v544, Uh50Nil)
                        let v547 = blocks_html_501(v546)
                        element_515("blockquote", v532, v547)
                    }
                    _ -> {
                        trusted_504("")
                    }
                }
            let v553 = Uh52Cons(v551, Uh52Nil)
            let v554 = Uh52Cons(v526, v553)
            let v555 = Uh52Cons(v512, v554)
            let v556 = Uh52Cons(v492, v555)
            let v557 = Uh52Cons(v475, v556)
            let v558 = Uh52Cons(v452, v557)
            let v559 = concat_548(v558)
            let v560 = element_515(v28, v54, v559)
            let v561 = joined_524(v51, v560)
            let v562 = element_515(v28, v31, v561)
            let v563 = element_515("article", v27, v562)
            Uh52Cons(v563, v11)
        }
        Uh40Nil -> v1
    }
}

pub fn method553(v0: Uh3, v1: String) -> String {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = v1 == ""
            let v7 =
                case v4 {
                    True -> v2
                    False -> {
                        let v5 = { v1 } <> { "." }
                        let v6 = { v5 } <> { v2 }
                        v6
                    }
                }
            method553(v3, v7)
        }
        Uh3Nil -> v1
    }
}

pub fn method554(v0: Uh13, v1: Uh3) -> Uh3 {
    case v0  {
        Uh13Cons(v2, v3) -> {
            let v4 = method554(v3, v1)
            let v5 = int.to_string(v2)
            Uh3Cons(v5, v4)
        }
        Uh13Nil -> v1
    }
}

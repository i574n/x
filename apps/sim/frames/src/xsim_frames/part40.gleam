import gleam/bit_array
import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Uh29, type Uh36, type Us118, Uh29Cons, Uh29Nil, Uh36Nil, Uh3Cons, Uh3Nil, Us110None, Us110Some, Us113Error, Us113Ok, Us118Error, Us118Ok, Us2None, Us2Some, Us3None, Us3Some, Us56Error, Us56Ok, Us72Error, Us72Ok, Us73Closed, Us73Failed, Us73Refused, Us73TimedOut, Us74Error, Us74Ok, Us75Error, Us75Ok, Us76Error, Us76Ok, Us80Error, Us80Ok}
import xsim_frames/part1.{closure1, erlang_term_apply, erlang_term_coerce, spiral_fs_coerce, spiral_fs_read_file, spiral_fs_write_file, spiral_string_slice, spiral_try_call, spiral_wrap_signed}
import xsim_frames/part11.{items_from_300}
import xsim_frames/part15.{method369, method370}
import xsim_frames/part29.{header_value_556}
import xsim_frames/part30.{method581, method582}
import xsim_frames/part39.{included_users_729, method732, method733, with_posts_734}
import xsim_frames/part9.{method257, method258}

pub fn method731(v0: Uh29, v1: String, v2: String, v3: dict.Dict(String, Dynamic), v4: dict.Dict(String, Dynamic), v5: Int, v6: dict.Dict(String, Dynamic), v7: String, v8: Dynamic, v9: Uh3, v10: Dynamic, v11: dict.Dict(String, Nil), v12: Int, v13: Uh36, v14: String, v15: String) -> #(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let #(v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195) =
        case v0  {
            Uh29Cons(v16, v17) -> {
                let v18 = ""
                let v19 = erlang_term_coerce(v18)
                let v20 = "username"
                let v21 = erlang_term_coerce(v20)
                let v22 = erlang_term_coerce(v19)
                let v23 = "maps"
                let v24 = atom.create(v23)
                let v25 = "get"
                let v26 = atom.create(v25)
                let v27 = []
                let v28 = [v22, ..v27]
                let v29 = [v16, ..v28]
                let v30 = [v21, ..v29]
                let v31 = erlang_term_apply(v24, v26, v30)
                let v32 = erlang_term_coerce(v31)
                let v33 = erlang_term_coerce(v32)
                let v34 = v33 |> string.lowercase
                let v35 = dict.get(v3, v34)
                let v36 = method581()
                let v37 = method582()
                let v38 = case v35 { Ok(x) -> v36(x) Error(x) -> v37(x) }
                let v43 =
                    case v38  {
                        Us113Error -> Us110None
                        Us113Ok(v39) -> Us110Some(v39)
                    }
                let v104 =
                    case v43  {
                        Us110None -> True
                        Us110Some(v44) -> {
                            let v45 = []
                            let v46 = erlang_term_coerce(v45)
                            let v47 = "posts"
                            let v48 = erlang_term_coerce(v47)
                            let v49 = erlang_term_coerce(v46)
                            let v50 = atom.create(v23)
                            let v51 = atom.create(v25)
                            let v52 = []
                            let v53 = [v49, ..v52]
                            let v54 = [v16, ..v53]
                            let v55 = [v48, ..v54]
                            let v56 = erlang_term_apply(v50, v51, v55)
                            let v57 = erlang_term_coerce(v56)
                            let v58 = "lists"
                            let v59 = atom.create(v58)
                            let v60 = "reverse"
                            let v61 = atom.create(v60)
                            let v62 = []
                            let v63 = [v57, ..v62]
                            let v64 = erlang_term_apply(v59, v61, v63)
                            let v66 = items_from_300(v64, Uh29Nil)
                            let v68 = method732(v66, Uh3Nil)
                            let v69 = method733(v68, v18)
                            let v70 = []
                            let v71 = erlang_term_coerce(v70)
                            let v72 = erlang_term_coerce(v47)
                            let v73 = erlang_term_coerce(v71)
                            let v74 = atom.create(v23)
                            let v75 = atom.create(v25)
                            let v76 = []
                            let v77 = [v73, ..v76]
                            let v78 = [v44, ..v77]
                            let v79 = [v72, ..v78]
                            let v80 = erlang_term_apply(v74, v75, v79)
                            let v81 = erlang_term_coerce(v80)
                            let v82 = atom.create(v58)
                            let v83 = atom.create(v60)
                            let v84 = []
                            let v85 = [v81, ..v84]
                            let v86 = erlang_term_apply(v82, v83, v85)
                            let v88 = items_from_300(v86, Uh29Nil)
                            let v90 = method732(v88, Uh3Nil)
                            let v91 = method733(v90, v18)
                            let v92 = erlang_term_coerce(v69)
                            let v93 = erlang_term_coerce(v91)
                            let v95 = atom.create("erlang")
                            let v97 = atom.create(">=")
                            let v98 = []
                            let v99 = [v93, ..v98]
                            let v100 = [v92, ..v99]
                            let v101 = erlang_term_apply(v95, v97, v100)
                            erlang_term_coerce(v101)
                        }
                    }
                let v119 =
                    case v104 {
                        True -> {
                            let v105 = erlang_term_coerce(v18)
                            let v106 = erlang_term_coerce(v20)
                            let v107 = erlang_term_coerce(v105)
                            let v108 = atom.create(v23)
                            let v109 = atom.create(v25)
                            let v110 = []
                            let v111 = [v107, ..v110]
                            let v112 = [v16, ..v111]
                            let v113 = [v106, ..v112]
                            let v114 = erlang_term_apply(v108, v109, v113)
                            let v115 = erlang_term_coerce(v114)
                            let v116 = erlang_term_coerce(v115)
                            let v117 = v116 |> string.lowercase
                            dict.insert(v3, v117, v16)
                        }
                        False -> v3
                    }
                let v120 = erlang_term_coerce(v18)
                let v122 = erlang_term_coerce("id")
                let v123 = erlang_term_coerce(v120)
                let v124 = atom.create(v23)
                let v125 = atom.create(v25)
                let v126 = []
                let v127 = [v123, ..v126]
                let v128 = [v16, ..v127]
                let v129 = [v122, ..v128]
                let v130 = erlang_term_apply(v124, v125, v129)
                let v131 = erlang_term_coerce(v130)
                let v132 = "erlang"
                let v133 = atom.create(v132)
                let v135 = atom.create("is_binary")
                let v136 = []
                let v137 = [v131, ..v136]
                let v138 = erlang_term_apply(v133, v135, v137)
                let v139 = erlang_term_coerce(v138)
                let v148 =
                    case v139 {
                        True -> {
                            erlang_term_coerce(v131)
                        }
                        False -> {
                            let v141 = atom.create(v132)
                            let v143 = atom.create("integer_to_binary")
                            let v144 = []
                            let v145 = [v131, ..v144]
                            let v146 = erlang_term_apply(v141, v143, v145)
                            erlang_term_coerce(v146)
                        }
                    }
                let v149 = dict.insert(v4, v148, v16)
                let v150 = with_posts_734(v16, v6)
                method731(v17, v1, v2, v119, v149, v5, v150, v7, v8, v9, v10, v11, v12, v13, v14, v15)
            }
            _ -> {
                let #(v166, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180) =
                    case v0  {
                        Uh29Nil -> #(v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v166, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180)
            }
        }
    #(v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195)
}

pub fn world_of_728(v0: String) -> #(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let v1 = { v0 } <> { ".etf" }
    let v2 = erlang_term_coerce(v1)
    let v3 = "filelib"
    let v4 = atom.create(v3)
    let v5 = "last_modified"
    let v6 = atom.create(v5)
    let v7 = []
    let v8 = [v2, ..v7]
    let v9 = erlang_term_apply(v4, v6, v8)
    let v10 = erlang_term_coerce(v0)
    let v11 = atom.create(v3)
    let v12 = atom.create(v5)
    let v13 = []
    let v14 = [v10, ..v13]
    let v15 = erlang_term_apply(v11, v12, v14)
    let v16 = "erlang"
    let v17 = atom.create(v16)
    let v19 = atom.create(">")
    let v20 = []
    let v21 = [v15, ..v20]
    let v22 = [v9, ..v21]
    let v23 = erlang_term_apply(v17, v19, v22)
    let v24 = erlang_term_coerce(v23)
    let v143 =
        case v24 {
            True -> {
                let v25 = erlang_term_coerce(v1)
                let v26 = "file"
                let v27 = atom.create(v26)
                let v29 = atom.create("read_file")
                let v30 = []
                let v31 = [v25, ..v30]
                let v32 = erlang_term_apply(v27, v29, v31)
                let v33 = erlang_term_coerce(1)
                let v34 = atom.create(v16)
                let v35 = "element"
                let v36 = atom.create(v35)
                let v37 = []
                let v38 = [v32, ..v37]
                let v39 = [v33, ..v38]
                let v40 = erlang_term_apply(v34, v36, v39)
                let v42 = atom.create("ok")
                let v43 = erlang_term_coerce(v42)
                let v44 = v40 == v43
                let v60 =
                    case v44 {
                        True -> {
                            let v45 = erlang_term_coerce(2)
                            let v46 = atom.create(v16)
                            let v47 = atom.create(v35)
                            let v48 = []
                            let v49 = [v32, ..v48]
                            let v50 = [v45, ..v49]
                            let v51 = erlang_term_apply(v46, v47, v50)
                            let v52 = atom.create(v16)
                            let v54 = atom.create("binary_to_term")
                            let v55 = []
                            let v56 = [v51, ..v55]
                            let v57 = erlang_term_apply(v52, v54, v56)
                            Us110Some(v57)
                        }
                        False -> Us110None
                    }
                case v60  {
                    Us110None -> {
                        let v62 = spiral_fs_read_file(v0)
                        let v63 = method369()
                        let v64 = method370()
                        let v65 = case v62 { Ok(x) -> v63(x) Error(x) -> v64(x) }
                        let v78 =
                            case v65  {
                                Us80Error(v75) -> panic as "file_system.read_all_text: file:read_file failed"
                                Us80Ok(v66) -> {
                                    let v67 = bit_array.to_string(v66)
                                    let v68 = method257()
                                    let v69 = method258()
                                    let v70 = case v67 { Ok(x) -> v68(x) Error(x) -> v69(x) }
                                    case v70  {
                                        Us56Error -> panic as "file_system.read_all_text: the file is not UTF-8"
                                        Us56Ok(v71) -> v71
                                    }
                                }
                            }
                        let v79 = erlang_term_coerce(v78)
                        let v81 = atom.create("json")
                        let v83 = atom.create("decode")
                        let v84 = []
                        let v85 = [v79, ..v84]
                        let v86 = erlang_term_apply(v81, v83, v85)
                        let v87 = erlang_term_coerce(v1)
                        let v88 = atom.create(v16)
                        let v90 = atom.create("term_to_binary")
                        let v91 = []
                        let v92 = [v86, ..v91]
                        let v93 = erlang_term_apply(v88, v90, v92)
                        let v94 = atom.create(v26)
                        let v96 = atom.create("write_file")
                        let v97 = []
                        let v98 = [v93, ..v97]
                        let v99 = [v87, ..v98]
                        let _v100 = erlang_term_apply(v94, v96, v99)
                        v86
                    }
                    Us110Some(v61) -> v61
                }
            }
            False -> {
                let v103 = spiral_fs_read_file(v0)
                let v104 = method369()
                let v105 = method370()
                let v106 = case v103 { Ok(x) -> v104(x) Error(x) -> v105(x) }
                let v119 =
                    case v106  {
                        Us80Error(v116) -> panic as "file_system.read_all_text: file:read_file failed"
                        Us80Ok(v107) -> {
                            let v108 = bit_array.to_string(v107)
                            let v109 = method257()
                            let v110 = method258()
                            let v111 = case v108 { Ok(x) -> v109(x) Error(x) -> v110(x) }
                            case v111  {
                                Us56Error -> panic as "file_system.read_all_text: the file is not UTF-8"
                                Us56Ok(v112) -> v112
                            }
                        }
                    }
                let v120 = erlang_term_coerce(v119)
                let v122 = atom.create("json")
                let v124 = atom.create("decode")
                let v125 = []
                let v126 = [v120, ..v125]
                let v127 = erlang_term_apply(v122, v124, v126)
                let v128 = erlang_term_coerce(v1)
                let v129 = atom.create(v16)
                let v131 = atom.create("term_to_binary")
                let v132 = []
                let v133 = [v127, ..v132]
                let v134 = erlang_term_apply(v129, v131, v133)
                let v136 = atom.create("file")
                let v138 = atom.create("write_file")
                let v139 = []
                let v140 = [v134, ..v139]
                let v141 = [v128, ..v140]
                let _v142 = erlang_term_apply(v136, v138, v141)
                v127
            }
        }
    let v145 = erlang_term_coerce("xsim_world")
    let v146 = "persistent_term"
    let v147 = atom.create(v146)
    let v149 = atom.create("put")
    let v150 = []
    let v151 = [v143, ..v150]
    let v152 = [v145, ..v151]
    let _v153 = erlang_term_apply(v147, v149, v152)
    let v154 = atom.create(v16)
    let v156 = atom.create("garbage_collect")
    let v157 = []
    let _v158 = erlang_term_apply(v154, v156, v157)
    let v159 = atom.create(v146)
    let v160 = "get"
    let v161 = atom.create(v160)
    let v162 = []
    let v163 = [v145, ..v162]
    let v164 = erlang_term_apply(v159, v161, v163)
    let v165 = included_users_729(v0, v164)
    let v166 = ""
    let v167 = erlang_term_coerce(v166)
    let v169 = erlang_term_coerce("token")
    let v170 = erlang_term_coerce(v167)
    let v171 = "maps"
    let v172 = atom.create(v171)
    let v173 = atom.create(v160)
    let v174 = []
    let v175 = [v170, ..v174]
    let v176 = [v164, ..v175]
    let v177 = [v169, ..v176]
    let v178 = erlang_term_apply(v172, v173, v177)
    let v179 = erlang_term_coerce(v178)
    let v180 = erlang_term_coerce(v179)
    let v181 = erlang_term_coerce(v166)
    let v183 = erlang_term_coerce("user_token")
    let v184 = erlang_term_coerce(v181)
    let v185 = atom.create(v171)
    let v186 = atom.create(v160)
    let v187 = []
    let v188 = [v184, ..v187]
    let v189 = [v164, ..v188]
    let v190 = [v183, ..v189]
    let v191 = erlang_term_apply(v185, v186, v190)
    let v192 = erlang_term_coerce(v191)
    let v193 = erlang_term_coerce(v192)
    let v194 = erlang_term_coerce(v166)
    let v196 = erlang_term_coerce("now")
    let v197 = erlang_term_coerce(v194)
    let v198 = atom.create(v171)
    let v199 = atom.create(v160)
    let v200 = []
    let v201 = [v197, ..v200]
    let v202 = [v164, ..v201]
    let v203 = [v196, ..v202]
    let v204 = erlang_term_apply(v198, v199, v203)
    let v205 = erlang_term_coerce(v204)
    let v206 = erlang_term_coerce(v205)
    let v207 = dict.new()
    let _v208 = erlang_term_coerce(v166)
    let _v209 = erlang_term_coerce(v166)
    let v210 = dict.new()
    let v211 = erlang_term_coerce(v166)
    let v213 = erlang_term_coerce("me")
    let v214 = erlang_term_coerce(v211)
    let v215 = atom.create(v171)
    let v216 = atom.create(v160)
    let v217 = []
    let v218 = [v214, ..v217]
    let v219 = [v164, ..v218]
    let v220 = [v213, ..v219]
    let v221 = erlang_term_apply(v215, v216, v220)
    let v222 = erlang_term_coerce(v221)
    let v223 = atom.create(v171)
    let v225 = atom.create("new")
    let v226 = []
    let v227 = erlang_term_apply(v223, v225, v226)
    let v229 = erlang_term_coerce("oauth2")
    let v230 = erlang_term_coerce(v227)
    let v231 = atom.create(v171)
    let v232 = atom.create(v160)
    let v233 = []
    let v234 = [v230, ..v233]
    let v235 = [v164, ..v234]
    let v236 = [v229, ..v235]
    let v237 = erlang_term_apply(v231, v232, v236)
    let v238 = erlang_term_coerce(v237)
    let v239 = erlang_term_coerce(v166)
    let v241 = erlang_term_coerce("refresh_token")
    let v242 = erlang_term_coerce(v239)
    let v243 = atom.create(v171)
    let v244 = atom.create(v160)
    let v245 = []
    let v246 = [v242, ..v245]
    let v247 = [v238, ..v246]
    let v248 = [v241, ..v247]
    let v249 = erlang_term_apply(v243, v244, v248)
    let v250 = erlang_term_coerce(v249)
    let v251 = erlang_term_coerce(v250)
    let v253 = erlang_term_coerce("following_page_size")
    let v254 = erlang_term_coerce(100)
    let v255 = atom.create(v171)
    let v256 = atom.create(v160)
    let v257 = []
    let v258 = [v254, ..v257]
    let v259 = [v164, ..v258]
    let v260 = [v253, ..v259]
    let v261 = erlang_term_apply(v255, v256, v260)
    let v262 = erlang_term_coerce(v261)
    let v264 = Uh3Cons(v251, Uh3Nil)
    let #(v267, v268, v269, v270, v271, v272, v273, v274, v275, v276, v277, v278, v279, _v280, v281) = method731(v165, v180, v193, v207, v207, v262, v207, v206, v164, v264, v222, v210, 9001, Uh36Nil, v166, v166)
    let v282 = erlang_term_coerce(v0)
    let v284 = atom.create("filename")
    let v286 = atom.create("dirname")
    let v287 = []
    let v288 = [v282, ..v287]
    let v289 = erlang_term_apply(v284, v286, v288)
    let v291 = atom.create("unicode")
    let v293 = atom.create("characters_to_binary")
    let v294 = []
    let v295 = [v289, ..v294]
    let v296 = erlang_term_apply(v291, v293, v295)
    let v297 = erlang_term_coerce(v296)
    let v298 = { v297 } <> { "/media" }
    #(v267, v268, v269, v270, v271, v272, v273, v274, v275, v276, v277, v278, v279, v298, v281)
}

pub fn received_738(v0: Dynamic, v1: String) -> String {
    let v3 = option.from_result(result.map(string.split_once(v1, "\r\n\r\n"), pair.first))
    let v4 = closure1(Nil)
    let v5 = v3 |> option.map(v4)
    let v7 = v5 |> option.unwrap(Us2None)
    let v11 =
        case v7  {
            Us2None -> -1
            Us2Some(v8) -> {
                bit_array.byte_size(bit_array.from_string(v8))
            }
        }
    let v12 = v11 >= 0
    let v42 =
        case v12 {
            True -> {
                let v13 = erlang_term_coerce(v1)
                let v15 = atom.create("erlang")
                let v17 = atom.create("byte_size")
                let v18 = []
                let v19 = [v13, ..v18]
                let v20 = erlang_term_apply(v15, v17, v19)
                let v21 = erlang_term_coerce(v20)
                let v22 = spiral_wrap_signed(v11 + 4, 32)
                let v23 = spiral_wrap_signed(v11 - 1, 32)
                let v24 = spiral_string_slice(v1, 0, v23)
                let v26 = header_value_556("content-length", v24)
                let #(v27, v28) = case int.parse(string.trim(v26)) { Ok(n) -> #(n, 0) Error(Nil) -> #(0, 1) }
                let v29 = v27 >= -2147483648 && v27 <= 2147483647
                let v30 = v28 == 0
                let v31 = v30 && v29
                let v34 =
                    case v31 {
                        True -> Us3Some(v27)
                        False -> Us3None
                    }
                let v39 =
                    case v34  {
                        Us3None -> 0
                        Us3Some(v35) -> {
                            let v36 = v35 < 0
                            case v36 {
                                True -> 0
                                False -> v35
                            }
                        }
                    }
                let v40 = spiral_wrap_signed(v22 + v39, 32)
                v21 >= v40
            }
            False -> False
        }
    let v117 =
        case v42 {
            True -> {
                ""
            }
            False -> {
                let v44 = erlang_term_coerce(0)
                let v45 = erlang_term_coerce(10000)
                let v47 = atom.create("gen_tcp")
                let v49 = atom.create("recv")
                let v50 = []
                let v51 = [v45, ..v50]
                let v52 = [v44, ..v51]
                let v53 = [v0, ..v52]
                let v54 = erlang_term_apply(v47, v49, v53)
                let v55 = erlang_term_coerce(1)
                let v56 = "erlang"
                let v57 = atom.create(v56)
                let v58 = "element"
                let v59 = atom.create(v58)
                let v60 = []
                let v61 = [v54, ..v60]
                let v62 = [v55, ..v61]
                let v63 = erlang_term_apply(v57, v59, v62)
                let v65 = atom.create("ok")
                let v66 = erlang_term_coerce(v65)
                let v67 = v63 == v66
                let v104 =
                    case v67 {
                        True -> {
                            let v68 = erlang_term_coerce(2)
                            let v69 = atom.create(v56)
                            let v70 = atom.create(v58)
                            let v71 = []
                            let v72 = [v54, ..v71]
                            let v73 = [v68, ..v72]
                            let v74 = erlang_term_apply(v69, v70, v73)
                            Us72Ok(v74)
                        }
                        False -> {
                            let v76 = erlang_term_coerce(2)
                            let v77 = atom.create(v56)
                            let v78 = atom.create(v58)
                            let v79 = []
                            let v80 = [v54, ..v79]
                            let v81 = [v76, ..v80]
                            let v82 = erlang_term_apply(v77, v78, v81)
                            let v84 = atom.create("econnrefused")
                            let v85 = erlang_term_coerce(v84)
                            let v86 = v82 == v85
                            let v102 =
                                case v86 {
                                    True -> Us73Refused
                                    False -> {
                                        let v89 = atom.create("timeout")
                                        let v90 = erlang_term_coerce(v89)
                                        let v91 = v82 == v90
                                        case v91 {
                                            True -> Us73TimedOut
                                            False -> {
                                                let v94 = atom.create("closed")
                                                let v95 = erlang_term_coerce(v94)
                                                let v96 = v82 == v95
                                                case v96 {
                                                    True -> Us73Closed
                                                    False -> {
                                                        let v98 = string.inspect(v82)
                                                        Us73Failed(v98)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            Us72Error(v102)
                        }
                    }
                let v111 =
                    case v104  {
                        Us72Error(v108) -> Us76Error(v108)
                        Us72Ok(v105) -> {
                            let v106 = erlang_term_coerce(v105)
                            Us76Ok(v106)
                        }
                    }
                case v111  {
                    Us76Error(v113) -> {
                        ""
                    }
                    Us76Ok(v112) -> v112
                }
            }
        }
    let v118 = v117 == ""
    case v118 {
        True -> v1
        False -> {
            let v119 = { v1 } <> { v117 }
            received_738(v0, v119)
        }
    }
}

pub fn closure173(capt: #(fn(#(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String), String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String, String, String)) -> fn(Nil) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    fn (dom) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17) = capt
        let v18 = v0(#(v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15))
        let v19 = v18(v16)
        v19(v17)
    }
}

pub fn ok_c174(capt: Nil) -> fn(#(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> Us118 {
    fn (dom) {
        let #(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15) = dom
        Us118Ok(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
    }
}

pub fn error_c175(capt: Nil) -> fn(String) -> Us118 {
    fn (v0) {
        Us118Error(v0)
    }
}

pub fn handled_737(v0: fn(#(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String), v1: String, v2: String, v3: dict.Dict(String, Dynamic), v4: dict.Dict(String, Dynamic), v5: Int, v6: dict.Dict(String, Dynamic), v7: String, v8: Dynamic, v9: Uh3, v10: Dynamic, v11: dict.Dict(String, Nil), v12: Int, v13: Uh36, v14: String, v15: String, v16: String, v17: Dynamic) -> #(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String) {
    let v19 = received_738(v17, "")
    let v21 = option.from_result(result.map(string.split_once(v19, "\r\n\r\n"), pair.first))
    let v22 = closure1(Nil)
    let v23 = v21 |> option.map(v22)
    let v25 = v23 |> option.unwrap(Us2None)
    let v29 =
        case v25  {
            Us2None -> -1
            Us2Some(v26) -> {
                bit_array.byte_size(bit_array.from_string(v26))
            }
        }
    let v30 = v29 >= 0
    let v60 =
        case v30 {
            True -> {
                let v31 = erlang_term_coerce(v19)
                let v33 = atom.create("erlang")
                let v35 = atom.create("byte_size")
                let v36 = []
                let v37 = [v31, ..v36]
                let v38 = erlang_term_apply(v33, v35, v37)
                let v39 = erlang_term_coerce(v38)
                let v40 = spiral_wrap_signed(v29 + 4, 32)
                let v41 = spiral_wrap_signed(v29 - 1, 32)
                let v42 = spiral_string_slice(v19, 0, v41)
                let v44 = header_value_556("content-length", v42)
                let #(v45, v46) = case int.parse(string.trim(v44)) { Ok(n) -> #(n, 0) Error(Nil) -> #(0, 1) }
                let v47 = v45 >= -2147483648 && v45 <= 2147483647
                let v48 = v46 == 0
                let v49 = v48 && v47
                let v52 =
                    case v49 {
                        True -> Us3Some(v45)
                        False -> Us3None
                    }
                let v57 =
                    case v52  {
                        Us3None -> 0
                        Us3Some(v53) -> {
                            let v54 = v53 < 0
                            case v54 {
                                True -> 0
                                False -> v53
                            }
                        }
                    }
                let v58 = spiral_wrap_signed(v40 + v57, 32)
                v39 >= v58
            }
            False -> False
        }
    let #(v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207) =
        case v60 {
            True -> {
                let v61 = closure173(#(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v19))
                let v62 = ok_c174(Nil)
                let v63 = error_c175(Nil)
                let v64 = case spiral_try_call(v61) { Ok(v) -> v62(v) Error(e) -> v63(e) }
                let #(v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147) =
                    case v64  {
                        Us118Error(v81) -> {
                            let v82 = { "xsim serve / a request crashed: " } <> { v81 }
                            let v83 = { v82 } <> { "\n" }
                            let v85 = atom.create("standard_error")
                            let v86 = erlang_term_coerce(v85)
                            let v87 = erlang_term_coerce(v83)
                            let v89 = atom.create("io")
                            let v91 = atom.create("put_chars")
                            let v92 = []
                            let v93 = [v87, ..v92]
                            let v94 = [v86, ..v93]
                            let _v95 = erlang_term_apply(v89, v91, v94)
                            let v96 = { "request failed: " } <> { v81 }
                            let v97 = int.to_string(500)
                            let v98 = { "HTTP/1.1 " } <> { v97 }
                            let v99 = { v98 } <> { " " }
                            let v100 = { v99 } <> { "Internal Server Error" }
                            let v101 = erlang_term_coerce(v96)
                            let v103 = atom.create("erlang")
                            let v105 = atom.create("byte_size")
                            let v106 = []
                            let v107 = [v101, ..v106]
                            let v108 = erlang_term_apply(v103, v105, v107)
                            let v109 = erlang_term_coerce(v108)
                            let v110 = int.to_string(v109)
                            let v111 = { "\r\nContent-Length: " } <> { v110 }
                            let v112 = { "\r\nContent-Type: text/plain; charset=utf-8" } <> { v111 }
                            let v113 = { v112 } <> { "\r\nConnection: close\r\n\r\n" }
                            let v114 = { v100 } <> { v113 }
                            let v115 = { v114 } <> { v96 }
                            #(v115, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
                        }
                        Us118Ok(v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80) -> #(v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80)
                    }
                let v148 = erlang_term_coerce(v132)
                let v150 = atom.create("gen_tcp")
                let v152 = atom.create("send")
                let v153 = []
                let v154 = [v148, ..v153]
                let v155 = [v17, ..v154]
                let v156 = erlang_term_apply(v150, v152, v155)
                let v158 = atom.create("ok")
                let v159 = erlang_term_coerce(v158)
                let v160 = v156 == v159
                let _v192 =
                    case v160 {
                        True -> Us75Ok
                        False -> {
                            let v162 = erlang_term_coerce(2)
                            let v164 = atom.create("erlang")
                            let v166 = atom.create("element")
                            let v167 = []
                            let v168 = [v156, ..v167]
                            let v169 = [v162, ..v168]
                            let v170 = erlang_term_apply(v164, v166, v169)
                            let v172 = atom.create("econnrefused")
                            let v173 = erlang_term_coerce(v172)
                            let v174 = v170 == v173
                            let v190 =
                                case v174 {
                                    True -> Us73Refused
                                    False -> {
                                        let v177 = atom.create("timeout")
                                        let v178 = erlang_term_coerce(v177)
                                        let v179 = v170 == v178
                                        case v179 {
                                            True -> Us73TimedOut
                                            False -> {
                                                let v182 = atom.create("closed")
                                                let v183 = erlang_term_coerce(v182)
                                                let v184 = v170 == v183
                                                case v184 {
                                                    True -> Us73Closed
                                                    False -> {
                                                        let v186 = string.inspect(v170)
                                                        Us73Failed(v186)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            Us75Error(v190)
                        }
                    }
                #(v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147)
            }
            False -> #(v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15)
        }
    let v209 = atom.create("gen_tcp")
    let v211 = atom.create("close")
    let v212 = []
    let v213 = [v17, ..v212]
    let _v214 = erlang_term_apply(v209, v211, v213)
    #(v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207)
}

pub fn served_736(v0: fn(#(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String), v1: String, v2: String, v3: dict.Dict(String, Dynamic), v4: dict.Dict(String, Dynamic), v5: Int, v6: dict.Dict(String, Dynamic), v7: String, v8: Dynamic, v9: Uh3, v10: Dynamic, v11: dict.Dict(String, Nil), v12: Int, v13: Uh36, v14: String, v15: String, v16: String, v17: Dynamic) -> Int {
    let v19 = atom.create("infinity")
    let v20 = erlang_term_coerce(v19)
    let v22 = atom.create("gen_tcp")
    let v24 = atom.create("accept")
    let v25 = []
    let v26 = [v20, ..v25]
    let v27 = [v17, ..v26]
    let v28 = erlang_term_apply(v22, v24, v27)
    let v29 = erlang_term_coerce(1)
    let v30 = "erlang"
    let v31 = atom.create(v30)
    let v32 = "element"
    let v33 = atom.create(v32)
    let v34 = []
    let v35 = [v28, ..v34]
    let v36 = [v29, ..v35]
    let v37 = erlang_term_apply(v31, v33, v36)
    let v39 = atom.create("ok")
    let v40 = erlang_term_coerce(v39)
    let v41 = v37 == v40
    let v78 =
        case v41 {
            True -> {
                let v42 = erlang_term_coerce(2)
                let v43 = atom.create(v30)
                let v44 = atom.create(v32)
                let v45 = []
                let v46 = [v28, ..v45]
                let v47 = [v42, ..v46]
                let v48 = erlang_term_apply(v43, v44, v47)
                Us72Ok(v48)
            }
            False -> {
                let v50 = erlang_term_coerce(2)
                let v51 = atom.create(v30)
                let v52 = atom.create(v32)
                let v53 = []
                let v54 = [v28, ..v53]
                let v55 = [v50, ..v54]
                let v56 = erlang_term_apply(v51, v52, v55)
                let v58 = atom.create("econnrefused")
                let v59 = erlang_term_coerce(v58)
                let v60 = v56 == v59
                let v76 =
                    case v60 {
                        True -> Us73Refused
                        False -> {
                            let v63 = atom.create("timeout")
                            let v64 = erlang_term_coerce(v63)
                            let v65 = v56 == v64
                            case v65 {
                                True -> Us73TimedOut
                                False -> {
                                    let v68 = atom.create("closed")
                                    let v69 = erlang_term_coerce(v68)
                                    let v70 = v56 == v69
                                    case v70 {
                                        True -> Us73Closed
                                        False -> {
                                            let v72 = string.inspect(v56)
                                            Us73Failed(v72)
                                        }
                                    }
                                }
                            }
                        }
                    }
                Us72Error(v76)
            }
        }
    let v84 =
        case v78  {
            Us72Error(v81) -> Us74Error(v81)
            Us72Ok(v79) -> Us74Ok(v79)
        }
    case v84  {
        Us74Error(v102) -> 1
        Us74Ok(v85) -> {
            let #(v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100) = handled_737(v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v85)
            served_736(v0, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v16, v17)
        }
    }
}

pub fn opened_727(v0: fn(#(String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String)) -> fn(String) -> fn(String) -> #(String, String, String, dict.Dict(String, Dynamic), dict.Dict(String, Dynamic), Int, dict.Dict(String, Dynamic), String, Dynamic, Uh3, Dynamic, dict.Dict(String, Nil), Int, Uh36, String, String), v1: String, v2: String, v3: String, v4: Dynamic) -> Int {
    let v6 = atom.create("inet")
    let v8 = atom.create("port")
    let v9 = []
    let v10 = [v4, ..v9]
    let v11 = erlang_term_apply(v6, v8, v10)
    let v12 = erlang_term_coerce(1)
    let v13 = "erlang"
    let v14 = atom.create(v13)
    let v15 = "element"
    let v16 = atom.create(v15)
    let v17 = []
    let v18 = [v11, ..v17]
    let v19 = [v12, ..v18]
    let v20 = erlang_term_apply(v14, v16, v19)
    let v21 = "ok"
    let v22 = atom.create(v21)
    let v23 = erlang_term_coerce(v22)
    let v24 = v20 == v23
    let v61 =
        case v24 {
            True -> {
                let v25 = erlang_term_coerce(2)
                let v26 = atom.create(v13)
                let v27 = atom.create(v15)
                let v28 = []
                let v29 = [v11, ..v28]
                let v30 = [v25, ..v29]
                let v31 = erlang_term_apply(v26, v27, v30)
                Us72Ok(v31)
            }
            False -> {
                let v33 = erlang_term_coerce(2)
                let v34 = atom.create(v13)
                let v35 = atom.create(v15)
                let v36 = []
                let v37 = [v11, ..v36]
                let v38 = [v33, ..v37]
                let v39 = erlang_term_apply(v34, v35, v38)
                let v41 = atom.create("econnrefused")
                let v42 = erlang_term_coerce(v41)
                let v43 = v39 == v42
                let v59 =
                    case v43 {
                        True -> Us73Refused
                        False -> {
                            let v46 = atom.create("timeout")
                            let v47 = erlang_term_coerce(v46)
                            let v48 = v39 == v47
                            case v48 {
                                True -> Us73TimedOut
                                False -> {
                                    let v51 = atom.create("closed")
                                    let v52 = erlang_term_coerce(v51)
                                    let v53 = v39 == v52
                                    case v53 {
                                        True -> Us73Closed
                                        False -> {
                                            let v55 = string.inspect(v39)
                                            Us73Failed(v55)
                                        }
                                    }
                                }
                            }
                        }
                    }
                Us72Error(v59)
            }
        }
    let v66 =
        case v61  {
            Us72Error(v64) -> 0
            Us72Ok(v62) -> {
                erlang_term_coerce(v62)
            }
        }
    let v67 = int.to_string(v66)
    let v68 = spiral_fs_write_file(v2, v67)
    let v69 = spiral_fs_coerce(v68)
    let v70 = atom.create(v21)
    let v71 = v69 == v70
    let v72 = v71 == False
    case v72 {
        True -> panic as "file_system.write_all_text: the write failed"
        False -> Nil
    }
    let #(v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87) = world_of_728(v1)
    served_736(v0, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v3, v4)
}

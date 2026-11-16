import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/erlang/process
import gleam/int
import gleam/otp/actor
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Us45, type Uh29, type Us68, type Us70, type Us71, Uh29Cons, Uh29Nil, Uh3Cons, Uh3Nil, Us2None, Us2Some, Us3None, Us3Some, Us45Crashed, Us45Done, Us45Erred, Us68Swap, Us71FreshLine, Us72Error, Us72Ok, Us73Closed, Us73Failed, Us73Refused, Us73TimedOut, Us74Error, Us74Ok, Us75Error, Us75Ok, Us76Error, Us76Ok, Us77None, Us77Some}
import xsim_frames/part1.{count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, method4, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2, unicode_erlang_characters_to_binary}
import xsim_frames/part11.{method298, method299}
import xsim_frames/part2.{delimited_21, method20}
import xsim_frames/part3.{method56, method57}
import xsim_frames/part9.{hash_text_238}

pub fn closure70(capt: #(String)) -> fn(Uh3) -> #(Us45, String) {
    fn (v1) {
        let #(v0) = capt
        let v3 = method298(v1, Uh29Nil)
        let v4 = []
        let v5 = method299(v3, v4)
        let v6 = erlang_term_coerce(v5)
        let v8 = atom.create("cells")
        let v9 = erlang_term_coerce(v8)
        let v10 = erlang_term_coerce(v9)
        let v11 = erlang_term_coerce(v6)
        let v12 = []
        let v13 = [v11, ..v12]
        let v14 = [v10, ..v13]
        let v15 = erlang_term_tuple(v14)
        let v16 = []
        let v17 = [v15, ..v16]
        let v18 = erlang_term_coerce(v17)
        let v19 = "maps"
        let v20 = atom.create(v19)
        let v22 = atom.create("from_list")
        let v23 = []
        let v24 = [v18, ..v23]
        let v25 = erlang_term_apply(v20, v22, v24)
        let v26 = erlang_term_coerce(v0)
        let v27 = erlang_term_coerce(False)
        let v29 = atom.create("memo")
        let v30 = erlang_term_coerce(v29)
        let v31 = []
        let v32 = [v27, ..v31]
        let v33 = [v30, ..v32]
        let v34 = erlang_term_tuple(v33)
        let v36 = atom.create("root")
        let v37 = erlang_term_coerce(v36)
        let v38 = []
        let v39 = [v26, ..v38]
        let v40 = [v37, ..v39]
        let v41 = erlang_term_tuple(v40)
        let v43 = atom.create("spiral_lib")
        let v44 = erlang_term_coerce(v43)
        let v45 = []
        let v46 = [v26, ..v45]
        let v47 = [v44, ..v46]
        let v48 = erlang_term_tuple(v47)
        let v49 = []
        let v50 = [v34, ..v49]
        let v51 = [v48, ..v50]
        let v52 = [v41, ..v51]
        let v53 = erlang_term_coerce(v52)
        let v55 = atom.create("Elixir.Spiral.Cells.Notebook")
        let v57 = atom.create("evaluate")
        let v58 = []
        let v59 = [v53, ..v58]
        let v60 = [v25, ..v59]
        let v61 = erlang_term_apply(v55, v57, v60)
        let v63 = atom.create("erlang")
        let v65 = atom.create("is_map")
        let v66 = []
        let v67 = [v61, ..v66]
        let v68 = erlang_term_apply(v63, v65, v67)
        let v69 = erlang_term_coerce(v68)
        let #(v179, v180) =
            case v69 {
                True -> {
                    let v71 = method20(v1, 0)
                    let v72 = spiral_wrap_signed(v71 - 1, 32)
                    let v73 = "nil"
                    let v74 = atom.create(v73)
                    let v75 = erlang_term_coerce(v74)
                    let v76 = "status"
                    let v77 = atom.create(v76)
                    let v78 = erlang_term_coerce(v77)
                    let v79 = erlang_term_coerce(v78)
                    let v80 = erlang_term_coerce(v75)
                    let v81 = atom.create(v19)
                    let v82 = "get"
                    let v83 = atom.create(v82)
                    let v84 = []
                    let v85 = [v80, ..v84]
                    let v86 = [v61, ..v85]
                    let v87 = [v79, ..v86]
                    let v88 = erlang_term_apply(v81, v83, v87)
                    let v89 = erlang_term_coerce(v88)
                    let v91 = atom.create("ok")
                    let v92 = erlang_term_coerce(v91)
                    let v93 = v89 == v92
                    let v96 =
                        case v93 {
                            True -> Us45Done
                            False -> Us45Erred
                        }
                    let v97 = atom.create(v73)
                    let v98 = erlang_term_coerce(v97)
                    let v99 = atom.create(v76)
                    let v100 = erlang_term_coerce(v99)
                    let v101 = erlang_term_coerce(v100)
                    let v102 = erlang_term_coerce(v98)
                    let v103 = atom.create(v19)
                    let v104 = atom.create(v82)
                    let v105 = []
                    let v106 = [v102, ..v105]
                    let v107 = [v61, ..v106]
                    let v108 = [v101, ..v107]
                    let v109 = erlang_term_apply(v103, v104, v108)
                    let v110 = erlang_term_coerce(v109)
                    let v111 = atom.create(v19)
                    let v112 = "new"
                    let v113 = atom.create(v112)
                    let v114 = []
                    let v115 = erlang_term_apply(v111, v113, v114)
                    let v117 = atom.create("verdicts")
                    let v118 = erlang_term_coerce(v117)
                    let v119 = erlang_term_coerce(v118)
                    let v120 = erlang_term_coerce(v115)
                    let v121 = atom.create(v19)
                    let v122 = atom.create(v82)
                    let v123 = []
                    let v124 = [v120, ..v123]
                    let v125 = [v61, ..v124]
                    let v126 = [v119, ..v125]
                    let v127 = erlang_term_apply(v121, v122, v126)
                    let v128 = erlang_term_coerce(v127)
                    let v129 = atom.create(v73)
                    let v130 = erlang_term_coerce(v129)
                    let v131 = erlang_term_coerce(v72)
                    let v132 = erlang_term_coerce(v130)
                    let v133 = atom.create(v19)
                    let v134 = atom.create(v82)
                    let v135 = []
                    let v136 = [v132, ..v135]
                    let v137 = [v128, ..v136]
                    let v138 = [v131, ..v137]
                    let v139 = erlang_term_apply(v133, v134, v138)
                    let v140 = erlang_term_coerce(v139)
                    let v141 = atom.create(v19)
                    let v142 = atom.create(v112)
                    let v143 = []
                    let v144 = erlang_term_apply(v141, v142, v143)
                    let v146 = atom.create("outputs")
                    let v147 = erlang_term_coerce(v146)
                    let v148 = erlang_term_coerce(v147)
                    let v149 = erlang_term_coerce(v144)
                    let v150 = atom.create(v19)
                    let v151 = atom.create(v82)
                    let v152 = []
                    let v153 = [v149, ..v152]
                    let v154 = [v61, ..v153]
                    let v155 = [v148, ..v154]
                    let v156 = erlang_term_apply(v150, v151, v155)
                    let v157 = erlang_term_coerce(v156)
                    let v158 = atom.create(v73)
                    let v159 = erlang_term_coerce(v158)
                    let v160 = erlang_term_coerce(v72)
                    let v161 = erlang_term_coerce(v159)
                    let v162 = atom.create(v19)
                    let v163 = atom.create(v82)
                    let v164 = []
                    let v165 = [v161, ..v164]
                    let v166 = [v157, ..v165]
                    let v167 = [v160, ..v166]
                    let v168 = erlang_term_apply(v162, v163, v167)
                    let v169 = erlang_term_coerce(v168)
                    let v170 = []
                    let v171 = [v169, ..v170]
                    let v172 = [v140, ..v171]
                    let v173 = [v110, ..v172]
                    let v174 = erlang_term_tuple(v173)
                    let v175 = string.inspect(v174)
                    #(v96, v175)
                }
                False -> {
                    let v176 = string.inspect(v61)
                    let v177 = { "unexpected " } <> { v176 }
                    #(Us45Erred, v177)
                }
            }
        #(v179, v180)
    }
}

pub fn closure72(capt: #(String)) -> fn(Us68) -> actor.Next(String, Us68) {
    fn (v1) {
        let #(v0) = capt
        case v1  {
            Us68Swap(v2, v3) -> {
                process.send(v3, v0)
                actor.continue(v2)
            }
        }
    }
}

pub fn closure71(capt: Nil) -> fn(String) -> fn(Us68) -> actor.Next(String, Us68) {
    fn (v0) {
        closure72(#(v0))
    }
}

pub fn closure73(capt: Nil) -> fn(Uh3) -> #(Us45, String) {
    fn (v0) {
        #(Us45Crashed, "leak cell did not start for xsim_leak_run")
    }
}

pub fn closure75(capt: #(String)) -> fn(process.Subject(String)) -> Us68 {
    fn (v1) {
        let #(v0) = capt
        Us68Swap(v0, v1)
    }
}

pub fn closure74(capt: #(process.Subject(Us68))) -> fn(Uh3) -> #(Us45, String) {
    fn (v1) {
        let #(v0) = capt
        let v2 = unicode_erlang_characters_to_binary([0])
        let v3 = delimited_21(v2, v1)
        let v4 = hash_text_238(v3)
        let v5 = spiral_string_slice(v4, 0, 11)
        let v6 = closure75(#(v5))
        let v7 = actor.call(v0, 10000, v6)
        let v8 = { v5 } <> { v7 }
        #(Us45Done, v8)
    }
}

pub fn closure76(capt: Nil) -> fn(Uh3) -> #(Us45, String) {
    fn (v0) {
        #(Us45Crashed, "leak cell did not start for xsim_leak_baseline")
    }
}

pub fn closure77(capt: #(String, Dynamic, String, Dynamic)) -> fn(Int) -> Uh3 {
    fn (v4) {
        let #(_v0, _v1, _v2, v3) = capt
        let v5 = erlang_term_coerce(1)
        let v6 = "counters"
        let v7 = atom.create(v6)
        let v8 = "get"
        let v9 = atom.create(v8)
        let v10 = []
        let v11 = [v5, ..v10]
        let v12 = [v3, ..v11]
        let v13 = erlang_term_apply(v7, v9, v12)
        let v14 = erlang_term_coerce(v13)
        let v15 = erlang_term_coerce(2)
        let v16 = atom.create(v6)
        let v17 = atom.create(v8)
        let v18 = []
        let v19 = [v15, ..v18]
        let v20 = [v3, ..v19]
        let v21 = erlang_term_apply(v16, v17, v20)
        let v22 = erlang_term_coerce(v21)
        let v23 = int.to_string(v14)
        let v24 = { "hits=" } <> { v23 }
        let v25 = { v24 } <> { " misses=" }
        let v26 = int.to_string(v22)
        let v27 = { v25 } <> { v26 }
        let v28 = { "  memo " } <> { v27 }
        let v29 = { v28 } <> { " cumulative_after_schedule=" }
        let v30 = int.to_string(v4)
        let v31 = { v29 } <> { v30 }
        Uh3Cons(v31, Uh3Nil)
    }
}

pub fn closure78(capt: Nil) -> fn(Int) -> Uh3 {
    fn (v0) {
        Uh3Nil
    }
}

pub fn method304(v0: Uh3, v1: Uh29) -> Uh29 {
    case v0  {
        Uh3Cons(v2, v3) -> {
            let v4 = method304(v3, v1)
            let v5 = erlang_term_coerce(v2)
            let v7 = atom.create("unicode")
            let v9 = atom.create("characters_to_list")
            let v10 = []
            let v11 = [v5, ..v10]
            let v12 = erlang_term_apply(v7, v9, v11)
            Uh29Cons(v12, v4)
        }
        Uh3Nil -> v1
    }
}

pub fn keep_c81(capt: Nil) -> fn(Dynamic) -> Dynamic {
    fn (v0) {
        v0
    }
}

pub fn gleam_collected_305(v0: process.Selector(Dynamic), v1: String) -> #(Int, String) {
    let v2 = process.selector_receive(v0, 86400000)
    let v4 = atom.create("none")
    let v5 = erlang_term_coerce(v4)
    let v6 = result.unwrap(v2, v5)
    let v7 = erlang_term_coerce(2)
    let v8 = "erlang"
    let v9 = atom.create(v8)
    let v10 = "element"
    let v11 = atom.create(v10)
    let v12 = []
    let v13 = [v6, ..v12]
    let v14 = [v7, ..v13]
    let v15 = erlang_term_apply(v9, v11, v14)
    let v16 = erlang_term_coerce(1)
    let v17 = atom.create(v8)
    let v18 = atom.create(v10)
    let v19 = []
    let v20 = [v15, ..v19]
    let v21 = [v16, ..v20]
    let v22 = erlang_term_apply(v17, v18, v21)
    let v23 = atom.create(v8)
    let v25 = atom.create("atom_to_binary")
    let v26 = []
    let v27 = [v22, ..v26]
    let v28 = erlang_term_apply(v23, v25, v27)
    let v29 = erlang_term_coerce(v28)
    let v30 = v29 == "data"
    case v30 {
        True -> {
            let v31 = erlang_term_coerce(2)
            let v32 = atom.create(v8)
            let v33 = atom.create(v10)
            let v34 = []
            let v35 = [v15, ..v34]
            let v36 = [v31, ..v35]
            let v37 = erlang_term_apply(v32, v33, v36)
            let v38 = erlang_term_coerce(v37)
            let v39 = { v1 } <> { v38 }
            gleam_collected_305(v0, v39)
        }
        False -> {
            let v42 = v29 == "exit_status"
            case v42 {
                True -> {
                    let v43 = erlang_term_coerce(2)
                    let v44 = atom.create(v8)
                    let v45 = atom.create(v10)
                    let v46 = []
                    let v47 = [v15, ..v46]
                    let v48 = [v43, ..v47]
                    let v49 = erlang_term_apply(v44, v45, v48)
                    let v50 = erlang_term_coerce(v49)
                    #(v50, v1)
                }
                False -> gleam_collected_305(v0, v1)
            }
        }
    }
}

pub fn closure80(capt: #(String)) -> fn(Nil) -> String {
    fn (dom) {
        let #(v0) = capt
        let v2 = atom.create("Elixir.Spiral.Cells.CompilerDaemon")
        let v4 = atom.create("port")
        let v5 = []
        let v6 = erlang_term_apply(v2, v4, v5)
        let v7 = erlang_term_coerce(v6)
        let v8 = erlang_term_coerce(1)
        let v9 = erlang_term_coerce(0)
        let v10 = erlang_term_coerce(0)
        let v11 = erlang_term_coerce(127)
        let v12 = []
        let v13 = [v8, ..v12]
        let v14 = [v9, ..v13]
        let v15 = [v10, ..v14]
        let v16 = [v11, ..v15]
        let v17 = erlang_term_tuple(v16)
        let v18 = erlang_term_coerce(v7)
        let v19 = "binary"
        let v20 = atom.create(v19)
        let v21 = erlang_term_coerce(v20)
        let v23 = atom.create("line")
        let v24 = erlang_term_coerce(v23)
        let v26 = atom.create("packet")
        let v27 = erlang_term_coerce(v26)
        let v28 = []
        let v29 = [v24, ..v28]
        let v30 = [v27, ..v29]
        let v31 = erlang_term_tuple(v30)
        let v32 = "false"
        let v33 = atom.create(v32)
        let v34 = erlang_term_coerce(v33)
        let v36 = atom.create("active")
        let v37 = erlang_term_coerce(v36)
        let v38 = []
        let v39 = [v34, ..v38]
        let v40 = [v37, ..v39]
        let v41 = erlang_term_tuple(v40)
        let v42 = erlang_term_coerce(8000000)
        let v44 = atom.create("packet_size")
        let v45 = erlang_term_coerce(v44)
        let v46 = []
        let v47 = [v42, ..v46]
        let v48 = [v45, ..v47]
        let v49 = erlang_term_tuple(v48)
        let v50 = []
        let v51 = [v49, ..v50]
        let v52 = [v41, ..v51]
        let v53 = [v31, ..v52]
        let v54 = [v21, ..v53]
        let v55 = erlang_term_coerce(v54)
        let v56 = erlang_term_coerce(1000)
        let v57 = "gen_tcp"
        let v58 = atom.create(v57)
        let v60 = atom.create("connect")
        let v61 = []
        let v62 = [v56, ..v61]
        let v63 = [v55, ..v62]
        let v64 = [v18, ..v63]
        let v65 = [v17, ..v64]
        let v66 = erlang_term_apply(v58, v60, v65)
        let v67 = erlang_term_coerce(1)
        let v68 = "erlang"
        let v69 = atom.create(v68)
        let v70 = "element"
        let v71 = atom.create(v70)
        let v72 = []
        let v73 = [v66, ..v72]
        let v74 = [v67, ..v73]
        let v75 = erlang_term_apply(v69, v71, v74)
        let v76 = "ok"
        let v77 = atom.create(v76)
        let v78 = erlang_term_coerce(v77)
        let v79 = v75 == v78
        let v116 =
            case v79 {
                True -> {
                    let v80 = erlang_term_coerce(2)
                    let v81 = atom.create(v68)
                    let v82 = atom.create(v70)
                    let v83 = []
                    let v84 = [v66, ..v83]
                    let v85 = [v80, ..v84]
                    let v86 = erlang_term_apply(v81, v82, v85)
                    Us72Ok(v86)
                }
                False -> {
                    let v88 = erlang_term_coerce(2)
                    let v89 = atom.create(v68)
                    let v90 = atom.create(v70)
                    let v91 = []
                    let v92 = [v66, ..v91]
                    let v93 = [v88, ..v92]
                    let v94 = erlang_term_apply(v89, v90, v93)
                    let v96 = atom.create("econnrefused")
                    let v97 = erlang_term_coerce(v96)
                    let v98 = v94 == v97
                    let v114 =
                        case v98 {
                            True -> Us73Refused
                            False -> {
                                let v101 = atom.create("timeout")
                                let v102 = erlang_term_coerce(v101)
                                let v103 = v94 == v102
                                case v103 {
                                    True -> Us73TimedOut
                                    False -> {
                                        let v106 = atom.create("closed")
                                        let v107 = erlang_term_coerce(v106)
                                        let v108 = v94 == v107
                                        case v108 {
                                            True -> Us73Closed
                                            False -> {
                                                let v110 = string.inspect(v94)
                                                Us73Failed(v110)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    Us72Error(v114)
                }
            }
        let v122 =
            case v116  {
                Us72Error(v119) -> Us74Error(v119)
                Us72Ok(v117) -> Us74Ok(v117)
            }
        let v251 =
            case v122  {
                Us74Error(v248) -> {
                    ""
                }
                Us74Ok(v123) -> {
                    let v125 = erlang_term_coerce("hello\n")
                    let v126 = atom.create(v57)
                    let v128 = atom.create("send")
                    let v129 = []
                    let v130 = [v125, ..v129]
                    let v131 = [v123, ..v130]
                    let v132 = erlang_term_apply(v126, v128, v131)
                    let v133 = atom.create(v76)
                    let v134 = erlang_term_coerce(v133)
                    let v135 = v132 == v134
                    let _v165 =
                        case v135 {
                            True -> Us75Ok
                            False -> {
                                let v137 = erlang_term_coerce(2)
                                let v138 = atom.create(v68)
                                let v139 = atom.create(v70)
                                let v140 = []
                                let v141 = [v132, ..v140]
                                let v142 = [v137, ..v141]
                                let v143 = erlang_term_apply(v138, v139, v142)
                                let v145 = atom.create("econnrefused")
                                let v146 = erlang_term_coerce(v145)
                                let v147 = v143 == v146
                                let v163 =
                                    case v147 {
                                        True -> Us73Refused
                                        False -> {
                                            let v150 = atom.create("timeout")
                                            let v151 = erlang_term_coerce(v150)
                                            let v152 = v143 == v151
                                            case v152 {
                                                True -> Us73TimedOut
                                                False -> {
                                                    let v155 = atom.create("closed")
                                                    let v156 = erlang_term_coerce(v155)
                                                    let v157 = v143 == v156
                                                    case v157 {
                                                        True -> Us73Closed
                                                        False -> {
                                                            let v159 = string.inspect(v143)
                                                            Us73Failed(v159)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                Us75Error(v163)
                            }
                        }
                    let v166 = erlang_term_coerce(0)
                    let v167 = erlang_term_coerce(2000)
                    let v168 = atom.create(v57)
                    let v170 = atom.create("recv")
                    let v171 = []
                    let v172 = [v167, ..v171]
                    let v173 = [v166, ..v172]
                    let v174 = [v123, ..v173]
                    let v175 = erlang_term_apply(v168, v170, v174)
                    let v176 = erlang_term_coerce(1)
                    let v177 = atom.create(v68)
                    let v178 = atom.create(v70)
                    let v179 = []
                    let v180 = [v175, ..v179]
                    let v181 = [v176, ..v180]
                    let v182 = erlang_term_apply(v177, v178, v181)
                    let v183 = atom.create(v76)
                    let v184 = erlang_term_coerce(v183)
                    let v185 = v182 == v184
                    let v222 =
                        case v185 {
                            True -> {
                                let v186 = erlang_term_coerce(2)
                                let v187 = atom.create(v68)
                                let v188 = atom.create(v70)
                                let v189 = []
                                let v190 = [v175, ..v189]
                                let v191 = [v186, ..v190]
                                let v192 = erlang_term_apply(v187, v188, v191)
                                Us72Ok(v192)
                            }
                            False -> {
                                let v194 = erlang_term_coerce(2)
                                let v195 = atom.create(v68)
                                let v196 = atom.create(v70)
                                let v197 = []
                                let v198 = [v175, ..v197]
                                let v199 = [v194, ..v198]
                                let v200 = erlang_term_apply(v195, v196, v199)
                                let v202 = atom.create("econnrefused")
                                let v203 = erlang_term_coerce(v202)
                                let v204 = v200 == v203
                                let v220 =
                                    case v204 {
                                        True -> Us73Refused
                                        False -> {
                                            let v207 = atom.create("timeout")
                                            let v208 = erlang_term_coerce(v207)
                                            let v209 = v200 == v208
                                            case v209 {
                                                True -> Us73TimedOut
                                                False -> {
                                                    let v212 = atom.create("closed")
                                                    let v213 = erlang_term_coerce(v212)
                                                    let v214 = v200 == v213
                                                    case v214 {
                                                        True -> Us73Closed
                                                        False -> {
                                                            let v216 = string.inspect(v200)
                                                            Us73Failed(v216)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                Us72Error(v220)
                            }
                        }
                    let v236 =
                        case v222  {
                            Us72Error(v233) -> Us76Error(v233)
                            Us72Ok(v223) -> {
                                let v225 = atom.create("string")
                                let v227 = atom.create("trim")
                                let v228 = []
                                let v229 = [v223, ..v228]
                                let v230 = erlang_term_apply(v225, v227, v229)
                                let v231 = erlang_term_coerce(v230)
                                Us76Ok(v231)
                            }
                        }
                    let v237 = atom.create(v57)
                    let v239 = atom.create("close")
                    let v240 = []
                    let v241 = [v123, ..v240]
                    let _v242 = erlang_term_apply(v237, v239, v241)
                    case v236  {
                        Us76Error(v244) -> {
                            ""
                        }
                        Us76Ok(v243) -> v243
                    }
                }
            }
        let v252 = spiral_string_length(v251)
        let v254 = method56(v251, v252, 0)
        let v255 = spiral_wrap_signed(v252 - 1, 32)
        let v256 = spiral_string_slice(v251, v254, v255)
        let v257 = spiral_string_length(v256)
        let v258 = method57(v256, v257)
        let v259 = spiral_string_slice(v256, 0, v258)
        let v260 = v259 == ""
        let v264 =
            case v260 {
                True -> Uh3Nil
                False -> {
                    split_list_2("\t", v259)
                }
            }
        let v280 =
            case v264  {
                Uh3Cons(v265, v266) -> {
                    case v266  {
                        Uh3Cons(v267, v268) -> {
                            case v268  {
                                Uh3Cons(v269, v270) -> {
                                    let v271 = v265 == "spiral-cells"
                                    case v271 {
                                        True -> count_of_text_10(v269)
                                        False -> Us3None
                                    }
                                }
                                _ -> Us3None
                            }
                        }
                        _ -> Us3None
                    }
                }
                _ -> Us3None
            }
        case v280  {
            Us3None -> {
                ""
            }
            Us3Some(v281) -> {
                let v282 = int.to_string(v281)
                let v284 = erlang_term_coerce("pwsh")
                let v286 = atom.create("unicode")
                let v288 = atom.create("characters_to_list")
                let v289 = []
                let v290 = [v284, ..v289]
                let v291 = erlang_term_apply(v286, v288, v290)
                let v293 = atom.create("os")
                let v295 = atom.create("find_executable")
                let v296 = []
                let v297 = [v291, ..v296]
                let v298 = erlang_term_apply(v293, v295, v297)
                let v299 = atom.create(v32)
                let v300 = erlang_term_coerce(v299)
                let v301 = v298 == v300
                let #(v375, v376, v377) =
                    case v301 {
                        True -> {
                            #(False, -1, "")
                        }
                        False -> {
                            let v304 = atom.create("args")
                            let v305 = erlang_term_coerce(v304)
                            let v306 = v0 == ""
                            let v318 =
                                case v306 {
                                    True -> {
                                        let v310 = Uh3Cons("-NoProfile", Uh3Nil)
                                        Uh3Cons("-File", v310)
                                    }
                                    False -> {
                                        let v315 = Uh3Cons("-NoProfile", Uh3Nil)
                                        let v316 = Uh3Cons("-File", v315)
                                        Uh3Cons(v0, v316)
                                    }
                                }
                            let v319 = v282 == ""
                            let v325 =
                                case v319 {
                                    True -> {
                                        Uh3Cons("-Root", v318)
                                    }
                                    False -> {
                                        let v323 = Uh3Cons("-Root", v318)
                                        Uh3Cons(v282, v323)
                                    }
                                }
                            let v327 = method4(v325, Uh3Nil)
                            let v329 = method304(v327, Uh29Nil)
                            let v330 = []
                            let v331 = method299(v329, v330)
                            let v332 = erlang_term_coerce(v331)
                            let v333 = []
                            let v334 = [v332, ..v333]
                            let v335 = [v305, ..v334]
                            let v336 = erlang_term_tuple(v335)
                            let v337 = atom.create(v19)
                            let v338 = erlang_term_coerce(v337)
                            let v340 = atom.create("exit_status")
                            let v341 = erlang_term_coerce(v340)
                            let v343 = atom.create("stderr_to_stdout")
                            let v344 = erlang_term_coerce(v343)
                            let v346 = atom.create("hide")
                            let v347 = erlang_term_coerce(v346)
                            let v349 = atom.create("spawn_executable")
                            let v350 = erlang_term_coerce(v349)
                            let v351 = []
                            let v352 = [v298, ..v351]
                            let v353 = [v350, ..v352]
                            let v354 = erlang_term_tuple(v353)
                            let v355 = []
                            let v356 = [v336, ..v355]
                            let v357 = [v341, ..v356]
                            let v358 = [v338, ..v357]
                            let v359 = [v344, ..v358]
                            let v360 = [v347, ..v359]
                            let v361 = erlang_term_coerce(v360)
                            let v362 = atom.create(v68)
                            let v364 = atom.create("open_port")
                            let v365 = []
                            let v366 = [v361, ..v365]
                            let v367 = [v354, ..v366]
                            let v368 = erlang_term_apply(v362, v364, v367)
                            let v369 = erlang_term_coerce(v368)
                            let v370 = keep_c81(Nil)
                            let v371 = process.select_record(process.new_selector(), v369, 1, v370)
                            let #(v373, v374) = gleam_collected_305(v371, "")
                            #(True, v373, v374)
                        }
                    }
                let v379 =
                    case v375 {
                        True -> {
                            v376 == 0
                        }
                        False -> False
                    }
                let v382 =
                    case v379 {
                        True -> Us2Some(v377)
                        False -> Us2None
                    }
                case v382  {
                    Us2None -> {
                        ""
                    }
                    Us2Some(v383) -> v383
                }
            }
        }
    }
}

pub fn closure79(capt: #(String)) -> fn(process.Subject(Us70)) -> #(Int, Int, Int, Int, Int, Us71, Int, process.Subject(Us70)) {
    fn (v1) {
        let #(v0) = capt
        let v2 = closure80(#(v0))
        let v3 = Us71FreshLine(v2)
        #(0, 0, 0, 0, 0, v3, 1000, v1)
    }
}

pub fn method306(v0: Uh3, v1: Int, v2: Int, v3: Int, v4: Int) -> #(Int, Int, Int, Int) {
    let #(v62, v63, v64, v65) =
        case v0  {
            Uh3Cons(v5, v6) -> {
                let v7 = spiral_string_length(v5)
                let v9 = method56(v5, v7, 0)
                let v10 = spiral_wrap_signed(v7 - 1, 32)
                let v11 = spiral_string_slice(v5, v9, v10)
                let v12 = spiral_string_length(v11)
                let v13 = method57(v11, v12)
                let v14 = spiral_string_slice(v11, 0, v13)
                let v15 = v14 == ""
                let v19 =
                    case v15 {
                        True -> Uh3Nil
                        False -> {
                            split_list_2(" ", v14)
                        }
                    }
                let v38 =
                    case v19  {
                        Uh3Cons(v20, v21) -> {
                            case v21  {
                                Uh3Cons(v22, v23) -> {
                                    case v23  {
                                        Uh3Nil -> {
                                            let v24 = count_of_text_10(v20)
                                            let v25 = count_of_text_10(v22)
                                            case v24  {
                                                Us3Some(v26) -> {
                                                    case v25  {
                                                        Us3Some(v27) -> Us77Some(v26, v27)
                                                        _ -> Us77None
                                                    }
                                                }
                                                _ -> Us77None
                                            }
                                        }
                                        _ -> Us77None
                                    }
                                }
                                _ -> Us77None
                            }
                        }
                        _ -> Us77None
                    }
                let #(v50, v51, v52, v53) =
                    case v38  {
                        Us77Some(v39, v40) -> {
                            let v41 = spiral_wrap_signed(v1 + 1, 32)
                            let v42 = v3 > v39
                            let v43 =
                                case v42 {
                                    True -> v3
                                    False -> v39
                                }
                            let v44 = v4 > v40
                            let v45 =
                                case v44 {
                                    True -> v4
                                    False -> v40
                                }
                            #(v41, v40, v43, v45)
                        }
                        _ -> {
                            let #(v46, v47, v48, v49) =
                                case v38  {
                                    Us77None -> #(v1, v2, v3, v4)
                                    _ -> panic as "spiral: union case ruled out by partial evaluation"
                                }
                            #(v46, v47, v48, v49)
                        }
                    }
                method306(v6, v50, v51, v52, v53)
            }
            _ -> {
                let #(v58, v59, v60, v61) =
                    case v0  {
                        Uh3Nil -> #(v1, v2, v3, v4)
                        _ -> panic as "spiral: union case ruled out by partial evaluation"
                    }
                #(v58, v59, v60, v61)
            }
        }
    #(v62, v63, v64, v65)
}

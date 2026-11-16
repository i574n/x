import gleam/bit_array
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/option
import gleam/pair
import gleam/result
import gleam/string
import xsim_frames/types.{type Uh3, type Us2, type Uh13, type Uh29, type Uh42, type Uh40, type Us108, type Uh52, Uh13Cons, Uh13Nil, Uh29Cons, Uh29Nil, Uh3Cons, Uh3Nil, Uh40Cons, Uh40Nil, Uh42Cons, Uh42Nil, Uh45Strong, Uh45Text, Uh46Cons, Uh46Nil, Uh50Cons, Uh50Nil, Uh51Cons, Uh51Nil, Uh52Cons, Uh52Nil, Us101Original, Us101QuoteOf, Us101ReplyTo, Us101RepostOf, Us105H1, Us106Heading, Us106Paragraph, Us108Markup, Us2None, Us2Some}
import xsim_frames/part1.{closure1, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{items_from_300, method299}
import xsim_frames/part24.{method461}
import xsim_frames/part27.{blocks_html_500, element_514, escape_508, joined_523, markup_text_517, trusted_503}
import xsim_frames/part3.{method56, method57}

pub fn method547(v0: Uh42, v1: Uh52) -> Uh52 {
    case v0  {
        Uh42Cons(v2, v3, v4, v5) -> {
            let v6 = method547(v5, v1)
            let v7 = v3 == "video"
            let v43 =
                case v7 {
                    True -> {
                        let v8 = { "/media/" } <> { v2 }
                        let v13 = ""
                        let v21 = Uh51Cons("src", v8, Uh51Nil)
                        let v22 = Uh51Cons("controls", v13, v21)
                        let v23 = Uh51Cons("preload", "metadata", v22)
                        let v24 = Uh51Cons("playsinline", v13, v23)
                        let v25 = Uh51Cons("loop", v13, v24)
                        let v26 = Uh51Cons("muted", v13, v25)
                        let v27 = Uh51Cons("class", "vid", v26)
                        let v28 = trusted_503(v13)
                        element_514("video", v27, v28)
                    }
                    False -> {
                        let v31 = { "/media/" } <> { v2 }
                        let v37 = Uh51Cons("alt", v4, Uh51Nil)
                        let v38 = Uh51Cons("src", v31, v37)
                        let v39 = Uh51Cons("loading", "lazy", v38)
                        let v41 = trusted_503("")
                        element_514("img", v39, v41)
                    }
                }
            Uh52Cons(v43, v6)
        }
        Uh42Nil -> v1
    }
}

pub fn concat_548(v0: Uh52) -> Us108 {
    case v0  {
        Uh52Cons(v1, v2) -> {
            let v3 = concat_548(v2)
            joined_523(v1, v3)
        }
        Uh52Nil -> {
            Us108Markup("")
        }
    }
}

pub fn method546(v0: Uh40, v1: Uh52) -> Uh52 {
    case v0  {
        Uh40Cons(v2, v3, v4, v5, v6, v7, v8, v9) -> {
            let v10 = method546(v9, v1)
            let v23 =
                case v3  {
                    Us101Original -> {
                        "post"
                    }
                    Us101QuoteOf(v17, v18) -> {
                        "post quote"
                    }
                    Us101ReplyTo(v13) -> {
                        "post reply"
                    }
                    Us101RepostOf(v15) -> {
                        "post repost"
                    }
                }
            let v24 = "class"
            let v26 = Uh51Cons(v24, v23, Uh51Nil)
            let v27 = "div"
            let v30 = Uh51Cons(v24, "row", Uh51Nil)
            let v33 = Uh51Cons(v24, "avatar", Uh51Nil)
            let v34 = ""
            let v35 = trusted_503(v34)
            let v36 = element_514(v27, v33, v35)
            let v39 = Uh51Cons(v24, "content", Uh51Nil)
            let v40 = v2.l1
            let v41 = { "@" } <> { v40 }
            let v42 = v2.l2
            let v43 = spiral_string_length(v42)
            let v44 = v43 >= 10
            let v47 =
                case v44 {
                    True -> {
                        let v45 = spiral_string_slice(v42, 4, 4)
                        v45 == "-"
                    }
                    False -> False
                }
            let v50 =
                case v47 {
                    True -> {
                        let v48 = spiral_string_slice(v42, 7, 7)
                        v48 == "-"
                    }
                    False -> False
                }
            let v123 =
                case v50 {
                    True -> {
                        let v51 = spiral_string_slice(v42, 5, 6)
                        let v52 = spiral_string_slice(v51, 0, 0)
                        let v53 = v52 == ""
                        let v64 =
                            case v53 {
                                True -> 0
                                False -> {
                                    let v55 = option.from_result(result.map(string.split_once("0123456789", v52), pair.first))
                                    let v56 = closure1(Nil)
                                    let v57 = v55 |> option.map(v56)
                                    let v59 = v57 |> option.unwrap(Us2None)
                                    case v59  {
                                        Us2None -> -1
                                        Us2Some(v60) -> {
                                            bit_array.byte_size(bit_array.from_string(v60))
                                        }
                                    }
                                }
                            }
                        let v65 = spiral_wrap_signed(v64 * 10, 32)
                        let v66 = spiral_string_slice(v51, 1, 1)
                        let v67 = v66 == ""
                        let v78 =
                            case v67 {
                                True -> 0
                                False -> {
                                    let v69 = option.from_result(result.map(string.split_once("0123456789", v66), pair.first))
                                    let v70 = closure1(Nil)
                                    let v71 = v69 |> option.map(v70)
                                    let v73 = v71 |> option.unwrap(Us2None)
                                    case v73  {
                                        Us2None -> -1
                                        Us2Some(v74) -> {
                                            bit_array.byte_size(bit_array.from_string(v74))
                                        }
                                    }
                                }
                            }
                        let v79 = spiral_wrap_signed(v65 + v78, 32)
                        let v80 = spiral_string_slice(v42, 8, 9)
                        let v81 = spiral_string_slice(v80, 0, 0)
                        let v82 = v81 == ""
                        let v93 =
                            case v82 {
                                True -> 0
                                False -> {
                                    let v84 = option.from_result(result.map(string.split_once("0123456789", v81), pair.first))
                                    let v85 = closure1(Nil)
                                    let v86 = v84 |> option.map(v85)
                                    let v88 = v86 |> option.unwrap(Us2None)
                                    case v88  {
                                        Us2None -> -1
                                        Us2Some(v89) -> {
                                            bit_array.byte_size(bit_array.from_string(v89))
                                        }
                                    }
                                }
                            }
                        let v94 = spiral_wrap_signed(v93 * 10, 32)
                        let v95 = spiral_string_slice(v80, 1, 1)
                        let v96 = v95 == ""
                        let v107 =
                            case v96 {
                                True -> 0
                                False -> {
                                    let v98 = option.from_result(result.map(string.split_once("0123456789", v95), pair.first))
                                    let v99 = closure1(Nil)
                                    let v100 = v98 |> option.map(v99)
                                    let v102 = v100 |> option.unwrap(Us2None)
                                    case v102  {
                                        Us2None -> -1
                                        Us2Some(v103) -> {
                                            bit_array.byte_size(bit_array.from_string(v103))
                                        }
                                    }
                                }
                            }
                        let v108 = spiral_wrap_signed(v94 + v107, 32)
                        let v109 = v79 < 1
                        let v111 =
                            case v109 {
                                True -> True
                                False -> {
                                    v79 > 12
                                }
                            }
                        let v113 =
                            case v111 {
                                True -> True
                                False -> {
                                    v108 < 1
                                }
                            }
                        case v113 {
                            True -> v42
                            False -> {
                                let v114 = int.to_string(v108)
                                let v115 = { v114 } <> { " de " }
                                let v116 = spiral_wrap_signed(v79 - 1, 32)
                                let v117 = spiral_wrap_signed(3 * v116, 32)
                                let v118 = spiral_wrap_signed(v117 + 3, 32)
                                let v119 = spiral_wrap_signed(v118 - 1, 32)
                                let v120 = spiral_string_slice("janfevmarabrmaijunjulagosetoutnovdez", v117, v119)
                                let v121 = { v115 } <> { v120 }
                                v121
                            }
                        }
                    }
                    False -> v42
                }
            let v124 = { " · " } <> { v123 }
            let v140 =
                case v3  {
                    Us101Original -> v34
                    Us101QuoteOf(v131, v132) -> {
                        let v133 = v131 == ""
                        case v133 {
                            True -> {
                                "Quoting"
                            }
                            False -> {
                                let v135 = { "Quoting @" } <> { v131 }
                                v135
                            }
                        }
                    }
                    Us101ReplyTo(v125) -> v34
                    Us101RepostOf(v126) -> {
                        let v127 = v126 == ""
                        case v127 {
                            True -> {
                                "Repost of"
                            }
                            False -> {
                                let v129 = { "Repost of @" } <> { v126 }
                                v129
                            }
                        }
                    }
                }
            let v141 = v140 == ""
            let v152 =
                case v141 {
                    True -> Uh50Nil
                    False -> {
                        let v143 = Uh45Text(v140)
                        let v145 = Uh46Cons(v143, Uh46Nil)
                        let v146 = Uh45Strong(v145)
                        let v148 = Uh46Cons(v146, Uh46Nil)
                        let v149 = Us106Paragraph(v148)
                        Uh50Cons(v149, Uh50Nil)
                    }
                }
            let v153 = Uh45Text(v41)
            let v155 = Uh46Cons(v153, Uh46Nil)
            let v156 = Uh45Strong(v155)
            let v157 = Uh45Text(v124)
            let v159 = Uh46Cons(v157, Uh46Nil)
            let v160 = Uh46Cons(v156, v159)
            let v161 = Us106Paragraph(v160)
            let v162 = Uh50Cons(v161, v152)
            let v163 = blocks_html_500(v162)
            let v164 = v2.l3
            let v165 = "&lt;"
            let v166 = "<"
            let v167 = v164 |> string.replace(v165, v166)
            let v168 = "&gt;"
            let v169 = ">"
            let v170 = v167 |> string.replace(v168, v169)
            let v171 = "&quot;"
            let v172 = "\""
            let v173 = v170 |> string.replace(v171, v172)
            let v174 = "&#39;"
            let v175 = "'"
            let v176 = v173 |> string.replace(v174, v175)
            let v177 = "&amp;"
            let v178 = "&"
            let v179 = v176 |> string.replace(v177, v178)
            let v180 = Uh45Text(v179)
            let v182 = Uh46Cons(v180, Uh46Nil)
            let v183 = Us106Paragraph(v182)
            let v185 = Uh50Cons(v183, Uh50Nil)
            let v186 = blocks_html_500(v185)
            let v188 = method547(v4, Uh52Nil)
            let v189 = concat_548(v188)
            let v192 = Uh51Cons(v24, "actions", Uh51Nil)
            let v193 = v6 == 0
            let v195 =
                case v193 {
                    True -> {
                        v7 == 0
                    }
                    False -> False
                }
            let v208 =
                case v195 {
                    True -> trusted_503(v34)
                    False -> {
                        let v200 = Uh51Cons(v24, "counts", Uh51Nil)
                        let v201 = int.to_string(v6)
                        let v202 = { v201 } <> { " likes · " }
                        let v203 = int.to_string(v7)
                        let v204 = { v202 } <> { v203 }
                        let v205 = { v204 } <> { " replies" }
                        let v206 = trusted_503(v205)
                        element_514("p", v200, v206)
                    }
                }
            let v209 = element_514(v27, v192, v208)
            let v210 = v8 == ""
            let v221 =
                case v210 {
                    True -> trusted_503(v34)
                    False -> {
                        let v212 = v8 == "en"
                        case v212 {
                            True -> trusted_503(v34)
                            False -> {
                                let v217 = Uh51Cons(v24, "lang", Uh51Nil)
                                let v218 = escape_508(v8)
                                element_514("span", v217, v218)
                            }
                        }
                    }
                }
            let v249 =
                case v3  {
                    Us101QuoteOf(v222, v223) -> {
                        let v224 = { "@" } <> { v222 }
                        let v225 = { v224 } <> { ": " }
                        let v226 = v223 |> string.replace(v165, v166)
                        let v227 = v226 |> string.replace(v168, v169)
                        let v228 = v227 |> string.replace(v171, v172)
                        let v229 = v228 |> string.replace(v174, v175)
                        let v230 = v229 |> string.replace(v177, v178)
                        let v231 = { v225 } <> { v230 }
                        let v235 = Uh51Cons(v24, "quoted", Uh51Nil)
                        let v236 = Uh45Text(v231)
                        let v238 = Uh46Cons(v236, Uh46Nil)
                        let v239 = Us106Paragraph(v238)
                        let v241 = Uh50Cons(v239, Uh50Nil)
                        let v242 = blocks_html_500(v241)
                        let v244 = method547(v5, Uh52Nil)
                        let v245 = concat_548(v244)
                        let v246 = joined_523(v242, v245)
                        element_514("blockquote", v235, v246)
                    }
                    _ -> trusted_503(v34)
                }
            let v251 = Uh52Cons(v249, Uh52Nil)
            let v252 = Uh52Cons(v221, v251)
            let v253 = Uh52Cons(v209, v252)
            let v254 = Uh52Cons(v189, v253)
            let v255 = Uh52Cons(v186, v254)
            let v256 = Uh52Cons(v163, v255)
            let v257 = concat_548(v256)
            let v258 = element_514(v27, v39, v257)
            let v259 = joined_523(v36, v258)
            let v260 = element_514(v27, v30, v259)
            let v261 = element_514("article", v26, v260)
            Uh52Cons(v261, v10)
        }
        Uh40Nil -> v1
    }
}

pub fn method549(v0: Uh52, v1: Uh52) -> Uh52 {
    case v0  {
        Uh52Cons(v2, v3) -> {
            let v4 = method549(v3, v1)
            Uh52Cons(v2, v4)
        }
        Uh52Nil -> v1
    }
}

pub fn method551(v0: Uh3, v1: String) -> String {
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
            method551(v3, v7)
        }
        Uh3Nil -> v1
    }
}

pub fn method552(v0: Uh13, v1: Uh3) -> Uh3 {
    case v0  {
        Uh13Cons(v2, v3) -> {
            let v4 = method552(v3, v1)
            let v5 = int.to_string(v2)
            Uh3Cons(v5, v4)
        }
        Uh13Nil -> v1
    }
}

pub fn link_tail_553(v0: String, v1: String) -> String {
    let v2 = v0 == "down"
    let v5 =
        case v2 {
            True -> {
                ""
            }
            False -> {
                let v4 = { "&d=" } <> { v0 }
                v4
            }
        }
    let v6 = v1 == ""
    let v9 =
        case v6 {
            True -> {
                ""
            }
            False -> {
                let v8 = { "&mix=" } <> { v1 }
                v8
            }
        }
    let v10 = { v5 } <> { v9 }
    v10
}

pub fn next_link_550(v0: String, v1: Uh3, v2: Uh13, v3: String, v4: Uh40) -> String {
    let v5 = ""
    let v6 = method551(v1, v5)
    let v7 = { "f=" } <> { v6 }
    let v8 = { v7 } <> { "&c=" }
    let v10 = method552(v2, Uh3Nil)
    let v11 = method551(v10, v5)
    let v12 = { v8 } <> { v11 }
    case v4  {
        Uh40Nil -> v5
        _ -> {
            let v13 = link_tail_553(v3, v0)
            let v14 = { "\n<a class=\"more\" href=\"/timeline?" } <> { v12 }
            let v15 = { v14 } <> { v13 }
            let v16 = { v15 } <> { "\">next</a>" }
            v16
        }
    }
}

pub fn page_html_499(v0: String, v1: Uh3, v2: String, v3: Uh13, v4: Uh40) -> String {
    let v7 = Uh45Text("Following")
    let v9 = Uh46Cons(v7, Uh46Nil)
    let v10 = Us106Heading(Us105H1, v9)
    let v12 = Uh50Cons(v10, Uh50Nil)
    let v13 = blocks_html_500(v12)
    let v17 = trusted_503("@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800&display=swap');@font-face{font-family:'XSans';src:url(/media/fonts/sans.woff2) format('woff2'),url(/media/fonts/sans.ttf) format('truetype');font-display:swap}body{background:#000;color:rgb(231,233,234);-webkit-font-smoothing:antialiased;font-family:'XSans','Inter',-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:15px;line-height:20px;max-width:600px;margin:0 auto;padding:0}img,video{max-width:100%;height:auto;border-radius:16px;margin:8px 0;display:block}video.vid{width:100%;max-height:600px;background:#000;object-fit:contain}article{border-bottom:1px solid rgb(47,51,54)}article:hover{background:rgba(255,255,255,.03)}.row{display:flex;gap:8px;padding:12px 16px}.avatar{width:40px;height:40px;border-radius:9999px;background:rgb(47,51,54);flex:0 0 40px}.content{flex:1 1 auto;min-width:0}article p{margin:0;white-space:pre-wrap;overflow-wrap:anywhere}.content>p:first-child{color:rgb(113,118,123);font-size:15px;margin:0 0 4px}article strong{color:rgb(231,233,234);font-weight:700;font-size:15px}.actions{min-height:20px;margin:12px 0 0}p.counts{color:rgb(113,118,123);font-size:13px;line-height:20px;margin:0}blockquote.quoted{color:rgb(139,152,165);font-size:14px}.repost{opacity:.6;border-left:3px solid #999;padding-left:.6em}.quoted{border-left:3px solid #48c;margin:.3em 0 .3em .6em;padding-left:.6em}.nav{position:sticky;top:0;z-index:9;background:rgba(0,0,0,.85);backdrop-filter:blur(12px);padding:10px 16px;border-bottom:1px solid rgb(47,51,54);font-size:14px}h1{font-size:20px;font-weight:800;padding:8px 16px;margin:0}a.dir{color:rgb(65,155,239);text-decoration:none;margin-right:1em}")
    let v18 = element_514("style", Uh51Nil, v17)
    let v20 = "class"
    let v21 = "nav"
    let v25 = "/timeline"
    let v27 = Uh51Cons("action", v25, Uh51Nil)
    let v28 = Uh51Cons("method", "get", v27)
    let v29 = Uh51Cons(v20, v21, v28)
    let v31 = "type"
    let v36 = Uh51Cons("name", "from", Uh51Nil)
    let v37 = Uh51Cons(v31, "date", v36)
    let v39 = trusted_503("")
    let v40 = element_514("input", v37, v39)
    let v44 = Uh51Cons(v31, "submit", Uh51Nil)
    let v46 = escape_508("Go to date")
    let v47 = element_514("button", v44, v46)
    let v48 = joined_523(v40, v47)
    let v49 = element_514("form", v29, v48)
    let v51 = Uh51Cons(v20, v21, Uh51Nil)
    let v52 = "a"
    let v53 = "dir"
    let v54 = "href"
    let v56 = Uh51Cons(v54, v25, Uh51Nil)
    let v57 = Uh51Cons(v20, v53, v56)
    let v59 = escape_508("Newest first")
    let v60 = element_514(v52, v57, v59)
    let v63 = Uh51Cons(v54, "/timeline?d=up", Uh51Nil)
    let v64 = Uh51Cons(v20, v53, v63)
    let v66 = escape_508("Oldest first")
    let v67 = element_514(v52, v64, v66)
    let v68 = joined_523(v60, v67)
    let v69 = element_514(v21, v51, v68)
    let v71 = method546(v4, Uh52Nil)
    let v75 = trusted_503("(function(){var io=new IntersectionObserver(function(es){es.forEach(function(e){var v=e.target;if(e.isIntersecting&&e.intersectionRatio>=.5){v.play().catch(function(){})}else{v.pause()}})},{threshold:[0,.5,1]});function scan(){document.querySelectorAll('video.vid').forEach(function(v){if(!v.dataset.io){v.dataset.io='1';io.observe(v)}})}scan();new MutationObserver(scan).observe(document.body,{childList:!0,subtree:!0})})()")
    let v76 = element_514("script", Uh51Nil, v75)
    let v78 = Uh52Cons(v76, Uh52Nil)
    let v79 = method549(v71, v78)
    let v80 = Uh52Cons(v13, v79)
    let v81 = Uh52Cons(v69, v80)
    let v82 = Uh52Cons(v49, v81)
    let v83 = Uh52Cons(v18, v82)
    let v84 = concat_548(v83)
    let v85 = markup_text_517(v84)
    let v86 = next_link_550(v0, v1, v3, v2, v4)
    let v87 = { v85 } <> { v86 }
    let v88 = { v87 } <> { "\n<script>(function(){var busy=!1;function last(){var a=document.querySelectorAll('a.more');return a.length?a[a.length-1]:null}function more(){var a=last();if(!a||busy)return;busy=!0;fetch(a.getAttribute('href')).then(function(r){return r.text()}).then(function(h){var d=new DOMParser().parseFromString(h,'text/html');var fa=1;d.querySelectorAll('article.post').forEach(function(x){var y=document.importNode(x,!0);if(fa){y.dataset.c=a.getAttribute('href');fa=0}a.parentNode.insertBefore(y,a)});var n=d.querySelector('a.more');if(n){a.setAttribute('href',n.getAttribute('href'));busy=!1;check()}else a.remove()}).catch(function(){busy=!1})}var base=location.pathname+location.search;function track(){var q=document.querySelectorAll('article.post[data-c]'),c=base;for(var i=0;i<q.length;i++){if(q[i].getBoundingClientRect().top>80)break;c=q[i].dataset.c}if(c!==location.pathname+location.search)history.replaceState(null,'',c)}function check(){var a=last();if(a&&a.getBoundingClientRect().top<innerHeight*2)more()}addEventListener('scroll',function(){check();track()},{passive:!0});check()})()</script>" }
    v88
}

pub fn method555(v0: String, v1: Uh3, v2: Uh3) -> Uh3 {
    case v1  {
        Uh3Cons(v3, v4) -> {
            let v5 = method555(v0, v4, v2)
            let v6 = v3 |> string.lowercase
            let v7 = v6 |> string.starts_with(v0)
            case v7 {
                True -> Uh3Cons(v3, v5)
                False -> v5
            }
        }
        Uh3Nil -> v2
    }
}

pub fn header_value_554(v0: String, v1: String) -> String {
    let v2 = v0 |> string.lowercase
    let v3 = { v2 } <> { ":" }
    let v4 = v1 == ""
    let v8 =
        case v4 {
            True -> Uh3Nil
            False -> {
                split_list_2("\r\n", v1)
            }
        }
    let v10 = method555(v3, v8, Uh3Nil)
    case v10  {
        Uh3Cons(v11, v12) -> {
            let v13 = spiral_string_length(v3)
            let v14 = spiral_string_length(v11)
            let v15 = spiral_wrap_signed(v14 - v13, 32)
            let v16 = spiral_wrap_signed(v13 + v15, 32)
            let v17 = spiral_wrap_signed(v16 - 1, 32)
            let v18 = spiral_string_slice(v11, v13, v17)
            let v19 = spiral_string_length(v18)
            let v21 = method56(v18, v19, 0)
            let v22 = spiral_wrap_signed(v19 - 1, 32)
            let v23 = spiral_string_slice(v18, v21, v22)
            let v24 = spiral_string_length(v23)
            let v25 = method57(v23, v24)
            spiral_string_slice(v23, 0, v25)
        }
        Uh3Nil -> {
            ""
        }
    }
}

pub fn tx_559(v0: String) -> Dynamic {
    erlang_term_coerce(v0)
}

pub fn cas_key_558(v0: String) -> Dynamic {
    let v2 = atom.create("xsim_media_cas")
    let v3 = erlang_term_coerce(v2)
    let v4 = tx_559(v0)
    let v5 = []
    let v6 = [v4, ..v5]
    let v7 = [v3, ..v6]
    erlang_term_tuple(v7)
}

pub fn call_560(v0: String, v1: String, v2: Uh29) -> Dynamic {
    let v3 = atom.create(v0)
    let v4 = atom.create(v1)
    let v5 = []
    let v6 = method299(v2, v5)
    erlang_term_apply(v3, v4, v6)
}

pub fn text_or_empty_562(v0: Us2) -> String {
    case v0  {
        Us2None -> {
            ""
        }
        Us2Some(v1) -> v1
    }
}

pub fn split_all_564(v0: String, v1: String) -> Dynamic {
    let v4 = tx_559(v0)
    let v5 = tx_559(v1)
    let v7 = atom.create("global")
    let v8 = erlang_term_coerce(v7)
    let v9 = []
    let v10 = [v8, ..v9]
    let v11 = erlang_term_coerce(v10)
    let v13 = Uh29Cons(v11, Uh29Nil)
    let v14 = Uh29Cons(v5, v13)
    let v15 = Uh29Cons(v4, v14)
    call_560("binary", "split", v15)
}

pub fn cas_pair_566(v0: Dynamic) -> Uh29 {
    let v4 = tx_559("\t")
    let v6 = Uh29Cons(v4, Uh29Nil)
    let v7 = Uh29Cons(v0, v6)
    let v8 = call_560("binary", "split", v7)
    let v10 = atom.create("erlang")
    let v12 = atom.create("length")
    let v13 = []
    let v14 = [v8, ..v13]
    let v15 = erlang_term_apply(v10, v12, v14)
    let v16 = erlang_term_coerce(v15)
    let v17 = v16 == 2
    case v17 {
        True -> {
            let v18 = erlang_term_coerce(1)
            let v19 = "lists"
            let v20 = atom.create(v19)
            let v21 = "nth"
            let v22 = atom.create(v21)
            let v23 = []
            let v24 = [v8, ..v23]
            let v25 = [v18, ..v24]
            let v26 = erlang_term_apply(v20, v22, v25)
            let v27 = erlang_term_coerce(2)
            let v28 = atom.create(v19)
            let v29 = atom.create(v21)
            let v30 = []
            let v31 = [v8, ..v30]
            let v32 = [v27, ..v31]
            let v33 = erlang_term_apply(v28, v29, v32)
            let v34 = []
            let v35 = [v33, ..v34]
            let v36 = [v26, ..v35]
            let v37 = erlang_term_tuple(v36)
            Uh29Cons(v37, Uh29Nil)
        }
        False -> Uh29Nil
    }
}

pub fn method565(v0: Uh29, v1: Uh29) -> Uh29 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method565(v3, v1)
            let v5 = cas_pair_566(v2)
            method461(v5, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn cas_table_of_563(v0: String) -> Dynamic {
    let v2 = split_all_564(v0, "\n")
    let v4 = atom.create("lists")
    let v6 = atom.create("reverse")
    let v7 = []
    let v8 = [v2, ..v7]
    let v9 = erlang_term_apply(v4, v6, v8)
    let v11 = items_from_300(v9, Uh29Nil)
    let v13 = method565(v11, Uh29Nil)
    let v16 = []
    let v17 = method299(v13, v16)
    let v18 = erlang_term_coerce(v17)
    let v20 = Uh29Cons(v18, Uh29Nil)
    call_560("maps", "from_list", v20)
}

pub fn cas_load_561(v0: String) -> Dynamic {
    let v1 = erlang_term_coerce(v0)
    let v3 = atom.create("unicode")
    let v5 = atom.create("characters_to_list")
    let v6 = []
    let v7 = [v1, ..v6]
    let v8 = erlang_term_apply(v3, v5, v7)
    let v10 = atom.create("file")
    let v12 = atom.create("read_file")
    let v13 = []
    let v14 = [v8, ..v13]
    let v15 = erlang_term_apply(v10, v12, v14)
    let v16 = erlang_term_coerce(1)
    let v17 = "erlang"
    let v18 = atom.create(v17)
    let v19 = "element"
    let v20 = atom.create(v19)
    let v21 = []
    let v22 = [v15, ..v21]
    let v23 = [v16, ..v22]
    let v24 = erlang_term_apply(v18, v20, v23)
    let v26 = atom.create("ok")
    let v27 = erlang_term_coerce(v26)
    let v28 = v24 == v27
    let v39 =
        case v28 {
            True -> {
                let v29 = erlang_term_coerce(2)
                let v30 = atom.create(v17)
                let v31 = atom.create(v19)
                let v32 = []
                let v33 = [v15, ..v32]
                let v34 = [v29, ..v33]
                let v35 = erlang_term_apply(v30, v31, v34)
                let v36 = erlang_term_coerce(v35)
                Us2Some(v36)
            }
            False -> Us2None
        }
    let v40 = text_or_empty_562(v39)
    let v41 = cas_table_of_563(v40)
    let v44 = cas_key_558(v0)
    let v46 = Uh29Cons(v41, Uh29Nil)
    let v47 = Uh29Cons(v44, v46)
    let _v48 = call_560("persistent_term", "put", v47)
    v41
}

pub fn cas_table_557(v0: String) -> Dynamic {
    let v2 = atom.create("none")
    let v3 = erlang_term_coerce(v2)
    let v6 = cas_key_558(v0)
    let v8 = Uh29Cons(v3, Uh29Nil)
    let v9 = Uh29Cons(v6, v8)
    let v10 = call_560("persistent_term", "get", v9)
    let v11 = v10 == v3
    case v11 {
        True -> cas_load_561(v0)
        False -> v10
    }
}

pub fn cas_url_567(v0: Dynamic, v1: String) -> String {
    let v4 = tx_559(v1)
    let v6 = tx_559("")
    let v8 = Uh29Cons(v6, Uh29Nil)
    let v9 = Uh29Cons(v0, v8)
    let v10 = Uh29Cons(v4, v9)
    let v11 = call_560("maps", "get", v10)
    erlang_term_coerce(v11)
}

pub fn cas_redirect_568(v0: String) -> String {
    let v1 = { "\r\nLocation: " } <> { v0 }
    let v2 = { v1 } <> { "\r\nCache-Control: public, max-age=86400" }
    let v3 = int.to_string(302)
    let v4 = { "HTTP/1.1 " } <> { v3 }
    let v5 = { v4 } <> { " " }
    let v6 = { v5 } <> { "Status" }
    let v8 = erlang_term_coerce("")
    let v10 = atom.create("erlang")
    let v12 = atom.create("byte_size")
    let v13 = []
    let v14 = [v8, ..v13]
    let v15 = erlang_term_apply(v10, v12, v14)
    let v16 = erlang_term_coerce(v15)
    let v17 = int.to_string(v16)
    let v18 = { "\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Length: " } <> { v17 }
    let v19 = { v18 } <> { v2 }
    let v20 = { v19 } <> { "\r\nConnection: close\r\n\r\n" }
    let v21 = { v6 } <> { v20 }
    let v22 = { v21 } <> { "" }
    v22
}

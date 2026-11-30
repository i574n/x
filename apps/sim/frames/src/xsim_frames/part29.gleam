import gleam/dict
import gleam/dynamic.{type Dynamic}
import gleam/erlang/atom
import gleam/int
import gleam/string
import xsim_frames/types.{type Uh3, type Us2, type Uh13, type Uh29, type Uh37, type Uh36, type Uh40, Uh29Cons, Uh29Nil, Uh37Cons, Uh37Nil, Uh3Cons, Uh3Nil, Uh40Nil, Uh45Text, Uh46Cons, Uh46Nil, Uh50Cons, Uh50Nil, Uh51Cons, Uh51Nil, Uh52Cons, Uh52Nil, Us105H1, Us106Heading, Us109None, Us109Some, Us110None, Us110Some, Us2None, Us2Some, Us3None, Us3Some}
import xsim_frames/part1.{count_of_text_10, erlang_term_apply, erlang_term_coerce, erlang_term_tuple, method4, spiral_string_length, spiral_string_slice, spiral_wrap_signed, split_list_2}
import xsim_frames/part11.{items_from_300, method299}
import xsim_frames/part24.{method462}
import xsim_frames/part27.{element_515, escape_509, joined_524, markup_text_518, trusted_504}
import xsim_frames/part28.{blocks_html_501, concat_548, method547, method553, method554}
import xsim_frames/part3.{method56, method57}

pub fn link_tail_555(v0: String, v1: String) -> String {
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

pub fn next_link_552(v0: String, v1: Uh3, v2: Uh13, v3: String, v4: Uh40) -> String {
    let v5 = ""
    let v6 = method553(v1, v5)
    let v7 = { "f=" } <> { v6 }
    let v8 = { v7 } <> { "&c=" }
    let v10 = method554(v2, Uh3Nil)
    let v11 = method553(v10, v5)
    let v12 = { v8 } <> { v11 }
    case v4  {
        Uh40Nil -> v5
        _ -> {
            let v13 = link_tail_555(v3, v0)
            let v14 = { "\n<a class=\"more\" href=\"/timeline?" } <> { v12 }
            let v15 = { v14 } <> { v13 }
            let v16 = { v15 } <> { "\">next</a>" }
            v16
        }
    }
}

pub fn page_html_500(v0: String, v1: Uh3, v2: String, v3: Uh13, v4: Uh40) -> String {
    let v7 = Uh45Text("Following")
    let v9 = Uh46Cons(v7, Uh46Nil)
    let v10 = Us106Heading(Us105H1, v9)
    let v12 = Uh50Cons(v10, Uh50Nil)
    let v13 = blocks_html_501(v12)
    let v17 = trusted_504("@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800&display=swap');@font-face{font-family:'XSans';src:url(/media/fonts/sans.woff2) format('woff2'),url(/media/fonts/sans.ttf) format('truetype');font-display:swap}body{background:#000;color:rgb(231,233,234);-webkit-font-smoothing:antialiased;font-family:'XSans','Inter',-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:15px;line-height:20px;max-width:600px;margin:0 auto;padding:0}img{max-width:100%;height:auto;border-radius:16px;margin:8px 0;display:block}article{border-bottom:1px solid rgb(47,51,54)}article:hover{background:rgba(255,255,255,.03)}.row{display:flex;gap:8px;padding:12px 16px}.avatar{width:40px;height:40px;border-radius:9999px;background:rgb(47,51,54);flex:0 0 40px;overflow:hidden}.avatar img{width:40px;height:40px;margin:0;border-radius:9999px;object-fit:cover}.content{flex:1 1 auto;min-width:0}article p{margin:0;white-space:pre-wrap;overflow-wrap:anywhere}.content>p:first-child{color:rgb(113,118,123);font-size:15px;margin:0 0 4px}article strong{color:rgb(231,233,234);font-weight:700;font-size:15px}.actions{min-height:20px;margin:12px 0 0}p.counts{color:rgb(113,118,123);font-size:13px;line-height:20px;margin:0}blockquote.quoted{color:rgb(139,152,165);font-size:14px}.repost{opacity:.6;border-left:3px solid #999;padding-left:.6em}.quoted{border-left:3px solid #48c;margin:.3em 0 .3em .6em;padding-left:.6em}.nav{position:sticky;top:0;z-index:9;background:rgba(0,0,0,.85);backdrop-filter:blur(12px);padding:10px 16px;border-bottom:1px solid rgb(47,51,54);font-size:14px}h1{font-size:20px;font-weight:800;padding:8px 16px;margin:0}a.dir{color:rgb(65,155,239);text-decoration:none;margin-right:1em}")
    let v18 = element_515("style", Uh51Nil, v17)
    let v20 = "class"
    let v21 = "nav"
    let v25 = "/timeline"
    let v27 = Uh51Cons("action", v25, Uh51Nil)
    let v28 = Uh51Cons("method", "get", v27)
    let v29 = Uh51Cons(v20, v21, v28)
    let v31 = "type"
    let v36 = Uh51Cons("name", "from", Uh51Nil)
    let v37 = Uh51Cons(v31, "date", v36)
    let v39 = trusted_504("")
    let v40 = element_515("input", v37, v39)
    let v44 = Uh51Cons(v31, "submit", Uh51Nil)
    let v46 = escape_509("Go to date")
    let v47 = element_515("button", v44, v46)
    let v48 = joined_524(v40, v47)
    let v49 = element_515("form", v29, v48)
    let v51 = Uh51Cons(v20, v21, Uh51Nil)
    let v52 = "a"
    let v53 = "dir"
    let v54 = "href"
    let v56 = Uh51Cons(v54, v25, Uh51Nil)
    let v57 = Uh51Cons(v20, v53, v56)
    let v59 = escape_509("Newest first")
    let v60 = element_515(v52, v57, v59)
    let v63 = Uh51Cons(v54, "/timeline?d=up", Uh51Nil)
    let v64 = Uh51Cons(v20, v53, v63)
    let v66 = escape_509("Oldest first")
    let v67 = element_515(v52, v64, v66)
    let v68 = joined_524(v60, v67)
    let v69 = element_515(v21, v51, v68)
    let v71 = method547(v4, Uh52Nil)
    let v72 = Uh52Cons(v13, v71)
    let v73 = Uh52Cons(v69, v72)
    let v74 = Uh52Cons(v49, v73)
    let v75 = Uh52Cons(v18, v74)
    let v76 = concat_548(v75)
    let v77 = markup_text_518(v76)
    let v78 = next_link_552(v0, v1, v3, v2, v4)
    let v79 = { v77 } <> { v78 }
    let v80 = { v79 } <> { "\n<script>(function(){var busy=!1;function last(){var a=document.querySelectorAll('a.more');return a.length?a[a.length-1]:null}function more(){var a=last();if(!a||busy)return;busy=!0;fetch(a.getAttribute('href')).then(function(r){return r.text()}).then(function(h){var d=new DOMParser().parseFromString(h,'text/html');var fa=1;d.querySelectorAll('article.post').forEach(function(x){var y=document.importNode(x,!0);if(fa){y.dataset.c=a.getAttribute('href');fa=0}a.parentNode.insertBefore(y,a)});var n=d.querySelector('a.more');if(n){a.setAttribute('href',n.getAttribute('href'));busy=!1;check()}else a.remove()}).catch(function(){busy=!1})}var base=location.pathname+location.search;function track(){var q=document.querySelectorAll('article.post[data-c]'),c=base;for(var i=0;i<q.length;i++){if(q[i].getBoundingClientRect().top>80)break;c=q[i].dataset.c}if(c!==location.pathname+location.search)history.replaceState(null,'',c)}function check(){var a=last();if(a&&a.getBoundingClientRect().top<innerHeight*2)more()}addEventListener('scroll',function(){check();track()},{passive:!0});check()})()</script>" }
    v80
}

pub fn method557(v0: String, v1: Uh3, v2: Uh3) -> Uh3 {
    case v1  {
        Uh3Cons(v3, v4) -> {
            let v5 = method557(v0, v4, v2)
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

pub fn header_value_556(v0: String, v1: String) -> String {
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
    let v10 = method557(v3, v8, Uh3Nil)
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

pub fn tx_561(v0: String) -> Dynamic {
    erlang_term_coerce(v0)
}

pub fn cas_key_560(v0: String) -> Dynamic {
    let v2 = atom.create("xsim_media_cas")
    let v3 = erlang_term_coerce(v2)
    let v4 = tx_561(v0)
    let v5 = []
    let v6 = [v4, ..v5]
    let v7 = [v3, ..v6]
    erlang_term_tuple(v7)
}

pub fn call_562(v0: String, v1: String, v2: Uh29) -> Dynamic {
    let v3 = atom.create(v0)
    let v4 = atom.create(v1)
    let v5 = []
    let v6 = method299(v2, v5)
    erlang_term_apply(v3, v4, v6)
}

pub fn text_or_empty_564(v0: Us2) -> String {
    case v0  {
        Us2None -> {
            ""
        }
        Us2Some(v1) -> v1
    }
}

pub fn split_all_566(v0: String, v1: String) -> Dynamic {
    let v4 = tx_561(v0)
    let v5 = tx_561(v1)
    let v7 = atom.create("global")
    let v8 = erlang_term_coerce(v7)
    let v9 = []
    let v10 = [v8, ..v9]
    let v11 = erlang_term_coerce(v10)
    let v13 = Uh29Cons(v11, Uh29Nil)
    let v14 = Uh29Cons(v5, v13)
    let v15 = Uh29Cons(v4, v14)
    call_562("binary", "split", v15)
}

pub fn cas_pair_568(v0: Dynamic) -> Uh29 {
    let v4 = tx_561("\t")
    let v6 = Uh29Cons(v4, Uh29Nil)
    let v7 = Uh29Cons(v0, v6)
    let v8 = call_562("binary", "split", v7)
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

pub fn method567(v0: Uh29, v1: Uh29) -> Uh29 {
    case v0  {
        Uh29Cons(v2, v3) -> {
            let v4 = method567(v3, v1)
            let v5 = cas_pair_568(v2)
            method462(v5, v4)
        }
        Uh29Nil -> v1
    }
}

pub fn cas_table_of_565(v0: String) -> Dynamic {
    let v2 = split_all_566(v0, "\n")
    let v4 = atom.create("lists")
    let v6 = atom.create("reverse")
    let v7 = []
    let v8 = [v2, ..v7]
    let v9 = erlang_term_apply(v4, v6, v8)
    let v11 = items_from_300(v9, Uh29Nil)
    let v13 = method567(v11, Uh29Nil)
    let v16 = []
    let v17 = method299(v13, v16)
    let v18 = erlang_term_coerce(v17)
    let v20 = Uh29Cons(v18, Uh29Nil)
    call_562("maps", "from_list", v20)
}

pub fn cas_load_563(v0: String) -> Dynamic {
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
    let v40 = text_or_empty_564(v39)
    let v41 = cas_table_of_565(v40)
    let v44 = cas_key_560(v0)
    let v46 = Uh29Cons(v41, Uh29Nil)
    let v47 = Uh29Cons(v44, v46)
    let _v48 = call_562("persistent_term", "put", v47)
    v41
}

pub fn cas_table_559(v0: String) -> Dynamic {
    let v2 = atom.create("none")
    let v3 = erlang_term_coerce(v2)
    let v6 = cas_key_560(v0)
    let v8 = Uh29Cons(v3, Uh29Nil)
    let v9 = Uh29Cons(v6, v8)
    let v10 = call_562("persistent_term", "get", v9)
    let v11 = v10 == v3
    case v11 {
        True -> cas_load_563(v0)
        False -> v10
    }
}

pub fn cas_url_569(v0: Dynamic, v1: String) -> String {
    let v4 = tx_561(v1)
    let v6 = tx_561("")
    let v8 = Uh29Cons(v6, Uh29Nil)
    let v9 = Uh29Cons(v0, v8)
    let v10 = Uh29Cons(v4, v9)
    let v11 = call_562("maps", "get", v10)
    erlang_term_coerce(v11)
}

pub fn cas_redirect_570(v0: String) -> String {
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

pub fn cas_or_local_558(_v0: String, _v1: String, _v2: dict.Dict(String, Dynamic), _v3: dict.Dict(String, Dynamic), _v4: Int, _v5: dict.Dict(String, Dynamic), _v6: String, _v7: Dynamic, _v8: Uh3, _v9: Dynamic, _v10: dict.Dict(String, Nil), _v11: Int, _v12: Uh36, v13: String, _v14: String, v15: String, v16: String) -> String {
    let v17 = { v13 } <> { "-cas.tsv" }
    let v18 = cas_table_559(v17)
    let v19 = cas_url_569(v18, v15)
    let v20 = v19 != ""
    case v20 {
        True -> cas_redirect_570(v19)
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

pub fn method576(v0: Uh37, v1: Uh37) -> Uh37 {
    case v0  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = method576(v4, v1)
            Uh37Cons(v2, v3, v5)
        }
        Uh37Nil -> v1
    }
}

pub fn method577(v0: Uh37, v1: Uh29) -> Uh29 {
    case v0  {
        Uh37Cons(v2, v3, v4) -> {
            let v5 = method577(v4, v1)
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

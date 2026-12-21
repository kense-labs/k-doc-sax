import std;
import doc_sax from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for depth in 6 { for limit in 7 { for wrong in [true, false] { for empty in [true, false] {
        var src = str(""); var want = str("!");
        for i in depth { src.append("<a>"); want.push(97); }
        if empty { src.append("<b/>"); want.append("bb"); } else { src.append("<b>&lt;</b>"); want.append("b<b"); }
        for i in depth { src.append(if wrong && i == 0 { "</x>" } else { "</a>" }); want.push(97); }
        var out: doc_sax::Event[>..] = []; var data = str("!"); var off = 0; let rc = doc_sax::dispatch_events(src, limit, out, data, off);
        let valid = depth < limit && (depth == 0 || !wrong);
        var ok = if valid { data[..] == want[..] && out.len == want.len - 1 } else { data.len == 1 && out.len == 0 && rc == (if depth >= limit { 5 } else { 2 }) };
        if valid && ok { for e, i in out { let d = if i <= depth { i } else if !empty && i == depth + 1 { depth } else { out.len - 1 - i }; let kind = if i <= depth { 1 } else if i >= out.len - 1 - depth { 2 } else { 3 }; if e.kind != kind || e.depth != d || e.lo != i + 1 || e.hi != i + 2 { ok = false; } } }
        law(k, valid, rc == 0, ok); k += 1;
    } } } }
    var txt = str(""); var off2 = 0;
    let crc = doc_sax::collect_text("<r><a>hi</a><b>&amp;</b></r>", 4, txt, off2);
    law(k, true, crc == 0, txt == "hi&" && doc_sax::count_events("<r><a>hi</a><b>&amp;</b></r>", 4) == 8);
}

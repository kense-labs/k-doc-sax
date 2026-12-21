import std;
import doc_sax from "..";
fn main() {
    let src = "<?xml version='1.0'?><feed><!--note--><title a='&quot;'>茶&amp;&#x41;</title><br/><![CDATA[<]]></feed>";
    var out: doc_sax::Event[>..] = []; var data = str(""); var off = 0;
    assert(doc_sax::dispatch_events(src, 2, out, data, off) == 0 && out.len == 8 && data[..] == "feedtitle茶&Atitlebrbr<feed");
    assert(out[2].kind == 3 && data[out[2].lo..out[2].hi] == "茶&A" && out[5].start == out[5].stop);
    assert(doc_sax::sax_diagnostic(doc_sax::dispatch_events("<r><a></r>", 3, out, data, off)) == "mismatched close" && off == 6);
    assert(doc_sax::dispatch_events("<a x='a' x='b'/>", 2, out, data, off) == 3 && off == 9);
    for bad in ["", "<x>&bad;</x>", "<x>&#0;</x>", "<x></x><x/>", "<a a='<'/>", "<a>\xff</a>", "<!DOCTYPE a><a/>"] { assert(doc_sax::dispatch_events(bad, 8, out, data, off) != 0); }
    var other: doc_sax::Event[>..] = []; var buf = str(""); assert(doc_sax::dispatch_events(src, 2, other, buf, off) == 0 && out.len == 8 && buf[..] == data[..]);
    var e4:    doc_sax::Event[>..] = []; var b4 = str(""); assert(doc_sax::dispatch_events("<p>😀</p>", 2, e4, b4, off) == 0 && b4[..] == "p😀p");
    assert(doc_sax::event_data(e4[1], b4) == "😀");
    assert(doc_sax::count_events(src, 2) == 8 && doc_sax::count_events("<r>", 2) == -1);
    var txt = str(""); assert(doc_sax::collect_text(src, 2, txt, off) == 0 && txt == "茶&A<");
    print("E2E OK");
}

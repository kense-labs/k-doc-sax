namespace doc_sax;
import std;
import .internal.markup;
struct Event { kind: i64, depth: i64, start: i64, stop: i64, lo: i64, hi: i64 }
inline fn sax_diagnostic(rc: i64) -> const u8[:] { return markup::message(rc); }
// kind 1 start, 2 end, 3 text. lo..hi selects the element name or decoded text.
fn dispatch_events(s: const u8[:], limit: i64, out: Event[>..]&, data: u8[>..]&, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var buf = str("");
    let rc = markup::parse(s, limit, nodes, attrs, events, buf, offset); if rc != 0 { return rc; }
    for e in events {
        let n = nodes[e.id]; let lo = data.len;
        if e.kind == 3 { data.append(buf[e.lo..e.hi]); } else { data.append(markup::name(s, n)); }
        out.push(Event { kind: e.kind, depth: n.depth, start: e.start, stop: e.stop, lo: lo, hi: data.len });
    }
    return 0;
}

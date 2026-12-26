package unit;

private enum abstract Color(Int) to Int {
    var Alpha = 0xFF000000;
    var Red = 0xFF0000;
}

private var bits = 16;
private var none:Array<Int> = null;

function main() {
    var n = 0;
    while (bits >> 1 > 0 && n < 9) {
        bits = bits >> 1;
        n++;
    }
    assert(n == 4);
    assert(n == 4 && 1 << (n + 27) < 0);
    assert(n == 4 && (Color.Alpha | Color.Red) >>> 16 == 0xFFFF);

    assert(!(none != null && none[0] >> 1 > 0));
    assert(none == null || none[0] >> 1 > 0);
}

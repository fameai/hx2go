package unit;

import haxe.io.Bytes;
import haxe.io.BytesInput;
import haxe.io.Eof;
import haxe.io.Error;
import sys.FileSystem;
import sys.io.File;

function main() {
    var path = "./file-range.txt";
    var bytes = Bytes.ofString("0123456789");

    var output = File.write(path);
    assert(output.writeBytes(bytes, 2, 3) == 3);
    output.writeInput(new BytesInput(bytes));
    #if !interp
    var outside = try { output.writeBytes(bytes, 8, 3); false; } catch (e: Error) { e == OutsideBounds; };
    assert(outside);
    #end
    output.close();
    assert(File.getContent(path) == "2340123456789");

    var input = File.read(path);
    assert(input.readBytes(bytes, 5, 4) == 4);
    assert(bytes.toString() == "0123423409");
    var nothing = try { input.readBytes(bytes, 0, 0); false; } catch (e: Eof) { input.eof(); };
    assert(nothing);
    #if !interp
    outside = try { input.readBytes(bytes, 8, 3); false; } catch (e: Error) { e == OutsideBounds; };
    assert(outside);
    #end
    input.close();

    FileSystem.deleteFile(path);
}

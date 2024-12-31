/**
 * Created on 2024/12/24
 */
import std.os.*
import std.os.posix.*
import std.fs.*
import std.sync.*
import std.time.*


// 此构建脚本是为了等待 c++侧so文件生成后,启动仓颉编译, 否则编译报so文件找不到.
main(): Int64 {
    let cwd = Path(getcwd())
    println(cwd)

    let abi = getEnv("ABI").getOrThrow()
    let lib: Path = (cwd.toCanonical().directoryName?.directoryName?.directoryName?.join("build").join("default").join("intermediates").join("libs").join("default").join(abi)).getOrThrow()
    while (!Directory.exists(lib)) {
        sleep(Duration.second)
    }
    let libSo = lib.join("libjtar_ffi.so")
    while (!File.exists(libSo)) {
        sleep(Duration.second)
    }
    0
}
/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package jtar4cj

@FastNative
foreign {
	func cj_get_c_tar(): Int64
    func cj_set_tar_root_path(ptr: Int64, p: CString): Unit
    func cj_add_tar_path(ptr: Int64, p: CString): Unit
    func cj_si_tar(ptr: Int64, p: CString): Int64
    func cj_si_un_tar(tar_file_name: CString, p: CString): Int64
    func cj_free_c_tar(ptr: Int64): Unit
}

func foreign_cj_get_c_tar(): Int64 {
    return unsafe {
        cj_get_c_tar()
    }
}

func foreign_cj_set_tar_root_path(ptr: Int64, p: String):Unit {
    unsafe {
        let c = LibC.mallocCString(p)
        cj_set_tar_root_path(ptr, c)
        LibC.free(c)
    }
}

func foreign_cj_add_tar_path(ptr: Int64, p: String):Unit {
    unsafe {
        let c = LibC.mallocCString(p)
        cj_add_tar_path(ptr, c)
        LibC.free(c)
    }
}

func foreign_cj_si_tar(ptr: Int64, p: String): Int64 {
    unsafe {
        let c = LibC.mallocCString(p)
        let ret =cj_si_tar(ptr, c)
        LibC.free(c)
        return ret
    }
}

func foreign_cj_si_un_tar(fileName: String, p: String): Int64 {
    unsafe {
        let f = LibC.mallocCString(fileName)
        let c = LibC.mallocCString(p)
        let ret = cj_si_un_tar(f, c)
        LibC.free(f)
        LibC.free(c)
        return ret
    }
}

func foreign_cj_free_c_tar(ptr: Int64): Unit {
    unsafe {
        cj_free_c_tar(ptr)
    }
}

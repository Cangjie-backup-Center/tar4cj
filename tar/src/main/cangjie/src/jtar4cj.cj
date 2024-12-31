/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package jtar4cj

import std.fs.File
import std.fs.Directory
import std.collection.HashSet


/**
 * @brief Tar unpacking and packaging function class.
 * 
 * @version 1.0.0
 * @since 0.53.13
 * @author liyanqing14
 */
public class Tar {
    var rootPath: String // 操作的根路径

    var tarFileName: String // 压缩后的文件名
    var untarFileName: String // 要解压的文件名

    var tarPaths1: HashSet<String>  // 用于存储要进行tar打包的路径 的数组
    var tarPaths2: HashSet<String>  // 用于存储要进行tar打包的路径 的数组
    var untarPath: String = "" // 用于存储要进行untar解包的路径

    let ptr: Int64

    /**
     * @brief Constructor, set root path and tar file name, The absolute path of the tar file is the root path plus the tar file name.
     * 
     * @param rootPath
     * @param fileName
     * @since 0.53.13
     */
    public init(rootPath: String, fileName: String) {
        this.ptr = foreign_cj_get_c_tar()
        this.rootPath = if (Directory.exists(rootPath)) {
            rootPath
        } else {
            Directory.create(rootPath, recursive: true)
            rootPath
        }
        this.tarPaths1= HashSet<String>()
        this.tarPaths2 = HashSet<String>()
        this.tarFileName = "${fileName}.tar"
        this.untarFileName = "${fileName}.tar"
        foreign_cj_set_tar_root_path(this.ptr, rootPath)
    }
    ~init () {
        foreign_cj_free_c_tar(this.ptr)
    }


    /**
     * @brief Set tar file name
     * 
     * @param tarFileName
     * @since 0.53.13
     */
    public func setTarName(tarFileName: String): Unit {
        this.tarFileName = tarFileName
    }


    /**
     * @brief Modify the Untar file name of the unpacking target
     * 
     * @param untarFileName
     * @since 0.53.13
     */
    public func setUntarName(untarFileName: String): Unit {
        this.untarFileName = untarFileName
    }


    /**
     * @brief Modify the Untar folder name of the unpacking target
     * 
     * @param untarPath
     * @since 0.53.13
     */
    public func setUntarPath(untarPath: String): Unit {
        this.untarPath = untarPath
    }


    /**
     * @brief Add a file or directory that requires tar
     * 
     * @param path
     * @since 0.53.13
     */
    public func addTarPath(path: String): Unit {
        if (this.tarPaths2.contains(path)) {
            return
        }
        this.tarPaths1.put(path)
        this.tarPaths2.put(path)
    }

    /**
     * @brief Delete a file or directory that requires tar
     * 
     * @param path
     * @since 0.53.13
     */
    public func delTarPath(path: String) {
        this.tarPaths1.remove(path)
    }

    /**
     * @brief Tar packaging function
     * 
     * @since 0.53.13
     */
    public func tar(): Int64 {
        var isExists: Bool = true
        if (this.tarPaths1.size != 0) {
            // 将所有需要tar的文件或目录传递下去
            for (p in this.tarPaths1) {
                if (Directory.exists(p) || File.exists(p)) {
                    foreign_cj_add_tar_path(this.ptr, p)
                } else {
                    // console.error("目标文件或文件夹 [${p}] 不存在，无法压缩")
                    isExists = false
                }
            }
            this.tarPaths1.clear()
        }
        if(!isExists) {
            return -1
        }
        // 调用底层C代码进行tar (传入最后tar生成的文件的绝对路径名)
        return foreign_cj_si_tar(this.ptr, this.rootPath + "/" + this.tarFileName)
    }

    /**
     * @brief Untar unpacking function
     * 
     * @param path
     * @since 0.53.13
     */
    public func untar(path: String) : Int64 {
        foreign_cj_si_un_tar(this.rootPath + "/" + this.untarFileName, this.rootPath + "/" + path)
    }

}


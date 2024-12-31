
## jtar4cj 包
### Tar类
```cangjie
/*
 * 类名 - Tar
 * 功能 - tar解包和打包功能类
 */
public class Tar  {

    /*
     * 构造函数, 设置根路径和tar文件名, tar文件的绝对路径=根路径/tar文件名
     * 参数 rootPath - 根路径
     * 参数 fileName - tar文件名
     */
    public init init (rootPath: String, fileName: String)

    /*
     * 功能 - 设置tar文件名
     * 
     * 参数 tarFileName - tar文件名 
     * 返回值 Unit - 无返回值
     */
    public func setTarName (tarFileName: String) : Unit

    /*
     * 功能 - 修改解包目标的Untar文件名
     * 
     * 参数 untarFileName - 修改解包的tar文件名
     * 返回值 Unit - 无返回值
     */
    public func setUntarName (untarFileName: String) : Unit

    /*
     * 功能 - 修改解包目标的Untar文件夹名
     * 
     * 参数 untarPath - 解包目标的Untar文件夹名
     * 返回值 Unit - 无返回值
     */
    public func setUntarPath (untarPath: String) : Unit

    /*
     * 功能 - 添加一个需要tar的文件或目录
     * 
     * 参数 path - 需要打包的文件或目录
     * 返回值 Unit - 无返回值
     */
    public func addTarPath (path: String) : Unit

    /*
     * 功能 - 删除一个需要tar的文件或目录
     * 
     * 参数 path - 删除的tar的文件或目录
     * 返回值 Unit - 无返回值
     */
    public func delTarPath (path: String): Unit

    /*
     * 功能 - tar打包功能
     * 
     * 返回值 Int64 - 成功返回0, 失败返回-1
     */
    public func tar () : Int64

    /*
     * 功能 - untar解包功能
     * 
     * 参数 path - 解包的相对于rootPath的相对路径
     * 返回值 Int64 - 成功返回0, 失败返回-1
     */
    public func untar (path: String) : Int64
}

```

package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.hilog.*
import ohos.resource_manager.*
import ohos.prompt_action.*
import ohos.file_fs.*
import tar4cj.Tar


let tarTestDir123123: String = "tartestdir123123"

let tarTestDir: String = "tartestdir"
var filePath = ""
var tarFilePath = ""
var rootPath = ""
var fileName = "test.txt"

func TestTarInit() {
    rootPath = globalAbilityContext.getOrThrow().filesDir
    try {
        FileFs.mkdir("${rootPath}/${tarTestDir}")
    } catch (e: BusinessException) {
    }
    filePath = "${rootPath}/${tarTestDir}/${fileName}"
    if (!FileFs.access(filePath)) {
        let randomAccessFile = FileFs.createRandomAccessFile(filePath, mode: (CREATE.mode | READ_WRITE.mode))
        randomAccessFile.setFilePointer(0)
        randomAccessFile.write("1234567890abcdefghij")
        randomAccessFile.close()
    }
    tarFilePath = "${filePath}.tar"
    if (FileFs.access(tarFilePath)) {
        FileFs.unlink(tarFilePath)
    }
}

func TestTarInitCheck() {
    if (!FileFs.access(filePath)) {
        PromptAction.showToast(message: "NO FILE")
        return
    }
    let stream = FileFs.createStream(filePath, "r")
    let arr = Array<Byte>(128, item: 0)
    stream.read(arr)

    PromptAction.showToast(message: unsafe { String.fromUtf8Unchecked(arr) })
}

@Entry
@Component
class EntryView {
    @State
    var hasFile: Bool = false
    @State
    var hasTarFile: Bool = false
    @State
    var fileP: String = fileName
    @State
    var tarFileP: String = "${fileName}.tar"

    @State
    var fileContent = ""

    var tar: ?Tar = None

    protected func aboutToAppear() {
        TestTarInit()
        this.tar = Tar("${rootPath}/${tarTestDir}", fileName)
        checkFileExist()
    }

    func checkFileExist() {
        if (FileFs.access(filePath)) {
            this.hasFile = true
        } else {
            this.hasFile = false
        }
        if (FileFs.access(tarFilePath)) {
            this.hasTarFile = true
        } else {
            this.hasTarFile = false
        }
    }

    func delTarFile() {
        if (FileFs.access(tarFilePath)) {
            FileFs.unlink(tarFilePath)
        }
    }

    func delFile() {
        if (FileFs.access(filePath)) {
            FileFs.unlink(filePath)
        }
    }


    func build() {
        Column {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)
                Text("文件内容").fontSize(40)
                Text(fileContent).fontSize(40)
                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)
                Text("打包测试").fontSize(40)
                Text(fileP).fontSize(40)
                Text("${hasFile}").colorBlend(if (hasFile) {  Color.GREEN } else { Color.RED }).fontSize(40)
                Text(tarFileP).fontSize(40)
                Text("${hasTarFile}").colorBlend(if (hasTarFile) {  Color.GREEN } else { Color.RED }).fontSize(40)
                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)
                Button("Tar").fontSize(40).fontWeight(FontWeight.Bold).height(60).onClick(
                    {
                        =>
                        checkFileExist()
                        if (hasTarFile) {
                            PromptAction.showToast(message: "tar文件已经存在, 请点击reset后再试")
                            return
                        }
                        if (!hasFile) {
                            PromptAction.showToast(message: "文件不存在, 请点击reset后再试")
                            return
                        }
                        if (let Some(v) <- this.tar) {
                            v.addTarPath(filePath);
                            v.tar();
                        }
                        delFile()
                        checkFileExist()
                    }
                )
                Button("unTar").fontSize(40).fontWeight(FontWeight.Bold).height(60).onClick(
                    {
                        =>
                        checkFileExist()
                        if (hasFile) {
                            PromptAction.showToast(message: "文件已经存在, 请点击Tar按钮后再试")
                            return
                        }
                        if (let Some(v) <- this.tar) {
                            v.untar("");
                        }
                        delTarFile()
                        checkFileExist()
                    }
                )

                Button("reset").fontSize(40).fontWeight(FontWeight.Bold).height(60).onClick(
                    {
                        =>
                        delTarFile()
                        delFile()
                        TestTarInit()
                        checkFileExist()
                    }
                )

                Button("读取文件内容").fontSize(40).fontWeight(FontWeight.Bold).height(60).onClick(
                    {
                        =>
                            checkFileExist()
                            if (hasFile) {
                                let file = FileFs.open(filePath, mode: (READ_WRITE.mode | CREATE.mode))
                                let buf = Array<Byte>(4096, item:0)
                                let len = FileFs.read(file.fd, buf)
                                FileFs.close(file)
                                fileContent = unsafe {String.fromUtf8Unchecked(buf[0..len])}
                                fileContent = "文件大小: ${len}, 文件内容: ${fileContent}"
                            } else if (hasTarFile)  {
                                let file = FileFs.open(tarFilePath, mode: (READ_WRITE.mode | CREATE.mode))
                                let buf = Array<Byte>(4096, item:0)
                                let len = FileFs.read(file.fd, buf)
                                FileFs.close(file)
                                fileContent = unsafe {String.fromUtf8Unchecked(buf[0..len])}
                                fileContent = "文件大小: ${len}, 文件内容: ${fileContent}"
                            }

                    }
                )

            }.width(100.percent).height(100.percent)
        }
    }
}


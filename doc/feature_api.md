# easyreplace库

### 介绍

本库是Cangjie语言实现的非正则字符串替换算法。

### 1 easyreplace算法

需求来源：三方库 用户：仓颉开发者 场景：提供一种仓颉语言实现的非正则字符串替换算法

##### 1.1 主要接口

```
public open class Er {
    /**
     * 在字符串中搜索指定内容，支持大小写敏感选项
     *
     * @param whereToLook 输入要搜索的字符串
     * @param whatToLookFor 输入要查找的内容
     * @param caseInsensitive 输入是否大小写敏感
     * @return 返回查找到的所有位置索引
     */
    private static func astralAwareSearch(whereToLook: String, whatToLookFor: String, caseInsensitive: Bool): ArrayList<Int64>

    /**
     * 将输入字符串转换为字符串数组
     *
     * @param incoming 输入字符串
     * @return 返回包含该字符串的ArrayList
     */
    private static func stringise(incoming: String): ArrayList<String>

    /**
     * 将字符串数组转换为字符串数组
     *
     * @param incoming 输入字符串数组
     * @return 返回原字符串数组
     */
    private static func stringise(incoming: ArrayList<String>): ArrayList<String>

    /**
     * 向左迭代检查字符串匹配
     *
     * @param elem 输入要匹配的字符串
     * @param arrSource 输入源字符串的字符数组
     * @param foundBeginningIndex 输入开始查找的位置
     * @param caseInsensitive 输入是否大小写敏感
     * @return 返回是否匹配成功
     */
    private static func iterateLeft(elem: String, arrSource: Array<Rune>, foundBeginningIndex: Int64,
        caseInsensitive: Bool): Bool

    /**
     * 向右迭代检查字符串匹配
     *
     * @param elem 输入要匹配的字符串
     * @param arrSource 输入源字符串的字符数组
     * @param foundEndingIndex 输入结束查找的位置
     * @param caseInsensitive 输入是否大小写敏感
     * @return 返回是否匹配成功
     */
    private static func iterateRight(elem: String, arrSource: Array<Rune>, foundEndingIndex: Int64, 
        caseInsensitive: Bool): Bool

    /**
     * easyreplace算法的数组参数调用接口
     *
     * @param source 输入需要替换的原始字符串
     * @param opts 输入数组形式的替换规则
     * @param replacement 输入替换的字符串
     * @return 返回替换后的字符串
     */
    public static func er(source: String, opts: ErOptsArray, replacement: String): String

    /**
     * 执行实际的替换操作
     *
     * @param resolvedOpts 输入处理后的替换规则
     * @param resolvedSource 输入处理后的源字符串
     * @param arrSource 输入源字符串的字符数组
     * @param resolvedReplacement 输入处理后的替换字符串
     * @return 返回替换后的字符串
     */
    private static func replace(resolvedOpts: ErOptsArray, resolvedSource: ArrayList<String>, 
        arrSource: Array<Rune>, resolvedReplacement: ArrayList<String>): String
}
```


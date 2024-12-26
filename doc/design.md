# 库 / 模块 / 类设计介绍

## 描述
    本库是Cangjie语言实现的非正则字符串替换算法。

## class A design API

### 类描述
    /**
     * 基础选项类，包含各种大小写敏感设置
     */
    public open class Opts
    
    /**
     * 字符串形式的替换规则选项类
     */
    public open class ErOpts <: Opts
    
    /**
     * 数组形式的替换规则选项类
     */
    public open class ErOptsArray <: Opts
### 类API
```cangjie
// class API
public open class Er {
    public static func er(source: String, opts: ErOpts, replacement: String): String
    public static func er(source: String, opts: ErOptsArray, replacement: String): String
}

public open class Opts {
    public var leftOutsideNotCaseInsensitive: Bool
    public var leftOutsideCaseInsensitive: Bool  
    public var leftMaybeCaseInsensitive: Bool
    public var searchForCaseInsensitive: Bool
    public var rightMaybeCaseInsensitive: Bool
    public var rightOutsideCaseInsensitive: Bool
    public var rightOutsideNotCaseInsensitive: Bool
    
    public init(leftOutsideNotCaseInsensitive: Bool, leftOutsideCaseInsensitive: Bool, 
        leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool, 
        rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool,
        rightOutsideNotCaseInsensitive: Bool)
}

public open class ErOpts <: Opts {
    public var leftOutsideNot: String
    public var leftOutside: String
    public var leftMaybe: String
    public var searchFor: String
    public var rightMaybe: String
    public var rightOutside: String
    public var rightOutsideNot: String

    public init(leftOutsideNot: String, leftOutside: String, leftMaybe: String,
        searchFor: String, rightMaybe: String, rightOutside: String, rightOutsideNot: String,
        leftOutsideNotCaseInsensitive: Bool, leftOutsideCaseInsensitive: Bool,
        leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool,
        rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool,
        rightOutsideNotCaseInsensitive: Bool)
}

public open class ErOptsArray <: Opts {
    public var leftOutsideNot: ArrayList<String>
    public var leftOutside: ArrayList<String>
    public var leftMaybe: ArrayList<String>
    public var searchFor: String
    public var rightMaybe: ArrayList<String>
    public var rightOutside: ArrayList<String>
    public var rightOutsideNot: ArrayList<String>

    public init(leftOutsideNot: ArrayList<String>, leftOutside: ArrayList<String>,
        leftMaybe: ArrayList<String>, searchFor: String, rightMaybe: ArrayList<String>,
        rightOutside: ArrayList<String>, rightOutsideNot: ArrayList<String>,
        leftOutsideNotCaseInsensitive: Bool, leftOutsideCaseInsensitive: Bool,
        leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool,
        rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool,
        rightOutsideNotCaseInsensitive: Bool)
}

```

## 


## 展示示例

```cangjie
@Test
func testl_er_1(): Unit {
    var leftOutsideNot: String = ""
    var leftOutside: String = ""
    var leftMaybe: String = "a"
    var searchFor: String = "bbb"
    var rightMaybe: String = ""
    var rightOutside: String = ""
    var rightOutsideNot: String = ""
    var leftOutsideNotCaseInsensitive: Bool = false
    var leftOutsideCaseInsensitive: Bool = false
    var leftMaybeCaseInsensitive: Bool = false
    var searchForCaseInsensitive: Bool = false
    var rightMaybeCaseInsensitive: Bool = false
    var rightOutsideCaseInsensitive: Bool = false

    var rightOutsideNotCaseInsensitive: Bool = false
    var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
        leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
        searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
        rightOutsideNotCaseInsensitive)

    var source = "zzz abbb zzz"
    var replacement = "yyy"
    var result = Er.er(source, input, replacement)
    var expect = "zzz yyy zzz"
    @Assert(result, expect)
}
```


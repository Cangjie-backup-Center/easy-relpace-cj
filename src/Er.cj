package easyreplace

import std.collection.ArrayList
import std.unicode.*
public open class Er {
    private static let version = "1.0.0"

    public static func astralAwareSearch(whereToLook: String, whatToLookFor: String, caseInsensitive: Bool): ArrayList<Int64> {
        if (whereToLook.isEmpty() || whatToLookFor.isEmpty()) {
            return ArrayList<Int64>()
        }
        let foundIndexArray = ArrayList<Int64>()
        let arrWhereToLook: Array<Rune> = whereToLook.toRuneArray()
        let arrWhatToLookFor: Array<Rune> = whatToLookFor.toRuneArray()
        var found: Bool = false
        for (i in 0..arrWhereToLook.size) {
            if (caseInsensitive) {
                if (arrWhereToLook[i].toLowerCase() == arrWhatToLookFor[0].toLowerCase()) {
                    found = true
                    for (i2 in 0..arrWhatToLookFor.size) {
                        if (i + i2 >= arrWhereToLook.size || arrWhereToLook[i + i2].toLowerCase() !=
                            arrWhatToLookFor[i2].toLowerCase()) {
                            found = false
                            break
                        }
                    }
                    if (found) {
                        foundIndexArray.append(i)
                    }
                }
            } else {
                if (arrWhereToLook[i] == arrWhatToLookFor[0]) {
                    found = true
                    for (i2 in 0..arrWhatToLookFor.size) {
                        if (i + i2 >= arrWhereToLook.size || arrWhereToLook[i + i2] != arrWhatToLookFor[i2]) {
                            found = false
                            break
                        }
                    }
                    if (found) {
                        foundIndexArray.append(i)
                    }
                }
            }
        }
        return foundIndexArray
    }

    public static func stringise(incoming: String): ArrayList<String> {
        // 如果传入的对象不是数组，直接转换为字符串并返回
        let result = ArrayList<String>()
        result.append(incoming)
        return result
    }

    public static func iterateLeft(elem: String, arrSource: Array<Rune>, foundBeginningIndex: Int64,
        caseInsensitive: Bool): Bool {
        let charsArray: Array<Rune> = elem.toRuneArray()
        for (i2 in 0..Int64(charsArray.size)) {
            if (caseInsensitive) {
                if (charsArray[i2].toLowerCase() !=
                    arrSource[foundBeginningIndex - Int64(charsArray.size) + i2].toLowerCase()) {
                    return false
                }
            } else {
                if (charsArray[i2] != arrSource[foundBeginningIndex - Int64(charsArray.size) + i2]) {
                    return false
                }
            }
        }
        return true
    }

    public static func iterateRight(elem: String, arrSource: Array<Rune>, foundEndingIndex: Int64, caseInsensitive: Bool): Bool {
        let charsArray: Array<Rune> = elem.toRuneArray()
        for (i2 in 0..Int64(charsArray.size)) {
            if (caseInsensitive) {
                if (charsArray[i2].toLowerCase() != arrSource[foundEndingIndex + i2].toLowerCase()) {
                    return false
                }
            } else {
                if (charsArray[i2] != arrSource[foundEndingIndex + i2]) {
                    return false
                }
            }
        }
        return true
    }

    public static func er(source: String, opts: ErOpts, replacement: String): String {
        let resolvedOpts = ErOptsArray()
        resolvedOpts.leftOutsideNot = stringise(opts.leftOutsideNot)
        resolvedOpts.leftOutside = stringise(opts.leftOutside)
        resolvedOpts.leftMaybe = stringise(opts.leftMaybe)
        resolvedOpts.searchFor = opts.searchFor
        resolvedOpts.rightMaybe = stringise(opts.rightMaybe)
        resolvedOpts.rightOutside = stringise(opts.rightOutside)
        resolvedOpts.rightOutsideNot = stringise(opts.rightOutsideNot)
        resolvedOpts.leftOutsideNotCaseInsensitive = opts.leftOutsideNotCaseInsensitive
        resolvedOpts.leftOutsideCaseInsensitive = opts.leftOutsideCaseInsensitive
        resolvedOpts.leftMaybeCaseInsensitive = opts.leftMaybeCaseInsensitive
        resolvedOpts.searchForCaseInsensitive = opts.searchForCaseInsensitive
        resolvedOpts.rightMaybeCaseInsensitive = opts.rightMaybeCaseInsensitive
        resolvedOpts.rightOutsideCaseInsensitive = opts.rightOutsideCaseInsensitive
        resolvedOpts.rightOutsideNotCaseInsensitive = opts.rightOutsideNotCaseInsensitive
        let resolvedSource = stringise(source)
        let resolvedReplacement = stringise(replacement)
        let arrSource: Array<Rune> = resolvedSource[0].toRuneArray()
        var foundBeginningIndex: Int64 = 0
        var foundEndingIndex: Int64 = 0
        var matched: Bool = false
        var found: Bool = false
        let replacementRecipe = ArrayList<Array<Int64>>()
        let result = StringBuilder()
        let allResults = astralAwareSearch(resolvedSource[0], resolvedOpts.searchFor,
            resolvedOpts.searchForCaseInsensitive)
        for (resIndex in 0..allResults.size) {
            let oneOfFoundIndexes = allResults[resIndex]
            foundBeginningIndex = oneOfFoundIndexes
            foundEndingIndex = oneOfFoundIndexes + resolvedOpts.searchFor.size
            if (!resolvedOpts.leftMaybe.isEmpty()) {
                for (leftMaybe in resolvedOpts.leftMaybe) {
                    matched = true
                    let splitLeftMaybe: Array<Rune> = leftMaybe.toRuneArray()
                    for (i2 in 0..splitLeftMaybe.size) {
                        if (resolvedOpts.leftMaybeCaseInsensitive) {
                            if (splitLeftMaybe[i2].toLowerCase() !=
                                arrSource[oneOfFoundIndexes - splitLeftMaybe.size + i2].toLowerCase()) {
                                matched = false
                                break
                            }
                        } else {
                            if (splitLeftMaybe[i2] != arrSource[oneOfFoundIndexes - splitLeftMaybe.size + i2]) {
                                matched = false
                                break
                            }
                        }
                    }
                    if (matched && oneOfFoundIndexes - splitLeftMaybe.size < foundBeginningIndex) {
                        foundBeginningIndex = oneOfFoundIndexes - splitLeftMaybe.size
                    }
                }
            }
            if (!resolvedOpts.rightMaybe.isEmpty()) {
                for (rightMaybe in resolvedOpts.rightMaybe) {
                    matched = true
                    let splitRightMaybe: Array<Rune> = rightMaybe.toRuneArray()
                    for (i2 in 0..Int64(splitRightMaybe.size)) {
                        if (resolvedOpts.rightMaybeCaseInsensitive) {
                            if (splitRightMaybe[i2].toLowerCase() !=
                                arrSource[oneOfFoundIndexes + Int64(resolvedOpts.searchFor.size) + i2].toLowerCase()) {
                                matched = false
                                break
                            }
                        } else {
                            if (splitRightMaybe[i2] != arrSource[oneOfFoundIndexes + Int64(resolvedOpts.searchFor.size) +
                                    i2]) {
                                matched = false
                                break
                            }
                        }
                    }
                    if (matched && foundEndingIndex < oneOfFoundIndexes + Int64(resolvedOpts.searchFor.size) + Int64(splitRightMaybe.
                        size)) {
                        foundEndingIndex = oneOfFoundIndexes + Int64(resolvedOpts.searchFor.size) + Int64(splitRightMaybe.
                            size)
                    }
                }
            }
            if (!resolvedOpts.leftOutside.isEmpty() && !resolvedOpts.leftOutside[0].isEmpty()) {
                found = false
                for (leftOutside in resolvedOpts.leftOutside) {
                    matched = iterateLeft(leftOutside, arrSource, foundBeginningIndex,
                        resolvedOpts.leftOutsideCaseInsensitive)
                    if (matched) {
                        found = true
                    }
                }
                if (!found) {
                    continue
                }
            }
            if (!resolvedOpts.rightOutside.isEmpty() && !resolvedOpts.rightOutside[0].isEmpty()) {
                found = false
                for (rightOutside in resolvedOpts.rightOutside) {
                    matched = iterateRight(rightOutside, arrSource, foundEndingIndex,
                        resolvedOpts.rightOutsideCaseInsensitive)
                    if (matched) {
                        found = true
                    }
                }
                if (!found) {
                    continue
                }
            }
            if (!resolvedOpts.leftOutsideNot.isEmpty() && !resolvedOpts.leftOutsideNot[0].isEmpty()) {
                for (leftOutsideNot in resolvedOpts.leftOutsideNot) {
                    matched = iterateLeft(leftOutsideNot, arrSource, foundBeginningIndex,
                        resolvedOpts.leftOutsideNotCaseInsensitive)
                    if (matched) {
                        foundBeginningIndex = -1
                        foundEndingIndex = -1
                        break
                    }
                }
                if (foundBeginningIndex == -1) {
                    continue
                }
            }
            if (!resolvedOpts.rightOutsideNot.isEmpty() && !resolvedOpts.rightOutsideNot[0].isEmpty()) {
                for (rightOutsideNot in resolvedOpts.rightOutsideNot) {
                    matched = iterateRight(rightOutsideNot, arrSource, foundEndingIndex,
                        resolvedOpts.rightOutsideNotCaseInsensitive)
                    if (matched) {
                        foundBeginningIndex = -1
                        foundEndingIndex = -1
                        break
                    }
                }
                if (foundBeginningIndex == -1) {
                    continue
                }
            }
            replacementRecipe.append([foundBeginningIndex, foundEndingIndex])
        }
        if (!replacementRecipe.isEmpty()) {
            for (i in 0..Int64(replacementRecipe.size) - 1) {
                if (replacementRecipe[Int64(i)][1] > replacementRecipe[Int64(i + 1)][0]) {
                    // replacementRecipe.get(i + 1) = replacementRecipe.get(i);
                    replacementRecipe.set(i + 1, replacementRecipe.get(i).getOrThrow())
                }
            }
            replacementRecipe.removeIf({elem: Array<Int64> => elem[0] == elem[1]})
        } else {
            return String.join(resolvedSource.toArray())
        }
        if (!replacementRecipe.isEmpty() && replacementRecipe[0][0] != 0) {
            result.append(String(arrSource)[..Int64(replacementRecipe[0][0])])
        }
        for (i in 0..Int64(replacementRecipe.size)) {
            let elem = replacementRecipe[Int64(i)]
            result.append(String.join(resolvedReplacement.toArray()))
            println("resolvedReplacement")
            println(resolvedReplacement.size)
            println("result")
            println(result)
            if (i + 1 < Int64(replacementRecipe.size)) {
                result.append(
                    String(arrSource)[Int64(elem[1])..Int64(elem[1]) + Int64(replacementRecipe[Int64(i + 1)][0] - elem[1])]
                )
            } else {
                result.append(String(arrSource)[Int64(elem[1])..Int64(elem[1]) + Int64(Int64(arrSource.size) - elem[1])]
                )
            }
        }
        return result.toString()
    }
}

public open class ErOpts {
    public var leftOutsideNot: String = ""

    public var leftOutside: String = ""

    public var leftMaybe: String = ""

    public var searchFor: String = ""

    public var rightMaybe: String = ""

    public var rightOutside: String = ""

    public var rightOutsideNot: String = ""

    public var leftOutsideNotCaseInsensitive: Bool = false

    public var leftOutsideCaseInsensitive: Bool = false

    public var leftMaybeCaseInsensitive: Bool = false

    public var searchForCaseInsensitive: Bool = false

    public var rightMaybeCaseInsensitive: Bool = false

    public var rightOutsideCaseInsensitive: Bool = false

    public var rightOutsideNotCaseInsensitive: Bool = false

    public init(leftOutsideNot: String, leftOutside: String, leftMaybe: String, searchFor: String, rightMaybe: String,
        rightOutside: String, rightOutsideNot: String, leftOutsideNotCaseInsensitive: Bool,
        leftOutsideCaseInsensitive: Bool, leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool,
        rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool, rightOutsideNotCaseInsensitive: Bool) {
        this.leftOutsideNot = leftOutsideNot
        this.leftOutside = leftOutside
        this.leftMaybe = leftMaybe
        this.searchFor = searchFor

        this.rightMaybe = rightMaybe

        this.rightOutside = rightOutside

        this.rightOutsideNot = rightOutsideNot

        this.leftOutsideNotCaseInsensitive = leftOutsideNotCaseInsensitive

        this.leftOutsideCaseInsensitive = leftOutsideCaseInsensitive

        this.leftMaybeCaseInsensitive = leftMaybeCaseInsensitive

        this.searchForCaseInsensitive = searchForCaseInsensitive

        this.rightMaybeCaseInsensitive = rightMaybeCaseInsensitive

        this.rightOutsideCaseInsensitive = rightOutsideCaseInsensitive

        this.rightOutsideNotCaseInsensitive = rightOutsideNotCaseInsensitive
    }
}

public open class ErOptsArray {
    public init() {}

    public var leftOutsideNot: ArrayList<String> = ArrayList<String>()

    public var leftOutside: ArrayList<String> = ArrayList<String>()

    public var leftMaybe: ArrayList<String> = ArrayList<String>()

    public var searchFor: String = ""

    public var rightMaybe: ArrayList<String> = ArrayList<String>()

    public var rightOutside: ArrayList<String> = ArrayList<String>()

    public var rightOutsideNot: ArrayList<String> = ArrayList<String>()

    public var leftOutsideNotCaseInsensitive: Bool = false

    public var leftOutsideCaseInsensitive: Bool = false

    public var leftMaybeCaseInsensitive: Bool = false

    public var searchForCaseInsensitive: Bool = false

    public var rightMaybeCaseInsensitive: Bool = false

    public var rightOutsideCaseInsensitive: Bool = false

    public var rightOutsideNotCaseInsensitive: Bool = false
}

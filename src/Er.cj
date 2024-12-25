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

    public static func stringise(incoming: ArrayList<String>): ArrayList<String> {
        return incoming
    }

    public static func iterateLeft(elem: String, arrSource: Array<Rune>, foundBeginningIndex: Int64,
        caseInsensitive: Bool): Bool {
        let charsArray: Array<Rune> = elem.toRuneArray()
        for (i2 in 0..charsArray.size) {
            if (caseInsensitive) {
                if (charsArray[i2].toLowerCase() != arrSource[foundBeginningIndex - charsArray.size + i2].toLowerCase()) {
                    return false
                }
            } else {
                if (charsArray[i2] != arrSource[foundBeginningIndex - charsArray.size + i2]) {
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
        let leftOutsideNot: ArrayList<String> = stringise(opts.leftOutsideNot)
        let leftOutside: ArrayList<String> = stringise(opts.leftOutside)
        let leftMaybe: ArrayList<String> = stringise(opts.leftMaybe)
        let searchFor: String = opts.searchFor
        let rightMaybe: ArrayList<String> = stringise(opts.rightMaybe)
        let rightOutside: ArrayList<String> = stringise(opts.rightOutside)
        let rightOutsideNot: ArrayList<String> = stringise(opts.rightOutsideNot)
        let leftOutsideNotCaseInsensitive: Bool = opts.leftOutsideNotCaseInsensitive
        let leftOutsideCaseInsensitive: Bool = opts.leftOutsideCaseInsensitive
        let leftMaybeCaseInsensitive: Bool = opts.leftMaybeCaseInsensitive
        let searchForCaseInsensitive: Bool = opts.searchForCaseInsensitive
        let rightMaybeCaseInsensitive: Bool = opts.rightMaybeCaseInsensitive
        let rightOutsideCaseInsensitive: Bool = opts.rightOutsideCaseInsensitive
        let rightOutsideNotCaseInsensitive: Bool = opts.rightOutsideNotCaseInsensitive
        let resolvedOpts = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive)
        let resolvedSource = stringise(source)
        let resolvedReplacement = stringise(replacement)
        let arrSource: Array<Rune> = resolvedSource[0].toRuneArray()
        return replace(resolvedOpts, resolvedSource, arrSource, resolvedReplacement)
    }

    public static func er(source: String, opts: ErOptsArray, replacement: String): String {
        let resolvedSource = stringise(source)
        let resolvedReplacement = stringise(replacement)
        let arrSource: Array<Rune> = resolvedSource[0].toRuneArray()
        return replace(opts, resolvedSource, arrSource, resolvedReplacement)
    }

    private static func replace(resolvedOpts: ErOptsArray, resolvedSource: ArrayList<String>, arrSource: Array<Rune>,
        resolvedReplacement: ArrayList<String>): String {
        var foundBeginningIndex: Int64 = 0
        var foundEndingIndex: Int64 = 0
        var matched: Bool = false
        var found: Bool = false
        let replacementRecipe = ArrayList<Array<Int64>>()
        let result = StringBuilder()
        let allResults = astralAwareSearch(resolvedSource[0], resolvedOpts.searchFor,
            resolvedOpts.searchForCaseInsensitive)
        let searchFor_size = resolvedOpts.searchFor.toRuneArray().size
        for (resIndex in 0..allResults.size) {
            let oneOfFoundIndexes = allResults[resIndex]
            foundBeginningIndex = oneOfFoundIndexes
            foundEndingIndex = oneOfFoundIndexes + searchFor_size
            if (!resolvedOpts.leftMaybe.isEmpty()) {
                for (leftMaybe in resolvedOpts.leftMaybe) {
                    matched = true
                    let splitLeftMaybe: Array<Rune> = leftMaybe.toRuneArray()
                    for (i2 in 0..splitLeftMaybe.size) {
                        if (oneOfFoundIndexes - splitLeftMaybe.size + i2 > 0) {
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
                        } else {
                            matched = false
                            break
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
                        if (oneOfFoundIndexes + searchFor_size + i2 < arrSource.size) {
                            if (resolvedOpts.rightMaybeCaseInsensitive) {
                                if (splitRightMaybe[i2].toLowerCase() !=
                                    arrSource[oneOfFoundIndexes + searchFor_size + i2].toLowerCase()) {
                                    matched = false
                                    break
                                }
                            } else {
                                if (splitRightMaybe[i2] != arrSource[oneOfFoundIndexes + searchFor_size + i2]) {
                                    matched = false
                                    break
                                }
                            }
                        } else {
                            matched = false
                            break
                        }
                    }
                    if (matched && foundEndingIndex < oneOfFoundIndexes + searchFor_size + splitRightMaybe.size) {
                        foundEndingIndex = oneOfFoundIndexes + searchFor_size + splitRightMaybe.size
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
                if (replacementRecipe[i][1] > replacementRecipe[i + 1][0]) {
                    // replacementRecipe.get(i + 1) = replacementRecipe.get(i);
                    replacementRecipe.set(i + 1, replacementRecipe.get(i).getOrThrow())
                }
            }
            replacementRecipe.removeIf({elem: Array<Int64> => elem[0] == elem[1]})
        } else {
            return String.join(resolvedSource.toArray())
        }
        if (!replacementRecipe.isEmpty() && replacementRecipe[0][0] != 0) {
            result.append(String(arrSource[..replacementRecipe[0][0]]))
        }
        for (i in 0..Int64(replacementRecipe.size)) {
            let elem = replacementRecipe[i]
            result.append(String.join(resolvedReplacement.toArray()))
            if (i + 1 < Int64(replacementRecipe.size)) {
                result.append(String(arrSource[elem[1]..elem[1] + replacementRecipe[i + 1][0] - elem[1]]))
            } else {
                result.append(String(arrSource[elem[1]..elem[1] + arrSource.size - elem[1]]))
            }
        }
        return result.toString()
    }
}

public open class Opts {
    public var leftOutsideNotCaseInsensitive: Bool = false

    public var leftOutsideCaseInsensitive: Bool = false

    public var leftMaybeCaseInsensitive: Bool = false

    public var searchForCaseInsensitive: Bool = false

    public var rightMaybeCaseInsensitive: Bool = false

    public var rightOutsideCaseInsensitive: Bool = false

    public var rightOutsideNotCaseInsensitive: Bool = false

    public init(leftOutsideNotCaseInsensitive: Bool, leftOutsideCaseInsensitive: Bool, leftMaybeCaseInsensitive: Bool,
        searchForCaseInsensitive: Bool, rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool,
        rightOutsideNotCaseInsensitive: Bool) {

        this.leftOutsideNotCaseInsensitive = leftOutsideNotCaseInsensitive
        this.leftOutsideCaseInsensitive = leftOutsideCaseInsensitive
        this.leftMaybeCaseInsensitive = leftMaybeCaseInsensitive
        this.searchForCaseInsensitive = searchForCaseInsensitive
        this.rightMaybeCaseInsensitive = rightMaybeCaseInsensitive
        this.rightOutsideCaseInsensitive = rightOutsideCaseInsensitive
        this.rightOutsideNotCaseInsensitive = rightOutsideNotCaseInsensitive
    }
}

public open class ErOpts <: Opts {
    public var leftOutsideNot: String = ""

    public var leftOutside: String = ""

    public var leftMaybe: String = ""

    public var searchFor: String = ""

    public var rightMaybe: String = ""

    public var rightOutside: String = ""

    public var rightOutsideNot: String = ""

    public init(leftOutsideNot: String, leftOutside: String, leftMaybe: String, searchFor: String, rightMaybe: String,
        rightOutside: String, rightOutsideNot: String, leftOutsideNotCaseInsensitive: Bool,
        leftOutsideCaseInsensitive: Bool, leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool,
        rightMaybeCaseInsensitive: Bool, rightOutsideCaseInsensitive: Bool, rightOutsideNotCaseInsensitive: Bool) {
        super(leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive)

        this.leftOutsideNot = leftOutsideNot
        this.leftOutside = leftOutside
        this.leftMaybe = leftMaybe
        this.searchFor = searchFor
        this.rightMaybe = rightMaybe
        this.rightOutside = rightOutside
        this.rightOutsideNot = rightOutsideNot
    }
}

public open class ErOptsArray <: Opts {
    public var leftOutsideNot: ArrayList<String> = ArrayList<String>()

    public var leftOutside: ArrayList<String> = ArrayList<String>()

    public var leftMaybe: ArrayList<String> = ArrayList<String>()

    public var searchFor: String = ""

    public var rightMaybe: ArrayList<String> = ArrayList<String>()

    public var rightOutside: ArrayList<String> = ArrayList<String>()

    public var rightOutsideNot: ArrayList<String> = ArrayList<String>()

    public init(leftOutsideNot: ArrayList<String>, leftOutside: ArrayList<String>, leftMaybe: ArrayList<String>,
        searchFor: String, rightMaybe: ArrayList<String>, rightOutside: ArrayList<String>,
        rightOutsideNot: ArrayList<String>, leftOutsideNotCaseInsensitive: Bool, leftOutsideCaseInsensitive: Bool,
        leftMaybeCaseInsensitive: Bool, searchForCaseInsensitive: Bool, rightMaybeCaseInsensitive: Bool,
        rightOutsideCaseInsensitive: Bool, rightOutsideNotCaseInsensitive: Bool) {
        super(leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive)

        this.leftOutsideNot = leftOutsideNot
        this.leftOutside = leftOutside
        this.leftMaybe = leftMaybe
        this.searchFor = searchFor
        this.rightMaybe = rightMaybe
        this.rightOutside = rightOutside
        this.rightOutsideNot = rightOutsideNot
    }
}

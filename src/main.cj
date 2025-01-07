/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package easyreplace

import std.collection.*

main() {
    var leftOutsideNot = ArrayList<String>();
    var leftOutside = ArrayList<String>();
    var leftMaybe = ArrayList<String>();
    var searchFor: String = "🐴";
    var rightMaybe = ArrayList<String>(["🦄", "🍺", "c"]);
    var rightOutside = ArrayList<String>();
    var rightOutsideNot = ArrayList<String>();

    var leftOutsideNotCaseInsensitive: Bool = false;
    var leftOutsideCaseInsensitive: Bool = false;
    var leftMaybeCaseInsensitive: Bool = false;
    var searchForCaseInsensitive: Bool = false;
    var rightMaybeCaseInsensitive: Bool = false;
    var rightOutsideCaseInsensitive: Bool = false;
    var rightOutsideNotCaseInsensitive: Bool = false;

    var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
        leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive, searchForCaseInsensitive,
        rightMaybeCaseInsensitive, rightOutsideCaseInsensitive, rightOutsideNotCaseInsensitive);

    var source = "🐴 a🦄🐴🦄🍺c a🦄🐴🍺🦄c a🦄🐴🦄c a🐴🍺c 🐴";
    var replacement = "b";
    var result = Er.er(source, input, replacement);
    var expect = "b a🦄b🍺c a🦄b🦄c a🦄bc abc b";
}

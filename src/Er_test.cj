/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package easyreplace

import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class Leven_test {
    @TestCase
    public func testl_er_1(): Unit {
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
    @TestCase
    public func testl_er_2(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz aBBB zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz aBBB zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func testl_er_3(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz aBBB zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func testl_er_4(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz aBBB zzz bbB zzz aBbBc zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz yyy zzz yyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test02_01(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Ayyy zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test02_02(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test02_03(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bBb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test02_04(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bBb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test03_01(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyyC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test03_02(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bbb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test03_03(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bBb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz bbbC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test03_04(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "a";
        var searchFor: String = "bBb";
        var rightMaybe: String = "c";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test04_01(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "a";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test04_02(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "a";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Ayyy zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test04_03(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "a";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test04_04(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "a";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Ayyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test05_01(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "c";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz bbbC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test05_02(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "c";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyyC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test05_03(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "c";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz bbbC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test05_04(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "c";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyyC zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test06_01(): Unit {
        var leftOutsideNot: String = "a";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Ayyy zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test06_02(): Unit {
        var leftOutsideNot: String = "a";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test06_03(): Unit {
        var leftOutsideNot: String = "a";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test06_04(): Unit {
        var leftOutsideNot: String = "a";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Abbb zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test06_05(): Unit {
        var leftOutsideNot: String = "a";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz Abbb zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz Ayyy zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test07_01(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "c";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz yyyC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test07_02(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bbb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "c";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz bbbC zzz";
        @Assert(result, expect)
    }

    @TestCase
    public func test07_03(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "bBb";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "c";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = true; // 注意：这里设置了 case insensitive

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "zzz bbbC zzz";
        var replacement = "yyy";
        var result = Er.er(source, input, replacement);
        var expect = "zzz bbbC zzz";
        @Assert(result, expect)
    }
    @TestCase
    public func test8_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🐴";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "🐴🦄🐴🦄🐴";
        var replacement = "🐴";
        var result = Er.er(source, input, replacement);
        var expect = "🐴🦄🐴🦄🐴";
        @Assert(result, expect)
    }
    @TestCase
    public func test8_2(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🐴";
        var rightMaybe: String = "🦄";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "a🦄bc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_special_case_1(): Unit {
        var leftOutsideNot: String = "e";
        var leftOutside: String = "";
        var leftMaybe: String = "&";
        var searchFor: String = "nsp";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "&fnof";
        var replacement = "&npsp";
        var result = Er.er(source, input, replacement);
        var expect = "&fnof";
        @Assert(result, expect)
    }

    @TestCase
    public func test_rightmaybe_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🐴";
        var rightMaybe: String = "🦄";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴🦄c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "a🦄bc";
        @Assert(result, expect)
    }
    @TestCase
    public func test_rightmaybe_case_2(): Unit {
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

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "🐴 a🦄🐴🦄🍺c a🦄🐴🍺🦄c a🦄🐴🦄c a🐴🍺c 🐴";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "b a🦄b🍺c a🦄b🦄c a🦄bc abc b";
        @Assert(result, expect)
    }
    @TestCase
    public func test_rightmaybe_found_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🐴";
        var rightMaybe: String = "🦄";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴🦄c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "a🦄bc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_rightmaybe_found_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>();
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>(["🦄"]);
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴🦄c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "a🦄bc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_replacements_with_one_rightmaybe_nearby_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🐴";
        var rightMaybe: String = "🦄";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_replacements_with_one_rightmaybe_nearby_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>();
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>(["🦄"]);
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_consecutive_right_maybes_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "";
        var searchFor: String = "🦄";
        var rightMaybe: String = "🐴";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🦄🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_consecutive_right_maybes_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>();
        var searchFor: String = "🦄";
        var rightMaybe = ArrayList<String>(["🐴"]);
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🦄🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_leftmaybe_found_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "🦄";
        var searchFor: String = "🐴";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴🦄c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "ab🦄c";
        @Assert(result, expect)
    }

    @TestCase
    public func test_leftmaybe_found_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>(["🦄"]);
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>();
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "a🦄🐴🦄c";
        var replacement = "b";
        var result = Er.er(source, input, replacement);
        var expect = "ab🦄c";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_replacements_with_one_leftmaybe_nearby_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "🦄";
        var searchFor: String = "🐴";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_replacements_with_one_leftmaybe_nearby_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>(["🦄"]);
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>();
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_consecutive_maybes_found_replaced_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "🦄";
        var searchFor: String = "🐴";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🦄🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_two_consecutive_maybes_found_replaced_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>(["🦄"]);
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>();
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "ab🦄🐴🦄🐴c";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "abddc";
        @Assert(result, expect)
    }

    @TestCase
    public func test_futile_left_maybe_case_1(): Unit {
        var leftOutsideNot: String = "";
        var leftOutside: String = "";
        var leftMaybe: String = "🦄";
        var searchFor: String = "🐴";
        var rightMaybe: String = "";
        var rightOutside: String = "";
        var rightOutsideNot: String = "";

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
            leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "'🐴";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "'d";
        @Assert(result, expect)
    }

    @TestCase
    public func test_futile_left_maybe_case_2(): Unit {
        var leftOutsideNot = ArrayList<String>();
        var leftOutside = ArrayList<String>();
        var leftMaybe = ArrayList<String>(["🦄"]);
        var searchFor: String = "🐴";
        var rightMaybe = ArrayList<String>();
        var rightOutside = ArrayList<String>();
        var rightOutsideNot = ArrayList<String>();

        var leftOutsideNotCaseInsensitive: Bool = false;
        var leftOutsideCaseInsensitive: Bool = false;
        var leftMaybeCaseInsensitive: Bool = false;
        var searchForCaseInsensitive: Bool = false;
        var rightMaybeCaseInsensitive: Bool = false;
        var rightOutsideCaseInsensitive: Bool = false;
        var rightOutsideNotCaseInsensitive: Bool = false;

        var input = ErOptsArray(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside,
            rightOutsideNot, leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
            searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
            rightOutsideNotCaseInsensitive);

        var source = "'🐴";
        var replacement = "d";
        var result = Er.er(source, input, replacement);
        var expect = "'d";
        @Assert(result, expect)
    }
}

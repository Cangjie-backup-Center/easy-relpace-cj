package easyreplace
main() {
        // var leftOutsideNot: String = ""
        // var leftOutside: String = ""
        // var leftMaybe: String = "a"
        // var searchFor: String = "bbb"
        // var rightMaybe: String = ""
        // var rightOutside: String = ""
        // var rightOutsideNot: String = ""
        // var leftOutsideNotCaseInsensitive: Bool = false
        // var leftOutsideCaseInsensitive: Bool = false
        // var leftMaybeCaseInsensitive: Bool = false
        // var searchForCaseInsensitive: Bool = false
        // var rightMaybeCaseInsensitive: Bool = false
        // var rightOutsideCaseInsensitive: Bool = false

        // var rightOutsideNotCaseInsensitive: Bool = false
        // var input = ErOpts(leftOutsideNot, leftOutside, leftMaybe, searchFor, rightMaybe, rightOutside, rightOutsideNot,
        //     leftOutsideNotCaseInsensitive, leftOutsideCaseInsensitive, leftMaybeCaseInsensitive,
        //     searchForCaseInsensitive, rightMaybeCaseInsensitive, rightOutsideCaseInsensitive,
        //     rightOutsideNotCaseInsensitive)

        // var source = "zzz abbb zzz"
        // var replacement = "yyy"
        // var result = Er.er(source, input, replacement)
        // var expect = "zzz yyy zzz"
        // println(result)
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
        // source = "🐴🦄🐴🦄🐴";

        // [240, 159, 144, 180, 240, 159, 166, 132, 240, 159, 144, 180, 240, 159, 166, 132, 240, 159, 144, 180]
        var temp_c = source.toRuneArray()
        println(temp_c)

}
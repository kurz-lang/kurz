; translated from runtime.c 597540793
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-windows-gnu"

%struct.Known = type { ptr, i64, i8 }
%struct.Run = type { ptr, ptr, ptr, ptr, ptr }
%struct.Fields = type { ptr, ptr, ptr, i64, i64 }
%struct.Try = type { ptr, [8 x i8], [16 x %struct._SETJMP_FLOAT128] }
%struct._SETJMP_FLOAT128 = type { [2 x i64] }
%struct.Block = type { ptr, i64, i64, i64, i64, i64, i8, ptr }
%struct.Sorted = type { i64, i64 }
%struct.List = type { ptr, i32, i32, i32 }
%struct.Map = type { ptr, ptr, i32, i32, i32, i8, i8 }
%struct.Entry = type { i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct._STARTUPINFOW = type { i32, ptr, ptr, ptr, i32, i32, i32, i32, i32, i32, i32, i32, i16, i16, ptr, ptr, ptr, ptr }
%struct._PROCESS_INFORMATION = type { ptr, ptr, i32, i32 }
%struct._SECURITY_ATTRIBUTES = type { i32, ptr, i32 }
%struct.timespec = type { i64, i32 }
%struct._SYSTEMTIME = type { i16, i16, i16, i16, i16, i16, i16, i16 }
%struct._FILETIME = type { i32, i32 }
%struct.Sha = type { [8 x i32], [64 x i8], i64, i64 }
%struct.anon = type { ptr, i64 }
%struct.anon.0 = type { ptr, i64 }

@trying = internal unnamed_addr global ptr null, align 8
@problem = internal global ptr null, align 8
@file_names = internal unnamed_addr global ptr null, align 8
@.str = private unnamed_addr constant [47 x i8] c"the status in fail is a number from 400 to 599\00", align 1
@.str.1 = private unnamed_addr constant [32 x i8] c"this is nothing, so it has no \22\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"\22\00", align 1
@.str.3 = private unnamed_addr constant [40 x i8] c"\22 is nothing here, but it needs a value\00", align 1
@test_name = internal unnamed_addr global ptr null, align 8
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.6 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.7 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.8 = private unnamed_addr constant [33 x i8] c"cannot shift by a number below 0\00", align 1
@.str.9 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 16
@.str.10 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@known = internal unnamed_addr global [16 x %struct.Known] zeroinitializer, align 16
@single = internal constant [128 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] c"\01\00", [2 x i8] c"\02\00", [2 x i8] c"\03\00", [2 x i8] c"\04\00", [2 x i8] c"\05\00", [2 x i8] c"\06\00", [2 x i8] c"\07\00", [2 x i8] c"\08\00", [2 x i8] c"\09\00", [2 x i8] c"\0A\00", [2 x i8] c"\0B\00", [2 x i8] c"\0C\00", [2 x i8] c"\0D\00", [2 x i8] c"\0E\00", [2 x i8] c"\0F\00", [2 x i8] c"\10\00", [2 x i8] c"\11\00", [2 x i8] c"\12\00", [2 x i8] c"\13\00", [2 x i8] c"\14\00", [2 x i8] c"\15\00", [2 x i8] c"\16\00", [2 x i8] c"\17\00", [2 x i8] c"\18\00", [2 x i8] c"\19\00", [2 x i8] c"\1A\00", [2 x i8] c"\1B\00", [2 x i8] c"\1C\00", [2 x i8] c"\1D\00", [2 x i8] c"\1E\00", [2 x i8] c"\1F\00", [2 x i8] c" \00", [2 x i8] c"!\00", [2 x i8] c"\22\00", [2 x i8] c"#\00", [2 x i8] c"$\00", [2 x i8] c"%\00", [2 x i8] c"&\00", [2 x i8] c"'\00", [2 x i8] c"(\00", [2 x i8] c")\00", [2 x i8] c"*\00", [2 x i8] c"+\00", [2 x i8] c",\00", [2 x i8] c"-\00", [2 x i8] c".\00", [2 x i8] c"/\00", [2 x i8] c"0\00", [2 x i8] c"1\00", [2 x i8] c"2\00", [2 x i8] c"3\00", [2 x i8] c"4\00", [2 x i8] c"5\00", [2 x i8] c"6\00", [2 x i8] c"7\00", [2 x i8] c"8\00", [2 x i8] c"9\00", [2 x i8] c":\00", [2 x i8] c";\00", [2 x i8] c"<\00", [2 x i8] c"=\00", [2 x i8] c">\00", [2 x i8] c"?\00", [2 x i8] c"@\00", [2 x i8] c"A\00", [2 x i8] c"B\00", [2 x i8] c"C\00", [2 x i8] c"D\00", [2 x i8] c"E\00", [2 x i8] c"F\00", [2 x i8] c"G\00", [2 x i8] c"H\00", [2 x i8] c"I\00", [2 x i8] c"J\00", [2 x i8] c"K\00", [2 x i8] c"L\00", [2 x i8] c"M\00", [2 x i8] c"N\00", [2 x i8] c"O\00", [2 x i8] c"P\00", [2 x i8] c"Q\00", [2 x i8] c"R\00", [2 x i8] c"S\00", [2 x i8] c"T\00", [2 x i8] c"U\00", [2 x i8] c"V\00", [2 x i8] c"W\00", [2 x i8] c"X\00", [2 x i8] c"Y\00", [2 x i8] c"Z\00", [2 x i8] c"[\00", [2 x i8] c"\\\00", [2 x i8] c"]\00", [2 x i8] c"^\00", [2 x i8] c"_\00", [2 x i8] c"`\00", [2 x i8] c"a\00", [2 x i8] c"b\00", [2 x i8] c"c\00", [2 x i8] c"d\00", [2 x i8] c"e\00", [2 x i8] c"f\00", [2 x i8] c"g\00", [2 x i8] c"h\00", [2 x i8] c"i\00", [2 x i8] c"j\00", [2 x i8] c"k\00", [2 x i8] c"l\00", [2 x i8] c"m\00", [2 x i8] c"n\00", [2 x i8] c"o\00", [2 x i8] c"p\00", [2 x i8] c"q\00", [2 x i8] c"r\00", [2 x i8] c"s\00", [2 x i8] c"t\00", [2 x i8] c"u\00", [2 x i8] c"v\00", [2 x i8] c"w\00", [2 x i8] c"x\00", [2 x i8] c"y\00", [2 x i8] c"z\00", [2 x i8] c"{\00", [2 x i8] c"|\00", [2 x i8] c"}\00", [2 x i8] c"~\00", [2 x i8] c"\7F\00"], align 16
@.str.11 = private unnamed_addr constant [34 x i8] c"count needs some text to look for\00", align 1
@.str.12 = private unnamed_addr constant [34 x i8] c"an empty text has no first letter\00", align 1
@.str.13 = private unnamed_addr constant [36 x i8] c"there is no letter with this number\00", align 1
@.str.14 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.15 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@rt_text_to_dec.powers = internal unnamed_addr constant [16 x double] [double 1.000000e+00, double 1.000000e+01, double 1.000000e+02, double 1.000000e+03, double 1.000000e+04, double 1.000000e+05, double 1.000000e+06, double 1.000000e+07, double 1.000000e+08, double 1.000000e+09, double 1.000000e+10, double 1.000000e+11, double 1.000000e+12, double 1.000000e+13, double 1.000000e+14, double 1.000000e+15], align 16
@.str.16 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.17 = private unnamed_addr constant [47 x i8] c"this list is empty, so it has no smallest item\00", align 1
@.str.18 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.19 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.20 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@.str.21 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.22 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.23 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.24 = private unnamed_addr constant [7 x i8] c"{text:\00", align 1
@.str.25 = private unnamed_addr constant [17 x i8] c"there is no key \00", align 1
@.str.26 = private unnamed_addr constant [70 x i8] c" in this map; .get(key, other) gives another value when it is missing\00", align 1
@.str.27 = private unnamed_addr constant [34 x i8] c"chunks needs a size of at least 1\00", align 1
@model_shapes = internal unnamed_addr global ptr null, align 8
@.str.28 = private unnamed_addr constant [28 x i8] c"the program ended with exit\00", align 1
@.str.29 = private unnamed_addr constant [43 x i8] c"the input ended before an answer was given\00", align 1
@.str.30 = private unnamed_addr constant [28 x i8] c"Please enter a whole number\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.32 = private unnamed_addr constant [13 x i8] c"cannot read \00", align 1
@.str.33 = private unnamed_addr constant [4 x i8] c"\EF\BB\BF\00", align 1
@.str.34 = private unnamed_addr constant [20 x i8] c" is not a text file\00", align 1
@.str.35 = private unnamed_addr constant [51 x i8] c" has a row with more values than there are columns\00", align 1
@.str.36 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.37 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.str.38 = private unnamed_addr constant [39 x i8] c"a byte is a number from 0 to 255, not \00", align 1
@.str.39 = private unnamed_addr constant [14 x i8] c" at position \00", align 1
@.str.40 = private unnamed_addr constant [14 x i8] c"cannot write \00", align 1
@argument_count = internal unnamed_addr global i32 0, align 4
@argument_values = internal unnamed_addr global ptr null, align 8
@stack_base = internal unnamed_addr global ptr null, align 8
@.str.41 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.42 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.43 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@rt_zone_offset.open = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.set = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.get = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.shut = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.official = internal unnamed_addr global ptr null, align 8
@.str.44 = private unnamed_addr constant [8 x i16] [i16 105, i16 99, i16 117, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.45 = private unnamed_addr constant [46 x i8] c"time zones need Windows 10 from 2019 or newer\00", align 1
@.str.46 = private unnamed_addr constant [15 x i8] c"ucal_setMillis\00", align 1
@.str.47 = private unnamed_addr constant [9 x i8] c"ucal_get\00", align 1
@.str.48 = private unnamed_addr constant [11 x i8] c"ucal_close\00", align 1
@.str.49 = private unnamed_addr constant [28 x i8] c"ucal_getCanonicalTimeZoneID\00", align 1
@.str.50 = private unnamed_addr constant [10 x i8] c"ucal_open\00", align 1
@.str.51 = private unnamed_addr constant [3 x i8] c"en\00", align 1
@.str.52 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.53 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.54 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.55 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.56 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.57 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.58 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.59 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.60 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@.str.61 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.62 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.63 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [30 x i16] [i16 16, i16 24, i16 32, i16 40, i16 48, i16 56, i16 64, i16 72, i16 80, i16 96, i16 112, i16 128, i16 144, i16 168, i16 200, i16 240, i16 272, i16 336, i16 400, i16 528, i16 656, i16 784, i16 936, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 16
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 16
@watch_stack.watching = internal unnamed_addr global i1 false, align 1
@.str.64 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.65 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@heap = internal unnamed_addr global ptr null, align 8
@heap_units = internal unnamed_addr global i64 0, align 8
@marks = internal unnamed_addr global ptr null, align 8
@blocks = internal unnamed_addr global ptr null, align 8
@table = internal unnamed_addr global ptr null, align 8
@usable = internal unnamed_addr global ptr null, align 8
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 2097152, align 8
@runs = internal global [30 x [2 x %struct.Run]] zeroinitializer, align 16
@top = internal unnamed_addr global i64 0, align 8
@pending_count = internal unnamed_addr global i64 0, align 8
@pending = internal unnamed_addr global ptr null, align 8
@pending_size = internal unnamed_addr global i64 0, align 8
@first_free = internal unnamed_addr global i64 0, align 8
@ready = internal unnamed_addr global i64 0, align 8
@.str.66 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@.str.67 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.68 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.69 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.70 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@empty_lists = internal constant [4 x { ptr, i32, i32, i32, [4 x i8] }] [{ ptr, i32, i32, i32, [4 x i8] } zeroinitializer, { ptr, i32, i32, i32, [4 x i8] } { ptr null, i32 0, i32 0, i32 1, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr null, i32 0, i32 0, i32 2, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr null, i32 0, i32 0, i32 3, [4 x i8] zeroinitializer }], align 16
@empty_maps = internal constant [4 x { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] }] [{ ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } zeroinitializer, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 0, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 0, i8 1, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 1, [2 x i8] zeroinitializer }], align 16
@.str.73 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.74 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.75 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.76 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.77 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.78 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.79 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.80 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.81 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.82 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@.str.83 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 16
@.str.84 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.85 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.86 = private unnamed_addr constant [2 x i8] c")\00", align 1
@fields_of.found_before = internal global [64 x %struct.Fields] zeroinitializer, align 16
@.str.87 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.88 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.90 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.91 = private unnamed_addr constant [4 x i8] c" \09\22\00", align 1
@.str.92 = private unnamed_addr constant [3 x i8] c"\\\22\00", align 1
@__const.run_program.shared = private unnamed_addr constant { i32, [4 x i8], ptr, i32, [4 x i8] } { i32 24, [4 x i8] zeroinitializer, ptr null, i32 1, [4 x i8] zeroinitializer }, align 8
@.str.93 = private unnamed_addr constant [4 x i8] c"NUL\00", align 1
@.str.94 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 16
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 16
@.str.95 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@secure_bytes.generate = internal unnamed_addr global ptr null, align 8
@.str.96 = private unnamed_addr constant [11 x i16] [i16 98, i16 99, i16 114, i16 121, i16 112, i16 116, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.97 = private unnamed_addr constant [16 x i8] c"BCryptGenRandom\00", align 1
@.str.98 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.99 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.100 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.101 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %4 = load ptr, ptr @trying, align 8, !tbaa !14
  store ptr %4, ptr %3, align 16, !tbaa !17
  store ptr %3, ptr @trying, align 8, !tbaa !14
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %6 = call i32 @_setjmp(ptr noundef nonnull %5, ptr noundef null) #51
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #39
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 16, !tbaa !17
  store ptr %12, ptr @trying, align 8, !tbaa !14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret i64 %11
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: nounwind returns_twice
declare dllimport i32 @_setjmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_problem() local_unnamed_addr #3 {
  %1 = load ptr, ptr @problem, align 8, !tbaa !19
  ret ptr %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_files(ptr noundef %0) local_unnamed_addr #4 {
  store ptr %0, ptr @file_names, align 8, !tbaa !19
  ret void
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_status(i64 noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 {
  %4 = add i64 %0, -600
  %5 = icmp ult i64 %4, -200
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #52
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #52
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = load ptr, ptr @trying, align 8, !tbaa !14
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !19
  %8 = load ptr, ptr @trying, align 8, !tbaa !14
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  tail call void @longjmp(ptr noundef nonnull %9, i32 noundef 1) #53
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr @test_name, align 8, !tbaa !19
  %12 = icmp eq ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %10
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #52
  unreachable

14:                                               ; preds = %10
  %15 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = call ptr @__acrt_iob_func(i32 noundef 2) #39
  %18 = call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %17)
  %19 = call ptr @__acrt_iob_func(i32 noundef 2) #39
  %20 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %19)
  %21 = call ptr @__acrt_iob_func(i32 noundef 2) #39
  %22 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %21)
  %23 = call ptr @__acrt_iob_func(i32 noundef 2) #39
  %24 = call i32 @fputs(ptr noundef %0, ptr noundef %23)
  %25 = call ptr @__acrt_iob_func(i32 noundef 2) #39
  %26 = call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %25)
  call void @_Exit(i32 noundef 1) #54
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #52
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull align 1 %0, i64 %3, i1 false)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr nonnull align 1 %1, i64 %5, i1 false)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_missing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.3)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #52
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %4 = add i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = icmp ugt i64 %3, 32
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 1 %0, i64 %3, i1 false)
  br label %45

8:                                                ; preds = %1
  %9 = icmp samesign ugt i64 %3, 15
  br i1 %9, label %10, label %15

10:                                               ; preds = %8
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %12 = getelementptr inbounds i8, ptr %11, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %14 = getelementptr inbounds i8, ptr %13, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %45

15:                                               ; preds = %8
  %16 = icmp samesign ugt i64 %3, 7
  br i1 %16, label %17, label %24

17:                                               ; preds = %15
  %18 = load i64, ptr %0, align 1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %20 = getelementptr inbounds i8, ptr %19, i64 -8
  %21 = load i64, ptr %20, align 1
  store i64 %18, ptr %5, align 1
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %23 = getelementptr inbounds i8, ptr %22, i64 -8
  store i64 %21, ptr %23, align 1
  br label %45

24:                                               ; preds = %15
  %25 = icmp samesign ugt i64 %3, 3
  br i1 %25, label %26, label %33

26:                                               ; preds = %24
  %27 = load i32, ptr %0, align 1
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %29 = getelementptr inbounds i8, ptr %28, i64 -4
  %30 = load i32, ptr %29, align 1
  store i32 %27, ptr %5, align 1
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %32 = getelementptr inbounds i8, ptr %31, i64 -4
  store i32 %30, ptr %32, align 1
  br label %45

33:                                               ; preds = %24
  %34 = icmp eq i64 %3, 0
  br i1 %34, label %45, label %35

35:                                               ; preds = %33
  %36 = lshr i64 %3, 1
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 %36
  %38 = load i8, ptr %37, align 1, !tbaa !21
  %39 = add nsw i64 %3, -1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = load i8, ptr %0, align 1, !tbaa !21
  store i8 %42, ptr %5, align 1, !tbaa !21
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 %36
  store i8 %38, ptr %43, align 1, !tbaa !21
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 %39
  store i8 %41, ptr %44, align 1, !tbaa !21
  br label %45

45:                                               ; preds = %7, %10, %17, %26, %33, %35
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %46, align 1, !tbaa !21
  ret ptr %5
}

; Function Attrs: noreturn nounwind
declare dllimport void @longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.88, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !19
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = load i32, ptr %3, align 16
  %12 = icmp eq i32 %11, 544108320
  %13 = select i1 %12, ptr @.str.74, ptr @.str.23
  %14 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %15 = call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = load i32, ptr %3, align 16
  %17 = icmp eq i32 %16, 544108320
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %21 = call i32 @fputs(ptr noundef nonnull %19, ptr noundef %20)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %22

22:                                               ; preds = %10, %2
  %23 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %24 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %23)
  %25 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %26 = call i32 @fputs(ptr noundef %0, ptr noundef %25)
  %27 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %28 = call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %27)
  %29 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %30 = call i32 @fflush(ptr noundef %29)
  %31 = load i64, ptr @failed, align 8, !tbaa !22
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr @failed, align 8, !tbaa !22
  call fastcc void @end_test()
  unreachable
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fflush(ptr noundef captures(none)) local_unnamed_addr #8

declare dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal fastcc void @write_place(ptr noundef nonnull %0, i32 noundef %1) unnamed_addr #6 {
  %3 = load ptr, ptr @file_names, align 8, !tbaa !19
  %4 = icmp eq ptr %3, null
  br i1 %4, label %32, label %5

5:                                                ; preds = %2
  %6 = load i8, ptr %3, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %24, label %8

8:                                                ; preds = %5, %17
  %9 = phi i32 [ %19, %17 ], [ 0, %5 ]
  %10 = phi ptr [ %11, %17 ], [ @.str.10, %5 ]
  %11 = phi ptr [ %21, %17 ], [ %3, %5 ]
  %12 = phi i32 [ %15, %17 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #39
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.61)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #39
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %24, label %8

24:                                               ; preds = %8, %17, %5
  %25 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %15, %17 ]
  %26 = phi ptr [ @.str.10, %5 ], [ %10, %8 ], [ %11, %17 ]
  %27 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %19, %17 ]
  %28 = icmp eq i32 %25, 0
  br i1 %28, label %32, label %29

29:                                               ; preds = %24
  %30 = sub nsw i32 %1, %25
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.62, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.63, i32 noundef %1)
  br label %34

34:                                               ; preds = %32, %29
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fputs(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree noreturn
declare dso_local void @_Exit(i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal void @rt_start() local_unnamed_addr #6 {
  tail call fastcc void @find_stack()
  %1 = load i64, ptr @root_count, align 8, !tbaa !22
  %2 = icmp eq i64 %1, 4096
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  tail call fastcc void @out_of_memory() #52
  unreachable

4:                                                ; preds = %0
  %5 = add i64 %1, 1
  store i64 %5, ptr @root_count, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw ptr, ptr @roots, i64 %1
  store ptr @problem, ptr %6, align 8, !tbaa !24
  %7 = tail call i32 @SetConsoleOutputCP(i32 noundef 65001) #39
  %8 = tail call i32 @SetConsoleCP(i32 noundef 65001) #39
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @find_stack() unnamed_addr #6 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @GetCurrentThreadStackLimits(ptr noundef nonnull %2, ptr noundef nonnull %3) #39
  %4 = load i64, ptr %3, align 8, !tbaa !22
  %5 = inttoptr i64 %4 to ptr
  store ptr %5, ptr @stack_base, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #39
  store i32 65536, ptr %1, align 4, !tbaa !26
  %6 = call i32 @SetThreadStackGuarantee(ptr noundef nonnull %1) #39
  %7 = load i1, ptr @watch_stack.watching, align 1
  br i1 %7, label %10, label %8

8:                                                ; preds = %0
  %9 = call ptr @AddVectoredExceptionHandler(i32 noundef 1, ptr noundef nonnull @broken_access) #39
  br label %10

10:                                               ; preds = %0, %8
  store i1 true, ptr @watch_stack.watching, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #39
  br label %39

11:                                               ; preds = %39
  %12 = load ptr, ptr @heap, align 8, !tbaa !19
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %38

14:                                               ; preds = %11
  store i64 16777216, ptr @heap_units, align 8, !tbaa !22
  br label %16

15:                                               ; preds = %22
  call fastcc void @out_of_memory() #52
  unreachable

16:                                               ; preds = %22, %14
  %17 = phi i64 [ 16777216, %14 ], [ %24, %22 ]
  %18 = mul nuw nsw i64 %17, 66121
  %19 = add nuw nsw i64 %18, 65536
  %20 = call ptr @VirtualAlloc(ptr noundef null, i64 noundef range(i64 541728768, 1109326364673) %19, i32 noundef 8192, i32 noundef 4) #39
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %26

22:                                               ; preds = %16
  %23 = load i64, ptr @heap_units, align 8, !tbaa !22
  %24 = lshr i64 %23, 1
  store i64 %24, ptr @heap_units, align 8, !tbaa !22
  %25 = icmp ult i64 %23, 16384
  br i1 %25, label %15, label %16, !llvm.loop !28

26:                                               ; preds = %16
  %27 = ptrtoint ptr %20 to i64
  %28 = add i64 %27, 65535
  %29 = and i64 %28, -65536
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr @heap, align 8, !tbaa !19
  %31 = load i64, ptr @heap_units, align 8, !tbaa !22
  %32 = shl nuw nsw i64 %31, 16
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 %32
  store ptr %33, ptr @marks, align 8, !tbaa !30
  %34 = shl nuw nsw i64 %31, 9
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 %34
  store ptr %35, ptr @blocks, align 8, !tbaa !32
  %36 = getelementptr inbounds nuw %struct.Block, ptr %35, i64 %31
  store ptr %36, ptr @table, align 8, !tbaa !34
  %37 = getelementptr inbounds nuw ptr, ptr %36, i64 %31
  store ptr %37, ptr @usable, align 8, !tbaa !19
  br label %38

38:                                               ; preds = %11, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret void

39:                                               ; preds = %52, %10
  %40 = phi i64 [ 0, %10 ], [ %60, %52 ]
  %41 = phi i64 [ 0, %10 ], [ %63, %52 ]
  %42 = shl nuw nsw i64 %41, 3
  %43 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %40
  %44 = load i16, ptr %43, align 2, !tbaa !36
  %45 = zext i16 %44 to i64
  %46 = icmp samesign ugt i64 %42, %45
  %47 = zext i1 %46 to i64
  %48 = add i64 %40, %47
  %49 = trunc i64 %48 to i8
  %50 = getelementptr inbounds nuw i8, ptr @class_of, i64 %41
  store i8 %49, ptr %50, align 2, !tbaa !21
  %51 = icmp eq i64 %41, 1032
  br i1 %51, label %11, label %52, !llvm.loop !38

52:                                               ; preds = %39
  %53 = or disjoint i64 %41, 1
  %54 = shl nuw nsw i64 %53, 3
  %55 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %48
  %56 = load i16, ptr %55, align 2, !tbaa !36
  %57 = zext i16 %56 to i64
  %58 = icmp samesign ugt i64 %54, %57
  %59 = zext i1 %58 to i64
  %60 = add i64 %48, %59
  %61 = trunc i64 %60 to i8
  %62 = getelementptr inbounds nuw i8, ptr @class_of, i64 %53
  store i8 %61, ptr %62, align 1, !tbaa !21
  %63 = add nuw nsw i64 %41, 2
  br label %39
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #52
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !22
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !24
  ret void
}

declare dllimport i32 @SetConsoleOutputCP(i32 noundef) local_unnamed_addr #9

declare dllimport i32 @SetConsoleCP(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal void @rt_end() local_unnamed_addr #6 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %2 = tail call i32 @fflush(ptr noundef %1)
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_add(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #52
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.sadd.with.overflow.i64(i64, i64) #11

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_sub(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #52
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.ssub.with.overflow.i64(i64, i64) #11

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_mul(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #52
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #11

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_left(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #52
  unreachable

6:                                                ; preds = %3
  %7 = icmp samesign ugt i64 %1, 63
  %8 = shl i64 %0, %1
  %9 = select i1 %7, i64 0, i64 %8
  %10 = icmp eq i64 %0, 0
  br i1 %10, label %17, label %11

11:                                               ; preds = %6
  %12 = icmp samesign ult i64 %1, 63
  %13 = ashr i64 %9, %1
  %14 = icmp eq i64 %13, %0
  %15 = select i1 %12, i1 %14, i1 false
  br i1 %15, label %17, label %16

16:                                               ; preds = %11
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #52
  unreachable

17:                                               ; preds = %11, %6
  ret i64 %9
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_right(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #52
  unreachable

6:                                                ; preds = %3
  %7 = tail call i64 @llvm.umin.i64(i64 %1, i64 63)
  %8 = ashr i64 %0, %7
  ret i64 %8
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_floordiv(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  switch i64 %1, label %11 [
    i64 0, label %4
    i64 -1, label %5
  ]

4:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #52
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #52
  unreachable

9:                                                ; preds = %5
  %10 = extractvalue { i64, i1 } %6, 0
  br label %19

11:                                               ; preds = %3
  %12 = sdiv i64 %0, %1
  %13 = srem i64 %0, %1
  %14 = icmp eq i64 %13, 0
  %15 = xor i64 %13, %1
  %16 = ashr i64 %15, 63
  %17 = select i1 %14, i64 0, i64 %16
  %18 = add i64 %17, %12
  br label %19

19:                                               ; preds = %11, %9
  %20 = phi i64 [ %10, %9 ], [ %18, %11 ]
  ret i64 %20
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_mod(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  switch i64 %1, label %5 [
    i64 0, label %4
    i64 -1, label %13
  ]

4:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #52
  unreachable

5:                                                ; preds = %3
  %6 = srem i64 %0, %1
  %7 = icmp eq i64 %6, 0
  %8 = xor i64 %6, %1
  %9 = icmp sgt i64 %8, -1
  %10 = or i1 %7, %9
  %11 = select i1 %10, i64 0, i64 %1
  %12 = add nsw i64 %11, %6
  br label %13

13:                                               ; preds = %3, %5
  %14 = phi i64 [ %12, %5 ], [ 0, %3 ]
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_div(double noundef %0, double noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = fcmp oeq double %1, 0.000000e+00
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #52
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: noinline nounwind uwtable
define internal ptr @rt_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = alloca i8, align 1
  %4 = shl i64 %0, 3
  %5 = icmp ne i64 %1, 0
  %6 = load i64, ptr @allocated, align 8, !tbaa !22
  %7 = load i64, ptr @next_collection, align 8, !tbaa !22
  %8 = icmp ugt i64 %6, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %10

10:                                               ; preds = %9, %2
  %11 = icmp ugt i64 %4, 8256
  br i1 %11, label %12, label %47

12:                                               ; preds = %10
  %13 = load i64, ptr @allocated, align 8, !tbaa !22
  %14 = add i64 %13, %4
  store i64 %14, ptr @allocated, align 8, !tbaa !22
  %15 = zext i1 %5 to i8
  %16 = add i64 %4, 67583
  %17 = lshr i64 %16, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %18 = call fastcc ptr @take_units(i64 noundef %17, ptr noundef %3)
  %19 = load ptr, ptr @blocks, align 8, !tbaa !32
  %20 = ptrtoint ptr %18 to i64
  %21 = ptrtoint ptr %19 to i64
  %22 = sub i64 %20, %21
  %23 = lshr exact i64 %22, 6
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %18, i8 0, i64 16, i1 false)
  store i64 %4, ptr %24, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 24
  store i64 1, ptr %25, align 8, !tbaa !22
  %26 = getelementptr inbounds nuw i8, ptr %18, i64 32
  store i64 %17, ptr %26, align 8, !tbaa !22
  %27 = getelementptr inbounds nuw i8, ptr %18, i64 40
  store i64 0, ptr %27, align 8, !tbaa !22
  %28 = getelementptr inbounds nuw i8, ptr %18, i64 48
  store i8 %15, ptr %28, align 8, !tbaa !39
  %29 = getelementptr inbounds nuw i8, ptr %18, i64 49
  %30 = getelementptr inbounds nuw i8, ptr %18, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %29, i8 0, i64 7, i1 false)
  %31 = load ptr, ptr @marks, align 8, !tbaa !30
  %32 = getelementptr inbounds i64, ptr %31, i64 %22
  store i64 0, ptr %32, align 8, !tbaa !22
  %33 = load ptr, ptr @heap, align 8, !tbaa !19
  %34 = shl i64 %22, 10
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 %34
  %36 = mul i64 %23, 320
  %37 = and i64 %36, 1984
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 %37
  store ptr %38, ptr %30, align 8, !tbaa !41
  %39 = xor i1 %5, true
  %40 = load i8, ptr %3, align 1, !range !43
  %41 = trunc nuw i8 %40 to i1
  %42 = select i1 %39, i1 true, i1 %41
  br i1 %42, label %45, label %43

43:                                               ; preds = %12
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %38, i8 0, i64 range(i64 8257, 0) %4, i1 false)
  %44 = load ptr, ptr %30, align 8, !tbaa !41
  br label %45

45:                                               ; preds = %12, %43
  %46 = phi ptr [ %44, %43 ], [ %38, %12 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %84

47:                                               ; preds = %10
  %48 = and i64 %0, 2305843009213693951
  %49 = getelementptr inbounds nuw i8, ptr @class_of, i64 %48
  %50 = load i8, ptr %49, align 1, !tbaa !21
  %51 = zext i8 %50 to i64
  %52 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %51
  %53 = load i16, ptr %52, align 2, !tbaa !36
  %54 = zext i16 %53 to i64
  %55 = load i64, ptr @allocated, align 8, !tbaa !22
  %56 = add i64 %55, %54
  store i64 %56, ptr @allocated, align 8, !tbaa !22
  %57 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %51
  %58 = zext i1 %5 to i64
  %59 = getelementptr inbounds nuw %struct.Run, ptr %57, i64 %58
  %60 = load ptr, ptr %59, align 8, !tbaa !44
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %62 = load ptr, ptr %61, align 8, !tbaa !47
  %63 = icmp ult ptr %60, %62
  br i1 %63, label %64, label %66

64:                                               ; preds = %47
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 %54
  store ptr %65, ptr %59, align 8, !tbaa !44
  br label %68

66:                                               ; preds = %47
  %67 = tail call fastcc ptr @next_cell(ptr noundef nonnull %59, i64 noundef %54, i1 noundef zeroext %5)
  br label %68

68:                                               ; preds = %66, %64
  %69 = phi ptr [ %60, %64 ], [ %67, %66 ]
  br i1 %5, label %70, label %84

70:                                               ; preds = %68
  %71 = add i8 %50, -7
  %72 = icmp ult i8 %71, 23
  br i1 %72, label %73, label %74

73:                                               ; preds = %70
  tail call void @llvm.memset.p0.i64(ptr align 1 %69, i8 0, i64 range(i64 0, 65536) %54, i1 false)
  br label %84

74:                                               ; preds = %70
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %69, i8 0, i64 16, i1 false)
  %75 = add i8 %50, -3
  %76 = icmp ult i8 %75, 27
  br i1 %76, label %77, label %81

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %69, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %78, i8 0, i64 16, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %69, i64 %54
  %80 = getelementptr inbounds i8, ptr %79, i64 -32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %80, i8 0, i64 16, i1 false)
  br label %81

81:                                               ; preds = %77, %74
  %82 = getelementptr inbounds nuw i8, ptr %69, i64 %54
  %83 = getelementptr inbounds i8, ptr %82, i64 -16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %83, i8 0, i64 16, i1 false)
  br label %84

84:                                               ; preds = %81, %73, %45, %68
  %85 = phi ptr [ %46, %45 ], [ %69, %68 ], [ %69, %73 ], [ %69, %81 ]
  ret ptr %85
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #5 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.66, ptr noundef %3)
  tail call void @_Exit(i32 noundef 1) #54
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @rt_alloc(i64 noundef %0, i1 noundef zeroext %1) unnamed_addr #0 {
  %3 = alloca i8, align 1
  %4 = add i64 %0, 1
  %5 = load i64, ptr @allocated, align 8, !tbaa !22
  %6 = load i64, ptr @next_collection, align 8, !tbaa !22
  %7 = icmp ugt i64 %5, %6
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %9

9:                                                ; preds = %8, %2
  %10 = icmp ugt i64 %4, 8256
  br i1 %10, label %11, label %46

11:                                               ; preds = %9
  %12 = load i64, ptr @allocated, align 8, !tbaa !22
  %13 = add i64 %12, %4
  store i64 %13, ptr @allocated, align 8, !tbaa !22
  %14 = zext i1 %1 to i8
  %15 = add i64 %0, 67584
  %16 = lshr i64 %15, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %17 = call fastcc ptr @take_units(i64 noundef %16, ptr noundef %3)
  %18 = load ptr, ptr @blocks, align 8, !tbaa !32
  %19 = ptrtoint ptr %17 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = lshr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %17, i8 0, i64 16, i1 false)
  store i64 %4, ptr %23, align 8, !tbaa !22
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store i64 1, ptr %24, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 32
  store i64 %16, ptr %25, align 8, !tbaa !22
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 40
  store i64 0, ptr %26, align 8, !tbaa !22
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 48
  store i8 %14, ptr %27, align 8, !tbaa !39
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 49
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %28, i8 0, i64 7, i1 false)
  %30 = load ptr, ptr @marks, align 8, !tbaa !30
  %31 = getelementptr inbounds i64, ptr %30, i64 %21
  store i64 0, ptr %31, align 8, !tbaa !22
  %32 = load ptr, ptr @heap, align 8, !tbaa !19
  %33 = shl i64 %21, 10
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 %33
  %35 = mul i64 %22, 320
  %36 = and i64 %35, 1984
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 %36
  store ptr %37, ptr %29, align 8, !tbaa !41
  %38 = xor i1 %1, true
  %39 = load i8, ptr %3, align 1, !range !43
  %40 = trunc nuw i8 %39 to i1
  %41 = select i1 %38, i1 true, i1 %40
  br i1 %41, label %44, label %42

42:                                               ; preds = %11
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %37, i8 0, i64 range(i64 8257, 0) %4, i1 false)
  %43 = load ptr, ptr %29, align 8, !tbaa !41
  br label %44

44:                                               ; preds = %11, %42
  %45 = phi ptr [ %43, %42 ], [ %37, %11 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %84

46:                                               ; preds = %9
  %47 = add nsw i64 %0, 8
  %48 = lshr i64 %47, 3
  %49 = getelementptr inbounds nuw i8, ptr @class_of, i64 %48
  %50 = load i8, ptr %49, align 1, !tbaa !21
  %51 = zext i8 %50 to i64
  %52 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %51
  %53 = load i16, ptr %52, align 2, !tbaa !36
  %54 = zext i16 %53 to i64
  %55 = load i64, ptr @allocated, align 8, !tbaa !22
  %56 = add i64 %55, %54
  store i64 %56, ptr @allocated, align 8, !tbaa !22
  %57 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %51
  %58 = zext i1 %1 to i64
  %59 = getelementptr inbounds nuw %struct.Run, ptr %57, i64 %58
  %60 = load ptr, ptr %59, align 8, !tbaa !44
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %62 = load ptr, ptr %61, align 8, !tbaa !47
  %63 = icmp ult ptr %60, %62
  br i1 %63, label %64, label %66

64:                                               ; preds = %46
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 %54
  store ptr %65, ptr %59, align 8, !tbaa !44
  br label %68

66:                                               ; preds = %46
  %67 = tail call fastcc ptr @next_cell(ptr noundef nonnull %59, i64 noundef %54, i1 noundef zeroext %1)
  br label %68

68:                                               ; preds = %66, %64
  %69 = phi ptr [ %60, %64 ], [ %67, %66 ]
  br i1 %1, label %70, label %84

70:                                               ; preds = %68
  %71 = add i8 %50, -7
  %72 = icmp ult i8 %71, 23
  br i1 %72, label %73, label %74

73:                                               ; preds = %70
  tail call void @llvm.memset.p0.i64(ptr align 1 %69, i8 0, i64 range(i64 0, 65536) %54, i1 false)
  br label %84

74:                                               ; preds = %70
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %69, i8 0, i64 16, i1 false)
  %75 = add i8 %50, -3
  %76 = icmp ult i8 %75, 27
  br i1 %76, label %77, label %81

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %69, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %78, i8 0, i64 16, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %69, i64 %54
  %80 = getelementptr inbounds i8, ptr %79, i64 -32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %80, i8 0, i64 16, i1 false)
  br label %81

81:                                               ; preds = %77, %74
  %82 = getelementptr inbounds nuw i8, ptr %69, i64 %54
  %83 = getelementptr inbounds i8, ptr %82, i64 -16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %83, i8 0, i64 16, i1 false)
  br label %84

84:                                               ; preds = %81, %73, %44, %68
  %85 = phi ptr [ %45, %44 ], [ %69, %68 ], [ %69, %73 ], [ %69, %81 ]
  ret ptr %85
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  %4 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %6

6:                                                ; preds = %6, %1
  %7 = phi i64 [ 0, %1 ], [ %12, %6 ]
  %8 = phi i64 [ %4, %1 ], [ %14, %6 ]
  %9 = urem i64 %8, 10
  %10 = trunc nuw nsw i64 %9 to i8
  %11 = or disjoint i8 %10, 48
  %12 = add i64 %7, 1
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 %7
  store i8 %11, ptr %13, align 1, !tbaa !21
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !48

16:                                               ; preds = %6
  %17 = icmp slt i64 %0, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %16
  store i8 45, ptr %3, align 16, !tbaa !21
  br label %19

19:                                               ; preds = %18, %16
  %20 = phi ptr [ %5, %18 ], [ %3, %16 ]
  %21 = phi i64 [ 1, %18 ], [ 0, %16 ]
  %22 = icmp eq i64 %12, 0
  br i1 %22, label %49, label %23

23:                                               ; preds = %19
  %24 = icmp ult i64 %12, 32
  br i1 %24, label %46, label %25

25:                                               ; preds = %23
  %26 = and i64 %12, -32
  %27 = or disjoint i64 %21, %26
  %28 = and i64 %12, 31
  br label %29

29:                                               ; preds = %29, %25
  %30 = phi i64 [ 0, %25 ], [ %41, %29 ]
  %31 = sub i64 %7, %30
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 %31
  %33 = getelementptr inbounds i8, ptr %32, i64 -15
  %34 = getelementptr inbounds i8, ptr %32, i64 -31
  %35 = load <16 x i8>, ptr %33, align 1, !tbaa !21
  %36 = load <16 x i8>, ptr %34, align 1, !tbaa !21
  %37 = shufflevector <16 x i8> %35, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %38 = shufflevector <16 x i8> %36, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 %30
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  store <16 x i8> %37, ptr %39, align 1, !tbaa !21
  store <16 x i8> %38, ptr %40, align 1, !tbaa !21
  %41 = add nuw i64 %30, 32
  %42 = icmp eq i64 %41, %26
  br i1 %42, label %43, label %29, !llvm.loop !49

43:                                               ; preds = %29
  %44 = icmp eq i64 %12, %26
  %45 = add i64 %27, -1
  br i1 %44, label %61, label %46

46:                                               ; preds = %23, %43
  %47 = phi i64 [ %21, %23 ], [ %27, %43 ]
  %48 = phi i64 [ %12, %23 ], [ %28, %43 ]
  br label %52

49:                                               ; preds = %19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  %50 = add nuw nsw i64 %21, 1
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %50, i1 noundef zeroext false)
  br label %93

52:                                               ; preds = %46, %52
  %53 = phi i64 [ %58, %52 ], [ %47, %46 ]
  %54 = phi i64 [ %55, %52 ], [ %48, %46 ]
  %55 = add i64 %54, -1
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = add i64 %53, 1
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %53
  store i8 %57, ptr %59, align 1, !tbaa !21
  %60 = icmp eq i64 %55, 0
  br i1 %60, label %61, label %52, !llvm.loop !52

61:                                               ; preds = %52, %43
  %62 = phi i64 [ %45, %43 ], [ %53, %52 ]
  %63 = phi i64 [ %27, %43 ], [ %58, %52 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  %64 = add i64 %62, 2
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %64, i1 noundef zeroext false)
  %66 = icmp ugt i64 %63, 32
  br i1 %66, label %67, label %68

67:                                               ; preds = %61
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %65, ptr nonnull readonly align 16 %3, i64 %63, i1 false)
  br label %107

68:                                               ; preds = %61
  %69 = icmp samesign ugt i64 %63, 15
  br i1 %69, label %70, label %75

70:                                               ; preds = %68
  %71 = getelementptr inbounds nuw i8, ptr %3, i64 %63
  %72 = getelementptr inbounds i8, ptr %71, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %65, ptr noundef nonnull readonly align 16 dereferenceable(16) %3, i64 16, i1 false)
  %73 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %74 = getelementptr inbounds i8, ptr %73, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %74, ptr noundef nonnull align 1 dereferenceable(16) %72, i64 16, i1 false)
  br label %107

75:                                               ; preds = %68
  %76 = icmp samesign ugt i64 %63, 7
  br i1 %76, label %77, label %84

77:                                               ; preds = %75
  %78 = load i64, ptr %3, align 16
  %79 = getelementptr inbounds nuw i8, ptr %3, i64 %63
  %80 = getelementptr inbounds i8, ptr %79, i64 -8
  %81 = load i64, ptr %80, align 1
  store i64 %78, ptr %65, align 1
  %82 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %83 = getelementptr inbounds i8, ptr %82, i64 -8
  store i64 %81, ptr %83, align 1
  br label %107

84:                                               ; preds = %75
  %85 = icmp samesign ugt i64 %63, 3
  br i1 %85, label %86, label %93

86:                                               ; preds = %84
  %87 = load i32, ptr %3, align 16
  %88 = getelementptr inbounds nuw i8, ptr %3, i64 %63
  %89 = getelementptr inbounds i8, ptr %88, i64 -4
  %90 = load i32, ptr %89, align 1
  store i32 %87, ptr %65, align 1
  %91 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %92 = getelementptr inbounds i8, ptr %91, i64 -4
  store i32 %90, ptr %92, align 1
  br label %107

93:                                               ; preds = %49, %84
  %94 = phi i64 [ %21, %49 ], [ %63, %84 ]
  %95 = phi ptr [ %51, %49 ], [ %65, %84 ]
  %96 = icmp eq i64 %94, 0
  br i1 %96, label %107, label %97

97:                                               ; preds = %93
  %98 = lshr i64 %94, 1
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 %98
  %100 = load i8, ptr %99, align 1, !tbaa !21
  %101 = add nsw i64 %94, -1
  %102 = getelementptr inbounds nuw i8, ptr %3, i64 %101
  %103 = load i8, ptr %102, align 1, !tbaa !21
  %104 = load i8, ptr %3, align 16, !tbaa !21
  store i8 %104, ptr %95, align 1, !tbaa !21
  %105 = getelementptr inbounds nuw i8, ptr %95, i64 %98
  store i8 %100, ptr %105, align 1, !tbaa !21
  %106 = getelementptr inbounds nuw i8, ptr %95, i64 %101
  store i8 %103, ptr %106, align 1, !tbaa !21
  br label %107

107:                                              ; preds = %67, %70, %77, %86, %93, %97
  %108 = phi ptr [ %65, %67 ], [ %65, %70 ], [ %65, %77 ], [ %65, %86 ], [ %95, %93 ], [ %95, %97 ]
  %109 = phi i64 [ %63, %67 ], [ %63, %70 ], [ %63, %77 ], [ %63, %86 ], [ 0, %93 ], [ %94, %97 ]
  %110 = getelementptr inbounds nuw i8, ptr %108, i64 %109
  store i8 0, ptr %110, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret ptr %108
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call fastcc void @write_dec(ptr noundef nonnull %3, double noundef %0)
  %4 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %3) #39
  %5 = add i64 %4, 1
  %6 = call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = icmp ugt i64 %4, 32
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %6, ptr nonnull readonly align 16 %3, i64 %4, i1 false)
  br label %46

9:                                                ; preds = %1
  %10 = icmp samesign ugt i64 %4, 15
  br i1 %10, label %11, label %16

11:                                               ; preds = %9
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 %4
  %13 = getelementptr inbounds i8, ptr %12, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %13, i64 16, i1 false)
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %6, ptr noundef nonnull readonly align 16 dereferenceable(16) %3, i64 16, i1 false)
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  %15 = getelementptr inbounds i8, ptr %14, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %15, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %46

16:                                               ; preds = %9
  %17 = icmp samesign ugt i64 %4, 7
  br i1 %17, label %18, label %25

18:                                               ; preds = %16
  %19 = load i64, ptr %3, align 16
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 %4
  %21 = getelementptr inbounds i8, ptr %20, i64 -8
  %22 = load i64, ptr %21, align 1
  store i64 %19, ptr %6, align 1
  %23 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  %24 = getelementptr inbounds i8, ptr %23, i64 -8
  store i64 %22, ptr %24, align 1
  br label %46

25:                                               ; preds = %16
  %26 = icmp samesign ugt i64 %4, 3
  br i1 %26, label %27, label %34

27:                                               ; preds = %25
  %28 = load i32, ptr %3, align 16
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 %4
  %30 = getelementptr inbounds i8, ptr %29, i64 -4
  %31 = load i32, ptr %30, align 1
  store i32 %28, ptr %6, align 1
  %32 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  %33 = getelementptr inbounds i8, ptr %32, i64 -4
  store i32 %31, ptr %33, align 1
  br label %46

34:                                               ; preds = %25
  %35 = icmp eq i64 %4, 0
  br i1 %35, label %46, label %36

36:                                               ; preds = %34
  %37 = lshr i64 %4, 1
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 %37
  %39 = load i8, ptr %38, align 1, !tbaa !21
  %40 = add nsw i64 %4, -1
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 %40
  %42 = load i8, ptr %41, align 1, !tbaa !21
  %43 = load i8, ptr %3, align 16, !tbaa !21
  store i8 %43, ptr %6, align 1, !tbaa !21
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 %37
  store i8 %39, ptr %44, align 1, !tbaa !21
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 %40
  store i8 %42, ptr %45, align 1, !tbaa !21
  br label %46

46:                                               ; preds = %8, %11, %18, %27, %34, %36
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  store i8 0, ptr %47, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret ptr %6
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
  %3 = alloca [20 x i8], align 16
  %4 = fcmp olt double %1, 0.000000e+00
  %5 = fneg double %1
  %6 = select i1 %4, double %5, double %1
  %7 = fcmp ult double %6, 1.000000e-03
  %8 = fcmp uge double %6, 1.000000e+09
  %9 = or i1 %7, %8
  br i1 %9, label %15, label %10

10:                                               ; preds = %2
  %11 = fadd double %6, 5.000000e-01
  %12 = fptosi double %11 to i64
  %13 = sitofp i64 %12 to double
  %14 = fcmp oeq double %6, %13
  br i1 %14, label %19, label %98

15:                                               ; preds = %128, %2
  %16 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.67, i32 noundef 15, double noundef %1)
  %17 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #39
  %18 = fcmp oeq double %17, %1
  br i1 %18, label %143, label %136

19:                                               ; preds = %128, %122, %116, %110, %104, %98, %10
  %20 = phi i64 [ 1, %10 ], [ 10, %98 ], [ 100, %104 ], [ 1000, %110 ], [ 10000, %116 ], [ 100000, %122 ], [ 1000000, %128 ]
  %21 = phi i64 [ %12, %10 ], [ %100, %98 ], [ %106, %104 ], [ %112, %110 ], [ %118, %116 ], [ %124, %122 ], [ %130, %128 ]
  br i1 %4, label %22, label %24

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1
  store i8 45, ptr %0, align 1, !tbaa !21
  br label %24

24:                                               ; preds = %22, %19
  %25 = phi ptr [ %23, %22 ], [ %0, %19 ]
  %26 = sdiv i64 %21, %20
  %27 = srem i64 %21, %20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %28 = tail call i64 @llvm.abs.i64(i64 %26, i1 false)
  br label %29

29:                                               ; preds = %29, %24
  %30 = phi i64 [ 0, %24 ], [ %35, %29 ]
  %31 = phi i64 [ %28, %24 ], [ %37, %29 ]
  %32 = urem i64 %31, 10
  %33 = trunc nuw nsw i64 %32 to i8
  %34 = or disjoint i8 %33, 48
  %35 = add i64 %30, 1
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 %30
  store i8 %34, ptr %36, align 1, !tbaa !21
  %37 = udiv i64 %31, 10
  %38 = icmp ult i64 %31, 10
  br i1 %38, label %39, label %29, !llvm.loop !48

39:                                               ; preds = %29
  %40 = icmp slt i64 %26, 0
  br i1 %40, label %41, label %42

41:                                               ; preds = %39
  store i8 45, ptr %25, align 1, !tbaa !21
  br label %42

42:                                               ; preds = %41, %39
  %43 = phi i64 [ 1, %41 ], [ 0, %39 ]
  %44 = icmp eq i64 %35, 0
  br i1 %44, label %80, label %45

45:                                               ; preds = %42
  %46 = icmp ult i64 %35, 32
  br i1 %46, label %68, label %47

47:                                               ; preds = %45
  %48 = and i64 %35, -32
  %49 = or disjoint i64 %43, %48
  %50 = and i64 %35, 31
  %51 = getelementptr inbounds nuw i8, ptr %25, i64 %43
  br label %52

52:                                               ; preds = %52, %47
  %53 = phi i64 [ 0, %47 ], [ %64, %52 ]
  %54 = sub i64 %30, %53
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 %54
  %56 = getelementptr inbounds i8, ptr %55, i64 -15
  %57 = getelementptr inbounds i8, ptr %55, i64 -31
  %58 = load <16 x i8>, ptr %56, align 1, !tbaa !21
  %59 = load <16 x i8>, ptr %57, align 1, !tbaa !21
  %60 = shufflevector <16 x i8> %58, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %61 = shufflevector <16 x i8> %59, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %62 = getelementptr inbounds nuw i8, ptr %51, i64 %53
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  store <16 x i8> %60, ptr %62, align 1, !tbaa !21
  store <16 x i8> %61, ptr %63, align 1, !tbaa !21
  %64 = add nuw i64 %53, 32
  %65 = icmp eq i64 %64, %48
  br i1 %65, label %66, label %52, !llvm.loop !53

66:                                               ; preds = %52
  %67 = icmp eq i64 %35, %48
  br i1 %67, label %80, label %68

68:                                               ; preds = %45, %66
  %69 = phi i64 [ %43, %45 ], [ %49, %66 ]
  %70 = phi i64 [ %35, %45 ], [ %50, %66 ]
  br label %71

71:                                               ; preds = %68, %71
  %72 = phi i64 [ %77, %71 ], [ %69, %68 ]
  %73 = phi i64 [ %74, %71 ], [ %70, %68 ]
  %74 = add i64 %73, -1
  %75 = getelementptr inbounds nuw i8, ptr %3, i64 %74
  %76 = load i8, ptr %75, align 1, !tbaa !21
  %77 = add i64 %72, 1
  %78 = getelementptr inbounds nuw i8, ptr %25, i64 %72
  store i8 %76, ptr %78, align 1, !tbaa !21
  %79 = icmp eq i64 %74, 0
  br i1 %79, label %80, label %71, !llvm.loop !54

80:                                               ; preds = %71, %66, %42
  %81 = phi i64 [ %43, %42 ], [ %49, %66 ], [ %77, %71 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  %82 = getelementptr inbounds nuw i8, ptr %25, i64 %81
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 1
  store i8 46, ptr %82, align 1, !tbaa !21
  br i1 %14, label %84, label %86

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 2
  store i8 48, ptr %83, align 1, !tbaa !21
  br label %134

86:                                               ; preds = %80, %86
  %87 = phi i64 [ %89, %86 ], [ %20, %80 ]
  %88 = phi ptr [ %95, %86 ], [ %83, %80 ]
  %89 = sdiv i64 %87, 10
  %90 = sdiv i64 %27, %89
  %91 = trunc i64 %90 to i32
  %92 = srem i32 %91, 10
  %93 = trunc nsw i32 %92 to i8
  %94 = add nsw i8 %93, 48
  %95 = getelementptr inbounds nuw i8, ptr %88, i64 1
  store i8 %94, ptr %88, align 1, !tbaa !21
  %96 = add nsw i64 %89, 9
  %97 = icmp ult i64 %96, 19
  br i1 %97, label %134, label %86, !llvm.loop !55

98:                                               ; preds = %10
  %99 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+01, double 5.000000e-01)
  %100 = fptosi double %99 to i64
  %101 = sitofp i64 %100 to double
  %102 = fdiv double %101, 1.000000e+01
  %103 = fcmp une double %102, %6
  br i1 %103, label %104, label %19

104:                                              ; preds = %98
  %105 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+02, double 5.000000e-01)
  %106 = fptosi double %105 to i64
  %107 = sitofp i64 %106 to double
  %108 = fdiv double %107, 1.000000e+02
  %109 = fcmp une double %108, %6
  br i1 %109, label %110, label %19

110:                                              ; preds = %104
  %111 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+03, double 5.000000e-01)
  %112 = fptosi double %111 to i64
  %113 = sitofp i64 %112 to double
  %114 = fdiv double %113, 1.000000e+03
  %115 = fcmp une double %114, %6
  br i1 %115, label %116, label %19

116:                                              ; preds = %110
  %117 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+04, double 5.000000e-01)
  %118 = fptosi double %117 to i64
  %119 = sitofp i64 %118 to double
  %120 = fdiv double %119, 1.000000e+04
  %121 = fcmp une double %120, %6
  br i1 %121, label %122, label %19

122:                                              ; preds = %116
  %123 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+05, double 5.000000e-01)
  %124 = fptosi double %123 to i64
  %125 = sitofp i64 %124 to double
  %126 = fdiv double %125, 1.000000e+05
  %127 = fcmp une double %126, %6
  br i1 %127, label %128, label %19

128:                                              ; preds = %122
  %129 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+06, double 5.000000e-01)
  %130 = fptosi double %129 to i64
  %131 = sitofp i64 %130 to double
  %132 = fdiv double %131, 1.000000e+06
  %133 = fcmp une double %132, %6
  br i1 %133, label %15, label %19

134:                                              ; preds = %86, %84
  %135 = phi ptr [ %85, %84 ], [ %95, %86 ]
  store i8 0, ptr %135, align 1, !tbaa !21
  br label %152

136:                                              ; preds = %15
  %137 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.67, i32 noundef 16, double noundef %1)
  %138 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #39
  %139 = fcmp oeq double %138, %1
  br i1 %139, label %143, label %140

140:                                              ; preds = %136
  %141 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.67, i32 noundef 17, double noundef %1)
  %142 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #39
  br label %143

143:                                              ; preds = %140, %136, %15
  %144 = tail call double @llvm.fabs.f64(double %1)
  %145 = fcmp ueq double %144, 0x7FF0000000000000
  br i1 %145, label %152, label %146

146:                                              ; preds = %143
  %147 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.68) #39
  %148 = icmp eq ptr %147, null
  br i1 %148, label %149, label %152

149:                                              ; preds = %146
  %150 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %151 = getelementptr inbounds i8, ptr %0, i64 %150
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %151, ptr noundef nonnull align 1 dereferenceable(3) @.str.69, i64 3, i1 false)
  br label %152

152:                                              ; preds = %134, %143, %146, %149
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_format(ptr noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef %0, double noundef %1)
  ret ptr %6
}

; Function Attrs: nounwind uwtable
define internal i32 @write_text(ptr noundef %0, i64 noundef range(i64 -2147483647, 2147483648) %1, ptr noundef %2, ...) unnamed_addr #6 {
  %4 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  %6 = call i32 @__stdio_common_vsprintf(i64 noundef 2, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %5) #39
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  ret i32 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_pad(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %9

6:                                                ; preds = %9, %3
  %7 = phi i64 [ 0, %3 ], [ %15, %9 ]
  %8 = icmp slt i64 %7, %1
  br i1 %8, label %19, label %41

9:                                                ; preds = %3, %9
  %10 = phi i8 [ %17, %9 ], [ %4, %3 ]
  %11 = phi i64 [ %15, %9 ], [ 0, %3 ]
  %12 = phi ptr [ %16, %9 ], [ %0, %3 ]
  %13 = icmp sgt i8 %10, -65
  %14 = zext i1 %13 to i64
  %15 = add nuw nsw i64 %11, %14
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %6, label %9, !llvm.loop !56

19:                                               ; preds = %6
  %20 = sub nsw i64 %1, %7
  %21 = icmp eq i64 %2, 3
  switch i64 %2, label %24 [
    i64 3, label %25
    i64 1, label %25
    i64 2, label %22
  ]

22:                                               ; preds = %19
  %23 = sdiv i64 %20, 2
  br label %25

24:                                               ; preds = %19
  br label %25

25:                                               ; preds = %19, %19, %24, %22
  %26 = phi i64 [ %20, %19 ], [ %23, %22 ], [ %20, %19 ], [ 0, %24 ]
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %28 = add i64 %27, %20
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  %31 = select i1 %21, i8 48, i8 32
  tail call void @llvm.memset.p0.i64(ptr align 1 %30, i8 %31, i64 %26, i1 false)
  %32 = getelementptr inbounds i8, ptr %30, i64 %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr nonnull align 1 %0, i64 %27, i1 false)
  br i1 %21, label %33, label %37

33:                                               ; preds = %25
  %34 = load i8, ptr %0, align 1, !tbaa !21
  switch i8 %34, label %37 [
    i8 45, label %35
    i8 43, label %35
  ]

35:                                               ; preds = %33, %33
  store i8 48, ptr %32, align 1, !tbaa !21
  %36 = load i8, ptr %0, align 1, !tbaa !21
  store i8 %36, ptr %30, align 1, !tbaa !21
  br label %37

37:                                               ; preds = %33, %35, %25
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 %27
  %39 = sub nsw i64 %20, %26
  tail call void @llvm.memset.p0.i64(ptr align 1 %38, i8 32, i64 %39, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %30, i64 %28
  store i8 0, ptr %40, align 1, !tbaa !21
  br label %41

41:                                               ; preds = %6, %37
  %42 = phi ptr [ %30, %37 ], [ %0, %6 ]
  ret ptr %42
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 16
  %5 = alloca [20 x i8], align 16
  %6 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  %7 = icmp sgt i64 %0, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %3
  store i8 0, ptr %6, align 16, !tbaa !21
  br label %107

9:                                                ; preds = %22
  %10 = icmp ult i64 %24, 513
  br i1 %10, label %29, label %27

11:                                               ; preds = %3, %22
  %12 = phi i64 [ %24, %22 ], [ 1, %3 ]
  %13 = phi i64 [ %25, %22 ], [ 0, %3 ]
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = icmp eq i8 %15, 116
  br i1 %16, label %17, label %22

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i64, ptr %2, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !22
  %20 = inttoptr i64 %19 to ptr
  %21 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %20) #39
  br label %22

22:                                               ; preds = %11, %17
  %23 = phi i64 [ %21, %17 ], [ 40, %11 ]
  %24 = add i64 %23, %12
  %25 = add nuw nsw i64 %13, 1
  %26 = icmp eq i64 %25, %0
  br i1 %26, label %9, label %11, !llvm.loop !57

27:                                               ; preds = %9
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext false)
  br label %29

29:                                               ; preds = %9, %27
  %30 = phi ptr [ %28, %27 ], [ %6, %9 ]
  br label %33

31:                                               ; preds = %102
  store i8 0, ptr %104, align 1, !tbaa !21
  %32 = icmp eq ptr %30, %6
  br i1 %32, label %107, label %155

33:                                               ; preds = %29, %102
  %34 = phi i64 [ %105, %102 ], [ 0, %29 ]
  %35 = phi ptr [ %104, %102 ], [ %30, %29 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 %34
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = getelementptr inbounds nuw i64, ptr %2, i64 %34
  switch i8 %37, label %98 [
    i8 105, label %39
    i8 102, label %95
  ]

39:                                               ; preds = %33
  %40 = load i64, ptr %38, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %41 = call i64 @llvm.abs.i64(i64 %40, i1 false)
  br label %42

42:                                               ; preds = %42, %39
  %43 = phi i64 [ 0, %39 ], [ %48, %42 ]
  %44 = phi i64 [ %41, %39 ], [ %50, %42 ]
  %45 = urem i64 %44, 10
  %46 = trunc nuw nsw i64 %45 to i8
  %47 = or disjoint i8 %46, 48
  %48 = add i64 %43, 1
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 %43
  store i8 %47, ptr %49, align 1, !tbaa !21
  %50 = udiv i64 %44, 10
  %51 = icmp ult i64 %44, 10
  br i1 %51, label %52, label %42, !llvm.loop !48

52:                                               ; preds = %42
  %53 = icmp slt i64 %40, 0
  br i1 %53, label %54, label %55

54:                                               ; preds = %52
  store i8 45, ptr %35, align 1, !tbaa !21
  br label %55

55:                                               ; preds = %54, %52
  %56 = phi i64 [ 1, %54 ], [ 0, %52 ]
  %57 = icmp eq i64 %48, 0
  br i1 %57, label %93, label %58

58:                                               ; preds = %55
  %59 = icmp ult i64 %48, 32
  br i1 %59, label %81, label %60

60:                                               ; preds = %58
  %61 = and i64 %48, -32
  %62 = or disjoint i64 %56, %61
  %63 = and i64 %48, 31
  %64 = getelementptr inbounds nuw i8, ptr %35, i64 %56
  br label %65

65:                                               ; preds = %65, %60
  %66 = phi i64 [ 0, %60 ], [ %77, %65 ]
  %67 = sub i64 %43, %66
  %68 = getelementptr inbounds nuw i8, ptr %5, i64 %67
  %69 = getelementptr inbounds i8, ptr %68, i64 -15
  %70 = getelementptr inbounds i8, ptr %68, i64 -31
  %71 = load <16 x i8>, ptr %69, align 1, !tbaa !21
  %72 = load <16 x i8>, ptr %70, align 1, !tbaa !21
  %73 = shufflevector <16 x i8> %71, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %74 = shufflevector <16 x i8> %72, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %75 = getelementptr inbounds nuw i8, ptr %64, i64 %66
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 16
  store <16 x i8> %73, ptr %75, align 1, !tbaa !21
  store <16 x i8> %74, ptr %76, align 1, !tbaa !21
  %77 = add nuw i64 %66, 32
  %78 = icmp eq i64 %77, %61
  br i1 %78, label %79, label %65, !llvm.loop !58

79:                                               ; preds = %65
  %80 = icmp eq i64 %48, %61
  br i1 %80, label %93, label %81

81:                                               ; preds = %58, %79
  %82 = phi i64 [ %56, %58 ], [ %62, %79 ]
  %83 = phi i64 [ %48, %58 ], [ %63, %79 ]
  br label %84

84:                                               ; preds = %81, %84
  %85 = phi i64 [ %90, %84 ], [ %82, %81 ]
  %86 = phi i64 [ %87, %84 ], [ %83, %81 ]
  %87 = add i64 %86, -1
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 %87
  %89 = load i8, ptr %88, align 1, !tbaa !21
  %90 = add i64 %85, 1
  %91 = getelementptr inbounds nuw i8, ptr %35, i64 %85
  store i8 %89, ptr %91, align 1, !tbaa !21
  %92 = icmp eq i64 %87, 0
  br i1 %92, label %93, label %84, !llvm.loop !59

93:                                               ; preds = %84, %79, %55
  %94 = phi i64 [ %56, %55 ], [ %62, %79 ], [ %90, %84 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  br label %102

95:                                               ; preds = %33
  %96 = load double, ptr %38, align 8
  call fastcc void @write_dec(ptr noundef %35, double noundef %96)
  %97 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %35) #39
  br label %102

98:                                               ; preds = %33
  %99 = load i64, ptr %38, align 8, !tbaa !22
  %100 = inttoptr i64 %99 to ptr
  %101 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %100) #39
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %35, ptr nonnull align 1 %100, i64 %101, i1 false)
  br label %102

102:                                              ; preds = %93, %98, %95
  %103 = phi i64 [ %94, %93 ], [ %101, %98 ], [ %97, %95 ]
  %104 = getelementptr inbounds nuw i8, ptr %35, i64 %103
  %105 = add nuw nsw i64 %34, 1
  %106 = icmp eq i64 %105, %0
  br i1 %106, label %31, label %33, !llvm.loop !60

107:                                              ; preds = %8, %31
  %108 = phi ptr [ %6, %8 ], [ %104, %31 ]
  %109 = ptrtoint ptr %108 to i64
  %110 = ptrtoint ptr %6 to i64
  %111 = sub i64 %109, %110
  %112 = add i64 %111, 1
  %113 = call fastcc ptr @rt_alloc(i64 noundef %112, i1 noundef zeroext false)
  %114 = icmp ugt i64 %111, 32
  br i1 %114, label %115, label %116

115:                                              ; preds = %107
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %113, ptr nonnull readonly align 16 %6, i64 %111, i1 false)
  br label %153

116:                                              ; preds = %107
  %117 = icmp samesign ugt i64 %111, 15
  br i1 %117, label %118, label %123

118:                                              ; preds = %116
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %119 = getelementptr inbounds nuw i8, ptr %6, i64 %111
  %120 = getelementptr inbounds i8, ptr %119, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %120, i64 16, i1 false)
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %113, ptr noundef nonnull readonly align 16 dereferenceable(16) %6, i64 16, i1 false)
  %121 = getelementptr inbounds nuw i8, ptr %113, i64 %111
  %122 = getelementptr inbounds i8, ptr %121, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %122, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %153

123:                                              ; preds = %116
  %124 = icmp samesign ugt i64 %111, 7
  br i1 %124, label %125, label %132

125:                                              ; preds = %123
  %126 = load i64, ptr %6, align 16
  %127 = getelementptr inbounds nuw i8, ptr %6, i64 %111
  %128 = getelementptr inbounds i8, ptr %127, i64 -8
  %129 = load i64, ptr %128, align 1
  store i64 %126, ptr %113, align 1
  %130 = getelementptr inbounds nuw i8, ptr %113, i64 %111
  %131 = getelementptr inbounds i8, ptr %130, i64 -8
  store i64 %129, ptr %131, align 1
  br label %153

132:                                              ; preds = %123
  %133 = icmp samesign ugt i64 %111, 3
  br i1 %133, label %134, label %141

134:                                              ; preds = %132
  %135 = load i32, ptr %6, align 16
  %136 = getelementptr inbounds nuw i8, ptr %6, i64 %111
  %137 = getelementptr inbounds i8, ptr %136, i64 -4
  %138 = load i32, ptr %137, align 1
  store i32 %135, ptr %113, align 1
  %139 = getelementptr inbounds nuw i8, ptr %113, i64 %111
  %140 = getelementptr inbounds i8, ptr %139, i64 -4
  store i32 %138, ptr %140, align 1
  br label %153

141:                                              ; preds = %132
  %142 = icmp eq ptr %108, %6
  br i1 %142, label %153, label %143

143:                                              ; preds = %141
  %144 = lshr i64 %111, 1
  %145 = getelementptr inbounds nuw i8, ptr %6, i64 %144
  %146 = load i8, ptr %145, align 1, !tbaa !21
  %147 = add nsw i64 %111, -1
  %148 = getelementptr inbounds nuw i8, ptr %6, i64 %147
  %149 = load i8, ptr %148, align 1, !tbaa !21
  %150 = load i8, ptr %6, align 16, !tbaa !21
  store i8 %150, ptr %113, align 1, !tbaa !21
  %151 = getelementptr inbounds nuw i8, ptr %113, i64 %144
  store i8 %146, ptr %151, align 1, !tbaa !21
  %152 = getelementptr inbounds nuw i8, ptr %113, i64 %147
  store i8 %149, ptr %152, align 1, !tbaa !21
  br label %153

153:                                              ; preds = %115, %118, %125, %134, %141, %143
  %154 = getelementptr inbounds nuw i8, ptr %113, i64 %111
  store i8 0, ptr %154, align 1, !tbaa !21
  br label %155

155:                                              ; preds = %31, %153
  %156 = phi ptr [ %113, %153 ], [ %30, %31 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  ret ptr %156
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %51

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #52
  unreachable

11:                                               ; preds = %7
  %12 = mul i64 %3, %1
  %13 = add i64 %12, 1
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext false)
  %15 = and i64 %1, 3
  %16 = icmp ult i64 %1, 4
  br i1 %16, label %21, label %17

17:                                               ; preds = %11
  %18 = and i64 %1, 9223372036854775804
  br label %34

19:                                               ; preds = %34
  %20 = icmp eq i64 %15, 0
  br i1 %20, label %32, label %21

21:                                               ; preds = %19, %11
  %22 = phi i64 [ 0, %11 ], [ %48, %19 ]
  %23 = icmp ne i64 %15, 0
  tail call void @llvm.assume(i1 %23)
  br label %24

24:                                               ; preds = %24, %21
  %25 = phi i64 [ %29, %24 ], [ %22, %21 ]
  %26 = phi i64 [ %30, %24 ], [ 0, %21 ]
  %27 = mul i64 %25, %3
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr nonnull align 1 %0, i64 %3, i1 false)
  %29 = add nuw nsw i64 %25, 1
  %30 = add i64 %26, 1
  %31 = icmp eq i64 %30, %15
  br i1 %31, label %32, label %24, !llvm.loop !61

32:                                               ; preds = %24, %19
  %33 = getelementptr inbounds nuw i8, ptr %14, i64 %12
  store i8 0, ptr %33, align 1, !tbaa !21
  br label %51

34:                                               ; preds = %34, %17
  %35 = phi i64 [ 0, %17 ], [ %48, %34 ]
  %36 = phi i64 [ 0, %17 ], [ %49, %34 ]
  %37 = mul i64 %35, %3
  %38 = getelementptr inbounds nuw i8, ptr %14, i64 %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %38, ptr nonnull align 1 %0, i64 %3, i1 false)
  %39 = or disjoint i64 %35, 1
  %40 = mul i64 %39, %3
  %41 = getelementptr inbounds nuw i8, ptr %14, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %41, ptr nonnull align 1 %0, i64 %3, i1 false)
  %42 = or disjoint i64 %35, 2
  %43 = mul i64 %42, %3
  %44 = getelementptr inbounds nuw i8, ptr %14, i64 %43
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull align 1 %0, i64 %3, i1 false)
  %45 = or disjoint i64 %35, 3
  %46 = mul i64 %45, %3
  %47 = getelementptr inbounds nuw i8, ptr %14, i64 %46
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %47, ptr nonnull align 1 %0, i64 %3, i1 false)
  %48 = add nuw nsw i64 %35, 4
  %49 = add i64 %36, 4
  %50 = icmp eq i64 %49, %18
  br i1 %50, label %19, label %34, !llvm.loop !63

51:                                               ; preds = %2, %32
  %52 = phi ptr [ %14, %32 ], [ @.str.10, %2 ]
  ret ptr %52
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #15 {
  %3 = icmp eq ptr %0, %1
  br i1 %3, label %28, label %4

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 1, !tbaa !21
  %6 = zext i8 %5 to i32
  %7 = load i8, ptr %1, align 1, !tbaa !21
  %8 = zext i8 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = icmp ne i32 %9, 0
  %11 = icmp eq i8 %7, 0
  %12 = or i1 %11, %10
  br i1 %12, label %28, label %13

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = zext i8 %15 to i32
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %18 = load i8, ptr %17, align 1, !tbaa !21
  %19 = zext i8 %18 to i32
  %20 = sub nsw i32 %16, %19
  %21 = icmp ne i32 %20, 0
  %22 = icmp eq i8 %18, 0
  %23 = or i1 %22, %21
  br i1 %23, label %28, label %24

24:                                               ; preds = %13
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %27 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %25, ptr noundef nonnull readonly %26)
  br label %28

28:                                               ; preds = %2, %4, %13, %24
  %29 = phi i32 [ 0, %2 ], [ %9, %4 ], [ %27, %24 ], [ %20, %13 ]
  %30 = sext i32 %29 to i64
  ret i64 %30
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_text_length(ptr noundef %0) local_unnamed_addr #16 {
  %2 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  %3 = ptrtoint ptr %0 to i64
  %4 = lshr i64 %3, 4
  %5 = and i64 %4, 15
  %6 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %5
  %7 = load ptr, ptr %6, align 8, !tbaa !64, !noalias !66
  %8 = icmp eq ptr %7, %0
  br i1 %8, label %9, label %10

9:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !69
  br label %11

10:                                               ; preds = %1
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %2, ptr noundef %0)
  br label %11

11:                                               ; preds = %9, %10
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !70
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret i64 %13
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = ptrtoint ptr %0 to i64
  %5 = lshr i64 %4, 4
  %6 = and i64 %5, 15
  %7 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %6
  %8 = load ptr, ptr %7, align 8, !tbaa !64
  %9 = icmp eq ptr %8, %0
  br i1 %9, label %10, label %23, !prof !71

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %12 = load i8, ptr %11, align 8, !tbaa !72, !range !43, !noundef !73
  %13 = trunc nuw i8 %12 to i1
  br i1 %13, label %14, label %23, !prof !71

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %16 = load i64, ptr %15, align 8, !tbaa !70
  %17 = icmp ult i64 %1, %16
  br i1 %17, label %18, label %23, !prof !71

18:                                               ; preds = %14
  %19 = getelementptr inbounds i8, ptr %0, i64 %1
  %20 = load i8, ptr %19, align 1, !tbaa !21
  %21 = zext i8 %20 to i64
  %22 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %21
  br label %25

23:                                               ; preds = %10, %3, %14
  %24 = tail call fastcc ptr @other_letter(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  br label %25

25:                                               ; preds = %23, %18
  %26 = phi ptr [ %22, %18 ], [ %24, %23 ]
  ret ptr %26
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @other_letter(ptr noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #0 {
  %4 = alloca [16 x i8], align 16
  %5 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %6 = ptrtoint ptr %0 to i64
  %7 = lshr i64 %6, 4
  %8 = and i64 %7, 15
  %9 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %8
  %10 = load ptr, ptr %9, align 8, !tbaa !64, !noalias !74
  %11 = icmp eq ptr %10, %0
  br i1 %11, label %12, label %13

12:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %9, i64 24, i1 false), !tbaa.struct !69
  br label %14

13:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %5, ptr noundef %0)
  br label %14

14:                                               ; preds = %12, %13
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %16 = load i64, ptr %15, align 8, !tbaa !70
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %16, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %16
  br i1 %20, label %22, label %21

21:                                               ; preds = %14
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %16, i32 noundef %2) #52
  unreachable

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %24 = load i8, ptr %23, align 8, !tbaa !72, !range !43, !noundef !73
  %25 = trunc nuw i8 %24 to i1
  br i1 %25, label %26, label %28

26:                                               ; preds = %22
  %27 = getelementptr inbounds i8, ptr %0, i64 %19
  br label %45

28:                                               ; preds = %22
  %29 = icmp sgt i64 %19, 0
  br i1 %29, label %30, label %45

30:                                               ; preds = %28
  %31 = load i8, ptr %0, align 1, !tbaa !21
  br label %34

32:                                               ; preds = %40
  %33 = icmp samesign ugt i64 %36, 1
  br i1 %33, label %34, label %48, !llvm.loop !77

34:                                               ; preds = %32, %30
  %35 = phi i8 [ %43, %32 ], [ %31, %30 ]
  %36 = phi i64 [ %38, %32 ], [ %19, %30 ]
  %37 = phi ptr [ %42, %32 ], [ %0, %30 ]
  %38 = add nsw i64 %36, -1
  %39 = icmp eq i8 %35, 0
  br i1 %39, label %45, label %40

40:                                               ; preds = %34, %40
  %41 = phi ptr [ %42, %40 ], [ %37, %34 ]
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 1
  %43 = load i8, ptr %42, align 1, !tbaa !21
  %44 = icmp slt i8 %43, -64
  br i1 %44, label %40, label %32, !llvm.loop !78

45:                                               ; preds = %34, %26, %28
  %46 = phi ptr [ %27, %26 ], [ %0, %28 ], [ %37, %34 ]
  %47 = load i8, ptr %46, align 1, !tbaa !21
  br label %48

48:                                               ; preds = %32, %45
  %49 = phi i8 [ %47, %45 ], [ %43, %32 ]
  %50 = phi ptr [ %46, %45 ], [ %42, %32 ]
  %51 = icmp sgt i8 %49, -1
  br i1 %51, label %52, label %55

52:                                               ; preds = %48
  %53 = zext nneg i8 %49 to i64
  %54 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %53
  br label %105

55:                                               ; preds = %48, %55
  %56 = phi ptr [ %57, %55 ], [ %50, %48 ]
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 1
  %58 = load i8, ptr %57, align 1, !tbaa !21
  %59 = icmp slt i8 %58, -64
  br i1 %59, label %55, label %60, !llvm.loop !78

60:                                               ; preds = %55
  %61 = ptrtoint ptr %57 to i64
  %62 = ptrtoint ptr %50 to i64
  %63 = sub i64 %61, %62
  %64 = add i64 %63, 1
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %64, i1 noundef zeroext false)
  %66 = icmp ugt i64 %63, 32
  br i1 %66, label %67, label %68

67:                                               ; preds = %60
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %65, ptr noundef nonnull readonly align 1 dereferenceable(1) %50, i64 %63, i1 false)
  br label %103

68:                                               ; preds = %60
  %69 = icmp samesign ugt i64 %63, 15
  br i1 %69, label %70, label %75

70:                                               ; preds = %68
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %71 = getelementptr inbounds nuw i8, ptr %50, i64 %63
  %72 = getelementptr inbounds i8, ptr %71, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %72, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %65, ptr noundef nonnull readonly align 1 dereferenceable(16) %50, i64 16, i1 false)
  %73 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %74 = getelementptr inbounds i8, ptr %73, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %74, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %103

75:                                               ; preds = %68
  %76 = icmp samesign ugt i64 %63, 7
  br i1 %76, label %77, label %84

77:                                               ; preds = %75
  %78 = load i64, ptr %50, align 1
  %79 = getelementptr inbounds nuw i8, ptr %50, i64 %63
  %80 = getelementptr inbounds i8, ptr %79, i64 -8
  %81 = load i64, ptr %80, align 1
  store i64 %78, ptr %65, align 1
  %82 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %83 = getelementptr inbounds i8, ptr %82, i64 -8
  store i64 %81, ptr %83, align 1
  br label %103

84:                                               ; preds = %75
  %85 = icmp samesign ugt i64 %63, 3
  br i1 %85, label %86, label %93

86:                                               ; preds = %84
  %87 = load i32, ptr %50, align 1
  %88 = getelementptr inbounds nuw i8, ptr %50, i64 %63
  %89 = getelementptr inbounds i8, ptr %88, i64 -4
  %90 = load i32, ptr %89, align 1
  store i32 %87, ptr %65, align 1
  %91 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %92 = getelementptr inbounds i8, ptr %91, i64 -4
  store i32 %90, ptr %92, align 1
  br label %103

93:                                               ; preds = %84
  %94 = lshr i64 %63, 1
  %95 = getelementptr inbounds nuw i8, ptr %50, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !21
  %97 = add nsw i64 %63, -1
  %98 = getelementptr inbounds nuw i8, ptr %50, i64 %97
  %99 = load i8, ptr %98, align 1, !tbaa !21
  %100 = load i8, ptr %50, align 1, !tbaa !21
  store i8 %100, ptr %65, align 1, !tbaa !21
  %101 = getelementptr inbounds nuw i8, ptr %65, i64 %94
  store i8 %96, ptr %101, align 1, !tbaa !21
  %102 = getelementptr inbounds nuw i8, ptr %65, i64 %97
  store i8 %99, ptr %102, align 1, !tbaa !21
  br label %103

103:                                              ; preds = %93, %86, %77, %70, %67
  %104 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  store i8 0, ptr %104, align 1, !tbaa !21
  br label %105

105:                                              ; preds = %52, %103
  %106 = phi ptr [ %54, %52 ], [ %65, %103 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  ret ptr %106
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 16
  %5 = alloca [16 x i8], align 16
  %6 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  %7 = ptrtoint ptr %0 to i64
  %8 = lshr i64 %7, 4
  %9 = and i64 %8, 15
  %10 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !64, !noalias !79
  %12 = icmp eq ptr %11, %0
  br i1 %12, label %13, label %14

13:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %10, i64 24, i1 false), !tbaa.struct !69
  br label %15

14:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %6, ptr noundef %0)
  br label %15

15:                                               ; preds = %13, %14
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !70
  %18 = icmp slt i64 %1, 0
  %19 = select i1 %18, i64 %17, i64 0
  %20 = add nsw i64 %19, %1
  %21 = icmp slt i64 %20, 0
  %22 = tail call i64 @llvm.smin.i64(i64 %20, i64 %17)
  %23 = select i1 %21, i64 0, i64 %22
  %24 = icmp slt i64 %2, 0
  %25 = select i1 %24, i64 %17, i64 0
  %26 = add nsw i64 %25, %2
  %27 = icmp slt i64 %26, 0
  %28 = tail call i64 @llvm.smin.i64(i64 %26, i64 %17)
  %29 = select i1 %27, i64 0, i64 %28
  %30 = icmp sgt i64 %29, %23
  br i1 %30, label %31, label %168

31:                                               ; preds = %15
  %32 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %33 = load i8, ptr %32, align 8, !tbaa !72, !range !43, !noundef !73
  %34 = trunc nuw i8 %33 to i1
  br i1 %34, label %35, label %87

35:                                               ; preds = %31
  %36 = sub nsw i64 %29, %23
  %37 = icmp eq i64 %36, 1
  %38 = getelementptr inbounds i8, ptr %0, i64 %23
  br i1 %37, label %39, label %43

39:                                               ; preds = %35
  %40 = load i8, ptr %38, align 1, !tbaa !21
  %41 = sext i8 %40 to i64
  %42 = getelementptr inbounds [2 x i8], ptr @single, i64 %41
  br label %168

43:                                               ; preds = %35
  %44 = add i64 %36, 1
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef zeroext false)
  %46 = icmp ugt i64 %36, 32
  br i1 %46, label %47, label %48

47:                                               ; preds = %43
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %45, ptr readonly align 1 %38, i64 %36, i1 false)
  br label %85

48:                                               ; preds = %43
  %49 = icmp samesign ugt i64 %36, 15
  br i1 %49, label %50, label %55

50:                                               ; preds = %48
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  %51 = getelementptr inbounds i8, ptr %0, i64 %29
  %52 = getelementptr inbounds i8, ptr %51, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %52, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %45, ptr noundef nonnull readonly align 1 dereferenceable(16) %38, i64 16, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  %54 = getelementptr inbounds i8, ptr %53, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %54, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %85

55:                                               ; preds = %48
  %56 = icmp samesign ugt i64 %36, 7
  br i1 %56, label %57, label %64

57:                                               ; preds = %55
  %58 = load i64, ptr %38, align 1
  %59 = getelementptr inbounds i8, ptr %0, i64 %29
  %60 = getelementptr inbounds i8, ptr %59, i64 -8
  %61 = load i64, ptr %60, align 1
  store i64 %58, ptr %45, align 1
  %62 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  %63 = getelementptr inbounds i8, ptr %62, i64 -8
  store i64 %61, ptr %63, align 1
  br label %85

64:                                               ; preds = %55
  %65 = icmp samesign ugt i64 %36, 3
  br i1 %65, label %66, label %73

66:                                               ; preds = %64
  %67 = load i32, ptr %38, align 1
  %68 = getelementptr inbounds i8, ptr %0, i64 %29
  %69 = getelementptr inbounds i8, ptr %68, i64 -4
  %70 = load i32, ptr %69, align 1
  store i32 %67, ptr %45, align 1
  %71 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  %72 = getelementptr inbounds i8, ptr %71, i64 -4
  store i32 %70, ptr %72, align 1
  br label %85

73:                                               ; preds = %64
  %74 = icmp eq i64 %29, %23
  br i1 %74, label %85, label %75

75:                                               ; preds = %73
  %76 = lshr i64 %36, 1
  %77 = getelementptr inbounds nuw i8, ptr %38, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !21
  %79 = add nsw i64 %36, -1
  %80 = getelementptr inbounds nuw i8, ptr %38, i64 %79
  %81 = load i8, ptr %80, align 1, !tbaa !21
  %82 = load i8, ptr %38, align 1, !tbaa !21
  store i8 %82, ptr %45, align 1, !tbaa !21
  %83 = getelementptr inbounds nuw i8, ptr %45, i64 %76
  store i8 %78, ptr %83, align 1, !tbaa !21
  %84 = getelementptr inbounds nuw i8, ptr %45, i64 %79
  store i8 %81, ptr %84, align 1, !tbaa !21
  br label %85

85:                                               ; preds = %47, %50, %57, %66, %73, %75
  %86 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  store i8 0, ptr %86, align 1, !tbaa !21
  br label %168

87:                                               ; preds = %31
  %88 = icmp sgt i64 %23, 0
  %89 = load i8, ptr %0, align 1, !tbaa !21
  br i1 %88, label %92, label %103

90:                                               ; preds = %98
  %91 = icmp samesign ugt i64 %94, 1
  br i1 %91, label %92, label %103, !llvm.loop !77

92:                                               ; preds = %87, %90
  %93 = phi i8 [ %101, %90 ], [ %89, %87 ]
  %94 = phi i64 [ %96, %90 ], [ %22, %87 ]
  %95 = phi ptr [ %100, %90 ], [ %0, %87 ]
  %96 = add nsw i64 %94, -1
  %97 = icmp eq i8 %93, 0
  br i1 %97, label %103, label %98

98:                                               ; preds = %92, %98
  %99 = phi ptr [ %100, %98 ], [ %95, %92 ]
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 1
  %101 = load i8, ptr %100, align 1, !tbaa !21
  %102 = icmp slt i8 %101, -64
  br i1 %102, label %98, label %90, !llvm.loop !78

103:                                              ; preds = %90, %92, %87
  %104 = phi i8 [ %89, %87 ], [ 0, %92 ], [ %101, %90 ]
  %105 = phi ptr [ %0, %87 ], [ %95, %92 ], [ %100, %90 ]
  %106 = sub nsw i64 %29, %23
  br label %109

107:                                              ; preds = %115
  %108 = icmp samesign ugt i64 %111, 1
  br i1 %108, label %109, label %120, !llvm.loop !77

109:                                              ; preds = %107, %103
  %110 = phi i8 [ %118, %107 ], [ %104, %103 ]
  %111 = phi i64 [ %113, %107 ], [ %106, %103 ]
  %112 = phi ptr [ %117, %107 ], [ %105, %103 ]
  %113 = add nsw i64 %111, -1
  %114 = icmp eq i8 %110, 0
  br i1 %114, label %120, label %115

115:                                              ; preds = %109, %115
  %116 = phi ptr [ %117, %115 ], [ %112, %109 ]
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 1
  %118 = load i8, ptr %117, align 1, !tbaa !21
  %119 = icmp slt i8 %118, -64
  br i1 %119, label %115, label %107, !llvm.loop !78

120:                                              ; preds = %107, %109
  %121 = phi ptr [ %112, %109 ], [ %117, %107 ]
  %122 = ptrtoint ptr %121 to i64
  %123 = ptrtoint ptr %105 to i64
  %124 = sub i64 %122, %123
  %125 = add i64 %124, 1
  %126 = tail call fastcc ptr @rt_alloc(i64 noundef %125, i1 noundef zeroext false)
  %127 = icmp ugt i64 %124, 32
  br i1 %127, label %128, label %129

128:                                              ; preds = %120
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %126, ptr nonnull readonly align 1 %105, i64 %124, i1 false)
  br label %166

129:                                              ; preds = %120
  %130 = icmp samesign ugt i64 %124, 15
  br i1 %130, label %131, label %136

131:                                              ; preds = %129
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %132 = getelementptr inbounds nuw i8, ptr %105, i64 %124
  %133 = getelementptr inbounds i8, ptr %132, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %133, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %126, ptr noundef nonnull readonly align 1 dereferenceable(16) %105, i64 16, i1 false)
  %134 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  %135 = getelementptr inbounds i8, ptr %134, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %135, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %166

136:                                              ; preds = %129
  %137 = icmp samesign ugt i64 %124, 7
  br i1 %137, label %138, label %145

138:                                              ; preds = %136
  %139 = load i64, ptr %105, align 1
  %140 = getelementptr inbounds nuw i8, ptr %105, i64 %124
  %141 = getelementptr inbounds i8, ptr %140, i64 -8
  %142 = load i64, ptr %141, align 1
  store i64 %139, ptr %126, align 1
  %143 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  %144 = getelementptr inbounds i8, ptr %143, i64 -8
  store i64 %142, ptr %144, align 1
  br label %166

145:                                              ; preds = %136
  %146 = icmp samesign ugt i64 %124, 3
  br i1 %146, label %147, label %154

147:                                              ; preds = %145
  %148 = load i32, ptr %105, align 1
  %149 = getelementptr inbounds nuw i8, ptr %105, i64 %124
  %150 = getelementptr inbounds i8, ptr %149, i64 -4
  %151 = load i32, ptr %150, align 1
  store i32 %148, ptr %126, align 1
  %152 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  %153 = getelementptr inbounds i8, ptr %152, i64 -4
  store i32 %151, ptr %153, align 1
  br label %166

154:                                              ; preds = %145
  %155 = icmp eq ptr %121, %105
  br i1 %155, label %166, label %156

156:                                              ; preds = %154
  %157 = lshr i64 %124, 1
  %158 = getelementptr inbounds nuw i8, ptr %105, i64 %157
  %159 = load i8, ptr %158, align 1, !tbaa !21
  %160 = add nsw i64 %124, -1
  %161 = getelementptr inbounds nuw i8, ptr %105, i64 %160
  %162 = load i8, ptr %161, align 1, !tbaa !21
  %163 = load i8, ptr %105, align 1, !tbaa !21
  store i8 %163, ptr %126, align 1, !tbaa !21
  %164 = getelementptr inbounds nuw i8, ptr %126, i64 %157
  store i8 %159, ptr %164, align 1, !tbaa !21
  %165 = getelementptr inbounds nuw i8, ptr %126, i64 %160
  store i8 %162, ptr %165, align 1, !tbaa !21
  br label %166

166:                                              ; preds = %128, %131, %138, %147, %154, %156
  %167 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  store i8 0, ptr %167, align 1, !tbaa !21
  br label %168

168:                                              ; preds = %39, %85, %15, %166
  %169 = phi ptr [ %126, %166 ], [ @.str.10, %15 ], [ %42, %39 ], [ %45, %85 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  ret ptr %169
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = load i8, ptr %1, align 1, !tbaa !21
  %4 = sext i8 %3 to i32
  %5 = icmp eq i8 %3, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !21
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #39
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #39
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp ne ptr %15, null
  %17 = zext i1 %16 to i64
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_digit(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %13, label %4

4:                                                ; preds = %1, %9
  %5 = phi ptr [ %10, %9 ], [ %0, %1 ]
  %6 = phi i8 [ %11, %9 ], [ %2, %1 ]
  %7 = add i8 %6, -58
  %8 = icmp ult i8 %7, -10
  br i1 %8, label %13, label %9

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %11 = load i8, ptr %10, align 1, !tbaa !21
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %13, label %4, !llvm.loop !82

13:                                               ; preds = %9, %4, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %9 ], [ 0, %4 ]
  ret i64 %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_letter(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %16, label %4

4:                                                ; preds = %1, %12
  %5 = phi ptr [ %13, %12 ], [ %0, %1 ]
  %6 = phi i8 [ %14, %12 ], [ %2, %1 ]
  %7 = or i8 %6, 32
  %8 = add i8 %7, -123
  %9 = icmp ult i8 %8, -26
  %10 = icmp sgt i8 %6, -1
  %11 = and i1 %10, %9
  br i1 %11, label %16, label %12

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !21
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %4, !llvm.loop !83

16:                                               ; preds = %4, %12, %1
  %17 = phi i64 [ 0, %1 ], [ 1, %12 ], [ 0, %4 ]
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_space(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %13, label %4

4:                                                ; preds = %1, %10
  %5 = phi i8 [ %12, %10 ], [ %2, %1 ]
  %6 = phi ptr [ %11, %10 ], [ %0, %1 ]
  switch i8 %5, label %7 [
    i8 0, label %13
    i8 32, label %10
  ]

7:                                                ; preds = %4
  %8 = add i8 %5, -9
  %9 = icmp ult i8 %8, 5
  br i1 %9, label %10, label %13

10:                                               ; preds = %7, %4
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !21
  br label %4, !llvm.loop !84

13:                                               ; preds = %4, %7, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %4 ], [ 0, %7 ]
  ret i64 %14
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #39
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #39
  %11 = icmp eq i32 %10, 0
  %12 = zext i1 %11 to i64
  br label %13

13:                                               ; preds = %6, %2
  %14 = phi i64 [ 0, %2 ], [ %12, %6 ]
  ret i64 %14
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_before(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = load i8, ptr %1, align 1, !tbaa !21
  %5 = sext i8 %4 to i32
  %6 = icmp eq i8 %4, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  %12 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %5) #39
  br label %15

13:                                               ; preds = %7, %2
  %14 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #39
  br label %15

15:                                               ; preds = %11, %13
  %16 = phi ptr [ %12, %11 ], [ %14, %13 ]
  %17 = icmp eq ptr %16, null
  br i1 %17, label %65, label %18

18:                                               ; preds = %15
  %19 = ptrtoint ptr %16 to i64
  %20 = ptrtoint ptr %0 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  %24 = icmp ugt i64 %21, 32
  br i1 %24, label %25, label %26

25:                                               ; preds = %18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull readonly align 1 %0, i64 %21, i1 false)
  br label %63

26:                                               ; preds = %18
  %27 = icmp samesign ugt i64 %21, 15
  br i1 %27, label %28, label %33

28:                                               ; preds = %26
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 %21
  %30 = getelementptr inbounds i8, ptr %29, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %30, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %32 = getelementptr inbounds i8, ptr %31, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %32, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %63

33:                                               ; preds = %26
  %34 = icmp samesign ugt i64 %21, 7
  br i1 %34, label %35, label %42

35:                                               ; preds = %33
  %36 = load i64, ptr %0, align 1
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 %21
  %38 = getelementptr inbounds i8, ptr %37, i64 -8
  %39 = load i64, ptr %38, align 1
  store i64 %36, ptr %23, align 1
  %40 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %41 = getelementptr inbounds i8, ptr %40, i64 -8
  store i64 %39, ptr %41, align 1
  br label %63

42:                                               ; preds = %33
  %43 = icmp samesign ugt i64 %21, 3
  br i1 %43, label %44, label %51

44:                                               ; preds = %42
  %45 = load i32, ptr %0, align 1
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 %21
  %47 = getelementptr inbounds i8, ptr %46, i64 -4
  %48 = load i32, ptr %47, align 1
  store i32 %45, ptr %23, align 1
  %49 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %50 = getelementptr inbounds i8, ptr %49, i64 -4
  store i32 %48, ptr %50, align 1
  br label %63

51:                                               ; preds = %42
  %52 = icmp eq ptr %16, %0
  br i1 %52, label %63, label %53

53:                                               ; preds = %51
  %54 = lshr i64 %21, 1
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !21
  %57 = add nsw i64 %21, -1
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !21
  %60 = load i8, ptr %0, align 1, !tbaa !21
  store i8 %60, ptr %23, align 1, !tbaa !21
  %61 = getelementptr inbounds nuw i8, ptr %23, i64 %54
  store i8 %56, ptr %61, align 1, !tbaa !21
  %62 = getelementptr inbounds nuw i8, ptr %23, i64 %57
  store i8 %59, ptr %62, align 1, !tbaa !21
  br label %63

63:                                               ; preds = %25, %28, %35, %44, %51, %53
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %64, align 1, !tbaa !21
  br label %65

65:                                               ; preds = %15, %63
  %66 = phi ptr [ %23, %63 ], [ %0, %15 ]
  ret ptr %66
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_after(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = load i8, ptr %1, align 1, !tbaa !21
  %5 = sext i8 %4 to i32
  %6 = icmp eq i8 %4, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  %12 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %5) #39
  br label %15

13:                                               ; preds = %7, %2
  %14 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #39
  br label %15

15:                                               ; preds = %11, %13
  %16 = phi ptr [ %12, %11 ], [ %14, %13 ]
  %17 = icmp eq ptr %16, null
  br i1 %17, label %65, label %18

18:                                               ; preds = %15
  %19 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 %19
  %21 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %20) #39
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  %24 = icmp ugt i64 %21, 32
  br i1 %24, label %25, label %26

25:                                               ; preds = %18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull readonly align 1 %20, i64 %21, i1 false)
  br label %63

26:                                               ; preds = %18
  %27 = icmp samesign ugt i64 %21, 15
  br i1 %27, label %28, label %33

28:                                               ; preds = %26
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  %30 = getelementptr inbounds i8, ptr %29, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %30, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %20, i64 16, i1 false)
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %32 = getelementptr inbounds i8, ptr %31, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %32, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %63

33:                                               ; preds = %26
  %34 = icmp samesign ugt i64 %21, 7
  br i1 %34, label %35, label %42

35:                                               ; preds = %33
  %36 = load i64, ptr %20, align 1
  %37 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  %38 = getelementptr inbounds i8, ptr %37, i64 -8
  %39 = load i64, ptr %38, align 1
  store i64 %36, ptr %23, align 1
  %40 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %41 = getelementptr inbounds i8, ptr %40, i64 -8
  store i64 %39, ptr %41, align 1
  br label %63

42:                                               ; preds = %33
  %43 = icmp samesign ugt i64 %21, 3
  br i1 %43, label %44, label %51

44:                                               ; preds = %42
  %45 = load i32, ptr %20, align 1
  %46 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  %47 = getelementptr inbounds i8, ptr %46, i64 -4
  %48 = load i32, ptr %47, align 1
  store i32 %45, ptr %23, align 1
  %49 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %50 = getelementptr inbounds i8, ptr %49, i64 -4
  store i32 %48, ptr %50, align 1
  br label %63

51:                                               ; preds = %42
  %52 = icmp eq i64 %21, 0
  br i1 %52, label %63, label %53

53:                                               ; preds = %51
  %54 = lshr i64 %21, 1
  %55 = getelementptr inbounds nuw i8, ptr %20, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !21
  %57 = add nsw i64 %21, -1
  %58 = getelementptr inbounds nuw i8, ptr %20, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !21
  %60 = load i8, ptr %20, align 1, !tbaa !21
  store i8 %60, ptr %23, align 1, !tbaa !21
  %61 = getelementptr inbounds nuw i8, ptr %23, i64 %54
  store i8 %56, ptr %61, align 1, !tbaa !21
  %62 = getelementptr inbounds nuw i8, ptr %23, i64 %57
  store i8 %59, ptr %62, align 1, !tbaa !21
  br label %63

63:                                               ; preds = %25, %28, %35, %44, %51, %53
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %64, align 1, !tbaa !21
  br label %65

65:                                               ; preds = %15, %63
  %66 = phi ptr [ %23, %63 ], [ @.str.10, %15 ]
  ret ptr %66
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #18 {
  %3 = ptrtoint ptr %0 to i64
  %4 = alloca %struct.Known, align 8
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #39
  %6 = ptrtoint ptr %5 to i64
  %7 = icmp eq ptr %5, null
  br i1 %7, label %62, label %8

8:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %9 = lshr i64 %3, 4
  %10 = and i64 %9, 15
  %11 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %10
  %12 = load ptr, ptr %11, align 8, !tbaa !64, !noalias !85
  %13 = icmp eq ptr %12, %0
  br i1 %13, label %14, label %15

14:                                               ; preds = %8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %11, i64 24, i1 false), !tbaa.struct !69
  br label %16

15:                                               ; preds = %8
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef nonnull %0)
  br label %16

16:                                               ; preds = %14, %15
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %18 = load i8, ptr %17, align 8, !tbaa !72, !range !43, !noundef !73
  %19 = trunc nuw i8 %18 to i1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br i1 %19, label %51, label %20

20:                                               ; preds = %16
  %21 = icmp ult ptr %0, %5
  br i1 %21, label %22, label %62

22:                                               ; preds = %20
  %23 = sub i64 %6, %3
  %24 = icmp ult i64 %23, 4
  br i1 %24, label %48, label %25

25:                                               ; preds = %22
  %26 = and i64 %23, -4
  %27 = getelementptr i8, ptr %0, i64 %26
  br label %28

28:                                               ; preds = %28, %25
  %29 = phi i64 [ 0, %25 ], [ %42, %28 ]
  %30 = phi <2 x i64> [ zeroinitializer, %25 ], [ %40, %28 ]
  %31 = phi <2 x i64> [ zeroinitializer, %25 ], [ %41, %28 ]
  %32 = getelementptr i8, ptr %0, i64 %29
  %33 = getelementptr i8, ptr %32, i64 2
  %34 = load <2 x i8>, ptr %32, align 1, !tbaa !21
  %35 = load <2 x i8>, ptr %33, align 1, !tbaa !21
  %36 = icmp sgt <2 x i8> %34, splat (i8 -65)
  %37 = icmp sgt <2 x i8> %35, splat (i8 -65)
  %38 = zext <2 x i1> %36 to <2 x i64>
  %39 = zext <2 x i1> %37 to <2 x i64>
  %40 = add <2 x i64> %30, %38
  %41 = add <2 x i64> %31, %39
  %42 = add nuw i64 %29, 4
  %43 = icmp eq i64 %42, %26
  br i1 %43, label %44, label %28, !llvm.loop !88

44:                                               ; preds = %28
  %45 = add <2 x i64> %41, %40
  %46 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %45)
  %47 = icmp eq i64 %23, %26
  br i1 %47, label %62, label %48

48:                                               ; preds = %22, %44
  %49 = phi i64 [ 0, %22 ], [ %46, %44 ]
  %50 = phi ptr [ %0, %22 ], [ %27, %44 ]
  br label %53

51:                                               ; preds = %16
  %52 = sub i64 %6, %3
  br label %62

53:                                               ; preds = %48, %53
  %54 = phi i64 [ %59, %53 ], [ %49, %48 ]
  %55 = phi ptr [ %60, %53 ], [ %50, %48 ]
  %56 = load i8, ptr %55, align 1, !tbaa !21
  %57 = icmp sgt i8 %56, -65
  %58 = zext i1 %57 to i64
  %59 = add nuw nsw i64 %54, %58
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 1
  %61 = icmp eq ptr %60, %5
  br i1 %61, label %62, label %53, !llvm.loop !89

62:                                               ; preds = %53, %44, %20, %2, %51
  %63 = phi i64 [ %52, %51 ], [ -1, %2 ], [ 0, %20 ], [ %46, %44 ], [ %59, %53 ]
  ret i64 %63
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find_from(ptr noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %5 = ptrtoint ptr %0 to i64
  %6 = lshr i64 %5, 4
  %7 = and i64 %6, 15
  %8 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %7
  %9 = load ptr, ptr %8, align 8, !tbaa !64, !noalias !90
  %10 = icmp eq ptr %9, %0
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %8, i64 24, i1 false), !tbaa.struct !69
  br label %13

12:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %0)
  br label %13

13:                                               ; preds = %11, %12
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !70
  %16 = icmp slt i64 %2, 0
  %17 = select i1 %16, i64 %15, i64 0
  %18 = add nsw i64 %17, %2
  %19 = icmp slt i64 %18, 0
  %20 = tail call i64 @llvm.smin.i64(i64 %18, i64 %15)
  %21 = select i1 %19, i64 0, i64 %20
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %23 = load i8, ptr %22, align 8, !tbaa !72, !range !43, !noundef !73
  %24 = trunc nuw i8 %23 to i1
  br i1 %24, label %46, label %25

25:                                               ; preds = %13
  %26 = icmp sgt i64 %21, 0
  br i1 %26, label %27, label %50

27:                                               ; preds = %25
  %28 = load i8, ptr %0, align 1, !tbaa !21
  br label %31

29:                                               ; preds = %37
  %30 = icmp samesign ugt i64 %33, 1
  br i1 %30, label %31, label %42, !llvm.loop !77

31:                                               ; preds = %29, %27
  %32 = phi i8 [ %40, %29 ], [ %28, %27 ]
  %33 = phi i64 [ %35, %29 ], [ %20, %27 ]
  %34 = phi ptr [ %39, %29 ], [ %0, %27 ]
  %35 = add nsw i64 %33, -1
  %36 = icmp eq i8 %32, 0
  br i1 %36, label %42, label %37

37:                                               ; preds = %31, %37
  %38 = phi ptr [ %39, %37 ], [ %34, %31 ]
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 1
  %40 = load i8, ptr %39, align 1, !tbaa !21
  %41 = icmp slt i8 %40, -64
  br i1 %41, label %37, label %29, !llvm.loop !78

42:                                               ; preds = %31, %29
  %43 = phi ptr [ %39, %29 ], [ %34, %31 ]
  %44 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %43, ptr noundef nonnull dereferenceable(1) %1) #39
  %45 = icmp eq ptr %44, null
  br i1 %45, label %101, label %53

46:                                               ; preds = %13
  %47 = getelementptr inbounds i8, ptr %0, i64 %21
  %48 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %47, ptr noundef nonnull dereferenceable(1) %1) #39
  %49 = icmp eq ptr %48, null
  br i1 %49, label %101, label %89

50:                                               ; preds = %25
  %51 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #39
  %52 = icmp eq ptr %51, null
  br i1 %52, label %101, label %53

53:                                               ; preds = %42, %50
  %54 = phi ptr [ %0, %50 ], [ %43, %42 ]
  %55 = phi ptr [ %51, %50 ], [ %44, %42 ]
  %56 = icmp ult ptr %54, %55
  br i1 %56, label %57, label %101

57:                                               ; preds = %53
  %58 = ptrtoint ptr %54 to i64
  %59 = ptrtoint ptr %55 to i64
  %60 = sub i64 %59, %58
  %61 = icmp ult i64 %60, 4
  br i1 %61, label %86, label %62

62:                                               ; preds = %57
  %63 = and i64 %60, -4
  %64 = getelementptr i8, ptr %54, i64 %63
  %65 = insertelement <2 x i64> <i64 poison, i64 0>, i64 %21, i64 0
  br label %66

66:                                               ; preds = %66, %62
  %67 = phi i64 [ 0, %62 ], [ %80, %66 ]
  %68 = phi <2 x i64> [ %65, %62 ], [ %78, %66 ]
  %69 = phi <2 x i64> [ zeroinitializer, %62 ], [ %79, %66 ]
  %70 = getelementptr i8, ptr %54, i64 %67
  %71 = getelementptr i8, ptr %70, i64 2
  %72 = load <2 x i8>, ptr %70, align 1, !tbaa !21
  %73 = load <2 x i8>, ptr %71, align 1, !tbaa !21
  %74 = icmp sgt <2 x i8> %72, splat (i8 -65)
  %75 = icmp sgt <2 x i8> %73, splat (i8 -65)
  %76 = zext <2 x i1> %74 to <2 x i64>
  %77 = zext <2 x i1> %75 to <2 x i64>
  %78 = add <2 x i64> %68, %76
  %79 = add <2 x i64> %69, %77
  %80 = add nuw i64 %67, 4
  %81 = icmp eq i64 %80, %63
  br i1 %81, label %82, label %66, !llvm.loop !93

82:                                               ; preds = %66
  %83 = add <2 x i64> %79, %78
  %84 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %83)
  %85 = icmp eq i64 %60, %63
  br i1 %85, label %101, label %86

86:                                               ; preds = %57, %82
  %87 = phi ptr [ %54, %57 ], [ %64, %82 ]
  %88 = phi i64 [ %21, %57 ], [ %84, %82 ]
  br label %92

89:                                               ; preds = %46
  %90 = ptrtoint ptr %48 to i64
  %91 = sub i64 %90, %5
  br label %101

92:                                               ; preds = %86, %92
  %93 = phi ptr [ %99, %92 ], [ %87, %86 ]
  %94 = phi i64 [ %98, %92 ], [ %88, %86 ]
  %95 = load i8, ptr %93, align 1, !tbaa !21
  %96 = icmp sgt i8 %95, -65
  %97 = zext i1 %96 to i64
  %98 = add nsw i64 %94, %97
  %99 = getelementptr inbounds nuw i8, ptr %93, i64 1
  %100 = icmp eq ptr %99, %55
  br i1 %100, label %101, label %92, !llvm.loop !94

101:                                              ; preds = %92, %82, %46, %50, %53, %42, %89
  %102 = phi i64 [ %91, %89 ], [ -1, %42 ], [ %21, %53 ], [ -1, %46 ], [ -1, %50 ], [ %84, %82 ], [ %98, %92 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  ret i64 %102
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_count(ptr noundef readonly %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %9, label %6

6:                                                ; preds = %3
  %7 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #39
  %8 = icmp eq ptr %7, null
  br i1 %8, label %17, label %10

9:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.11, i32 noundef %2) #52
  unreachable

10:                                               ; preds = %6, %10
  %11 = phi ptr [ %15, %10 ], [ %7, %6 ]
  %12 = phi i64 [ %13, %10 ], [ 0, %6 ]
  %13 = add nuw nsw i64 %12, 1
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 %4
  %15 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %14, ptr noundef nonnull dereferenceable(1) %1) #39
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %10, !llvm.loop !95

17:                                               ; preds = %10, %6
  %18 = phi i64 [ 0, %6 ], [ %13, %10 ]
  ret i64 %18
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_reverse(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !21
  %6 = load i8, ptr %0, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %24, label %8

8:                                                ; preds = %1, %16
  %9 = phi ptr [ %13, %16 ], [ %0, %1 ]
  %10 = phi ptr [ %21, %16 ], [ %5, %1 ]
  br label %11

11:                                               ; preds = %8, %11
  %12 = phi ptr [ %13, %11 ], [ %9, %8 ]
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !21
  %15 = icmp slt i8 %14, -64
  br i1 %15, label %11, label %16, !llvm.loop !78

16:                                               ; preds = %11
  %17 = ptrtoint ptr %13 to i64
  %18 = ptrtoint ptr %9 to i64
  %19 = sub i64 %17, %18
  %20 = sub i64 0, %19
  %21 = getelementptr inbounds i8, ptr %10, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %21, ptr noundef nonnull align 1 dereferenceable(1) %9, i64 %19, i1 false)
  %22 = load i8, ptr %13, align 1, !tbaa !21
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %24, label %8, !llvm.loop !96

24:                                               ; preds = %16, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_code(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = load i8, ptr %0, align 1, !tbaa !21
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.12, i32 noundef %1) #52
  unreachable

6:                                                ; preds = %2
  %7 = icmp sgt i8 %3, -1
  br i1 %7, label %8, label %10

8:                                                ; preds = %6
  %9 = zext nneg i8 %3 to i64
  br label %33

10:                                               ; preds = %6
  %11 = zext i8 %3 to i32
  %12 = icmp samesign ugt i8 %3, -17
  %13 = icmp samesign ugt i8 %3, -33
  %14 = select i1 %13, i32 2, i32 1
  %15 = select i1 %12, i32 3, i32 %14
  %16 = lshr i32 63, %15
  %17 = and i32 %16, %11
  %18 = zext nneg i32 %17 to i64
  br label %19

19:                                               ; preds = %10, %26
  %20 = phi i32 [ %15, %10 ], [ %27, %26 ]
  %21 = phi i64 [ %18, %10 ], [ %31, %26 ]
  %22 = phi ptr [ %0, %10 ], [ %23, %26 ]
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 1
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = icmp slt i8 %24, -64
  br i1 %25, label %26, label %33

26:                                               ; preds = %19
  %27 = add nsw i32 %20, -1
  %28 = shl i64 %21, 6
  %29 = and i8 %24, 63
  %30 = zext nneg i8 %29 to i64
  %31 = or disjoint i64 %28, %30
  %32 = icmp eq i32 %27, 0
  br i1 %32, label %33, label %19, !llvm.loop !97

33:                                               ; preds = %19, %26, %8
  %34 = phi i64 [ %9, %8 ], [ %31, %26 ], [ %21, %19 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_char(i64 noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4 x i8], align 4
  %4 = add i64 %0, -1114112
  %5 = icmp ult i64 %4, -1114111
  %6 = and i64 %0, 2095104
  %7 = icmp eq i64 %6, 55296
  %8 = or i1 %5, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %1) #52
  unreachable

10:                                               ; preds = %2
  %11 = icmp samesign ult i64 %0, 128
  br i1 %11, label %12, label %14

12:                                               ; preds = %10
  %13 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %0
  br label %62

14:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %15 = icmp samesign ult i64 %0, 2048
  %16 = icmp samesign ult i64 %0, 65536
  %17 = select i1 %16, i32 3, i32 4
  %18 = select i1 %15, i32 2, i32 %17
  %19 = zext nneg i32 %18 to i64
  %20 = add nsw i64 %19, -1
  %21 = and i64 %20, 3
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %35, label %23

23:                                               ; preds = %14, %23
  %24 = phi i64 [ %32, %23 ], [ %20, %14 ]
  %25 = phi i64 [ %31, %23 ], [ %0, %14 ]
  %26 = phi i64 [ %33, %23 ], [ 0, %14 ]
  %27 = trunc i64 %25 to i8
  %28 = and i8 %27, 63
  %29 = or disjoint i8 %28, -128
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %24
  store i8 %29, ptr %30, align 1, !tbaa !21
  %31 = lshr i64 %25, 6
  %32 = add nsw i64 %24, -1
  %33 = add i64 %26, 1
  %34 = icmp eq i64 %33, %21
  br i1 %34, label %35, label %23, !llvm.loop !98

35:                                               ; preds = %14, %23
  %36 = phi i64 [ poison, %14 ], [ %31, %23 ]
  %37 = lshr exact i32 3840, %18
  %38 = and i32 %37, 240
  %39 = zext nneg i32 %38 to i64
  %40 = or i64 %36, %39
  %41 = trunc i64 %40 to i8
  store i8 %41, ptr %3, align 4, !tbaa !21
  %42 = add nuw nsw i64 %19, 1
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef zeroext false)
  %44 = icmp samesign ugt i32 %18, 3
  br i1 %44, label %45, label %52

45:                                               ; preds = %35
  %46 = load i32, ptr %3, align 4
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 %19
  %48 = getelementptr inbounds i8, ptr %47, i64 -4
  %49 = load i32, ptr %48, align 1
  store i32 %46, ptr %43, align 1
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %19
  %51 = getelementptr inbounds i8, ptr %50, i64 -4
  store i32 %49, ptr %51, align 1
  br label %60

52:                                               ; preds = %35
  %53 = lshr i64 %19, 1
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 %20
  %57 = load i8, ptr %56, align 1, !tbaa !21
  store i8 %41, ptr %43, align 1, !tbaa !21
  %58 = getelementptr inbounds nuw i8, ptr %43, i64 %53
  store i8 %55, ptr %58, align 1, !tbaa !21
  %59 = getelementptr inbounds nuw i8, ptr %43, i64 %20
  store i8 %57, ptr %59, align 1, !tbaa !21
  br label %60

60:                                               ; preds = %45, %52
  %61 = getelementptr inbounds nuw i8, ptr %43, i64 %19
  store i8 0, ptr %61, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %62

62:                                               ; preds = %60, %12
  %63 = phi ptr [ %13, %12 ], [ %43, %60 ]
  ret ptr %63
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #39
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %62, label %7

7:                                                ; preds = %3
  %8 = load i8, ptr %1, align 1, !tbaa !21
  %9 = sext i8 %8 to i32
  %10 = icmp eq i8 %8, 0
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 1
  br label %12

12:                                               ; preds = %7, %27
  %13 = phi i64 [ %28, %27 ], [ 0, %7 ]
  %14 = phi ptr [ %29, %27 ], [ %0, %7 ]
  br i1 %10, label %20, label %15

15:                                               ; preds = %12
  %16 = load i8, ptr %11, align 1, !tbaa !21
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %15
  %19 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %14, i32 noundef %9) #39
  br label %22

20:                                               ; preds = %15, %12
  %21 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %14, ptr noundef nonnull readonly dereferenceable(1) %1) #39
  br label %22

22:                                               ; preds = %18, %20
  %23 = phi ptr [ %19, %18 ], [ %21, %20 ]
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %27

25:                                               ; preds = %22
  %26 = icmp eq i64 %13, 0
  br i1 %26, label %62, label %30

27:                                               ; preds = %22
  %28 = add i64 %13, 1
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 %4
  br label %12, !llvm.loop !99

30:                                               ; preds = %25
  %31 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %32 = sub i64 %5, %4
  %33 = mul i64 %32, %13
  %34 = add i64 %33, 1
  %35 = add i64 %34, %31
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef zeroext false)
  br label %37

37:                                               ; preds = %55, %30
  %38 = phi ptr [ %0, %30 ], [ %61, %55 ]
  %39 = phi ptr [ %36, %30 ], [ %60, %55 ]
  %40 = load i8, ptr %1, align 1, !tbaa !21
  %41 = sext i8 %40 to i32
  %42 = icmp eq i8 %40, 0
  br i1 %42, label %48, label %43

43:                                               ; preds = %37
  %44 = load i8, ptr %11, align 1, !tbaa !21
  %45 = icmp eq i8 %44, 0
  br i1 %45, label %46, label %48

46:                                               ; preds = %43
  %47 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %38, i32 noundef %41) #39
  br label %50

48:                                               ; preds = %43, %37
  %49 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %38, ptr noundef nonnull readonly dereferenceable(1) %1) #39
  br label %50

50:                                               ; preds = %46, %48
  %51 = phi ptr [ %47, %46 ], [ %49, %48 ]
  %52 = icmp eq ptr %51, null
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) %38) #39
  br label %62

55:                                               ; preds = %50
  %56 = ptrtoint ptr %51 to i64
  %57 = ptrtoint ptr %38 to i64
  %58 = sub i64 %56, %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull align 1 %38, i64 %58, i1 false)
  %59 = getelementptr inbounds i8, ptr %39, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %59, ptr nonnull align 1 %2, i64 %5, i1 false)
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 %5
  %61 = getelementptr inbounds nuw i8, ptr %51, i64 %4
  br label %37, !llvm.loop !100

62:                                               ; preds = %25, %3, %53
  %63 = phi ptr [ %36, %53 ], [ %0, %3 ], [ %0, %25 ]
  ret ptr %63
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #19

; Function Attrs: nounwind uwtable
define internal ptr @rt_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  br label %3

3:                                                ; preds = %6, %1
  %4 = phi ptr [ %0, %1 ], [ %7, %6 ]
  %5 = load i8, ptr %4, align 1, !tbaa !21
  switch i8 %5, label %8 [
    i8 32, label %6
    i8 13, label %6
    i8 12, label %6
    i8 11, label %6
    i8 10, label %6
    i8 9, label %6
  ]

6:                                                ; preds = %3, %3, %3, %3, %3, %3
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 1
  br label %3, !llvm.loop !101

8:                                                ; preds = %3
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %4) #39
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %18, %8
  %12 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %58

13:                                               ; preds = %8, %18
  %14 = phi i64 [ %19, %18 ], [ %9, %8 ]
  %15 = getelementptr i8, ptr %4, i64 %14
  %16 = getelementptr i8, ptr %15, i64 -1
  %17 = load i8, ptr %16, align 1, !tbaa !21
  switch i8 %17, label %21 [
    i8 32, label %18
    i8 13, label %18
    i8 12, label %18
    i8 11, label %18
    i8 10, label %18
    i8 9, label %18
  ]

18:                                               ; preds = %13, %13, %13, %13, %13, %13
  %19 = add i64 %14, -1
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %11, label %13, !llvm.loop !102

21:                                               ; preds = %13
  %22 = add i64 %14, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  %24 = icmp ugt i64 %14, 32
  br i1 %24, label %25, label %26

25:                                               ; preds = %21
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %23, ptr noundef nonnull readonly align 1 dereferenceable(1) %4, i64 %14, i1 false)
  br label %58

26:                                               ; preds = %21
  %27 = icmp samesign ugt i64 %14, 15
  br i1 %27, label %28, label %32

28:                                               ; preds = %26
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %29 = getelementptr inbounds i8, ptr %15, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %29, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %4, i64 16, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %31 = getelementptr inbounds i8, ptr %30, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %31, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %58

32:                                               ; preds = %26
  %33 = icmp samesign ugt i64 %14, 7
  br i1 %33, label %34, label %40

34:                                               ; preds = %32
  %35 = load i64, ptr %4, align 1
  %36 = getelementptr inbounds i8, ptr %15, i64 -8
  %37 = load i64, ptr %36, align 1
  store i64 %35, ptr %23, align 1
  %38 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %39 = getelementptr inbounds i8, ptr %38, i64 -8
  store i64 %37, ptr %39, align 1
  br label %58

40:                                               ; preds = %32
  %41 = icmp samesign ugt i64 %14, 3
  br i1 %41, label %42, label %48

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 1
  %44 = getelementptr inbounds i8, ptr %15, i64 -4
  %45 = load i32, ptr %44, align 1
  store i32 %43, ptr %23, align 1
  %46 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %47 = getelementptr inbounds i8, ptr %46, i64 -4
  store i32 %45, ptr %47, align 1
  br label %58

48:                                               ; preds = %40
  %49 = lshr i64 %14, 1
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !21
  %52 = add nsw i64 %14, -1
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 %52
  %54 = load i8, ptr %53, align 1, !tbaa !21
  %55 = load i8, ptr %4, align 1, !tbaa !21
  store i8 %55, ptr %23, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw i8, ptr %23, i64 %49
  store i8 %51, ptr %56, align 1, !tbaa !21
  %57 = getelementptr inbounds nuw i8, ptr %23, i64 %52
  store i8 %54, ptr %57, align 1, !tbaa !21
  br label %58

58:                                               ; preds = %11, %25, %28, %34, %42, %48
  %59 = phi i64 [ %14, %25 ], [ %14, %28 ], [ %14, %34 ], [ %14, %42 ], [ 0, %11 ], [ %14, %48 ]
  %60 = phi ptr [ %23, %25 ], [ %23, %28 ], [ %23, %34 ], [ %23, %42 ], [ %12, %11 ], [ %23, %48 ]
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %59
  store i8 0, ptr %61, align 1, !tbaa !21
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @change_case(ptr noundef %0, i8 noundef 65, i8 noundef 90, i32 noundef 32)
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @change_case(ptr noundef readonly captures(none) %0, i8 noundef range(i8 65, 98) %1, i8 noundef range(i8 90, 123) %2, i32 noundef range(i32 -32, 33) %3) unnamed_addr #6 {
  %5 = alloca [16 x i8], align 16
  %6 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #39
  %7 = add i64 %6, 1
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext false)
  %9 = icmp ugt i64 %6, 32
  br i1 %9, label %10, label %11

10:                                               ; preds = %4
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr nonnull readonly align 1 %0, i64 %6, i1 false)
  br label %48

11:                                               ; preds = %4
  %12 = icmp samesign ugt i64 %6, 15
  br i1 %12, label %13, label %18

13:                                               ; preds = %11
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %15 = getelementptr inbounds i8, ptr %14, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %15, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %8, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  %17 = getelementptr inbounds i8, ptr %16, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %17, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %48

18:                                               ; preds = %11
  %19 = icmp samesign ugt i64 %6, 7
  br i1 %19, label %20, label %27

20:                                               ; preds = %18
  %21 = load i64, ptr %0, align 1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %23 = getelementptr inbounds i8, ptr %22, i64 -8
  %24 = load i64, ptr %23, align 1
  store i64 %21, ptr %8, align 1
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  %26 = getelementptr inbounds i8, ptr %25, i64 -8
  store i64 %24, ptr %26, align 1
  br label %48

27:                                               ; preds = %18
  %28 = icmp samesign ugt i64 %6, 3
  br i1 %28, label %29, label %36

29:                                               ; preds = %27
  %30 = load i32, ptr %0, align 1
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %32 = getelementptr inbounds i8, ptr %31, i64 -4
  %33 = load i32, ptr %32, align 1
  store i32 %30, ptr %8, align 1
  %34 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  %35 = getelementptr inbounds i8, ptr %34, i64 -4
  store i32 %33, ptr %35, align 1
  br label %48

36:                                               ; preds = %27
  %37 = icmp eq i64 %6, 0
  br i1 %37, label %48, label %38

38:                                               ; preds = %36
  %39 = lshr i64 %6, 1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = add nsw i64 %6, -1
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 %42
  %44 = load i8, ptr %43, align 1, !tbaa !21
  %45 = load i8, ptr %0, align 1, !tbaa !21
  store i8 %45, ptr %8, align 1, !tbaa !21
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 %39
  store i8 %41, ptr %46, align 1, !tbaa !21
  %47 = getelementptr inbounds nuw i8, ptr %8, i64 %42
  store i8 %44, ptr %47, align 1, !tbaa !21
  br label %48

48:                                               ; preds = %10, %13, %20, %29, %36, %38
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  store i8 0, ptr %49, align 1, !tbaa !21
  %50 = load i8, ptr %8, align 1, !tbaa !21
  %51 = icmp eq i8 %50, 0
  br i1 %51, label %54, label %52

52:                                               ; preds = %48
  %53 = trunc nsw i32 %3 to i8
  br label %55

54:                                               ; preds = %63, %48
  ret ptr %8

55:                                               ; preds = %52, %63
  %56 = phi i8 [ %50, %52 ], [ %65, %63 ]
  %57 = phi ptr [ %8, %52 ], [ %64, %63 ]
  %58 = icmp slt i8 %56, %1
  %59 = icmp sgt i8 %56, %2
  %60 = or i1 %58, %59
  br i1 %60, label %63, label %61

61:                                               ; preds = %55
  %62 = add i8 %56, %53
  store i8 %62, ptr %57, align 1, !tbaa !21
  br label %63

63:                                               ; preds = %55, %61
  %64 = getelementptr inbounds nuw i8, ptr %57, i64 1
  %65 = load i8, ptr %64, align 1, !tbaa !21
  %66 = icmp eq i8 %65, 0
  br i1 %66, label %54, label %55, !llvm.loop !103
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @change_case(ptr noundef %0, i8 noundef 97, i8 noundef 122, i32 noundef -32)
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #39
  %4 = add i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = icmp ugt i64 %3, 32
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 1 %0, i64 %3, i1 false)
  br label %45

8:                                                ; preds = %1
  %9 = icmp samesign ugt i64 %3, 15
  br i1 %9, label %10, label %15

10:                                               ; preds = %8
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %12 = getelementptr inbounds i8, ptr %11, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %14 = getelementptr inbounds i8, ptr %13, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %45

15:                                               ; preds = %8
  %16 = icmp samesign ugt i64 %3, 7
  br i1 %16, label %17, label %24

17:                                               ; preds = %15
  %18 = load i64, ptr %0, align 1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %20 = getelementptr inbounds i8, ptr %19, i64 -8
  %21 = load i64, ptr %20, align 1
  store i64 %18, ptr %5, align 1
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %23 = getelementptr inbounds i8, ptr %22, i64 -8
  store i64 %21, ptr %23, align 1
  br label %45

24:                                               ; preds = %15
  %25 = icmp samesign ugt i64 %3, 3
  br i1 %25, label %26, label %33

26:                                               ; preds = %24
  %27 = load i32, ptr %0, align 1
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %29 = getelementptr inbounds i8, ptr %28, i64 -4
  %30 = load i32, ptr %29, align 1
  store i32 %27, ptr %5, align 1
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %32 = getelementptr inbounds i8, ptr %31, i64 -4
  store i32 %30, ptr %32, align 1
  br label %45

33:                                               ; preds = %24
  %34 = icmp eq i64 %3, 0
  br i1 %34, label %45, label %35

35:                                               ; preds = %33
  %36 = lshr i64 %3, 1
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 %36
  %38 = load i8, ptr %37, align 1, !tbaa !21
  %39 = add nsw i64 %3, -1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = load i8, ptr %0, align 1, !tbaa !21
  store i8 %42, ptr %5, align 1, !tbaa !21
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 %36
  store i8 %38, ptr %43, align 1, !tbaa !21
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 %39
  store i8 %41, ptr %44, align 1, !tbaa !21
  br label %45

45:                                               ; preds = %7, %10, %17, %26, %33, %35
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %46, align 1, !tbaa !21
  %47 = load i8, ptr %5, align 1, !tbaa !21
  %48 = icmp eq i8 %47, 0
  br i1 %48, label %49, label %50

49:                                               ; preds = %66, %45
  ret ptr %5

50:                                               ; preds = %45, %66
  %51 = phi i8 [ %75, %66 ], [ %47, %45 ]
  %52 = phi i1 [ %73, %66 ], [ false, %45 ]
  %53 = phi ptr [ %74, %66 ], [ %5, %45 ]
  %54 = icmp ugt i8 %51, 96
  %55 = and i8 %51, -33
  %56 = add i8 %55, -65
  %57 = icmp ult i8 %56, 26
  %58 = icmp ult i8 %51, 91
  %59 = select i1 %52, i1 %58, i1 %54
  %60 = and i1 %59, %57
  br i1 %60, label %61, label %66

61:                                               ; preds = %50
  %62 = xor i1 %52, true
  %63 = and i1 %54, %62
  %64 = select i1 %63, i8 -32, i8 32
  %65 = add i8 %64, %51
  store i8 %65, ptr %53, align 1, !tbaa !21
  br label %66

66:                                               ; preds = %50, %61
  %67 = icmp slt i8 %51, 0
  %68 = or i1 %67, %57
  %69 = add nsw i8 %51, -48
  %70 = icmp ult i8 %69, 10
  %71 = select i1 %68, i1 true, i1 %70
  %72 = icmp eq i8 %51, 39
  %73 = or i1 %72, %71
  %74 = getelementptr inbounds nuw i8, ptr %53, i64 1
  %75 = load i8, ptr %74, align 1, !tbaa !21
  %76 = icmp eq i8 %75, 0
  br i1 %76, label %49, label %50, !llvm.loop !104
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = load i8, ptr %0, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 45
  %6 = zext i1 %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %8 = select i1 %5, i64 19, i64 18
  %9 = getelementptr i8, ptr %0, i64 %8
  %10 = load i8, ptr %7, align 1, !tbaa !21
  %11 = add i8 %10, -48
  %12 = icmp ugt i8 %11, 9
  br i1 %12, label %162, label %13

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %15 = zext nneg i8 %11 to i64
  %16 = load i8, ptr %14, align 1, !tbaa !21
  %17 = add i8 %16, -48
  %18 = icmp ult i8 %17, 10
  br i1 %18, label %19, label %152

19:                                               ; preds = %13
  %20 = mul nuw nsw i64 %15, 10
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 2
  %22 = zext nneg i8 %17 to i64
  %23 = add nuw nsw i64 %20, %22
  %24 = load i8, ptr %21, align 1, !tbaa !21
  %25 = add i8 %24, -48
  %26 = icmp ult i8 %25, 10
  br i1 %26, label %27, label %152

27:                                               ; preds = %19
  %28 = mul nuw nsw i64 %23, 10
  %29 = getelementptr inbounds nuw i8, ptr %7, i64 3
  %30 = zext nneg i8 %25 to i64
  %31 = add nuw nsw i64 %28, %30
  %32 = load i8, ptr %29, align 1, !tbaa !21
  %33 = add i8 %32, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %152

35:                                               ; preds = %27
  %36 = mul nuw nsw i64 %31, 10
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %38 = zext nneg i8 %33 to i64
  %39 = add nuw nsw i64 %36, %38
  %40 = load i8, ptr %37, align 1, !tbaa !21
  %41 = add i8 %40, -48
  %42 = icmp ult i8 %41, 10
  br i1 %42, label %43, label %152

43:                                               ; preds = %35
  %44 = mul nuw nsw i64 %39, 10
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 5
  %46 = zext nneg i8 %41 to i64
  %47 = add nuw nsw i64 %44, %46
  %48 = load i8, ptr %45, align 1, !tbaa !21
  %49 = add i8 %48, -48
  %50 = icmp ult i8 %49, 10
  br i1 %50, label %51, label %152

51:                                               ; preds = %43
  %52 = mul nuw nsw i64 %47, 10
  %53 = getelementptr inbounds nuw i8, ptr %7, i64 6
  %54 = zext nneg i8 %49 to i64
  %55 = add nuw nsw i64 %52, %54
  %56 = load i8, ptr %53, align 1, !tbaa !21
  %57 = add i8 %56, -48
  %58 = icmp ult i8 %57, 10
  br i1 %58, label %59, label %152

59:                                               ; preds = %51
  %60 = mul nuw nsw i64 %55, 10
  %61 = getelementptr inbounds nuw i8, ptr %7, i64 7
  %62 = zext nneg i8 %57 to i64
  %63 = add nuw nsw i64 %60, %62
  %64 = load i8, ptr %61, align 1, !tbaa !21
  %65 = add i8 %64, -48
  %66 = icmp ult i8 %65, 10
  br i1 %66, label %67, label %152

67:                                               ; preds = %59
  %68 = mul nuw nsw i64 %63, 10
  %69 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %70 = zext nneg i8 %65 to i64
  %71 = add nuw nsw i64 %68, %70
  %72 = load i8, ptr %69, align 1, !tbaa !21
  %73 = add i8 %72, -48
  %74 = icmp ult i8 %73, 10
  br i1 %74, label %75, label %152

75:                                               ; preds = %67
  %76 = mul nuw nsw i64 %71, 10
  %77 = getelementptr inbounds nuw i8, ptr %7, i64 9
  %78 = zext nneg i8 %73 to i64
  %79 = add nuw nsw i64 %76, %78
  %80 = load i8, ptr %77, align 1, !tbaa !21
  %81 = add i8 %80, -48
  %82 = icmp ult i8 %81, 10
  br i1 %82, label %83, label %152

83:                                               ; preds = %75
  %84 = mul nuw nsw i64 %79, 10
  %85 = getelementptr inbounds nuw i8, ptr %7, i64 10
  %86 = zext nneg i8 %81 to i64
  %87 = add nuw nsw i64 %84, %86
  %88 = load i8, ptr %85, align 1, !tbaa !21
  %89 = add i8 %88, -48
  %90 = icmp ult i8 %89, 10
  br i1 %90, label %91, label %152

91:                                               ; preds = %83
  %92 = mul nuw nsw i64 %87, 10
  %93 = getelementptr inbounds nuw i8, ptr %7, i64 11
  %94 = zext nneg i8 %89 to i64
  %95 = add nuw nsw i64 %92, %94
  %96 = load i8, ptr %93, align 1, !tbaa !21
  %97 = add i8 %96, -48
  %98 = icmp ult i8 %97, 10
  br i1 %98, label %99, label %152

99:                                               ; preds = %91
  %100 = mul nuw nsw i64 %95, 10
  %101 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %102 = zext nneg i8 %97 to i64
  %103 = add nuw nsw i64 %100, %102
  %104 = load i8, ptr %101, align 1, !tbaa !21
  %105 = add i8 %104, -48
  %106 = icmp ult i8 %105, 10
  br i1 %106, label %107, label %152

107:                                              ; preds = %99
  %108 = mul nuw nsw i64 %103, 10
  %109 = getelementptr inbounds nuw i8, ptr %7, i64 13
  %110 = zext nneg i8 %105 to i64
  %111 = add nuw nsw i64 %108, %110
  %112 = load i8, ptr %109, align 1, !tbaa !21
  %113 = add i8 %112, -48
  %114 = icmp ult i8 %113, 10
  br i1 %114, label %115, label %152

115:                                              ; preds = %107
  %116 = mul nuw nsw i64 %111, 10
  %117 = getelementptr inbounds nuw i8, ptr %7, i64 14
  %118 = zext nneg i8 %113 to i64
  %119 = add nuw nsw i64 %116, %118
  %120 = load i8, ptr %117, align 1, !tbaa !21
  %121 = add i8 %120, -48
  %122 = icmp ult i8 %121, 10
  br i1 %122, label %123, label %152

123:                                              ; preds = %115
  %124 = mul nuw nsw i64 %119, 10
  %125 = getelementptr inbounds nuw i8, ptr %7, i64 15
  %126 = zext nneg i8 %121 to i64
  %127 = add nuw nsw i64 %124, %126
  %128 = load i8, ptr %125, align 1, !tbaa !21
  %129 = add i8 %128, -48
  %130 = icmp ult i8 %129, 10
  br i1 %130, label %131, label %152

131:                                              ; preds = %123
  %132 = mul nuw nsw i64 %127, 10
  %133 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %134 = zext nneg i8 %129 to i64
  %135 = add nuw nsw i64 %132, %134
  %136 = load i8, ptr %133, align 1, !tbaa !21
  %137 = add i8 %136, -48
  %138 = icmp ult i8 %137, 10
  br i1 %138, label %139, label %152

139:                                              ; preds = %131
  %140 = mul nuw nsw i64 %135, 10
  %141 = getelementptr inbounds nuw i8, ptr %7, i64 17
  %142 = zext nneg i8 %137 to i64
  %143 = add nuw nsw i64 %140, %142
  %144 = load i8, ptr %141, align 1, !tbaa !21
  %145 = add i8 %144, -48
  %146 = icmp ult i8 %145, 10
  br i1 %146, label %147, label %152

147:                                              ; preds = %139
  %148 = mul nuw nsw i64 %143, 10
  %149 = zext nneg i8 %145 to i64
  %150 = add nuw nsw i64 %148, %149
  %151 = load i8, ptr %9, align 1, !tbaa !21
  br label %155

152:                                              ; preds = %139, %131, %123, %115, %107, %99, %91, %83, %75, %67, %59, %51, %43, %35, %27, %19, %13
  %153 = phi i64 [ %143, %139 ], [ %15, %13 ], [ %23, %19 ], [ %31, %27 ], [ %39, %35 ], [ %47, %43 ], [ %55, %51 ], [ %63, %59 ], [ %71, %67 ], [ %79, %75 ], [ %87, %83 ], [ %95, %91 ], [ %103, %99 ], [ %111, %107 ], [ %119, %115 ], [ %127, %123 ], [ %135, %131 ]
  %154 = phi i8 [ %144, %139 ], [ %16, %13 ], [ %24, %19 ], [ %32, %27 ], [ %40, %35 ], [ %48, %43 ], [ %56, %51 ], [ %64, %59 ], [ %72, %67 ], [ %80, %75 ], [ %88, %83 ], [ %96, %91 ], [ %104, %99 ], [ %112, %107 ], [ %120, %115 ], [ %128, %123 ], [ %136, %131 ]
  br i1 %12, label %162, label %155

155:                                              ; preds = %147, %152
  %156 = phi i8 [ %151, %147 ], [ %154, %152 ]
  %157 = phi i64 [ %150, %147 ], [ %153, %152 ]
  %158 = icmp eq i8 %156, 0
  br i1 %158, label %159, label %162

159:                                              ; preds = %155
  %160 = sub nsw i64 0, %157
  %161 = select i1 %5, i64 %160, i64 %157
  br label %180

162:                                              ; preds = %2, %155, %152
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %163 = tail call ptr @_errno() #39
  store i32 0, ptr %163, align 4, !tbaa !10
  %164 = call i64 @strtoll(ptr noundef nonnull %0, ptr noundef nonnull %3, i32 noundef 10)
  %165 = load ptr, ptr %3, align 8, !tbaa !19
  %166 = icmp eq ptr %165, %0
  br i1 %166, label %176, label %167

167:                                              ; preds = %162
  %168 = tail call ptr @_errno() #39
  %169 = load i32, ptr %168, align 4, !tbaa !10
  %170 = icmp eq i32 %169, 0
  br i1 %170, label %171, label %176

171:                                              ; preds = %167
  %172 = tail call i64 @strspn(ptr noundef %165, ptr noundef nonnull @.str.14) #39
  %173 = getelementptr inbounds nuw i8, ptr %165, i64 %172
  %174 = load i8, ptr %173, align 1, !tbaa !21
  %175 = icmp eq i8 %174, 0
  br i1 %175, label %179, label %176

176:                                              ; preds = %171, %167, %162
  %177 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %0)
  %178 = tail call ptr @rt_join(ptr noundef %177, ptr noundef nonnull @.str.15)
  tail call void @rt_fail(ptr noundef %178, i32 noundef %1) #52
  unreachable

179:                                              ; preds = %171
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %180

180:                                              ; preds = %179, %159
  %181 = phi i64 [ %164, %179 ], [ %161, %159 ]
  ret i64 %181
}

declare dllimport ptr @_errno() local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = load i8, ptr %0, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 45
  %6 = zext i1 %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  br label %8

8:                                                ; preds = %2, %28
  %9 = phi ptr [ %7, %2 ], [ %32, %28 ]
  %10 = phi i64 [ -1, %2 ], [ %31, %28 ]
  %11 = phi i64 [ 0, %2 ], [ %30, %28 ]
  %12 = phi i64 [ 0, %2 ], [ %29, %28 ]
  %13 = load i8, ptr %9, align 1, !tbaa !21
  %14 = add i8 %13, -48
  %15 = icmp ult i8 %14, 10
  br i1 %15, label %16, label %24

16:                                               ; preds = %8
  %17 = mul nsw i64 %12, 10
  %18 = zext nneg i8 %14 to i64
  %19 = add nsw i64 %17, %18
  %20 = add nsw i64 %11, 1
  %21 = icmp sgt i64 %10, -1
  %22 = zext i1 %21 to i64
  %23 = add nsw i64 %10, %22
  br label %28

24:                                               ; preds = %8
  %25 = icmp eq i8 %13, 46
  %26 = icmp slt i64 %10, 0
  %27 = select i1 %25, i1 %26, i1 false
  br i1 %27, label %28, label %34

28:                                               ; preds = %24, %16
  %29 = phi i64 [ %19, %16 ], [ %12, %24 ]
  %30 = phi i64 [ %20, %16 ], [ %11, %24 ]
  %31 = phi i64 [ %23, %16 ], [ 0, %24 ]
  %32 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %33 = icmp slt i64 %30, 15
  br i1 %33, label %8, label %36, !llvm.loop !105

34:                                               ; preds = %24
  %35 = icmp eq i64 %11, 0
  br i1 %35, label %50, label %36

36:                                               ; preds = %28, %34
  %37 = phi i64 [ %12, %34 ], [ %29, %28 ]
  %38 = phi i64 [ %10, %34 ], [ %31, %28 ]
  %39 = phi ptr [ %9, %34 ], [ %32, %28 ]
  %40 = load i8, ptr %39, align 1, !tbaa !21
  %41 = icmp eq i8 %40, 0
  br i1 %41, label %42, label %50

42:                                               ; preds = %36
  %43 = sitofp i64 %37 to double
  %44 = tail call i64 @llvm.smax.i64(i64 %38, i64 0)
  %45 = getelementptr inbounds nuw double, ptr @rt_text_to_dec.powers, i64 %44
  %46 = load double, ptr %45, align 8, !tbaa !106
  %47 = fdiv double %43, %46
  %48 = fneg double %47
  %49 = select i1 %5, double %48, double %47
  br label %63

50:                                               ; preds = %36, %34
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %51 = call double @strtod(ptr noundef nonnull %0, ptr noundef nonnull %3) #39
  %52 = load ptr, ptr %3, align 8, !tbaa !19
  %53 = icmp eq ptr %52, %0
  br i1 %53, label %59, label %54

54:                                               ; preds = %50
  %55 = tail call i64 @strspn(ptr noundef %52, ptr noundef nonnull @.str.14) #39
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = icmp eq i8 %57, 0
  br i1 %58, label %62, label %59

59:                                               ; preds = %54, %50
  %60 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %0)
  %61 = tail call ptr @rt_join(ptr noundef %60, ptr noundef nonnull @.str.16)
  tail call void @rt_fail(ptr noundef %61, i32 noundef %1) #52
  unreachable

62:                                               ; preds = %54
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %63

63:                                               ; preds = %62, %42
  %64 = phi double [ %51, %62 ], [ %49, %42 ]
  ret double %64
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #20

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #52
  unreachable

6:                                                ; preds = %2
  %7 = fptosi double %0 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_order(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #21 {
  switch i64 %2, label %40 [
    i64 2, label %4
    i64 1, label %32
  ]

4:                                                ; preds = %3
  %5 = inttoptr i64 %0 to ptr
  %6 = inttoptr i64 %1 to ptr
  %7 = icmp eq i64 %0, %1
  br i1 %7, label %42, label %8

8:                                                ; preds = %4
  %9 = load i8, ptr %5, align 1, !tbaa !21
  %10 = zext i8 %9 to i32
  %11 = load i8, ptr %6, align 1, !tbaa !21
  %12 = zext i8 %11 to i32
  %13 = sub nsw i32 %10, %12
  %14 = icmp ne i32 %13, 0
  %15 = icmp eq i8 %11, 0
  %16 = or i1 %15, %14
  br i1 %16, label %42, label %17

17:                                               ; preds = %8
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = zext i8 %19 to i32
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = zext i8 %22 to i32
  %24 = sub nsw i32 %20, %23
  %25 = icmp ne i32 %24, 0
  %26 = icmp eq i8 %22, 0
  %27 = or i1 %26, %25
  br i1 %27, label %42, label %28

28:                                               ; preds = %17
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 2
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 2
  %31 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %29, ptr noundef nonnull readonly %30)
  br label %42

32:                                               ; preds = %3
  %33 = bitcast i64 %0 to double
  %34 = bitcast i64 %1 to double
  %35 = fcmp ogt double %33, %34
  %36 = zext i1 %35 to i32
  %37 = fcmp olt double %33, %34
  %38 = sext i1 %37 to i32
  %39 = add nsw i32 %38, %36
  br label %42

40:                                               ; preds = %3
  %41 = tail call i32 @llvm.scmp.i32.i64(i64 %0, i64 %1)
  br label %42

42:                                               ; preds = %4, %8, %17, %28, %32, %40
  %43 = phi i32 [ %41, %40 ], [ %39, %32 ], [ 0, %4 ], [ %13, %8 ], [ %31, %28 ], [ %24, %17 ]
  %44 = sext i32 %43 to i64
  ret i64 %44
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = icmp sgt i64 %0, 4294967295
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #52
  unreachable

5:                                                ; preds = %2
  %6 = trunc i64 %1 to i32
  %7 = icmp ult i32 %6, 2
  %8 = icmp eq i32 %6, 2
  %9 = select i1 %8, i64 2, i64 0
  %10 = select i1 %7, i64 3, i64 %9
  %11 = shl i64 %0, %10
  %12 = icmp sgt i64 %0, 0
  %13 = icmp ult i64 %11, 65
  %14 = select i1 %12, i1 %13, i1 false
  br i1 %14, label %15, label %20

15:                                               ; preds = %5
  %16 = add nuw nsw i64 %11, 24
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  store i32 %6, ptr %18, align 8, !tbaa !108
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store ptr %19, ptr %17, align 8, !tbaa !110
  br label %27

20:                                               ; preds = %5
  %21 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store i32 %6, ptr %22, align 8, !tbaa !108
  %23 = icmp eq i64 %0, 0
  br i1 %23, label %27, label %24

24:                                               ; preds = %20
  %25 = icmp eq i64 %1, 1
  %26 = tail call fastcc ptr @rt_alloc(i64 noundef %11, i1 noundef zeroext %25)
  store ptr %26, ptr %21, align 8, !tbaa !110
  br label %27

27:                                               ; preds = %20, %24, %15
  %28 = phi ptr [ %21, %20 ], [ %21, %24 ], [ %17, %15 ]
  %29 = trunc i64 %0 to i32
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 12
  store i32 %29, ptr %30, align 4, !tbaa !111
  ret ptr %28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 4294967296) i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i32, ptr %2, align 8, !tbaa !112
  %4 = zext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !110
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !22
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_int(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = load ptr, ptr %0, align 8, !tbaa !110
  switch i32 %4, label %14 [
    i32 2, label %6
    i32 3, label %10
  ], !prof !113

6:                                                ; preds = %2
  %7 = getelementptr inbounds i32, ptr %5, i64 %1
  %8 = load i32, ptr %7, align 4, !tbaa !10
  %9 = sext i32 %8 to i64
  br label %17

10:                                               ; preds = %2
  %11 = getelementptr inbounds i8, ptr %5, i64 %1
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = zext i8 %12 to i64
  br label %17

14:                                               ; preds = %2
  %15 = getelementptr inbounds i64, ptr %5, i64 %1
  %16 = load i64, ptr %15, align 8, !tbaa !22
  br label %17

17:                                               ; preds = %10, %14, %6
  %18 = phi i64 [ %9, %6 ], [ %13, %10 ], [ %16, %14 ]
  ret i64 %18
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 256) i64 @rt_item_bool(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !110
  %4 = getelementptr inbounds i8, ptr %3, i64 %1
  %5 = load i8, ptr %4, align 1, !tbaa !21
  %6 = zext i8 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_text(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 4
  %6 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %5, label %7, label %13

7:                                                ; preds = %2
  %8 = getelementptr inbounds i8, ptr %6, i64 %1
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = zext i8 %9 to i64
  %11 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %10
  %12 = ptrtoint ptr %11 to i64
  br label %16

13:                                               ; preds = %2
  %14 = getelementptr inbounds i64, ptr %6, i64 %1
  %15 = load i64, ptr %14, align 8, !tbaa !22
  br label %16

16:                                               ; preds = %13, %7
  %17 = phi i64 [ %12, %7 ], [ %15, %13 ]
  ret i64 %17
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %2) #52
  unreachable

12:                                               ; preds = %3
  %13 = load ptr, ptr %0, align 8, !tbaa !110
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %9
  %15 = load i64, ptr %14, align 8, !tbaa !22
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_int(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %2) #52
  unreachable

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i32, ptr %13, align 8, !tbaa !108
  %15 = load ptr, ptr %0, align 8, !tbaa !110
  switch i32 %14, label %24 [
    i32 2, label %16
    i32 3, label %20
  ], !prof !113

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i32, ptr %15, i64 %9
  %18 = load i32, ptr %17, align 4, !tbaa !10
  %19 = sext i32 %18 to i64
  br label %27

20:                                               ; preds = %12
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 %9
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = zext i8 %22 to i64
  br label %27

24:                                               ; preds = %12
  %25 = getelementptr inbounds nuw i64, ptr %15, i64 %9
  %26 = load i64, ptr %25, align 8, !tbaa !22
  br label %27

27:                                               ; preds = %16, %20, %24
  %28 = phi i64 [ %19, %16 ], [ %23, %20 ], [ %26, %24 ]
  ret i64 %28
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 256) i64 @rt_get_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %2) #52
  unreachable

12:                                               ; preds = %3
  %13 = load ptr, ptr %0, align 8, !tbaa !110
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %9
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = zext i8 %15 to i64
  ret i64 %16
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_text(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %2) #52
  unreachable

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i32, ptr %13, align 8, !tbaa !108
  %15 = icmp eq i32 %14, 4
  %16 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %15, label %17, label %23

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 %9
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = zext i8 %19 to i64
  %21 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %20
  %22 = ptrtoint ptr %21 to i64
  br label %26

23:                                               ; preds = %12
  %24 = getelementptr inbounds nuw i64, ptr %16, i64 %9
  %25 = load i64, ptr %24, align 8, !tbaa !22
  br label %26

26:                                               ; preds = %17, %23
  %27 = phi i64 [ %22, %17 ], [ %25, %23 ]
  ret i64 %27
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8, !tbaa !112
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %7, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %7
  br i1 %11, label %13, label %12

12:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %7, i32 noundef %3) #52
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %0, align 8, !tbaa !110
  %15 = getelementptr inbounds nuw i64, ptr %14, i64 %10
  store i64 %2, ptr %15, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_int(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8, !tbaa !112
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %7, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %7
  br i1 %11, label %13, label %12

12:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %7, i32 noundef %3) #52
  unreachable

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load i32, ptr %14, align 8, !tbaa !108
  %16 = icmp eq i32 %15, 2
  %17 = add i64 %2, 2147483648
  %18 = icmp ult i64 %17, 4294967296
  %19 = and i1 %18, %16
  br i1 %19, label %20, label %24, !prof !71

20:                                               ; preds = %13
  %21 = trunc nsw i64 %2 to i32
  %22 = load ptr, ptr %0, align 8, !tbaa !110
  %23 = getelementptr inbounds nuw i32, ptr %22, i64 %10
  store i32 %21, ptr %23, align 4, !tbaa !10
  br label %30

24:                                               ; preds = %13
  %25 = icmp eq i32 %15, 0
  br i1 %25, label %26, label %29

26:                                               ; preds = %24
  %27 = load ptr, ptr %0, align 8, !tbaa !110
  %28 = getelementptr inbounds nuw i64, ptr %27, i64 %10
  store i64 %2, ptr %28, align 8, !tbaa !22
  br label %30

29:                                               ; preds = %24
  tail call fastcc void @put_other(ptr noundef nonnull %0, i64 noundef %10, i64 noundef %2)
  br label %30

30:                                               ; preds = %26, %29, %20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @put_other(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load i32, ptr %4, align 8, !tbaa !108
  %6 = icmp ult i32 %5, 2
  br i1 %6, label %24, label %7

7:                                                ; preds = %3
  switch i32 %5, label %10 [
    i32 2, label %18
    i32 3, label %8
  ]

8:                                                ; preds = %7
  %9 = icmp ult i64 %2, 256
  br i1 %9, label %33, label %21

10:                                               ; preds = %7
  %11 = inttoptr i64 %2 to ptr
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = icmp sgt i8 %12, 0
  br i1 %13, label %14, label %21

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %16 = load i8, ptr %15, align 1, !tbaa !21
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %27, label %21

18:                                               ; preds = %7
  %19 = add i64 %2, 2147483648
  %20 = icmp ult i64 %19, 4294967296
  br i1 %20, label %29, label %21

21:                                               ; preds = %18, %14, %8, %10
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %22 = load i32, ptr %4, align 8, !tbaa !108
  %23 = icmp ult i32 %22, 2
  br i1 %23, label %24, label %27

24:                                               ; preds = %3, %21
  %25 = load ptr, ptr %0, align 8, !tbaa !110
  %26 = getelementptr inbounds i64, ptr %25, i64 %1
  store i64 %2, ptr %26, align 8, !tbaa !22
  br label %42

27:                                               ; preds = %14, %21
  %28 = phi i32 [ %22, %21 ], [ %5, %14 ]
  switch i32 %28, label %35 [
    i32 2, label %29
    i32 3, label %33
  ]

29:                                               ; preds = %18, %27
  %30 = trunc i64 %2 to i32
  %31 = load ptr, ptr %0, align 8, !tbaa !110
  %32 = getelementptr inbounds i32, ptr %31, i64 %1
  store i32 %30, ptr %32, align 4, !tbaa !10
  br label %42

33:                                               ; preds = %8, %27
  %34 = trunc i64 %2 to i8
  br label %38

35:                                               ; preds = %27
  %36 = inttoptr i64 %2 to ptr
  %37 = load i8, ptr %36, align 1, !tbaa !21
  br label %38

38:                                               ; preds = %35, %33
  %39 = phi i8 [ %34, %33 ], [ %37, %35 ]
  %40 = load ptr, ptr %0, align 8, !tbaa !110
  %41 = getelementptr inbounds i8, ptr %40, i64 %1
  store i8 %39, ptr %41, align 1, !tbaa !21
  br label %42

42:                                               ; preds = %24, %29, %38
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8, !tbaa !112
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %7, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %7
  br i1 %11, label %13, label %12

12:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %7, i32 noundef %3) #52
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %0, align 8, !tbaa !110
  %15 = trunc i64 %2 to i8
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %10
  store i8 %15, ptr %16, align 1, !tbaa !21
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_text(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8, !tbaa !112
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %7, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %7
  br i1 %11, label %13, label %12

12:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %7, i32 noundef %3) #52
  unreachable

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load i32, ptr %14, align 8, !tbaa !108
  %16 = icmp ult i32 %15, 2
  br i1 %16, label %34, label %17

17:                                               ; preds = %13
  switch i32 %15, label %20 [
    i32 2, label %28
    i32 3, label %18
  ]

18:                                               ; preds = %17
  %19 = icmp ult i64 %2, 256
  br i1 %19, label %43, label %31

20:                                               ; preds = %17
  %21 = inttoptr i64 %2 to ptr
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = icmp sgt i8 %22, 0
  br i1 %23, label %24, label %31

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %26 = load i8, ptr %25, align 1, !tbaa !21
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %37, label %31

28:                                               ; preds = %17
  %29 = add i64 %2, 2147483648
  %30 = icmp ult i64 %29, 4294967296
  br i1 %30, label %39, label %31

31:                                               ; preds = %28, %24, %18, %20
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %32 = load i32, ptr %14, align 8, !tbaa !108
  %33 = icmp ult i32 %32, 2
  br i1 %33, label %34, label %37

34:                                               ; preds = %13, %31
  %35 = load ptr, ptr %0, align 8, !tbaa !110
  %36 = getelementptr inbounds nuw i64, ptr %35, i64 %10
  store i64 %2, ptr %36, align 8, !tbaa !22
  br label %52

37:                                               ; preds = %24, %31
  %38 = phi i32 [ %32, %31 ], [ %15, %24 ]
  switch i32 %38, label %45 [
    i32 2, label %39
    i32 3, label %43
  ]

39:                                               ; preds = %28, %37
  %40 = trunc i64 %2 to i32
  %41 = load ptr, ptr %0, align 8, !tbaa !110
  %42 = getelementptr inbounds nuw i32, ptr %41, i64 %10
  store i32 %40, ptr %42, align 4, !tbaa !10
  br label %52

43:                                               ; preds = %18, %37
  %44 = trunc i64 %2 to i8
  br label %48

45:                                               ; preds = %37
  %46 = inttoptr i64 %2 to ptr
  %47 = load i8, ptr %46, align 1, !tbaa !21
  br label %48

48:                                               ; preds = %45, %43
  %49 = phi i8 [ %44, %43 ], [ %47, %45 ]
  %50 = load ptr, ptr %0, align 8, !tbaa !110
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 %10
  store i8 %49, ptr %51, align 1, !tbaa !21
  br label %52

52:                                               ; preds = %34, %39, %48
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @widen(ptr noundef captures(address) %0, i64 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 4
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = select i1 %7, i32 2, i32 0
  %9 = select i1 %5, i32 1, i32 %8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %11 = load i32, ptr %10, align 4, !tbaa !111
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, i32 4, i32 %11
  %14 = zext i32 %13 to i64
  tail call fastcc void @move_items(ptr noundef %0, i64 noundef %14, i32 noundef %9)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %6 = load i32, ptr %5, align 4, !tbaa !111
  %7 = icmp eq i32 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i32, ptr %3, align 8, !tbaa !112
  br label %10

10:                                               ; preds = %8, %2
  %11 = phi i32 [ %9, %8 ], [ %4, %2 ]
  %12 = load ptr, ptr %0, align 8, !tbaa !110
  %13 = add i32 %11, 1
  store i32 %13, ptr %3, align 8, !tbaa !112
  %14 = zext i32 %11 to i64
  %15 = getelementptr inbounds nuw i64, ptr %12, i64 %14
  store i64 %1, ptr %15, align 8, !tbaa !22
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(address) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %3 = load i32, ptr %2, align 4, !tbaa !111
  %4 = zext i32 %3 to i64
  %5 = icmp ult i32 %3, 4
  br i1 %5, label %13, label %6

6:                                                ; preds = %1
  %7 = icmp ult i32 %3, 65536
  br i1 %7, label %8, label %10

8:                                                ; preds = %6
  %9 = shl nuw nsw i64 %4, 1
  br label %13

10:                                               ; preds = %6
  %11 = lshr i64 %4, 1
  %12 = add nuw nsw i64 %11, %4
  br label %13

13:                                               ; preds = %8, %10, %1
  %14 = phi i64 [ 4, %1 ], [ %9, %8 ], [ %12, %10 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load i32, ptr %15, align 8, !tbaa !108
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %14, i32 noundef %16)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_int(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 2
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = and i1 %7, %5
  br i1 %8, label %9, label %21, !prof !114

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8, !tbaa !112
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %13 = load i32, ptr %12, align 4, !tbaa !111
  %14 = icmp ult i32 %11, %13
  br i1 %14, label %15, label %34, !prof !71

15:                                               ; preds = %9
  %16 = trunc nsw i64 %1 to i32
  %17 = load ptr, ptr %0, align 8, !tbaa !110
  %18 = add nuw i32 %11, 1
  store i32 %18, ptr %10, align 8, !tbaa !112
  %19 = zext i32 %11 to i64
  %20 = getelementptr inbounds nuw i32, ptr %17, i64 %19
  store i32 %16, ptr %20, align 4, !tbaa !10
  br label %35

21:                                               ; preds = %2
  %22 = icmp eq i32 %4, 0
  br i1 %22, label %23, label %34

23:                                               ; preds = %21
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %25 = load i32, ptr %24, align 8, !tbaa !112
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %27 = load i32, ptr %26, align 4, !tbaa !111
  %28 = icmp ult i32 %25, %27
  br i1 %28, label %29, label %34

29:                                               ; preds = %23
  %30 = load ptr, ptr %0, align 8, !tbaa !110
  %31 = add nuw i32 %25, 1
  store i32 %31, ptr %24, align 8, !tbaa !112
  %32 = zext i32 %25 to i64
  %33 = getelementptr inbounds nuw i64, ptr %30, i64 %32
  store i64 %1, ptr %33, align 8, !tbaa !22
  br label %35

34:                                               ; preds = %9, %23, %21
  tail call fastcc void @add_other(ptr noundef nonnull %0, i64 noundef %1, i32 noundef 2)
  br label %35

35:                                               ; preds = %29, %34, %15
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @add_other(ptr noundef captures(address) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load i32, ptr %4, align 8, !tbaa !108
  %6 = icmp eq i32 %5, 1
  br i1 %6, label %7, label %18

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !112
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %36

11:                                               ; preds = %7
  %12 = load ptr, ptr %0, align 8, !tbaa !110
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  tail call fastcc void @give_back(ptr noundef %12)
  br label %16

16:                                               ; preds = %15, %11
  store ptr null, ptr %0, align 8, !tbaa !110
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 0, ptr %17, align 4, !tbaa !111
  store i32 %2, ptr %4, align 8, !tbaa !108
  br label %18

18:                                               ; preds = %3, %16
  %19 = phi i32 [ %2, %16 ], [ %5, %3 ]
  %20 = icmp ult i32 %19, 2
  br i1 %20, label %36, label %21

21:                                               ; preds = %18
  switch i32 %19, label %24 [
    i32 2, label %32
    i32 3, label %22
  ]

22:                                               ; preds = %21
  %23 = icmp ult i64 %1, 256
  br i1 %23, label %36, label %35

24:                                               ; preds = %21
  %25 = inttoptr i64 %1 to ptr
  %26 = load i8, ptr %25, align 1, !tbaa !21
  %27 = icmp sgt i8 %26, 0
  br i1 %27, label %28, label %35

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %25, i64 1
  %30 = load i8, ptr %29, align 1, !tbaa !21
  %31 = icmp eq i8 %30, 0
  br i1 %31, label %36, label %35

32:                                               ; preds = %21
  %33 = add i64 %1, 2147483648
  %34 = icmp ult i64 %33, 4294967296
  br i1 %34, label %36, label %35

35:                                               ; preds = %32, %28, %24, %22
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %1)
  br label %36

36:                                               ; preds = %7, %35, %32, %28, %22, %18
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %38 = load i32, ptr %37, align 8, !tbaa !112
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %40 = load i32, ptr %39, align 4, !tbaa !111
  %41 = icmp eq i32 %38, %40
  br i1 %41, label %42, label %44

42:                                               ; preds = %36
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %43 = load i32, ptr %37, align 8, !tbaa !112
  br label %44

44:                                               ; preds = %42, %36
  %45 = phi i32 [ %43, %42 ], [ %38, %36 ]
  %46 = zext i32 %45 to i64
  %47 = load i32, ptr %4, align 8, !tbaa !108
  %48 = icmp ult i32 %47, 2
  br i1 %48, label %49, label %52

49:                                               ; preds = %44
  %50 = load ptr, ptr %0, align 8, !tbaa !110
  %51 = getelementptr inbounds nuw i64, ptr %50, i64 %46
  store i64 %1, ptr %51, align 8, !tbaa !22
  br label %67

52:                                               ; preds = %44
  switch i32 %47, label %59 [
    i32 2, label %53
    i32 3, label %57
  ]

53:                                               ; preds = %52
  %54 = trunc i64 %1 to i32
  %55 = load ptr, ptr %0, align 8, !tbaa !110
  %56 = getelementptr inbounds nuw i32, ptr %55, i64 %46
  store i32 %54, ptr %56, align 4, !tbaa !10
  br label %67

57:                                               ; preds = %52
  %58 = trunc i64 %1 to i8
  br label %62

59:                                               ; preds = %52
  %60 = inttoptr i64 %1 to ptr
  %61 = load i8, ptr %60, align 1, !tbaa !21
  br label %62

62:                                               ; preds = %59, %57
  %63 = phi i8 [ %58, %57 ], [ %61, %59 ]
  %64 = load ptr, ptr %0, align 8, !tbaa !110
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 %46
  store i8 %63, ptr %65, align 1, !tbaa !21
  %66 = load i32, ptr %37, align 8, !tbaa !112
  br label %67

67:                                               ; preds = %49, %53, %62
  %68 = phi i32 [ %45, %49 ], [ %45, %53 ], [ %66, %62 ]
  %69 = add i32 %68, 1
  store i32 %69, ptr %37, align 8, !tbaa !112
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_bool(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8, !tbaa !112
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !110
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !110
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 0, ptr %16, align 4, !tbaa !111
  store i32 3, ptr %3, align 8, !tbaa !108
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i32, ptr %18, align 8, !tbaa !112
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %21 = load i32, ptr %20, align 4, !tbaa !111
  %22 = icmp eq i32 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i32, ptr %18, align 8, !tbaa !112
  br label %25

25:                                               ; preds = %23, %17
  %26 = phi i32 [ %24, %23 ], [ %19, %17 ]
  %27 = trunc i64 %1 to i8
  %28 = load ptr, ptr %0, align 8, !tbaa !110
  %29 = add i32 %26, 1
  store i32 %29, ptr %18, align 8, !tbaa !112
  %30 = zext i32 %26 to i64
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %30
  store i8 %27, ptr %31, align 1, !tbaa !21
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_decimal(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8, !tbaa !112
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !110
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !110
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 0, ptr %16, align 4, !tbaa !111
  store i32 0, ptr %3, align 8, !tbaa !108
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i32, ptr %18, align 8, !tbaa !112
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %21 = load i32, ptr %20, align 4, !tbaa !111
  %22 = icmp eq i32 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i32, ptr %18, align 8, !tbaa !112
  br label %25

25:                                               ; preds = %17, %23
  %26 = phi i32 [ %24, %23 ], [ %19, %17 ]
  %27 = load ptr, ptr %0, align 8, !tbaa !110
  %28 = add i32 %26, 1
  store i32 %28, ptr %18, align 8, !tbaa !112
  %29 = zext i32 %26 to i64
  %30 = getelementptr inbounds nuw i64, ptr %27, i64 %29
  store i64 %1, ptr %30, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_text(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !108
  %5 = icmp eq i32 %4, 4
  br i1 %5, label %6, label %48

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !21
  %9 = icmp sgt i8 %8, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %10, %6
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %1)
  br label %15

15:                                               ; preds = %14, %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i32, ptr %16, align 8, !tbaa !112
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %19 = load i32, ptr %18, align 4, !tbaa !111
  %20 = icmp eq i32 %17, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %22 = load i32, ptr %16, align 8, !tbaa !112
  br label %23

23:                                               ; preds = %21, %15
  %24 = phi i32 [ %22, %21 ], [ %17, %15 ]
  %25 = zext i32 %24 to i64
  %26 = load i32, ptr %3, align 8, !tbaa !108
  %27 = icmp ult i32 %26, 2
  br i1 %27, label %28, label %31

28:                                               ; preds = %23
  %29 = load ptr, ptr %0, align 8, !tbaa !110
  %30 = getelementptr inbounds nuw i64, ptr %29, i64 %25
  store i64 %1, ptr %30, align 8, !tbaa !22
  br label %45

31:                                               ; preds = %23
  switch i32 %26, label %38 [
    i32 2, label %32
    i32 3, label %36
  ]

32:                                               ; preds = %31
  %33 = trunc i64 %1 to i32
  %34 = load ptr, ptr %0, align 8, !tbaa !110
  %35 = getelementptr inbounds nuw i32, ptr %34, i64 %25
  store i32 %33, ptr %35, align 4, !tbaa !10
  br label %45

36:                                               ; preds = %31
  %37 = trunc i64 %1 to i8
  br label %40

38:                                               ; preds = %31
  %39 = load i8, ptr %7, align 1, !tbaa !21
  br label %40

40:                                               ; preds = %38, %36
  %41 = phi i8 [ %37, %36 ], [ %39, %38 ]
  %42 = load ptr, ptr %0, align 8, !tbaa !110
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 %25
  store i8 %41, ptr %43, align 1, !tbaa !21
  %44 = load i32, ptr %16, align 8, !tbaa !112
  br label %45

45:                                               ; preds = %28, %32, %40
  %46 = phi i32 [ %24, %28 ], [ %24, %32 ], [ %44, %40 ]
  %47 = add i32 %46, 1
  store i32 %47, ptr %16, align 8, !tbaa !112
  br label %62

48:                                               ; preds = %2
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %50 = load i32, ptr %49, align 8, !tbaa !112
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %52 = load i32, ptr %51, align 4, !tbaa !111
  %53 = icmp eq i32 %50, %52
  br i1 %53, label %54, label %56

54:                                               ; preds = %48
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %55 = load i32, ptr %49, align 8, !tbaa !112
  br label %56

56:                                               ; preds = %48, %54
  %57 = phi i32 [ %55, %54 ], [ %50, %48 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !110
  %59 = add i32 %57, 1
  store i32 %59, ptr %49, align 8, !tbaa !112
  %60 = zext i32 %57 to i64
  %61 = getelementptr inbounds nuw i64, ptr %58, i64 %60
  store i64 %1, ptr %61, align 8, !tbaa !22
  br label %62

62:                                               ; preds = %56, %45
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = zext i32 %4 to i64
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load i32, ptr %6, align 8, !tbaa !112
  %8 = zext i32 %7 to i64
  %9 = icmp eq i32 %7, 0
  br i1 %9, label %131, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load i32, ptr %11, align 8, !tbaa !108
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i32, ptr %13, align 8, !tbaa !108
  %15 = icmp eq i32 %14, 1
  %16 = icmp eq i32 %4, 0
  %17 = select i1 %15, i1 %16, i1 false
  br i1 %17, label %18, label %26

18:                                               ; preds = %10
  %19 = load ptr, ptr %0, align 8, !tbaa !110
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = icmp eq ptr %19, %20
  br i1 %21, label %23, label %22

22:                                               ; preds = %18
  tail call fastcc void @give_back(ptr noundef %19)
  br label %23

23:                                               ; preds = %22, %18
  store ptr null, ptr %0, align 8, !tbaa !110
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 0, ptr %24, align 4, !tbaa !111
  store i32 %12, ptr %13, align 8, !tbaa !108
  %25 = load i32, ptr %11, align 8, !tbaa !108
  br label %26

26:                                               ; preds = %10, %23
  %27 = phi i32 [ %12, %10 ], [ %25, %23 ]
  %28 = phi i32 [ %14, %10 ], [ %12, %23 ]
  %29 = icmp eq i32 %28, %27
  br i1 %29, label %32, label %30

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12
  br label %55

32:                                               ; preds = %26
  %33 = add nuw nsw i64 %8, %5
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %35 = load i32, ptr %34, align 4, !tbaa !111
  %36 = zext i32 %35 to i64
  %37 = icmp samesign ugt i64 %33, %36
  br i1 %37, label %38, label %42

38:                                               ; preds = %32
  %39 = shl nuw nsw i64 %36, 1
  %40 = tail call i64 @llvm.umax.i64(i64 %33, i64 %39)
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %40, i32 noundef %27)
  %41 = load i32, ptr %13, align 8, !tbaa !108
  br label %42

42:                                               ; preds = %38, %32
  %43 = phi i32 [ %41, %38 ], [ %27, %32 ]
  %44 = icmp ult i32 %43, 2
  %45 = icmp eq i32 %43, 2
  %46 = load ptr, ptr %0, align 8, !tbaa !110
  %47 = select i1 %45, i64 2, i64 0
  %48 = select i1 %44, i64 3, i64 %47
  %49 = shl nuw nsw i64 %5, %48
  %50 = getelementptr inbounds nuw i8, ptr %46, i64 %49
  %51 = load ptr, ptr %1, align 8, !tbaa !110
  %52 = shl nuw nsw i64 %8, %48
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %50, ptr align 1 %51, i64 %52, i1 false)
  %53 = load i32, ptr %3, align 8, !tbaa !112
  %54 = add i32 %53, %7
  store i32 %54, ptr %3, align 8, !tbaa !112
  br label %131

55:                                               ; preds = %30, %126
  %56 = phi i64 [ 0, %30 ], [ %129, %126 ]
  %57 = load i32, ptr %11, align 8, !tbaa !108
  %58 = icmp ult i32 %57, 2
  br i1 %58, label %59, label %63

59:                                               ; preds = %55
  %60 = load ptr, ptr %1, align 8, !tbaa !110
  %61 = getelementptr inbounds nuw i64, ptr %60, i64 %56
  %62 = load i64, ptr %61, align 8, !tbaa !22
  br label %78

63:                                               ; preds = %55
  %64 = icmp eq i32 %57, 2
  %65 = load ptr, ptr %1, align 8, !tbaa !110
  br i1 %64, label %66, label %70

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i32, ptr %65, i64 %56
  %68 = load i32, ptr %67, align 4, !tbaa !10
  %69 = sext i32 %68 to i64
  br label %78

70:                                               ; preds = %63
  %71 = getelementptr inbounds nuw i8, ptr %65, i64 %56
  %72 = load i8, ptr %71, align 1, !tbaa !21
  %73 = icmp eq i32 %57, 3
  %74 = zext i8 %72 to i64
  %75 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %74
  %76 = ptrtoint ptr %75 to i64
  %77 = select i1 %73, i64 %74, i64 %76
  br label %78

78:                                               ; preds = %59, %66, %70
  %79 = phi i64 [ %62, %59 ], [ %69, %66 ], [ %77, %70 ]
  %80 = load i32, ptr %13, align 8, !tbaa !108
  %81 = icmp ult i32 %80, 2
  br i1 %81, label %97, label %82

82:                                               ; preds = %78
  switch i32 %80, label %85 [
    i32 2, label %93
    i32 3, label %83
  ]

83:                                               ; preds = %82
  %84 = icmp ult i64 %79, 256
  br i1 %84, label %97, label %96

85:                                               ; preds = %82
  %86 = inttoptr i64 %79 to ptr
  %87 = load i8, ptr %86, align 1, !tbaa !21
  %88 = icmp sgt i8 %87, 0
  br i1 %88, label %89, label %96

89:                                               ; preds = %85
  %90 = getelementptr inbounds nuw i8, ptr %86, i64 1
  %91 = load i8, ptr %90, align 1, !tbaa !21
  %92 = icmp eq i8 %91, 0
  br i1 %92, label %97, label %96

93:                                               ; preds = %82
  %94 = add i64 %79, 2147483648
  %95 = icmp ult i64 %94, 4294967296
  br i1 %95, label %97, label %96

96:                                               ; preds = %93, %89, %85, %83
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %79)
  br label %97

97:                                               ; preds = %96, %93, %89, %83, %78
  %98 = load i32, ptr %3, align 8, !tbaa !112
  %99 = load i32, ptr %31, align 4, !tbaa !111
  %100 = icmp eq i32 %98, %99
  br i1 %100, label %101, label %103

101:                                              ; preds = %97
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %102 = load i32, ptr %3, align 8, !tbaa !112
  br label %103

103:                                              ; preds = %101, %97
  %104 = phi i32 [ %102, %101 ], [ %98, %97 ]
  %105 = zext i32 %104 to i64
  %106 = load i32, ptr %13, align 8, !tbaa !108
  %107 = icmp ult i32 %106, 2
  br i1 %107, label %108, label %111

108:                                              ; preds = %103
  %109 = load ptr, ptr %0, align 8, !tbaa !110
  %110 = getelementptr inbounds nuw i64, ptr %109, i64 %105
  store i64 %79, ptr %110, align 8, !tbaa !22
  br label %126

111:                                              ; preds = %103
  switch i32 %106, label %118 [
    i32 2, label %112
    i32 3, label %116
  ]

112:                                              ; preds = %111
  %113 = trunc i64 %79 to i32
  %114 = load ptr, ptr %0, align 8, !tbaa !110
  %115 = getelementptr inbounds nuw i32, ptr %114, i64 %105
  store i32 %113, ptr %115, align 4, !tbaa !10
  br label %126

116:                                              ; preds = %111
  %117 = trunc i64 %79 to i8
  br label %121

118:                                              ; preds = %111
  %119 = inttoptr i64 %79 to ptr
  %120 = load i8, ptr %119, align 1, !tbaa !21
  br label %121

121:                                              ; preds = %118, %116
  %122 = phi i8 [ %117, %116 ], [ %120, %118 ]
  %123 = load ptr, ptr %0, align 8, !tbaa !110
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 %105
  store i8 %122, ptr %124, align 1, !tbaa !21
  %125 = load i32, ptr %3, align 8, !tbaa !112
  br label %126

126:                                              ; preds = %108, %112, %121
  %127 = phi i32 [ %104, %108 ], [ %104, %112 ], [ %125, %121 ]
  %128 = add i32 %127, 1
  store i32 %128, ptr %3, align 8, !tbaa !112
  %129 = add nuw nsw i64 %56, 1
  %130 = icmp eq i64 %129, %8
  br i1 %130, label %131, label %55, !llvm.loop !115

131:                                              ; preds = %126, %2, %42
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @move_items(ptr noundef captures(address) %0, i64 noundef range(i64 0, -9223372036854775808) %1, i32 noundef %2) unnamed_addr #6 {
  %4 = icmp samesign ugt i64 %1, 4294967295
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call fastcc void @out_of_memory() #52
  unreachable

6:                                                ; preds = %3
  %7 = load ptr, ptr %0, align 8, !tbaa !110
  %8 = icmp ult i32 %2, 2
  %9 = icmp eq i32 %2, 2
  %10 = select i1 %9, i64 2, i64 0
  %11 = select i1 %8, i64 3, i64 %10
  %12 = shl nuw nsw i64 %1, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i32, ptr %13, align 8, !tbaa !112
  %15 = zext i32 %14 to i64
  %16 = icmp eq ptr %7, null
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = icmp eq ptr %7, %17
  %19 = select i1 %16, i1 true, i1 %18
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i32, ptr %20, align 8, !tbaa !108
  %22 = icmp eq i32 %2, %21
  br i1 %22, label %23, label %34

23:                                               ; preds = %6
  %24 = shl nuw nsw i64 %15, %11
  %25 = icmp eq i32 %2, 1
  br i1 %19, label %30, label %26

26:                                               ; preds = %23
  %27 = tail call fastcc ptr @enlarge(ptr noundef %7, i64 noundef %24, i64 noundef %12, i1 noundef zeroext %25)
  store ptr %27, ptr %0, align 8, !tbaa !110
  %28 = trunc nuw i64 %1 to i32
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 %28, ptr %29, align 4, !tbaa !111
  br label %91

30:                                               ; preds = %23
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %25)
  store ptr %31, ptr %0, align 8, !tbaa !110
  %32 = icmp eq i32 %14, 0
  br i1 %32, label %83, label %33

33:                                               ; preds = %30
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr align 1 %7, i64 %24, i1 false)
  br label %83

34:                                               ; preds = %6
  %35 = icmp eq i32 %2, 1
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %35)
  store ptr %36, ptr %0, align 8, !tbaa !110
  store i32 %2, ptr %20, align 8, !tbaa !108
  %37 = icmp eq i32 %14, 0
  br i1 %37, label %86, label %38

38:                                               ; preds = %34
  %39 = icmp ult i32 %21, 2
  %40 = icmp eq i32 %21, 2
  %41 = icmp eq i32 %21, 3
  br label %42

42:                                               ; preds = %38, %80
  %43 = phi i64 [ 0, %38 ], [ %81, %80 ]
  br i1 %39, label %44, label %47

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i64, ptr %7, i64 %43
  %46 = load i64, ptr %45, align 8, !tbaa !22
  br label %59

47:                                               ; preds = %42
  br i1 %40, label %48, label %52

48:                                               ; preds = %47
  %49 = getelementptr inbounds nuw i32, ptr %7, i64 %43
  %50 = load i32, ptr %49, align 4, !tbaa !10
  %51 = sext i32 %50 to i64
  br label %59

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw i8, ptr %7, i64 %43
  %54 = load i8, ptr %53, align 1, !tbaa !21
  %55 = zext i8 %54 to i64
  %56 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %55
  %57 = ptrtoint ptr %56 to i64
  %58 = select i1 %41, i64 %55, i64 %57
  br label %59

59:                                               ; preds = %44, %48, %52
  %60 = phi i64 [ %46, %44 ], [ %51, %48 ], [ %58, %52 ]
  %61 = load i32, ptr %20, align 8, !tbaa !108
  %62 = icmp ult i32 %61, 2
  br i1 %62, label %63, label %66

63:                                               ; preds = %59
  %64 = load ptr, ptr %0, align 8, !tbaa !110
  %65 = getelementptr inbounds nuw i64, ptr %64, i64 %43
  store i64 %60, ptr %65, align 8, !tbaa !22
  br label %80

66:                                               ; preds = %59
  switch i32 %61, label %73 [
    i32 2, label %67
    i32 3, label %71
  ]

67:                                               ; preds = %66
  %68 = trunc i64 %60 to i32
  %69 = load ptr, ptr %0, align 8, !tbaa !110
  %70 = getelementptr inbounds nuw i32, ptr %69, i64 %43
  store i32 %68, ptr %70, align 4, !tbaa !10
  br label %80

71:                                               ; preds = %66
  %72 = trunc i64 %60 to i8
  br label %76

73:                                               ; preds = %66
  %74 = inttoptr i64 %60 to ptr
  %75 = load i8, ptr %74, align 1, !tbaa !21
  br label %76

76:                                               ; preds = %73, %71
  %77 = phi i8 [ %72, %71 ], [ %75, %73 ]
  %78 = load ptr, ptr %0, align 8, !tbaa !110
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 %43
  store i8 %77, ptr %79, align 1, !tbaa !21
  br label %80

80:                                               ; preds = %63, %67, %76
  %81 = add nuw nsw i64 %43, 1
  %82 = icmp eq i64 %81, %15
  br i1 %82, label %86, label %42, !llvm.loop !116

83:                                               ; preds = %30, %33
  %84 = trunc nuw i64 %1 to i32
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 %84, ptr %85, align 4, !tbaa !111
  br label %95

86:                                               ; preds = %80, %34
  %87 = trunc nuw i64 %1 to i32
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 %87, ptr %88, align 4, !tbaa !111
  br i1 %19, label %95, label %89

89:                                               ; preds = %86
  %90 = load ptr, ptr %0, align 8, !tbaa !110
  br label %91

91:                                               ; preds = %89, %26
  %92 = phi ptr [ %90, %89 ], [ %27, %26 ]
  %93 = icmp eq ptr %92, %7
  br i1 %93, label %95, label %94

94:                                               ; preds = %91
  tail call fastcc void @give_back(ptr noundef nonnull %7)
  br label %95

95:                                               ; preds = %83, %94, %91, %86
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = trunc i64 %3 to i32
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i32, ptr %6, align 8, !tbaa !108
  %8 = icmp eq i32 %7, 1
  br i1 %8, label %9, label %20

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8, !tbaa !112
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %20

13:                                               ; preds = %9
  %14 = load ptr, ptr %0, align 8, !tbaa !110
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = icmp eq ptr %14, %15
  br i1 %16, label %18, label %17

17:                                               ; preds = %13
  tail call fastcc void @give_back(ptr noundef %14)
  br label %18

18:                                               ; preds = %17, %13
  store ptr null, ptr %0, align 8, !tbaa !110
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 0, ptr %19, align 4, !tbaa !111
  store i32 %5, ptr %6, align 8, !tbaa !108
  br label %20

20:                                               ; preds = %4, %9, %18
  %21 = phi i32 [ %7, %4 ], [ 1, %9 ], [ %5, %18 ]
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %23 = load i32, ptr %22, align 8, !tbaa !112
  %24 = zext i32 %23 to i64
  %25 = icmp slt i64 %1, 0
  %26 = select i1 %25, i64 %24, i64 0
  %27 = add nsw i64 %26, %1
  %28 = icmp slt i64 %27, 0
  %29 = tail call i64 @llvm.smin.i64(i64 %27, i64 %24)
  %30 = select i1 %28, i64 0, i64 %29
  %31 = icmp ult i32 %21, 2
  br i1 %31, label %48, label %32

32:                                               ; preds = %20
  switch i32 %21, label %35 [
    i32 2, label %43
    i32 3, label %33
  ]

33:                                               ; preds = %32
  %34 = icmp ult i64 %2, 256
  br i1 %34, label %48, label %46

35:                                               ; preds = %32
  %36 = inttoptr i64 %2 to ptr
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = icmp sgt i8 %37, 0
  br i1 %38, label %39, label %46

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %36, i64 1
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %48, label %46

43:                                               ; preds = %32
  %44 = add i64 %2, 2147483648
  %45 = icmp ult i64 %44, 4294967296
  br i1 %45, label %48, label %46

46:                                               ; preds = %43, %39, %35, %33
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %47 = load i32, ptr %22, align 8, !tbaa !112
  br label %48

48:                                               ; preds = %46, %43, %39, %33, %20
  %49 = phi i32 [ %47, %46 ], [ %23, %43 ], [ %23, %39 ], [ %23, %33 ], [ %23, %20 ]
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %51 = load i32, ptr %50, align 4, !tbaa !111
  %52 = icmp eq i32 %49, %51
  br i1 %52, label %53, label %55

53:                                               ; preds = %48
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %54 = load i32, ptr %22, align 8, !tbaa !112
  br label %55

55:                                               ; preds = %53, %48
  %56 = phi i32 [ %54, %53 ], [ %49, %48 ]
  %57 = zext i32 %56 to i64
  %58 = load i32, ptr %6, align 8, !tbaa !108
  %59 = icmp ult i32 %58, 2
  br i1 %59, label %60, label %63

60:                                               ; preds = %55
  %61 = load ptr, ptr %0, align 8, !tbaa !110
  %62 = getelementptr inbounds nuw i64, ptr %61, i64 %57
  store i64 %2, ptr %62, align 8, !tbaa !22
  br label %80

63:                                               ; preds = %55
  switch i32 %58, label %70 [
    i32 2, label %64
    i32 3, label %68
  ]

64:                                               ; preds = %63
  %65 = trunc i64 %2 to i32
  %66 = load ptr, ptr %0, align 8, !tbaa !110
  %67 = getelementptr inbounds nuw i32, ptr %66, i64 %57
  store i32 %65, ptr %67, align 4, !tbaa !10
  br label %80

68:                                               ; preds = %63
  %69 = trunc i64 %2 to i8
  br label %73

70:                                               ; preds = %63
  %71 = inttoptr i64 %2 to ptr
  %72 = load i8, ptr %71, align 1, !tbaa !21
  br label %73

73:                                               ; preds = %70, %68
  %74 = phi i8 [ %69, %68 ], [ %72, %70 ]
  %75 = load ptr, ptr %0, align 8, !tbaa !110
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 %57
  store i8 %74, ptr %76, align 1, !tbaa !21
  %77 = load i32, ptr %22, align 8, !tbaa !112
  %78 = load i32, ptr %6, align 8, !tbaa !108
  %79 = load ptr, ptr %0, align 8, !tbaa !110
  br label %80

80:                                               ; preds = %60, %64, %73
  %81 = phi ptr [ %61, %60 ], [ %66, %64 ], [ %79, %73 ]
  %82 = phi i32 [ %58, %60 ], [ 2, %64 ], [ %78, %73 ]
  %83 = phi i32 [ %56, %60 ], [ %56, %64 ], [ %77, %73 ]
  %84 = add i32 %83, 1
  store i32 %84, ptr %22, align 8, !tbaa !112
  %85 = icmp ult i32 %82, 2
  %86 = icmp eq i32 %82, 2
  %87 = select i1 %86, i64 4, i64 1
  %88 = select i1 %85, i64 8, i64 %87
  %89 = select i1 %86, i64 2, i64 0
  %90 = select i1 %85, i64 3, i64 %89
  %91 = shl i64 %30, %90
  %92 = getelementptr inbounds nuw i8, ptr %81, i64 %91
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 %88
  %94 = zext i32 %84 to i64
  %95 = xor i64 %30, -1
  %96 = add i64 %94, %95
  %97 = shl i64 %96, %90
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %93, ptr align 1 %92, i64 %97, i1 false)
  %98 = load i32, ptr %6, align 8, !tbaa !108
  %99 = icmp ult i32 %98, 2
  br i1 %99, label %100, label %103

100:                                              ; preds = %80
  %101 = load ptr, ptr %0, align 8, !tbaa !110
  %102 = getelementptr inbounds i64, ptr %101, i64 %30
  store i64 %2, ptr %102, align 8, !tbaa !22
  br label %117

103:                                              ; preds = %80
  switch i32 %98, label %110 [
    i32 2, label %104
    i32 3, label %108
  ]

104:                                              ; preds = %103
  %105 = trunc i64 %2 to i32
  %106 = load ptr, ptr %0, align 8, !tbaa !110
  %107 = getelementptr inbounds i32, ptr %106, i64 %30
  store i32 %105, ptr %107, align 4, !tbaa !10
  br label %117

108:                                              ; preds = %103
  %109 = trunc i64 %2 to i8
  br label %113

110:                                              ; preds = %103
  %111 = inttoptr i64 %2 to ptr
  %112 = load i8, ptr %111, align 1, !tbaa !21
  br label %113

113:                                              ; preds = %110, %108
  %114 = phi i8 [ %109, %108 ], [ %112, %110 ]
  %115 = load ptr, ptr %0, align 8, !tbaa !110
  %116 = getelementptr inbounds i8, ptr %115, i64 %30
  store i8 %114, ptr %116, align 1, !tbaa !21
  br label %117

117:                                              ; preds = %100, %104, %113
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %2) #52
  unreachable

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i32, ptr %13, align 8, !tbaa !108
  %15 = icmp ult i32 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !110
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %9
  %19 = load i64, ptr %18, align 8, !tbaa !22
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i32 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %21, label %23, label %27

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i32, ptr %22, i64 %9
  %25 = load i32, ptr %24, align 4, !tbaa !10
  %26 = sext i32 %25 to i64
  br label %35

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 %9
  %29 = load i8, ptr %28, align 1, !tbaa !21
  %30 = icmp eq i32 %14, 3
  %31 = zext i8 %29 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %30, i64 %31, i64 %33
  br label %35

35:                                               ; preds = %16, %23, %27
  %36 = phi ptr [ %17, %16 ], [ %22, %23 ], [ %22, %27 ]
  %37 = phi i64 [ %19, %16 ], [ %26, %23 ], [ %34, %27 ]
  %38 = add i32 %5, -1
  store i32 %38, ptr %4, align 8, !tbaa !112
  %39 = icmp eq i32 %14, 2
  %40 = select i1 %39, i64 4, i64 1
  %41 = select i1 %15, i64 8, i64 %40
  %42 = select i1 %39, i64 2, i64 0
  %43 = select i1 %15, i64 3, i64 %42
  %44 = shl nuw nsw i64 %9, %43
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 %41
  %47 = zext i32 %38 to i64
  %48 = sub nsw i64 %47, %9
  %49 = shl nsw i64 %48, %43
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %45, ptr nonnull align 1 %46, i64 %49, i1 false)
  %50 = load i32, ptr %13, align 8, !tbaa !108
  %51 = icmp eq i32 %50, 1
  br i1 %51, label %52, label %57

52:                                               ; preds = %35
  %53 = load ptr, ptr %0, align 8, !tbaa !110
  %54 = load i32, ptr %4, align 8, !tbaa !112
  %55 = zext i32 %54 to i64
  %56 = getelementptr inbounds nuw i64, ptr %53, i64 %55
  store i64 0, ptr %56, align 8, !tbaa !22
  br label %57

57:                                               ; preds = %52, %35
  ret i64 %37
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = add i32 %4, -1
  store i32 %8, ptr %3, align 8, !tbaa !112
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %0, align 8, !tbaa !110
  %11 = getelementptr inbounds nuw i64, ptr %10, i64 %9
  %12 = load i64, ptr %11, align 8, !tbaa !22
  store i64 0, ptr %11, align 8, !tbaa !22
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_int(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = add i32 %4, -1
  store i32 %8, ptr %3, align 8, !tbaa !112
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i32, ptr %10, align 8, !tbaa !108
  %12 = load ptr, ptr %0, align 8, !tbaa !110
  switch i32 %11, label %21 [
    i32 2, label %13
    i32 3, label %17
  ], !prof !113

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i32, ptr %12, i64 %9
  %15 = load i32, ptr %14, align 4, !tbaa !10
  %16 = sext i32 %15 to i64
  br label %24

17:                                               ; preds = %7
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 %9
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = zext i8 %19 to i64
  br label %24

21:                                               ; preds = %7
  %22 = getelementptr inbounds nuw i64, ptr %12, i64 %9
  %23 = load i64, ptr %22, align 8, !tbaa !22
  br label %24

24:                                               ; preds = %13, %17, %21
  %25 = phi i64 [ %16, %13 ], [ %20, %17 ], [ %23, %21 ]
  ret i64 %25
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 256) i64 @rt_remove_last_bool(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = add i32 %4, -1
  store i32 %8, ptr %3, align 8, !tbaa !112
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %0, align 8, !tbaa !110
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 %9
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_text(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = add i32 %4, -1
  store i32 %8, ptr %3, align 8, !tbaa !112
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i32, ptr %10, align 8, !tbaa !108
  %12 = icmp eq i32 %11, 4
  %13 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %12, label %14, label %20

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 %9
  %16 = load i8, ptr %15, align 1, !tbaa !21
  %17 = zext i8 %16 to i64
  %18 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %17
  %19 = ptrtoint ptr %18 to i64
  br label %25

20:                                               ; preds = %7
  %21 = getelementptr inbounds nuw i64, ptr %13, i64 %9
  %22 = load i64, ptr %21, align 8, !tbaa !22
  %23 = icmp eq i32 %11, 1
  br i1 %23, label %24, label %25

24:                                               ; preds = %20
  store i64 0, ptr %21, align 8, !tbaa !22
  br label %25

25:                                               ; preds = %14, %24, %20
  %26 = phi i64 [ %19, %14 ], [ %22, %24 ], [ %22, %20 ]
  ret i64 %26
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp slt i64 %9, 0
  %11 = tail call i64 @llvm.smin.i64(i64 %9, i64 %6)
  %12 = select i1 %10, i64 0, i64 %11
  %13 = icmp slt i64 %2, 0
  %14 = select i1 %13, i64 %6, i64 0
  %15 = add nsw i64 %14, %2
  %16 = icmp slt i64 %15, 0
  %17 = tail call i64 @llvm.smin.i64(i64 %15, i64 %6)
  %18 = select i1 %16, i64 0, i64 %17
  %19 = icmp sgt i64 %18, %12
  %20 = sub nsw i64 %18, %12
  %21 = select i1 %19, i64 %20, i64 0
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %23 = load i32, ptr %22, align 8, !tbaa !108
  %24 = icmp sgt i64 %21, 4294967295
  br i1 %24, label %25, label %26

25:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #52
  unreachable

26:                                               ; preds = %3
  %27 = icmp ult i32 %23, 2
  %28 = icmp eq i32 %23, 2
  %29 = select i1 %28, i64 2, i64 0
  %30 = select i1 %27, i64 3, i64 %29
  %31 = shl i64 %21, %30
  %32 = icmp sgt i64 %21, 0
  %33 = icmp ult i64 %31, 65
  %34 = select i1 %32, i1 %33, i1 false
  br i1 %34, label %45, label %35

35:                                               ; preds = %26
  %36 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store i32 %23, ptr %37, align 8, !tbaa !108
  br i1 %19, label %40, label %38

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 12
  store i32 0, ptr %39, align 4, !tbaa !111
  br label %65

40:                                               ; preds = %35
  %41 = icmp eq i32 %23, 1
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %31, i1 noundef zeroext %41)
  store ptr %42, ptr %36, align 8, !tbaa !110
  %43 = trunc i64 %20 to i32
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 12
  store i32 %43, ptr %44, align 4, !tbaa !111
  br label %52

45:                                               ; preds = %26
  %46 = add nuw nsw i64 %31, 24
  %47 = tail call fastcc ptr @rt_alloc(i64 noundef %46, i1 noundef zeroext true)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store i32 %23, ptr %48, align 8, !tbaa !108
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store ptr %49, ptr %47, align 8, !tbaa !110
  %50 = trunc nuw i64 %21 to i32
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 12
  store i32 %50, ptr %51, align 4, !tbaa !111
  br i1 %19, label %52, label %65

52:                                               ; preds = %40, %45
  %53 = phi i32 [ %43, %40 ], [ %50, %45 ]
  %54 = phi ptr [ %36, %40 ], [ %47, %45 ]
  %55 = load i32, ptr %22, align 8, !tbaa !108
  %56 = icmp ult i32 %55, 2
  %57 = icmp eq i32 %55, 2
  %58 = load ptr, ptr %54, align 8, !tbaa !110
  %59 = load ptr, ptr %0, align 8, !tbaa !110
  %60 = select i1 %57, i64 2, i64 0
  %61 = select i1 %56, i64 3, i64 %60
  %62 = shl i64 %12, %61
  %63 = getelementptr inbounds nuw i8, ptr %59, i64 %62
  %64 = shl i64 %20, %61
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %58, ptr align 1 %63, i64 %64, i1 false)
  br label %65

65:                                               ; preds = %38, %52, %45
  %66 = phi i32 [ %53, %52 ], [ %50, %45 ], [ 0, %38 ]
  %67 = phi ptr [ %54, %52 ], [ %47, %45 ], [ %36, %38 ]
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 8
  store i32 %66, ptr %68, align 8, !tbaa !112
  ret ptr %67
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = zext i32 %5 to i64
  %7 = icmp eq i32 %5, 0
  br i1 %7, label %78, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load i32, ptr %9, align 8, !tbaa !108
  %11 = icmp ult i32 %10, 2
  %12 = icmp eq i32 %10, 2
  %13 = icmp eq i32 %10, 3
  %14 = bitcast i64 %1 to double
  %15 = inttoptr i64 %1 to ptr
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 2
  %18 = load ptr, ptr %0, align 8, !tbaa !110
  br label %19

19:                                               ; preds = %8, %75
  %20 = phi i64 [ 0, %8 ], [ %76, %75 ]
  br i1 %11, label %21, label %24

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw i64, ptr %18, i64 %20
  %23 = load i64, ptr %22, align 8, !tbaa !22
  br label %36

24:                                               ; preds = %19
  br i1 %12, label %25, label %29

25:                                               ; preds = %24
  %26 = getelementptr inbounds nuw i32, ptr %18, i64 %20
  %27 = load i32, ptr %26, align 4, !tbaa !10
  %28 = sext i32 %27 to i64
  br label %36

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %18, i64 %20
  %31 = load i8, ptr %30, align 1, !tbaa !21
  %32 = zext i8 %31 to i64
  %33 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %32
  %34 = ptrtoint ptr %33 to i64
  %35 = select i1 %13, i64 %32, i64 %34
  br label %36

36:                                               ; preds = %21, %25, %29
  %37 = phi i64 [ %23, %21 ], [ %28, %25 ], [ %35, %29 ]
  switch i64 %2, label %70 [
    i64 2, label %38
    i64 1, label %63
  ]

38:                                               ; preds = %36
  %39 = inttoptr i64 %37 to ptr
  %40 = icmp eq i64 %37, %1
  br i1 %40, label %78, label %41

41:                                               ; preds = %38
  %42 = load i8, ptr %39, align 1, !tbaa !21
  %43 = zext i8 %42 to i32
  %44 = load i8, ptr %15, align 1, !tbaa !21
  %45 = zext i8 %44 to i32
  %46 = sub nsw i32 %43, %45
  %47 = icmp ne i32 %46, 0
  %48 = icmp eq i8 %44, 0
  %49 = or i1 %48, %47
  br i1 %49, label %72, label %50

50:                                               ; preds = %41
  %51 = getelementptr inbounds nuw i8, ptr %39, i64 1
  %52 = load i8, ptr %51, align 1, !tbaa !21
  %53 = zext i8 %52 to i32
  %54 = load i8, ptr %16, align 1, !tbaa !21
  %55 = zext i8 %54 to i32
  %56 = sub nsw i32 %53, %55
  %57 = icmp ne i32 %56, 0
  %58 = icmp eq i8 %54, 0
  %59 = or i1 %58, %57
  br i1 %59, label %72, label %60

60:                                               ; preds = %50
  %61 = getelementptr inbounds nuw i8, ptr %39, i64 2
  %62 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %61, ptr noundef nonnull readonly %17)
  br label %72

63:                                               ; preds = %36
  %64 = bitcast i64 %37 to double
  %65 = fcmp ogt double %64, %14
  %66 = zext i1 %65 to i32
  %67 = fcmp olt double %64, %14
  %68 = sext i1 %67 to i32
  %69 = add nsw i32 %68, %66
  br label %72

70:                                               ; preds = %36
  %71 = tail call i32 @llvm.scmp.i32.i64(i64 %37, i64 %1)
  br label %72

72:                                               ; preds = %41, %50, %60, %63, %70
  %73 = phi i32 [ %71, %70 ], [ %69, %63 ], [ %56, %50 ], [ %46, %41 ], [ %62, %60 ]
  %74 = icmp eq i32 %73, 0
  br i1 %74, label %78, label %75

75:                                               ; preds = %72
  %76 = add nuw nsw i64 %20, 1
  %77 = icmp eq i64 %76, %6
  br i1 %77, label %78, label %19, !llvm.loop !117

78:                                               ; preds = %75, %72, %38, %3
  %79 = phi i64 [ -1, %3 ], [ %20, %38 ], [ %20, %72 ], [ -1, %75 ]
  ret i64 %79
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [256 x i64], align 16
  %5 = alloca [4 x [256 x i64]], align 16
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i32, ptr %6, align 8, !tbaa !112
  %8 = zext i32 %7 to i64
  %9 = and i64 %2, 4
  %10 = icmp eq i64 %9, 0
  %11 = select i1 %10, i32 1, i32 -1
  %12 = and i64 %2, -5
  %13 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef 0, i64 noundef %8)
  %14 = icmp ult i32 %7, 2
  br i1 %14, label %1519, label %15

15:                                               ; preds = %3
  %16 = icmp eq ptr %0, %1
  br i1 %16, label %17, label %918

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load i32, ptr %18, align 8, !tbaa !108
  %20 = icmp ugt i32 %19, 2
  br i1 %20, label %350, label %21

21:                                               ; preds = %17
  %22 = icmp eq i32 %19, 2
  %23 = icmp ugt i32 %7, 256
  %24 = and i1 %23, %22
  br i1 %24, label %25, label %525

25:                                               ; preds = %21
  %26 = load ptr, ptr %13, align 8, !tbaa !110
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(8192) %5, i8 0, i64 8192, i1 false)
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 2048
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 4096
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 6144
  br label %42

30:                                               ; preds = %42
  %31 = shl nuw nsw i64 %8, 2
  %32 = tail call ptr @malloc(i64 noundef %31) #55
  %33 = icmp eq ptr %32, null
  br i1 %33, label %41, label %34

34:                                               ; preds = %30
  %35 = load i32, ptr %26, align 4, !tbaa !10
  %36 = and i32 %35, 255
  %37 = zext nneg i32 %36 to i64
  %38 = getelementptr inbounds nuw i64, ptr %5, i64 %37
  %39 = load i64, ptr %38, align 8, !tbaa !22
  %40 = icmp eq i64 %39, %8
  br i1 %40, label %129, label %71

41:                                               ; preds = %30
  tail call fastcc void @out_of_memory() #52
  unreachable

42:                                               ; preds = %42, %25
  %43 = phi i64 [ 0, %25 ], [ %69, %42 ]
  %44 = getelementptr inbounds nuw i32, ptr %26, i64 %43
  %45 = load i32, ptr %44, align 4, !tbaa !10
  %46 = and i32 %45, 255
  %47 = zext nneg i32 %46 to i64
  %48 = getelementptr inbounds nuw i64, ptr %5, i64 %47
  %49 = load i64, ptr %48, align 8, !tbaa !22
  %50 = add nsw i64 %49, 1
  store i64 %50, ptr %48, align 8, !tbaa !22
  %51 = lshr i32 %45, 8
  %52 = and i32 %51, 255
  %53 = zext nneg i32 %52 to i64
  %54 = getelementptr inbounds nuw i64, ptr %27, i64 %53
  %55 = load i64, ptr %54, align 8, !tbaa !22
  %56 = add nsw i64 %55, 1
  store i64 %56, ptr %54, align 8, !tbaa !22
  %57 = lshr i32 %45, 16
  %58 = and i32 %57, 255
  %59 = zext nneg i32 %58 to i64
  %60 = getelementptr inbounds nuw i64, ptr %28, i64 %59
  %61 = load i64, ptr %60, align 8, !tbaa !22
  %62 = add nsw i64 %61, 1
  store i64 %62, ptr %60, align 8, !tbaa !22
  %63 = lshr i32 %45, 24
  %64 = xor i32 %63, 128
  %65 = zext nneg i32 %64 to i64
  %66 = getelementptr inbounds nuw i64, ptr %29, i64 %65
  %67 = load i64, ptr %66, align 8, !tbaa !22
  %68 = add nsw i64 %67, 1
  store i64 %68, ptr %66, align 8, !tbaa !22
  %69 = add nuw nsw i64 %43, 1
  %70 = icmp eq i64 %69, %8
  br i1 %70, label %30, label %42, !llvm.loop !118

71:                                               ; preds = %34, %71
  %72 = phi i64 [ %89, %71 ], [ 0, %34 ]
  %73 = phi i64 [ %88, %71 ], [ 0, %34 ]
  %74 = getelementptr inbounds nuw i64, ptr %5, i64 %72
  %75 = load i64, ptr %74, align 16, !tbaa !22
  store i64 %73, ptr %74, align 16, !tbaa !22
  %76 = add nsw i64 %75, %73
  %77 = getelementptr inbounds nuw i64, ptr %5, i64 %72
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %79 = load i64, ptr %78, align 8, !tbaa !22
  store i64 %76, ptr %78, align 8, !tbaa !22
  %80 = add nsw i64 %79, %76
  %81 = getelementptr inbounds nuw i64, ptr %5, i64 %72
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load i64, ptr %82, align 16, !tbaa !22
  store i64 %80, ptr %82, align 16, !tbaa !22
  %84 = add nsw i64 %83, %80
  %85 = getelementptr inbounds nuw i64, ptr %5, i64 %72
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %87 = load i64, ptr %86, align 8, !tbaa !22
  store i64 %84, ptr %86, align 8, !tbaa !22
  %88 = add nsw i64 %87, %84
  %89 = add nuw nsw i64 %72, 4
  %90 = icmp eq i64 %89, 256
  br i1 %90, label %91, label %71, !llvm.loop !119

91:                                               ; preds = %71
  %92 = and i64 %8, 1
  %93 = and i64 %8, 4294967294
  br label %94

94:                                               ; preds = %94, %91
  %95 = phi i64 [ 0, %91 ], [ %114, %94 ]
  %96 = phi i64 [ 0, %91 ], [ %115, %94 ]
  %97 = getelementptr inbounds nuw i32, ptr %26, i64 %95
  %98 = load i32, ptr %97, align 4, !tbaa !10
  %99 = and i32 %98, 255
  %100 = zext nneg i32 %99 to i64
  %101 = getelementptr inbounds nuw i64, ptr %5, i64 %100
  %102 = load i64, ptr %101, align 8, !tbaa !22
  %103 = add nsw i64 %102, 1
  store i64 %103, ptr %101, align 8, !tbaa !22
  %104 = getelementptr inbounds i32, ptr %32, i64 %102
  store i32 %98, ptr %104, align 4, !tbaa !10
  %105 = getelementptr inbounds nuw i32, ptr %26, i64 %95
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 4
  %107 = load i32, ptr %106, align 4, !tbaa !10
  %108 = and i32 %107, 255
  %109 = zext nneg i32 %108 to i64
  %110 = getelementptr inbounds nuw i64, ptr %5, i64 %109
  %111 = load i64, ptr %110, align 8, !tbaa !22
  %112 = add nsw i64 %111, 1
  store i64 %112, ptr %110, align 8, !tbaa !22
  %113 = getelementptr inbounds i32, ptr %32, i64 %111
  store i32 %107, ptr %113, align 4, !tbaa !10
  %114 = add nuw nsw i64 %95, 2
  %115 = add nuw nsw i64 %96, 2
  %116 = icmp eq i64 %115, %93
  br i1 %116, label %117, label %94, !llvm.loop !120

117:                                              ; preds = %94
  %118 = icmp eq i64 %92, 0
  br i1 %118, label %129, label %119

119:                                              ; preds = %117
  %120 = icmp ne i64 %92, 0
  tail call void @llvm.assume(i1 %120)
  %121 = getelementptr inbounds nuw i32, ptr %26, i64 %114
  %122 = load i32, ptr %121, align 4, !tbaa !10
  %123 = and i32 %122, 255
  %124 = zext nneg i32 %123 to i64
  %125 = getelementptr inbounds nuw i64, ptr %5, i64 %124
  %126 = load i64, ptr %125, align 8, !tbaa !22
  %127 = add nsw i64 %126, 1
  store i64 %127, ptr %125, align 8, !tbaa !22
  %128 = getelementptr inbounds i32, ptr %32, i64 %126
  store i32 %122, ptr %128, align 4, !tbaa !10
  br label %129

129:                                              ; preds = %119, %117, %34
  %130 = phi ptr [ %26, %34 ], [ %32, %117 ], [ %32, %119 ]
  %131 = phi ptr [ %32, %34 ], [ %26, %117 ], [ %26, %119 ]
  %132 = lshr i32 %35, 8
  %133 = and i32 %132, 255
  %134 = zext nneg i32 %133 to i64
  %135 = getelementptr inbounds nuw i64, ptr %27, i64 %134
  %136 = load i64, ptr %135, align 8, !tbaa !22
  %137 = icmp eq i64 %136, %8
  br i1 %137, label %201, label %138

138:                                              ; preds = %129, %138
  %139 = phi i64 [ %156, %138 ], [ 0, %129 ]
  %140 = phi i64 [ %155, %138 ], [ 0, %129 ]
  %141 = getelementptr inbounds nuw i64, ptr %27, i64 %139
  %142 = load i64, ptr %141, align 16, !tbaa !22
  store i64 %140, ptr %141, align 16, !tbaa !22
  %143 = add nsw i64 %142, %140
  %144 = getelementptr inbounds nuw i64, ptr %27, i64 %139
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 8
  %146 = load i64, ptr %145, align 8, !tbaa !22
  store i64 %143, ptr %145, align 8, !tbaa !22
  %147 = add nsw i64 %146, %143
  %148 = getelementptr inbounds nuw i64, ptr %27, i64 %139
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 16
  %150 = load i64, ptr %149, align 16, !tbaa !22
  store i64 %147, ptr %149, align 16, !tbaa !22
  %151 = add nsw i64 %150, %147
  %152 = getelementptr inbounds nuw i64, ptr %27, i64 %139
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 24
  %154 = load i64, ptr %153, align 8, !tbaa !22
  store i64 %151, ptr %153, align 8, !tbaa !22
  %155 = add nsw i64 %154, %151
  %156 = add nuw nsw i64 %139, 4
  %157 = icmp eq i64 %156, 256
  br i1 %157, label %158, label %138, !llvm.loop !119

158:                                              ; preds = %138
  %159 = and i64 %8, 1
  %160 = and i64 %8, 4294967294
  br label %161

161:                                              ; preds = %161, %158
  %162 = phi i64 [ 0, %158 ], [ %183, %161 ]
  %163 = phi i64 [ 0, %158 ], [ %184, %161 ]
  %164 = getelementptr inbounds nuw i32, ptr %130, i64 %162
  %165 = load i32, ptr %164, align 4, !tbaa !10
  %166 = lshr i32 %165, 8
  %167 = and i32 %166, 255
  %168 = zext nneg i32 %167 to i64
  %169 = getelementptr inbounds nuw i64, ptr %27, i64 %168
  %170 = load i64, ptr %169, align 8, !tbaa !22
  %171 = add nsw i64 %170, 1
  store i64 %171, ptr %169, align 8, !tbaa !22
  %172 = getelementptr inbounds i32, ptr %131, i64 %170
  store i32 %165, ptr %172, align 4, !tbaa !10
  %173 = getelementptr inbounds nuw i32, ptr %130, i64 %162
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 4
  %175 = load i32, ptr %174, align 4, !tbaa !10
  %176 = lshr i32 %175, 8
  %177 = and i32 %176, 255
  %178 = zext nneg i32 %177 to i64
  %179 = getelementptr inbounds nuw i64, ptr %27, i64 %178
  %180 = load i64, ptr %179, align 8, !tbaa !22
  %181 = add nsw i64 %180, 1
  store i64 %181, ptr %179, align 8, !tbaa !22
  %182 = getelementptr inbounds i32, ptr %131, i64 %180
  store i32 %175, ptr %182, align 4, !tbaa !10
  %183 = add nuw nsw i64 %162, 2
  %184 = add i64 %163, 2
  %185 = icmp eq i64 %184, %160
  br i1 %185, label %186, label %161, !llvm.loop !120

186:                                              ; preds = %161
  %187 = icmp eq i64 %159, 0
  br i1 %187, label %199, label %188

188:                                              ; preds = %186
  %189 = icmp ne i64 %159, 0
  tail call void @llvm.assume(i1 %189)
  %190 = getelementptr inbounds nuw i32, ptr %130, i64 %183
  %191 = load i32, ptr %190, align 4, !tbaa !10
  %192 = lshr i32 %191, 8
  %193 = and i32 %192, 255
  %194 = zext nneg i32 %193 to i64
  %195 = getelementptr inbounds nuw i64, ptr %27, i64 %194
  %196 = load i64, ptr %195, align 8, !tbaa !22
  %197 = add nsw i64 %196, 1
  store i64 %197, ptr %195, align 8, !tbaa !22
  %198 = getelementptr inbounds i32, ptr %131, i64 %196
  store i32 %191, ptr %198, align 4, !tbaa !10
  br label %199

199:                                              ; preds = %186, %188
  %200 = load i32, ptr %26, align 4, !tbaa !10
  br label %201

201:                                              ; preds = %199, %129
  %202 = phi i32 [ %200, %199 ], [ %35, %129 ]
  %203 = phi ptr [ %131, %199 ], [ %130, %129 ]
  %204 = phi ptr [ %130, %199 ], [ %131, %129 ]
  %205 = lshr i32 %202, 16
  %206 = and i32 %205, 255
  %207 = zext nneg i32 %206 to i64
  %208 = getelementptr inbounds nuw i64, ptr %28, i64 %207
  %209 = load i64, ptr %208, align 8, !tbaa !22
  %210 = icmp eq i64 %209, %8
  br i1 %210, label %274, label %211

211:                                              ; preds = %201, %211
  %212 = phi i64 [ %229, %211 ], [ 0, %201 ]
  %213 = phi i64 [ %228, %211 ], [ 0, %201 ]
  %214 = getelementptr inbounds nuw i64, ptr %28, i64 %212
  %215 = load i64, ptr %214, align 16, !tbaa !22
  store i64 %213, ptr %214, align 16, !tbaa !22
  %216 = add nsw i64 %215, %213
  %217 = getelementptr inbounds nuw i64, ptr %28, i64 %212
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 8
  %219 = load i64, ptr %218, align 8, !tbaa !22
  store i64 %216, ptr %218, align 8, !tbaa !22
  %220 = add nsw i64 %219, %216
  %221 = getelementptr inbounds nuw i64, ptr %28, i64 %212
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 16
  %223 = load i64, ptr %222, align 16, !tbaa !22
  store i64 %220, ptr %222, align 16, !tbaa !22
  %224 = add nsw i64 %223, %220
  %225 = getelementptr inbounds nuw i64, ptr %28, i64 %212
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 24
  %227 = load i64, ptr %226, align 8, !tbaa !22
  store i64 %224, ptr %226, align 8, !tbaa !22
  %228 = add nsw i64 %227, %224
  %229 = add nuw nsw i64 %212, 4
  %230 = icmp eq i64 %229, 256
  br i1 %230, label %231, label %211, !llvm.loop !119

231:                                              ; preds = %211
  %232 = and i64 %8, 1
  %233 = and i64 %8, 4294967294
  br label %234

234:                                              ; preds = %234, %231
  %235 = phi i64 [ 0, %231 ], [ %256, %234 ]
  %236 = phi i64 [ 0, %231 ], [ %257, %234 ]
  %237 = getelementptr inbounds nuw i32, ptr %203, i64 %235
  %238 = load i32, ptr %237, align 4, !tbaa !10
  %239 = lshr i32 %238, 16
  %240 = and i32 %239, 255
  %241 = zext nneg i32 %240 to i64
  %242 = getelementptr inbounds nuw i64, ptr %28, i64 %241
  %243 = load i64, ptr %242, align 8, !tbaa !22
  %244 = add nsw i64 %243, 1
  store i64 %244, ptr %242, align 8, !tbaa !22
  %245 = getelementptr inbounds i32, ptr %204, i64 %243
  store i32 %238, ptr %245, align 4, !tbaa !10
  %246 = getelementptr inbounds nuw i32, ptr %203, i64 %235
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 4
  %248 = load i32, ptr %247, align 4, !tbaa !10
  %249 = lshr i32 %248, 16
  %250 = and i32 %249, 255
  %251 = zext nneg i32 %250 to i64
  %252 = getelementptr inbounds nuw i64, ptr %28, i64 %251
  %253 = load i64, ptr %252, align 8, !tbaa !22
  %254 = add nsw i64 %253, 1
  store i64 %254, ptr %252, align 8, !tbaa !22
  %255 = getelementptr inbounds i32, ptr %204, i64 %253
  store i32 %248, ptr %255, align 4, !tbaa !10
  %256 = add nuw nsw i64 %235, 2
  %257 = add i64 %236, 2
  %258 = icmp eq i64 %257, %233
  br i1 %258, label %259, label %234, !llvm.loop !120

259:                                              ; preds = %234
  %260 = icmp eq i64 %232, 0
  br i1 %260, label %272, label %261

261:                                              ; preds = %259
  %262 = icmp ne i64 %232, 0
  tail call void @llvm.assume(i1 %262)
  %263 = getelementptr inbounds nuw i32, ptr %203, i64 %256
  %264 = load i32, ptr %263, align 4, !tbaa !10
  %265 = lshr i32 %264, 16
  %266 = and i32 %265, 255
  %267 = zext nneg i32 %266 to i64
  %268 = getelementptr inbounds nuw i64, ptr %28, i64 %267
  %269 = load i64, ptr %268, align 8, !tbaa !22
  %270 = add nsw i64 %269, 1
  store i64 %270, ptr %268, align 8, !tbaa !22
  %271 = getelementptr inbounds i32, ptr %204, i64 %269
  store i32 %264, ptr %271, align 4, !tbaa !10
  br label %272

272:                                              ; preds = %259, %261
  %273 = load i32, ptr %26, align 4, !tbaa !10
  br label %274

274:                                              ; preds = %272, %201
  %275 = phi i32 [ %273, %272 ], [ %202, %201 ]
  %276 = phi ptr [ %204, %272 ], [ %203, %201 ]
  %277 = phi ptr [ %203, %272 ], [ %204, %201 ]
  %278 = lshr i32 %275, 24
  %279 = xor i32 %278, 128
  %280 = zext nneg i32 %279 to i64
  %281 = getelementptr inbounds nuw i64, ptr %29, i64 %280
  %282 = load i64, ptr %281, align 8, !tbaa !22
  %283 = icmp eq i64 %282, %8
  br i1 %283, label %345, label %284

284:                                              ; preds = %274, %284
  %285 = phi i64 [ %302, %284 ], [ 0, %274 ]
  %286 = phi i64 [ %301, %284 ], [ 0, %274 ]
  %287 = getelementptr inbounds nuw i64, ptr %29, i64 %285
  %288 = load i64, ptr %287, align 16, !tbaa !22
  store i64 %286, ptr %287, align 16, !tbaa !22
  %289 = add nsw i64 %288, %286
  %290 = getelementptr inbounds nuw i64, ptr %29, i64 %285
  %291 = getelementptr inbounds nuw i8, ptr %290, i64 8
  %292 = load i64, ptr %291, align 8, !tbaa !22
  store i64 %289, ptr %291, align 8, !tbaa !22
  %293 = add nsw i64 %292, %289
  %294 = getelementptr inbounds nuw i64, ptr %29, i64 %285
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 16
  %296 = load i64, ptr %295, align 16, !tbaa !22
  store i64 %293, ptr %295, align 16, !tbaa !22
  %297 = add nsw i64 %296, %293
  %298 = getelementptr inbounds nuw i64, ptr %29, i64 %285
  %299 = getelementptr inbounds nuw i8, ptr %298, i64 24
  %300 = load i64, ptr %299, align 8, !tbaa !22
  store i64 %297, ptr %299, align 8, !tbaa !22
  %301 = add nsw i64 %300, %297
  %302 = add nuw nsw i64 %285, 4
  %303 = icmp eq i64 %302, 256
  br i1 %303, label %304, label %284, !llvm.loop !119

304:                                              ; preds = %284
  %305 = and i64 %8, 1
  %306 = and i64 %8, 4294967294
  br label %307

307:                                              ; preds = %307, %304
  %308 = phi i64 [ 0, %304 ], [ %329, %307 ]
  %309 = phi i64 [ 0, %304 ], [ %330, %307 ]
  %310 = getelementptr inbounds nuw i32, ptr %276, i64 %308
  %311 = load i32, ptr %310, align 4, !tbaa !10
  %312 = lshr i32 %311, 24
  %313 = xor i32 %312, 128
  %314 = zext nneg i32 %313 to i64
  %315 = getelementptr inbounds nuw i64, ptr %29, i64 %314
  %316 = load i64, ptr %315, align 8, !tbaa !22
  %317 = add nsw i64 %316, 1
  store i64 %317, ptr %315, align 8, !tbaa !22
  %318 = getelementptr inbounds i32, ptr %277, i64 %316
  store i32 %311, ptr %318, align 4, !tbaa !10
  %319 = getelementptr inbounds nuw i32, ptr %276, i64 %308
  %320 = getelementptr inbounds nuw i8, ptr %319, i64 4
  %321 = load i32, ptr %320, align 4, !tbaa !10
  %322 = lshr i32 %321, 24
  %323 = xor i32 %322, 128
  %324 = zext nneg i32 %323 to i64
  %325 = getelementptr inbounds nuw i64, ptr %29, i64 %324
  %326 = load i64, ptr %325, align 8, !tbaa !22
  %327 = add nsw i64 %326, 1
  store i64 %327, ptr %325, align 8, !tbaa !22
  %328 = getelementptr inbounds i32, ptr %277, i64 %326
  store i32 %321, ptr %328, align 4, !tbaa !10
  %329 = add nuw nsw i64 %308, 2
  %330 = add i64 %309, 2
  %331 = icmp eq i64 %330, %306
  br i1 %331, label %332, label %307, !llvm.loop !120

332:                                              ; preds = %307
  %333 = icmp eq i64 %305, 0
  br i1 %333, label %345, label %334

334:                                              ; preds = %332
  %335 = icmp ne i64 %305, 0
  tail call void @llvm.assume(i1 %335)
  %336 = getelementptr inbounds nuw i32, ptr %276, i64 %329
  %337 = load i32, ptr %336, align 4, !tbaa !10
  %338 = lshr i32 %337, 24
  %339 = xor i32 %338, 128
  %340 = zext nneg i32 %339 to i64
  %341 = getelementptr inbounds nuw i64, ptr %29, i64 %340
  %342 = load i64, ptr %341, align 8, !tbaa !22
  %343 = add nsw i64 %342, 1
  store i64 %343, ptr %341, align 8, !tbaa !22
  %344 = getelementptr inbounds i32, ptr %277, i64 %342
  store i32 %337, ptr %344, align 4, !tbaa !10
  br label %345

345:                                              ; preds = %334, %332, %274
  %346 = phi ptr [ %276, %274 ], [ %277, %332 ], [ %277, %334 ]
  %347 = icmp eq ptr %346, %26
  br i1 %347, label %349, label %348

348:                                              ; preds = %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 %26, ptr nonnull align 4 %346, i64 %31, i1 false)
  br label %349

349:                                              ; preds = %345, %348
  tail call void @free(ptr noundef nonnull %32)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  br label %452

350:                                              ; preds = %17
  %351 = load ptr, ptr %13, align 8, !tbaa !110
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(2048) %4, i8 0, i64 2048, i1 false)
  %352 = and i64 %8, 3
  %353 = icmp ult i32 %7, 4
  br i1 %353, label %391, label %354

354:                                              ; preds = %350
  %355 = and i64 %8, 4294967292
  br label %356

356:                                              ; preds = %356, %354
  %357 = phi i64 [ 0, %354 ], [ %386, %356 ]
  %358 = phi i64 [ 0, %354 ], [ %387, %356 ]
  %359 = getelementptr inbounds nuw i8, ptr %351, i64 %357
  %360 = load i8, ptr %359, align 1, !tbaa !21
  %361 = zext i8 %360 to i64
  %362 = getelementptr inbounds nuw i64, ptr %4, i64 %361
  %363 = load i64, ptr %362, align 8, !tbaa !22
  %364 = add nsw i64 %363, 1
  store i64 %364, ptr %362, align 8, !tbaa !22
  %365 = getelementptr inbounds nuw i8, ptr %351, i64 %357
  %366 = getelementptr inbounds nuw i8, ptr %365, i64 1
  %367 = load i8, ptr %366, align 1, !tbaa !21
  %368 = zext i8 %367 to i64
  %369 = getelementptr inbounds nuw i64, ptr %4, i64 %368
  %370 = load i64, ptr %369, align 8, !tbaa !22
  %371 = add nsw i64 %370, 1
  store i64 %371, ptr %369, align 8, !tbaa !22
  %372 = getelementptr inbounds nuw i8, ptr %351, i64 %357
  %373 = getelementptr inbounds nuw i8, ptr %372, i64 2
  %374 = load i8, ptr %373, align 1, !tbaa !21
  %375 = zext i8 %374 to i64
  %376 = getelementptr inbounds nuw i64, ptr %4, i64 %375
  %377 = load i64, ptr %376, align 8, !tbaa !22
  %378 = add nsw i64 %377, 1
  store i64 %378, ptr %376, align 8, !tbaa !22
  %379 = getelementptr inbounds nuw i8, ptr %351, i64 %357
  %380 = getelementptr inbounds nuw i8, ptr %379, i64 3
  %381 = load i8, ptr %380, align 1, !tbaa !21
  %382 = zext i8 %381 to i64
  %383 = getelementptr inbounds nuw i64, ptr %4, i64 %382
  %384 = load i64, ptr %383, align 8, !tbaa !22
  %385 = add nsw i64 %384, 1
  store i64 %385, ptr %383, align 8, !tbaa !22
  %386 = add nuw nsw i64 %357, 4
  %387 = add i64 %358, 4
  %388 = icmp eq i64 %387, %355
  br i1 %388, label %389, label %356, !llvm.loop !121

389:                                              ; preds = %356
  %390 = icmp eq i64 %352, 0
  br i1 %390, label %406, label %391

391:                                              ; preds = %389, %350
  %392 = phi i64 [ 0, %350 ], [ %386, %389 ]
  %393 = icmp ne i64 %352, 0
  tail call void @llvm.assume(i1 %393)
  br label %394

394:                                              ; preds = %394, %391
  %395 = phi i64 [ %392, %391 ], [ %403, %394 ]
  %396 = phi i64 [ 0, %391 ], [ %404, %394 ]
  %397 = getelementptr inbounds nuw i8, ptr %351, i64 %395
  %398 = load i8, ptr %397, align 1, !tbaa !21
  %399 = zext i8 %398 to i64
  %400 = getelementptr inbounds nuw i64, ptr %4, i64 %399
  %401 = load i64, ptr %400, align 8, !tbaa !22
  %402 = add nsw i64 %401, 1
  store i64 %402, ptr %400, align 8, !tbaa !22
  %403 = add nuw nsw i64 %395, 1
  %404 = add i64 %396, 1
  %405 = icmp eq i64 %404, %352
  br i1 %405, label %406, label %394, !llvm.loop !122

406:                                              ; preds = %394, %389
  br label %407

407:                                              ; preds = %407, %406
  %408 = phi i64 [ 0, %406 ], [ %448, %407 ]
  %409 = phi ptr [ %351, %406 ], [ %449, %407 ]
  %410 = trunc i64 %408 to i8
  %411 = getelementptr inbounds nuw i64, ptr %4, i64 %408
  %412 = load i64, ptr %411, align 16, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %409, i8 %410, i64 %412, i1 false)
  %413 = or disjoint i64 %408, 1
  %414 = getelementptr inbounds i8, ptr %409, i64 %412
  %415 = trunc i64 %413 to i8
  %416 = getelementptr inbounds nuw i64, ptr %4, i64 %413
  %417 = load i64, ptr %416, align 8, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %414, i8 %415, i64 %417, i1 false)
  %418 = or disjoint i64 %408, 2
  %419 = getelementptr inbounds i8, ptr %414, i64 %417
  %420 = trunc i64 %418 to i8
  %421 = getelementptr inbounds nuw i64, ptr %4, i64 %418
  %422 = load i64, ptr %421, align 16, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %419, i8 %420, i64 %422, i1 false)
  %423 = or disjoint i64 %408, 3
  %424 = getelementptr inbounds i8, ptr %419, i64 %422
  %425 = trunc i64 %423 to i8
  %426 = getelementptr inbounds nuw i64, ptr %4, i64 %423
  %427 = load i64, ptr %426, align 8, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %424, i8 %425, i64 %427, i1 false)
  %428 = or disjoint i64 %408, 4
  %429 = getelementptr inbounds i8, ptr %424, i64 %427
  %430 = trunc i64 %428 to i8
  %431 = getelementptr inbounds nuw i64, ptr %4, i64 %428
  %432 = load i64, ptr %431, align 16, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %429, i8 %430, i64 %432, i1 false)
  %433 = or disjoint i64 %408, 5
  %434 = getelementptr inbounds i8, ptr %429, i64 %432
  %435 = trunc i64 %433 to i8
  %436 = getelementptr inbounds nuw i64, ptr %4, i64 %433
  %437 = load i64, ptr %436, align 8, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %434, i8 %435, i64 %437, i1 false)
  %438 = or disjoint i64 %408, 6
  %439 = getelementptr inbounds i8, ptr %434, i64 %437
  %440 = trunc i64 %438 to i8
  %441 = getelementptr inbounds nuw i64, ptr %4, i64 %438
  %442 = load i64, ptr %441, align 16, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %439, i8 %440, i64 %442, i1 false)
  %443 = or disjoint i64 %408, 7
  %444 = getelementptr inbounds i8, ptr %439, i64 %442
  %445 = trunc i64 %443 to i8
  %446 = getelementptr inbounds nuw i64, ptr %4, i64 %443
  %447 = load i64, ptr %446, align 8, !tbaa !22
  tail call void @llvm.memset.p0.i64(ptr align 1 %444, i8 %445, i64 %447, i1 false)
  %448 = add nuw nsw i64 %408, 8
  %449 = getelementptr inbounds i8, ptr %444, i64 %447
  %450 = icmp eq i64 %448, 256
  br i1 %450, label %451, label %407, !llvm.loop !123

451:                                              ; preds = %407
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br label %452

452:                                              ; preds = %451, %349
  br i1 %10, label %1519, label %453

453:                                              ; preds = %452
  %454 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %455 = load i32, ptr %454, align 8, !tbaa !112
  %456 = icmp ugt i32 %455, 1
  br i1 %456, label %457, label %1519

457:                                              ; preds = %453
  %458 = zext i32 %455 to i64
  %459 = add nsw i64 %458, -1
  %460 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %461

461:                                              ; preds = %521, %457
  %462 = phi i64 [ %459, %457 ], [ %523, %521 ]
  %463 = phi i64 [ 0, %457 ], [ %522, %521 ]
  %464 = load i32, ptr %460, align 8, !tbaa !108
  %465 = icmp ult i32 %464, 2
  br i1 %465, label %474, label %466

466:                                              ; preds = %461
  %467 = icmp eq i32 %464, 2
  %468 = load ptr, ptr %13, align 8, !tbaa !110
  br i1 %467, label %469, label %480

469:                                              ; preds = %466
  %470 = getelementptr inbounds nuw i32, ptr %468, i64 %463
  %471 = load i32, ptr %470, align 4, !tbaa !10
  %472 = getelementptr inbounds i32, ptr %468, i64 %462
  %473 = load i32, ptr %472, align 4, !tbaa !10
  store i32 %473, ptr %470, align 4, !tbaa !10
  br label %508

474:                                              ; preds = %461
  %475 = load ptr, ptr %13, align 8, !tbaa !110
  %476 = getelementptr inbounds nuw i64, ptr %475, i64 %463
  %477 = load i64, ptr %476, align 8, !tbaa !22
  %478 = getelementptr inbounds i64, ptr %475, i64 %462
  %479 = load i64, ptr %478, align 8, !tbaa !22
  store i64 %479, ptr %476, align 8, !tbaa !22
  br label %500

480:                                              ; preds = %466
  %481 = getelementptr inbounds nuw i8, ptr %468, i64 %463
  %482 = load i8, ptr %481, align 1, !tbaa !21
  %483 = icmp eq i32 %464, 3
  %484 = zext i8 %482 to i64
  %485 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %484
  %486 = ptrtoint ptr %485 to i64
  %487 = select i1 %483, i64 %484, i64 %486
  %488 = getelementptr inbounds i8, ptr %468, i64 %462
  %489 = load i8, ptr %488, align 1, !tbaa !21
  br i1 %483, label %494, label %490

490:                                              ; preds = %480
  %491 = zext i8 %489 to i64
  %492 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %491
  %493 = load i8, ptr %492, align 2, !tbaa !21
  br label %494

494:                                              ; preds = %490, %480
  %495 = phi i8 [ %493, %490 ], [ %489, %480 ]
  store i8 %495, ptr %481, align 1, !tbaa !21
  %496 = load i32, ptr %460, align 8, !tbaa !108
  %497 = icmp ult i32 %496, 2
  br i1 %497, label %498, label %504

498:                                              ; preds = %494
  %499 = load ptr, ptr %13, align 8, !tbaa !110
  br label %500

500:                                              ; preds = %498, %474
  %501 = phi ptr [ %475, %474 ], [ %499, %498 ]
  %502 = phi i64 [ %477, %474 ], [ %487, %498 ]
  %503 = getelementptr inbounds i64, ptr %501, i64 %462
  store i64 %502, ptr %503, align 8, !tbaa !22
  br label %521

504:                                              ; preds = %494
  switch i32 %496, label %514 [
    i32 2, label %505
    i32 3, label %512
  ]

505:                                              ; preds = %504
  %506 = load ptr, ptr %13, align 8, !tbaa !110
  %507 = trunc i64 %487 to i32
  br label %508

508:                                              ; preds = %505, %469
  %509 = phi ptr [ %468, %469 ], [ %506, %505 ]
  %510 = phi i32 [ %471, %469 ], [ %507, %505 ]
  %511 = getelementptr inbounds i32, ptr %509, i64 %462
  store i32 %510, ptr %511, align 4, !tbaa !10
  br label %521

512:                                              ; preds = %504
  %513 = trunc i64 %487 to i8
  br label %517

514:                                              ; preds = %504
  %515 = inttoptr i64 %487 to ptr
  %516 = load i8, ptr %515, align 1, !tbaa !21
  br label %517

517:                                              ; preds = %514, %512
  %518 = phi i8 [ %513, %512 ], [ %516, %514 ]
  %519 = load ptr, ptr %13, align 8, !tbaa !110
  %520 = getelementptr inbounds i8, ptr %519, i64 %462
  store i8 %518, ptr %520, align 1, !tbaa !21
  br label %521

521:                                              ; preds = %517, %508, %500
  %522 = add nuw nsw i64 %463, 1
  %523 = add nsw i64 %462, -1
  %524 = icmp slt i64 %522, %523
  br i1 %524, label %461, label %1519, !llvm.loop !124

525:                                              ; preds = %21
  br i1 %22, label %918, label %526

526:                                              ; preds = %525
  %527 = load ptr, ptr %13, align 8, !tbaa !110
  %528 = shl nuw nsw i64 %8, 3
  %529 = tail call ptr @malloc(i64 noundef %528) #55
  %530 = icmp eq ptr %529, null
  br i1 %530, label %531, label %532

531:                                              ; preds = %526
  tail call fastcc void @out_of_memory() #52
  unreachable

532:                                              ; preds = %526
  switch i64 %12, label %815 [
    i64 2, label %538
    i64 1, label %700
  ]

533:                                              ; preds = %591, %538
  %534 = icmp samesign ult i64 %542, %8
  %535 = add nuw nsw i64 %539, 8
  br i1 %534, label %538, label %536, !llvm.loop !125

536:                                              ; preds = %533
  %537 = icmp ugt i32 %7, 8
  br i1 %537, label %596, label %1517

538:                                              ; preds = %532, %533
  %539 = phi i64 [ %535, %533 ], [ 8, %532 ]
  %540 = phi i64 [ %542, %533 ], [ 0, %532 ]
  %541 = tail call i64 @llvm.umin.i64(i64 %539, i64 %8)
  %542 = add nuw nsw i64 %540, 8
  %543 = tail call i64 @llvm.umin.i64(i64 %542, i64 range(i64 2, -9223372036854775808) %8)
  %544 = or disjoint i64 %540, 1
  %545 = icmp samesign ult i64 %544, %543
  br i1 %545, label %546, label %533

546:                                              ; preds = %538, %591
  %547 = phi i64 [ %594, %591 ], [ %544, %538 ]
  %548 = getelementptr inbounds nuw i64, ptr %527, i64 %547
  %549 = load i64, ptr %548, align 8, !tbaa !22
  %550 = icmp samesign ugt i64 %547, %540
  br i1 %550, label %551, label %591

551:                                              ; preds = %546
  %552 = inttoptr i64 %549 to ptr
  %553 = getelementptr inbounds nuw i8, ptr %552, i64 1
  %554 = getelementptr inbounds nuw i8, ptr %552, i64 2
  br label %555

555:                                              ; preds = %551, %588
  %556 = phi i64 [ %547, %551 ], [ %589, %588 ]
  %557 = getelementptr i64, ptr %527, i64 %556
  %558 = getelementptr i8, ptr %557, i64 -8
  %559 = load i64, ptr %558, align 8, !tbaa !22
  %560 = inttoptr i64 %559 to ptr
  %561 = icmp eq i64 %559, %549
  br i1 %561, label %584, label %562

562:                                              ; preds = %555
  %563 = load i8, ptr %560, align 1, !tbaa !21
  %564 = zext i8 %563 to i32
  %565 = load i8, ptr %552, align 1, !tbaa !21
  %566 = zext i8 %565 to i32
  %567 = sub nsw i32 %564, %566
  %568 = icmp ne i32 %567, 0
  %569 = icmp eq i8 %565, 0
  %570 = or i1 %569, %568
  br i1 %570, label %584, label %571

571:                                              ; preds = %562
  %572 = getelementptr inbounds nuw i8, ptr %560, i64 1
  %573 = load i8, ptr %572, align 1, !tbaa !21
  %574 = zext i8 %573 to i32
  %575 = load i8, ptr %553, align 1, !tbaa !21
  %576 = zext i8 %575 to i32
  %577 = sub nsw i32 %574, %576
  %578 = icmp ne i32 %577, 0
  %579 = icmp eq i8 %575, 0
  %580 = or i1 %579, %578
  br i1 %580, label %584, label %581

581:                                              ; preds = %571
  %582 = getelementptr inbounds nuw i8, ptr %560, i64 2
  %583 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %582, ptr noundef nonnull readonly %554)
  br label %584

584:                                              ; preds = %555, %562, %571, %581
  %585 = phi i32 [ %583, %581 ], [ %577, %571 ], [ 0, %555 ], [ %567, %562 ]
  %586 = mul nsw i32 %585, %11
  %587 = icmp sgt i32 %586, 0
  br i1 %587, label %588, label %591

588:                                              ; preds = %584
  store i64 %559, ptr %557, align 8, !tbaa !22
  %589 = add nsw i64 %556, -1
  %590 = icmp sgt i64 %589, %540
  br i1 %590, label %555, label %591, !llvm.loop !126

591:                                              ; preds = %588, %584, %546
  %592 = phi i64 [ %547, %546 ], [ %556, %584 ], [ %589, %588 ]
  %593 = getelementptr inbounds i64, ptr %527, i64 %592
  store i64 %549, ptr %593, align 8, !tbaa !22
  %594 = add nuw nsw i64 %547, 1
  %595 = icmp eq i64 %594, %541
  br i1 %595, label %533, label %546, !llvm.loop !127

596:                                              ; preds = %536, %601
  %597 = phi ptr [ %598, %601 ], [ %527, %536 ]
  %598 = phi ptr [ %597, %601 ], [ %529, %536 ]
  %599 = phi i64 [ %600, %601 ], [ 8, %536 ]
  %600 = shl i64 %599, 1
  br label %603

601:                                              ; preds = %691
  %602 = icmp samesign ult i64 %600, %8
  br i1 %602, label %596, label %914, !llvm.loop !128

603:                                              ; preds = %596, %691
  %604 = phi i64 [ %599, %596 ], [ %694, %691 ]
  %605 = phi i64 [ 0, %596 ], [ %692, %691 ]
  %606 = tail call i64 @llvm.smin.i64(i64 %604, i64 %8)
  %607 = add i64 %599, %606
  %608 = tail call i64 @llvm.smin.i64(i64 %607, i64 %8)
  %609 = add nsw i64 %599, %605
  %610 = tail call i64 @llvm.smin.i64(i64 %609, i64 %8)
  %611 = add nsw i64 %610, %599
  %612 = tail call i64 @llvm.smin.i64(i64 %611, i64 range(i64 2, -9223372036854775808) %8)
  %613 = icmp slt i64 %605, %610
  %614 = icmp slt i64 %609, %612
  %615 = select i1 %613, i1 %614, i1 false
  br i1 %615, label %630, label %616

616:                                              ; preds = %665, %603
  %617 = phi i64 [ %605, %603 ], [ %670, %665 ]
  %618 = phi i64 [ %610, %603 ], [ %673, %665 ]
  %619 = phi i64 [ %605, %603 ], [ %676, %665 ]
  %620 = icmp slt i64 %617, %610
  br i1 %620, label %621, label %681

621:                                              ; preds = %616
  %622 = shl i64 %619, 3
  %623 = getelementptr i8, ptr %598, i64 %622
  %624 = shl i64 %617, 3
  %625 = getelementptr i8, ptr %597, i64 %624
  %626 = sub i64 %610, %617
  %627 = shl i64 %626, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %623, ptr align 8 %625, i64 %627, i1 false), !tbaa !22
  %628 = add i64 %619, %606
  %629 = sub i64 %628, %617
  br label %681

630:                                              ; preds = %603, %665
  %631 = phi i64 [ %676, %665 ], [ %605, %603 ]
  %632 = phi i64 [ %673, %665 ], [ %610, %603 ]
  %633 = phi i64 [ %670, %665 ], [ %605, %603 ]
  %634 = getelementptr inbounds i64, ptr %597, i64 %633
  %635 = load i64, ptr %634, align 8, !tbaa !22
  %636 = getelementptr inbounds i64, ptr %597, i64 %632
  %637 = load i64, ptr %636, align 8, !tbaa !22
  %638 = inttoptr i64 %635 to ptr
  %639 = inttoptr i64 %637 to ptr
  %640 = icmp eq i64 %635, %637
  br i1 %640, label %665, label %641

641:                                              ; preds = %630
  %642 = load i8, ptr %638, align 1, !tbaa !21
  %643 = zext i8 %642 to i32
  %644 = load i8, ptr %639, align 1, !tbaa !21
  %645 = zext i8 %644 to i32
  %646 = sub nsw i32 %643, %645
  %647 = icmp ne i32 %646, 0
  %648 = icmp eq i8 %644, 0
  %649 = or i1 %648, %647
  br i1 %649, label %665, label %650

650:                                              ; preds = %641
  %651 = getelementptr inbounds nuw i8, ptr %638, i64 1
  %652 = load i8, ptr %651, align 1, !tbaa !21
  %653 = zext i8 %652 to i32
  %654 = getelementptr inbounds nuw i8, ptr %639, i64 1
  %655 = load i8, ptr %654, align 1, !tbaa !21
  %656 = zext i8 %655 to i32
  %657 = sub nsw i32 %653, %656
  %658 = icmp ne i32 %657, 0
  %659 = icmp eq i8 %655, 0
  %660 = or i1 %659, %658
  br i1 %660, label %665, label %661

661:                                              ; preds = %650
  %662 = getelementptr inbounds nuw i8, ptr %638, i64 2
  %663 = getelementptr inbounds nuw i8, ptr %639, i64 2
  %664 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %662, ptr noundef nonnull readonly %663)
  br label %665

665:                                              ; preds = %630, %641, %650, %661
  %666 = phi i32 [ %664, %661 ], [ %657, %650 ], [ 0, %630 ], [ %646, %641 ]
  %667 = mul nsw i32 %666, %11
  %668 = icmp slt i32 %667, 1
  %669 = zext i1 %668 to i64
  %670 = add nsw i64 %633, %669
  %671 = xor i1 %668, true
  %672 = zext i1 %671 to i64
  %673 = add nsw i64 %632, %672
  %674 = select i1 %668, ptr %634, ptr %636
  %675 = load i64, ptr %674, align 8, !tbaa !22
  %676 = add nsw i64 %631, 1
  %677 = getelementptr inbounds i64, ptr %598, i64 %631
  store i64 %675, ptr %677, align 8, !tbaa !22
  %678 = icmp slt i64 %670, %610
  %679 = icmp slt i64 %673, %612
  %680 = select i1 %678, i1 %679, i1 false
  br i1 %680, label %630, label %616, !llvm.loop !129

681:                                              ; preds = %621, %616
  %682 = phi i64 [ %619, %616 ], [ %629, %621 ]
  %683 = icmp slt i64 %618, %612
  br i1 %683, label %684, label %691

684:                                              ; preds = %681
  %685 = shl i64 %682, 3
  %686 = getelementptr i8, ptr %598, i64 %685
  %687 = shl i64 %618, 3
  %688 = getelementptr i8, ptr %597, i64 %687
  %689 = sub i64 %608, %618
  %690 = shl i64 %689, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %686, ptr align 8 %688, i64 %690, i1 false), !tbaa !22
  br label %691

691:                                              ; preds = %684, %681
  %692 = add nsw i64 %605, %600
  %693 = icmp samesign ult i64 %692, %8
  %694 = add i64 %604, %600
  br i1 %693, label %603, label %601, !llvm.loop !130

695:                                              ; preds = %731, %700
  %696 = icmp samesign ult i64 %704, %8
  %697 = add nuw nsw i64 %701, 8
  br i1 %696, label %700, label %698, !llvm.loop !125

698:                                              ; preds = %695
  %699 = icmp ugt i32 %7, 8
  br i1 %699, label %736, label %1517

700:                                              ; preds = %532, %695
  %701 = phi i64 [ %697, %695 ], [ 8, %532 ]
  %702 = phi i64 [ %704, %695 ], [ 0, %532 ]
  %703 = tail call i64 @llvm.umin.i64(i64 %701, i64 %8)
  %704 = add nuw nsw i64 %702, 8
  %705 = tail call i64 @llvm.umin.i64(i64 %704, i64 range(i64 2, -9223372036854775808) %8)
  %706 = or disjoint i64 %702, 1
  %707 = icmp samesign ult i64 %706, %705
  br i1 %707, label %708, label %695

708:                                              ; preds = %700, %731
  %709 = phi i64 [ %734, %731 ], [ %706, %700 ]
  %710 = getelementptr inbounds nuw i64, ptr %527, i64 %709
  %711 = load i64, ptr %710, align 8, !tbaa !22
  %712 = icmp samesign ugt i64 %709, %702
  br i1 %712, label %713, label %731

713:                                              ; preds = %708
  %714 = bitcast i64 %711 to double
  br label %715

715:                                              ; preds = %713, %728
  %716 = phi i64 [ %709, %713 ], [ %729, %728 ]
  %717 = getelementptr i64, ptr %527, i64 %716
  %718 = getelementptr i8, ptr %717, i64 -8
  %719 = load i64, ptr %718, align 8, !tbaa !22
  %720 = bitcast i64 %719 to double
  %721 = fcmp ogt double %720, %714
  %722 = zext i1 %721 to i32
  %723 = fcmp olt double %720, %714
  %724 = sext i1 %723 to i32
  %725 = add nsw i32 %724, %722
  %726 = mul nsw i32 %725, %11
  %727 = icmp sgt i32 %726, 0
  br i1 %727, label %728, label %731

728:                                              ; preds = %715
  store i64 %719, ptr %717, align 8, !tbaa !22
  %729 = add nsw i64 %716, -1
  %730 = icmp sgt i64 %729, %702
  br i1 %730, label %715, label %731, !llvm.loop !126

731:                                              ; preds = %728, %715, %708
  %732 = phi i64 [ %709, %708 ], [ %716, %715 ], [ %729, %728 ]
  %733 = getelementptr inbounds i64, ptr %527, i64 %732
  store i64 %711, ptr %733, align 8, !tbaa !22
  %734 = add nuw nsw i64 %709, 1
  %735 = icmp eq i64 %734, %703
  br i1 %735, label %695, label %708, !llvm.loop !127

736:                                              ; preds = %698, %741
  %737 = phi ptr [ %738, %741 ], [ %527, %698 ]
  %738 = phi ptr [ %737, %741 ], [ %529, %698 ]
  %739 = phi i64 [ %740, %741 ], [ 8, %698 ]
  %740 = shl i64 %739, 1
  br label %743

741:                                              ; preds = %806
  %742 = icmp samesign ult i64 %740, %8
  br i1 %742, label %736, label %914, !llvm.loop !128

743:                                              ; preds = %736, %806
  %744 = phi i64 [ %739, %736 ], [ %809, %806 ]
  %745 = phi i64 [ 0, %736 ], [ %807, %806 ]
  %746 = tail call i64 @llvm.smin.i64(i64 %744, i64 %8)
  %747 = add i64 %739, %746
  %748 = tail call i64 @llvm.smin.i64(i64 %747, i64 %8)
  %749 = add nsw i64 %739, %745
  %750 = tail call i64 @llvm.smin.i64(i64 %749, i64 %8)
  %751 = add nsw i64 %750, %739
  %752 = tail call i64 @llvm.smin.i64(i64 %751, i64 range(i64 2, -9223372036854775808) %8)
  %753 = icmp slt i64 %745, %750
  %754 = icmp slt i64 %749, %752
  %755 = select i1 %753, i1 %754, i1 false
  br i1 %755, label %770, label %756

756:                                              ; preds = %770, %743
  %757 = phi i64 [ %745, %743 ], [ %786, %770 ]
  %758 = phi i64 [ %750, %743 ], [ %789, %770 ]
  %759 = phi i64 [ %745, %743 ], [ %791, %770 ]
  %760 = icmp slt i64 %757, %750
  br i1 %760, label %761, label %796

761:                                              ; preds = %756
  %762 = shl i64 %759, 3
  %763 = getelementptr i8, ptr %738, i64 %762
  %764 = shl i64 %757, 3
  %765 = getelementptr i8, ptr %737, i64 %764
  %766 = sub i64 %750, %757
  %767 = shl i64 %766, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %763, ptr align 8 %765, i64 %767, i1 false), !tbaa !22
  %768 = add i64 %759, %746
  %769 = sub i64 %768, %757
  br label %796

770:                                              ; preds = %743, %770
  %771 = phi i64 [ %791, %770 ], [ %745, %743 ]
  %772 = phi i64 [ %789, %770 ], [ %750, %743 ]
  %773 = phi i64 [ %786, %770 ], [ %745, %743 ]
  %774 = getelementptr inbounds i64, ptr %737, i64 %773
  %775 = load double, ptr %774, align 8
  %776 = getelementptr inbounds i64, ptr %737, i64 %772
  %777 = load double, ptr %776, align 8
  %778 = fcmp ogt double %775, %777
  %779 = zext i1 %778 to i32
  %780 = fcmp olt double %775, %777
  %781 = sext i1 %780 to i32
  %782 = add nsw i32 %781, %779
  %783 = mul nsw i32 %782, %11
  %784 = icmp slt i32 %783, 1
  %785 = zext i1 %784 to i64
  %786 = add nsw i64 %773, %785
  %787 = xor i1 %784, true
  %788 = zext i1 %787 to i64
  %789 = add nsw i64 %772, %788
  %790 = select i1 %784, double %775, double %777
  %791 = add nsw i64 %771, 1
  %792 = getelementptr inbounds i64, ptr %738, i64 %771
  store double %790, ptr %792, align 8, !tbaa !22
  %793 = icmp slt i64 %786, %750
  %794 = icmp slt i64 %789, %752
  %795 = select i1 %793, i1 %794, i1 false
  br i1 %795, label %770, label %756, !llvm.loop !129

796:                                              ; preds = %761, %756
  %797 = phi i64 [ %759, %756 ], [ %769, %761 ]
  %798 = icmp slt i64 %758, %752
  br i1 %798, label %799, label %806

799:                                              ; preds = %796
  %800 = shl i64 %797, 3
  %801 = getelementptr i8, ptr %738, i64 %800
  %802 = shl i64 %758, 3
  %803 = getelementptr i8, ptr %737, i64 %802
  %804 = sub i64 %748, %758
  %805 = shl i64 %804, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %801, ptr align 8 %803, i64 %805, i1 false), !tbaa !22
  br label %806

806:                                              ; preds = %799, %796
  %807 = add nsw i64 %745, %740
  %808 = icmp samesign ult i64 %807, %8
  %809 = add i64 %744, %740
  br i1 %808, label %743, label %741, !llvm.loop !130

810:                                              ; preds = %839, %815
  %811 = icmp samesign ult i64 %819, %8
  %812 = add nuw nsw i64 %816, 8
  br i1 %811, label %815, label %813, !llvm.loop !125

813:                                              ; preds = %810
  %814 = icmp ugt i32 %7, 8
  br i1 %814, label %844, label %1517

815:                                              ; preds = %532, %810
  %816 = phi i64 [ %812, %810 ], [ 8, %532 ]
  %817 = phi i64 [ %819, %810 ], [ 0, %532 ]
  %818 = tail call i64 @llvm.umin.i64(i64 %816, i64 %8)
  %819 = add nuw nsw i64 %817, 8
  %820 = tail call i64 @llvm.umin.i64(i64 %819, i64 range(i64 2, -9223372036854775808) %8)
  %821 = or disjoint i64 %817, 1
  %822 = icmp samesign ult i64 %821, %820
  br i1 %822, label %823, label %810

823:                                              ; preds = %815, %839
  %824 = phi i64 [ %842, %839 ], [ %821, %815 ]
  %825 = getelementptr inbounds nuw i64, ptr %527, i64 %824
  %826 = load i64, ptr %825, align 8, !tbaa !22
  %827 = icmp samesign ugt i64 %824, %817
  br i1 %827, label %828, label %839

828:                                              ; preds = %823, %836
  %829 = phi i64 [ %837, %836 ], [ %824, %823 ]
  %830 = getelementptr i64, ptr %527, i64 %829
  %831 = getelementptr i8, ptr %830, i64 -8
  %832 = load i64, ptr %831, align 8, !tbaa !22
  %833 = tail call i32 @llvm.scmp.i32.i64(i64 %832, i64 %826)
  %834 = mul nsw i32 %833, %11
  %835 = icmp sgt i32 %834, 0
  br i1 %835, label %836, label %839

836:                                              ; preds = %828
  store i64 %832, ptr %830, align 8, !tbaa !22
  %837 = add nsw i64 %829, -1
  %838 = icmp sgt i64 %837, %817
  br i1 %838, label %828, label %839, !llvm.loop !126

839:                                              ; preds = %836, %828, %823
  %840 = phi i64 [ %824, %823 ], [ %829, %828 ], [ %837, %836 ]
  %841 = getelementptr inbounds i64, ptr %527, i64 %840
  store i64 %826, ptr %841, align 8, !tbaa !22
  %842 = add nuw nsw i64 %824, 1
  %843 = icmp eq i64 %842, %818
  br i1 %843, label %810, label %823, !llvm.loop !127

844:                                              ; preds = %813, %849
  %845 = phi ptr [ %846, %849 ], [ %527, %813 ]
  %846 = phi ptr [ %845, %849 ], [ %529, %813 ]
  %847 = phi i64 [ %848, %849 ], [ 8, %813 ]
  %848 = shl i64 %847, 1
  br label %851

849:                                              ; preds = %910
  %850 = icmp samesign ult i64 %848, %8
  br i1 %850, label %844, label %914, !llvm.loop !128

851:                                              ; preds = %844, %910
  %852 = phi i64 [ %847, %844 ], [ %913, %910 ]
  %853 = phi i64 [ 0, %844 ], [ %911, %910 ]
  %854 = tail call i64 @llvm.smin.i64(i64 %852, i64 %8)
  %855 = add i64 %847, %854
  %856 = tail call i64 @llvm.smin.i64(i64 %855, i64 %8)
  %857 = add nsw i64 %847, %853
  %858 = tail call i64 @llvm.smin.i64(i64 %857, i64 %8)
  %859 = add nsw i64 %858, %847
  %860 = tail call i64 @llvm.smin.i64(i64 %859, i64 range(i64 2, -9223372036854775808) %8)
  %861 = icmp slt i64 %853, %858
  %862 = icmp slt i64 %857, %860
  %863 = select i1 %861, i1 %862, i1 false
  br i1 %863, label %878, label %864

864:                                              ; preds = %878, %851
  %865 = phi i64 [ %853, %851 ], [ %890, %878 ]
  %866 = phi i64 [ %858, %851 ], [ %893, %878 ]
  %867 = phi i64 [ %853, %851 ], [ %895, %878 ]
  %868 = icmp slt i64 %865, %858
  br i1 %868, label %869, label %900

869:                                              ; preds = %864
  %870 = shl i64 %867, 3
  %871 = getelementptr i8, ptr %846, i64 %870
  %872 = shl i64 %865, 3
  %873 = getelementptr i8, ptr %845, i64 %872
  %874 = sub i64 %858, %865
  %875 = shl i64 %874, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %871, ptr align 8 %873, i64 %875, i1 false), !tbaa !22
  %876 = add i64 %867, %854
  %877 = sub i64 %876, %865
  br label %900

878:                                              ; preds = %851, %878
  %879 = phi i64 [ %895, %878 ], [ %853, %851 ]
  %880 = phi i64 [ %893, %878 ], [ %858, %851 ]
  %881 = phi i64 [ %890, %878 ], [ %853, %851 ]
  %882 = getelementptr inbounds i64, ptr %845, i64 %881
  %883 = load i64, ptr %882, align 8, !tbaa !22
  %884 = getelementptr inbounds i64, ptr %845, i64 %880
  %885 = load i64, ptr %884, align 8, !tbaa !22
  %886 = tail call i32 @llvm.scmp.i32.i64(i64 %883, i64 %885)
  %887 = mul nsw i32 %886, %11
  %888 = icmp slt i32 %887, 1
  %889 = zext i1 %888 to i64
  %890 = add nsw i64 %881, %889
  %891 = xor i1 %888, true
  %892 = zext i1 %891 to i64
  %893 = add nsw i64 %880, %892
  %894 = select i1 %888, i64 %883, i64 %885
  %895 = add nsw i64 %879, 1
  %896 = getelementptr inbounds i64, ptr %846, i64 %879
  store i64 %894, ptr %896, align 8, !tbaa !22
  %897 = icmp slt i64 %890, %858
  %898 = icmp slt i64 %893, %860
  %899 = select i1 %897, i1 %898, i1 false
  br i1 %899, label %878, label %864, !llvm.loop !129

900:                                              ; preds = %869, %864
  %901 = phi i64 [ %867, %864 ], [ %877, %869 ]
  %902 = icmp slt i64 %866, %860
  br i1 %902, label %903, label %910

903:                                              ; preds = %900
  %904 = shl i64 %901, 3
  %905 = getelementptr i8, ptr %846, i64 %904
  %906 = shl i64 %866, 3
  %907 = getelementptr i8, ptr %845, i64 %906
  %908 = sub i64 %856, %866
  %909 = shl i64 %908, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %905, ptr align 8 %907, i64 %909, i1 false), !tbaa !22
  br label %910

910:                                              ; preds = %903, %900
  %911 = add nsw i64 %853, %848
  %912 = icmp samesign ult i64 %911, %8
  %913 = add i64 %852, %848
  br i1 %912, label %851, label %849, !llvm.loop !130

914:                                              ; preds = %741, %601, %849
  %915 = phi ptr [ %846, %849 ], [ %598, %601 ], [ %738, %741 ]
  %916 = icmp eq ptr %915, %527
  br i1 %916, label %1517, label %917

917:                                              ; preds = %914
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %527, ptr align 8 %915, i64 %528, i1 false)
  br label %1517

918:                                              ; preds = %15, %525
  %919 = shl nuw nsw i64 %8, 5
  %920 = tail call ptr @malloc(i64 noundef %919) #55
  %921 = icmp eq ptr %920, null
  br i1 %921, label %935, label %922

922:                                              ; preds = %918
  %923 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %924 = load i32, ptr %923, align 8, !tbaa !108
  %925 = icmp ult i32 %924, 2
  %926 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %927 = load i32, ptr %926, align 8, !tbaa !108
  %928 = icmp ult i32 %927, 2
  %929 = icmp eq i32 %924, 2
  %930 = icmp eq i32 %924, 3
  %931 = icmp eq i32 %927, 2
  %932 = icmp eq i32 %927, 3
  %933 = load ptr, ptr %1, align 8, !tbaa !110
  %934 = load ptr, ptr %0, align 8, !tbaa !110
  br label %937

935:                                              ; preds = %918
  tail call fastcc void @out_of_memory() #52
  unreachable

936:                                              ; preds = %972
  switch i64 %12, label %1346 [
    i64 2, label %984
    i64 1, label %1189
  ]

937:                                              ; preds = %922, %972
  %938 = phi i64 [ 0, %922 ], [ %975, %972 ]
  %939 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %938
  br i1 %925, label %940, label %943

940:                                              ; preds = %937
  %941 = getelementptr inbounds nuw i64, ptr %933, i64 %938
  %942 = load i64, ptr %941, align 8, !tbaa !22
  br label %955

943:                                              ; preds = %937
  br i1 %929, label %944, label %948

944:                                              ; preds = %943
  %945 = getelementptr inbounds nuw i32, ptr %933, i64 %938
  %946 = load i32, ptr %945, align 4, !tbaa !10
  %947 = sext i32 %946 to i64
  br label %955

948:                                              ; preds = %943
  %949 = getelementptr inbounds nuw i8, ptr %933, i64 %938
  %950 = load i8, ptr %949, align 1, !tbaa !21
  %951 = zext i8 %950 to i64
  %952 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %951
  %953 = ptrtoint ptr %952 to i64
  %954 = select i1 %930, i64 %951, i64 %953
  br label %955

955:                                              ; preds = %940, %944, %948
  %956 = phi i64 [ %942, %940 ], [ %947, %944 ], [ %954, %948 ]
  br i1 %928, label %957, label %960

957:                                              ; preds = %955
  %958 = getelementptr inbounds nuw i64, ptr %934, i64 %938
  %959 = load i64, ptr %958, align 8, !tbaa !22
  br label %972

960:                                              ; preds = %955
  br i1 %931, label %961, label %965

961:                                              ; preds = %960
  %962 = getelementptr inbounds nuw i32, ptr %934, i64 %938
  %963 = load i32, ptr %962, align 4, !tbaa !10
  %964 = sext i32 %963 to i64
  br label %972

965:                                              ; preds = %960
  %966 = getelementptr inbounds nuw i8, ptr %934, i64 %938
  %967 = load i8, ptr %966, align 1, !tbaa !21
  %968 = zext i8 %967 to i64
  %969 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %968
  %970 = ptrtoint ptr %969 to i64
  %971 = select i1 %932, i64 %968, i64 %970
  br label %972

972:                                              ; preds = %957, %961, %965
  %973 = phi i64 [ %959, %957 ], [ %964, %961 ], [ %971, %965 ]
  store i64 %956, ptr %939, align 8, !tbaa !22
  %974 = getelementptr inbounds nuw i8, ptr %939, i64 8
  store i64 %973, ptr %974, align 8, !tbaa !22
  %975 = add nuw nsw i64 %938, 1
  %976 = icmp eq i64 %975, %8
  br i1 %976, label %936, label %937, !llvm.loop !131

977:                                              ; preds = %1038, %984
  %978 = icmp samesign ult i64 %988, %8
  %979 = add nuw nsw i64 %985, 8
  br i1 %978, label %984, label %980, !llvm.loop !132

980:                                              ; preds = %977
  %981 = icmp ugt i32 %7, 8
  br i1 %981, label %982, label %1487

982:                                              ; preds = %980
  %983 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %8
  br label %1043

984:                                              ; preds = %936, %977
  %985 = phi i64 [ %979, %977 ], [ 8, %936 ]
  %986 = phi i64 [ %988, %977 ], [ 0, %936 ]
  %987 = tail call i64 @llvm.umin.i64(i64 %985, i64 %8)
  %988 = add nuw nsw i64 %986, 8
  %989 = tail call i64 @llvm.umin.i64(i64 %988, i64 range(i64 2, -9223372036854775808) %8)
  %990 = or disjoint i64 %986, 1
  %991 = icmp samesign ult i64 %990, %989
  br i1 %991, label %992, label %977

992:                                              ; preds = %984, %1038
  %993 = phi i64 [ %1041, %1038 ], [ %990, %984 ]
  %994 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %993
  %995 = load <2 x i64>, ptr %994, align 8, !tbaa !22
  %996 = load i64, ptr %994, align 8, !tbaa !22
  %997 = icmp samesign ugt i64 %993, %986
  br i1 %997, label %998, label %1038

998:                                              ; preds = %992
  %999 = inttoptr i64 %996 to ptr
  %1000 = getelementptr inbounds nuw i8, ptr %999, i64 1
  %1001 = getelementptr inbounds nuw i8, ptr %999, i64 2
  br label %1002

1002:                                             ; preds = %998, %1035
  %1003 = phi i64 [ %993, %998 ], [ %1036, %1035 ]
  %1004 = getelementptr %struct.Sorted, ptr %920, i64 %1003
  %1005 = getelementptr i8, ptr %1004, i64 -16
  %1006 = load i64, ptr %1005, align 8, !tbaa !133
  %1007 = inttoptr i64 %1006 to ptr
  %1008 = icmp eq i64 %1006, %996
  br i1 %1008, label %1031, label %1009

1009:                                             ; preds = %1002
  %1010 = load i8, ptr %1007, align 1, !tbaa !21
  %1011 = zext i8 %1010 to i32
  %1012 = load i8, ptr %999, align 1, !tbaa !21
  %1013 = zext i8 %1012 to i32
  %1014 = sub nsw i32 %1011, %1013
  %1015 = icmp ne i32 %1014, 0
  %1016 = icmp eq i8 %1012, 0
  %1017 = or i1 %1016, %1015
  br i1 %1017, label %1031, label %1018

1018:                                             ; preds = %1009
  %1019 = getelementptr inbounds nuw i8, ptr %1007, i64 1
  %1020 = load i8, ptr %1019, align 1, !tbaa !21
  %1021 = zext i8 %1020 to i32
  %1022 = load i8, ptr %1000, align 1, !tbaa !21
  %1023 = zext i8 %1022 to i32
  %1024 = sub nsw i32 %1021, %1023
  %1025 = icmp ne i32 %1024, 0
  %1026 = icmp eq i8 %1022, 0
  %1027 = or i1 %1026, %1025
  br i1 %1027, label %1031, label %1028

1028:                                             ; preds = %1018
  %1029 = getelementptr inbounds nuw i8, ptr %1007, i64 2
  %1030 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %1029, ptr noundef nonnull readonly %1001)
  br label %1031

1031:                                             ; preds = %1002, %1009, %1018, %1028
  %1032 = phi i32 [ %1030, %1028 ], [ %1024, %1018 ], [ 0, %1002 ], [ %1014, %1009 ]
  %1033 = mul nsw i32 %1032, %11
  %1034 = icmp sgt i32 %1033, 0
  br i1 %1034, label %1035, label %1038

1035:                                             ; preds = %1031
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1004, ptr noundef nonnull align 8 dereferenceable(16) %1005, i64 16, i1 false), !tbaa.struct !135
  %1036 = add nsw i64 %1003, -1
  %1037 = icmp sgt i64 %1036, %986
  br i1 %1037, label %1002, label %1038, !llvm.loop !136

1038:                                             ; preds = %1035, %1031, %992
  %1039 = phi i64 [ %993, %992 ], [ %1003, %1031 ], [ %1036, %1035 ]
  %1040 = getelementptr inbounds %struct.Sorted, ptr %920, i64 %1039
  store <2 x i64> %995, ptr %1040, align 8, !tbaa !22
  %1041 = add nuw nsw i64 %993, 1
  %1042 = icmp eq i64 %1041, %987
  br i1 %1042, label %977, label %992, !llvm.loop !137

1043:                                             ; preds = %982, %1048
  %1044 = phi ptr [ %1045, %1048 ], [ %920, %982 ]
  %1045 = phi ptr [ %1044, %1048 ], [ %983, %982 ]
  %1046 = phi i64 [ %1047, %1048 ], [ 8, %982 ]
  %1047 = shl i64 %1046, 1
  br label %1050

1048:                                             ; preds = %1178
  %1049 = icmp samesign ult i64 %1047, %8
  br i1 %1049, label %1043, label %1487, !llvm.loop !138

1050:                                             ; preds = %1043, %1178
  %1051 = phi i64 [ %1046, %1043 ], [ %1181, %1178 ]
  %1052 = phi i64 [ 0, %1043 ], [ %1179, %1178 ]
  %1053 = tail call i64 @llvm.smin.i64(i64 %1051, i64 %8)
  %1054 = add i64 %1046, %1053
  %1055 = tail call i64 @llvm.smin.i64(i64 %1054, i64 %8)
  %1056 = tail call i64 @llvm.smin.i64(i64 %1051, i64 %8)
  %1057 = tail call i64 @llvm.smin.i64(i64 %1051, i64 %8)
  %1058 = add i64 %1046, %1057
  %1059 = tail call i64 @llvm.smin.i64(i64 %1058, i64 %8)
  %1060 = add nsw i64 %1052, %1046
  %1061 = tail call i64 @llvm.smin.i64(i64 %1060, i64 range(i64 2, -9223372036854775808) %8)
  %1062 = add nsw i64 %1061, %1046
  %1063 = tail call i64 @llvm.smin.i64(i64 %1062, i64 range(i64 2, -9223372036854775808) %8)
  %1064 = icmp slt i64 %1052, %1061
  %1065 = icmp slt i64 %1060, %1063
  %1066 = select i1 %1064, i1 %1065, i1 false
  br i1 %1066, label %1087, label %1067

1067:                                             ; preds = %1124, %1050
  %1068 = phi i64 [ %1052, %1050 ], [ %1130, %1124 ]
  %1069 = phi i64 [ %1061, %1050 ], [ %1133, %1124 ]
  %1070 = phi i64 [ %1052, %1050 ], [ %1091, %1124 ]
  %1071 = icmp slt i64 %1068, %1061
  br i1 %1071, label %1072, label %1137

1072:                                             ; preds = %1067
  %1073 = sub i64 %1056, %1068
  %1074 = add i64 %1068, 1
  %1075 = and i64 %1073, 1
  %1076 = icmp eq i64 %1075, 0
  br i1 %1076, label %1082, label %1077

1077:                                             ; preds = %1072
  %1078 = add nsw i64 %1070, 1
  %1079 = getelementptr inbounds %struct.Sorted, ptr %1045, i64 %1070
  %1080 = add nsw i64 %1068, 1
  %1081 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1068
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1079, ptr noundef nonnull align 8 dereferenceable(16) %1081, i64 16, i1 false), !tbaa.struct !135
  br label %1082

1082:                                             ; preds = %1077, %1072
  %1083 = phi i64 [ poison, %1072 ], [ %1078, %1077 ]
  %1084 = phi i64 [ %1070, %1072 ], [ %1078, %1077 ]
  %1085 = phi i64 [ %1068, %1072 ], [ %1080, %1077 ]
  %1086 = icmp eq i64 %1056, %1074
  br i1 %1086, label %1137, label %1154

1087:                                             ; preds = %1050, %1124
  %1088 = phi i64 [ %1091, %1124 ], [ %1052, %1050 ]
  %1089 = phi i64 [ %1133, %1124 ], [ %1061, %1050 ]
  %1090 = phi i64 [ %1130, %1124 ], [ %1052, %1050 ]
  %1091 = add nsw i64 %1088, 1
  %1092 = getelementptr inbounds %struct.Sorted, ptr %1045, i64 %1088
  %1093 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1090
  %1094 = load i64, ptr %1093, align 8, !tbaa !133
  %1095 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1089
  %1096 = load i64, ptr %1095, align 8, !tbaa !133
  %1097 = inttoptr i64 %1094 to ptr
  %1098 = inttoptr i64 %1096 to ptr
  %1099 = icmp eq i64 %1094, %1096
  br i1 %1099, label %1124, label %1100

1100:                                             ; preds = %1087
  %1101 = load i8, ptr %1097, align 1, !tbaa !21
  %1102 = zext i8 %1101 to i32
  %1103 = load i8, ptr %1098, align 1, !tbaa !21
  %1104 = zext i8 %1103 to i32
  %1105 = sub nsw i32 %1102, %1104
  %1106 = icmp ne i32 %1105, 0
  %1107 = icmp eq i8 %1103, 0
  %1108 = or i1 %1107, %1106
  br i1 %1108, label %1124, label %1109

1109:                                             ; preds = %1100
  %1110 = getelementptr inbounds nuw i8, ptr %1097, i64 1
  %1111 = load i8, ptr %1110, align 1, !tbaa !21
  %1112 = zext i8 %1111 to i32
  %1113 = getelementptr inbounds nuw i8, ptr %1098, i64 1
  %1114 = load i8, ptr %1113, align 1, !tbaa !21
  %1115 = zext i8 %1114 to i32
  %1116 = sub nsw i32 %1112, %1115
  %1117 = icmp ne i32 %1116, 0
  %1118 = icmp eq i8 %1114, 0
  %1119 = or i1 %1118, %1117
  br i1 %1119, label %1124, label %1120

1120:                                             ; preds = %1109
  %1121 = getelementptr inbounds nuw i8, ptr %1097, i64 2
  %1122 = getelementptr inbounds nuw i8, ptr %1098, i64 2
  %1123 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %1121, ptr noundef nonnull readonly %1122)
  br label %1124

1124:                                             ; preds = %1087, %1100, %1109, %1120
  %1125 = phi i32 [ %1123, %1120 ], [ %1116, %1109 ], [ 0, %1087 ], [ %1105, %1100 ]
  %1126 = mul nsw i32 %1125, %11
  %1127 = icmp slt i32 %1126, 1
  %1128 = select i1 %1127, ptr %1093, ptr %1095
  %1129 = zext i1 %1127 to i64
  %1130 = add nsw i64 %1090, %1129
  %1131 = xor i1 %1127, true
  %1132 = zext i1 %1131 to i64
  %1133 = add nsw i64 %1089, %1132
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1092, ptr noundef nonnull align 8 dereferenceable(16) %1128, i64 16, i1 false)
  %1134 = icmp slt i64 %1130, %1061
  %1135 = icmp slt i64 %1133, %1063
  %1136 = select i1 %1134, i1 %1135, i1 false
  br i1 %1136, label %1087, label %1067, !llvm.loop !139

1137:                                             ; preds = %1082, %1154, %1067
  %1138 = phi i64 [ %1070, %1067 ], [ %1083, %1082 ], [ %1159, %1154 ]
  %1139 = icmp slt i64 %1069, %1063
  br i1 %1139, label %1140, label %1178

1140:                                             ; preds = %1137
  %1141 = sub i64 %1055, %1069
  %1142 = add i64 %1069, 1
  %1143 = and i64 %1141, 1
  %1144 = icmp eq i64 %1143, 0
  br i1 %1144, label %1150, label %1145

1145:                                             ; preds = %1140
  %1146 = add nsw i64 %1138, 1
  %1147 = getelementptr inbounds %struct.Sorted, ptr %1045, i64 %1138
  %1148 = add nsw i64 %1069, 1
  %1149 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1069
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1147, ptr noundef nonnull align 8 dereferenceable(16) %1149, i64 16, i1 false), !tbaa.struct !135
  br label %1150

1150:                                             ; preds = %1145, %1140
  %1151 = phi i64 [ %1138, %1140 ], [ %1146, %1145 ]
  %1152 = phi i64 [ %1069, %1140 ], [ %1148, %1145 ]
  %1153 = icmp eq i64 %1055, %1142
  br i1 %1153, label %1178, label %1166

1154:                                             ; preds = %1082, %1154
  %1155 = phi i64 [ %1159, %1154 ], [ %1084, %1082 ]
  %1156 = phi i64 [ %1162, %1154 ], [ %1085, %1082 ]
  %1157 = getelementptr inbounds %struct.Sorted, ptr %1045, i64 %1155
  %1158 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1156
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1157, ptr noundef nonnull align 8 dereferenceable(16) %1158, i64 16, i1 false), !tbaa.struct !135
  %1159 = add nsw i64 %1155, 2
  %1160 = getelementptr %struct.Sorted, ptr %1045, i64 %1155
  %1161 = getelementptr i8, ptr %1160, i64 16
  %1162 = add nsw i64 %1156, 2
  %1163 = getelementptr %struct.Sorted, ptr %1044, i64 %1156
  %1164 = getelementptr i8, ptr %1163, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1161, ptr noundef nonnull align 8 dereferenceable(16) %1164, i64 16, i1 false), !tbaa.struct !135
  %1165 = icmp eq i64 %1162, %1057
  br i1 %1165, label %1137, label %1154, !llvm.loop !140

1166:                                             ; preds = %1150, %1166
  %1167 = phi i64 [ %1171, %1166 ], [ %1151, %1150 ]
  %1168 = phi i64 [ %1174, %1166 ], [ %1152, %1150 ]
  %1169 = getelementptr inbounds %struct.Sorted, ptr %1045, i64 %1167
  %1170 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1168
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1169, ptr noundef nonnull align 8 dereferenceable(16) %1170, i64 16, i1 false), !tbaa.struct !135
  %1171 = add nsw i64 %1167, 2
  %1172 = getelementptr %struct.Sorted, ptr %1045, i64 %1167
  %1173 = getelementptr i8, ptr %1172, i64 16
  %1174 = add nsw i64 %1168, 2
  %1175 = getelementptr %struct.Sorted, ptr %1044, i64 %1168
  %1176 = getelementptr i8, ptr %1175, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1173, ptr noundef nonnull align 8 dereferenceable(16) %1176, i64 16, i1 false), !tbaa.struct !135
  %1177 = icmp eq i64 %1174, %1059
  br i1 %1177, label %1178, label %1166, !llvm.loop !141

1178:                                             ; preds = %1150, %1166, %1137
  %1179 = add nsw i64 %1052, %1047
  %1180 = icmp samesign ult i64 %1179, %8
  %1181 = add i64 %1051, %1047
  br i1 %1180, label %1050, label %1048, !llvm.loop !142

1182:                                             ; preds = %1219, %1189
  %1183 = icmp samesign ult i64 %1193, %8
  %1184 = add nuw nsw i64 %1190, 8
  br i1 %1183, label %1189, label %1185, !llvm.loop !132

1185:                                             ; preds = %1182
  %1186 = icmp ugt i32 %7, 8
  br i1 %1186, label %1187, label %1487

1187:                                             ; preds = %1185
  %1188 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %8
  br label %1224

1189:                                             ; preds = %936, %1182
  %1190 = phi i64 [ %1184, %1182 ], [ 8, %936 ]
  %1191 = phi i64 [ %1193, %1182 ], [ 0, %936 ]
  %1192 = tail call i64 @llvm.umin.i64(i64 %1190, i64 %8)
  %1193 = add nuw nsw i64 %1191, 8
  %1194 = tail call i64 @llvm.umin.i64(i64 %1193, i64 range(i64 2, -9223372036854775808) %8)
  %1195 = or disjoint i64 %1191, 1
  %1196 = icmp samesign ult i64 %1195, %1194
  br i1 %1196, label %1197, label %1182

1197:                                             ; preds = %1189, %1219
  %1198 = phi i64 [ %1222, %1219 ], [ %1195, %1189 ]
  %1199 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %1198
  %1200 = load <2 x i64>, ptr %1199, align 8, !tbaa !22
  %1201 = icmp samesign ugt i64 %1198, %1191
  br i1 %1201, label %1202, label %1219

1202:                                             ; preds = %1197
  %1203 = load double, ptr %1199, align 8, !tbaa !22
  br label %1204

1204:                                             ; preds = %1202, %1216
  %1205 = phi i64 [ %1198, %1202 ], [ %1217, %1216 ]
  %1206 = getelementptr %struct.Sorted, ptr %920, i64 %1205
  %1207 = getelementptr i8, ptr %1206, i64 -16
  %1208 = load double, ptr %1207, align 8, !tbaa !133
  %1209 = fcmp ogt double %1208, %1203
  %1210 = zext i1 %1209 to i32
  %1211 = fcmp olt double %1208, %1203
  %1212 = sext i1 %1211 to i32
  %1213 = add nsw i32 %1212, %1210
  %1214 = mul nsw i32 %1213, %11
  %1215 = icmp sgt i32 %1214, 0
  br i1 %1215, label %1216, label %1219

1216:                                             ; preds = %1204
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1206, ptr noundef nonnull align 8 dereferenceable(16) %1207, i64 16, i1 false), !tbaa.struct !135
  %1217 = add nsw i64 %1205, -1
  %1218 = icmp sgt i64 %1217, %1191
  br i1 %1218, label %1204, label %1219, !llvm.loop !136

1219:                                             ; preds = %1216, %1204, %1197
  %1220 = phi i64 [ %1198, %1197 ], [ %1205, %1204 ], [ %1217, %1216 ]
  %1221 = getelementptr inbounds %struct.Sorted, ptr %920, i64 %1220
  store <2 x i64> %1200, ptr %1221, align 8, !tbaa !22
  %1222 = add nuw nsw i64 %1198, 1
  %1223 = icmp eq i64 %1222, %1192
  br i1 %1223, label %1182, label %1197, !llvm.loop !137

1224:                                             ; preds = %1187, %1229
  %1225 = phi ptr [ %1226, %1229 ], [ %920, %1187 ]
  %1226 = phi ptr [ %1225, %1229 ], [ %1188, %1187 ]
  %1227 = phi i64 [ %1228, %1229 ], [ 8, %1187 ]
  %1228 = shl i64 %1227, 1
  br label %1231

1229:                                             ; preds = %1335
  %1230 = icmp samesign ult i64 %1228, %8
  br i1 %1230, label %1224, label %1487, !llvm.loop !138

1231:                                             ; preds = %1224, %1335
  %1232 = phi i64 [ %1227, %1224 ], [ %1338, %1335 ]
  %1233 = phi i64 [ 0, %1224 ], [ %1336, %1335 ]
  %1234 = tail call i64 @llvm.smin.i64(i64 %1232, i64 %8)
  %1235 = add i64 %1227, %1234
  %1236 = tail call i64 @llvm.smin.i64(i64 %1235, i64 %8)
  %1237 = tail call i64 @llvm.smin.i64(i64 %1232, i64 %8)
  %1238 = tail call i64 @llvm.smin.i64(i64 %1232, i64 %8)
  %1239 = add i64 %1227, %1238
  %1240 = tail call i64 @llvm.smin.i64(i64 %1239, i64 %8)
  %1241 = add nsw i64 %1233, %1227
  %1242 = tail call i64 @llvm.smin.i64(i64 %1241, i64 range(i64 2, -9223372036854775808) %8)
  %1243 = add nsw i64 %1242, %1227
  %1244 = tail call i64 @llvm.smin.i64(i64 %1243, i64 range(i64 2, -9223372036854775808) %8)
  %1245 = icmp slt i64 %1233, %1242
  %1246 = icmp slt i64 %1241, %1244
  %1247 = select i1 %1245, i1 %1246, i1 false
  br i1 %1247, label %1268, label %1248

1248:                                             ; preds = %1268, %1231
  %1249 = phi i64 [ %1233, %1231 ], [ %1287, %1268 ]
  %1250 = phi i64 [ %1242, %1231 ], [ %1290, %1268 ]
  %1251 = phi i64 [ %1233, %1231 ], [ %1272, %1268 ]
  %1252 = icmp slt i64 %1249, %1242
  br i1 %1252, label %1253, label %1294

1253:                                             ; preds = %1248
  %1254 = sub i64 %1237, %1249
  %1255 = add i64 %1249, 1
  %1256 = and i64 %1254, 1
  %1257 = icmp eq i64 %1256, 0
  br i1 %1257, label %1263, label %1258

1258:                                             ; preds = %1253
  %1259 = add nsw i64 %1251, 1
  %1260 = getelementptr inbounds %struct.Sorted, ptr %1226, i64 %1251
  %1261 = add nsw i64 %1249, 1
  %1262 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1249
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1260, ptr noundef nonnull align 8 dereferenceable(16) %1262, i64 16, i1 false), !tbaa.struct !135
  br label %1263

1263:                                             ; preds = %1258, %1253
  %1264 = phi i64 [ poison, %1253 ], [ %1259, %1258 ]
  %1265 = phi i64 [ %1251, %1253 ], [ %1259, %1258 ]
  %1266 = phi i64 [ %1249, %1253 ], [ %1261, %1258 ]
  %1267 = icmp eq i64 %1237, %1255
  br i1 %1267, label %1294, label %1311

1268:                                             ; preds = %1231, %1268
  %1269 = phi i64 [ %1272, %1268 ], [ %1233, %1231 ]
  %1270 = phi i64 [ %1290, %1268 ], [ %1242, %1231 ]
  %1271 = phi i64 [ %1287, %1268 ], [ %1233, %1231 ]
  %1272 = add nsw i64 %1269, 1
  %1273 = getelementptr inbounds %struct.Sorted, ptr %1226, i64 %1269
  %1274 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1271
  %1275 = load double, ptr %1274, align 8, !tbaa !133
  %1276 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1270
  %1277 = load double, ptr %1276, align 8, !tbaa !133
  %1278 = fcmp ogt double %1275, %1277
  %1279 = zext i1 %1278 to i32
  %1280 = fcmp olt double %1275, %1277
  %1281 = sext i1 %1280 to i32
  %1282 = add nsw i32 %1281, %1279
  %1283 = mul nsw i32 %1282, %11
  %1284 = icmp slt i32 %1283, 1
  %1285 = select i1 %1284, ptr %1274, ptr %1276
  %1286 = zext i1 %1284 to i64
  %1287 = add nsw i64 %1271, %1286
  %1288 = xor i1 %1284, true
  %1289 = zext i1 %1288 to i64
  %1290 = add nsw i64 %1270, %1289
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1273, ptr noundef nonnull align 8 dereferenceable(16) %1285, i64 16, i1 false)
  %1291 = icmp slt i64 %1287, %1242
  %1292 = icmp slt i64 %1290, %1244
  %1293 = select i1 %1291, i1 %1292, i1 false
  br i1 %1293, label %1268, label %1248, !llvm.loop !139

1294:                                             ; preds = %1263, %1311, %1248
  %1295 = phi i64 [ %1251, %1248 ], [ %1264, %1263 ], [ %1316, %1311 ]
  %1296 = icmp slt i64 %1250, %1244
  br i1 %1296, label %1297, label %1335

1297:                                             ; preds = %1294
  %1298 = sub i64 %1236, %1250
  %1299 = add i64 %1250, 1
  %1300 = and i64 %1298, 1
  %1301 = icmp eq i64 %1300, 0
  br i1 %1301, label %1307, label %1302

1302:                                             ; preds = %1297
  %1303 = add nsw i64 %1295, 1
  %1304 = getelementptr inbounds %struct.Sorted, ptr %1226, i64 %1295
  %1305 = add nsw i64 %1250, 1
  %1306 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1250
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1304, ptr noundef nonnull align 8 dereferenceable(16) %1306, i64 16, i1 false), !tbaa.struct !135
  br label %1307

1307:                                             ; preds = %1302, %1297
  %1308 = phi i64 [ %1295, %1297 ], [ %1303, %1302 ]
  %1309 = phi i64 [ %1250, %1297 ], [ %1305, %1302 ]
  %1310 = icmp eq i64 %1236, %1299
  br i1 %1310, label %1335, label %1323

1311:                                             ; preds = %1263, %1311
  %1312 = phi i64 [ %1316, %1311 ], [ %1265, %1263 ]
  %1313 = phi i64 [ %1319, %1311 ], [ %1266, %1263 ]
  %1314 = getelementptr inbounds %struct.Sorted, ptr %1226, i64 %1312
  %1315 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1313
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1314, ptr noundef nonnull align 8 dereferenceable(16) %1315, i64 16, i1 false), !tbaa.struct !135
  %1316 = add nsw i64 %1312, 2
  %1317 = getelementptr %struct.Sorted, ptr %1226, i64 %1312
  %1318 = getelementptr i8, ptr %1317, i64 16
  %1319 = add nsw i64 %1313, 2
  %1320 = getelementptr %struct.Sorted, ptr %1225, i64 %1313
  %1321 = getelementptr i8, ptr %1320, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1318, ptr noundef nonnull align 8 dereferenceable(16) %1321, i64 16, i1 false), !tbaa.struct !135
  %1322 = icmp eq i64 %1319, %1238
  br i1 %1322, label %1294, label %1311, !llvm.loop !140

1323:                                             ; preds = %1307, %1323
  %1324 = phi i64 [ %1328, %1323 ], [ %1308, %1307 ]
  %1325 = phi i64 [ %1331, %1323 ], [ %1309, %1307 ]
  %1326 = getelementptr inbounds %struct.Sorted, ptr %1226, i64 %1324
  %1327 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1325
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1326, ptr noundef nonnull align 8 dereferenceable(16) %1327, i64 16, i1 false), !tbaa.struct !135
  %1328 = add nsw i64 %1324, 2
  %1329 = getelementptr %struct.Sorted, ptr %1226, i64 %1324
  %1330 = getelementptr i8, ptr %1329, i64 16
  %1331 = add nsw i64 %1325, 2
  %1332 = getelementptr %struct.Sorted, ptr %1225, i64 %1325
  %1333 = getelementptr i8, ptr %1332, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1330, ptr noundef nonnull align 8 dereferenceable(16) %1333, i64 16, i1 false), !tbaa.struct !135
  %1334 = icmp eq i64 %1331, %1240
  br i1 %1334, label %1335, label %1323, !llvm.loop !141

1335:                                             ; preds = %1307, %1323, %1294
  %1336 = add nsw i64 %1233, %1228
  %1337 = icmp samesign ult i64 %1336, %8
  %1338 = add i64 %1232, %1228
  br i1 %1337, label %1231, label %1229, !llvm.loop !142

1339:                                             ; preds = %1371, %1346
  %1340 = icmp samesign ult i64 %1350, %8
  %1341 = add nuw nsw i64 %1347, 8
  br i1 %1340, label %1346, label %1342, !llvm.loop !132

1342:                                             ; preds = %1339
  %1343 = icmp ugt i32 %7, 8
  br i1 %1343, label %1344, label %1487

1344:                                             ; preds = %1342
  %1345 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %8
  br label %1376

1346:                                             ; preds = %936, %1339
  %1347 = phi i64 [ %1341, %1339 ], [ 8, %936 ]
  %1348 = phi i64 [ %1350, %1339 ], [ 0, %936 ]
  %1349 = tail call i64 @llvm.umin.i64(i64 %1347, i64 %8)
  %1350 = add nuw nsw i64 %1348, 8
  %1351 = tail call i64 @llvm.umin.i64(i64 %1350, i64 range(i64 2, -9223372036854775808) %8)
  %1352 = or disjoint i64 %1348, 1
  %1353 = icmp samesign ult i64 %1352, %1351
  br i1 %1353, label %1354, label %1339

1354:                                             ; preds = %1346, %1371
  %1355 = phi i64 [ %1374, %1371 ], [ %1352, %1346 ]
  %1356 = getelementptr inbounds nuw %struct.Sorted, ptr %920, i64 %1355
  %1357 = load <2 x i64>, ptr %1356, align 8, !tbaa !22
  %1358 = load i64, ptr %1356, align 8, !tbaa !22
  %1359 = icmp samesign ugt i64 %1355, %1348
  br i1 %1359, label %1360, label %1371

1360:                                             ; preds = %1354, %1368
  %1361 = phi i64 [ %1369, %1368 ], [ %1355, %1354 ]
  %1362 = getelementptr %struct.Sorted, ptr %920, i64 %1361
  %1363 = getelementptr i8, ptr %1362, i64 -16
  %1364 = load i64, ptr %1363, align 8, !tbaa !133
  %1365 = tail call i32 @llvm.scmp.i32.i64(i64 %1364, i64 %1358)
  %1366 = mul nsw i32 %1365, %11
  %1367 = icmp sgt i32 %1366, 0
  br i1 %1367, label %1368, label %1371

1368:                                             ; preds = %1360
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1362, ptr noundef nonnull align 8 dereferenceable(16) %1363, i64 16, i1 false), !tbaa.struct !135
  %1369 = add nsw i64 %1361, -1
  %1370 = icmp sgt i64 %1369, %1348
  br i1 %1370, label %1360, label %1371, !llvm.loop !136

1371:                                             ; preds = %1368, %1360, %1354
  %1372 = phi i64 [ %1355, %1354 ], [ %1361, %1360 ], [ %1369, %1368 ]
  %1373 = getelementptr inbounds %struct.Sorted, ptr %920, i64 %1372
  store <2 x i64> %1357, ptr %1373, align 8, !tbaa !22
  %1374 = add nuw nsw i64 %1355, 1
  %1375 = icmp eq i64 %1374, %1349
  br i1 %1375, label %1339, label %1354, !llvm.loop !137

1376:                                             ; preds = %1344, %1381
  %1377 = phi ptr [ %1378, %1381 ], [ %920, %1344 ]
  %1378 = phi ptr [ %1377, %1381 ], [ %1345, %1344 ]
  %1379 = phi i64 [ %1380, %1381 ], [ 8, %1344 ]
  %1380 = shl i64 %1379, 1
  br label %1383

1381:                                             ; preds = %1483
  %1382 = icmp samesign ult i64 %1380, %8
  br i1 %1382, label %1376, label %1487, !llvm.loop !138

1383:                                             ; preds = %1376, %1483
  %1384 = phi i64 [ %1379, %1376 ], [ %1486, %1483 ]
  %1385 = phi i64 [ 0, %1376 ], [ %1484, %1483 ]
  %1386 = tail call i64 @llvm.smin.i64(i64 %1384, i64 %8)
  %1387 = add i64 %1379, %1386
  %1388 = tail call i64 @llvm.smin.i64(i64 %1387, i64 %8)
  %1389 = tail call i64 @llvm.smin.i64(i64 %1384, i64 %8)
  %1390 = tail call i64 @llvm.smin.i64(i64 %1384, i64 %8)
  %1391 = add i64 %1379, %1390
  %1392 = tail call i64 @llvm.smin.i64(i64 %1391, i64 %8)
  %1393 = add nsw i64 %1385, %1379
  %1394 = tail call i64 @llvm.smin.i64(i64 %1393, i64 range(i64 2, -9223372036854775808) %8)
  %1395 = add nsw i64 %1394, %1379
  %1396 = tail call i64 @llvm.smin.i64(i64 %1395, i64 range(i64 2, -9223372036854775808) %8)
  %1397 = icmp slt i64 %1385, %1394
  %1398 = icmp slt i64 %1393, %1396
  %1399 = select i1 %1397, i1 %1398, i1 false
  br i1 %1399, label %1420, label %1400

1400:                                             ; preds = %1420, %1383
  %1401 = phi i64 [ %1385, %1383 ], [ %1435, %1420 ]
  %1402 = phi i64 [ %1394, %1383 ], [ %1438, %1420 ]
  %1403 = phi i64 [ %1385, %1383 ], [ %1424, %1420 ]
  %1404 = icmp slt i64 %1401, %1394
  br i1 %1404, label %1405, label %1442

1405:                                             ; preds = %1400
  %1406 = sub i64 %1389, %1401
  %1407 = add i64 %1401, 1
  %1408 = and i64 %1406, 1
  %1409 = icmp eq i64 %1408, 0
  br i1 %1409, label %1415, label %1410

1410:                                             ; preds = %1405
  %1411 = add nsw i64 %1403, 1
  %1412 = getelementptr inbounds %struct.Sorted, ptr %1378, i64 %1403
  %1413 = add nsw i64 %1401, 1
  %1414 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1401
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1412, ptr noundef nonnull align 8 dereferenceable(16) %1414, i64 16, i1 false), !tbaa.struct !135
  br label %1415

1415:                                             ; preds = %1410, %1405
  %1416 = phi i64 [ poison, %1405 ], [ %1411, %1410 ]
  %1417 = phi i64 [ %1403, %1405 ], [ %1411, %1410 ]
  %1418 = phi i64 [ %1401, %1405 ], [ %1413, %1410 ]
  %1419 = icmp eq i64 %1389, %1407
  br i1 %1419, label %1442, label %1459

1420:                                             ; preds = %1383, %1420
  %1421 = phi i64 [ %1424, %1420 ], [ %1385, %1383 ]
  %1422 = phi i64 [ %1438, %1420 ], [ %1394, %1383 ]
  %1423 = phi i64 [ %1435, %1420 ], [ %1385, %1383 ]
  %1424 = add nsw i64 %1421, 1
  %1425 = getelementptr inbounds %struct.Sorted, ptr %1378, i64 %1421
  %1426 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1423
  %1427 = load i64, ptr %1426, align 8, !tbaa !133
  %1428 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1422
  %1429 = load i64, ptr %1428, align 8, !tbaa !133
  %1430 = tail call i32 @llvm.scmp.i32.i64(i64 %1427, i64 %1429)
  %1431 = mul nsw i32 %1430, %11
  %1432 = icmp slt i32 %1431, 1
  %1433 = select i1 %1432, ptr %1426, ptr %1428
  %1434 = zext i1 %1432 to i64
  %1435 = add nsw i64 %1423, %1434
  %1436 = xor i1 %1432, true
  %1437 = zext i1 %1436 to i64
  %1438 = add nsw i64 %1422, %1437
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1425, ptr noundef nonnull align 8 dereferenceable(16) %1433, i64 16, i1 false)
  %1439 = icmp slt i64 %1435, %1394
  %1440 = icmp slt i64 %1438, %1396
  %1441 = select i1 %1439, i1 %1440, i1 false
  br i1 %1441, label %1420, label %1400, !llvm.loop !139

1442:                                             ; preds = %1415, %1459, %1400
  %1443 = phi i64 [ %1403, %1400 ], [ %1416, %1415 ], [ %1464, %1459 ]
  %1444 = icmp slt i64 %1402, %1396
  br i1 %1444, label %1445, label %1483

1445:                                             ; preds = %1442
  %1446 = sub i64 %1388, %1402
  %1447 = add i64 %1402, 1
  %1448 = and i64 %1446, 1
  %1449 = icmp eq i64 %1448, 0
  br i1 %1449, label %1455, label %1450

1450:                                             ; preds = %1445
  %1451 = add nsw i64 %1443, 1
  %1452 = getelementptr inbounds %struct.Sorted, ptr %1378, i64 %1443
  %1453 = add nsw i64 %1402, 1
  %1454 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1402
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1452, ptr noundef nonnull align 8 dereferenceable(16) %1454, i64 16, i1 false), !tbaa.struct !135
  br label %1455

1455:                                             ; preds = %1450, %1445
  %1456 = phi i64 [ %1443, %1445 ], [ %1451, %1450 ]
  %1457 = phi i64 [ %1402, %1445 ], [ %1453, %1450 ]
  %1458 = icmp eq i64 %1388, %1447
  br i1 %1458, label %1483, label %1471

1459:                                             ; preds = %1415, %1459
  %1460 = phi i64 [ %1464, %1459 ], [ %1417, %1415 ]
  %1461 = phi i64 [ %1467, %1459 ], [ %1418, %1415 ]
  %1462 = getelementptr inbounds %struct.Sorted, ptr %1378, i64 %1460
  %1463 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1461
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1462, ptr noundef nonnull align 8 dereferenceable(16) %1463, i64 16, i1 false), !tbaa.struct !135
  %1464 = add nsw i64 %1460, 2
  %1465 = getelementptr %struct.Sorted, ptr %1378, i64 %1460
  %1466 = getelementptr i8, ptr %1465, i64 16
  %1467 = add nsw i64 %1461, 2
  %1468 = getelementptr %struct.Sorted, ptr %1377, i64 %1461
  %1469 = getelementptr i8, ptr %1468, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1466, ptr noundef nonnull align 8 dereferenceable(16) %1469, i64 16, i1 false), !tbaa.struct !135
  %1470 = icmp eq i64 %1467, %1390
  br i1 %1470, label %1442, label %1459, !llvm.loop !140

1471:                                             ; preds = %1455, %1471
  %1472 = phi i64 [ %1476, %1471 ], [ %1456, %1455 ]
  %1473 = phi i64 [ %1479, %1471 ], [ %1457, %1455 ]
  %1474 = getelementptr inbounds %struct.Sorted, ptr %1378, i64 %1472
  %1475 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1473
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1474, ptr noundef nonnull align 8 dereferenceable(16) %1475, i64 16, i1 false), !tbaa.struct !135
  %1476 = add nsw i64 %1472, 2
  %1477 = getelementptr %struct.Sorted, ptr %1378, i64 %1472
  %1478 = getelementptr i8, ptr %1477, i64 16
  %1479 = add nsw i64 %1473, 2
  %1480 = getelementptr %struct.Sorted, ptr %1377, i64 %1473
  %1481 = getelementptr i8, ptr %1480, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1478, ptr noundef nonnull align 8 dereferenceable(16) %1481, i64 16, i1 false), !tbaa.struct !135
  %1482 = icmp eq i64 %1479, %1392
  br i1 %1482, label %1483, label %1471, !llvm.loop !141

1483:                                             ; preds = %1455, %1471, %1442
  %1484 = add nsw i64 %1385, %1380
  %1485 = icmp samesign ult i64 %1484, %8
  %1486 = add i64 %1384, %1380
  br i1 %1485, label %1383, label %1381, !llvm.loop !142

1487:                                             ; preds = %1229, %1048, %1381, %1185, %980, %1342
  %1488 = phi ptr [ %1378, %1381 ], [ %1045, %1048 ], [ %920, %1342 ], [ %920, %980 ], [ %920, %1185 ], [ %1226, %1229 ]
  %1489 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %1490

1490:                                             ; preds = %1487, %1514
  %1491 = phi i64 [ 0, %1487 ], [ %1515, %1514 ]
  %1492 = getelementptr inbounds nuw %struct.Sorted, ptr %1488, i64 %1491
  %1493 = getelementptr inbounds nuw i8, ptr %1492, i64 8
  %1494 = load i64, ptr %1493, align 8, !tbaa !143
  %1495 = load i32, ptr %1489, align 8, !tbaa !108
  %1496 = icmp ult i32 %1495, 2
  br i1 %1496, label %1497, label %1500

1497:                                             ; preds = %1490
  %1498 = load ptr, ptr %13, align 8, !tbaa !110
  %1499 = getelementptr inbounds nuw i64, ptr %1498, i64 %1491
  store i64 %1494, ptr %1499, align 8, !tbaa !22
  br label %1514

1500:                                             ; preds = %1490
  switch i32 %1495, label %1507 [
    i32 2, label %1501
    i32 3, label %1505
  ]

1501:                                             ; preds = %1500
  %1502 = trunc i64 %1494 to i32
  %1503 = load ptr, ptr %13, align 8, !tbaa !110
  %1504 = getelementptr inbounds nuw i32, ptr %1503, i64 %1491
  store i32 %1502, ptr %1504, align 4, !tbaa !10
  br label %1514

1505:                                             ; preds = %1500
  %1506 = trunc i64 %1494 to i8
  br label %1510

1507:                                             ; preds = %1500
  %1508 = inttoptr i64 %1494 to ptr
  %1509 = load i8, ptr %1508, align 1, !tbaa !21
  br label %1510

1510:                                             ; preds = %1507, %1505
  %1511 = phi i8 [ %1506, %1505 ], [ %1509, %1507 ]
  %1512 = load ptr, ptr %13, align 8, !tbaa !110
  %1513 = getelementptr inbounds nuw i8, ptr %1512, i64 %1491
  store i8 %1511, ptr %1513, align 1, !tbaa !21
  br label %1514

1514:                                             ; preds = %1497, %1501, %1510
  %1515 = add nuw nsw i64 %1491, 1
  %1516 = icmp eq i64 %1515, %8
  br i1 %1516, label %1517, label %1490, !llvm.loop !144

1517:                                             ; preds = %1514, %914, %917, %813, %536, %698
  %1518 = phi ptr [ %529, %914 ], [ %529, %698 ], [ %529, %536 ], [ %529, %813 ], [ %529, %917 ], [ %920, %1514 ]
  tail call void @free(ptr noundef %1518)
  br label %1519

1519:                                             ; preds = %521, %1517, %453, %452, %3
  ret ptr %13
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #25

; Function Attrs: nounwind uwtable
define internal void @rt_heap_push(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #6 {
  %5 = trunc i64 %2 to i32
  tail call fastcc void @add_other(ptr noundef %0, i64 noundef %1, i32 noundef %5)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i32, ptr %6, align 8, !tbaa !112
  %8 = zext i32 %7 to i64
  %9 = add nsw i64 %8, -1
  %10 = icmp ugt i32 %7, 1
  br i1 %10, label %11, label %64

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %13

13:                                               ; preds = %11, %62
  %14 = phi i64 [ %9, %11 ], [ %16, %62 ]
  %15 = add nsw i64 %14, -1
  %16 = lshr i64 %15, 1
  %17 = load i32, ptr %12, align 8, !tbaa !108
  %18 = icmp ult i32 %17, 2
  br i1 %18, label %19, label %23

19:                                               ; preds = %13
  %20 = load ptr, ptr %0, align 8, !tbaa !110
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %16
  %22 = load i64, ptr %21, align 8, !tbaa !22
  br label %38

23:                                               ; preds = %13
  %24 = icmp eq i32 %17, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %24, label %26, label %30

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i32, ptr %25, i64 %16
  %28 = load i32, ptr %27, align 4, !tbaa !10
  %29 = sext i32 %28 to i64
  br label %38

30:                                               ; preds = %23
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 %16
  %32 = load i8, ptr %31, align 1, !tbaa !21
  %33 = icmp eq i32 %17, 3
  %34 = zext i8 %32 to i64
  %35 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %34
  %36 = ptrtoint ptr %35 to i64
  %37 = select i1 %33, i64 %34, i64 %36
  br label %38

38:                                               ; preds = %19, %26, %30
  %39 = phi i64 [ %22, %19 ], [ %29, %26 ], [ %37, %30 ]
  %40 = tail call i64 %3(i64 noundef %1, i64 noundef %39) #39
  %41 = icmp sgt i64 %40, -1
  br i1 %41, label %64, label %42

42:                                               ; preds = %38
  %43 = load i32, ptr %12, align 8, !tbaa !108
  %44 = icmp ult i32 %43, 2
  br i1 %44, label %45, label %48

45:                                               ; preds = %42
  %46 = load ptr, ptr %0, align 8, !tbaa !110
  %47 = getelementptr inbounds nuw i64, ptr %46, i64 %14
  store i64 %39, ptr %47, align 8, !tbaa !22
  br label %62

48:                                               ; preds = %42
  switch i32 %43, label %55 [
    i32 2, label %49
    i32 3, label %53
  ]

49:                                               ; preds = %48
  %50 = trunc i64 %39 to i32
  %51 = load ptr, ptr %0, align 8, !tbaa !110
  %52 = getelementptr inbounds nuw i32, ptr %51, i64 %14
  store i32 %50, ptr %52, align 4, !tbaa !10
  br label %62

53:                                               ; preds = %48
  %54 = trunc i64 %39 to i8
  br label %58

55:                                               ; preds = %48
  %56 = inttoptr i64 %39 to ptr
  %57 = load i8, ptr %56, align 1, !tbaa !21
  br label %58

58:                                               ; preds = %55, %53
  %59 = phi i8 [ %54, %53 ], [ %57, %55 ]
  %60 = load ptr, ptr %0, align 8, !tbaa !110
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %14
  store i8 %59, ptr %61, align 1, !tbaa !21
  br label %62

62:                                               ; preds = %58, %49, %45
  %63 = icmp eq i64 %16, 0
  br i1 %63, label %64, label %13, !llvm.loop !145

64:                                               ; preds = %62, %38, %4
  %65 = phi i64 [ %9, %4 ], [ %14, %38 ], [ 0, %62 ]
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %67 = load i32, ptr %66, align 8, !tbaa !108
  %68 = icmp ult i32 %67, 2
  br i1 %68, label %69, label %72

69:                                               ; preds = %64
  %70 = load ptr, ptr %0, align 8, !tbaa !110
  %71 = getelementptr inbounds i64, ptr %70, i64 %65
  store i64 %1, ptr %71, align 8, !tbaa !22
  br label %86

72:                                               ; preds = %64
  switch i32 %67, label %79 [
    i32 2, label %73
    i32 3, label %77
  ]

73:                                               ; preds = %72
  %74 = trunc i64 %1 to i32
  %75 = load ptr, ptr %0, align 8, !tbaa !110
  %76 = getelementptr inbounds i32, ptr %75, i64 %65
  store i32 %74, ptr %76, align 4, !tbaa !10
  br label %86

77:                                               ; preds = %72
  %78 = trunc i64 %1 to i8
  br label %82

79:                                               ; preds = %72
  %80 = inttoptr i64 %1 to ptr
  %81 = load i8, ptr %80, align 1, !tbaa !21
  br label %82

82:                                               ; preds = %79, %77
  %83 = phi i8 [ %78, %77 ], [ %81, %79 ]
  %84 = load ptr, ptr %0, align 8, !tbaa !110
  %85 = getelementptr inbounds i8, ptr %84, i64 %65
  store i8 %83, ptr %85, align 1, !tbaa !21
  br label %86

86:                                               ; preds = %69, %73, %82
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_heap_pop(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #52
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load i32, ptr %9, align 8, !tbaa !108
  %11 = icmp ult i32 %10, 2
  br i1 %11, label %42, label %12

12:                                               ; preds = %8
  %13 = icmp eq i32 %10, 2
  %14 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %13, label %15, label %23

15:                                               ; preds = %12
  %16 = load i32, ptr %14, align 4, !tbaa !10
  %17 = sext i32 %16 to i64
  %18 = zext i32 %5 to i64
  %19 = getelementptr i32, ptr %14, i64 %18
  %20 = getelementptr i8, ptr %19, i64 -4
  %21 = load i32, ptr %20, align 4, !tbaa !10
  %22 = sext i32 %21 to i64
  br label %38

23:                                               ; preds = %12
  %24 = load i8, ptr %14, align 1, !tbaa !21
  %25 = icmp eq i32 %10, 3
  %26 = zext i8 %24 to i64
  %27 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %26
  %28 = ptrtoint ptr %27 to i64
  %29 = select i1 %25, i64 %26, i64 %28
  %30 = zext i32 %5 to i64
  %31 = getelementptr i8, ptr %14, i64 %30
  %32 = getelementptr i8, ptr %31, i64 -1
  %33 = load i8, ptr %32, align 1, !tbaa !21
  %34 = zext i8 %33 to i64
  %35 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %34
  %36 = ptrtoint ptr %35 to i64
  %37 = select i1 %25, i64 %34, i64 %36
  br label %38

38:                                               ; preds = %15, %23
  %39 = phi i64 [ %29, %23 ], [ %17, %15 ]
  %40 = phi i64 [ %37, %23 ], [ %22, %15 ]
  %41 = add i32 %5, -1
  store i32 %41, ptr %4, align 8, !tbaa !112
  br label %54

42:                                               ; preds = %8
  %43 = load ptr, ptr %0, align 8, !tbaa !110
  %44 = load i64, ptr %43, align 8, !tbaa !22
  %45 = zext i32 %5 to i64
  %46 = getelementptr i64, ptr %43, i64 %45
  %47 = getelementptr i8, ptr %46, i64 -8
  %48 = load i64, ptr %47, align 8, !tbaa !22
  %49 = add i32 %5, -1
  store i32 %49, ptr %4, align 8, !tbaa !112
  %50 = icmp eq i32 %10, 1
  br i1 %50, label %51, label %54

51:                                               ; preds = %42
  %52 = zext i32 %49 to i64
  %53 = getelementptr inbounds nuw i64, ptr %43, i64 %52
  store i64 0, ptr %53, align 8, !tbaa !22
  br label %54

54:                                               ; preds = %38, %51, %42
  %55 = phi i32 [ %41, %38 ], [ %49, %51 ], [ %49, %42 ]
  %56 = phi i64 [ %40, %38 ], [ %48, %51 ], [ %48, %42 ]
  %57 = phi i64 [ %39, %38 ], [ %44, %51 ], [ %44, %42 ]
  %58 = icmp eq i32 %55, 0
  br i1 %58, label %213, label %59

59:                                               ; preds = %54
  %60 = zext i32 %55 to i64
  %61 = icmp eq i32 %55, 1
  br i1 %61, label %192, label %64

62:                                               ; preds = %137
  %63 = icmp sgt i64 %112, 0
  br i1 %63, label %141, label %192

64:                                               ; preds = %59, %137
  %65 = phi i64 [ %139, %137 ], [ 1, %59 ]
  %66 = phi i64 [ %138, %137 ], [ 0, %59 ]
  %67 = phi i64 [ %112, %137 ], [ 0, %59 ]
  %68 = add nsw i64 %66, 2
  %69 = icmp slt i64 %68, %60
  %70 = load i32, ptr %9, align 8, !tbaa !108
  br i1 %69, label %71, label %110

71:                                               ; preds = %64
  %72 = icmp ult i32 %70, 2
  br i1 %72, label %76, label %73

73:                                               ; preds = %71
  %74 = icmp eq i32 %70, 2
  %75 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %74, label %82, label %89

76:                                               ; preds = %71
  %77 = load ptr, ptr %0, align 8, !tbaa !110
  %78 = getelementptr inbounds i64, ptr %77, i64 %68
  %79 = load i64, ptr %78, align 8, !tbaa !22
  %80 = getelementptr inbounds i64, ptr %77, i64 %65
  %81 = load i64, ptr %80, align 8, !tbaa !22
  br label %103

82:                                               ; preds = %73
  %83 = getelementptr inbounds i32, ptr %75, i64 %68
  %84 = load i32, ptr %83, align 4, !tbaa !10
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds i32, ptr %75, i64 %65
  %87 = load i32, ptr %86, align 4, !tbaa !10
  %88 = sext i32 %87 to i64
  br label %103

89:                                               ; preds = %73
  %90 = getelementptr inbounds i8, ptr %75, i64 %68
  %91 = load i8, ptr %90, align 1, !tbaa !21
  %92 = icmp eq i32 %70, 3
  %93 = zext i8 %91 to i64
  %94 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %93
  %95 = ptrtoint ptr %94 to i64
  %96 = select i1 %92, i64 %93, i64 %95
  %97 = getelementptr inbounds i8, ptr %75, i64 %65
  %98 = load i8, ptr %97, align 1, !tbaa !21
  %99 = zext i8 %98 to i64
  %100 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %99
  %101 = ptrtoint ptr %100 to i64
  %102 = select i1 %92, i64 %99, i64 %101
  br label %103

103:                                              ; preds = %89, %82, %76
  %104 = phi i64 [ %79, %76 ], [ %85, %82 ], [ %96, %89 ]
  %105 = phi i64 [ %81, %76 ], [ %88, %82 ], [ %102, %89 ]
  %106 = tail call i64 %1(i64 noundef %104, i64 noundef %105) #39
  %107 = icmp slt i64 %106, 0
  %108 = select i1 %107, i64 %68, i64 %65
  %109 = load i32, ptr %9, align 8, !tbaa !108
  br label %110

110:                                              ; preds = %103, %64
  %111 = phi i32 [ %70, %64 ], [ %109, %103 ]
  %112 = phi i64 [ %65, %64 ], [ %108, %103 ]
  %113 = icmp ult i32 %111, 2
  br i1 %113, label %121, label %114

114:                                              ; preds = %110
  %115 = icmp eq i32 %111, 2
  %116 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %115, label %117, label %126

117:                                              ; preds = %114
  %118 = getelementptr inbounds i32, ptr %116, i64 %112
  %119 = load i32, ptr %118, align 4, !tbaa !10
  %120 = getelementptr inbounds i32, ptr %116, i64 %67
  store i32 %119, ptr %120, align 4, !tbaa !10
  br label %137

121:                                              ; preds = %110
  %122 = load ptr, ptr %0, align 8, !tbaa !110
  %123 = getelementptr inbounds i64, ptr %122, i64 %112
  %124 = load i64, ptr %123, align 8, !tbaa !22
  %125 = getelementptr inbounds i64, ptr %122, i64 %67
  store i64 %124, ptr %125, align 8, !tbaa !22
  br label %137

126:                                              ; preds = %114
  %127 = getelementptr inbounds i8, ptr %116, i64 %112
  %128 = load i8, ptr %127, align 1, !tbaa !21
  %129 = icmp eq i32 %111, 3
  br i1 %129, label %134, label %130

130:                                              ; preds = %126
  %131 = zext i8 %128 to i64
  %132 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %131
  %133 = load i8, ptr %132, align 2, !tbaa !21
  br label %134

134:                                              ; preds = %130, %126
  %135 = phi i8 [ %133, %130 ], [ %128, %126 ]
  %136 = getelementptr inbounds i8, ptr %116, i64 %67
  store i8 %135, ptr %136, align 1, !tbaa !21
  br label %137

137:                                              ; preds = %134, %121, %117
  %138 = shl nsw i64 %112, 1
  %139 = or disjoint i64 %138, 1
  %140 = icmp slt i64 %139, %60
  br i1 %140, label %64, label %62, !llvm.loop !146

141:                                              ; preds = %62, %190
  %142 = phi i64 [ %144, %190 ], [ %112, %62 ]
  %143 = add nsw i64 %142, -1
  %144 = lshr i64 %143, 1
  %145 = load i32, ptr %9, align 8, !tbaa !108
  %146 = icmp ult i32 %145, 2
  br i1 %146, label %147, label %151

147:                                              ; preds = %141
  %148 = load ptr, ptr %0, align 8, !tbaa !110
  %149 = getelementptr inbounds nuw i64, ptr %148, i64 %144
  %150 = load i64, ptr %149, align 8, !tbaa !22
  br label %166

151:                                              ; preds = %141
  %152 = icmp eq i32 %145, 2
  %153 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %152, label %154, label %158

154:                                              ; preds = %151
  %155 = getelementptr inbounds nuw i32, ptr %153, i64 %144
  %156 = load i32, ptr %155, align 4, !tbaa !10
  %157 = sext i32 %156 to i64
  br label %166

158:                                              ; preds = %151
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 %144
  %160 = load i8, ptr %159, align 1, !tbaa !21
  %161 = icmp eq i32 %145, 3
  %162 = zext i8 %160 to i64
  %163 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %162
  %164 = ptrtoint ptr %163 to i64
  %165 = select i1 %161, i64 %162, i64 %164
  br label %166

166:                                              ; preds = %158, %154, %147
  %167 = phi i64 [ %150, %147 ], [ %157, %154 ], [ %165, %158 ]
  %168 = tail call i64 %1(i64 noundef %56, i64 noundef %167) #39
  %169 = icmp sgt i64 %168, -1
  br i1 %169, label %192, label %170

170:                                              ; preds = %166
  %171 = load i32, ptr %9, align 8, !tbaa !108
  %172 = icmp ult i32 %171, 2
  br i1 %172, label %173, label %176

173:                                              ; preds = %170
  %174 = load ptr, ptr %0, align 8, !tbaa !110
  %175 = getelementptr inbounds nuw i64, ptr %174, i64 %142
  store i64 %167, ptr %175, align 8, !tbaa !22
  br label %190

176:                                              ; preds = %170
  switch i32 %171, label %183 [
    i32 2, label %177
    i32 3, label %181
  ]

177:                                              ; preds = %176
  %178 = trunc i64 %167 to i32
  %179 = load ptr, ptr %0, align 8, !tbaa !110
  %180 = getelementptr inbounds nuw i32, ptr %179, i64 %142
  store i32 %178, ptr %180, align 4, !tbaa !10
  br label %190

181:                                              ; preds = %176
  %182 = trunc i64 %167 to i8
  br label %186

183:                                              ; preds = %176
  %184 = inttoptr i64 %167 to ptr
  %185 = load i8, ptr %184, align 1, !tbaa !21
  br label %186

186:                                              ; preds = %183, %181
  %187 = phi i8 [ %182, %181 ], [ %185, %183 ]
  %188 = load ptr, ptr %0, align 8, !tbaa !110
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 %142
  store i8 %187, ptr %189, align 1, !tbaa !21
  br label %190

190:                                              ; preds = %186, %177, %173
  %191 = icmp eq i64 %144, 0
  br i1 %191, label %192, label %141, !llvm.loop !147

192:                                              ; preds = %190, %166, %62, %59
  %193 = phi i64 [ %112, %62 ], [ 0, %59 ], [ %142, %166 ], [ 0, %190 ]
  %194 = load i32, ptr %9, align 8, !tbaa !108
  %195 = icmp ult i32 %194, 2
  br i1 %195, label %196, label %199

196:                                              ; preds = %192
  %197 = load ptr, ptr %0, align 8, !tbaa !110
  %198 = getelementptr inbounds i64, ptr %197, i64 %193
  store i64 %56, ptr %198, align 8, !tbaa !22
  br label %213

199:                                              ; preds = %192
  switch i32 %194, label %206 [
    i32 2, label %200
    i32 3, label %204
  ]

200:                                              ; preds = %199
  %201 = trunc i64 %56 to i32
  %202 = load ptr, ptr %0, align 8, !tbaa !110
  %203 = getelementptr inbounds i32, ptr %202, i64 %193
  store i32 %201, ptr %203, align 4, !tbaa !10
  br label %213

204:                                              ; preds = %199
  %205 = trunc i64 %56 to i8
  br label %209

206:                                              ; preds = %199
  %207 = inttoptr i64 %56 to ptr
  %208 = load i8, ptr %207, align 1, !tbaa !21
  br label %209

209:                                              ; preds = %206, %204
  %210 = phi i8 [ %205, %204 ], [ %208, %206 ]
  %211 = load ptr, ptr %0, align 8, !tbaa !110
  %212 = getelementptr inbounds i8, ptr %211, i64 %193
  store i8 %210, ptr %212, align 1, !tbaa !21
  br label %213

213:                                              ; preds = %209, %200, %196, %54
  ret i64 %57
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = zext i32 %4 to i64
  %6 = icmp sgt i64 %1, 0
  %7 = icmp ne i32 %4, 0
  %8 = select i1 %6, i1 %7, i1 false
  br i1 %8, label %15, label %9

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i32, ptr %10, align 8, !tbaa !108
  %12 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store i32 %11, ptr %13, align 8, !tbaa !108
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 12
  store i32 0, ptr %14, align 4, !tbaa !111
  br label %66

15:                                               ; preds = %2
  %16 = udiv i32 -1, %4
  %17 = zext i32 %16 to i64
  %18 = icmp samesign ugt i64 %1, %17
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call fastcc void @out_of_memory() #52
  unreachable

20:                                               ; preds = %15
  %21 = mul nuw nsw i64 %1, %5
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %23 = load i32, ptr %22, align 8, !tbaa !108
  %24 = icmp samesign ugt i64 %21, 4294967295
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  tail call fastcc void @out_of_memory() #52
  unreachable

26:                                               ; preds = %20
  %27 = icmp ult i32 %23, 2
  %28 = icmp eq i32 %23, 2
  %29 = select i1 %28, i64 2, i64 0
  %30 = select i1 %27, i64 3, i64 %29
  %31 = shl nuw nsw i64 %21, %30
  %32 = icmp samesign ult i64 %31, 65
  br i1 %32, label %33, label %38

33:                                               ; preds = %26
  %34 = add nuw nsw i64 %31, 24
  %35 = tail call fastcc ptr @rt_alloc(i64 noundef %34, i1 noundef zeroext true)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i32 %23, ptr %36, align 8, !tbaa !108
  %37 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store ptr %37, ptr %35, align 8, !tbaa !110
  br label %43

38:                                               ; preds = %26
  %39 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  store i32 %23, ptr %40, align 8, !tbaa !108
  %41 = icmp eq i32 %23, 1
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %31, i1 noundef zeroext %41)
  store ptr %42, ptr %39, align 8, !tbaa !110
  br label %43

43:                                               ; preds = %33, %38
  %44 = phi ptr [ %37, %33 ], [ %42, %38 ]
  %45 = phi ptr [ %35, %33 ], [ %39, %38 ]
  %46 = trunc nuw i64 %21 to i32
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 12
  store i32 %46, ptr %47, align 4, !tbaa !111
  %48 = load i32, ptr %22, align 8, !tbaa !108
  %49 = icmp ult i32 %48, 2
  %50 = icmp eq i32 %48, 2
  %51 = select i1 %50, i64 2, i64 0
  %52 = select i1 %49, i64 3, i64 %51
  %53 = shl nuw nsw i64 %5, %52
  %54 = mul i64 %53, %1
  %55 = load ptr, ptr %0, align 8, !tbaa !110
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr align 1 %55, i64 %53, i1 false)
  %56 = icmp ult i64 %53, %54
  br i1 %56, label %59, label %57

57:                                               ; preds = %59, %43
  %58 = getelementptr inbounds nuw i8, ptr %45, i64 8
  store i32 %46, ptr %58, align 8, !tbaa !112
  br label %66

59:                                               ; preds = %43, %59
  %60 = phi i64 [ %64, %59 ], [ %53, %43 ]
  %61 = getelementptr inbounds nuw i8, ptr %44, i64 %60
  %62 = sub nuw i64 %54, %60
  %63 = tail call i64 @llvm.umin.i64(i64 %60, i64 %62)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %61, ptr align 1 %44, i64 %63, i1 false)
  %64 = shl i64 %60, 1
  %65 = icmp ult i64 %64, %54
  br i1 %65, label %59, label %57, !llvm.loop !148

66:                                               ; preds = %57, %9
  %67 = phi ptr [ %45, %57 ], [ %12, %9 ]
  ret ptr %67
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i32, ptr %2, align 8, !tbaa !112
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i32, ptr %5, align 8, !tbaa !108
  %7 = icmp ult i32 %6, 2
  %8 = icmp eq i32 %6, 2
  %9 = select i1 %8, i64 2, i64 0
  %10 = select i1 %7, i64 3, i64 %9
  %11 = shl nuw nsw i64 %4, %10
  %12 = icmp ne i32 %3, 0
  %13 = icmp samesign ult i64 %11, 65
  %14 = select i1 %12, i1 %13, i1 false
  br i1 %14, label %15, label %20

15:                                               ; preds = %1
  %16 = add nuw nsw i64 %11, 24
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  store i32 %6, ptr %18, align 8, !tbaa !108
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store ptr %19, ptr %17, align 8, !tbaa !110
  br label %29

20:                                               ; preds = %1
  %21 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store i32 %6, ptr %22, align 8, !tbaa !108
  %23 = icmp eq i32 %3, 0
  br i1 %23, label %27, label %24

24:                                               ; preds = %20
  %25 = icmp eq i32 %6, 1
  %26 = tail call fastcc ptr @rt_alloc(i64 noundef %11, i1 noundef zeroext %25)
  store ptr %26, ptr %21, align 8, !tbaa !110
  br label %29

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %21, i64 12
  store i32 %3, ptr %28, align 4, !tbaa !111
  br label %33

29:                                               ; preds = %15, %24
  %30 = phi ptr [ %17, %15 ], [ %21, %24 ]
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 12
  store i32 %3, ptr %31, align 4, !tbaa !111
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 16
  br label %36

33:                                               ; preds = %82, %27
  %34 = phi ptr [ %21, %27 ], [ %30, %82 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store i32 %3, ptr %35, align 8, !tbaa !112
  ret ptr %34

36:                                               ; preds = %29, %82
  %37 = phi i64 [ 0, %29 ], [ %83, %82 ]
  %38 = xor i64 %37, -1
  %39 = add nsw i64 %38, %4
  %40 = load i32, ptr %5, align 8, !tbaa !108
  %41 = icmp ult i32 %40, 2
  br i1 %41, label %42, label %46

42:                                               ; preds = %36
  %43 = load ptr, ptr %0, align 8, !tbaa !110
  %44 = getelementptr inbounds i64, ptr %43, i64 %39
  %45 = load i64, ptr %44, align 8, !tbaa !22
  br label %61

46:                                               ; preds = %36
  %47 = icmp eq i32 %40, 2
  %48 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %47, label %49, label %53

49:                                               ; preds = %46
  %50 = getelementptr inbounds i32, ptr %48, i64 %39
  %51 = load i32, ptr %50, align 4, !tbaa !10
  %52 = sext i32 %51 to i64
  br label %61

53:                                               ; preds = %46
  %54 = getelementptr inbounds i8, ptr %48, i64 %39
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = icmp eq i32 %40, 3
  %57 = zext i8 %55 to i64
  %58 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %57
  %59 = ptrtoint ptr %58 to i64
  %60 = select i1 %56, i64 %57, i64 %59
  br label %61

61:                                               ; preds = %42, %49, %53
  %62 = phi i64 [ %45, %42 ], [ %52, %49 ], [ %60, %53 ]
  %63 = load i32, ptr %32, align 8, !tbaa !108
  %64 = icmp ult i32 %63, 2
  br i1 %64, label %65, label %68

65:                                               ; preds = %61
  %66 = load ptr, ptr %30, align 8, !tbaa !110
  %67 = getelementptr inbounds nuw i64, ptr %66, i64 %37
  store i64 %62, ptr %67, align 8, !tbaa !22
  br label %82

68:                                               ; preds = %61
  switch i32 %63, label %75 [
    i32 2, label %69
    i32 3, label %73
  ]

69:                                               ; preds = %68
  %70 = trunc i64 %62 to i32
  %71 = load ptr, ptr %30, align 8, !tbaa !110
  %72 = getelementptr inbounds nuw i32, ptr %71, i64 %37
  store i32 %70, ptr %72, align 4, !tbaa !10
  br label %82

73:                                               ; preds = %68
  %74 = trunc i64 %62 to i8
  br label %78

75:                                               ; preds = %68
  %76 = inttoptr i64 %62 to ptr
  %77 = load i8, ptr %76, align 1, !tbaa !21
  br label %78

78:                                               ; preds = %75, %73
  %79 = phi i8 [ %74, %73 ], [ %77, %75 ]
  %80 = load ptr, ptr %30, align 8, !tbaa !110
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 %37
  store i8 %79, ptr %81, align 1, !tbaa !21
  br label %82

82:                                               ; preds = %65, %69, %78
  %83 = add nuw nsw i64 %37, 1
  %84 = icmp eq i64 %83, %4
  br i1 %84, label %33, label %36, !llvm.loop !149
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8, !tbaa !112
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i32, ptr %8, align 8, !tbaa !108
  %10 = icmp ne i32 %9, 4
  %11 = icmp ne i64 %4, 0
  %12 = select i1 %10, i1 true, i1 %11
  br i1 %12, label %58, label %13

13:                                               ; preds = %2
  %14 = load ptr, ptr %0, align 8, !tbaa !110
  %15 = add nuw nsw i64 %7, 1
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext false)
  %17 = icmp ugt i32 %6, 32
  br i1 %17, label %18, label %19

18:                                               ; preds = %13
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr readonly align 1 %14, i64 %7, i1 false)
  br label %56

19:                                               ; preds = %13
  %20 = icmp samesign ugt i32 %6, 15
  br i1 %20, label %21, label %26

21:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %7
  %23 = getelementptr inbounds i8, ptr %22, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %23, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %16, ptr noundef nonnull readonly align 1 dereferenceable(16) %14, i64 16, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %16, i64 %7
  %25 = getelementptr inbounds i8, ptr %24, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %25, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %56

26:                                               ; preds = %19
  %27 = icmp samesign ugt i32 %6, 7
  br i1 %27, label %28, label %35

28:                                               ; preds = %26
  %29 = load i64, ptr %14, align 1
  %30 = getelementptr inbounds nuw i8, ptr %14, i64 %7
  %31 = getelementptr inbounds i8, ptr %30, i64 -8
  %32 = load i64, ptr %31, align 1
  store i64 %29, ptr %16, align 1
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 %7
  %34 = getelementptr inbounds i8, ptr %33, i64 -8
  store i64 %32, ptr %34, align 1
  br label %56

35:                                               ; preds = %26
  %36 = icmp samesign ugt i32 %6, 3
  br i1 %36, label %37, label %44

37:                                               ; preds = %35
  %38 = load i32, ptr %14, align 1
  %39 = getelementptr inbounds nuw i8, ptr %14, i64 %7
  %40 = getelementptr inbounds i8, ptr %39, i64 -4
  %41 = load i32, ptr %40, align 1
  store i32 %38, ptr %16, align 1
  %42 = getelementptr inbounds nuw i8, ptr %16, i64 %7
  %43 = getelementptr inbounds i8, ptr %42, i64 -4
  store i32 %41, ptr %43, align 1
  br label %56

44:                                               ; preds = %35
  %45 = icmp eq i32 %6, 0
  br i1 %45, label %56, label %46

46:                                               ; preds = %44
  %47 = lshr i64 %7, 1
  %48 = getelementptr inbounds nuw i8, ptr %14, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !21
  %50 = add nsw i64 %7, -1
  %51 = getelementptr inbounds nuw i8, ptr %14, i64 %50
  %52 = load i8, ptr %51, align 1, !tbaa !21
  %53 = load i8, ptr %14, align 1, !tbaa !21
  store i8 %53, ptr %16, align 1, !tbaa !21
  %54 = getelementptr inbounds nuw i8, ptr %16, i64 %47
  store i8 %49, ptr %54, align 1, !tbaa !21
  %55 = getelementptr inbounds nuw i8, ptr %16, i64 %50
  store i8 %52, ptr %55, align 1, !tbaa !21
  br label %56

56:                                               ; preds = %18, %21, %28, %37, %44, %46
  %57 = getelementptr inbounds nuw i8, ptr %16, i64 %7
  store i8 0, ptr %57, align 1, !tbaa !21
  br label %393

58:                                               ; preds = %2
  switch i32 %6, label %80 [
    i32 1, label %59
    i32 0, label %88
  ]

59:                                               ; preds = %58
  %60 = icmp ult i32 %9, 2
  br i1 %60, label %61, label %64

61:                                               ; preds = %59
  %62 = load ptr, ptr %0, align 8, !tbaa !110
  %63 = load i64, ptr %62, align 8, !tbaa !22
  br label %77

64:                                               ; preds = %59
  %65 = icmp eq i32 %9, 2
  %66 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %65, label %67, label %70

67:                                               ; preds = %64
  %68 = load i32, ptr %66, align 4, !tbaa !10
  %69 = sext i32 %68 to i64
  br label %77

70:                                               ; preds = %64
  %71 = load i8, ptr %66, align 1, !tbaa !21
  %72 = icmp eq i32 %9, 3
  %73 = zext i8 %71 to i64
  %74 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %73
  %75 = ptrtoint ptr %74 to i64
  %76 = select i1 %72, i64 %73, i64 %75
  br label %77

77:                                               ; preds = %61, %67, %70
  %78 = phi i64 [ %63, %61 ], [ %69, %67 ], [ %76, %70 ]
  %79 = inttoptr i64 %78 to ptr
  br label %393

80:                                               ; preds = %58
  %81 = add nsw i64 %7, -1
  %82 = mul i64 %81, %4
  %83 = add i64 %82, 1
  %84 = icmp ult i32 %9, 2
  %85 = icmp eq i32 %9, 2
  %86 = icmp eq i32 %9, 3
  %87 = load ptr, ptr %0, align 8, !tbaa !110
  br label %108

88:                                               ; preds = %58
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %200

90:                                               ; preds = %195
  %91 = tail call fastcc ptr @rt_alloc(i64 noundef %197, i1 noundef zeroext false)
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %203

108:                                              ; preds = %80, %195
  %109 = phi i64 [ 0, %80 ], [ %198, %195 ]
  %110 = phi i64 [ %83, %80 ], [ %197, %195 ]
  br i1 %84, label %111, label %114

111:                                              ; preds = %108
  %112 = getelementptr inbounds nuw i64, ptr %87, i64 %109
  %113 = load i64, ptr %112, align 8, !tbaa !22
  br label %126

114:                                              ; preds = %108
  br i1 %85, label %115, label %119

115:                                              ; preds = %114
  %116 = getelementptr inbounds nuw i32, ptr %87, i64 %109
  %117 = load i32, ptr %116, align 4, !tbaa !10
  %118 = sext i32 %117 to i64
  br label %126

119:                                              ; preds = %114
  %120 = getelementptr inbounds nuw i8, ptr %87, i64 %109
  %121 = load i8, ptr %120, align 1, !tbaa !21
  %122 = zext i8 %121 to i64
  %123 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %122
  %124 = ptrtoint ptr %123 to i64
  %125 = select i1 %86, i64 %122, i64 %124
  br label %126

126:                                              ; preds = %111, %115, %119
  %127 = phi i64 [ %113, %111 ], [ %118, %115 ], [ %125, %119 ]
  %128 = inttoptr i64 %127 to ptr
  %129 = load i8, ptr %128, align 1, !tbaa !21
  %130 = icmp eq i8 %129, 0
  br i1 %130, label %195, label %131

131:                                              ; preds = %126
  %132 = getelementptr inbounds nuw i8, ptr %128, i64 1
  %133 = load i8, ptr %132, align 1, !tbaa !21
  %134 = icmp eq i8 %133, 0
  br i1 %134, label %195, label %135

135:                                              ; preds = %131
  %136 = getelementptr inbounds nuw i8, ptr %128, i64 2
  %137 = load i8, ptr %136, align 1, !tbaa !21
  %138 = icmp eq i8 %137, 0
  br i1 %138, label %195, label %139

139:                                              ; preds = %135
  %140 = getelementptr inbounds nuw i8, ptr %128, i64 3
  %141 = load i8, ptr %140, align 1, !tbaa !21
  %142 = icmp eq i8 %141, 0
  br i1 %142, label %195, label %143

143:                                              ; preds = %139
  %144 = getelementptr inbounds nuw i8, ptr %128, i64 4
  %145 = load i8, ptr %144, align 1, !tbaa !21
  %146 = icmp eq i8 %145, 0
  br i1 %146, label %195, label %147

147:                                              ; preds = %143
  %148 = getelementptr inbounds nuw i8, ptr %128, i64 5
  %149 = load i8, ptr %148, align 1, !tbaa !21
  %150 = icmp eq i8 %149, 0
  br i1 %150, label %195, label %151

151:                                              ; preds = %147
  %152 = getelementptr inbounds nuw i8, ptr %128, i64 6
  %153 = load i8, ptr %152, align 1, !tbaa !21
  %154 = icmp eq i8 %153, 0
  br i1 %154, label %195, label %155

155:                                              ; preds = %151
  %156 = getelementptr inbounds nuw i8, ptr %128, i64 7
  %157 = load i8, ptr %156, align 1, !tbaa !21
  %158 = icmp eq i8 %157, 0
  br i1 %158, label %195, label %159

159:                                              ; preds = %155
  %160 = getelementptr inbounds nuw i8, ptr %128, i64 8
  %161 = load i8, ptr %160, align 1, !tbaa !21
  %162 = icmp eq i8 %161, 0
  br i1 %162, label %195, label %163

163:                                              ; preds = %159
  %164 = getelementptr inbounds nuw i8, ptr %128, i64 9
  %165 = load i8, ptr %164, align 1, !tbaa !21
  %166 = icmp eq i8 %165, 0
  br i1 %166, label %195, label %167

167:                                              ; preds = %163
  %168 = getelementptr inbounds nuw i8, ptr %128, i64 10
  %169 = load i8, ptr %168, align 1, !tbaa !21
  %170 = icmp eq i8 %169, 0
  br i1 %170, label %195, label %171

171:                                              ; preds = %167
  %172 = getelementptr inbounds nuw i8, ptr %128, i64 11
  %173 = load i8, ptr %172, align 1, !tbaa !21
  %174 = icmp eq i8 %173, 0
  br i1 %174, label %195, label %175

175:                                              ; preds = %171
  %176 = getelementptr inbounds nuw i8, ptr %128, i64 12
  %177 = load i8, ptr %176, align 1, !tbaa !21
  %178 = icmp eq i8 %177, 0
  br i1 %178, label %195, label %179

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr %128, i64 13
  %181 = load i8, ptr %180, align 1, !tbaa !21
  %182 = icmp eq i8 %181, 0
  br i1 %182, label %195, label %183

183:                                              ; preds = %179
  %184 = getelementptr inbounds nuw i8, ptr %128, i64 14
  %185 = load i8, ptr %184, align 1, !tbaa !21
  %186 = icmp eq i8 %185, 0
  br i1 %186, label %195, label %187

187:                                              ; preds = %183
  %188 = getelementptr inbounds nuw i8, ptr %128, i64 15
  %189 = load i8, ptr %188, align 1, !tbaa !21
  %190 = icmp eq i8 %189, 0
  br i1 %190, label %195, label %191

191:                                              ; preds = %187
  %192 = getelementptr inbounds nuw i8, ptr %128, i64 16
  %193 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %192) #39
  %194 = add i64 %193, 16
  br label %195

195:                                              ; preds = %126, %131, %135, %139, %143, %147, %151, %155, %159, %163, %167, %171, %175, %179, %183, %187, %191
  %196 = phi i64 [ %194, %191 ], [ 0, %126 ], [ 1, %131 ], [ 2, %135 ], [ 3, %139 ], [ 4, %143 ], [ 5, %147 ], [ 6, %151 ], [ 7, %155 ], [ 8, %159 ], [ 9, %163 ], [ 10, %167 ], [ 11, %171 ], [ 12, %175 ], [ 13, %179 ], [ 14, %183 ], [ 15, %187 ]
  %197 = add i64 %196, %110
  %198 = add nuw nsw i64 %109, 1
  %199 = icmp eq i64 %198, %7
  br i1 %199, label %90, label %108, !llvm.loop !150

200:                                              ; preds = %389, %88
  %201 = phi ptr [ %89, %88 ], [ %91, %389 ]
  %202 = phi ptr [ %89, %88 ], [ %390, %389 ]
  store i8 0, ptr %202, align 1, !tbaa !21
  br label %393

203:                                              ; preds = %90, %389
  %204 = phi i64 [ 0, %90 ], [ %391, %389 ]
  %205 = phi ptr [ %91, %90 ], [ %390, %389 ]
  %206 = icmp ne i64 %204, 0
  %207 = select i1 %206, i1 %11, i1 false
  br i1 %207, label %208, label %278

208:                                              ; preds = %203
  %209 = load i8, ptr %1, align 1, !tbaa !21
  %210 = icmp eq i8 %209, 0
  br i1 %210, label %275, label %211

211:                                              ; preds = %208
  store i8 %209, ptr %205, align 1, !tbaa !21
  %212 = load i8, ptr %92, align 1, !tbaa !21
  %213 = icmp eq i8 %212, 0
  br i1 %213, label %275, label %214

214:                                              ; preds = %211
  %215 = getelementptr inbounds nuw i8, ptr %205, i64 1
  store i8 %212, ptr %215, align 1, !tbaa !21
  %216 = load i8, ptr %93, align 1, !tbaa !21
  %217 = icmp eq i8 %216, 0
  br i1 %217, label %275, label %218

218:                                              ; preds = %214
  %219 = getelementptr inbounds nuw i8, ptr %205, i64 2
  store i8 %216, ptr %219, align 1, !tbaa !21
  %220 = load i8, ptr %94, align 1, !tbaa !21
  %221 = icmp eq i8 %220, 0
  br i1 %221, label %275, label %222

222:                                              ; preds = %218
  %223 = getelementptr inbounds nuw i8, ptr %205, i64 3
  store i8 %220, ptr %223, align 1, !tbaa !21
  %224 = load i8, ptr %95, align 1, !tbaa !21
  %225 = icmp eq i8 %224, 0
  br i1 %225, label %275, label %226

226:                                              ; preds = %222
  %227 = getelementptr inbounds nuw i8, ptr %205, i64 4
  store i8 %224, ptr %227, align 1, !tbaa !21
  %228 = load i8, ptr %96, align 1, !tbaa !21
  %229 = icmp eq i8 %228, 0
  br i1 %229, label %275, label %230

230:                                              ; preds = %226
  %231 = getelementptr inbounds nuw i8, ptr %205, i64 5
  store i8 %228, ptr %231, align 1, !tbaa !21
  %232 = load i8, ptr %97, align 1, !tbaa !21
  %233 = icmp eq i8 %232, 0
  br i1 %233, label %275, label %234

234:                                              ; preds = %230
  %235 = getelementptr inbounds nuw i8, ptr %205, i64 6
  store i8 %232, ptr %235, align 1, !tbaa !21
  %236 = load i8, ptr %98, align 1, !tbaa !21
  %237 = icmp eq i8 %236, 0
  br i1 %237, label %275, label %238

238:                                              ; preds = %234
  %239 = getelementptr inbounds nuw i8, ptr %205, i64 7
  store i8 %236, ptr %239, align 1, !tbaa !21
  %240 = load i8, ptr %99, align 1, !tbaa !21
  %241 = icmp eq i8 %240, 0
  br i1 %241, label %275, label %242

242:                                              ; preds = %238
  %243 = getelementptr inbounds nuw i8, ptr %205, i64 8
  store i8 %240, ptr %243, align 1, !tbaa !21
  %244 = load i8, ptr %100, align 1, !tbaa !21
  %245 = icmp eq i8 %244, 0
  br i1 %245, label %275, label %246

246:                                              ; preds = %242
  %247 = getelementptr inbounds nuw i8, ptr %205, i64 9
  store i8 %244, ptr %247, align 1, !tbaa !21
  %248 = load i8, ptr %101, align 1, !tbaa !21
  %249 = icmp eq i8 %248, 0
  br i1 %249, label %275, label %250

250:                                              ; preds = %246
  %251 = getelementptr inbounds nuw i8, ptr %205, i64 10
  store i8 %248, ptr %251, align 1, !tbaa !21
  %252 = load i8, ptr %102, align 1, !tbaa !21
  %253 = icmp eq i8 %252, 0
  br i1 %253, label %275, label %254

254:                                              ; preds = %250
  %255 = getelementptr inbounds nuw i8, ptr %205, i64 11
  store i8 %252, ptr %255, align 1, !tbaa !21
  %256 = load i8, ptr %103, align 1, !tbaa !21
  %257 = icmp eq i8 %256, 0
  br i1 %257, label %275, label %258

258:                                              ; preds = %254
  %259 = getelementptr inbounds nuw i8, ptr %205, i64 12
  store i8 %256, ptr %259, align 1, !tbaa !21
  %260 = load i8, ptr %104, align 1, !tbaa !21
  %261 = icmp eq i8 %260, 0
  br i1 %261, label %275, label %262

262:                                              ; preds = %258
  %263 = getelementptr inbounds nuw i8, ptr %205, i64 13
  store i8 %260, ptr %263, align 1, !tbaa !21
  %264 = load i8, ptr %105, align 1, !tbaa !21
  %265 = icmp eq i8 %264, 0
  br i1 %265, label %275, label %266

266:                                              ; preds = %262
  %267 = getelementptr inbounds nuw i8, ptr %205, i64 14
  store i8 %264, ptr %267, align 1, !tbaa !21
  %268 = load i8, ptr %106, align 1, !tbaa !21
  %269 = icmp eq i8 %268, 0
  br i1 %269, label %275, label %270

270:                                              ; preds = %266
  %271 = getelementptr inbounds nuw i8, ptr %205, i64 15
  store i8 %268, ptr %271, align 1, !tbaa !21
  %272 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %107) #39
  %273 = getelementptr inbounds nuw i8, ptr %205, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %273, ptr nonnull readonly align 1 %107, i64 %272, i1 false)
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 %272
  br label %278

275:                                              ; preds = %266, %262, %258, %254, %250, %246, %242, %238, %234, %230, %226, %222, %218, %214, %211, %208
  %276 = phi i64 [ 0, %208 ], [ 1, %211 ], [ 2, %214 ], [ 3, %218 ], [ 4, %222 ], [ 5, %226 ], [ 6, %230 ], [ 7, %234 ], [ 8, %238 ], [ 9, %242 ], [ 10, %246 ], [ 11, %250 ], [ 12, %254 ], [ 13, %258 ], [ 14, %262 ], [ 15, %266 ]
  %277 = getelementptr inbounds nuw i8, ptr %205, i64 %276
  br label %278

278:                                              ; preds = %275, %270, %203
  %279 = phi ptr [ %205, %203 ], [ %274, %270 ], [ %277, %275 ]
  %280 = load i32, ptr %8, align 8, !tbaa !108
  %281 = icmp ult i32 %280, 2
  br i1 %281, label %282, label %286

282:                                              ; preds = %278
  %283 = load ptr, ptr %0, align 8, !tbaa !110
  %284 = getelementptr inbounds nuw i64, ptr %283, i64 %204
  %285 = load i64, ptr %284, align 8, !tbaa !22
  br label %301

286:                                              ; preds = %278
  %287 = icmp eq i32 %280, 2
  %288 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %287, label %289, label %293

289:                                              ; preds = %286
  %290 = getelementptr inbounds nuw i32, ptr %288, i64 %204
  %291 = load i32, ptr %290, align 4, !tbaa !10
  %292 = sext i32 %291 to i64
  br label %301

293:                                              ; preds = %286
  %294 = getelementptr inbounds nuw i8, ptr %288, i64 %204
  %295 = load i8, ptr %294, align 1, !tbaa !21
  %296 = icmp eq i32 %280, 3
  %297 = zext i8 %295 to i64
  %298 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %297
  %299 = ptrtoint ptr %298 to i64
  %300 = select i1 %296, i64 %297, i64 %299
  br label %301

301:                                              ; preds = %282, %289, %293
  %302 = phi i64 [ %285, %282 ], [ %292, %289 ], [ %300, %293 ]
  %303 = inttoptr i64 %302 to ptr
  %304 = load i8, ptr %303, align 1, !tbaa !21
  %305 = icmp eq i8 %304, 0
  br i1 %305, label %386, label %306

306:                                              ; preds = %301
  store i8 %304, ptr %279, align 1, !tbaa !21
  %307 = getelementptr inbounds nuw i8, ptr %303, i64 1
  %308 = load i8, ptr %307, align 1, !tbaa !21
  %309 = icmp eq i8 %308, 0
  br i1 %309, label %386, label %310

310:                                              ; preds = %306
  %311 = getelementptr inbounds nuw i8, ptr %279, i64 1
  store i8 %308, ptr %311, align 1, !tbaa !21
  %312 = getelementptr inbounds nuw i8, ptr %303, i64 2
  %313 = load i8, ptr %312, align 1, !tbaa !21
  %314 = icmp eq i8 %313, 0
  br i1 %314, label %386, label %315

315:                                              ; preds = %310
  %316 = getelementptr inbounds nuw i8, ptr %279, i64 2
  store i8 %313, ptr %316, align 1, !tbaa !21
  %317 = getelementptr inbounds nuw i8, ptr %303, i64 3
  %318 = load i8, ptr %317, align 1, !tbaa !21
  %319 = icmp eq i8 %318, 0
  br i1 %319, label %386, label %320

320:                                              ; preds = %315
  %321 = getelementptr inbounds nuw i8, ptr %279, i64 3
  store i8 %318, ptr %321, align 1, !tbaa !21
  %322 = getelementptr inbounds nuw i8, ptr %303, i64 4
  %323 = load i8, ptr %322, align 1, !tbaa !21
  %324 = icmp eq i8 %323, 0
  br i1 %324, label %386, label %325

325:                                              ; preds = %320
  %326 = getelementptr inbounds nuw i8, ptr %279, i64 4
  store i8 %323, ptr %326, align 1, !tbaa !21
  %327 = getelementptr inbounds nuw i8, ptr %303, i64 5
  %328 = load i8, ptr %327, align 1, !tbaa !21
  %329 = icmp eq i8 %328, 0
  br i1 %329, label %386, label %330

330:                                              ; preds = %325
  %331 = getelementptr inbounds nuw i8, ptr %279, i64 5
  store i8 %328, ptr %331, align 1, !tbaa !21
  %332 = getelementptr inbounds nuw i8, ptr %303, i64 6
  %333 = load i8, ptr %332, align 1, !tbaa !21
  %334 = icmp eq i8 %333, 0
  br i1 %334, label %386, label %335

335:                                              ; preds = %330
  %336 = getelementptr inbounds nuw i8, ptr %279, i64 6
  store i8 %333, ptr %336, align 1, !tbaa !21
  %337 = getelementptr inbounds nuw i8, ptr %303, i64 7
  %338 = load i8, ptr %337, align 1, !tbaa !21
  %339 = icmp eq i8 %338, 0
  br i1 %339, label %386, label %340

340:                                              ; preds = %335
  %341 = getelementptr inbounds nuw i8, ptr %279, i64 7
  store i8 %338, ptr %341, align 1, !tbaa !21
  %342 = getelementptr inbounds nuw i8, ptr %303, i64 8
  %343 = load i8, ptr %342, align 1, !tbaa !21
  %344 = icmp eq i8 %343, 0
  br i1 %344, label %386, label %345

345:                                              ; preds = %340
  %346 = getelementptr inbounds nuw i8, ptr %279, i64 8
  store i8 %343, ptr %346, align 1, !tbaa !21
  %347 = getelementptr inbounds nuw i8, ptr %303, i64 9
  %348 = load i8, ptr %347, align 1, !tbaa !21
  %349 = icmp eq i8 %348, 0
  br i1 %349, label %386, label %350

350:                                              ; preds = %345
  %351 = getelementptr inbounds nuw i8, ptr %279, i64 9
  store i8 %348, ptr %351, align 1, !tbaa !21
  %352 = getelementptr inbounds nuw i8, ptr %303, i64 10
  %353 = load i8, ptr %352, align 1, !tbaa !21
  %354 = icmp eq i8 %353, 0
  br i1 %354, label %386, label %355

355:                                              ; preds = %350
  %356 = getelementptr inbounds nuw i8, ptr %279, i64 10
  store i8 %353, ptr %356, align 1, !tbaa !21
  %357 = getelementptr inbounds nuw i8, ptr %303, i64 11
  %358 = load i8, ptr %357, align 1, !tbaa !21
  %359 = icmp eq i8 %358, 0
  br i1 %359, label %386, label %360

360:                                              ; preds = %355
  %361 = getelementptr inbounds nuw i8, ptr %279, i64 11
  store i8 %358, ptr %361, align 1, !tbaa !21
  %362 = getelementptr inbounds nuw i8, ptr %303, i64 12
  %363 = load i8, ptr %362, align 1, !tbaa !21
  %364 = icmp eq i8 %363, 0
  br i1 %364, label %386, label %365

365:                                              ; preds = %360
  %366 = getelementptr inbounds nuw i8, ptr %279, i64 12
  store i8 %363, ptr %366, align 1, !tbaa !21
  %367 = getelementptr inbounds nuw i8, ptr %303, i64 13
  %368 = load i8, ptr %367, align 1, !tbaa !21
  %369 = icmp eq i8 %368, 0
  br i1 %369, label %386, label %370

370:                                              ; preds = %365
  %371 = getelementptr inbounds nuw i8, ptr %279, i64 13
  store i8 %368, ptr %371, align 1, !tbaa !21
  %372 = getelementptr inbounds nuw i8, ptr %303, i64 14
  %373 = load i8, ptr %372, align 1, !tbaa !21
  %374 = icmp eq i8 %373, 0
  br i1 %374, label %386, label %375

375:                                              ; preds = %370
  %376 = getelementptr inbounds nuw i8, ptr %279, i64 14
  store i8 %373, ptr %376, align 1, !tbaa !21
  %377 = getelementptr inbounds nuw i8, ptr %303, i64 15
  %378 = load i8, ptr %377, align 1, !tbaa !21
  %379 = icmp eq i8 %378, 0
  br i1 %379, label %386, label %380

380:                                              ; preds = %375
  %381 = getelementptr inbounds nuw i8, ptr %279, i64 15
  store i8 %378, ptr %381, align 1, !tbaa !21
  %382 = getelementptr inbounds nuw i8, ptr %303, i64 16
  %383 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %382) #39
  %384 = getelementptr inbounds nuw i8, ptr %279, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %384, ptr nonnull readonly align 1 %382, i64 %383, i1 false)
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 %383
  br label %389

386:                                              ; preds = %375, %370, %365, %360, %355, %350, %345, %340, %335, %330, %325, %320, %315, %310, %306, %301
  %387 = phi i64 [ 0, %301 ], [ 1, %306 ], [ 2, %310 ], [ 3, %315 ], [ 4, %320 ], [ 5, %325 ], [ 6, %330 ], [ 7, %335 ], [ 8, %340 ], [ 9, %345 ], [ 10, %350 ], [ 11, %355 ], [ 12, %360 ], [ 13, %365 ], [ 14, %370 ], [ 15, %375 ]
  %388 = getelementptr inbounds nuw i8, ptr %279, i64 %387
  br label %389

389:                                              ; preds = %380, %386
  %390 = phi ptr [ %385, %380 ], [ %388, %386 ]
  %391 = add nuw nsw i64 %204, 1
  %392 = icmp eq i64 %391, %7
  br i1 %392, label %200, label %203, !llvm.loop !151

393:                                              ; preds = %200, %77, %56
  %394 = phi ptr [ %79, %77 ], [ %201, %200 ], [ %16, %56 ]
  ret ptr %394
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_top(ptr noundef readonly captures(address) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = or i64 %1, 4
  %5 = tail call ptr @rt_list_sort(ptr noundef %0, ptr noundef %0, i64 noundef %4)
  %6 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %7 = tail call ptr @rt_list_slice(ptr noundef %5, i64 noundef 0, i64 noundef %6)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_best(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i32, ptr %6, align 8, !tbaa !112
  %8 = zext i32 %7 to i64
  switch i32 %7, label %9 [
    i32 0, label %16
    i32 1, label %17
  ]

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i32, ptr %10, align 8, !tbaa !108
  %12 = icmp ult i32 %11, 2
  %13 = icmp eq i32 %11, 2
  %14 = icmp eq i32 %11, 3
  %15 = load ptr, ptr %1, align 8, !tbaa !110
  br label %43

16:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.18, i32 noundef %4) #52
  unreachable

17:                                               ; preds = %113, %5
  %18 = phi i64 [ 0, %5 ], [ %118, %113 ]
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %20 = load i32, ptr %19, align 8, !tbaa !108
  %21 = icmp ult i32 %20, 2
  br i1 %21, label %22, label %26

22:                                               ; preds = %17
  %23 = load ptr, ptr %0, align 8, !tbaa !110
  %24 = getelementptr inbounds nuw i64, ptr %23, i64 %18
  %25 = load i64, ptr %24, align 8, !tbaa !22
  br label %41

26:                                               ; preds = %17
  %27 = icmp eq i32 %20, 2
  %28 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %27, label %29, label %33

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i32, ptr %28, i64 %18
  %31 = load i32, ptr %30, align 4, !tbaa !10
  %32 = sext i32 %31 to i64
  br label %41

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw i8, ptr %28, i64 %18
  %35 = load i8, ptr %34, align 1, !tbaa !21
  %36 = icmp eq i32 %20, 3
  %37 = zext i8 %35 to i64
  %38 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %37
  %39 = ptrtoint ptr %38 to i64
  %40 = select i1 %36, i64 %37, i64 %39
  br label %41

41:                                               ; preds = %22, %29, %33
  %42 = phi i64 [ %25, %22 ], [ %32, %29 ], [ %40, %33 ]
  ret i64 %42

43:                                               ; preds = %9, %113
  %44 = phi i64 [ 1, %9 ], [ %119, %113 ]
  %45 = phi i64 [ 0, %9 ], [ %118, %113 ]
  br i1 %12, label %47, label %46

46:                                               ; preds = %43
  br i1 %13, label %52, label %59

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i64, ptr %15, i64 %44
  %49 = load i64, ptr %48, align 8, !tbaa !22
  %50 = getelementptr inbounds nuw i64, ptr %15, i64 %45
  %51 = load i64, ptr %50, align 8, !tbaa !22
  br label %72

52:                                               ; preds = %46
  %53 = getelementptr inbounds nuw i32, ptr %15, i64 %44
  %54 = load i32, ptr %53, align 4, !tbaa !10
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds nuw i32, ptr %15, i64 %45
  %57 = load i32, ptr %56, align 4, !tbaa !10
  %58 = sext i32 %57 to i64
  br label %72

59:                                               ; preds = %46
  %60 = getelementptr inbounds nuw i8, ptr %15, i64 %44
  %61 = load i8, ptr %60, align 1, !tbaa !21
  %62 = zext i8 %61 to i64
  %63 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %62
  %64 = ptrtoint ptr %63 to i64
  %65 = select i1 %14, i64 %62, i64 %64
  %66 = getelementptr inbounds nuw i8, ptr %15, i64 %45
  %67 = load i8, ptr %66, align 1, !tbaa !21
  %68 = zext i8 %67 to i64
  %69 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %68
  %70 = ptrtoint ptr %69 to i64
  %71 = select i1 %14, i64 %68, i64 %70
  br label %72

72:                                               ; preds = %47, %52, %59
  %73 = phi i64 [ %49, %47 ], [ %55, %52 ], [ %65, %59 ]
  %74 = phi i64 [ %51, %47 ], [ %58, %52 ], [ %71, %59 ]
  switch i64 %2, label %111 [
    i64 2, label %75
    i64 1, label %103
  ]

75:                                               ; preds = %72
  %76 = inttoptr i64 %73 to ptr
  %77 = inttoptr i64 %74 to ptr
  %78 = icmp eq i64 %73, %74
  br i1 %78, label %113, label %79

79:                                               ; preds = %75
  %80 = load i8, ptr %76, align 1, !tbaa !21
  %81 = zext i8 %80 to i32
  %82 = load i8, ptr %77, align 1, !tbaa !21
  %83 = zext i8 %82 to i32
  %84 = sub nsw i32 %81, %83
  %85 = icmp ne i32 %84, 0
  %86 = icmp eq i8 %82, 0
  %87 = or i1 %86, %85
  br i1 %87, label %113, label %88

88:                                               ; preds = %79
  %89 = getelementptr inbounds nuw i8, ptr %76, i64 1
  %90 = load i8, ptr %89, align 1, !tbaa !21
  %91 = zext i8 %90 to i32
  %92 = getelementptr inbounds nuw i8, ptr %77, i64 1
  %93 = load i8, ptr %92, align 1, !tbaa !21
  %94 = zext i8 %93 to i32
  %95 = sub nsw i32 %91, %94
  %96 = icmp ne i32 %95, 0
  %97 = icmp eq i8 %93, 0
  %98 = or i1 %97, %96
  br i1 %98, label %113, label %99

99:                                               ; preds = %88
  %100 = getelementptr inbounds nuw i8, ptr %76, i64 2
  %101 = getelementptr inbounds nuw i8, ptr %77, i64 2
  %102 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %100, ptr noundef nonnull readonly %101)
  br label %113

103:                                              ; preds = %72
  %104 = bitcast i64 %73 to double
  %105 = bitcast i64 %74 to double
  %106 = fcmp ogt double %104, %105
  %107 = zext i1 %106 to i32
  %108 = fcmp olt double %104, %105
  %109 = sext i1 %108 to i32
  %110 = add nsw i32 %109, %107
  br label %113

111:                                              ; preds = %72
  %112 = tail call i32 @llvm.scmp.i32.i64(i64 %73, i64 %74)
  br label %113

113:                                              ; preds = %75, %79, %88, %99, %103, %111
  %114 = phi i32 [ %112, %111 ], [ %110, %103 ], [ 0, %75 ], [ %84, %79 ], [ %102, %99 ], [ %95, %88 ]
  %115 = sext i32 %114 to i64
  %116 = mul nsw i64 %3, %115
  %117 = icmp sgt i64 %116, 0
  %118 = select i1 %117, i64 %44, i64 %45
  %119 = add nuw nsw i64 %44, 1
  %120 = icmp eq i64 %119, %8
  br i1 %120, label %17, label %43, !llvm.loop !152
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.19, i32 noundef %2) #52
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #26 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i32, ptr %2, align 8, !tbaa !112
  %4 = zext i32 %3 to i64
  %5 = icmp eq i32 %3, 0
  br i1 %5, label %13, label %6

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load i32, ptr %7, align 8, !tbaa !108
  %9 = icmp ult i32 %8, 2
  %10 = icmp eq i32 %8, 2
  %11 = icmp eq i32 %8, 3
  %12 = load ptr, ptr %0, align 8, !tbaa !110
  br label %15

13:                                               ; preds = %33, %1
  %14 = phi i64 [ 0, %1 ], [ %37, %33 ]
  ret i64 %14

15:                                               ; preds = %6, %33
  %16 = phi i64 [ 0, %6 ], [ %38, %33 ]
  %17 = phi i64 [ 0, %6 ], [ %37, %33 ]
  br i1 %9, label %18, label %21

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i64, ptr %12, i64 %16
  %20 = load i64, ptr %19, align 8, !tbaa !22
  br label %33

21:                                               ; preds = %15
  br i1 %10, label %22, label %26

22:                                               ; preds = %21
  %23 = getelementptr inbounds nuw i32, ptr %12, i64 %16
  %24 = load i32, ptr %23, align 4, !tbaa !10
  %25 = sext i32 %24 to i64
  br label %33

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr %12, i64 %16
  %28 = load i8, ptr %27, align 1, !tbaa !21
  %29 = zext i8 %28 to i64
  %30 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %29
  %31 = ptrtoint ptr %30 to i64
  %32 = select i1 %11, i64 %29, i64 %31
  br label %33

33:                                               ; preds = %18, %22, %26
  %34 = phi i64 [ %20, %18 ], [ %25, %22 ], [ %32, %26 ]
  %35 = icmp ne i64 %34, 0
  %36 = zext i1 %35 to i64
  %37 = add nuw nsw i64 %17, %36
  %38 = add nuw nsw i64 %16, 1
  %39 = icmp eq i64 %38, %4
  br i1 %39, label %13, label %15, !llvm.loop !153
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.20, i32 noundef %4) #52
  unreachable

8:                                                ; preds = %5
  %9 = icmp sgt i64 %2, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = icmp sgt i64 %0, %1
  br i1 %11, label %27, label %14

12:                                               ; preds = %8
  %13 = icmp slt i64 %0, %1
  br i1 %13, label %27, label %14

14:                                               ; preds = %12, %10
  %15 = sub i64 %1, %0
  %16 = sub i64 %0, %1
  %17 = select i1 %9, i64 %15, i64 %16
  %18 = icmp eq i64 %3, 0
  br i1 %18, label %19, label %22

19:                                               ; preds = %14
  %20 = add i64 %17, -1
  %21 = icmp eq i64 %17, 0
  br i1 %21, label %27, label %22

22:                                               ; preds = %19, %14
  %23 = phi i64 [ %17, %14 ], [ %20, %19 ]
  %24 = tail call i64 @llvm.abs.i64(i64 %2, i1 false)
  %25 = udiv i64 %23, %24
  %26 = add nsw i64 %25, 1
  br label %27

27:                                               ; preds = %22, %19, %10, %12
  %28 = phi i64 [ 0, %10 ], [ 0, %12 ], [ %26, %22 ], [ 0, %19 ]
  ret i64 %28
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_range(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.20, i32 noundef %4) #52
  unreachable

8:                                                ; preds = %5
  %9 = icmp sgt i64 %2, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = icmp sgt i64 %0, %1
  br i1 %11, label %32, label %14

12:                                               ; preds = %8
  %13 = icmp slt i64 %0, %1
  br i1 %13, label %32, label %14

14:                                               ; preds = %12, %10
  %15 = sub i64 %1, %0
  %16 = sub i64 %0, %1
  %17 = select i1 %9, i64 %15, i64 %16
  %18 = icmp eq i64 %3, 0
  br i1 %18, label %19, label %22

19:                                               ; preds = %14
  %20 = add i64 %17, -1
  %21 = icmp eq i64 %17, 0
  br i1 %21, label %32, label %22

22:                                               ; preds = %14, %19
  %23 = phi i64 [ %17, %14 ], [ %20, %19 ]
  %24 = tail call i64 @llvm.abs.i64(i64 %2, i1 false)
  %25 = udiv i64 %23, %24
  %26 = add nsw i64 %25, 1
  %27 = icmp ugt i64 %26, 576460752303423487
  br i1 %27, label %28, label %29

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #52
  unreachable

29:                                               ; preds = %22
  %30 = icmp sgt i64 %25, 4294967294
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #52
  unreachable

32:                                               ; preds = %19, %12, %10, %29
  %33 = phi i64 [ %26, %29 ], [ 0, %10 ], [ 0, %12 ], [ 0, %19 ]
  %34 = add i64 %1, 2147483648
  %35 = add i64 %0, 2147483648
  %36 = or i64 %34, %35
  %37 = icmp ult i64 %36, 4294967296
  %38 = select i1 %37, i32 2, i32 0
  %39 = select i1 %37, i64 2, i64 3
  %40 = shl nuw nsw i64 %33, %39
  %41 = icmp ne i64 %33, 0
  %42 = icmp samesign ult i64 %40, 65
  %43 = select i1 %41, i1 %42, i1 false
  br i1 %43, label %44, label %49

44:                                               ; preds = %32
  %45 = add nuw nsw i64 %40, 24
  %46 = tail call fastcc ptr @rt_alloc(i64 noundef %45, i1 noundef zeroext true)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store i32 %38, ptr %47, align 8, !tbaa !108
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 24
  store ptr %48, ptr %46, align 8, !tbaa !110
  br label %57

49:                                               ; preds = %32
  %50 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  store i32 %38, ptr %51, align 8, !tbaa !108
  %52 = icmp eq i64 %33, 0
  br i1 %52, label %55, label %53

53:                                               ; preds = %49
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef zeroext false)
  store ptr %54, ptr %50, align 8, !tbaa !110
  br label %57

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr %50, i64 12
  store i32 0, ptr %56, align 4, !tbaa !111
  br label %62

57:                                               ; preds = %44, %53
  %58 = phi ptr [ %46, %44 ], [ %50, %53 ]
  %59 = trunc nuw i64 %33 to i32
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 12
  store i32 %59, ptr %60, align 4, !tbaa !111
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 16
  br label %66

62:                                               ; preds = %89, %55
  %63 = phi i32 [ 0, %55 ], [ %59, %89 ]
  %64 = phi ptr [ %50, %55 ], [ %58, %89 ]
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8
  store i32 %63, ptr %65, align 8, !tbaa !112
  ret ptr %64

66:                                               ; preds = %57, %89
  %67 = phi i64 [ 0, %57 ], [ %90, %89 ]
  %68 = mul nsw i64 %67, %2
  %69 = add nsw i64 %68, %0
  %70 = load i32, ptr %61, align 8, !tbaa !108
  %71 = icmp ult i32 %70, 2
  br i1 %71, label %72, label %75

72:                                               ; preds = %66
  %73 = load ptr, ptr %58, align 8, !tbaa !110
  %74 = getelementptr inbounds nuw i64, ptr %73, i64 %67
  store i64 %69, ptr %74, align 8, !tbaa !22
  br label %89

75:                                               ; preds = %66
  switch i32 %70, label %82 [
    i32 2, label %76
    i32 3, label %80
  ]

76:                                               ; preds = %75
  %77 = trunc i64 %69 to i32
  %78 = load ptr, ptr %58, align 8, !tbaa !110
  %79 = getelementptr inbounds nuw i32, ptr %78, i64 %67
  store i32 %77, ptr %79, align 4, !tbaa !10
  br label %89

80:                                               ; preds = %75
  %81 = trunc i64 %69 to i8
  br label %85

82:                                               ; preds = %75
  %83 = inttoptr i64 %69 to ptr
  %84 = load i8, ptr %83, align 1, !tbaa !21
  br label %85

85:                                               ; preds = %82, %80
  %86 = phi i8 [ %81, %80 ], [ %84, %82 ]
  %87 = load ptr, ptr %58, align 8, !tbaa !110
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 %67
  store i8 %86, ptr %88, align 1, !tbaa !21
  br label %89

89:                                               ; preds = %72, %76, %85
  %90 = add nuw nsw i64 %67, 1
  %91 = icmp eq i64 %90, %33
  br i1 %91, label %62, label %66, !llvm.loop !154
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = alloca %struct.Known, align 8
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %71, label %6

6:                                                ; preds = %1
  %7 = icmp ult i64 %4, 4
  br i1 %7, label %47, label %8

8:                                                ; preds = %6
  %9 = icmp ult i64 %4, 32
  br i1 %9, label %31, label %10

10:                                               ; preds = %8
  %11 = and i64 %4, 28
  %12 = and i64 %4, -32
  br label %13

13:                                               ; preds = %13, %10
  %14 = phi i64 [ 0, %10 ], [ %23, %13 ]
  %15 = phi <16 x i8> [ zeroinitializer, %10 ], [ %21, %13 ]
  %16 = phi <16 x i8> [ zeroinitializer, %10 ], [ %22, %13 ]
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load <16 x i8>, ptr %17, align 1, !tbaa !21
  %20 = load <16 x i8>, ptr %18, align 1, !tbaa !21
  %21 = or <16 x i8> %19, %15
  %22 = or <16 x i8> %20, %16
  %23 = add nuw i64 %14, 32
  %24 = icmp eq i64 %23, %12
  br i1 %24, label %25, label %13, !llvm.loop !155

25:                                               ; preds = %13
  %26 = or <16 x i8> %22, %21
  %27 = tail call i8 @llvm.vector.reduce.or.v16i8(<16 x i8> %26)
  %28 = icmp eq i64 %4, %12
  br i1 %28, label %50, label %29

29:                                               ; preds = %25
  %30 = icmp eq i64 %11, 0
  br i1 %30, label %47, label %31, !prof !156

31:                                               ; preds = %8, %29
  %32 = phi i64 [ %12, %29 ], [ 0, %8 ]
  %33 = phi i8 [ %27, %29 ], [ 0, %8 ]
  %34 = and i64 %4, -4
  %35 = insertelement <4 x i8> <i8 poison, i8 0, i8 0, i8 0>, i8 %33, i64 0
  br label %36

36:                                               ; preds = %36, %31
  %37 = phi i64 [ %32, %31 ], [ %42, %36 ]
  %38 = phi <4 x i8> [ %35, %31 ], [ %41, %36 ]
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 %37
  %40 = load <4 x i8>, ptr %39, align 1, !tbaa !21
  %41 = or <4 x i8> %40, %38
  %42 = add nuw i64 %37, 4
  %43 = icmp eq i64 %42, %34
  br i1 %43, label %44, label %36, !llvm.loop !157

44:                                               ; preds = %36
  %45 = tail call i8 @llvm.vector.reduce.or.v4i8(<4 x i8> %41)
  %46 = icmp eq i64 %4, %34
  br i1 %46, label %50, label %47

47:                                               ; preds = %6, %29, %44
  %48 = phi i8 [ 0, %6 ], [ %27, %29 ], [ %45, %44 ]
  %49 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %44 ]
  br label %53

50:                                               ; preds = %53, %44, %25
  %51 = phi i8 [ %45, %44 ], [ %27, %25 ], [ %58, %53 ]
  %52 = icmp sgt i8 %51, -1
  br i1 %52, label %61, label %88

53:                                               ; preds = %47, %53
  %54 = phi i8 [ %58, %53 ], [ %48, %47 ]
  %55 = phi i64 [ %59, %53 ], [ %49, %47 ]
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = or i8 %57, %54
  %59 = add nuw i64 %55, 1
  %60 = icmp eq i64 %59, %4
  br i1 %60, label %50, label %53, !llvm.loop !158

61:                                               ; preds = %50
  %62 = icmp sgt i64 %4, 4294967295
  br i1 %62, label %63, label %64

63:                                               ; preds = %61
  tail call fastcc void @out_of_memory() #52
  unreachable

64:                                               ; preds = %61
  %65 = icmp ult i64 %4, 65
  br i1 %65, label %66, label %75

66:                                               ; preds = %64
  %67 = add nuw nsw i64 %4, 24
  %68 = tail call fastcc ptr @rt_alloc(i64 noundef %67, i1 noundef zeroext true)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 16
  store i32 4, ptr %69, align 8, !tbaa !108
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 24
  store ptr %70, ptr %68, align 8, !tbaa !110
  br label %79

71:                                               ; preds = %1
  %72 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  store i32 4, ptr %73, align 8, !tbaa !108
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 12
  store i32 0, ptr %74, align 4, !tbaa !111
  br label %84

75:                                               ; preds = %64
  %76 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 16
  store i32 4, ptr %77, align 8, !tbaa !108
  %78 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  store ptr %78, ptr %76, align 8, !tbaa !110
  br label %79

79:                                               ; preds = %75, %66
  %80 = phi ptr [ %76, %75 ], [ %68, %66 ]
  %81 = phi ptr [ %78, %75 ], [ %70, %66 ]
  %82 = trunc i64 %4 to i32
  %83 = getelementptr inbounds nuw i8, ptr %80, i64 12
  store i32 %82, ptr %83, align 4, !tbaa !111
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %81, ptr nonnull align 1 %0, i64 %4, i1 false)
  br label %84

84:                                               ; preds = %71, %79
  %85 = phi i32 [ 0, %71 ], [ %82, %79 ]
  %86 = phi ptr [ %72, %71 ], [ %80, %79 ]
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 8
  store i32 %85, ptr %87, align 8, !tbaa !112
  br label %208

88:                                               ; preds = %50
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %89 = ptrtoint ptr %0 to i64
  %90 = lshr i64 %89, 4
  %91 = and i64 %90, 15
  %92 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %91
  %93 = load ptr, ptr %92, align 8, !tbaa !64, !noalias !159
  %94 = icmp eq ptr %93, %0
  br i1 %94, label %95, label %96

95:                                               ; preds = %88
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %92, i64 24, i1 false), !tbaa.struct !69
  br label %97

96:                                               ; preds = %88
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %3, ptr noundef nonnull %0)
  br label %97

97:                                               ; preds = %95, %96
  %98 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %99 = load i64, ptr %98, align 8, !tbaa !70
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  %100 = icmp sgt i64 %99, 4294967295
  br i1 %100, label %101, label %102

101:                                              ; preds = %97
  tail call fastcc void @out_of_memory() #52
  unreachable

102:                                              ; preds = %97
  %103 = shl i64 %99, 3
  %104 = icmp sgt i64 %99, 0
  %105 = icmp ult i64 %103, 65
  %106 = and i1 %104, %105
  br i1 %106, label %107, label %112

107:                                              ; preds = %102
  %108 = add nuw nsw i64 %103, 24
  %109 = tail call fastcc ptr @rt_alloc(i64 noundef %108, i1 noundef zeroext true)
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 16
  store i32 1, ptr %110, align 8, !tbaa !108
  %111 = getelementptr inbounds nuw i8, ptr %109, i64 24
  store ptr %111, ptr %109, align 8, !tbaa !110
  br label %118

112:                                              ; preds = %102
  %113 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 16
  store i32 1, ptr %114, align 8, !tbaa !108
  %115 = icmp eq i64 %99, 0
  br i1 %115, label %118, label %116

116:                                              ; preds = %112
  %117 = tail call fastcc ptr @rt_alloc(i64 noundef %103, i1 noundef zeroext true)
  store ptr %117, ptr %113, align 8, !tbaa !110
  br label %118

118:                                              ; preds = %107, %112, %116
  %119 = phi ptr [ %113, %112 ], [ %113, %116 ], [ %109, %107 ]
  %120 = trunc i64 %99 to i32
  %121 = getelementptr inbounds nuw i8, ptr %119, i64 12
  store i32 %120, ptr %121, align 4, !tbaa !111
  %122 = load i8, ptr %0, align 1, !tbaa !21
  %123 = icmp eq i8 %122, 0
  br i1 %123, label %208, label %124

124:                                              ; preds = %118
  %125 = getelementptr inbounds nuw i8, ptr %119, i64 8
  br label %126

126:                                              ; preds = %199, %124
  %127 = phi i8 [ %122, %124 ], [ %206, %199 ]
  %128 = phi ptr [ %0, %124 ], [ %205, %199 ]
  br label %129

129:                                              ; preds = %126, %129
  %130 = phi ptr [ %131, %129 ], [ %128, %126 ]
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %132 = load i8, ptr %131, align 1, !tbaa !21
  %133 = icmp slt i8 %132, -64
  br i1 %133, label %129, label %134, !llvm.loop !78

134:                                              ; preds = %129
  %135 = ptrtoint ptr %131 to i64
  %136 = ptrtoint ptr %128 to i64
  %137 = sub i64 %135, %136
  %138 = icmp sgt i8 %127, -1
  br i1 %138, label %139, label %142

139:                                              ; preds = %134
  %140 = zext nneg i8 %127 to i64
  %141 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %140
  br label %191

142:                                              ; preds = %134, %142
  %143 = phi ptr [ %144, %142 ], [ %128, %134 ]
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 1
  %145 = load i8, ptr %144, align 1, !tbaa !21
  %146 = icmp slt i8 %145, -64
  br i1 %146, label %142, label %147, !llvm.loop !78

147:                                              ; preds = %142
  %148 = ptrtoint ptr %144 to i64
  %149 = sub i64 %148, %136
  %150 = add i64 %149, 1
  %151 = tail call fastcc ptr @rt_alloc(i64 noundef %150, i1 noundef zeroext false)
  %152 = icmp ugt i64 %149, 32
  br i1 %152, label %153, label %154

153:                                              ; preds = %147
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %151, ptr noundef nonnull readonly align 1 dereferenceable(1) %128, i64 %149, i1 false)
  br label %189

154:                                              ; preds = %147
  %155 = icmp samesign ugt i64 %149, 15
  br i1 %155, label %156, label %161

156:                                              ; preds = %154
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %157 = getelementptr inbounds nuw i8, ptr %128, i64 %149
  %158 = getelementptr inbounds i8, ptr %157, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %158, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %151, ptr noundef nonnull readonly align 1 dereferenceable(16) %128, i64 16, i1 false)
  %159 = getelementptr inbounds nuw i8, ptr %151, i64 %149
  %160 = getelementptr inbounds i8, ptr %159, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %160, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %189

161:                                              ; preds = %154
  %162 = icmp samesign ugt i64 %149, 7
  br i1 %162, label %163, label %170

163:                                              ; preds = %161
  %164 = load i64, ptr %128, align 1
  %165 = getelementptr inbounds nuw i8, ptr %128, i64 %149
  %166 = getelementptr inbounds i8, ptr %165, i64 -8
  %167 = load i64, ptr %166, align 1
  store i64 %164, ptr %151, align 1
  %168 = getelementptr inbounds nuw i8, ptr %151, i64 %149
  %169 = getelementptr inbounds i8, ptr %168, i64 -8
  store i64 %167, ptr %169, align 1
  br label %189

170:                                              ; preds = %161
  %171 = icmp samesign ugt i64 %149, 3
  br i1 %171, label %172, label %179

172:                                              ; preds = %170
  %173 = load i32, ptr %128, align 1
  %174 = getelementptr inbounds nuw i8, ptr %128, i64 %149
  %175 = getelementptr inbounds i8, ptr %174, i64 -4
  %176 = load i32, ptr %175, align 1
  store i32 %173, ptr %151, align 1
  %177 = getelementptr inbounds nuw i8, ptr %151, i64 %149
  %178 = getelementptr inbounds i8, ptr %177, i64 -4
  store i32 %176, ptr %178, align 1
  br label %189

179:                                              ; preds = %170
  %180 = lshr i64 %149, 1
  %181 = getelementptr inbounds nuw i8, ptr %128, i64 %180
  %182 = load i8, ptr %181, align 1, !tbaa !21
  %183 = add nsw i64 %149, -1
  %184 = getelementptr inbounds nuw i8, ptr %128, i64 %183
  %185 = load i8, ptr %184, align 1, !tbaa !21
  %186 = load i8, ptr %128, align 1, !tbaa !21
  store i8 %186, ptr %151, align 1, !tbaa !21
  %187 = getelementptr inbounds nuw i8, ptr %151, i64 %180
  store i8 %182, ptr %187, align 1, !tbaa !21
  %188 = getelementptr inbounds nuw i8, ptr %151, i64 %183
  store i8 %185, ptr %188, align 1, !tbaa !21
  br label %189

189:                                              ; preds = %179, %172, %163, %156, %153
  %190 = getelementptr inbounds nuw i8, ptr %151, i64 %149
  store i8 0, ptr %190, align 1, !tbaa !21
  br label %191

191:                                              ; preds = %139, %189
  %192 = phi ptr [ %141, %139 ], [ %151, %189 ]
  %193 = ptrtoint ptr %192 to i64
  %194 = load i32, ptr %125, align 8, !tbaa !112
  %195 = load i32, ptr %121, align 4, !tbaa !111
  %196 = icmp eq i32 %194, %195
  br i1 %196, label %197, label %199

197:                                              ; preds = %191
  tail call fastcc void @grow(ptr noundef nonnull %119)
  %198 = load i32, ptr %125, align 8, !tbaa !112
  br label %199

199:                                              ; preds = %191, %197
  %200 = phi i32 [ %198, %197 ], [ %194, %191 ]
  %201 = load ptr, ptr %119, align 8, !tbaa !110
  %202 = add i32 %200, 1
  store i32 %202, ptr %125, align 8, !tbaa !112
  %203 = zext i32 %200 to i64
  %204 = getelementptr inbounds nuw i64, ptr %201, i64 %203
  store i64 %193, ptr %204, align 8, !tbaa !22
  %205 = getelementptr inbounds nuw i8, ptr %128, i64 %137
  %206 = load i8, ptr %205, align 1, !tbaa !21
  %207 = icmp eq i8 %206, 0
  br i1 %207, label %208, label %126, !llvm.loop !162

208:                                              ; preds = %199, %118, %84
  %209 = phi ptr [ %86, %84 ], [ %119, %118 ], [ %119, %199 ]
  ret ptr %209
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %3 = icmp sgt i64 %2, 4294967295
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #52
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, -1
  %7 = icmp ult i64 %6, 64
  br i1 %7, label %8, label %13

8:                                                ; preds = %5
  %9 = add nuw nsw i64 %2, 24
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store i32 3, ptr %11, align 8, !tbaa !108
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %12, ptr %10, align 8, !tbaa !110
  br label %21

13:                                               ; preds = %5
  %14 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i32 3, ptr %15, align 8, !tbaa !108
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 12
  store i32 0, ptr %18, align 4, !tbaa !111
  br label %26

19:                                               ; preds = %13
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef zeroext false)
  store ptr %20, ptr %14, align 8, !tbaa !110
  br label %21

21:                                               ; preds = %19, %8
  %22 = phi ptr [ %14, %19 ], [ %10, %8 ]
  %23 = phi ptr [ %20, %19 ], [ %12, %8 ]
  %24 = trunc i64 %2 to i32
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 12
  store i32 %24, ptr %25, align 4, !tbaa !111
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull align 1 %0, i64 %2, i1 false)
  br label %26

26:                                               ; preds = %17, %21
  %27 = phi i32 [ 0, %17 ], [ %24, %21 ]
  %28 = phi ptr [ %14, %17 ], [ %22, %21 ]
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8
  store i32 %27, ptr %29, align 8, !tbaa !112
  ret ptr %28
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 16
  %5 = alloca [16 x i8], align 16
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.21, i32 noundef %2) #52
  unreachable

9:                                                ; preds = %3
  %10 = icmp eq i64 %6, 1
  br i1 %10, label %14, label %11

11:                                               ; preds = %9
  %12 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #39
  %13 = icmp eq ptr %12, null
  br i1 %13, label %43, label %29

14:                                               ; preds = %9
  %15 = load i8, ptr %0, align 1, !tbaa !21
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %43, label %17

17:                                               ; preds = %14
  %18 = load i8, ptr %1, align 1, !tbaa !21
  br label %19

19:                                               ; preds = %17, %19
  %20 = phi i8 [ %15, %17 ], [ %27, %19 ]
  %21 = phi i64 [ 1, %17 ], [ %25, %19 ]
  %22 = phi ptr [ %0, %17 ], [ %26, %19 ]
  %23 = icmp eq i8 %20, %18
  %24 = zext i1 %23 to i64
  %25 = add nuw nsw i64 %21, %24
  %26 = getelementptr inbounds nuw i8, ptr %22, i64 1
  %27 = load i8, ptr %26, align 1, !tbaa !21
  %28 = icmp eq i8 %27, 0
  br i1 %28, label %36, label %19, !llvm.loop !163

29:                                               ; preds = %11, %29
  %30 = phi ptr [ %34, %29 ], [ %12, %11 ]
  %31 = phi i64 [ %32, %29 ], [ 1, %11 ]
  %32 = add nuw nsw i64 %31, 1
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 %6
  %34 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %33, ptr noundef nonnull dereferenceable(1) %1) #39
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %29, !llvm.loop !164

36:                                               ; preds = %29, %19
  %37 = phi i64 [ %25, %19 ], [ %32, %29 ]
  %38 = icmp sgt i64 %37, 4294967295
  br i1 %38, label %39, label %40

39:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #52
  unreachable

40:                                               ; preds = %36
  %41 = shl i64 %37, 3
  %42 = icmp ult i64 %41, 65
  br i1 %42, label %43, label %50

43:                                               ; preds = %14, %11, %40
  %44 = phi i64 [ %41, %40 ], [ 8, %11 ], [ 8, %14 ]
  %45 = phi i64 [ %37, %40 ], [ 1, %11 ], [ 1, %14 ]
  %46 = add nuw nsw i64 %44, 24
  %47 = tail call fastcc ptr @rt_alloc(i64 noundef %46, i1 noundef zeroext true)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store i32 1, ptr %48, align 8, !tbaa !108
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store ptr %49, ptr %47, align 8, !tbaa !110
  br label %54

50:                                               ; preds = %40
  %51 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  store i32 1, ptr %52, align 8, !tbaa !108
  %53 = tail call fastcc ptr @rt_alloc(i64 noundef %41, i1 noundef zeroext true)
  store ptr %53, ptr %51, align 8, !tbaa !110
  br label %54

54:                                               ; preds = %43, %50
  %55 = phi i64 [ %45, %43 ], [ %37, %50 ]
  %56 = phi ptr [ %47, %43 ], [ %51, %50 ]
  %57 = trunc i64 %55 to i32
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 12
  store i32 %57, ptr %58, align 4, !tbaa !111
  %59 = add nsw i64 %55, -1
  %60 = icmp eq i64 %59, 0
  br i1 %60, label %135, label %61

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 8
  br label %63

63:                                               ; preds = %61, %126
  %64 = phi i64 [ %59, %61 ], [ %133, %126 ]
  %65 = phi ptr [ %0, %61 ], [ %132, %126 ]
  br i1 %10, label %66, label %70

66:                                               ; preds = %63
  %67 = load i8, ptr %1, align 1, !tbaa !21
  %68 = sext i8 %67 to i32
  %69 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %65, i32 noundef %68) #39
  br label %72

70:                                               ; preds = %63
  %71 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %65, ptr noundef nonnull dereferenceable(1) %1) #39
  br label %72

72:                                               ; preds = %70, %66
  %73 = phi ptr [ %69, %66 ], [ %71, %70 ]
  %74 = ptrtoint ptr %73 to i64
  %75 = ptrtoint ptr %65 to i64
  %76 = sub i64 %74, %75
  %77 = add i64 %76, 1
  %78 = tail call fastcc ptr @rt_alloc(i64 noundef %77, i1 noundef zeroext false)
  %79 = icmp ugt i64 %76, 32
  br i1 %79, label %80, label %81

80:                                               ; preds = %72
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %78, ptr nonnull readonly align 1 %65, i64 %76, i1 false)
  br label %118

81:                                               ; preds = %72
  %82 = icmp samesign ugt i64 %76, 15
  br i1 %82, label %83, label %88

83:                                               ; preds = %81
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  %84 = getelementptr inbounds nuw i8, ptr %65, i64 %76
  %85 = getelementptr inbounds i8, ptr %84, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %85, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %78, ptr noundef nonnull readonly align 1 dereferenceable(16) %65, i64 16, i1 false)
  %86 = getelementptr inbounds nuw i8, ptr %78, i64 %76
  %87 = getelementptr inbounds i8, ptr %86, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %87, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %118

88:                                               ; preds = %81
  %89 = icmp samesign ugt i64 %76, 7
  br i1 %89, label %90, label %97

90:                                               ; preds = %88
  %91 = load i64, ptr %65, align 1
  %92 = getelementptr inbounds nuw i8, ptr %65, i64 %76
  %93 = getelementptr inbounds i8, ptr %92, i64 -8
  %94 = load i64, ptr %93, align 1
  store i64 %91, ptr %78, align 1
  %95 = getelementptr inbounds nuw i8, ptr %78, i64 %76
  %96 = getelementptr inbounds i8, ptr %95, i64 -8
  store i64 %94, ptr %96, align 1
  br label %118

97:                                               ; preds = %88
  %98 = icmp samesign ugt i64 %76, 3
  br i1 %98, label %99, label %106

99:                                               ; preds = %97
  %100 = load i32, ptr %65, align 1
  %101 = getelementptr inbounds nuw i8, ptr %65, i64 %76
  %102 = getelementptr inbounds i8, ptr %101, i64 -4
  %103 = load i32, ptr %102, align 1
  store i32 %100, ptr %78, align 1
  %104 = getelementptr inbounds nuw i8, ptr %78, i64 %76
  %105 = getelementptr inbounds i8, ptr %104, i64 -4
  store i32 %103, ptr %105, align 1
  br label %118

106:                                              ; preds = %97
  %107 = icmp eq ptr %73, %65
  br i1 %107, label %118, label %108

108:                                              ; preds = %106
  %109 = lshr i64 %76, 1
  %110 = getelementptr inbounds nuw i8, ptr %65, i64 %109
  %111 = load i8, ptr %110, align 1, !tbaa !21
  %112 = add nsw i64 %76, -1
  %113 = getelementptr inbounds nuw i8, ptr %65, i64 %112
  %114 = load i8, ptr %113, align 1, !tbaa !21
  %115 = load i8, ptr %65, align 1, !tbaa !21
  store i8 %115, ptr %78, align 1, !tbaa !21
  %116 = getelementptr inbounds nuw i8, ptr %78, i64 %109
  store i8 %111, ptr %116, align 1, !tbaa !21
  %117 = getelementptr inbounds nuw i8, ptr %78, i64 %112
  store i8 %114, ptr %117, align 1, !tbaa !21
  br label %118

118:                                              ; preds = %80, %83, %90, %99, %106, %108
  %119 = getelementptr inbounds nuw i8, ptr %78, i64 %76
  store i8 0, ptr %119, align 1, !tbaa !21
  %120 = ptrtoint ptr %78 to i64
  %121 = load i32, ptr %62, align 8, !tbaa !112
  %122 = load i32, ptr %58, align 4, !tbaa !111
  %123 = icmp eq i32 %121, %122
  br i1 %123, label %124, label %126

124:                                              ; preds = %118
  tail call fastcc void @grow(ptr noundef nonnull %56)
  %125 = load i32, ptr %62, align 8, !tbaa !112
  br label %126

126:                                              ; preds = %118, %124
  %127 = phi i32 [ %125, %124 ], [ %121, %118 ]
  %128 = load ptr, ptr %56, align 8, !tbaa !110
  %129 = add i32 %127, 1
  store i32 %129, ptr %62, align 8, !tbaa !112
  %130 = zext i32 %127 to i64
  %131 = getelementptr inbounds nuw i64, ptr %128, i64 %130
  store i64 %120, ptr %131, align 8, !tbaa !22
  %132 = getelementptr inbounds nuw i8, ptr %73, i64 %6
  %133 = add nsw i64 %64, -1
  %134 = icmp eq i64 %133, 0
  br i1 %134, label %135, label %63, !llvm.loop !165

135:                                              ; preds = %126, %54
  %136 = phi ptr [ %0, %54 ], [ %132, %126 ]
  %137 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %136) #39
  %138 = add i64 %137, 1
  %139 = tail call fastcc ptr @rt_alloc(i64 noundef %138, i1 noundef zeroext false)
  %140 = icmp ugt i64 %137, 32
  br i1 %140, label %141, label %142

141:                                              ; preds = %135
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %139, ptr nonnull readonly align 1 %136, i64 %137, i1 false)
  br label %179

142:                                              ; preds = %135
  %143 = icmp samesign ugt i64 %137, 15
  br i1 %143, label %144, label %149

144:                                              ; preds = %142
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %145 = getelementptr inbounds nuw i8, ptr %136, i64 %137
  %146 = getelementptr inbounds i8, ptr %145, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %146, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %139, ptr noundef nonnull readonly align 1 dereferenceable(16) %136, i64 16, i1 false)
  %147 = getelementptr inbounds nuw i8, ptr %139, i64 %137
  %148 = getelementptr inbounds i8, ptr %147, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %148, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %179

149:                                              ; preds = %142
  %150 = icmp samesign ugt i64 %137, 7
  br i1 %150, label %151, label %158

151:                                              ; preds = %149
  %152 = load i64, ptr %136, align 1
  %153 = getelementptr inbounds nuw i8, ptr %136, i64 %137
  %154 = getelementptr inbounds i8, ptr %153, i64 -8
  %155 = load i64, ptr %154, align 1
  store i64 %152, ptr %139, align 1
  %156 = getelementptr inbounds nuw i8, ptr %139, i64 %137
  %157 = getelementptr inbounds i8, ptr %156, i64 -8
  store i64 %155, ptr %157, align 1
  br label %179

158:                                              ; preds = %149
  %159 = icmp samesign ugt i64 %137, 3
  br i1 %159, label %160, label %167

160:                                              ; preds = %158
  %161 = load i32, ptr %136, align 1
  %162 = getelementptr inbounds nuw i8, ptr %136, i64 %137
  %163 = getelementptr inbounds i8, ptr %162, i64 -4
  %164 = load i32, ptr %163, align 1
  store i32 %161, ptr %139, align 1
  %165 = getelementptr inbounds nuw i8, ptr %139, i64 %137
  %166 = getelementptr inbounds i8, ptr %165, i64 -4
  store i32 %164, ptr %166, align 1
  br label %179

167:                                              ; preds = %158
  %168 = icmp eq i64 %137, 0
  br i1 %168, label %179, label %169

169:                                              ; preds = %167
  %170 = lshr i64 %137, 1
  %171 = getelementptr inbounds nuw i8, ptr %136, i64 %170
  %172 = load i8, ptr %171, align 1, !tbaa !21
  %173 = add nsw i64 %137, -1
  %174 = getelementptr inbounds nuw i8, ptr %136, i64 %173
  %175 = load i8, ptr %174, align 1, !tbaa !21
  %176 = load i8, ptr %136, align 1, !tbaa !21
  store i8 %176, ptr %139, align 1, !tbaa !21
  %177 = getelementptr inbounds nuw i8, ptr %139, i64 %170
  store i8 %172, ptr %177, align 1, !tbaa !21
  %178 = getelementptr inbounds nuw i8, ptr %139, i64 %173
  store i8 %175, ptr %178, align 1, !tbaa !21
  br label %179

179:                                              ; preds = %141, %144, %151, %160, %167, %169
  %180 = getelementptr inbounds nuw i8, ptr %139, i64 %137
  store i8 0, ptr %180, align 1, !tbaa !21
  %181 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %182 = load i32, ptr %181, align 8, !tbaa !112
  %183 = load i32, ptr %58, align 4, !tbaa !111
  %184 = icmp eq i32 %182, %183
  br i1 %184, label %185, label %187

185:                                              ; preds = %179
  tail call fastcc void @grow(ptr noundef nonnull %56)
  %186 = load i32, ptr %181, align 8, !tbaa !112
  br label %187

187:                                              ; preds = %179, %185
  %188 = phi i32 [ %186, %185 ], [ %182, %179 ]
  %189 = ptrtoint ptr %139 to i64
  %190 = load ptr, ptr %56, align 8, !tbaa !110
  %191 = add i32 %188, 1
  store i32 %191, ptr %181, align 8, !tbaa !112
  %192 = zext i32 %188 to i64
  %193 = getelementptr inbounds nuw i64, ptr %190, i64 %192
  store i64 %189, ptr %193, align 8, !tbaa !22
  ret ptr %56
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i32 1, ptr %4, align 8, !tbaa !108
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store i32 0, ptr %5, align 4, !tbaa !111
  %6 = load i8, ptr %0, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %88, label %8

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %10

10:                                               ; preds = %16, %8
  %11 = phi i8 [ %6, %8 ], [ %17, %16 ]
  %12 = phi ptr [ %0, %8 ], [ %18, %16 ]
  switch i8 %11, label %19 [
    i8 32, label %13
    i8 13, label %13
    i8 12, label %13
    i8 11, label %13
    i8 10, label %13
    i8 9, label %13
  ]

13:                                               ; preds = %10, %10, %10, %10, %10, %10
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %15 = load i8, ptr %14, align 1, !tbaa !21
  br label %16

16:                                               ; preds = %13, %85
  %17 = phi i8 [ %15, %13 ], [ %86, %85 ]
  %18 = phi ptr [ %14, %13 ], [ %21, %85 ]
  br label %10, !llvm.loop !166

19:                                               ; preds = %10, %22
  %20 = phi i8 [ %24, %22 ], [ %11, %10 ]
  %21 = phi ptr [ %23, %22 ], [ %12, %10 ]
  switch i8 %20, label %22 [
    i8 0, label %25
    i8 32, label %25
    i8 13, label %25
    i8 12, label %25
    i8 11, label %25
    i8 10, label %25
    i8 9, label %25
  ]

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %24 = load i8, ptr %23, align 1, !tbaa !21
  br label %19, !llvm.loop !167

25:                                               ; preds = %19, %19, %19, %19, %19, %19, %19
  %26 = icmp ugt ptr %21, %12
  br i1 %26, label %27, label %85

27:                                               ; preds = %25
  %28 = ptrtoint ptr %21 to i64
  %29 = ptrtoint ptr %12 to i64
  %30 = sub i64 %28, %29
  %31 = add i64 %30, 1
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %31, i1 noundef zeroext false)
  %33 = icmp ugt i64 %30, 32
  br i1 %33, label %34, label %35

34:                                               ; preds = %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr nonnull readonly align 1 %12, i64 %30, i1 false)
  br label %70

35:                                               ; preds = %27
  %36 = icmp samesign ugt i64 %30, 15
  br i1 %36, label %37, label %42

37:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %38 = getelementptr inbounds nuw i8, ptr %12, i64 %30
  %39 = getelementptr inbounds i8, ptr %38, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %39, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %32, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %32, i64 %30
  %41 = getelementptr inbounds i8, ptr %40, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %41, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %70

42:                                               ; preds = %35
  %43 = icmp samesign ugt i64 %30, 7
  br i1 %43, label %44, label %51

44:                                               ; preds = %42
  %45 = load i64, ptr %12, align 1
  %46 = getelementptr inbounds nuw i8, ptr %12, i64 %30
  %47 = getelementptr inbounds i8, ptr %46, i64 -8
  %48 = load i64, ptr %47, align 1
  store i64 %45, ptr %32, align 1
  %49 = getelementptr inbounds nuw i8, ptr %32, i64 %30
  %50 = getelementptr inbounds i8, ptr %49, i64 -8
  store i64 %48, ptr %50, align 1
  br label %70

51:                                               ; preds = %42
  %52 = icmp samesign ugt i64 %30, 3
  br i1 %52, label %53, label %60

53:                                               ; preds = %51
  %54 = load i32, ptr %12, align 1
  %55 = getelementptr inbounds nuw i8, ptr %12, i64 %30
  %56 = getelementptr inbounds i8, ptr %55, i64 -4
  %57 = load i32, ptr %56, align 1
  store i32 %54, ptr %32, align 1
  %58 = getelementptr inbounds nuw i8, ptr %32, i64 %30
  %59 = getelementptr inbounds i8, ptr %58, i64 -4
  store i32 %57, ptr %59, align 1
  br label %70

60:                                               ; preds = %51
  %61 = lshr i64 %30, 1
  %62 = getelementptr inbounds nuw i8, ptr %12, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = add nsw i64 %30, -1
  %65 = getelementptr inbounds nuw i8, ptr %12, i64 %64
  %66 = load i8, ptr %65, align 1, !tbaa !21
  %67 = load i8, ptr %12, align 1, !tbaa !21
  store i8 %67, ptr %32, align 1, !tbaa !21
  %68 = getelementptr inbounds nuw i8, ptr %32, i64 %61
  store i8 %63, ptr %68, align 1, !tbaa !21
  %69 = getelementptr inbounds nuw i8, ptr %32, i64 %64
  store i8 %66, ptr %69, align 1, !tbaa !21
  br label %70

70:                                               ; preds = %34, %37, %44, %53, %60
  %71 = getelementptr inbounds nuw i8, ptr %32, i64 %30
  store i8 0, ptr %71, align 1, !tbaa !21
  %72 = ptrtoint ptr %32 to i64
  %73 = load i32, ptr %9, align 8, !tbaa !112
  %74 = load i32, ptr %5, align 4, !tbaa !111
  %75 = icmp eq i32 %73, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %77 = load i32, ptr %9, align 8, !tbaa !112
  br label %78

78:                                               ; preds = %70, %76
  %79 = phi i32 [ %77, %76 ], [ %73, %70 ]
  %80 = load ptr, ptr %3, align 8, !tbaa !110
  %81 = add i32 %79, 1
  store i32 %81, ptr %9, align 8, !tbaa !112
  %82 = zext i32 %79 to i64
  %83 = getelementptr inbounds nuw i64, ptr %80, i64 %82
  store i64 %72, ptr %83, align 8, !tbaa !22
  %84 = load i8, ptr %21, align 1, !tbaa !21
  br label %85

85:                                               ; preds = %78, %25
  %86 = phi i8 [ %84, %78 ], [ %20, %25 ]
  %87 = icmp eq i8 %86, 0
  br i1 %87, label %88, label %16

88:                                               ; preds = %85, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_next_line(ptr noundef captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = load ptr, ptr %0, align 8, !tbaa !19
  %4 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %3, i32 noundef 10) #39
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %10

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64
  %8 = ptrtoint ptr %3 to i64
  %9 = sub i64 %7, %8
  br label %12

10:                                               ; preds = %1
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #39
  br label %12

12:                                               ; preds = %10, %6
  %13 = phi i64 [ %9, %6 ], [ %11, %10 ]
  %14 = getelementptr i8, ptr %3, i64 %13
  %15 = zext i1 %5 to i64
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %15
  store ptr %16, ptr %0, align 8, !tbaa !19
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %12
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %67

20:                                               ; preds = %12
  %21 = getelementptr i8, ptr %14, i64 -1
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = icmp eq i8 %22, 13
  %24 = sext i1 %23 to i64
  %25 = add i64 %13, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  %28 = icmp ugt i64 %25, 32
  br i1 %28, label %29, label %30

29:                                               ; preds = %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %3, i64 %25, i1 false)
  br label %67

30:                                               ; preds = %20
  %31 = icmp samesign ugt i64 %25, 15
  br i1 %31, label %32, label %37

32:                                               ; preds = %30
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 %25
  %34 = getelementptr inbounds i8, ptr %33, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %34, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %27, ptr noundef nonnull readonly align 1 dereferenceable(16) %3, i64 16, i1 false)
  %35 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  %36 = getelementptr inbounds i8, ptr %35, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %36, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %67

37:                                               ; preds = %30
  %38 = icmp samesign ugt i64 %25, 7
  br i1 %38, label %39, label %46

39:                                               ; preds = %37
  %40 = load i64, ptr %3, align 1
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 %25
  %42 = getelementptr inbounds i8, ptr %41, i64 -8
  %43 = load i64, ptr %42, align 1
  store i64 %40, ptr %27, align 1
  %44 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  %45 = getelementptr inbounds i8, ptr %44, i64 -8
  store i64 %43, ptr %45, align 1
  br label %67

46:                                               ; preds = %37
  %47 = icmp samesign ugt i64 %25, 3
  br i1 %47, label %48, label %55

48:                                               ; preds = %46
  %49 = load i32, ptr %3, align 1
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 %25
  %51 = getelementptr inbounds i8, ptr %50, i64 -4
  %52 = load i32, ptr %51, align 1
  store i32 %49, ptr %27, align 1
  %53 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  %54 = getelementptr inbounds i8, ptr %53, i64 -4
  store i32 %52, ptr %54, align 1
  br label %67

55:                                               ; preds = %46
  %56 = icmp eq i64 %25, 0
  br i1 %56, label %67, label %57

57:                                               ; preds = %55
  %58 = lshr i64 %25, 1
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !21
  %61 = add nsw i64 %25, -1
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = load i8, ptr %3, align 1, !tbaa !21
  store i8 %64, ptr %27, align 1, !tbaa !21
  %65 = getelementptr inbounds nuw i8, ptr %27, i64 %58
  store i8 %60, ptr %65, align 1, !tbaa !21
  %66 = getelementptr inbounds nuw i8, ptr %27, i64 %61
  store i8 %63, ptr %66, align 1, !tbaa !21
  br label %67

67:                                               ; preds = %18, %29, %32, %39, %48, %55, %57
  %68 = phi ptr [ %27, %29 ], [ %27, %32 ], [ %27, %39 ], [ %27, %48 ], [ %27, %55 ], [ %27, %57 ], [ %19, %18 ]
  %69 = phi i64 [ %25, %29 ], [ %25, %32 ], [ %25, %39 ], [ %25, %48 ], [ 0, %55 ], [ %25, %57 ], [ 0, %18 ]
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 %69
  store i8 0, ptr %70, align 1, !tbaa !21
  ret ptr %68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_has_more(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp ne i8 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lines(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8, !tbaa !19
  %3 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i32 1, ptr %4, align 8, !tbaa !108
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store i32 0, ptr %5, align 4, !tbaa !111
  %6 = load i8, ptr %0, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %27, label %8

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %10

10:                                               ; preds = %8, %18
  %11 = call ptr @rt_next_line(ptr noundef nonnull %2)
  %12 = ptrtoint ptr %11 to i64
  %13 = load i32, ptr %9, align 8, !tbaa !112
  %14 = load i32, ptr %5, align 4, !tbaa !111
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %18

16:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %17 = load i32, ptr %9, align 8, !tbaa !112
  br label %18

18:                                               ; preds = %10, %16
  %19 = phi i32 [ %17, %16 ], [ %13, %10 ]
  %20 = load ptr, ptr %3, align 8, !tbaa !110
  %21 = add i32 %19, 1
  store i32 %21, ptr %9, align 8, !tbaa !112
  %22 = zext i32 %19 to i64
  %23 = getelementptr inbounds nuw i64, ptr %20, i64 %22
  store i64 %12, ptr %23, align 8, !tbaa !22
  %24 = load ptr, ptr %2, align 8, !tbaa !19
  %25 = load i8, ptr %24, align 1, !tbaa !21
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %27, label %10, !llvm.loop !168

27:                                               ; preds = %18, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_wrap(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  %5 = icmp slt i64 %1, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.22, i32 noundef %2) #52
  unreachable

7:                                                ; preds = %3
  %8 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %9 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store i32 1, ptr %10, align 8, !tbaa !108
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 12
  store i32 0, ptr %11, align 4, !tbaa !111
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i32, ptr %12, align 8, !tbaa !112
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %108, label %15

15:                                               ; preds = %7
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 8
  br label %21

19:                                               ; preds = %87
  %20 = icmp eq ptr %89, null
  br i1 %20, label %108, label %94

21:                                               ; preds = %15, %87
  %22 = phi ptr [ null, %15 ], [ %89, %87 ]
  %23 = phi i64 [ 0, %15 ], [ %88, %87 ]
  %24 = phi i64 [ 0, %15 ], [ %90, %87 ]
  %25 = load i32, ptr %16, align 8, !tbaa !108
  %26 = icmp ult i32 %25, 2
  br i1 %26, label %27, label %31

27:                                               ; preds = %21
  %28 = load ptr, ptr %8, align 8, !tbaa !110
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %24
  %30 = load i64, ptr %29, align 8, !tbaa !22
  br label %46

31:                                               ; preds = %21
  %32 = icmp eq i32 %25, 2
  %33 = load ptr, ptr %8, align 8, !tbaa !110
  br i1 %32, label %34, label %38

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i32, ptr %33, i64 %24
  %36 = load i32, ptr %35, align 4, !tbaa !10
  %37 = sext i32 %36 to i64
  br label %46

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw i8, ptr %33, i64 %24
  %40 = load i8, ptr %39, align 1, !tbaa !21
  %41 = icmp eq i32 %25, 3
  %42 = zext i8 %40 to i64
  %43 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %42
  %44 = ptrtoint ptr %43 to i64
  %45 = select i1 %41, i64 %42, i64 %44
  br label %46

46:                                               ; preds = %27, %34, %38
  %47 = phi i64 [ %30, %27 ], [ %37, %34 ], [ %45, %38 ]
  %48 = inttoptr i64 %47 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %49 = lshr i64 %47, 4
  %50 = and i64 %49, 15
  %51 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !64, !noalias !169
  %53 = icmp eq ptr %52, %48
  br i1 %53, label %54, label %55

54:                                               ; preds = %46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %51, i64 24, i1 false), !tbaa.struct !69
  br label %56

55:                                               ; preds = %46
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %48)
  br label %56

56:                                               ; preds = %54, %55
  %57 = load i64, ptr %17, align 8, !tbaa !70
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  %58 = icmp eq ptr %22, null
  br i1 %58, label %87, label %59

59:                                               ; preds = %56
  %60 = add i64 %23, 1
  %61 = add i64 %60, %57
  %62 = icmp sgt i64 %61, %1
  br i1 %62, label %74, label %63

63:                                               ; preds = %59
  %64 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %22) #39
  %65 = add i64 %64, 2
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %66, ptr nonnull readonly align 1 %22, i64 %64, i1 false)
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 %64
  store i16 32, ptr %67, align 1
  %68 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %66) #39
  %69 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #39
  %70 = add i64 %69, 1
  %71 = add i64 %70, %68
  %72 = tail call fastcc ptr @rt_alloc(i64 noundef %71, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %72, ptr nonnull readonly align 1 %66, i64 %68, i1 false)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 %68
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 1 %48, i64 %70, i1 false)
  br label %87

74:                                               ; preds = %59
  %75 = ptrtoint ptr %22 to i64
  %76 = load i32, ptr %18, align 8, !tbaa !112
  %77 = load i32, ptr %11, align 4, !tbaa !111
  %78 = icmp eq i32 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %80 = load i32, ptr %18, align 8, !tbaa !112
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i32 [ %80, %79 ], [ %76, %74 ]
  %83 = load ptr, ptr %9, align 8, !tbaa !110
  %84 = add i32 %82, 1
  store i32 %84, ptr %18, align 8, !tbaa !112
  %85 = zext i32 %82 to i64
  %86 = getelementptr inbounds nuw i64, ptr %83, i64 %85
  store i64 %75, ptr %86, align 8, !tbaa !22
  br label %87

87:                                               ; preds = %81, %56, %63
  %88 = phi i64 [ %61, %63 ], [ %57, %56 ], [ %57, %81 ]
  %89 = phi ptr [ %72, %63 ], [ %48, %56 ], [ %48, %81 ]
  %90 = add nuw nsw i64 %24, 1
  %91 = load i32, ptr %12, align 8, !tbaa !112
  %92 = zext i32 %91 to i64
  %93 = icmp samesign ult i64 %90, %92
  br i1 %93, label %21, label %19, !llvm.loop !172

94:                                               ; preds = %19
  %95 = ptrtoint ptr %89 to i64
  %96 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %97 = load i32, ptr %96, align 8, !tbaa !112
  %98 = load i32, ptr %11, align 4, !tbaa !111
  %99 = icmp eq i32 %97, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %94
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %101 = load i32, ptr %96, align 8, !tbaa !112
  br label %102

102:                                              ; preds = %94, %100
  %103 = phi i32 [ %101, %100 ], [ %97, %94 ]
  %104 = load ptr, ptr %9, align 8, !tbaa !110
  %105 = add i32 %103, 1
  store i32 %105, ptr %96, align 8, !tbaa !112
  %106 = zext i32 %103 to i64
  %107 = getelementptr inbounds nuw i64, ptr %104, i64 %106
  store i64 %95, ptr %107, align 8, !tbaa !22
  br label %108

108:                                              ; preds = %7, %102, %19
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i32 1, ptr %4, align 8, !tbaa !108
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store i32 0, ptr %5, align 4, !tbaa !111
  %6 = load i8, ptr %0, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %128, label %8

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %10

10:                                               ; preds = %27, %8
  %11 = phi i8 [ %6, %8 ], [ %28, %27 ]
  %12 = phi ptr [ %0, %8 ], [ %29, %27 ]
  %13 = and i8 %11, -33
  %14 = add i8 %13, -65
  %15 = icmp ult i8 %14, 26
  br i1 %15, label %30, label %16

16:                                               ; preds = %10
  %17 = add i8 %11, -48
  %18 = icmp ult i8 %17, 10
  %19 = icmp eq i8 %11, 95
  %20 = or i1 %19, %18
  %21 = icmp slt i8 %11, 0
  %22 = or i1 %21, %20
  br i1 %22, label %30, label %23

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %25 = load i8, ptr %24, align 1, !tbaa !21
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %30, label %27

27:                                               ; preds = %23, %125
  %28 = phi i8 [ %25, %23 ], [ %126, %125 ]
  %29 = phi ptr [ %24, %23 ], [ %35, %125 ]
  br label %10, !llvm.loop !173

30:                                               ; preds = %10, %23, %16
  %31 = phi i8 [ %11, %10 ], [ 0, %23 ], [ %11, %16 ]
  %32 = phi ptr [ %12, %10 ], [ %24, %23 ], [ %12, %16 ]
  br label %33

33:                                               ; preds = %63, %30
  %34 = phi i8 [ %31, %30 ], [ %65, %63 ]
  %35 = phi ptr [ %32, %30 ], [ %64, %63 ]
  %36 = and i8 %34, -33
  %37 = add i8 %36, -65
  %38 = icmp ult i8 %37, 26
  br i1 %38, label %63, label %39

39:                                               ; preds = %33
  %40 = add i8 %34, -48
  %41 = icmp ult i8 %40, 10
  %42 = icmp eq i8 %34, 95
  %43 = or i1 %42, %41
  %44 = icmp slt i8 %34, 0
  %45 = or i1 %44, %43
  br i1 %45, label %63, label %46

46:                                               ; preds = %39
  %47 = icmp eq i8 %34, 39
  %48 = icmp ugt ptr %35, %32
  %49 = and i1 %48, %47
  br i1 %49, label %50, label %66

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %35, i64 1
  %52 = load i8, ptr %51, align 1, !tbaa !21
  %53 = and i8 %52, -33
  %54 = add i8 %53, -65
  %55 = icmp ult i8 %54, 26
  br i1 %55, label %63, label %56

56:                                               ; preds = %50
  %57 = add i8 %52, -48
  %58 = icmp ult i8 %57, 10
  %59 = icmp eq i8 %52, 95
  %60 = or i1 %59, %58
  %61 = icmp slt i8 %52, 0
  %62 = or i1 %61, %60
  br i1 %62, label %63, label %67

63:                                               ; preds = %50, %33, %39, %56
  %64 = getelementptr inbounds nuw i8, ptr %35, i64 1
  %65 = load i8, ptr %64, align 1, !tbaa !21
  br label %33, !llvm.loop !174

66:                                               ; preds = %46
  br i1 %48, label %67, label %125

67:                                               ; preds = %56, %66
  %68 = ptrtoint ptr %35 to i64
  %69 = ptrtoint ptr %32 to i64
  %70 = sub i64 %68, %69
  %71 = add i64 %70, 1
  %72 = tail call fastcc ptr @rt_alloc(i64 noundef %71, i1 noundef zeroext false)
  %73 = icmp ugt i64 %70, 32
  br i1 %73, label %74, label %75

74:                                               ; preds = %67
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %72, ptr nonnull readonly align 1 %32, i64 %70, i1 false)
  br label %110

75:                                               ; preds = %67
  %76 = icmp samesign ugt i64 %70, 15
  br i1 %76, label %77, label %82

77:                                               ; preds = %75
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %78 = getelementptr inbounds nuw i8, ptr %32, i64 %70
  %79 = getelementptr inbounds i8, ptr %78, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %79, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %72, ptr noundef nonnull readonly align 1 dereferenceable(16) %32, i64 16, i1 false)
  %80 = getelementptr inbounds nuw i8, ptr %72, i64 %70
  %81 = getelementptr inbounds i8, ptr %80, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %81, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %110

82:                                               ; preds = %75
  %83 = icmp samesign ugt i64 %70, 7
  br i1 %83, label %84, label %91

84:                                               ; preds = %82
  %85 = load i64, ptr %32, align 1
  %86 = getelementptr inbounds nuw i8, ptr %32, i64 %70
  %87 = getelementptr inbounds i8, ptr %86, i64 -8
  %88 = load i64, ptr %87, align 1
  store i64 %85, ptr %72, align 1
  %89 = getelementptr inbounds nuw i8, ptr %72, i64 %70
  %90 = getelementptr inbounds i8, ptr %89, i64 -8
  store i64 %88, ptr %90, align 1
  br label %110

91:                                               ; preds = %82
  %92 = icmp samesign ugt i64 %70, 3
  br i1 %92, label %93, label %100

93:                                               ; preds = %91
  %94 = load i32, ptr %32, align 1
  %95 = getelementptr inbounds nuw i8, ptr %32, i64 %70
  %96 = getelementptr inbounds i8, ptr %95, i64 -4
  %97 = load i32, ptr %96, align 1
  store i32 %94, ptr %72, align 1
  %98 = getelementptr inbounds nuw i8, ptr %72, i64 %70
  %99 = getelementptr inbounds i8, ptr %98, i64 -4
  store i32 %97, ptr %99, align 1
  br label %110

100:                                              ; preds = %91
  %101 = lshr i64 %70, 1
  %102 = getelementptr inbounds nuw i8, ptr %32, i64 %101
  %103 = load i8, ptr %102, align 1, !tbaa !21
  %104 = add nsw i64 %70, -1
  %105 = getelementptr inbounds nuw i8, ptr %32, i64 %104
  %106 = load i8, ptr %105, align 1, !tbaa !21
  %107 = load i8, ptr %32, align 1, !tbaa !21
  store i8 %107, ptr %72, align 1, !tbaa !21
  %108 = getelementptr inbounds nuw i8, ptr %72, i64 %101
  store i8 %103, ptr %108, align 1, !tbaa !21
  %109 = getelementptr inbounds nuw i8, ptr %72, i64 %104
  store i8 %106, ptr %109, align 1, !tbaa !21
  br label %110

110:                                              ; preds = %74, %77, %84, %93, %100
  %111 = getelementptr inbounds nuw i8, ptr %72, i64 %70
  store i8 0, ptr %111, align 1, !tbaa !21
  %112 = ptrtoint ptr %72 to i64
  %113 = load i32, ptr %9, align 8, !tbaa !112
  %114 = load i32, ptr %5, align 4, !tbaa !111
  %115 = icmp eq i32 %113, %114
  br i1 %115, label %116, label %118

116:                                              ; preds = %110
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %117 = load i32, ptr %9, align 8, !tbaa !112
  br label %118

118:                                              ; preds = %110, %116
  %119 = phi i32 [ %117, %116 ], [ %113, %110 ]
  %120 = load ptr, ptr %3, align 8, !tbaa !110
  %121 = add i32 %119, 1
  store i32 %121, ptr %9, align 8, !tbaa !112
  %122 = zext i32 %119 to i64
  %123 = getelementptr inbounds nuw i64, ptr %120, i64 %122
  store i64 %112, ptr %123, align 8, !tbaa !22
  %124 = load i8, ptr %35, align 1, !tbaa !21
  br label %125

125:                                              ; preds = %118, %66
  %126 = phi i8 [ %124, %118 ], [ %34, %66 ]
  %127 = icmp eq i8 %126, 0
  br i1 %127, label %128, label %27

128:                                              ; preds = %125, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %0, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !175
  %7 = icmp ne i64 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 29
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !179
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_filled(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr %0, align 8, !tbaa !180
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7, !prof !181

5:                                                ; preds = %2
  %6 = tail call fastcc ptr @fill_field(ptr noundef nonnull %0, i64 noundef %1)
  br label %7

7:                                                ; preds = %2, %5
  %8 = phi ptr [ %6, %5 ], [ %3, %2 ]
  ret ptr %8
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @fill_field(ptr noundef writeonly captures(none) initializes((0, 8)) %0, i64 noundef %1) unnamed_addr #0 {
  %3 = icmp slt i64 %1, 8
  br i1 %3, label %4, label %9

4:                                                ; preds = %2
  %5 = trunc i64 %1 to i32
  %6 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  store i32 %5, ptr %7, align 8, !tbaa !108
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 12
  store i32 0, ptr %8, align 4, !tbaa !111
  br label %17

9:                                                ; preds = %2
  %10 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %12 = trunc i64 %1 to i8
  %13 = and i8 %12, 1
  store i8 %13, ptr %11, align 4, !tbaa !175
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 29
  %15 = lshr i8 %12, 1
  %16 = and i8 %15, 1
  store i8 %16, ptr %14, align 1, !tbaa !179
  br label %17

17:                                               ; preds = %9, %4
  %18 = phi ptr [ %6, %4 ], [ %10, %9 ]
  store ptr %18, ptr %0, align 8, !tbaa !180
  ret ptr %18
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal nonnull ptr @rt_seen(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = load ptr, ptr %0, align 8, !tbaa !180
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %12, !prof !181

5:                                                ; preds = %2
  %6 = icmp slt i64 %1, 8
  br i1 %6, label %7, label %9

7:                                                ; preds = %5
  %8 = getelementptr inbounds %struct.List, ptr @empty_lists, i64 %1
  br label %12

9:                                                ; preds = %5
  %10 = and i64 %1, 3
  %11 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %10
  br label %12

12:                                               ; preds = %2, %7, %9
  %13 = phi ptr [ %11, %9 ], [ %8, %7 ], [ %3, %2 ]
  ret ptr %13
}

; Function Attrs: nounwind uwtable
define internal nonnull ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = alloca i32, align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !175, !range !43, !noundef !73
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %23, label %11

11:                                               ; preds = %7, %11
  %12 = phi i8 [ %19, %11 ], [ %9, %7 ]
  %13 = phi ptr [ %18, %11 ], [ %8, %7 ]
  %14 = phi i64 [ %17, %11 ], [ -3750763034362895579, %7 ]
  %15 = zext i8 %12 to i64
  %16 = xor i64 %14, %15
  %17 = mul i64 %16, 1099511628211
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !182

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %35

31:                                               ; preds = %23
  %32 = load ptr, ptr %0, align 8, !tbaa !183
  %33 = getelementptr inbounds nuw %struct.Entry, ptr %32, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  br label %191

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %37 = load i32, ptr %36, align 4, !tbaa !184
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i32, ptr %38, align 8, !tbaa !185
  %40 = icmp eq i32 %37, %39
  br i1 %40, label %41, label %145

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load i32, ptr %42, align 8, !tbaa !186
  %44 = zext i32 %43 to i64
  %45 = shl nuw nsw i64 %44, 1
  br label %46

46:                                               ; preds = %46, %41
  %47 = phi i64 [ 4, %41 ], [ %49, %46 ]
  %48 = icmp samesign ult i64 %47, %45
  %49 = shl nuw nsw i64 %47, 1
  br i1 %48, label %46, label %50, !llvm.loop !187

50:                                               ; preds = %46
  %51 = icmp samesign ugt i64 %47, 536870912
  br i1 %51, label %52, label %53

52:                                               ; preds = %50
  tail call fastcc void @out_of_memory() #52
  unreachable

53:                                               ; preds = %50
  %54 = load ptr, ptr %0, align 8, !tbaa !183
  %55 = shl nuw nsw i64 %47, 4
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %57 = load i8, ptr %56, align 1, !tbaa !179, !range !43, !noundef !73
  %58 = trunc nuw i8 %57 to i1
  %59 = tail call fastcc ptr @rt_alloc(i64 noundef %55, i1 noundef zeroext %58)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !188
  %62 = icmp samesign ult i64 %47, 9
  %63 = select i1 %62, i64 1, i64 3
  %64 = shl nuw nsw i64 %47, 2
  %65 = mul nuw nsw i64 %64, %63
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef zeroext false)
  %67 = icmp samesign ugt i64 %47, 8
  br i1 %67, label %68, label %71

68:                                               ; preds = %53
  %69 = getelementptr inbounds nuw i32, ptr %66, i64 %47
  %70 = shl nuw nsw i64 %47, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %69, i8 0, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %68, %53
  %72 = load i32, ptr %36, align 4, !tbaa !184
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %81

74:                                               ; preds = %71
  store ptr %59, ptr %0, align 8, !tbaa !183
  store ptr %66, ptr %60, align 8, !tbaa !188
  %75 = trunc nuw nsw i64 %47 to i32
  store i32 %75, ptr %38, align 8, !tbaa !185
  br label %143

76:                                               ; preds = %96
  store ptr %59, ptr %0, align 8, !tbaa !183
  store ptr %66, ptr %60, align 8, !tbaa !188
  %77 = trunc nuw nsw i64 %47 to i32
  store i32 %77, ptr %38, align 8, !tbaa !185
  store i32 %98, ptr %36, align 4, !tbaa !184
  %78 = icmp eq i32 %98, 0
  br i1 %78, label %143, label %79

79:                                               ; preds = %76
  %80 = zext i32 %98 to i64
  br label %104

81:                                               ; preds = %71, %96
  %82 = phi i32 [ %97, %96 ], [ %72, %71 ]
  %83 = phi i64 [ %99, %96 ], [ 0, %71 ]
  %84 = phi i32 [ %98, %96 ], [ 0, %71 ]
  %85 = getelementptr inbounds nuw i32, ptr %61, i64 %83
  %86 = load i32, ptr %85, align 4, !tbaa !10
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %96, label %88

88:                                               ; preds = %81
  %89 = zext i32 %84 to i64
  %90 = getelementptr inbounds nuw %struct.Entry, ptr %59, i64 %89
  %91 = getelementptr inbounds nuw %struct.Entry, ptr %54, i64 %83
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %90, ptr noundef nonnull align 8 dereferenceable(16) %91, i64 16, i1 false), !tbaa.struct !135
  %92 = load i32, ptr %85, align 4, !tbaa !10
  %93 = add i32 %84, 1
  %94 = getelementptr inbounds nuw i32, ptr %66, i64 %89
  store i32 %92, ptr %94, align 4, !tbaa !10
  %95 = load i32, ptr %36, align 4, !tbaa !184
  br label %96

96:                                               ; preds = %88, %81
  %97 = phi i32 [ %95, %88 ], [ %82, %81 ]
  %98 = phi i32 [ %93, %88 ], [ %84, %81 ]
  %99 = add nuw nsw i64 %83, 1
  %100 = zext i32 %97 to i64
  %101 = icmp samesign ult i64 %99, %100
  br i1 %101, label %81, label %76, !llvm.loop !189

102:                                              ; preds = %140
  %103 = load i32, ptr %38, align 8, !tbaa !185
  br label %104

104:                                              ; preds = %102, %79
  %105 = phi i32 [ %103, %102 ], [ %77, %79 ]
  %106 = phi i64 [ %141, %102 ], [ 0, %79 ]
  %107 = icmp ult i32 %105, 9
  br i1 %107, label %108, label %110

108:                                              ; preds = %104
  %109 = add nuw nsw i64 %106, 1
  br label %140

110:                                              ; preds = %104
  %111 = zext i32 %105 to i64
  %112 = getelementptr inbounds nuw i32, ptr %66, i64 %111
  %113 = shl i32 %105, 1
  %114 = add i32 %113, -1
  %115 = getelementptr inbounds nuw i32, ptr %66, i64 %106
  %116 = load i32, ptr %115, align 4, !tbaa !10
  %117 = getelementptr inbounds nuw %struct.Entry, ptr %59, i64 %106
  %118 = load i64, ptr %117, align 8, !tbaa !190
  %119 = load i8, ptr %4, align 4, !tbaa !175, !range !43, !noundef !73
  %120 = trunc nuw i8 %119 to i1
  %121 = lshr i32 %116, 1
  %122 = trunc i64 %118 to i32
  %123 = select i1 %120, i32 %121, i32 %122
  %124 = select i1 %120, i32 1, i32 %116
  br label %125

125:                                              ; preds = %125, %110
  %126 = phi i32 [ %123, %110 ], [ %132, %125 ]
  %127 = and i32 %126, %114
  %128 = zext i32 %127 to i64
  %129 = getelementptr inbounds nuw i32, ptr %112, i64 %128
  %130 = load i32, ptr %129, align 4, !tbaa !10
  %131 = icmp eq i32 %130, 0
  %132 = add i32 %126, %124
  br i1 %131, label %133, label %125, !llvm.loop !192

133:                                              ; preds = %125
  %134 = getelementptr inbounds nuw i32, ptr %112, i64 %128
  %135 = sub i32 0, %113
  %136 = and i32 %116, %135
  %137 = add nuw nsw i64 %106, 1
  %138 = trunc nuw i64 %137 to i32
  %139 = or i32 %136, %138
  store i32 %139, ptr %134, align 4, !tbaa !10
  br label %140

140:                                              ; preds = %133, %108
  %141 = phi i64 [ %109, %108 ], [ %137, %133 ]
  %142 = icmp eq i64 %141, %80
  br i1 %142, label %143, label %102, !llvm.loop !193

143:                                              ; preds = %140, %74, %76
  tail call fastcc void @give_back(ptr noundef %54)
  tail call fastcc void @give_back(ptr noundef %61)
  %144 = load i32, ptr %36, align 4, !tbaa !184
  br label %145

145:                                              ; preds = %143, %35
  %146 = phi i32 [ %144, %143 ], [ %37, %35 ]
  %147 = load ptr, ptr %0, align 8, !tbaa !183
  %148 = zext i32 %146 to i64
  %149 = getelementptr inbounds nuw %struct.Entry, ptr %147, i64 %148
  store i64 %1, ptr %149, align 8, !tbaa !22
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 8
  store i64 0, ptr %150, align 8, !tbaa !22
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %152 = load ptr, ptr %151, align 8, !tbaa !188
  %153 = getelementptr inbounds nuw i32, ptr %152, i64 %148
  store i32 %28, ptr %153, align 4, !tbaa !10
  %154 = load i32, ptr %36, align 4, !tbaa !184
  %155 = add i32 %154, 1
  store i32 %155, ptr %36, align 4, !tbaa !184
  %156 = load i32, ptr %38, align 8, !tbaa !185
  %157 = icmp ult i32 %156, 9
  br i1 %157, label %187, label %158

158:                                              ; preds = %145
  %159 = zext i32 %156 to i64
  %160 = getelementptr inbounds nuw i32, ptr %152, i64 %159
  %161 = shl i32 %156, 1
  %162 = add i32 %161, -1
  %163 = zext i32 %154 to i64
  %164 = getelementptr inbounds nuw i32, ptr %152, i64 %163
  %165 = load i32, ptr %164, align 4, !tbaa !10
  %166 = getelementptr inbounds nuw %struct.Entry, ptr %147, i64 %163
  %167 = load i64, ptr %166, align 8, !tbaa !190
  %168 = load i8, ptr %4, align 4, !tbaa !175, !range !43, !noundef !73
  %169 = trunc nuw i8 %168 to i1
  %170 = lshr i32 %165, 1
  %171 = trunc i64 %167 to i32
  %172 = select i1 %169, i32 %170, i32 %171
  %173 = select i1 %169, i32 1, i32 %165
  br label %174

174:                                              ; preds = %174, %158
  %175 = phi i32 [ %172, %158 ], [ %181, %174 ]
  %176 = and i32 %175, %162
  %177 = zext i32 %176 to i64
  %178 = getelementptr inbounds nuw i32, ptr %160, i64 %177
  %179 = load i32, ptr %178, align 4, !tbaa !10
  %180 = icmp eq i32 %179, 0
  %181 = add i32 %175, %173
  br i1 %180, label %182, label %174, !llvm.loop !192

182:                                              ; preds = %174
  %183 = getelementptr inbounds nuw i32, ptr %160, i64 %177
  %184 = sub i32 0, %161
  %185 = and i32 %165, %184
  %186 = or i32 %185, %155
  store i32 %186, ptr %183, align 4, !tbaa !10
  br label %187

187:                                              ; preds = %145, %182
  %188 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %189 = load i32, ptr %188, align 8, !tbaa !186
  %190 = add i32 %189, 1
  store i32 %190, ptr %188, align 8, !tbaa !186
  br label %191

191:                                              ; preds = %187, %31
  %192 = phi ptr [ %34, %31 ], [ %150, %187 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret ptr %192
}

; Function Attrs: inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2, ptr noundef nonnull writeonly captures(none) %3) unnamed_addr #27 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i32, ptr %5, align 8, !tbaa !186
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %142, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i32, ptr %9, align 8, !tbaa !185
  %11 = icmp ult i32 %10, 9
  br i1 %11, label %12, label %66

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %14 = load i32, ptr %13, align 4, !tbaa !184
  %15 = zext i32 %14 to i64
  %16 = icmp eq i32 %14, 0
  br i1 %16, label %142, label %17

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load ptr, ptr %18, align 8, !tbaa !188
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %21 = inttoptr i64 %1 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 2
  br label %24

24:                                               ; preds = %17, %63
  %25 = phi i64 [ 0, %17 ], [ %64, %63 ]
  %26 = getelementptr inbounds nuw i32, ptr %19, i64 %25
  %27 = load i32, ptr %26, align 4, !tbaa !10
  %28 = icmp eq i32 %27, %2
  br i1 %28, label %29, label %63

29:                                               ; preds = %24
  %30 = load ptr, ptr %0, align 8, !tbaa !183
  %31 = getelementptr inbounds nuw %struct.Entry, ptr %30, i64 %25
  %32 = load i64, ptr %31, align 8, !tbaa !190
  %33 = icmp eq i64 %32, %1
  br i1 %33, label %142, label %34

34:                                               ; preds = %29
  %35 = load i8, ptr %20, align 4, !tbaa !175, !range !43, !noundef !73
  %36 = trunc nuw i8 %35 to i1
  br i1 %36, label %37, label %63

37:                                               ; preds = %34
  %38 = inttoptr i64 %32 to ptr
  %39 = load i8, ptr %38, align 1, !tbaa !21
  %40 = zext i8 %39 to i32
  %41 = load i8, ptr %21, align 1, !tbaa !21
  %42 = zext i8 %41 to i32
  %43 = sub nsw i32 %40, %42
  %44 = icmp ne i32 %43, 0
  %45 = icmp eq i8 %41, 0
  %46 = or i1 %45, %44
  br i1 %46, label %60, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %38, i64 1
  %49 = load i8, ptr %48, align 1, !tbaa !21
  %50 = zext i8 %49 to i32
  %51 = load i8, ptr %22, align 1, !tbaa !21
  %52 = zext i8 %51 to i32
  %53 = sub nsw i32 %50, %52
  %54 = icmp ne i32 %53, 0
  %55 = icmp eq i8 %51, 0
  %56 = or i1 %55, %54
  br i1 %56, label %60, label %57

57:                                               ; preds = %47
  %58 = getelementptr inbounds nuw i8, ptr %38, i64 2
  %59 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %58, ptr noundef nonnull readonly %23)
  br label %60

60:                                               ; preds = %37, %47, %57
  %61 = phi i32 [ %53, %47 ], [ %43, %37 ], [ %59, %57 ]
  %62 = icmp eq i32 %61, 0
  br i1 %62, label %142, label %63

63:                                               ; preds = %34, %24, %60
  %64 = add nuw nsw i64 %25, 1
  %65 = icmp eq i64 %64, %15
  br i1 %65, label %142, label %24, !llvm.loop !194

66:                                               ; preds = %8
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %68 = load ptr, ptr %67, align 8, !tbaa !188
  %69 = zext i32 %10 to i64
  %70 = getelementptr inbounds nuw i32, ptr %68, i64 %69
  %71 = shl i32 %10, 1
  %72 = add i32 %71, -1
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %74 = load i8, ptr %73, align 4, !tbaa !175, !range !43, !noundef !73
  %75 = trunc nuw i8 %74 to i1
  %76 = lshr i32 %2, 1
  %77 = trunc i64 %1 to i32
  %78 = select i1 %75, i32 %76, i32 %77
  %79 = select i1 %75, i32 1, i32 %2
  %80 = and i32 %78, %72
  %81 = zext i32 %80 to i64
  %82 = getelementptr inbounds nuw i32, ptr %70, i64 %81
  %83 = load i32, ptr %82, align 4, !tbaa !10
  %84 = icmp eq i32 %83, 0
  br i1 %84, label %142, label %85

85:                                               ; preds = %66
  %86 = sub i32 0, %71
  %87 = inttoptr i64 %1 to ptr
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 1
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 2
  br label %90

90:                                               ; preds = %85, %135
  %91 = phi i32 [ %83, %85 ], [ %140, %135 ]
  %92 = phi i32 [ %80, %85 ], [ %137, %135 ]
  %93 = phi i32 [ %78, %85 ], [ %136, %135 ]
  %94 = xor i32 %91, %2
  %95 = and i32 %94, %86
  %96 = icmp eq i32 %95, 0
  br i1 %96, label %97, label %135

97:                                               ; preds = %90
  %98 = and i32 %91, %72
  %99 = icmp eq i32 %98, 0
  br i1 %99, label %135, label %100

100:                                              ; preds = %97
  %101 = add i32 %98, -1
  %102 = zext i32 %101 to i64
  %103 = load ptr, ptr %0, align 8, !tbaa !183
  %104 = getelementptr inbounds nuw %struct.Entry, ptr %103, i64 %102
  %105 = load i64, ptr %104, align 8, !tbaa !190
  %106 = icmp eq i64 %105, %1
  br i1 %106, label %134, label %107

107:                                              ; preds = %100
  br i1 %75, label %108, label %135

108:                                              ; preds = %107
  %109 = inttoptr i64 %105 to ptr
  %110 = load i8, ptr %109, align 1, !tbaa !21
  %111 = zext i8 %110 to i32
  %112 = load i8, ptr %87, align 1, !tbaa !21
  %113 = zext i8 %112 to i32
  %114 = sub nsw i32 %111, %113
  %115 = icmp ne i32 %114, 0
  %116 = icmp eq i8 %112, 0
  %117 = or i1 %116, %115
  br i1 %117, label %131, label %118

118:                                              ; preds = %108
  %119 = getelementptr inbounds nuw i8, ptr %109, i64 1
  %120 = load i8, ptr %119, align 1, !tbaa !21
  %121 = zext i8 %120 to i32
  %122 = load i8, ptr %88, align 1, !tbaa !21
  %123 = zext i8 %122 to i32
  %124 = sub nsw i32 %121, %123
  %125 = icmp ne i32 %124, 0
  %126 = icmp eq i8 %122, 0
  %127 = or i1 %126, %125
  br i1 %127, label %131, label %128

128:                                              ; preds = %118
  %129 = getelementptr inbounds nuw i8, ptr %109, i64 2
  %130 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %129, ptr noundef nonnull readonly %89)
  br label %131

131:                                              ; preds = %108, %118, %128
  %132 = phi i32 [ %124, %118 ], [ %114, %108 ], [ %130, %128 ]
  %133 = icmp eq i32 %132, 0
  br i1 %133, label %134, label %135

134:                                              ; preds = %100, %131
  store i32 %92, ptr %3, align 4, !tbaa !10
  br label %142

135:                                              ; preds = %107, %90, %97, %131
  %136 = add i32 %93, %79
  %137 = and i32 %136, %72
  %138 = zext i32 %137 to i64
  %139 = getelementptr inbounds nuw i32, ptr %70, i64 %138
  %140 = load i32, ptr %139, align 4, !tbaa !10
  %141 = icmp eq i32 %140, 0
  br i1 %141, label %142, label %90

142:                                              ; preds = %135, %63, %60, %29, %66, %12, %134, %4
  %143 = phi i64 [ -1, %4 ], [ -1, %12 ], [ %102, %134 ], [ %25, %29 ], [ -1, %66 ], [ %25, %60 ], [ -1, %63 ], [ -1, %135 ]
  ret i64 %143
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_list(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %5 = load i64, ptr %4, align 8, !tbaa !22
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %14

7:                                                ; preds = %3
  %8 = trunc i64 %2 to i32
  %9 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store i32 %8, ptr %10, align 8, !tbaa !108
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 12
  store i32 0, ptr %11, align 4, !tbaa !111
  %12 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %13 = ptrtoint ptr %9 to i64
  store i64 %13, ptr %12, align 8, !tbaa !22
  br label %14

14:                                               ; preds = %7, %3
  %15 = phi i64 [ %5, %3 ], [ %13, %7 ]
  %16 = inttoptr i64 %15 to ptr
  ret ptr %16
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_map(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %6 = load i64, ptr %5, align 8, !tbaa !22
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %4
  %9 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %10 = icmp ne i64 %2, 0
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 28
  %12 = zext i1 %10 to i8
  store i8 %12, ptr %11, align 4, !tbaa !175
  %13 = icmp ne i64 %3, 0
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 29
  %15 = zext i1 %13 to i8
  store i8 %15, ptr %14, align 1, !tbaa !179
  %16 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %17 = ptrtoint ptr %9 to i64
  store i64 %17, ptr %16, align 8, !tbaa !22
  br label %18

18:                                               ; preds = %8, %4
  %19 = phi i64 [ %6, %4 ], [ %17, %8 ]
  %20 = inttoptr i64 %19 to ptr
  ret ptr %20
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #28 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %83, label %4

4:                                                ; preds = %2
  %5 = load i8, ptr %1, align 1, !tbaa !21
  switch i8 %5, label %83 [
    i8 91, label %6
    i8 123, label %45
  ]

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !21
  switch i8 %8, label %83 [
    i8 91, label %9
    i8 123, label %9
  ]

9:                                                ; preds = %6, %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8, !tbaa !112
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %83, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %15

15:                                               ; preds = %13, %38
  %16 = phi i64 [ 0, %13 ], [ %41, %38 ]
  %17 = load i32, ptr %14, align 8, !tbaa !108
  %18 = icmp ult i32 %17, 2
  br i1 %18, label %19, label %23

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8, !tbaa !110
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %16
  %22 = load i64, ptr %21, align 8, !tbaa !22
  br label %38

23:                                               ; preds = %15
  %24 = icmp eq i32 %17, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %24, label %26, label %30

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i32, ptr %25, i64 %16
  %28 = load i32, ptr %27, align 4, !tbaa !10
  %29 = sext i32 %28 to i64
  br label %38

30:                                               ; preds = %23
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 %16
  %32 = load i8, ptr %31, align 1, !tbaa !21
  %33 = icmp eq i32 %17, 3
  %34 = zext i8 %32 to i64
  %35 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %34
  %36 = ptrtoint ptr %35 to i64
  %37 = select i1 %33, i64 %34, i64 %36
  br label %38

38:                                               ; preds = %19, %26, %30
  %39 = phi i64 [ %22, %19 ], [ %29, %26 ], [ %37, %30 ]
  %40 = inttoptr i64 %39 to ptr
  tail call void @rt_text_keys(ptr noundef %40, ptr noundef nonnull %7)
  %41 = add nuw nsw i64 %16, 1
  %42 = load i32, ptr %10, align 8, !tbaa !112
  %43 = zext i32 %42 to i64
  %44 = icmp samesign ult i64 %41, %43
  br i1 %44, label %15, label %83, !llvm.loop !195

45:                                               ; preds = %4
  %46 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.24, i64 noundef 6) #39
  %47 = icmp eq i32 %46, 0
  br i1 %47, label %48, label %54

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %50 = load i32, ptr %49, align 8, !tbaa !186
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 28
  store i8 1, ptr %53, align 4, !tbaa !175
  br label %54

54:                                               ; preds = %52, %48, %45
  %55 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #39
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 2
  %57 = load i8, ptr %56, align 1, !tbaa !21
  switch i8 %57, label %83 [
    i8 91, label %58
    i8 123, label %58
  ]

58:                                               ; preds = %54, %54
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %60 = load i32, ptr %59, align 4, !tbaa !184
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %83, label %62

62:                                               ; preds = %58
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %64

64:                                               ; preds = %62, %78
  %65 = phi i32 [ %60, %62 ], [ %79, %78 ]
  %66 = phi i64 [ 0, %62 ], [ %80, %78 ]
  %67 = load ptr, ptr %63, align 8, !tbaa !188
  %68 = getelementptr inbounds nuw i32, ptr %67, i64 %66
  %69 = load i32, ptr %68, align 4, !tbaa !10
  %70 = icmp eq i32 %69, 0
  br i1 %70, label %78, label %71

71:                                               ; preds = %64
  %72 = load ptr, ptr %0, align 8, !tbaa !183
  %73 = getelementptr inbounds nuw %struct.Entry, ptr %72, i64 %66
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 8
  %75 = load i64, ptr %74, align 8, !tbaa !196
  %76 = inttoptr i64 %75 to ptr
  tail call void @rt_text_keys(ptr noundef %76, ptr noundef nonnull %56)
  %77 = load i32, ptr %59, align 4, !tbaa !184
  br label %78

78:                                               ; preds = %64, %71
  %79 = phi i32 [ %65, %64 ], [ %77, %71 ]
  %80 = add nuw nsw i64 %66, 1
  %81 = zext i32 %79 to i64
  %82 = icmp samesign ult i64 %80, %81
  br i1 %82, label %64, label %83, !llvm.loop !197

83:                                               ; preds = %78, %38, %58, %9, %54, %4, %6, %2
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !22
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -1, 4294967295) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !175, !range !43, !noundef !73
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %23, label %11

11:                                               ; preds = %7, %11
  %12 = phi i8 [ %19, %11 ], [ %9, %7 ]
  %13 = phi ptr [ %18, %11 ], [ %8, %7 ]
  %14 = phi i64 [ %17, %11 ], [ -3750763034362895579, %7 ]
  %15 = zext i8 %12 to i64
  %16 = xor i64 %14, %15
  %17 = mul i64 %16, 1099511628211
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !182

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret i64 %29
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_map_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !175, !range !43, !noundef !73
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %8, label %22

8:                                                ; preds = %3
  %9 = inttoptr i64 %1 to ptr
  %10 = load i8, ptr %9, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %24, label %12

12:                                               ; preds = %8, %12
  %13 = phi i8 [ %20, %12 ], [ %10, %8 ]
  %14 = phi ptr [ %19, %12 ], [ %9, %8 ]
  %15 = phi i64 [ %18, %12 ], [ -3750763034362895579, %8 ]
  %16 = zext i8 %13 to i64
  %17 = xor i64 %15, %16
  %18 = mul i64 %17, 1099511628211
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %20 = load i8, ptr %19, align 1, !tbaa !21
  %21 = icmp eq i8 %20, 0
  br i1 %21, label %24, label %12, !llvm.loop !182

22:                                               ; preds = %3
  %23 = xor i64 %1, -3750763034362895579
  br label %24

24:                                               ; preds = %12, %8, %22
  %25 = phi i64 [ %23, %22 ], [ -3750763034362895579, %8 ], [ %18, %12 ]
  %26 = mul i64 %25, -7046029254386353131
  %27 = lshr i64 %26, 32
  %28 = trunc nuw i64 %27 to i32
  %29 = or i32 %28, 1
  %30 = call fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef nonnull readonly %0, i64 noundef %1, i32 noundef %29, ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %32, label %43

32:                                               ; preds = %24
  br i1 %7, label %33, label %37

33:                                               ; preds = %32
  %34 = inttoptr i64 %1 to ptr
  %35 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %34)
  %36 = tail call ptr @rt_join(ptr noundef %35, ptr noundef nonnull @.str.2)
  br label %39

37:                                               ; preds = %32
  %38 = tail call ptr @rt_int_text(i64 noundef %1)
  br label %39

39:                                               ; preds = %37, %33
  %40 = phi ptr [ %36, %33 ], [ %38, %37 ]
  %41 = tail call ptr @rt_join(ptr noundef nonnull @.str.25, ptr noundef %40)
  %42 = tail call ptr @rt_join(ptr noundef %41, ptr noundef nonnull @.str.26)
  tail call void @rt_fail(ptr noundef %42, i32 noundef %2) #52
  unreachable

43:                                               ; preds = %24
  %44 = load ptr, ptr %0, align 8, !tbaa !183
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %30
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !196
  ret i64 %47
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #29 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !175, !range !43, !noundef !73
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %8, label %22

8:                                                ; preds = %3
  %9 = inttoptr i64 %1 to ptr
  %10 = load i8, ptr %9, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %24, label %12

12:                                               ; preds = %8, %12
  %13 = phi i8 [ %20, %12 ], [ %10, %8 ]
  %14 = phi ptr [ %19, %12 ], [ %9, %8 ]
  %15 = phi i64 [ %18, %12 ], [ -3750763034362895579, %8 ]
  %16 = zext i8 %13 to i64
  %17 = xor i64 %15, %16
  %18 = mul i64 %17, 1099511628211
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %20 = load i8, ptr %19, align 1, !tbaa !21
  %21 = icmp eq i8 %20, 0
  br i1 %21, label %24, label %12, !llvm.loop !182

22:                                               ; preds = %3
  %23 = xor i64 %1, -3750763034362895579
  br label %24

24:                                               ; preds = %12, %8, %22
  %25 = phi i64 [ %23, %22 ], [ -3750763034362895579, %8 ], [ %18, %12 ]
  %26 = mul i64 %25, -7046029254386353131
  %27 = lshr i64 %26, 32
  %28 = trunc nuw i64 %27 to i32
  %29 = or i32 %28, 1
  %30 = call fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef nonnull readonly %0, i64 noundef %1, i32 noundef %29, ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %37, label %32

32:                                               ; preds = %24
  %33 = load ptr, ptr %0, align 8, !tbaa !183
  %34 = getelementptr inbounds nuw %struct.Entry, ptr %33, i64 %30
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !196
  br label %37

37:                                               ; preds = %24, %32
  %38 = phi i64 [ %36, %32 ], [ %2, %24 ]
  ret i64 %38
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !175, !range !43, !noundef !73
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !21
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %23, label %11

11:                                               ; preds = %7, %11
  %12 = phi i8 [ %19, %11 ], [ %9, %7 ]
  %13 = phi ptr [ %18, %11 ], [ %8, %7 ]
  %14 = phi i64 [ %17, %11 ], [ -3750763034362895579, %7 ]
  %15 = zext i8 %12 to i64
  %16 = xor i64 %14, %15
  %17 = mul i64 %16, 1099511628211
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %19 = load i8, ptr %18, align 1, !tbaa !21
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !182

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  %30 = icmp slt i64 %29, 0
  br i1 %30, label %50, label %31

31:                                               ; preds = %23
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !185
  %34 = icmp ugt i32 %33, 8
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %36 = load ptr, ptr %35, align 8, !tbaa !188
  br i1 %34, label %37, label %43

37:                                               ; preds = %31
  %38 = zext i32 %33 to i64
  %39 = getelementptr inbounds nuw i32, ptr %36, i64 %38
  %40 = load i32, ptr %3, align 4, !tbaa !10
  %41 = zext i32 %40 to i64
  %42 = getelementptr inbounds nuw i32, ptr %39, i64 %41
  store i32 -2147483648, ptr %42, align 4, !tbaa !10
  br label %43

43:                                               ; preds = %31, %37
  %44 = load ptr, ptr %0, align 8, !tbaa !183
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %29
  %46 = getelementptr inbounds nuw i32, ptr %36, i64 %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %45, i8 0, i64 16, i1 false)
  store i32 0, ptr %46, align 4, !tbaa !10
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %48 = load i32, ptr %47, align 8, !tbaa !186
  %49 = add i32 %48, -1
  store i32 %49, ptr %47, align 8, !tbaa !186
  br label %50

50:                                               ; preds = %23, %43
  %51 = phi i64 [ 1, %43 ], [ 0, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret i64 %51
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i8, ptr %2, align 4, !tbaa !175, !range !43, !noundef !73
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %5 = load i8, ptr %4, align 1, !tbaa !179, !range !43, !noundef !73
  %6 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28
  store i8 %3, ptr %7, align 4, !tbaa !175
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 29
  store i8 %5, ptr %8, align 1, !tbaa !179
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %10 = load i32, ptr %9, align 4, !tbaa !184
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %14, label %12

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %15

14:                                               ; preds = %30, %1
  ret ptr %6

15:                                               ; preds = %12, %30
  %16 = phi i32 [ %10, %12 ], [ %31, %30 ]
  %17 = phi i64 [ 0, %12 ], [ %32, %30 ]
  %18 = load ptr, ptr %13, align 8, !tbaa !188
  %19 = getelementptr inbounds nuw i32, ptr %18, i64 %17
  %20 = load i32, ptr %19, align 4, !tbaa !10
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %30, label %22

22:                                               ; preds = %15
  %23 = load ptr, ptr %0, align 8, !tbaa !183
  %24 = getelementptr inbounds nuw %struct.Entry, ptr %23, i64 %17
  %25 = load i64, ptr %24, align 8, !tbaa !190
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load i64, ptr %26, align 8, !tbaa !196
  %28 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %25)
  store i64 %27, ptr %28, align 8, !tbaa !22
  %29 = load i32, ptr %9, align 4, !tbaa !184
  br label %30

30:                                               ; preds = %15, %22
  %31 = phi i32 [ %16, %15 ], [ %29, %22 ]
  %32 = add nuw nsw i64 %17, 1
  %33 = zext i32 %31 to i64
  %34 = icmp samesign ult i64 %32, %33
  br i1 %34, label %15, label %14, !llvm.loop !198
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 4294967296) i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !186
  %4 = zext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %4 = load i32, ptr %3, align 4, !tbaa !184
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %18

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !188
  br label %10

10:                                               ; preds = %7, %15
  %11 = phi i64 [ %1, %7 ], [ %16, %15 ]
  %12 = getelementptr inbounds i32, ptr %9, i64 %11
  %13 = load i32, ptr %12, align 4, !tbaa !10
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %10
  %16 = add i64 %11, 1
  %17 = icmp eq i64 %16, %5
  br i1 %17, label %18, label %10, !llvm.loop !199

18:                                               ; preds = %10, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %11, %10 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !183
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !190
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !183
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !196
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !186
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !175, !range !43, !noundef !73
  %7 = trunc nuw i8 %6 to i1
  %8 = select i1 %7, i32 1, i32 2
  %9 = select i1 %7, i64 3, i64 2
  %10 = shl nuw nsw i64 %4, %9
  %11 = icmp ne i32 %3, 0
  %12 = icmp samesign ult i64 %10, 65
  %13 = select i1 %11, i1 %12, i1 false
  br i1 %13, label %14, label %19

14:                                               ; preds = %1
  %15 = add nuw nsw i64 %10, 24
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  store i32 %8, ptr %17, align 8, !tbaa !108
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %18, ptr %16, align 8, !tbaa !110
  br label %25

19:                                               ; preds = %1
  %20 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i32 %8, ptr %21, align 8, !tbaa !108
  %22 = icmp eq i32 %3, 0
  br i1 %22, label %25, label %23

23:                                               ; preds = %19
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %7)
  store ptr %24, ptr %20, align 8, !tbaa !110
  br label %25

25:                                               ; preds = %14, %19, %23
  %26 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 12
  store i32 %3, ptr %27, align 4, !tbaa !111
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %29 = load i32, ptr %28, align 4, !tbaa !184
  %30 = icmp eq i32 %29, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 8
  br label %36

35:                                               ; preds = %69, %25
  ret ptr %26

36:                                               ; preds = %31, %69
  %37 = phi i64 [ 0, %31 ], [ %70, %69 ]
  %38 = load ptr, ptr %32, align 8, !tbaa !188
  %39 = getelementptr inbounds nuw i32, ptr %38, i64 %37
  %40 = load i32, ptr %39, align 4, !tbaa !10
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %69, label %42

42:                                               ; preds = %36
  %43 = load ptr, ptr %0, align 8, !tbaa !183
  %44 = getelementptr inbounds nuw %struct.Entry, ptr %43, i64 %37
  %45 = load i64, ptr %44, align 8, !tbaa !190
  %46 = load i32, ptr %33, align 8, !tbaa !108
  %47 = icmp ne i32 %46, 2
  %48 = add i64 %45, 2147483648
  %49 = icmp ult i64 %48, 4294967296
  %50 = select i1 %47, i1 true, i1 %49
  br i1 %50, label %53, label %51

51:                                               ; preds = %42
  tail call fastcc void @widen(ptr noundef nonnull %26, i64 noundef %45)
  %52 = load i32, ptr %33, align 8, !tbaa !108
  br label %53

53:                                               ; preds = %51, %42
  %54 = phi i32 [ %52, %51 ], [ %46, %42 ]
  %55 = icmp eq i32 %54, 2
  br i1 %55, label %56, label %63

56:                                               ; preds = %53
  %57 = trunc i64 %45 to i32
  %58 = load ptr, ptr %26, align 8, !tbaa !110
  %59 = load i32, ptr %34, align 8, !tbaa !112
  %60 = add i32 %59, 1
  store i32 %60, ptr %34, align 8, !tbaa !112
  %61 = zext i32 %59 to i64
  %62 = getelementptr inbounds nuw i32, ptr %58, i64 %61
  store i32 %57, ptr %62, align 4, !tbaa !10
  br label %69

63:                                               ; preds = %53
  %64 = load ptr, ptr %26, align 8, !tbaa !110
  %65 = load i32, ptr %34, align 8, !tbaa !112
  %66 = add i32 %65, 1
  store i32 %66, ptr %34, align 8, !tbaa !112
  %67 = zext i32 %65 to i64
  %68 = getelementptr inbounds nuw i64, ptr %64, i64 %67
  store i64 %45, ptr %68, align 8, !tbaa !22
  br label %69

69:                                               ; preds = %56, %63, %36
  %70 = add nuw nsw i64 %37, 1
  %71 = load i32, ptr %28, align 4, !tbaa !184
  %72 = zext i32 %71 to i64
  %73 = icmp samesign ult i64 %70, %72
  br i1 %73, label %36, label %35, !llvm.loop !200
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !186
  %5 = zext i32 %4 to i64
  %6 = trunc i64 %1 to i32
  %7 = icmp ult i32 %6, 2
  %8 = icmp eq i32 %6, 2
  %9 = select i1 %8, i64 2, i64 0
  %10 = select i1 %7, i64 3, i64 %9
  %11 = shl nuw nsw i64 %5, %10
  %12 = icmp ne i32 %4, 0
  %13 = icmp samesign ult i64 %11, 65
  %14 = select i1 %12, i1 %13, i1 false
  br i1 %14, label %15, label %20

15:                                               ; preds = %2
  %16 = add nuw nsw i64 %11, 24
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  store i32 %6, ptr %18, align 8, !tbaa !108
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store ptr %19, ptr %17, align 8, !tbaa !110
  br label %27

20:                                               ; preds = %2
  %21 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store i32 %6, ptr %22, align 8, !tbaa !108
  %23 = icmp eq i32 %4, 0
  br i1 %23, label %27, label %24

24:                                               ; preds = %20
  %25 = icmp eq i64 %1, 1
  %26 = tail call fastcc ptr @rt_alloc(i64 noundef %11, i1 noundef zeroext %25)
  store ptr %26, ptr %21, align 8, !tbaa !110
  br label %27

27:                                               ; preds = %15, %20, %24
  %28 = phi ptr [ %21, %20 ], [ %21, %24 ], [ %17, %15 ]
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 12
  store i32 %4, ptr %29, align 4, !tbaa !111
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %31 = load i32, ptr %30, align 4, !tbaa !184
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %52, label %33

33:                                               ; preds = %27
  %34 = zext i32 %31 to i64
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %36 = getelementptr inbounds nuw i8, ptr %28, i64 16
  %37 = getelementptr inbounds nuw i8, ptr %28, i64 8
  br label %38

38:                                               ; preds = %33, %104
  %39 = phi i64 [ %34, %33 ], [ %109, %104 ]
  %40 = phi i64 [ 0, %33 ], [ %107, %104 ]
  %41 = load ptr, ptr %35, align 8, !tbaa !188
  br label %42

42:                                               ; preds = %47, %38
  %43 = phi i64 [ %40, %38 ], [ %48, %47 ]
  %44 = getelementptr inbounds i32, ptr %41, i64 %43
  %45 = load i32, ptr %44, align 4, !tbaa !10
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %50

47:                                               ; preds = %42
  %48 = add i64 %43, 1
  %49 = icmp eq i64 %48, %39
  br i1 %49, label %52, label %42, !llvm.loop !199

50:                                               ; preds = %42
  %51 = icmp sgt i64 %43, -1
  br i1 %51, label %53, label %52

52:                                               ; preds = %50, %104, %47, %27
  ret ptr %28

53:                                               ; preds = %50
  %54 = load ptr, ptr %0, align 8, !tbaa !183
  %55 = getelementptr inbounds nuw %struct.Entry, ptr %54, i64 %43
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %57 = load i64, ptr %56, align 8, !tbaa !196
  %58 = load i32, ptr %36, align 8, !tbaa !108
  %59 = icmp ult i32 %58, 2
  br i1 %59, label %75, label %60

60:                                               ; preds = %53
  switch i32 %58, label %63 [
    i32 2, label %71
    i32 3, label %61
  ]

61:                                               ; preds = %60
  %62 = icmp ult i64 %57, 256
  br i1 %62, label %75, label %74

63:                                               ; preds = %60
  %64 = inttoptr i64 %57 to ptr
  %65 = load i8, ptr %64, align 1, !tbaa !21
  %66 = icmp sgt i8 %65, 0
  br i1 %66, label %67, label %74

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr %64, i64 1
  %69 = load i8, ptr %68, align 1, !tbaa !21
  %70 = icmp eq i8 %69, 0
  br i1 %70, label %75, label %74

71:                                               ; preds = %60
  %72 = add i64 %57, 2147483648
  %73 = icmp ult i64 %72, 4294967296
  br i1 %73, label %75, label %74

74:                                               ; preds = %71, %67, %63, %61
  tail call fastcc void @widen(ptr noundef nonnull %28, i64 noundef %57)
  br label %75

75:                                               ; preds = %74, %71, %67, %61, %53
  %76 = load i32, ptr %37, align 8, !tbaa !112
  %77 = load i32, ptr %29, align 4, !tbaa !111
  %78 = icmp eq i32 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %75
  tail call fastcc void @grow(ptr noundef nonnull %28)
  %80 = load i32, ptr %37, align 8, !tbaa !112
  br label %81

81:                                               ; preds = %79, %75
  %82 = phi i32 [ %80, %79 ], [ %76, %75 ]
  %83 = zext i32 %82 to i64
  %84 = load i32, ptr %36, align 8, !tbaa !108
  %85 = icmp ult i32 %84, 2
  br i1 %85, label %86, label %89

86:                                               ; preds = %81
  %87 = load ptr, ptr %28, align 8, !tbaa !110
  %88 = getelementptr inbounds nuw i64, ptr %87, i64 %83
  store i64 %57, ptr %88, align 8, !tbaa !22
  br label %104

89:                                               ; preds = %81
  switch i32 %84, label %96 [
    i32 2, label %90
    i32 3, label %94
  ]

90:                                               ; preds = %89
  %91 = trunc i64 %57 to i32
  %92 = load ptr, ptr %28, align 8, !tbaa !110
  %93 = getelementptr inbounds nuw i32, ptr %92, i64 %83
  store i32 %91, ptr %93, align 4, !tbaa !10
  br label %104

94:                                               ; preds = %89
  %95 = trunc i64 %57 to i8
  br label %99

96:                                               ; preds = %89
  %97 = inttoptr i64 %57 to ptr
  %98 = load i8, ptr %97, align 1, !tbaa !21
  br label %99

99:                                               ; preds = %96, %94
  %100 = phi i8 [ %95, %94 ], [ %98, %96 ]
  %101 = load ptr, ptr %28, align 8, !tbaa !110
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 %83
  store i8 %100, ptr %102, align 1, !tbaa !21
  %103 = load i32, ptr %37, align 8, !tbaa !112
  br label %104

104:                                              ; preds = %86, %90, %99
  %105 = phi i32 [ %82, %86 ], [ %82, %90 ], [ %103, %99 ]
  %106 = add i32 %105, 1
  store i32 %106, ptr %37, align 8, !tbaa !112
  %107 = add nuw nsw i64 %43, 1
  %108 = load i32, ptr %30, align 4, !tbaa !184
  %109 = zext i32 %108 to i64
  %110 = icmp samesign ult i64 %107, %109
  br i1 %110, label %38, label %52, !llvm.loop !201
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %1, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !175
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 29
  store i8 %6, ptr %7, align 1, !tbaa !179
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !112
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %14

13:                                               ; preds = %37, %2
  ret ptr %3

14:                                               ; preds = %11, %37
  %15 = phi i64 [ 0, %11 ], [ %42, %37 ]
  %16 = load i32, ptr %12, align 8, !tbaa !108
  %17 = icmp ult i32 %16, 2
  br i1 %17, label %18, label %22

18:                                               ; preds = %14
  %19 = load ptr, ptr %0, align 8, !tbaa !110
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %15
  %21 = load i64, ptr %20, align 8, !tbaa !22
  br label %37

22:                                               ; preds = %14
  %23 = icmp eq i32 %16, 2
  %24 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %23, label %25, label %29

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i32, ptr %24, i64 %15
  %27 = load i32, ptr %26, align 4, !tbaa !10
  %28 = sext i32 %27 to i64
  br label %37

29:                                               ; preds = %22
  %30 = getelementptr inbounds nuw i8, ptr %24, i64 %15
  %31 = load i8, ptr %30, align 1, !tbaa !21
  %32 = icmp eq i32 %16, 3
  %33 = zext i8 %31 to i64
  %34 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %33
  %35 = ptrtoint ptr %34 to i64
  %36 = select i1 %32, i64 %33, i64 %35
  br label %37

37:                                               ; preds = %18, %25, %29
  %38 = phi i64 [ %21, %18 ], [ %28, %25 ], [ %36, %29 ]
  %39 = tail call ptr @rt_map_place(ptr noundef %3, i64 noundef %38)
  %40 = load i64, ptr %39, align 8, !tbaa !22
  %41 = add nsw i64 %40, 1
  store i64 %41, ptr %39, align 8, !tbaa !22
  %42 = add nuw nsw i64 %15, 1
  %43 = load i32, ptr %8, align 8, !tbaa !112
  %44 = zext i32 %43 to i64
  %45 = icmp samesign ult i64 %42, %44
  br i1 %45, label %14, label %13, !llvm.loop !202
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_flat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = trunc i64 %1 to i32
  %4 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i32 %3, ptr %5, align 8, !tbaa !108
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %6, align 4, !tbaa !111
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8, !tbaa !112
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %13

12:                                               ; preds = %36, %2
  ret ptr %4

13:                                               ; preds = %10, %36
  %14 = phi i64 [ 0, %10 ], [ %39, %36 ]
  %15 = load i32, ptr %11, align 8, !tbaa !108
  %16 = icmp ult i32 %15, 2
  br i1 %16, label %17, label %21

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8, !tbaa !110
  %19 = getelementptr inbounds nuw i64, ptr %18, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !22
  br label %36

21:                                               ; preds = %13
  %22 = icmp eq i32 %15, 2
  %23 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %22, label %24, label %28

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i32, ptr %23, i64 %14
  %26 = load i32, ptr %25, align 4, !tbaa !10
  %27 = sext i32 %26 to i64
  br label %36

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %30 = load i8, ptr %29, align 1, !tbaa !21
  %31 = icmp eq i32 %15, 3
  %32 = zext i8 %30 to i64
  %33 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %32
  %34 = ptrtoint ptr %33 to i64
  %35 = select i1 %31, i64 %32, i64 %34
  br label %36

36:                                               ; preds = %17, %24, %28
  %37 = phi i64 [ %20, %17 ], [ %27, %24 ], [ %35, %28 ]
  %38 = inttoptr i64 %37 to ptr
  tail call void @rt_list_add_all(ptr noundef %4, ptr noundef %38)
  %39 = add nuw nsw i64 %14, 1
  %40 = load i32, ptr %7, align 8, !tbaa !112
  %41 = zext i32 %40 to i64
  %42 = icmp samesign ult i64 %39, %41
  br i1 %42, label %13, label %12, !llvm.loop !203
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_chunks(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.27, i32 noundef %2) #52
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store i32 1, ptr %8, align 8, !tbaa !108
  %9 = getelementptr inbounds nuw i8, ptr %7, i64 12
  store i32 0, ptr %9, align 4, !tbaa !111
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8, !tbaa !112
  %12 = zext i32 %11 to i64
  %13 = icmp eq i32 %11, 0
  br i1 %13, label %16, label %14

14:                                               ; preds = %6
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %17

16:                                               ; preds = %30, %6
  ret ptr %7

17:                                               ; preds = %14, %30
  %18 = phi i64 [ 0, %14 ], [ %22, %30 ]
  %19 = sub nsw i64 %12, %18
  %20 = icmp slt i64 %1, %19
  %21 = add nuw nsw i64 %18, %1
  %22 = select i1 %20, i64 %21, i64 %12
  %23 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef %18, i64 noundef %22)
  %24 = ptrtoint ptr %23 to i64
  %25 = load i32, ptr %15, align 8, !tbaa !112
  %26 = load i32, ptr %9, align 4, !tbaa !111
  %27 = icmp eq i32 %25, %26
  br i1 %27, label %28, label %30

28:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %7)
  %29 = load i32, ptr %15, align 8, !tbaa !112
  br label %30

30:                                               ; preds = %17, %28
  %31 = phi i32 [ %29, %28 ], [ %25, %17 ]
  %32 = load ptr, ptr %7, align 8, !tbaa !110
  %33 = add i32 %31, 1
  store i32 %33, ptr %15, align 8, !tbaa !112
  %34 = zext i32 %31 to i64
  %35 = getelementptr inbounds nuw i64, ptr %32, i64 %34
  store i64 %24, ptr %35, align 8, !tbaa !22
  %36 = icmp slt i64 %22, %12
  br i1 %36, label %17, label %16, !llvm.loop !204
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_by(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = icmp ne i64 %2, 0
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %8 = zext i1 %6 to i8
  store i8 %8, ptr %7, align 4, !tbaa !175
  %9 = icmp ne i64 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 29
  %11 = zext i1 %9 to i8
  store i8 %11, ptr %10, align 1, !tbaa !179
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i32, ptr %12, align 8, !tbaa !112
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %18, label %15

15:                                               ; preds = %4
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %19

18:                                               ; preds = %65, %4
  ret ptr %5

19:                                               ; preds = %15, %65
  %20 = phi i64 [ 0, %15 ], [ %68, %65 ]
  %21 = load i32, ptr %16, align 8, !tbaa !108
  %22 = icmp ult i32 %21, 2
  br i1 %22, label %23, label %27

23:                                               ; preds = %19
  %24 = load ptr, ptr %1, align 8, !tbaa !110
  %25 = getelementptr inbounds nuw i64, ptr %24, i64 %20
  %26 = load i64, ptr %25, align 8, !tbaa !22
  br label %42

27:                                               ; preds = %19
  %28 = icmp eq i32 %21, 2
  %29 = load ptr, ptr %1, align 8, !tbaa !110
  br i1 %28, label %30, label %34

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i32, ptr %29, i64 %20
  %32 = load i32, ptr %31, align 4, !tbaa !10
  %33 = sext i32 %32 to i64
  br label %42

34:                                               ; preds = %27
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 %20
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = icmp eq i32 %21, 3
  %38 = zext i8 %36 to i64
  %39 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %38
  %40 = ptrtoint ptr %39 to i64
  %41 = select i1 %37, i64 %38, i64 %40
  br label %42

42:                                               ; preds = %23, %30, %34
  %43 = phi i64 [ %26, %23 ], [ %33, %30 ], [ %41, %34 ]
  %44 = load i32, ptr %17, align 8, !tbaa !108
  %45 = icmp ult i32 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %42
  %47 = load ptr, ptr %0, align 8, !tbaa !110
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %20
  %49 = load i64, ptr %48, align 8, !tbaa !22
  br label %65

50:                                               ; preds = %42
  %51 = icmp eq i32 %44, 2
  %52 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %51, label %53, label %57

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i32, ptr %52, i64 %20
  %55 = load i32, ptr %54, align 4, !tbaa !10
  %56 = sext i32 %55 to i64
  br label %65

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr %52, i64 %20
  %59 = load i8, ptr %58, align 1, !tbaa !21
  %60 = icmp eq i32 %44, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %65

65:                                               ; preds = %46, %53, %57
  %66 = phi i64 [ %49, %46 ], [ %56, %53 ], [ %64, %57 ]
  %67 = tail call ptr @rt_map_place(ptr noundef %5, i64 noundef %43)
  store i64 %66, ptr %67, align 8, !tbaa !22
  %68 = add nuw nsw i64 %20, 1
  %69 = load i32, ptr %12, align 8, !tbaa !112
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %19, label %18, !llvm.loop !205
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = icmp ne i64 %2, 0
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %7 = zext i1 %5 to i8
  store i8 %7, ptr %6, align 4, !tbaa !175
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 29
  store i8 1, ptr %8, align 1, !tbaa !179
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i32, ptr %9, align 8, !tbaa !112
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %16

15:                                               ; preds = %125, %3
  ret ptr %4

16:                                               ; preds = %12, %125
  %17 = phi i64 [ 0, %12 ], [ %128, %125 ]
  %18 = load i32, ptr %13, align 8, !tbaa !108
  %19 = icmp ult i32 %18, 2
  br i1 %19, label %20, label %24

20:                                               ; preds = %16
  %21 = load ptr, ptr %1, align 8, !tbaa !110
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !22
  br label %39

24:                                               ; preds = %16
  %25 = icmp eq i32 %18, 2
  %26 = load ptr, ptr %1, align 8, !tbaa !110
  br i1 %25, label %27, label %31

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i32, ptr %26, i64 %17
  %29 = load i32, ptr %28, align 4, !tbaa !10
  %30 = sext i32 %29 to i64
  br label %39

31:                                               ; preds = %24
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 %17
  %33 = load i8, ptr %32, align 1, !tbaa !21
  %34 = icmp eq i32 %18, 3
  %35 = zext i8 %33 to i64
  %36 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %35
  %37 = ptrtoint ptr %36 to i64
  %38 = select i1 %34, i64 %35, i64 %37
  br label %39

39:                                               ; preds = %20, %27, %31
  %40 = phi i64 [ %23, %20 ], [ %30, %27 ], [ %38, %31 ]
  %41 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %40)
  %42 = load i64, ptr %41, align 8, !tbaa !22
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %44, label %50

44:                                               ; preds = %39
  %45 = load i32, ptr %14, align 8, !tbaa !108
  %46 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store i32 %45, ptr %47, align 8, !tbaa !108
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 12
  store i32 0, ptr %48, align 4, !tbaa !111
  %49 = ptrtoint ptr %46 to i64
  store i64 %49, ptr %41, align 8, !tbaa !22
  br label %50

50:                                               ; preds = %44, %39
  %51 = phi i64 [ %49, %44 ], [ %42, %39 ]
  %52 = inttoptr i64 %51 to ptr
  %53 = load i32, ptr %14, align 8, !tbaa !108
  %54 = icmp ult i32 %53, 2
  br i1 %54, label %55, label %59

55:                                               ; preds = %50
  %56 = load ptr, ptr %0, align 8, !tbaa !110
  %57 = getelementptr inbounds nuw i64, ptr %56, i64 %17
  %58 = load i64, ptr %57, align 8, !tbaa !22
  br label %74

59:                                               ; preds = %50
  %60 = icmp eq i32 %53, 2
  %61 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %60, label %62, label %66

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i32, ptr %61, i64 %17
  %64 = load i32, ptr %63, align 4, !tbaa !10
  %65 = sext i32 %64 to i64
  br label %74

66:                                               ; preds = %59
  %67 = getelementptr inbounds nuw i8, ptr %61, i64 %17
  %68 = load i8, ptr %67, align 1, !tbaa !21
  %69 = icmp eq i32 %53, 3
  %70 = zext i8 %68 to i64
  %71 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %70
  %72 = ptrtoint ptr %71 to i64
  %73 = select i1 %69, i64 %70, i64 %72
  br label %74

74:                                               ; preds = %55, %62, %66
  %75 = phi i64 [ %58, %55 ], [ %65, %62 ], [ %73, %66 ]
  %76 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %77 = load i32, ptr %76, align 8, !tbaa !108
  %78 = icmp ult i32 %77, 2
  br i1 %78, label %94, label %79

79:                                               ; preds = %74
  switch i32 %77, label %82 [
    i32 2, label %90
    i32 3, label %80
  ]

80:                                               ; preds = %79
  %81 = icmp ult i64 %75, 256
  br i1 %81, label %94, label %93

82:                                               ; preds = %79
  %83 = inttoptr i64 %75 to ptr
  %84 = load i8, ptr %83, align 1, !tbaa !21
  %85 = icmp sgt i8 %84, 0
  br i1 %85, label %86, label %93

86:                                               ; preds = %82
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 1
  %88 = load i8, ptr %87, align 1, !tbaa !21
  %89 = icmp eq i8 %88, 0
  br i1 %89, label %94, label %93

90:                                               ; preds = %79
  %91 = add i64 %75, 2147483648
  %92 = icmp ult i64 %91, 4294967296
  br i1 %92, label %94, label %93

93:                                               ; preds = %90, %86, %82, %80
  tail call fastcc void @widen(ptr noundef nonnull %52, i64 noundef %75)
  br label %94

94:                                               ; preds = %93, %90, %86, %80, %74
  %95 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %96 = load i32, ptr %95, align 8, !tbaa !112
  %97 = getelementptr inbounds nuw i8, ptr %52, i64 12
  %98 = load i32, ptr %97, align 4, !tbaa !111
  %99 = icmp eq i32 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %94
  tail call fastcc void @grow(ptr noundef nonnull %52)
  %101 = load i32, ptr %95, align 8, !tbaa !112
  br label %102

102:                                              ; preds = %100, %94
  %103 = phi i32 [ %101, %100 ], [ %96, %94 ]
  %104 = zext i32 %103 to i64
  %105 = load i32, ptr %76, align 8, !tbaa !108
  %106 = icmp ult i32 %105, 2
  br i1 %106, label %107, label %110

107:                                              ; preds = %102
  %108 = load ptr, ptr %52, align 8, !tbaa !110
  %109 = getelementptr inbounds nuw i64, ptr %108, i64 %104
  store i64 %75, ptr %109, align 8, !tbaa !22
  br label %125

110:                                              ; preds = %102
  switch i32 %105, label %117 [
    i32 2, label %111
    i32 3, label %115
  ]

111:                                              ; preds = %110
  %112 = trunc i64 %75 to i32
  %113 = load ptr, ptr %52, align 8, !tbaa !110
  %114 = getelementptr inbounds nuw i32, ptr %113, i64 %104
  store i32 %112, ptr %114, align 4, !tbaa !10
  br label %125

115:                                              ; preds = %110
  %116 = trunc i64 %75 to i8
  br label %120

117:                                              ; preds = %110
  %118 = inttoptr i64 %75 to ptr
  %119 = load i8, ptr %118, align 1, !tbaa !21
  br label %120

120:                                              ; preds = %117, %115
  %121 = phi i8 [ %116, %115 ], [ %119, %117 ]
  %122 = load ptr, ptr %52, align 8, !tbaa !110
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 %104
  store i8 %121, ptr %123, align 1, !tbaa !21
  %124 = load i32, ptr %95, align 8, !tbaa !112
  br label %125

125:                                              ; preds = %107, %111, %120
  %126 = phi i32 [ %103, %107 ], [ %103, %111 ], [ %124, %120 ]
  %127 = add i32 %126, 1
  store i32 %127, ptr %95, align 8, !tbaa !112
  %128 = add nuw nsw i64 %17, 1
  %129 = load i32, ptr %9, align 8, !tbaa !112
  %130 = zext i32 %129 to i64
  %131 = icmp samesign ult i64 %128, %130
  br i1 %131, label %16, label %15, !llvm.loop !206
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %4 = load i8, ptr %3, align 4, !tbaa !175, !range !43, !noundef !73
  %5 = trunc nuw i8 %4 to i1
  br i1 %5, label %11, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %8 = load i32, ptr %7, align 8, !tbaa !108
  %9 = icmp eq i32 %8, 1
  %10 = zext i1 %9 to i8
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i8 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 28
  store i8 %4, ptr %14, align 4, !tbaa !175
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 29
  store i8 %12, ptr %15, align 1, !tbaa !179
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %17 = load i32, ptr %16, align 4, !tbaa !184
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %38, label %19

19:                                               ; preds = %11
  %20 = zext i32 %17 to i64
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %23

23:                                               ; preds = %19, %65
  %24 = phi i64 [ %20, %19 ], [ %70, %65 ]
  %25 = phi i64 [ 0, %19 ], [ %68, %65 ]
  %26 = phi i64 [ 0, %19 ], [ %43, %65 ]
  %27 = load ptr, ptr %21, align 8, !tbaa !188
  br label %28

28:                                               ; preds = %33, %23
  %29 = phi i64 [ %25, %23 ], [ %34, %33 ]
  %30 = getelementptr inbounds i32, ptr %27, i64 %29
  %31 = load i32, ptr %30, align 4, !tbaa !10
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %28
  %34 = add i64 %29, 1
  %35 = icmp eq i64 %34, %24
  br i1 %35, label %38, label %28, !llvm.loop !199

36:                                               ; preds = %28
  %37 = icmp sgt i64 %29, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %65, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load ptr, ptr %0, align 8, !tbaa !183
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %29
  %42 = load i64, ptr %41, align 8, !tbaa !190
  %43 = add nuw nsw i64 %26, 1
  %44 = load i32, ptr %22, align 8, !tbaa !108
  %45 = icmp ult i32 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %39
  %47 = load ptr, ptr %1, align 8, !tbaa !110
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %26
  %49 = load i64, ptr %48, align 8, !tbaa !22
  br label %65

50:                                               ; preds = %39
  %51 = icmp eq i32 %44, 2
  %52 = load ptr, ptr %1, align 8, !tbaa !110
  br i1 %51, label %53, label %57

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i32, ptr %52, i64 %26
  %55 = load i32, ptr %54, align 4, !tbaa !10
  %56 = sext i32 %55 to i64
  br label %65

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr %52, i64 %26
  %59 = load i8, ptr %58, align 1, !tbaa !21
  %60 = icmp eq i32 %44, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %65

65:                                               ; preds = %46, %53, %57
  %66 = phi i64 [ %49, %46 ], [ %56, %53 ], [ %64, %57 ]
  %67 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %42)
  store i64 %66, ptr %67, align 8, !tbaa !22
  %68 = add nuw nsw i64 %29, 1
  %69 = load i32, ptr %16, align 4, !tbaa !184
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %23, label %38, !llvm.loop !207
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_sort(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = alloca i32, align 4
  %6 = tail call ptr @rt_map_keys(ptr noundef %0)
  %7 = icmp eq i64 %1, 0
  br i1 %7, label %10, label %8

8:                                                ; preds = %4
  %9 = tail call ptr @rt_map_values(ptr noundef %0, i64 noundef 1)
  br label %10

10:                                               ; preds = %4, %8
  %11 = phi ptr [ %9, %8 ], [ %6, %4 ]
  %12 = or i64 %2, 4
  %13 = select i1 %7, i64 %2, i64 %12
  %14 = tail call ptr @rt_list_sort(ptr noundef %6, ptr noundef %11, i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %16 = load i8, ptr %15, align 4, !tbaa !175, !range !43, !noundef !73
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %18 = load i8, ptr %17, align 1, !tbaa !179, !range !43, !noundef !73
  %19 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 28
  store i8 %16, ptr %20, align 4, !tbaa !175
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 29
  store i8 %18, ptr %21, align 1, !tbaa !179
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %23 = load i32, ptr %22, align 8, !tbaa !112
  %24 = icmp ne i32 %23, 0
  %25 = icmp sgt i64 %3, 0
  %26 = and i1 %25, %24
  br i1 %26, label %27, label %29

27:                                               ; preds = %10
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %30

29:                                               ; preds = %74, %10
  ret ptr %19

30:                                               ; preds = %27, %74
  %31 = phi i64 [ 0, %27 ], [ %85, %74 ]
  %32 = load i32, ptr %28, align 8, !tbaa !108
  %33 = icmp ult i32 %32, 2
  br i1 %33, label %37, label %34

34:                                               ; preds = %30
  %35 = icmp eq i32 %32, 2
  %36 = load ptr, ptr %14, align 8, !tbaa !110
  br i1 %35, label %41, label %45

37:                                               ; preds = %30
  %38 = load ptr, ptr %14, align 8, !tbaa !110
  %39 = getelementptr inbounds nuw i64, ptr %38, i64 %31
  %40 = load i64, ptr %39, align 8, !tbaa !22
  br label %53

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i32, ptr %36, i64 %31
  %43 = load i32, ptr %42, align 4, !tbaa !10
  %44 = sext i32 %43 to i64
  br label %53

45:                                               ; preds = %34
  %46 = getelementptr inbounds nuw i8, ptr %36, i64 %31
  %47 = load i8, ptr %46, align 1, !tbaa !21
  %48 = icmp eq i32 %32, 3
  %49 = zext i8 %47 to i64
  %50 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %49
  %51 = ptrtoint ptr %50 to i64
  %52 = select i1 %48, i64 %49, i64 %51
  br label %53

53:                                               ; preds = %37, %41, %45
  %54 = phi i64 [ %40, %37 ], [ %44, %41 ], [ %52, %45 ]
  %55 = load ptr, ptr %0, align 8, !tbaa !183
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %56 = load i8, ptr %15, align 4, !tbaa !175, !range !43, !noundef !73
  %57 = trunc nuw i8 %56 to i1
  br i1 %57, label %58, label %72

58:                                               ; preds = %53
  %59 = inttoptr i64 %54 to ptr
  %60 = load i8, ptr %59, align 1, !tbaa !21
  %61 = icmp eq i8 %60, 0
  br i1 %61, label %74, label %62

62:                                               ; preds = %58, %62
  %63 = phi i8 [ %70, %62 ], [ %60, %58 ]
  %64 = phi ptr [ %69, %62 ], [ %59, %58 ]
  %65 = phi i64 [ %68, %62 ], [ -3750763034362895579, %58 ]
  %66 = zext i8 %63 to i64
  %67 = xor i64 %65, %66
  %68 = mul i64 %67, 1099511628211
  %69 = getelementptr inbounds nuw i8, ptr %64, i64 1
  %70 = load i8, ptr %69, align 1, !tbaa !21
  %71 = icmp eq i8 %70, 0
  br i1 %71, label %74, label %62, !llvm.loop !182

72:                                               ; preds = %53
  %73 = xor i64 %54, -3750763034362895579
  br label %74

74:                                               ; preds = %62, %58, %72
  %75 = phi i64 [ %73, %72 ], [ -3750763034362895579, %58 ], [ %68, %62 ]
  %76 = mul i64 %75, -7046029254386353131
  %77 = lshr i64 %76, 32
  %78 = trunc nuw i64 %77 to i32
  %79 = or i32 %78, 1
  %80 = call fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef nonnull readonly %0, i64 noundef %54, i32 noundef %79, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  %81 = getelementptr inbounds %struct.Entry, ptr %55, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8, !tbaa !196
  %84 = tail call ptr @rt_map_place(ptr noundef %19, i64 noundef %54)
  store i64 %83, ptr %84, align 8, !tbaa !22
  %85 = add nuw nsw i64 %31, 1
  %86 = load i32, ptr %22, align 8, !tbaa !112
  %87 = zext i32 %86 to i64
  %88 = icmp samesign ult i64 %85, %87
  %89 = icmp samesign ult i64 %85, %3
  %90 = and i1 %89, %88
  br i1 %90, label %30, label %29, !llvm.loop !208
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #39
  store ptr %3, ptr @model_shapes, align 8, !tbaa !19
  %4 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i32 1, ptr %5, align 8, !tbaa !108
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %6, align 4, !tbaa !111
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.10)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = load i8, ptr %2, align 1, !tbaa !21
  switch i8 %4, label %615 [
    i8 64, label %5
    i8 91, label %288
    i8 123, label %387
    i8 116, label %544
    i8 102, label %582
    i8 98, label %599
  ]

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %7

7:                                                ; preds = %7, %5
  %8 = phi i64 [ 0, %5 ], [ %21, %7 ]
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 95
  %12 = and i8 %10, -33
  %13 = add i8 %12, -65
  %14 = icmp ult i8 %13, 26
  %15 = or i1 %11, %14
  %16 = add i8 %10, -48
  %17 = icmp ult i8 %16, 10
  %18 = or i1 %17, %15
  %19 = icmp slt i8 %10, 0
  %20 = or i1 %19, %18
  %21 = add i64 %8, 1
  br i1 %20, label %7, label %22, !llvm.loop !209

22:                                               ; preds = %7
  %23 = icmp eq i64 %1, 0
  br i1 %23, label %24, label %38

24:                                               ; preds = %22
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %26 = load i32, ptr %25, align 8, !tbaa !112
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %28 = load i32, ptr %27, align 4, !tbaa !111
  %29 = icmp eq i32 %26, %28
  br i1 %29, label %30, label %32

30:                                               ; preds = %24
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %31 = load i32, ptr %25, align 8, !tbaa !112
  br label %32

32:                                               ; preds = %24, %30
  %33 = phi i32 [ %31, %30 ], [ %26, %24 ]
  %34 = load ptr, ptr %0, align 8, !tbaa !110
  %35 = add i32 %33, 1
  store i32 %35, ptr %25, align 8, !tbaa !112
  %36 = zext i32 %33 to i64
  %37 = getelementptr inbounds nuw i64, ptr %34, i64 %36
  store i64 ptrtoint (ptr @.str.81 to i64), ptr %37, align 8, !tbaa !22
  br label %631

38:                                               ; preds = %22
  %39 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %40 = icmp eq ptr %39, null
  br i1 %40, label %57, label %41

41:                                               ; preds = %38
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %43 = icmp eq ptr %42, null
  br i1 %43, label %57, label %44

44:                                               ; preds = %41, %54
  %45 = phi ptr [ %55, %54 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 2
  %47 = tail call i32 @strncmp(ptr noundef nonnull %46, ptr noundef nonnull %6, i64 noundef %8) #39
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %54

49:                                               ; preds = %44
  %50 = getelementptr i8, ptr %45, i64 %8
  %51 = getelementptr i8, ptr %50, i64 2
  %52 = load i8, ptr %51, align 1, !tbaa !21
  %53 = icmp eq i8 %52, 9
  br i1 %53, label %57, label %54

54:                                               ; preds = %49, %44
  %55 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %44

57:                                               ; preds = %49, %54, %41, %38
  %58 = phi ptr [ null, %38 ], [ null, %41 ], [ null, %54 ], [ %45, %49 ]
  %59 = icmp ugt i64 %8, 2
  br i1 %59, label %60, label %67

60:                                               ; preds = %57
  %61 = load i8, ptr %6, align 1, !tbaa !21
  %62 = icmp eq i8 %61, 95
  br i1 %62, label %63, label %67

63:                                               ; preds = %60
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 2
  %65 = load i8, ptr %64, align 1, !tbaa !21
  %66 = icmp eq i8 %65, 95
  br label %67

67:                                               ; preds = %63, %60, %57
  %68 = phi i1 [ false, %60 ], [ false, %57 ], [ %66, %63 ]
  %69 = inttoptr i64 %1 to ptr
  %70 = icmp eq ptr %58, null
  br i1 %70, label %104, label %71

71:                                               ; preds = %67
  %72 = getelementptr i8, ptr %58, i64 %8
  %73 = getelementptr i8, ptr %72, i64 3
  %74 = load i8, ptr %73, align 1, !tbaa !21
  %75 = icmp eq i8 %74, 35
  %76 = getelementptr inbounds nuw i8, ptr %58, i64 3
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 %8
  br i1 %75, label %78, label %104

78:                                               ; preds = %71
  %79 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %80 = load i64, ptr %69, align 8, !tbaa !22
  %81 = tail call fastcc ptr @case_line(ptr noundef nonnull %6, i64 noundef %8, i64 noundef %80)
  %82 = tail call i64 @strcspn(ptr noundef %81, ptr noundef nonnull @.str.83)
  %83 = add i64 %82, 1
  %84 = tail call fastcc ptr @rt_alloc(i64 noundef %83, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %84, ptr readonly align 1 %81, i64 %82, i1 false)
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 %82
  store i8 0, ptr %85, align 1, !tbaa !21
  %86 = ptrtoint ptr %84 to i64
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %88 = load i32, ptr %87, align 8, !tbaa !112
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %90 = load i32, ptr %89, align 4, !tbaa !111
  %91 = icmp eq i32 %88, %90
  br i1 %91, label %92, label %94

92:                                               ; preds = %78
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %93 = load i32, ptr %87, align 8, !tbaa !112
  br label %94

94:                                               ; preds = %78, %92
  %95 = phi i32 [ %93, %92 ], [ %88, %78 ]
  %96 = load ptr, ptr %0, align 8, !tbaa !110
  %97 = add i32 %95, 1
  store i32 %97, ptr %87, align 8, !tbaa !112
  %98 = zext i32 %95 to i64
  %99 = getelementptr inbounds nuw i64, ptr %96, i64 %98
  store i64 %86, ptr %99, align 8, !tbaa !22
  %100 = getelementptr inbounds nuw i8, ptr %81, i64 %82
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 1
  %102 = load i8, ptr %100, align 1, !tbaa !21
  %103 = icmp eq i8 %102, 9
  br i1 %103, label %123, label %631

104:                                              ; preds = %67, %71
  %105 = phi ptr [ %77, %71 ], [ null, %67 ]
  br i1 %68, label %123, label %106

106:                                              ; preds = %104
  %107 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %107, ptr nonnull readonly align 1 %6, i64 %8, i1 false)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 %8
  store i8 0, ptr %108, align 1, !tbaa !21
  %109 = ptrtoint ptr %107 to i64
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %111 = load i32, ptr %110, align 8, !tbaa !112
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %113 = load i32, ptr %112, align 4, !tbaa !111
  %114 = icmp eq i32 %111, %113
  br i1 %114, label %115, label %117

115:                                              ; preds = %106
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %116 = load i32, ptr %110, align 8, !tbaa !112
  br label %117

117:                                              ; preds = %106, %115
  %118 = phi i32 [ %116, %115 ], [ %111, %106 ]
  %119 = load ptr, ptr %0, align 8, !tbaa !110
  %120 = add i32 %118, 1
  store i32 %120, ptr %110, align 8, !tbaa !112
  %121 = zext i32 %118 to i64
  %122 = getelementptr inbounds nuw i64, ptr %119, i64 %121
  store i64 %109, ptr %122, align 8, !tbaa !22
  br label %123

123:                                              ; preds = %117, %104, %94
  %124 = phi ptr [ %79, %94 ], [ %69, %104 ], [ %69, %117 ]
  %125 = phi ptr [ %101, %94 ], [ %105, %104 ], [ %105, %117 ]
  %126 = load i32, ptr @model_depth, align 4, !tbaa !10
  %127 = icmp sgt i32 %126, 0
  br i1 %127, label %128, label %157

128:                                              ; preds = %123
  %129 = zext nneg i32 %126 to i64
  %130 = icmp ult i32 %126, 4
  br i1 %130, label %154, label %131

131:                                              ; preds = %128
  %132 = and i64 %129, 2147483644
  %133 = insertelement <2 x i64> poison, i64 %1, i64 0
  %134 = shufflevector <2 x i64> %133, <2 x i64> poison, <2 x i32> zeroinitializer
  br label %135

135:                                              ; preds = %135, %131
  %136 = phi i64 [ 0, %131 ], [ %147, %135 ]
  %137 = phi <2 x i1> [ zeroinitializer, %131 ], [ %145, %135 ]
  %138 = phi <2 x i1> [ zeroinitializer, %131 ], [ %146, %135 ]
  %139 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %136
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load <2 x i64>, ptr %139, align 16, !tbaa !22
  %142 = load <2 x i64>, ptr %140, align 16, !tbaa !22
  %143 = icmp eq <2 x i64> %141, %134
  %144 = icmp eq <2 x i64> %142, %134
  %145 = or <2 x i1> %137, %143
  %146 = or <2 x i1> %138, %144
  %147 = add nuw i64 %136, 4
  %148 = icmp eq i64 %147, %132
  br i1 %148, label %149, label %135, !llvm.loop !210

149:                                              ; preds = %135
  %150 = or <2 x i1> %146, %145
  %151 = bitcast <2 x i1> %150 to i2
  %152 = icmp ne i2 %151, 0
  %153 = icmp eq i64 %132, %129
  br i1 %153, label %157, label %154

154:                                              ; preds = %128, %149
  %155 = phi i64 [ 0, %128 ], [ %132, %149 ]
  %156 = phi i1 [ false, %128 ], [ %152, %149 ]
  br label %162

157:                                              ; preds = %162, %149, %123
  %158 = phi i1 [ false, %123 ], [ %152, %149 ], [ %168, %162 ]
  %159 = select i1 %70, i1 true, i1 %158
  %160 = icmp sgt i32 %126, 8
  %161 = or i1 %159, %160
  br i1 %161, label %171, label %185

162:                                              ; preds = %154, %162
  %163 = phi i64 [ %169, %162 ], [ %155, %154 ]
  %164 = phi i1 [ %168, %162 ], [ %156, %154 ]
  %165 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %163
  %166 = load i64, ptr %165, align 8, !tbaa !22
  %167 = icmp eq i64 %166, %1
  %168 = or i1 %164, %167
  %169 = add nuw nsw i64 %163, 1
  %170 = icmp eq i64 %169, %129
  br i1 %170, label %157, label %162, !llvm.loop !211

171:                                              ; preds = %157
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %173 = load i32, ptr %172, align 8, !tbaa !112
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %175 = load i32, ptr %174, align 4, !tbaa !111
  %176 = icmp eq i32 %173, %175
  br i1 %176, label %177, label %179

177:                                              ; preds = %171
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %178 = load i32, ptr %172, align 8, !tbaa !112
  br label %179

179:                                              ; preds = %171, %177
  %180 = phi i32 [ %178, %177 ], [ %173, %171 ]
  %181 = load ptr, ptr %0, align 8, !tbaa !110
  %182 = add i32 %180, 1
  store i32 %182, ptr %172, align 8, !tbaa !112
  %183 = zext i32 %180 to i64
  %184 = getelementptr inbounds nuw i64, ptr %181, i64 %183
  store i64 ptrtoint (ptr @.str.84 to i64), ptr %184, align 8, !tbaa !22
  br label %631

185:                                              ; preds = %157
  %186 = add nsw i32 %126, 1
  store i32 %186, ptr @model_depth, align 4, !tbaa !10
  %187 = sext i32 %126 to i64
  %188 = getelementptr inbounds i64, ptr @model_stack, i64 %187
  store i64 %1, ptr %188, align 8, !tbaa !22
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %190 = load i32, ptr %189, align 8, !tbaa !112
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %192 = load i32, ptr %191, align 4, !tbaa !111
  %193 = icmp eq i32 %190, %192
  br i1 %193, label %194, label %196

194:                                              ; preds = %185
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %195 = load i32, ptr %189, align 8, !tbaa !112
  br label %196

196:                                              ; preds = %185, %194
  %197 = phi i32 [ %195, %194 ], [ %190, %185 ]
  %198 = load ptr, ptr %0, align 8, !tbaa !110
  %199 = add i32 %197, 1
  store i32 %199, ptr %189, align 8, !tbaa !112
  %200 = zext i32 %197 to i64
  %201 = getelementptr inbounds nuw i64, ptr %198, i64 %200
  store i64 ptrtoint (ptr @.str.85 to i64), ptr %201, align 8, !tbaa !22
  br label %202

202:                                              ; preds = %281, %196
  %203 = phi ptr [ %125, %196 ], [ %286, %281 ]
  %204 = phi i64 [ 0, %196 ], [ %287, %281 ]
  %205 = load i8, ptr %203, align 1, !tbaa !21
  switch i8 %205, label %220 [
    i8 0, label %206
    i8 10, label %206
  ]

206:                                              ; preds = %202, %202
  %207 = load i32, ptr %189, align 8, !tbaa !112
  %208 = load i32, ptr %191, align 4, !tbaa !111
  %209 = icmp eq i32 %207, %208
  br i1 %209, label %210, label %212

210:                                              ; preds = %206
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %211 = load i32, ptr %189, align 8, !tbaa !112
  br label %212

212:                                              ; preds = %206, %210
  %213 = phi i32 [ %211, %210 ], [ %207, %206 ]
  %214 = load ptr, ptr %0, align 8, !tbaa !110
  %215 = add i32 %213, 1
  store i32 %215, ptr %189, align 8, !tbaa !112
  %216 = zext i32 %213 to i64
  %217 = getelementptr inbounds nuw i64, ptr %214, i64 %216
  store i64 ptrtoint (ptr @.str.86 to i64), ptr %217, align 8, !tbaa !22
  %218 = load i32, ptr @model_depth, align 4, !tbaa !10
  %219 = add nsw i32 %218, -1
  store i32 %219, ptr @model_depth, align 4, !tbaa !10
  br label %631

220:                                              ; preds = %202
  %221 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %203, i32 noundef 9) #39
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 1
  br label %223

223:                                              ; preds = %226, %220
  %224 = phi ptr [ %222, %220 ], [ %227, %226 ]
  %225 = load i8, ptr %224, align 1, !tbaa !21
  switch i8 %225, label %226 [
    i8 0, label %228
    i8 9, label %228
    i8 10, label %228
  ]

226:                                              ; preds = %223
  %227 = getelementptr inbounds nuw i8, ptr %224, i64 1
  br label %223, !llvm.loop !212

228:                                              ; preds = %223, %223, %223
  %229 = icmp eq i64 %204, 0
  br i1 %229, label %242, label %230

230:                                              ; preds = %228
  %231 = load i32, ptr %189, align 8, !tbaa !112
  %232 = load i32, ptr %191, align 4, !tbaa !111
  %233 = icmp eq i32 %231, %232
  br i1 %233, label %234, label %236

234:                                              ; preds = %230
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %235 = load i32, ptr %189, align 8, !tbaa !112
  br label %236

236:                                              ; preds = %230, %234
  %237 = phi i32 [ %235, %234 ], [ %231, %230 ]
  %238 = load ptr, ptr %0, align 8, !tbaa !110
  %239 = add i32 %237, 1
  store i32 %239, ptr %189, align 8, !tbaa !112
  %240 = zext i32 %237 to i64
  %241 = getelementptr inbounds nuw i64, ptr %238, i64 %240
  store i64 ptrtoint (ptr @.str.74 to i64), ptr %241, align 8, !tbaa !22
  br label %242

242:                                              ; preds = %236, %228
  %243 = ptrtoint ptr %221 to i64
  %244 = ptrtoint ptr %203 to i64
  %245 = sub i64 %243, %244
  %246 = add i64 %245, 1
  %247 = tail call fastcc ptr @rt_alloc(i64 noundef %246, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %247, ptr nonnull readonly align 1 %203, i64 %245, i1 false)
  %248 = getelementptr inbounds nuw i8, ptr %247, i64 %245
  store i8 0, ptr %248, align 1, !tbaa !21
  %249 = ptrtoint ptr %247 to i64
  %250 = load i32, ptr %189, align 8, !tbaa !112
  %251 = load i32, ptr %191, align 4, !tbaa !111
  %252 = icmp eq i32 %250, %251
  br i1 %252, label %253, label %256

253:                                              ; preds = %242
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %254 = load i32, ptr %189, align 8, !tbaa !112
  %255 = load i32, ptr %191, align 4, !tbaa !111
  br label %256

256:                                              ; preds = %242, %253
  %257 = phi i32 [ %255, %253 ], [ %251, %242 ]
  %258 = phi i32 [ %254, %253 ], [ %250, %242 ]
  %259 = load ptr, ptr %0, align 8, !tbaa !110
  %260 = add i32 %258, 1
  store i32 %260, ptr %189, align 8, !tbaa !112
  %261 = zext i32 %258 to i64
  %262 = getelementptr inbounds nuw i64, ptr %259, i64 %261
  store i64 %249, ptr %262, align 8, !tbaa !22
  %263 = icmp eq i32 %260, %257
  br i1 %263, label %264, label %267

264:                                              ; preds = %256
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %265 = load i32, ptr %189, align 8, !tbaa !112
  %266 = load ptr, ptr %0, align 8, !tbaa !110
  br label %267

267:                                              ; preds = %256, %264
  %268 = phi ptr [ %266, %264 ], [ %259, %256 ]
  %269 = phi i32 [ %265, %264 ], [ %260, %256 ]
  %270 = add i32 %269, 1
  store i32 %270, ptr %189, align 8, !tbaa !112
  %271 = zext i32 %269 to i64
  %272 = getelementptr inbounds nuw i64, ptr %268, i64 %271
  store i64 ptrtoint (ptr @.str.77 to i64), ptr %272, align 8, !tbaa !22
  %273 = load i8, ptr %222, align 1, !tbaa !21
  %274 = icmp eq i8 %273, 98
  %275 = getelementptr inbounds nuw i64, ptr %124, i64 %204
  br i1 %274, label %276, label %279

276:                                              ; preds = %267
  %277 = load i8, ptr %275, align 1, !tbaa !21
  %278 = zext i8 %277 to i64
  br label %281

279:                                              ; preds = %267
  %280 = load i64, ptr %275, align 8, !tbaa !22
  br label %281

281:                                              ; preds = %279, %276
  %282 = phi i64 [ %278, %276 ], [ %280, %279 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %282, ptr noundef nonnull %222)
  %283 = load i8, ptr %224, align 1, !tbaa !21
  %284 = icmp eq i8 %283, 9
  %285 = zext i1 %284 to i64
  %286 = getelementptr inbounds nuw i8, ptr %224, i64 %285
  %287 = add nuw nsw i64 %204, 1
  br label %202, !llvm.loop !213

288:                                              ; preds = %3
  %289 = icmp eq i64 %1, 0
  %290 = inttoptr i64 %1 to ptr
  %291 = select i1 %289, ptr getelementptr inbounds nuw (i8, ptr @empty_lists, i64 24), ptr %290
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %293 = load i32, ptr %292, align 8, !tbaa !112
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %295 = load i32, ptr %294, align 4, !tbaa !111
  %296 = icmp eq i32 %293, %295
  br i1 %296, label %297, label %299

297:                                              ; preds = %288
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %298 = load i32, ptr %292, align 8, !tbaa !112
  br label %299

299:                                              ; preds = %288, %297
  %300 = phi i32 [ %298, %297 ], [ %293, %288 ]
  %301 = load ptr, ptr %0, align 8, !tbaa !110
  %302 = add i32 %300, 1
  store i32 %302, ptr %292, align 8, !tbaa !112
  %303 = zext i32 %300 to i64
  %304 = getelementptr inbounds nuw i64, ptr %301, i64 %303
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %304, align 8, !tbaa !22
  %305 = getelementptr inbounds nuw i8, ptr %291, i64 8
  %306 = load i32, ptr %305, align 8, !tbaa !112
  %307 = icmp eq i32 %306, 0
  br i1 %307, label %335, label %308

308:                                              ; preds = %299
  %309 = getelementptr inbounds nuw i8, ptr %291, i64 16
  %310 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %311 = load i32, ptr %309, align 8, !tbaa !108
  %312 = icmp ult i32 %311, 2
  br i1 %312, label %326, label %313

313:                                              ; preds = %308
  %314 = icmp eq i32 %311, 2
  %315 = load ptr, ptr %291, align 8, !tbaa !110
  br i1 %314, label %323, label %316

316:                                              ; preds = %313
  %317 = load i8, ptr %315, align 1, !tbaa !21
  %318 = icmp eq i32 %311, 3
  %319 = zext i8 %317 to i64
  %320 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %319
  %321 = ptrtoint ptr %320 to i64
  %322 = select i1 %318, i64 %319, i64 %321
  br label %329

323:                                              ; preds = %313
  %324 = load i32, ptr %315, align 4, !tbaa !10
  %325 = sext i32 %324 to i64
  br label %329

326:                                              ; preds = %308
  %327 = load ptr, ptr %291, align 8, !tbaa !110
  %328 = load i64, ptr %327, align 8, !tbaa !22
  br label %329

329:                                              ; preds = %326, %323, %316
  %330 = phi i64 [ %328, %326 ], [ %325, %323 ], [ %322, %316 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %330, ptr noundef nonnull %310)
  %331 = load i32, ptr %305, align 8, !tbaa !112
  %332 = icmp ugt i32 %331, 1
  br i1 %332, label %347, label %333

333:                                              ; preds = %381, %329
  %334 = load i32, ptr %292, align 8, !tbaa !112
  br label %335

335:                                              ; preds = %333, %299
  %336 = phi i32 [ %334, %333 ], [ %302, %299 ]
  %337 = load i32, ptr %294, align 4, !tbaa !111
  %338 = icmp eq i32 %336, %337
  br i1 %338, label %339, label %341

339:                                              ; preds = %335
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %340 = load i32, ptr %292, align 8, !tbaa !112
  br label %341

341:                                              ; preds = %335, %339
  %342 = phi i32 [ %340, %339 ], [ %336, %335 ]
  %343 = load ptr, ptr %0, align 8, !tbaa !110
  %344 = add i32 %342, 1
  store i32 %344, ptr %292, align 8, !tbaa !112
  %345 = zext i32 %342 to i64
  %346 = getelementptr inbounds nuw i64, ptr %343, i64 %345
  store i64 ptrtoint (ptr @.str.75 to i64), ptr %346, align 8, !tbaa !22
  br label %631

347:                                              ; preds = %329, %381
  %348 = phi i64 [ %383, %381 ], [ 1, %329 ]
  %349 = load i32, ptr %292, align 8, !tbaa !112
  %350 = load i32, ptr %294, align 4, !tbaa !111
  %351 = icmp eq i32 %349, %350
  br i1 %351, label %352, label %354

352:                                              ; preds = %347
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %353 = load i32, ptr %292, align 8, !tbaa !112
  br label %354

354:                                              ; preds = %352, %347
  %355 = phi i32 [ %353, %352 ], [ %349, %347 ]
  %356 = load ptr, ptr %0, align 8, !tbaa !110
  %357 = add i32 %355, 1
  store i32 %357, ptr %292, align 8, !tbaa !112
  %358 = zext i32 %355 to i64
  %359 = getelementptr inbounds nuw i64, ptr %356, i64 %358
  store i64 ptrtoint (ptr @.str.74 to i64), ptr %359, align 8, !tbaa !22
  %360 = load i32, ptr %309, align 8, !tbaa !108
  %361 = icmp ult i32 %360, 2
  br i1 %361, label %362, label %366

362:                                              ; preds = %354
  %363 = load ptr, ptr %291, align 8, !tbaa !110
  %364 = getelementptr inbounds nuw i64, ptr %363, i64 %348
  %365 = load i64, ptr %364, align 8, !tbaa !22
  br label %381

366:                                              ; preds = %354
  %367 = icmp eq i32 %360, 2
  %368 = load ptr, ptr %291, align 8, !tbaa !110
  br i1 %367, label %369, label %373

369:                                              ; preds = %366
  %370 = getelementptr inbounds nuw i32, ptr %368, i64 %348
  %371 = load i32, ptr %370, align 4, !tbaa !10
  %372 = sext i32 %371 to i64
  br label %381

373:                                              ; preds = %366
  %374 = getelementptr inbounds nuw i8, ptr %368, i64 %348
  %375 = load i8, ptr %374, align 1, !tbaa !21
  %376 = icmp eq i32 %360, 3
  %377 = zext i8 %375 to i64
  %378 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %377
  %379 = ptrtoint ptr %378 to i64
  %380 = select i1 %376, i64 %377, i64 %379
  br label %381

381:                                              ; preds = %362, %369, %373
  %382 = phi i64 [ %365, %362 ], [ %372, %369 ], [ %380, %373 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %382, ptr noundef nonnull %310)
  %383 = add nuw nsw i64 %348, 1
  %384 = load i32, ptr %305, align 8, !tbaa !112
  %385 = zext i32 %384 to i64
  %386 = icmp samesign ult i64 %383, %385
  br i1 %386, label %347, label %333, !llvm.loop !214

387:                                              ; preds = %3
  %388 = icmp eq i64 %1, 0
  br i1 %388, label %391, label %389

389:                                              ; preds = %387
  %390 = inttoptr i64 %1 to ptr
  br label %397

391:                                              ; preds = %387
  %392 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %393 = load i8, ptr %392, align 1, !tbaa !21
  %394 = icmp eq i8 %393, 116
  %395 = zext i1 %394 to i64
  %396 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %395
  br label %397

397:                                              ; preds = %391, %389
  %398 = phi ptr [ %390, %389 ], [ %396, %391 ]
  %399 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %400 = load i32, ptr %399, align 8, !tbaa !112
  %401 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %402 = load i32, ptr %401, align 4, !tbaa !111
  %403 = icmp eq i32 %400, %402
  br i1 %403, label %404, label %406

404:                                              ; preds = %397
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %405 = load i32, ptr %399, align 8, !tbaa !112
  br label %406

406:                                              ; preds = %397, %404
  %407 = phi i32 [ %405, %404 ], [ %400, %397 ]
  %408 = load ptr, ptr %0, align 8, !tbaa !110
  %409 = add i32 %407, 1
  store i32 %409, ptr %399, align 8, !tbaa !112
  %410 = zext i32 %407 to i64
  %411 = getelementptr inbounds nuw i64, ptr %408, i64 %410
  store i64 ptrtoint (ptr @.str.76 to i64), ptr %411, align 8, !tbaa !22
  %412 = getelementptr inbounds nuw i8, ptr %398, i64 20
  %413 = load i32, ptr %412, align 4, !tbaa !184
  %414 = icmp eq i32 %413, 0
  br i1 %414, label %434, label %415

415:                                              ; preds = %406
  %416 = zext i32 %413 to i64
  %417 = getelementptr inbounds nuw i8, ptr %398, i64 8
  %418 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %419

419:                                              ; preds = %415, %538
  %420 = phi i64 [ %416, %415 ], [ %542, %538 ]
  %421 = phi i64 [ 0, %415 ], [ %540, %538 ]
  %422 = phi i1 [ true, %415 ], [ false, %538 ]
  %423 = load ptr, ptr %417, align 8, !tbaa !188
  br label %424

424:                                              ; preds = %429, %419
  %425 = phi i64 [ %421, %419 ], [ %430, %429 ]
  %426 = getelementptr inbounds i32, ptr %423, i64 %425
  %427 = load i32, ptr %426, align 4, !tbaa !10
  %428 = icmp eq i32 %427, 0
  br i1 %428, label %429, label %432

429:                                              ; preds = %424
  %430 = add i64 %425, 1
  %431 = icmp eq i64 %430, %420
  br i1 %431, label %434, label %424, !llvm.loop !199

432:                                              ; preds = %424
  %433 = icmp sgt i64 %425, -1
  br i1 %433, label %446, label %434

434:                                              ; preds = %432, %538, %429, %406
  %435 = load i32, ptr %399, align 8, !tbaa !112
  %436 = load i32, ptr %401, align 4, !tbaa !111
  %437 = icmp eq i32 %435, %436
  br i1 %437, label %438, label %440

438:                                              ; preds = %434
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %439 = load i32, ptr %399, align 8, !tbaa !112
  br label %440

440:                                              ; preds = %434, %438
  %441 = phi i32 [ %439, %438 ], [ %435, %434 ]
  %442 = load ptr, ptr %0, align 8, !tbaa !110
  %443 = add i32 %441, 1
  store i32 %443, ptr %399, align 8, !tbaa !112
  %444 = zext i32 %441 to i64
  %445 = getelementptr inbounds nuw i64, ptr %442, i64 %444
  store i64 ptrtoint (ptr @.str.78 to i64), ptr %445, align 8, !tbaa !22
  br label %631

446:                                              ; preds = %432
  br i1 %422, label %459, label %447

447:                                              ; preds = %446
  %448 = load i32, ptr %399, align 8, !tbaa !112
  %449 = load i32, ptr %401, align 4, !tbaa !111
  %450 = icmp eq i32 %448, %449
  br i1 %450, label %451, label %453

451:                                              ; preds = %447
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %452 = load i32, ptr %399, align 8, !tbaa !112
  br label %453

453:                                              ; preds = %447, %451
  %454 = phi i32 [ %452, %451 ], [ %448, %447 ]
  %455 = load ptr, ptr %0, align 8, !tbaa !110
  %456 = add i32 %454, 1
  store i32 %456, ptr %399, align 8, !tbaa !112
  %457 = zext i32 %454 to i64
  %458 = getelementptr inbounds nuw i64, ptr %455, i64 %457
  store i64 ptrtoint (ptr @.str.74 to i64), ptr %458, align 8, !tbaa !22
  br label %459

459:                                              ; preds = %453, %446
  %460 = load ptr, ptr %398, align 8, !tbaa !183
  %461 = getelementptr inbounds nuw %struct.Entry, ptr %460, i64 %425
  %462 = load i64, ptr %461, align 8, !tbaa !190
  %463 = load i8, ptr %418, align 1, !tbaa !21
  %464 = icmp eq i8 %463, 116
  br i1 %464, label %465, label %500

465:                                              ; preds = %459
  %466 = inttoptr i64 %462 to ptr
  %467 = load i8, ptr %466, align 1, !tbaa !21
  %468 = icmp ne i8 %467, 0
  %469 = add i8 %467, -58
  %470 = icmp ult i8 %469, -10
  %471 = and i1 %468, %470
  br i1 %471, label %472, label %500

472:                                              ; preds = %465, %476
  %473 = phi ptr [ %487, %476 ], [ %466, %465 ]
  %474 = load i8, ptr %473, align 1, !tbaa !21
  %475 = icmp eq i8 %474, 0
  br i1 %475, label %488, label %476

476:                                              ; preds = %472
  %477 = icmp eq i8 %474, 95
  %478 = and i8 %474, -33
  %479 = add i8 %478, -65
  %480 = icmp ult i8 %479, 26
  %481 = or i1 %477, %480
  %482 = add i8 %474, -48
  %483 = icmp ult i8 %482, 10
  %484 = or i1 %483, %481
  %485 = icmp slt i8 %474, 0
  %486 = or i1 %485, %484
  %487 = getelementptr inbounds nuw i8, ptr %473, i64 1
  br i1 %486, label %472, label %500, !llvm.loop !216

488:                                              ; preds = %472
  %489 = load i32, ptr %399, align 8, !tbaa !112
  %490 = load i32, ptr %401, align 4, !tbaa !111
  %491 = icmp eq i32 %489, %490
  br i1 %491, label %492, label %494

492:                                              ; preds = %488
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %493 = load i32, ptr %399, align 8, !tbaa !112
  br label %494

494:                                              ; preds = %488, %492
  %495 = phi i32 [ %493, %492 ], [ %489, %488 ]
  %496 = load ptr, ptr %0, align 8, !tbaa !110
  %497 = add i32 %495, 1
  store i32 %497, ptr %399, align 8, !tbaa !112
  %498 = zext i32 %495 to i64
  %499 = getelementptr inbounds nuw i64, ptr %496, i64 %498
  store i64 %462, ptr %499, align 8, !tbaa !22
  br label %502

500:                                              ; preds = %476, %465, %459
  tail call fastcc void @show(ptr noundef %0, i64 noundef %462, ptr noundef nonnull %418)
  %501 = load i32, ptr %399, align 8, !tbaa !112
  br label %502

502:                                              ; preds = %500, %494
  %503 = phi i32 [ %501, %500 ], [ %497, %494 ]
  %504 = load i32, ptr %401, align 4, !tbaa !111
  %505 = icmp eq i32 %503, %504
  br i1 %505, label %506, label %508

506:                                              ; preds = %502
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %507 = load i32, ptr %399, align 8, !tbaa !112
  br label %508

508:                                              ; preds = %502, %506
  %509 = phi i32 [ %507, %506 ], [ %503, %502 ]
  %510 = load ptr, ptr %0, align 8, !tbaa !110
  %511 = add i32 %509, 1
  store i32 %511, ptr %399, align 8, !tbaa !112
  %512 = zext i32 %509 to i64
  %513 = getelementptr inbounds nuw i64, ptr %510, i64 %512
  store i64 ptrtoint (ptr @.str.77 to i64), ptr %513, align 8, !tbaa !22
  %514 = load ptr, ptr %398, align 8, !tbaa !183
  %515 = getelementptr inbounds nuw %struct.Entry, ptr %514, i64 %425
  %516 = getelementptr inbounds nuw i8, ptr %515, i64 8
  %517 = load i64, ptr %516, align 8, !tbaa !196
  %518 = load i8, ptr %418, align 1, !tbaa !21
  br label %519

519:                                              ; preds = %537, %508
  %520 = phi i8 [ %518, %508 ], [ %532, %537 ]
  %521 = phi ptr [ %418, %508 ], [ %531, %537 ]
  %522 = phi i32 [ 0, %508 ], [ %530, %537 ]
  switch i8 %520, label %525 [
    i8 91, label %523
    i8 123, label %523
  ]

523:                                              ; preds = %519, %519
  %524 = add nsw i32 %522, 1
  br label %525

525:                                              ; preds = %523, %519
  %526 = phi i32 [ %524, %523 ], [ %522, %519 ]
  switch i8 %520, label %529 [
    i8 93, label %527
    i8 125, label %527
  ]

527:                                              ; preds = %525, %525
  %528 = add nsw i32 %526, -1
  br label %529

529:                                              ; preds = %527, %525
  %530 = phi i32 [ %528, %527 ], [ %526, %525 ]
  %531 = getelementptr inbounds nuw i8, ptr %521, i64 1
  %532 = load i8, ptr %531, align 1, !tbaa !21
  %533 = icmp eq i8 %532, 0
  br i1 %533, label %538, label %534

534:                                              ; preds = %529
  %535 = icmp eq i32 %530, 0
  br i1 %535, label %536, label %537

536:                                              ; preds = %534
  switch i8 %532, label %537 [
    i8 58, label %538
    i8 93, label %538
    i8 125, label %538
  ]

537:                                              ; preds = %536, %534
  br label %519

538:                                              ; preds = %529, %536, %536, %536
  %539 = getelementptr inbounds nuw i8, ptr %521, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %517, ptr noundef nonnull %539)
  %540 = add nuw nsw i64 %425, 1
  %541 = load i32, ptr %412, align 4, !tbaa !184
  %542 = zext i32 %541 to i64
  %543 = icmp slt i64 %540, %542
  br i1 %543, label %419, label %434, !llvm.loop !217

544:                                              ; preds = %3
  %545 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %546 = load i32, ptr %545, align 8, !tbaa !112
  %547 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %548 = load i32, ptr %547, align 4, !tbaa !111
  %549 = icmp eq i32 %546, %548
  br i1 %549, label %550, label %553

550:                                              ; preds = %544
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %551 = load i32, ptr %545, align 8, !tbaa !112
  %552 = load i32, ptr %547, align 4, !tbaa !111
  br label %553

553:                                              ; preds = %544, %550
  %554 = phi i32 [ %552, %550 ], [ %548, %544 ]
  %555 = phi i32 [ %551, %550 ], [ %546, %544 ]
  %556 = load ptr, ptr %0, align 8, !tbaa !110
  %557 = add i32 %555, 1
  store i32 %557, ptr %545, align 8, !tbaa !112
  %558 = zext i32 %555 to i64
  %559 = getelementptr inbounds nuw i64, ptr %556, i64 %558
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %559, align 8, !tbaa !22
  %560 = icmp eq i32 %557, %554
  br i1 %560, label %561, label %565

561:                                              ; preds = %553
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %562 = load i32, ptr %545, align 8, !tbaa !112
  %563 = load ptr, ptr %0, align 8, !tbaa !110
  %564 = load i32, ptr %547, align 4, !tbaa !111
  br label %565

565:                                              ; preds = %553, %561
  %566 = phi i32 [ %564, %561 ], [ %554, %553 ]
  %567 = phi ptr [ %563, %561 ], [ %556, %553 ]
  %568 = phi i32 [ %562, %561 ], [ %557, %553 ]
  %569 = add i32 %568, 1
  store i32 %569, ptr %545, align 8, !tbaa !112
  %570 = zext i32 %568 to i64
  %571 = getelementptr inbounds nuw i64, ptr %567, i64 %570
  store i64 %1, ptr %571, align 8, !tbaa !22
  %572 = icmp eq i32 %569, %566
  br i1 %572, label %573, label %576

573:                                              ; preds = %565
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %574 = load i32, ptr %545, align 8, !tbaa !112
  %575 = load ptr, ptr %0, align 8, !tbaa !110
  br label %576

576:                                              ; preds = %565, %573
  %577 = phi ptr [ %575, %573 ], [ %567, %565 ]
  %578 = phi i32 [ %574, %573 ], [ %569, %565 ]
  %579 = add i32 %578, 1
  store i32 %579, ptr %545, align 8, !tbaa !112
  %580 = zext i32 %578 to i64
  %581 = getelementptr inbounds nuw i64, ptr %577, i64 %580
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %581, align 8, !tbaa !22
  br label %631

582:                                              ; preds = %3
  %583 = bitcast i64 %1 to double
  %584 = tail call ptr @rt_dec_text(double noundef %583)
  %585 = ptrtoint ptr %584 to i64
  %586 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %587 = load i32, ptr %586, align 8, !tbaa !112
  %588 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %589 = load i32, ptr %588, align 4, !tbaa !111
  %590 = icmp eq i32 %587, %589
  br i1 %590, label %591, label %593

591:                                              ; preds = %582
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %592 = load i32, ptr %586, align 8, !tbaa !112
  br label %593

593:                                              ; preds = %582, %591
  %594 = phi i32 [ %592, %591 ], [ %587, %582 ]
  %595 = load ptr, ptr %0, align 8, !tbaa !110
  %596 = add i32 %594, 1
  store i32 %596, ptr %586, align 8, !tbaa !112
  %597 = zext i32 %594 to i64
  %598 = getelementptr inbounds nuw i64, ptr %595, i64 %597
  store i64 %585, ptr %598, align 8, !tbaa !22
  br label %631

599:                                              ; preds = %3
  %600 = icmp eq i64 %1, 0
  %601 = select i1 %600, i64 ptrtoint (ptr @.str.80 to i64), i64 ptrtoint (ptr @.str.79 to i64)
  %602 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %603 = load i32, ptr %602, align 8, !tbaa !112
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %605 = load i32, ptr %604, align 4, !tbaa !111
  %606 = icmp eq i32 %603, %605
  br i1 %606, label %607, label %609

607:                                              ; preds = %599
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %608 = load i32, ptr %602, align 8, !tbaa !112
  br label %609

609:                                              ; preds = %599, %607
  %610 = phi i32 [ %608, %607 ], [ %603, %599 ]
  %611 = load ptr, ptr %0, align 8, !tbaa !110
  %612 = add i32 %610, 1
  store i32 %612, ptr %602, align 8, !tbaa !112
  %613 = zext i32 %610 to i64
  %614 = getelementptr inbounds nuw i64, ptr %611, i64 %613
  store i64 %601, ptr %614, align 8, !tbaa !22
  br label %631

615:                                              ; preds = %3
  %616 = tail call ptr @rt_int_text(i64 noundef %1)
  %617 = ptrtoint ptr %616 to i64
  %618 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %619 = load i32, ptr %618, align 8, !tbaa !112
  %620 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %621 = load i32, ptr %620, align 4, !tbaa !111
  %622 = icmp eq i32 %619, %621
  br i1 %622, label %623, label %625

623:                                              ; preds = %615
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %624 = load i32, ptr %618, align 8, !tbaa !112
  br label %625

625:                                              ; preds = %615, %623
  %626 = phi i32 [ %624, %623 ], [ %619, %615 ]
  %627 = load ptr, ptr %0, align 8, !tbaa !110
  %628 = add i32 %626, 1
  store i32 %628, ptr %618, align 8, !tbaa !112
  %629 = zext i32 %626 to i64
  %630 = getelementptr inbounds nuw i64, ptr %627, i64 %629
  store i64 %617, ptr %630, align 8, !tbaa !22
  br label %631

631:                                              ; preds = %212, %179, %94, %32, %341, %576, %609, %625, %593, %440
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #39
  store ptr %5, ptr @model_shapes, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !10
  %7 = call fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nounwind uwtable
define internal fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull captures(none) %3) unnamed_addr #6 {
  %5 = alloca %struct.Pair, align 8
  %6 = alloca %struct.Pair, align 8
  %7 = alloca %struct.Pair, align 8
  %8 = alloca i32, align 4
  %9 = alloca %struct.Pair, align 8
  %10 = load i8, ptr %2, align 1, !tbaa !21
  switch i8 %10, label %46 [
    i8 116, label %11
    i8 102, label %42
    i8 91, label %48
    i8 123, label %48
    i8 64, label %75
  ]

11:                                               ; preds = %4
  %12 = icmp eq i64 %0, %1
  br i1 %12, label %382, label %13

13:                                               ; preds = %11
  %14 = inttoptr i64 %0 to ptr
  %15 = inttoptr i64 %1 to ptr
  %16 = load i8, ptr %14, align 1, !tbaa !21
  %17 = zext i8 %16 to i32
  %18 = load i8, ptr %15, align 1, !tbaa !21
  %19 = zext i8 %18 to i32
  %20 = sub nsw i32 %17, %19
  %21 = icmp ne i32 %20, 0
  %22 = icmp eq i8 %18, 0
  %23 = or i1 %22, %21
  br i1 %23, label %39, label %24

24:                                               ; preds = %13
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %26 = load i8, ptr %25, align 1, !tbaa !21
  %27 = zext i8 %26 to i32
  %28 = getelementptr inbounds nuw i8, ptr %15, i64 1
  %29 = load i8, ptr %28, align 1, !tbaa !21
  %30 = zext i8 %29 to i32
  %31 = sub nsw i32 %27, %30
  %32 = icmp ne i32 %31, 0
  %33 = icmp eq i8 %29, 0
  %34 = or i1 %33, %32
  br i1 %34, label %39, label %35

35:                                               ; preds = %24
  %36 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %37 = getelementptr inbounds nuw i8, ptr %15, i64 2
  %38 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %36, ptr noundef nonnull readonly %37)
  br label %39

39:                                               ; preds = %13, %24, %35
  %40 = phi i32 [ %31, %24 ], [ %20, %13 ], [ %38, %35 ]
  %41 = icmp eq i32 %40, 0
  br label %382

42:                                               ; preds = %4
  %43 = bitcast i64 %0 to double
  %44 = bitcast i64 %1 to double
  %45 = fcmp oeq double %43, %44
  br label %382

46:                                               ; preds = %4
  %47 = icmp eq i64 %0, %1
  br label %382

48:                                               ; preds = %4, %4
  %49 = icmp eq i64 %0, 0
  br i1 %49, label %50, label %61

50:                                               ; preds = %48
  %51 = icmp eq i8 %10, 91
  br i1 %51, label %58, label %52

52:                                               ; preds = %50
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %54 = load i8, ptr %53, align 1, !tbaa !21
  %55 = icmp eq i8 %54, 116
  %56 = zext i1 %55 to i64
  %57 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %56
  br label %58

58:                                               ; preds = %50, %52
  %59 = phi ptr [ %57, %52 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 24), %50 ]
  %60 = ptrtoint ptr %59 to i64
  br label %61

61:                                               ; preds = %58, %48
  %62 = phi i64 [ %0, %48 ], [ %60, %58 ]
  %63 = icmp eq i64 %1, 0
  br i1 %63, label %64, label %75

64:                                               ; preds = %61
  %65 = icmp eq i8 %10, 91
  br i1 %65, label %72, label %66

66:                                               ; preds = %64
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %68 = load i8, ptr %67, align 1, !tbaa !21
  %69 = icmp eq i8 %68, 116
  %70 = zext i1 %69 to i64
  %71 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %70
  br label %72

72:                                               ; preds = %64, %66
  %73 = phi ptr [ %71, %66 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 24), %64 ]
  %74 = ptrtoint ptr %73 to i64
  br label %75

75:                                               ; preds = %4, %61, %72
  %76 = phi i64 [ %1, %61 ], [ %74, %72 ], [ %1, %4 ]
  %77 = phi i64 [ %62, %61 ], [ %62, %72 ], [ %0, %4 ]
  %78 = icmp ne i64 %77, 0
  %79 = icmp ne i64 %76, 0
  %80 = select i1 %78, i1 %79, i1 false
  br i1 %80, label %83, label %81

81:                                               ; preds = %75
  %82 = icmp eq i64 %77, %76
  br label %382

83:                                               ; preds = %75
  %84 = load i64, ptr %3, align 8, !tbaa !218
  %85 = icmp eq i64 %77, %84
  br i1 %85, label %86, label %90

86:                                               ; preds = %83
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %88 = load i64, ptr %87, align 8, !tbaa !220
  %89 = icmp eq i64 %76, %88
  br i1 %89, label %382, label %90

90:                                               ; preds = %86, %83
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %92 = load i32, ptr %91, align 8, !tbaa !221
  %93 = add nsw i32 %92, 1
  store i32 %93, ptr %91, align 8, !tbaa !221
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %95 = load i32, ptr %94, align 4, !tbaa !222
  %96 = icmp eq i32 %93, %95
  br i1 %96, label %97, label %100

97:                                               ; preds = %90
  %98 = shl nsw i32 %93, 1
  store i64 %77, ptr %3, align 8, !tbaa !22
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 %76, ptr %99, align 8, !tbaa !22
  store i32 %98, ptr %94, align 4, !tbaa !10
  br label %100

100:                                              ; preds = %97, %90
  %101 = load i8, ptr %2, align 1, !tbaa !21
  switch i8 %101, label %222 [
    i8 64, label %102
    i8 91, label %154
  ]

102:                                              ; preds = %100
  %103 = getelementptr inbounds nuw i8, ptr %2, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !223
  %104 = tail call fastcc ptr @fields_of(ptr noundef nonnull %103, i64 noundef -1)
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 24
  %106 = load i64, ptr %105, align 8, !tbaa !22
  %107 = inttoptr i64 %77 to ptr
  %108 = inttoptr i64 %76 to ptr
  %109 = icmp eq i64 %106, -2
  br i1 %109, label %110, label %120

110:                                              ; preds = %102
  %111 = load i64, ptr %107, align 8, !tbaa !22
  %112 = load i64, ptr %108, align 8, !tbaa !22
  %113 = icmp eq i64 %111, %112
  br i1 %113, label %114, label %152

114:                                              ; preds = %110
  %115 = tail call fastcc ptr @fields_of(ptr noundef nonnull %103, i64 noundef %111)
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !22
  %118 = getelementptr inbounds nuw i8, ptr %107, i64 8
  %119 = getelementptr inbounds nuw i8, ptr %108, i64 8
  br label %120

120:                                              ; preds = %114, %102
  %121 = phi i64 [ %117, %114 ], [ %106, %102 ]
  %122 = phi ptr [ %115, %114 ], [ %104, %102 ]
  %123 = phi ptr [ %118, %114 ], [ %107, %102 ]
  %124 = phi ptr [ %119, %114 ], [ %108, %102 ]
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %126 = load ptr, ptr %125, align 8, !tbaa !224
  %127 = icmp slt i64 %121, 0
  br i1 %127, label %152, label %128

128:                                              ; preds = %120
  %129 = icmp eq i64 %121, 0
  br i1 %129, label %152, label %130

130:                                              ; preds = %128, %149
  %131 = phi i64 [ %150, %149 ], [ 0, %128 ]
  %132 = getelementptr inbounds nuw ptr, ptr %126, i64 %131
  %133 = load ptr, ptr %132, align 8, !tbaa !19
  %134 = load i8, ptr %133, align 1, !tbaa !21
  %135 = getelementptr inbounds nuw i64, ptr %123, i64 %131
  %136 = getelementptr inbounds nuw i64, ptr %124, i64 %131
  switch i8 %134, label %145 [
    i8 98, label %137
    i8 105, label %141
  ]

137:                                              ; preds = %130
  %138 = load i8, ptr %135, align 1, !tbaa !21
  %139 = load i8, ptr %136, align 1, !tbaa !21
  %140 = icmp eq i8 %138, %139
  br i1 %140, label %149, label %152

141:                                              ; preds = %130
  %142 = load i64, ptr %135, align 8, !tbaa !22
  %143 = load i64, ptr %136, align 8, !tbaa !22
  %144 = icmp eq i64 %142, %143
  br i1 %144, label %149, label %152

145:                                              ; preds = %130
  %146 = load i64, ptr %135, align 8, !tbaa !22
  %147 = load i64, ptr %136, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !223
  %148 = call fastcc zeroext i1 @same(i64 noundef %146, i64 noundef %147, ptr noundef nonnull %133, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  br i1 %148, label %149, label %152

149:                                              ; preds = %145, %141, %137
  %150 = add nuw nsw i64 %131, 1
  %151 = icmp eq i64 %150, %121
  br i1 %151, label %152, label %130, !llvm.loop !226

152:                                              ; preds = %145, %141, %137, %149, %128, %110, %120
  %153 = phi i1 [ false, %120 ], [ false, %110 ], [ true, %128 ], [ false, %137 ], [ false, %141 ], [ false, %145 ], [ true, %149 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %382

154:                                              ; preds = %100
  %155 = inttoptr i64 %77 to ptr
  %156 = inttoptr i64 %76 to ptr
  %157 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %158 = load i32, ptr %157, align 8, !tbaa !112
  %159 = getelementptr inbounds nuw i8, ptr %156, i64 8
  %160 = load i32, ptr %159, align 8, !tbaa !112
  %161 = icmp eq i32 %158, %160
  br i1 %161, label %162, label %382

162:                                              ; preds = %154
  %163 = icmp eq i32 %158, 0
  br i1 %163, label %382, label %164

164:                                              ; preds = %162
  %165 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %166 = getelementptr inbounds nuw i8, ptr %156, i64 16
  %167 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %173

168:                                              ; preds = %219
  %169 = add nuw nsw i64 %174, 1
  %170 = load i32, ptr %157, align 8, !tbaa !112
  %171 = zext i32 %170 to i64
  %172 = icmp samesign ult i64 %169, %171
  br i1 %172, label %173, label %382, !llvm.loop !227

173:                                              ; preds = %164, %168
  %174 = phi i64 [ 0, %164 ], [ %169, %168 ]
  %175 = load i32, ptr %165, align 8, !tbaa !108
  %176 = icmp ult i32 %175, 2
  br i1 %176, label %177, label %181

177:                                              ; preds = %173
  %178 = load ptr, ptr %155, align 8, !tbaa !110
  %179 = getelementptr inbounds nuw i64, ptr %178, i64 %174
  %180 = load i64, ptr %179, align 8, !tbaa !22
  br label %196

181:                                              ; preds = %173
  %182 = icmp eq i32 %175, 2
  %183 = load ptr, ptr %155, align 8, !tbaa !110
  br i1 %182, label %184, label %188

184:                                              ; preds = %181
  %185 = getelementptr inbounds nuw i32, ptr %183, i64 %174
  %186 = load i32, ptr %185, align 4, !tbaa !10
  %187 = sext i32 %186 to i64
  br label %196

188:                                              ; preds = %181
  %189 = getelementptr inbounds nuw i8, ptr %183, i64 %174
  %190 = load i8, ptr %189, align 1, !tbaa !21
  %191 = icmp eq i32 %175, 3
  %192 = zext i8 %190 to i64
  %193 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %192
  %194 = ptrtoint ptr %193 to i64
  %195 = select i1 %191, i64 %192, i64 %194
  br label %196

196:                                              ; preds = %177, %184, %188
  %197 = phi i64 [ %180, %177 ], [ %187, %184 ], [ %195, %188 ]
  %198 = load i32, ptr %166, align 8, !tbaa !108
  %199 = icmp ult i32 %198, 2
  br i1 %199, label %200, label %204

200:                                              ; preds = %196
  %201 = load ptr, ptr %156, align 8, !tbaa !110
  %202 = getelementptr inbounds nuw i64, ptr %201, i64 %174
  %203 = load i64, ptr %202, align 8, !tbaa !22
  br label %219

204:                                              ; preds = %196
  %205 = icmp eq i32 %198, 2
  %206 = load ptr, ptr %156, align 8, !tbaa !110
  br i1 %205, label %207, label %211

207:                                              ; preds = %204
  %208 = getelementptr inbounds nuw i32, ptr %206, i64 %174
  %209 = load i32, ptr %208, align 4, !tbaa !10
  %210 = sext i32 %209 to i64
  br label %219

211:                                              ; preds = %204
  %212 = getelementptr inbounds nuw i8, ptr %206, i64 %174
  %213 = load i8, ptr %212, align 1, !tbaa !21
  %214 = icmp eq i32 %198, 3
  %215 = zext i8 %213 to i64
  %216 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %215
  %217 = ptrtoint ptr %216 to i64
  %218 = select i1 %214, i64 %215, i64 %217
  br label %219

219:                                              ; preds = %200, %207, %211
  %220 = phi i64 [ %203, %200 ], [ %210, %207 ], [ %218, %211 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !223
  %221 = call fastcc zeroext i1 @same(i64 noundef %197, i64 noundef %220, ptr noundef nonnull %167, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #39
  br i1 %221, label %168, label %382

222:                                              ; preds = %100
  %223 = inttoptr i64 %77 to ptr
  %224 = inttoptr i64 %76 to ptr
  %225 = getelementptr inbounds nuw i8, ptr %223, i64 16
  %226 = load i32, ptr %225, align 8, !tbaa !186
  %227 = getelementptr inbounds nuw i8, ptr %224, i64 16
  %228 = load i32, ptr %227, align 8, !tbaa !186
  %229 = icmp eq i32 %226, %228
  br i1 %229, label %230, label %382

230:                                              ; preds = %222
  %231 = getelementptr inbounds nuw i8, ptr %223, i64 20
  %232 = load i32, ptr %231, align 4, !tbaa !184
  %233 = icmp eq i32 %232, 0
  br i1 %233, label %382, label %234

234:                                              ; preds = %230
  %235 = zext i32 %232 to i64
  %236 = getelementptr inbounds nuw i8, ptr %223, i64 8
  %237 = getelementptr inbounds nuw i8, ptr %224, i64 20
  %238 = getelementptr inbounds nuw i8, ptr %224, i64 8
  %239 = getelementptr inbounds nuw i8, ptr %223, i64 28
  %240 = getelementptr inbounds nuw i8, ptr %224, i64 28
  %241 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %242

242:                                              ; preds = %234, %376
  %243 = phi i64 [ %235, %234 ], [ %379, %376 ]
  %244 = phi i64 [ 0, %234 ], [ %377, %376 ]
  %245 = load ptr, ptr %236, align 8, !tbaa !188
  br label %246

246:                                              ; preds = %251, %242
  %247 = phi i64 [ %244, %242 ], [ %252, %251 ]
  %248 = getelementptr inbounds i32, ptr %245, i64 %247
  %249 = load i32, ptr %248, align 4, !tbaa !10
  %250 = icmp eq i32 %249, 0
  br i1 %250, label %251, label %254

251:                                              ; preds = %246
  %252 = add i64 %247, 1
  %253 = icmp eq i64 %252, %243
  br i1 %253, label %382, label %246, !llvm.loop !199

254:                                              ; preds = %246
  %255 = icmp slt i64 %247, 0
  br i1 %255, label %382, label %256

256:                                              ; preds = %254
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #39
  %257 = load ptr, ptr %223, align 8, !tbaa !183
  %258 = getelementptr inbounds nuw %struct.Entry, ptr %257, i64 %247
  %259 = load i64, ptr %258, align 8, !tbaa !190
  %260 = load i32, ptr %237, align 4, !tbaa !184
  %261 = zext i32 %260 to i64
  %262 = icmp samesign ult i64 %247, %261
  br i1 %262, label %266, label %263

263:                                              ; preds = %256
  %264 = load i8, ptr %239, align 4, !tbaa !175, !range !43
  %265 = load i8, ptr %240, align 4, !tbaa !175, !range !43
  br label %311

266:                                              ; preds = %256
  %267 = load ptr, ptr %238, align 8, !tbaa !188
  %268 = getelementptr inbounds nuw i32, ptr %267, i64 %247
  %269 = load i32, ptr %268, align 4, !tbaa !10
  %270 = icmp eq i32 %269, %249
  %271 = load i8, ptr %239, align 4, !tbaa !175, !range !43
  %272 = load i8, ptr %240, align 4, !tbaa !175, !range !43
  %273 = icmp eq i8 %271, %272
  %274 = select i1 %270, i1 %273, i1 false
  br i1 %274, label %275, label %311

275:                                              ; preds = %266
  %276 = load ptr, ptr %224, align 8, !tbaa !183
  %277 = getelementptr inbounds nuw %struct.Entry, ptr %276, i64 %247
  %278 = load i64, ptr %277, align 8, !tbaa !190
  %279 = icmp eq i64 %278, %259
  br i1 %279, label %345, label %280

280:                                              ; preds = %275
  %281 = trunc nuw i8 %271 to i1
  br i1 %281, label %282, label %339

282:                                              ; preds = %280
  %283 = inttoptr i64 %278 to ptr
  %284 = inttoptr i64 %259 to ptr
  %285 = load i8, ptr %283, align 1, !tbaa !21
  %286 = zext i8 %285 to i32
  %287 = load i8, ptr %284, align 1, !tbaa !21
  %288 = zext i8 %287 to i32
  %289 = sub nsw i32 %286, %288
  %290 = icmp ne i32 %289, 0
  %291 = icmp eq i8 %287, 0
  %292 = or i1 %291, %290
  br i1 %292, label %308, label %293

293:                                              ; preds = %282
  %294 = getelementptr inbounds nuw i8, ptr %283, i64 1
  %295 = load i8, ptr %294, align 1, !tbaa !21
  %296 = zext i8 %295 to i32
  %297 = getelementptr inbounds nuw i8, ptr %284, i64 1
  %298 = load i8, ptr %297, align 1, !tbaa !21
  %299 = zext i8 %298 to i32
  %300 = sub nsw i32 %296, %299
  %301 = icmp ne i32 %300, 0
  %302 = icmp eq i8 %298, 0
  %303 = or i1 %302, %301
  br i1 %303, label %308, label %304

304:                                              ; preds = %293
  %305 = getelementptr inbounds nuw i8, ptr %283, i64 2
  %306 = getelementptr inbounds nuw i8, ptr %284, i64 2
  %307 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %305, ptr noundef nonnull readonly %306)
  br label %308

308:                                              ; preds = %282, %293, %304
  %309 = phi i32 [ %300, %293 ], [ %289, %282 ], [ %307, %304 ]
  %310 = icmp eq i32 %309, 0
  br i1 %310, label %345, label %339

311:                                              ; preds = %263, %266
  %312 = phi i8 [ %265, %263 ], [ %272, %266 ]
  %313 = phi i8 [ %264, %263 ], [ %271, %266 ]
  %314 = icmp eq i8 %313, %312
  br i1 %314, label %339, label %315

315:                                              ; preds = %311
  %316 = trunc nuw i8 %312 to i1
  br i1 %316, label %317, label %331

317:                                              ; preds = %315
  %318 = inttoptr i64 %259 to ptr
  %319 = load i8, ptr %318, align 1, !tbaa !21
  %320 = icmp eq i8 %319, 0
  br i1 %320, label %333, label %321

321:                                              ; preds = %317, %321
  %322 = phi i8 [ %329, %321 ], [ %319, %317 ]
  %323 = phi ptr [ %328, %321 ], [ %318, %317 ]
  %324 = phi i64 [ %327, %321 ], [ -3750763034362895579, %317 ]
  %325 = zext i8 %322 to i64
  %326 = xor i64 %324, %325
  %327 = mul i64 %326, 1099511628211
  %328 = getelementptr inbounds nuw i8, ptr %323, i64 1
  %329 = load i8, ptr %328, align 1, !tbaa !21
  %330 = icmp eq i8 %329, 0
  br i1 %330, label %333, label %321, !llvm.loop !182

331:                                              ; preds = %315
  %332 = xor i64 %259, -3750763034362895579
  br label %333

333:                                              ; preds = %321, %317, %331
  %334 = phi i64 [ %332, %331 ], [ -3750763034362895579, %317 ], [ %327, %321 ]
  %335 = mul i64 %334, -7046029254386353131
  %336 = lshr i64 %335, 32
  %337 = trunc nuw i64 %336 to i32
  %338 = or i32 %337, 1
  br label %339

339:                                              ; preds = %308, %280, %311, %333
  %340 = phi i32 [ %338, %333 ], [ %249, %311 ], [ %249, %280 ], [ %249, %308 ]
  %341 = call fastcc i64 @find_entry(ptr noundef nonnull %224, i64 noundef %259, i32 noundef %340, ptr noundef %8)
  %342 = icmp slt i64 %341, 0
  br i1 %342, label %381, label %343

343:                                              ; preds = %339
  %344 = load ptr, ptr %224, align 8, !tbaa !183
  br label %345

345:                                              ; preds = %343, %275, %308
  %346 = phi ptr [ %344, %343 ], [ %276, %308 ], [ %276, %275 ]
  %347 = phi i64 [ %341, %343 ], [ %247, %308 ], [ %247, %275 ]
  %348 = getelementptr inbounds nuw i8, ptr %258, i64 8
  %349 = load i64, ptr %348, align 8, !tbaa !196
  %350 = getelementptr inbounds nuw %struct.Entry, ptr %346, i64 %347
  %351 = getelementptr inbounds nuw i8, ptr %350, i64 8
  %352 = load i64, ptr %351, align 8, !tbaa !196
  %353 = load i8, ptr %241, align 1, !tbaa !21
  br label %354

354:                                              ; preds = %372, %345
  %355 = phi i8 [ %353, %345 ], [ %367, %372 ]
  %356 = phi ptr [ %241, %345 ], [ %366, %372 ]
  %357 = phi i32 [ 0, %345 ], [ %365, %372 ]
  switch i8 %355, label %360 [
    i8 91, label %358
    i8 123, label %358
  ]

358:                                              ; preds = %354, %354
  %359 = add nsw i32 %357, 1
  br label %360

360:                                              ; preds = %358, %354
  %361 = phi i32 [ %359, %358 ], [ %357, %354 ]
  switch i8 %355, label %364 [
    i8 93, label %362
    i8 125, label %362
  ]

362:                                              ; preds = %360, %360
  %363 = add nsw i32 %361, -1
  br label %364

364:                                              ; preds = %362, %360
  %365 = phi i32 [ %363, %362 ], [ %361, %360 ]
  %366 = getelementptr inbounds nuw i8, ptr %356, i64 1
  %367 = load i8, ptr %366, align 1, !tbaa !21
  %368 = icmp eq i8 %367, 0
  br i1 %368, label %373, label %369

369:                                              ; preds = %364
  %370 = icmp eq i32 %365, 0
  br i1 %370, label %371, label %372

371:                                              ; preds = %369
  switch i8 %367, label %372 [
    i8 58, label %373
    i8 93, label %373
    i8 125, label %373
  ]

372:                                              ; preds = %371, %369
  br label %354

373:                                              ; preds = %364, %371, %371, %371
  %374 = getelementptr inbounds nuw i8, ptr %356, i64 3
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !223
  %375 = call fastcc zeroext i1 @same(i64 noundef %349, i64 noundef %352, ptr noundef nonnull %374, ptr dead_on_return noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #39
  br i1 %375, label %376, label %381

376:                                              ; preds = %373
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #39
  %377 = add nuw nsw i64 %247, 1
  %378 = load i32, ptr %231, align 4, !tbaa !184
  %379 = zext i32 %378 to i64
  %380 = icmp slt i64 %377, %379
  br i1 %380, label %242, label %382

381:                                              ; preds = %339, %373
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #39
  br label %382, !llvm.loop !228

382:                                              ; preds = %219, %168, %254, %376, %251, %162, %230, %381, %222, %154, %86, %11, %39, %152, %81, %46, %42
  %383 = phi i1 [ %82, %81 ], [ %45, %42 ], [ %47, %46 ], [ %41, %39 ], [ %153, %152 ], [ true, %86 ], [ false, %222 ], [ true, %11 ], [ true, %230 ], [ false, %154 ], [ true, %162 ], [ false, %381 ], [ true, %254 ], [ true, %251 ], [ true, %376 ], [ %221, %168 ], [ %221, %219 ]
  ret i1 %383
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 4294967295) i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #39
  store ptr %5, ptr @model_shapes, align 8, !tbaa !19
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i32, ptr %6, align 8, !tbaa !112
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %43, label %9

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %12

12:                                               ; preds = %9, %38
  %13 = phi i64 [ 0, %9 ], [ %39, %38 ]
  %14 = load i32, ptr %10, align 8, !tbaa !108
  %15 = icmp ult i32 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !110
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !22
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i32 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %21, label %23, label %27

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i32, ptr %22, i64 %13
  %25 = load i32, ptr %24, align 4, !tbaa !10
  %26 = sext i32 %25 to i64
  br label %35

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 %13
  %29 = load i8, ptr %28, align 1, !tbaa !21
  %30 = icmp eq i32 %14, 3
  %31 = zext i8 %29 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %30, i64 %31, i64 %33
  br label %35

35:                                               ; preds = %16, %23, %27
  %36 = phi i64 [ %19, %16 ], [ %26, %23 ], [ %34, %27 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %11, align 4, !tbaa !10
  %37 = call fastcc zeroext i1 @same(i64 noundef %36, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br i1 %37, label %43, label %38

38:                                               ; preds = %35
  %39 = add nuw nsw i64 %13, 1
  %40 = load i32, ptr %6, align 8, !tbaa !112
  %41 = zext i32 %40 to i64
  %42 = icmp samesign ult i64 %39, %41
  br i1 %42, label %12, label %43, !llvm.loop !229

43:                                               ; preds = %35, %38, %3
  %44 = phi i64 [ -1, %3 ], [ -1, %38 ], [ %13, %35 ]
  ret i64 %44
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !112
  %5 = zext i32 %4 to i64
  %6 = shl nuw nsw i64 %5, 3
  %7 = add i32 %4, -1
  %8 = icmp ult i32 %7, 8
  br i1 %8, label %9, label %14

9:                                                ; preds = %2
  %10 = add nuw nsw i64 %6, 24
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext true)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store i32 1, ptr %12, align 8, !tbaa !108
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store ptr %13, ptr %11, align 8, !tbaa !110
  br label %20

14:                                               ; preds = %2
  %15 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16
  store i32 1, ptr %16, align 8, !tbaa !108
  %17 = icmp eq i32 %4, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %14
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext true)
  store ptr %19, ptr %15, align 8, !tbaa !110
  br label %20

20:                                               ; preds = %9, %14, %18
  %21 = phi ptr [ %15, %14 ], [ %15, %18 ], [ %11, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 12
  store i32 %4, ptr %22, align 4, !tbaa !111
  %23 = load i32, ptr %3, align 8, !tbaa !112
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %27, label %25

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %28

27:                                               ; preds = %51, %20
  ret ptr %21

28:                                               ; preds = %25, %51
  %29 = phi i64 [ 0, %25 ], [ %53, %51 ]
  %30 = load i32, ptr %26, align 8, !tbaa !108
  %31 = icmp ult i32 %30, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %28
  %33 = load ptr, ptr %0, align 8, !tbaa !110
  %34 = getelementptr inbounds nuw i64, ptr %33, i64 %29
  %35 = load i64, ptr %34, align 8, !tbaa !22
  br label %51

36:                                               ; preds = %28
  %37 = icmp eq i32 %30, 2
  %38 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %37, label %39, label %43

39:                                               ; preds = %36
  %40 = getelementptr inbounds nuw i32, ptr %38, i64 %29
  %41 = load i32, ptr %40, align 4, !tbaa !10
  %42 = sext i32 %41 to i64
  br label %51

43:                                               ; preds = %36
  %44 = getelementptr inbounds nuw i8, ptr %38, i64 %29
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = icmp eq i32 %30, 3
  %47 = zext i8 %45 to i64
  %48 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %47
  %49 = ptrtoint ptr %48 to i64
  %50 = select i1 %46, i64 %47, i64 %49
  br label %51

51:                                               ; preds = %32, %39, %43
  %52 = phi i64 [ %35, %32 ], [ %42, %39 ], [ %50, %43 ]
  tail call fastcc void @show(ptr noundef %21, i64 noundef %52, ptr noundef %1)
  %53 = add nuw nsw i64 %29, 1
  %54 = load i32, ptr %3, align 8, !tbaa !112
  %55 = zext i32 %54 to i64
  %56 = icmp samesign ult i64 %53, %55
  br i1 %56, label %28, label %27, !llvm.loop !230
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %3 = tail call i32 @fputs(ptr noundef %0, ptr noundef %2)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  %4 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %6

6:                                                ; preds = %6, %1
  %7 = phi i64 [ 0, %1 ], [ %12, %6 ]
  %8 = phi i64 [ %4, %1 ], [ %14, %6 ]
  %9 = urem i64 %8, 10
  %10 = trunc nuw nsw i64 %9 to i8
  %11 = or disjoint i8 %10, 48
  %12 = add i64 %7, 1
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 %7
  store i8 %11, ptr %13, align 1, !tbaa !21
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !48

16:                                               ; preds = %6
  %17 = icmp slt i64 %0, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %16
  store i8 45, ptr %3, align 16, !tbaa !21
  br label %19

19:                                               ; preds = %18, %16
  %20 = phi ptr [ %5, %18 ], [ %3, %16 ]
  %21 = phi i64 [ 1, %18 ], [ 0, %16 ]
  %22 = icmp eq i64 %12, 0
  br i1 %22, label %57, label %23

23:                                               ; preds = %19
  %24 = icmp ult i64 %12, 32
  br i1 %24, label %45, label %25

25:                                               ; preds = %23
  %26 = and i64 %12, -32
  %27 = or disjoint i64 %21, %26
  %28 = and i64 %12, 31
  br label %29

29:                                               ; preds = %29, %25
  %30 = phi i64 [ 0, %25 ], [ %41, %29 ]
  %31 = sub i64 %7, %30
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 %31
  %33 = getelementptr inbounds i8, ptr %32, i64 -15
  %34 = getelementptr inbounds i8, ptr %32, i64 -31
  %35 = load <16 x i8>, ptr %33, align 1, !tbaa !21
  %36 = load <16 x i8>, ptr %34, align 1, !tbaa !21
  %37 = shufflevector <16 x i8> %35, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %38 = shufflevector <16 x i8> %36, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 %30
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  store <16 x i8> %37, ptr %39, align 1, !tbaa !21
  store <16 x i8> %38, ptr %40, align 1, !tbaa !21
  %41 = add nuw i64 %30, 32
  %42 = icmp eq i64 %41, %26
  br i1 %42, label %43, label %29, !llvm.loop !231

43:                                               ; preds = %29
  %44 = icmp eq i64 %12, %26
  br i1 %44, label %57, label %45

45:                                               ; preds = %23, %43
  %46 = phi i64 [ %21, %23 ], [ %27, %43 ]
  %47 = phi i64 [ %12, %23 ], [ %28, %43 ]
  br label %48

48:                                               ; preds = %45, %48
  %49 = phi i64 [ %54, %48 ], [ %46, %45 ]
  %50 = phi i64 [ %51, %48 ], [ %47, %45 ]
  %51 = add i64 %50, -1
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !21
  %54 = add i64 %49, 1
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 %49
  store i8 %53, ptr %55, align 1, !tbaa !21
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %57, label %48, !llvm.loop !232

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  store i8 0, ptr %59, align 1, !tbaa !21
  %60 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %61 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %60)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_format(ptr noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef %0, double noundef %1)
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %9 = tail call i32 @fputs(ptr noundef %6, ptr noundef %8)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #30 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.28, i32 noundef 0) #52
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #53
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #31 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #52
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8)
  %10 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #54
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #55
  %5 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %6 = tail call i32 @fputs(ptr noundef %0, ptr noundef %5)
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = icmp eq ptr %4, null
  br i1 %9, label %27, label %10

10:                                               ; preds = %2, %22
  %11 = phi i64 [ %23, %22 ], [ 64, %2 ]
  %12 = phi ptr [ %24, %22 ], [ %4, %2 ]
  %13 = phi i64 [ %16, %22 ], [ 0, %2 ]
  %14 = tail call i32 @getchar()
  switch i32 %14, label %15 [
    i32 -1, label %28
    i32 10, label %28
  ]

15:                                               ; preds = %10
  %16 = add i64 %13, 1
  %17 = icmp eq i64 %16, %11
  br i1 %17, label %18, label %22

18:                                               ; preds = %15
  %19 = shl i64 %11, 1
  %20 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef %19) #56
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %18, %15
  %23 = phi i64 [ %19, %18 ], [ %11, %15 ]
  %24 = phi ptr [ %20, %18 ], [ %12, %15 ]
  %25 = trunc i32 %14 to i8
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 %13
  store i8 %25, ptr %26, align 1, !tbaa !21
  br label %10, !llvm.loop !233

27:                                               ; preds = %18, %2
  tail call fastcc void @out_of_memory() #52
  unreachable

28:                                               ; preds = %10, %10
  %29 = icmp eq i32 %14, -1
  %30 = icmp eq i64 %13, 0
  %31 = and i1 %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @rt_fail(ptr noundef nonnull @.str.29, i32 noundef %1) #52
  unreachable

33:                                               ; preds = %28
  br i1 %30, label %34, label %36

34:                                               ; preds = %33
  %35 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %84

36:                                               ; preds = %33
  %37 = getelementptr i8, ptr %12, i64 %13
  %38 = getelementptr i8, ptr %37, i64 -1
  %39 = load i8, ptr %38, align 1, !tbaa !21
  %40 = icmp eq i8 %39, 13
  %41 = sext i1 %40 to i64
  %42 = add i64 %13, %41
  %43 = add i64 %42, 1
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef zeroext false)
  %45 = icmp ugt i64 %42, 32
  br i1 %45, label %46, label %47

46:                                               ; preds = %36
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull readonly align 1 %12, i64 %42, i1 false)
  br label %84

47:                                               ; preds = %36
  %48 = icmp samesign ugt i64 %42, 15
  br i1 %48, label %49, label %54

49:                                               ; preds = %47
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %50 = getelementptr inbounds nuw i8, ptr %12, i64 %42
  %51 = getelementptr inbounds i8, ptr %50, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %51, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %44, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  %52 = getelementptr inbounds nuw i8, ptr %44, i64 %42
  %53 = getelementptr inbounds i8, ptr %52, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %53, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %84

54:                                               ; preds = %47
  %55 = icmp samesign ugt i64 %42, 7
  br i1 %55, label %56, label %63

56:                                               ; preds = %54
  %57 = load i64, ptr %12, align 1
  %58 = getelementptr inbounds nuw i8, ptr %12, i64 %42
  %59 = getelementptr inbounds i8, ptr %58, i64 -8
  %60 = load i64, ptr %59, align 1
  store i64 %57, ptr %44, align 1
  %61 = getelementptr inbounds nuw i8, ptr %44, i64 %42
  %62 = getelementptr inbounds i8, ptr %61, i64 -8
  store i64 %60, ptr %62, align 1
  br label %84

63:                                               ; preds = %54
  %64 = icmp samesign ugt i64 %42, 3
  br i1 %64, label %65, label %72

65:                                               ; preds = %63
  %66 = load i32, ptr %12, align 1
  %67 = getelementptr inbounds nuw i8, ptr %12, i64 %42
  %68 = getelementptr inbounds i8, ptr %67, i64 -4
  %69 = load i32, ptr %68, align 1
  store i32 %66, ptr %44, align 1
  %70 = getelementptr inbounds nuw i8, ptr %44, i64 %42
  %71 = getelementptr inbounds i8, ptr %70, i64 -4
  store i32 %69, ptr %71, align 1
  br label %84

72:                                               ; preds = %63
  %73 = icmp eq i64 %42, 0
  br i1 %73, label %84, label %74

74:                                               ; preds = %72
  %75 = lshr i64 %42, 1
  %76 = getelementptr inbounds nuw i8, ptr %12, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !21
  %78 = add nsw i64 %42, -1
  %79 = getelementptr inbounds nuw i8, ptr %12, i64 %78
  %80 = load i8, ptr %79, align 1, !tbaa !21
  %81 = load i8, ptr %12, align 1, !tbaa !21
  store i8 %81, ptr %44, align 1, !tbaa !21
  %82 = getelementptr inbounds nuw i8, ptr %44, i64 %75
  store i8 %77, ptr %82, align 1, !tbaa !21
  %83 = getelementptr inbounds nuw i8, ptr %44, i64 %78
  store i8 %80, ptr %83, align 1, !tbaa !21
  br label %84

84:                                               ; preds = %34, %46, %49, %56, %65, %72, %74
  %85 = phi ptr [ %44, %46 ], [ %44, %49 ], [ %44, %56 ], [ %44, %65 ], [ %44, %72 ], [ %44, %74 ], [ %35, %34 ]
  %86 = phi i64 [ %42, %46 ], [ %42, %49 ], [ %42, %56 ], [ %42, %65 ], [ 0, %72 ], [ %42, %74 ], [ 0, %34 ]
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 %86
  store i8 0, ptr %87, align 1, !tbaa !21
  tail call void @free(ptr noundef nonnull %12)
  ret ptr %85
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #32

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #33

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %6 = tail call ptr @_errno() #39
  store i32 0, ptr %6, align 4, !tbaa !10
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !19
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @_errno() #39
  %12 = load i32, ptr %11, align 4, !tbaa !10
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.14) #39
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.30)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.31)
  %3 = icmp ne ptr %2, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @fclose(ptr noundef nonnull %2)
  br label %6

6:                                                ; preds = %4, %1
  %7 = zext i1 %3 to i64
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @open_file(ptr noundef %0, ptr noundef %1) unnamed_addr #6 {
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #39
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #39
  %13 = tail call ptr @_wfopen(ptr noundef %6, ptr noundef %11) #39
  ret ptr %13
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.31)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #52
  unreachable

8:                                                ; preds = %2
  %9 = tail call i32 @fseek(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 2)
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %40

11:                                               ; preds = %8
  %12 = tail call i32 @ftell(ptr noundef nonnull %4)
  %13 = icmp sgt i32 %12, 0
  br i1 %13, label %14, label %40

14:                                               ; preds = %11
  tail call void @rewind(ptr noundef nonnull %4)
  %15 = zext nneg i32 %12 to i64
  %16 = add nuw nsw i64 %15, 1
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext false)
  %18 = tail call i64 @fread(ptr noundef %17, i64 noundef 1, i64 noundef %15, ptr noundef nonnull %4)
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 %18
  store i8 0, ptr %19, align 1, !tbaa !21
  %20 = icmp eq i64 %18, %15
  br i1 %20, label %21, label %40

21:                                               ; preds = %14
  %22 = tail call i32 @fgetc(ptr noundef nonnull %4)
  %23 = icmp eq i32 %22, -1
  br i1 %23, label %24, label %40

24:                                               ; preds = %21
  %25 = tail call i32 @fclose(ptr noundef nonnull %4)
  %26 = icmp samesign ugt i32 %12, 2
  br i1 %26, label %27, label %34

27:                                               ; preds = %24
  %28 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %17, ptr noundef nonnull dereferenceable(3) @.str.33, i64 noundef 3)
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %30, label %34

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr %17, i64 3
  %32 = add nsw i64 %15, -3
  %33 = add nsw i64 %15, -2
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %17, ptr nonnull align 1 %31, i64 %33, i1 false)
  br label %34

34:                                               ; preds = %30, %27, %24
  %35 = phi i64 [ %32, %30 ], [ %15, %27 ], [ %15, %24 ]
  %36 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %17) #39
  %37 = icmp eq i64 %36, %35
  br i1 %37, label %117, label %38

38:                                               ; preds = %34
  %39 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.34)
  tail call void @rt_fail(ptr noundef %39, i32 noundef %1) #52
  unreachable

40:                                               ; preds = %8, %21, %14, %11
  tail call void @rewind(ptr noundef nonnull %4)
  %41 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #55
  %42 = icmp eq ptr %41, null
  br i1 %42, label %61, label %43

43:                                               ; preds = %40, %57
  %44 = phi i64 [ %59, %57 ], [ 4096, %40 ]
  %45 = phi ptr [ %58, %57 ], [ %41, %40 ]
  %46 = phi i64 [ %52, %57 ], [ 0, %40 ]
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 %46
  %48 = sub i64 %44, %46
  %49 = tail call i64 @fread(ptr noundef nonnull %47, i64 noundef 1, i64 noundef %48, ptr noundef nonnull %4)
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %62, label %51

51:                                               ; preds = %43
  %52 = add i64 %49, %46
  %53 = icmp eq i64 %52, %44
  br i1 %53, label %54, label %57

54:                                               ; preds = %51
  %55 = shl i64 %44, 1
  %56 = tail call ptr @realloc(ptr noundef nonnull %45, i64 noundef %55) #56
  br label %57

57:                                               ; preds = %54, %51
  %58 = phi ptr [ %56, %54 ], [ %45, %51 ]
  %59 = phi i64 [ %55, %54 ], [ %44, %51 ]
  %60 = icmp eq ptr %58, null
  br i1 %60, label %61, label %43, !llvm.loop !234

61:                                               ; preds = %57, %40
  tail call fastcc void @out_of_memory() #52
  unreachable

62:                                               ; preds = %43
  %63 = tail call i32 @fclose(ptr noundef nonnull %4)
  %64 = icmp ugt i64 %46, 2
  br i1 %64, label %65, label %69

65:                                               ; preds = %62
  %66 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %45, ptr noundef nonnull dereferenceable(3) @.str.33, i64 noundef 3)
  %67 = icmp eq i32 %66, 0
  %68 = select i1 %67, i64 3, i64 0
  br label %69

69:                                               ; preds = %65, %62
  %70 = phi i64 [ 0, %62 ], [ %68, %65 ]
  %71 = getelementptr inbounds nuw i8, ptr %45, i64 %70
  %72 = sub i64 %46, %70
  %73 = add i64 %72, 1
  %74 = tail call fastcc ptr @rt_alloc(i64 noundef %73, i1 noundef zeroext false)
  %75 = icmp ugt i64 %72, 32
  br i1 %75, label %76, label %77

76:                                               ; preds = %69
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %74, ptr nonnull readonly align 1 %71, i64 %72, i1 false)
  br label %111

77:                                               ; preds = %69
  %78 = icmp samesign ugt i64 %72, 15
  br i1 %78, label %79, label %83

79:                                               ; preds = %77
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %80 = getelementptr inbounds i8, ptr %47, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %80, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %74, ptr noundef nonnull readonly align 1 dereferenceable(16) %71, i64 16, i1 false)
  %81 = getelementptr inbounds nuw i8, ptr %74, i64 %72
  %82 = getelementptr inbounds i8, ptr %81, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %82, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %111

83:                                               ; preds = %77
  %84 = icmp samesign ugt i64 %72, 7
  br i1 %84, label %85, label %91

85:                                               ; preds = %83
  %86 = load i64, ptr %71, align 1
  %87 = getelementptr inbounds i8, ptr %47, i64 -8
  %88 = load i64, ptr %87, align 1
  store i64 %86, ptr %74, align 1
  %89 = getelementptr inbounds nuw i8, ptr %74, i64 %72
  %90 = getelementptr inbounds i8, ptr %89, i64 -8
  store i64 %88, ptr %90, align 1
  br label %111

91:                                               ; preds = %83
  %92 = icmp samesign ugt i64 %72, 3
  br i1 %92, label %93, label %99

93:                                               ; preds = %91
  %94 = load i32, ptr %71, align 1
  %95 = getelementptr inbounds i8, ptr %47, i64 -4
  %96 = load i32, ptr %95, align 1
  store i32 %94, ptr %74, align 1
  %97 = getelementptr inbounds nuw i8, ptr %74, i64 %72
  %98 = getelementptr inbounds i8, ptr %97, i64 -4
  store i32 %96, ptr %98, align 1
  br label %111

99:                                               ; preds = %91
  %100 = icmp eq i64 %46, %70
  br i1 %100, label %111, label %101

101:                                              ; preds = %99
  %102 = lshr i64 %72, 1
  %103 = getelementptr inbounds nuw i8, ptr %71, i64 %102
  %104 = load i8, ptr %103, align 1, !tbaa !21
  %105 = add nsw i64 %72, -1
  %106 = getelementptr inbounds nuw i8, ptr %71, i64 %105
  %107 = load i8, ptr %106, align 1, !tbaa !21
  %108 = load i8, ptr %71, align 1, !tbaa !21
  store i8 %108, ptr %74, align 1, !tbaa !21
  %109 = getelementptr inbounds nuw i8, ptr %74, i64 %102
  store i8 %104, ptr %109, align 1, !tbaa !21
  %110 = getelementptr inbounds nuw i8, ptr %74, i64 %105
  store i8 %107, ptr %110, align 1, !tbaa !21
  br label %111

111:                                              ; preds = %76, %79, %85, %93, %99, %101
  %112 = getelementptr inbounds nuw i8, ptr %74, i64 %72
  store i8 0, ptr %112, align 1, !tbaa !21
  tail call void @free(ptr noundef nonnull %45)
  %113 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %74) #39
  %114 = icmp eq i64 %113, %72
  br i1 %114, label %117, label %115

115:                                              ; preds = %111
  %116 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.34)
  tail call void @rt_fail(ptr noundef %116, i32 noundef %1) #52
  unreachable

117:                                              ; preds = %34, %111
  %118 = phi ptr [ %74, %111 ], [ %17, %34 ]
  ret ptr %118
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fseek(ptr noundef captures(none), i32 noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @ftell(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare dso_local void @rewind(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fgetc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_or(ptr noundef %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.31)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %9, label %6

6:                                                ; preds = %3
  %7 = tail call i32 @fclose(ptr noundef nonnull %4)
  %8 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %9

9:                                                ; preds = %3, %6
  %10 = phi ptr [ %8, %6 ], [ %1, %3 ]
  ret ptr %10
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !19
  %5 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i32 1, ptr %6, align 8, !tbaa !108
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 12
  store i32 0, ptr %7, align 4, !tbaa !111
  %8 = load i8, ptr %4, align 1, !tbaa !21
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %162, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  br label %12

12:                                               ; preds = %10, %158
  %13 = phi ptr [ null, %10 ], [ %159, %158 ]
  %14 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i32 1, ptr %15, align 8, !tbaa !108
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 12
  store i32 0, ptr %16, align 4, !tbaa !111
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %19 = load i32, ptr %18, align 8, !tbaa !112
  %20 = load i32, ptr %16, align 4, !tbaa !111
  %21 = icmp eq i32 %19, %20
  br i1 %21, label %22, label %25

22:                                               ; preds = %12, %44
  %23 = phi ptr [ %40, %44 ], [ %17, %12 ]
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %24 = load i32, ptr %18, align 8, !tbaa !112
  br label %25

25:                                               ; preds = %12, %22
  %26 = phi i32 [ %24, %22 ], [ %19, %12 ]
  %27 = phi ptr [ %23, %22 ], [ %17, %12 ]
  br label %28

28:                                               ; preds = %25, %38
  %29 = phi i32 [ %41, %38 ], [ %26, %25 ]
  %30 = phi ptr [ %40, %38 ], [ %27, %25 ]
  %31 = ptrtoint ptr %30 to i64
  %32 = load ptr, ptr %14, align 8, !tbaa !110
  %33 = add i32 %29, 1
  store i32 %33, ptr %18, align 8, !tbaa !112
  %34 = zext i32 %29 to i64
  %35 = getelementptr inbounds nuw i64, ptr %32, i64 %34
  store i64 %31, ptr %35, align 8, !tbaa !22
  %36 = load ptr, ptr %3, align 8, !tbaa !19
  %37 = load i8, ptr %36, align 1, !tbaa !21
  switch i8 %37, label %45 [
    i8 44, label %38
    i8 0, label %47
  ]

38:                                               ; preds = %28
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 1
  store ptr %39, ptr %3, align 8, !tbaa !19
  %40 = call fastcc ptr @csv_cell(ptr noundef %3)
  %41 = load i32, ptr %18, align 8, !tbaa !112
  %42 = load i32, ptr %16, align 4, !tbaa !111
  %43 = icmp eq i32 %41, %42
  br i1 %43, label %44, label %28, !llvm.loop !235

44:                                               ; preds = %38
  br label %22, !llvm.loop !235

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %36, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !19
  br label %47

47:                                               ; preds = %28, %45
  %48 = phi ptr [ %46, %45 ], [ %36, %28 ]
  %49 = icmp eq i32 %29, 0
  br i1 %49, label %50, label %72

50:                                               ; preds = %47
  %51 = load i32, ptr %15, align 8, !tbaa !108
  %52 = icmp ult i32 %51, 2
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = load i64, ptr %32, align 8, !tbaa !22
  br label %67

55:                                               ; preds = %50
  %56 = icmp eq i32 %51, 2
  br i1 %56, label %57, label %60

57:                                               ; preds = %55
  %58 = load i32, ptr %32, align 4, !tbaa !10
  %59 = sext i32 %58 to i64
  br label %67

60:                                               ; preds = %55
  %61 = load i8, ptr %32, align 1, !tbaa !21
  %62 = icmp eq i32 %51, 3
  %63 = zext i8 %61 to i64
  %64 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %63
  %65 = ptrtoint ptr %64 to i64
  %66 = select i1 %62, i64 %63, i64 %65
  br label %67

67:                                               ; preds = %53, %57, %60
  %68 = phi i64 [ %54, %53 ], [ %59, %57 ], [ %66, %60 ]
  %69 = inttoptr i64 %68 to ptr
  %70 = load i8, ptr %69, align 1, !tbaa !21
  %71 = icmp eq i8 %70, 0
  br i1 %71, label %158, label %72, !llvm.loop !236

72:                                               ; preds = %67, %47
  %73 = icmp eq ptr %13, null
  br i1 %73, label %158, label %74, !llvm.loop !236

74:                                               ; preds = %72
  %75 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %76 = load i32, ptr %75, align 8, !tbaa !112
  %77 = icmp ugt i32 %33, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  %79 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.35)
  tail call void @rt_fail(ptr noundef %79, i32 noundef %1) #52
  unreachable

80:                                               ; preds = %74
  %81 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 28
  store i8 1, ptr %82, align 4, !tbaa !175
  %83 = getelementptr inbounds nuw i8, ptr %81, i64 29
  store i8 1, ptr %83, align 1, !tbaa !179
  %84 = load i32, ptr %75, align 8, !tbaa !112
  %85 = icmp eq i32 %84, 0
  br i1 %85, label %88, label %86

86:                                               ; preds = %80
  %87 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %101

88:                                               ; preds = %151, %80
  %89 = ptrtoint ptr %81 to i64
  %90 = load i32, ptr %11, align 8, !tbaa !112
  %91 = load i32, ptr %7, align 4, !tbaa !111
  %92 = icmp eq i32 %90, %91
  br i1 %92, label %93, label %95

93:                                               ; preds = %88
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %94 = load i32, ptr %11, align 8, !tbaa !112
  br label %95

95:                                               ; preds = %88, %93
  %96 = phi i32 [ %94, %93 ], [ %90, %88 ]
  %97 = load ptr, ptr %5, align 8, !tbaa !110
  %98 = add i32 %96, 1
  store i32 %98, ptr %11, align 8, !tbaa !112
  %99 = zext i32 %96 to i64
  %100 = getelementptr inbounds nuw i64, ptr %97, i64 %99
  store i64 %89, ptr %100, align 8, !tbaa !22
  br label %158

101:                                              ; preds = %86, %151
  %102 = phi i64 [ 0, %86 ], [ %154, %151 ]
  %103 = load i32, ptr %87, align 8, !tbaa !108
  %104 = icmp ult i32 %103, 2
  br i1 %104, label %105, label %109

105:                                              ; preds = %101
  %106 = load ptr, ptr %13, align 8, !tbaa !110
  %107 = getelementptr inbounds nuw i64, ptr %106, i64 %102
  %108 = load i64, ptr %107, align 8, !tbaa !22
  br label %124

109:                                              ; preds = %101
  %110 = icmp eq i32 %103, 2
  %111 = load ptr, ptr %13, align 8, !tbaa !110
  br i1 %110, label %112, label %116

112:                                              ; preds = %109
  %113 = getelementptr inbounds nuw i32, ptr %111, i64 %102
  %114 = load i32, ptr %113, align 4, !tbaa !10
  %115 = sext i32 %114 to i64
  br label %124

116:                                              ; preds = %109
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 %102
  %118 = load i8, ptr %117, align 1, !tbaa !21
  %119 = icmp eq i32 %103, 3
  %120 = zext i8 %118 to i64
  %121 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %120
  %122 = ptrtoint ptr %121 to i64
  %123 = select i1 %119, i64 %120, i64 %122
  br label %124

124:                                              ; preds = %105, %112, %116
  %125 = phi i64 [ %108, %105 ], [ %115, %112 ], [ %123, %116 ]
  %126 = load i32, ptr %18, align 8, !tbaa !112
  %127 = zext i32 %126 to i64
  %128 = icmp samesign ult i64 %102, %127
  br i1 %128, label %129, label %151

129:                                              ; preds = %124
  %130 = load i32, ptr %15, align 8, !tbaa !108
  %131 = icmp ult i32 %130, 2
  br i1 %131, label %132, label %136

132:                                              ; preds = %129
  %133 = load ptr, ptr %14, align 8, !tbaa !110
  %134 = getelementptr inbounds nuw i64, ptr %133, i64 %102
  %135 = load i64, ptr %134, align 8, !tbaa !22
  br label %151

136:                                              ; preds = %129
  %137 = icmp eq i32 %130, 2
  %138 = load ptr, ptr %14, align 8, !tbaa !110
  br i1 %137, label %139, label %143

139:                                              ; preds = %136
  %140 = getelementptr inbounds nuw i32, ptr %138, i64 %102
  %141 = load i32, ptr %140, align 4, !tbaa !10
  %142 = sext i32 %141 to i64
  br label %151

143:                                              ; preds = %136
  %144 = getelementptr inbounds nuw i8, ptr %138, i64 %102
  %145 = load i8, ptr %144, align 1, !tbaa !21
  %146 = icmp eq i32 %130, 3
  %147 = zext i8 %145 to i64
  %148 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %147
  %149 = ptrtoint ptr %148 to i64
  %150 = select i1 %146, i64 %147, i64 %149
  br label %151

151:                                              ; preds = %143, %139, %132, %124
  %152 = phi i64 [ ptrtoint (ptr @.str.10 to i64), %124 ], [ %135, %132 ], [ %142, %139 ], [ %150, %143 ]
  %153 = tail call ptr @rt_map_place(ptr noundef %81, i64 noundef %125)
  store i64 %152, ptr %153, align 8, !tbaa !22
  %154 = add nuw nsw i64 %102, 1
  %155 = load i32, ptr %75, align 8, !tbaa !112
  %156 = zext i32 %155 to i64
  %157 = icmp samesign ult i64 %154, %156
  br i1 %157, label %101, label %88, !llvm.loop !237

158:                                              ; preds = %72, %67, %95
  %159 = phi ptr [ %13, %95 ], [ %13, %67 ], [ %14, %72 ]
  %160 = load i8, ptr %48, align 1, !tbaa !21
  %161 = icmp eq i8 %160, 0
  br i1 %161, label %162, label %12

162:                                              ; preds = %158, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = alloca [16 x i8], align 16
  %3 = load ptr, ptr %0, align 8, !tbaa !19
  %4 = load i8, ptr %3, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 34
  br i1 %5, label %68, label %6

6:                                                ; preds = %1
  %7 = tail call i64 @strcspn(ptr noundef nonnull %3, ptr noundef nonnull @.str.87)
  %8 = getelementptr i8, ptr %3, i64 %7
  store ptr %8, ptr %0, align 8, !tbaa !19
  %9 = icmp eq i64 %7, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %64

12:                                               ; preds = %6
  %13 = load i8, ptr %8, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 44
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = getelementptr i8, ptr %8, i64 -1
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 13
  %19 = sext i1 %18 to i64
  %20 = add i64 %7, %19
  br label %21

21:                                               ; preds = %15, %12
  %22 = phi i64 [ %7, %12 ], [ %20, %15 ]
  %23 = add i64 %22, 1
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef zeroext false)
  %25 = icmp ugt i64 %22, 32
  br i1 %25, label %26, label %27

26:                                               ; preds = %21
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %24, ptr nonnull readonly align 1 %3, i64 %22, i1 false)
  br label %64

27:                                               ; preds = %21
  %28 = icmp samesign ugt i64 %22, 15
  br i1 %28, label %29, label %34

29:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %31 = getelementptr inbounds i8, ptr %30, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %31, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %24, ptr noundef nonnull readonly align 1 dereferenceable(16) %3, i64 16, i1 false)
  %32 = getelementptr inbounds nuw i8, ptr %24, i64 %22
  %33 = getelementptr inbounds i8, ptr %32, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %33, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %64

34:                                               ; preds = %27
  %35 = icmp samesign ugt i64 %22, 7
  br i1 %35, label %36, label %43

36:                                               ; preds = %34
  %37 = load i64, ptr %3, align 1
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %39 = getelementptr inbounds i8, ptr %38, i64 -8
  %40 = load i64, ptr %39, align 1
  store i64 %37, ptr %24, align 1
  %41 = getelementptr inbounds nuw i8, ptr %24, i64 %22
  %42 = getelementptr inbounds i8, ptr %41, i64 -8
  store i64 %40, ptr %42, align 1
  br label %64

43:                                               ; preds = %34
  %44 = icmp samesign ugt i64 %22, 3
  br i1 %44, label %45, label %52

45:                                               ; preds = %43
  %46 = load i32, ptr %3, align 1
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %48 = getelementptr inbounds i8, ptr %47, i64 -4
  %49 = load i32, ptr %48, align 1
  store i32 %46, ptr %24, align 1
  %50 = getelementptr inbounds nuw i8, ptr %24, i64 %22
  %51 = getelementptr inbounds i8, ptr %50, i64 -4
  store i32 %49, ptr %51, align 1
  br label %64

52:                                               ; preds = %43
  %53 = icmp eq i64 %22, 0
  br i1 %53, label %64, label %54

54:                                               ; preds = %52
  %55 = lshr i64 %22, 1
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = add nsw i64 %22, -1
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !21
  %61 = load i8, ptr %3, align 1, !tbaa !21
  store i8 %61, ptr %24, align 1, !tbaa !21
  %62 = getelementptr inbounds nuw i8, ptr %24, i64 %55
  store i8 %57, ptr %62, align 1, !tbaa !21
  %63 = getelementptr inbounds nuw i8, ptr %24, i64 %58
  store i8 %60, ptr %63, align 1, !tbaa !21
  br label %64

64:                                               ; preds = %10, %26, %29, %36, %45, %52, %54
  %65 = phi ptr [ %24, %26 ], [ %24, %29 ], [ %24, %36 ], [ %24, %45 ], [ %24, %52 ], [ %24, %54 ], [ %11, %10 ]
  %66 = phi i64 [ %22, %26 ], [ %22, %29 ], [ %22, %36 ], [ %22, %45 ], [ 0, %52 ], [ %22, %54 ], [ 0, %10 ]
  %67 = getelementptr inbounds nuw i8, ptr %65, i64 %66
  store i8 0, ptr %67, align 1, !tbaa !21
  br label %98

68:                                               ; preds = %1
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %70

70:                                               ; preds = %78, %68
  %71 = phi i64 [ 1, %68 ], [ %81, %78 ]
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 %71
  %73 = load i8, ptr %72, align 1, !tbaa !21
  switch i8 %73, label %78 [
    i8 0, label %82
    i8 34, label %74
  ]

74:                                               ; preds = %70
  %75 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %76 = load i8, ptr %75, align 1, !tbaa !21
  %77 = icmp eq i8 %76, 34
  br i1 %77, label %78, label %82

78:                                               ; preds = %70, %74
  %79 = icmp eq i8 %73, 34
  %80 = select i1 %79, i64 2, i64 1
  %81 = add nuw nsw i64 %71, %80
  br label %70, !llvm.loop !238

82:                                               ; preds = %70, %74
  %83 = tail call fastcc ptr @rt_alloc(i64 noundef %71, i1 noundef zeroext false)
  %84 = icmp samesign ugt i64 %71, 1
  br i1 %84, label %85, label %94

85:                                               ; preds = %82, %85
  %86 = phi ptr [ %89, %85 ], [ %83, %82 ]
  %87 = phi ptr [ %92, %85 ], [ %69, %82 ]
  %88 = load i8, ptr %87, align 1, !tbaa !21
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 1
  store i8 %88, ptr %86, align 1, !tbaa !21
  %90 = icmp eq i8 %88, 34
  %91 = select i1 %90, i64 2, i64 1
  %92 = getelementptr inbounds nuw i8, ptr %87, i64 %91
  %93 = icmp ult ptr %92, %72
  br i1 %93, label %85, label %94, !llvm.loop !239

94:                                               ; preds = %85, %82
  %95 = phi ptr [ %83, %82 ], [ %89, %85 ]
  store i8 0, ptr %95, align 1, !tbaa !21
  %96 = tail call i64 @strcspn(ptr noundef nonnull %72, ptr noundef nonnull @.str.87)
  %97 = getelementptr inbounds nuw i8, ptr %72, i64 %96
  store ptr %97, ptr %0, align 8, !tbaa !19
  br label %98

98:                                               ; preds = %94, %64
  %99 = phi ptr [ %65, %64 ], [ %83, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.36)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #39
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #52
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_append(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.37)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #39
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #52
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.31)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i32 3, ptr %9, align 8, !tbaa !108
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef 4096, i1 noundef zeroext false)
  store ptr %10, ptr %8, align 8, !tbaa !110
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 12
  store i32 4096, ptr %11, align 4, !tbaa !111
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i32, ptr %12, align 8, !tbaa !112
  %14 = zext i32 %13 to i64
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 %14
  %16 = sub i32 4096, %13
  %17 = zext i32 %16 to i64
  %18 = tail call i64 @fread(ptr noundef %15, i64 noundef 1, i64 noundef %17, ptr noundef nonnull %3)
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %40, label %20

20:                                               ; preds = %7, %30
  %21 = phi i64 [ %38, %30 ], [ %18, %7 ]
  %22 = trunc i64 %21 to i32
  %23 = load i32, ptr %12, align 8, !tbaa !112
  %24 = add i32 %23, %22
  store i32 %24, ptr %12, align 8, !tbaa !112
  %25 = load i32, ptr %11, align 4, !tbaa !111
  %26 = icmp eq i32 %24, %25
  br i1 %26, label %27, label %30

27:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %28 = load i32, ptr %12, align 8, !tbaa !112
  %29 = load i32, ptr %11, align 4, !tbaa !111
  br label %30

30:                                               ; preds = %27, %20
  %31 = phi i32 [ %29, %27 ], [ %25, %20 ]
  %32 = phi i32 [ %28, %27 ], [ %24, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !110
  %34 = zext i32 %32 to i64
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 %34
  %36 = sub i32 %31, %32
  %37 = zext i32 %36 to i64
  %38 = tail call i64 @fread(ptr noundef %35, i64 noundef 1, i64 noundef %37, ptr noundef nonnull %3)
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %40, label %20, !llvm.loop !240

40:                                               ; preds = %30, %7
  %41 = tail call i32 @fclose(ptr noundef nonnull %3)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load i32, ptr %4, align 8, !tbaa !112
  %6 = icmp eq i32 %5, 0
  %7 = zext i32 %5 to i64
  %8 = select i1 %6, i64 1, i64 %7
  %9 = tail call ptr @malloc(i64 noundef %8) #55
  %10 = icmp eq ptr %9, null
  br i1 %10, label %19, label %11

11:                                               ; preds = %3
  br i1 %6, label %20, label %12

12:                                               ; preds = %11
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %14 = load i32, ptr %13, align 8, !tbaa !108
  %15 = icmp ult i32 %14, 2
  %16 = icmp eq i32 %14, 2
  %17 = icmp eq i32 %14, 3
  %18 = load ptr, ptr %1, align 8, !tbaa !110
  br label %24

19:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #52
  unreachable

20:                                               ; preds = %49, %11
  %21 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.36)
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %55

23:                                               ; preds = %20
  tail call void @free(ptr noundef nonnull %9)
  br label %65

24:                                               ; preds = %12, %49
  %25 = phi i64 [ 0, %12 ], [ %53, %49 ]
  br i1 %15, label %26, label %29

26:                                               ; preds = %24
  %27 = getelementptr inbounds nuw i64, ptr %18, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !22
  br label %40

29:                                               ; preds = %24
  br i1 %16, label %30, label %34

30:                                               ; preds = %29
  %31 = getelementptr inbounds nuw i32, ptr %18, i64 %25
  %32 = load i32, ptr %31, align 4, !tbaa !10
  %33 = sext i32 %32 to i64
  br label %40

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 %25
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = zext i8 %36 to i64
  %38 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %37
  %39 = ptrtoint ptr %38 to i64
  br i1 %17, label %49, label %40

40:                                               ; preds = %34, %26, %30
  %41 = phi i64 [ %28, %26 ], [ %33, %30 ], [ %39, %34 ]
  %42 = icmp ugt i64 %41, 255
  br i1 %42, label %43, label %49

43:                                               ; preds = %40
  tail call void @free(ptr noundef nonnull %9)
  %44 = tail call ptr @rt_int_text(i64 noundef %41)
  %45 = tail call ptr @rt_join(ptr noundef nonnull @.str.38, ptr noundef %44)
  %46 = tail call ptr @rt_int_text(i64 noundef %25)
  %47 = tail call ptr @rt_join(ptr noundef nonnull @.str.39, ptr noundef %46)
  %48 = tail call ptr @rt_join(ptr noundef %45, ptr noundef %47)
  tail call void @rt_fail(ptr noundef %48, i32 noundef %2) #52
  unreachable

49:                                               ; preds = %34, %40
  %50 = phi i64 [ %41, %40 ], [ %37, %34 ]
  %51 = trunc nuw i64 %50 to i8
  %52 = getelementptr inbounds nuw i8, ptr %9, i64 %25
  store i8 %51, ptr %52, align 1, !tbaa !21
  %53 = add nuw nsw i64 %25, 1
  %54 = icmp eq i64 %53, %7
  br i1 %54, label %20, label %24, !llvm.loop !241

55:                                               ; preds = %20
  %56 = load i32, ptr %4, align 8, !tbaa !112
  %57 = zext i32 %56 to i64
  %58 = tail call i64 @fwrite(ptr noundef nonnull %9, i64 noundef 1, i64 noundef %57, ptr noundef nonnull %21)
  %59 = load i32, ptr %4, align 8, !tbaa !112
  %60 = zext i32 %59 to i64
  %61 = icmp eq i64 %58, %60
  %62 = tail call i32 @fclose(ptr noundef nonnull %21)
  %63 = icmp eq i32 %62, 0
  %64 = select i1 %63, i1 %61, i1 false
  tail call void @free(ptr noundef nonnull %9)
  br i1 %64, label %67, label %65

65:                                               ; preds = %23, %55
  %66 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %66, i32 noundef %2) #52
  unreachable

67:                                               ; preds = %55
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #39
  %7 = tail call i32 @DeleteFileW(ptr noundef %5) #39
  %8 = icmp ne i32 %7, 0
  %9 = zext i1 %8 to i64
  ret i64 %9
}

declare dllimport i32 @DeleteFileW(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #39
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #39
  %13 = tail call i32 @MoveFileExW(ptr noundef %6, ptr noundef %11, i32 noundef 1) #39
  %14 = icmp ne i32 %13, 0
  %15 = zext i1 %14 to i64
  ret i64 %15
}

declare dllimport i32 @MoveFileExW(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #39
  %7 = tail call i32 @CreateDirectoryW(ptr noundef %5, ptr noundef null) #39
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %13

9:                                                ; preds = %1
  %10 = tail call i32 @GetLastError() #39
  %11 = icmp eq i32 %10, 183
  %12 = zext i1 %11 to i64
  br label %13

13:                                               ; preds = %9, %1
  %14 = phi i64 [ 1, %1 ], [ %12, %9 ]
  ret i64 %14
}

declare dllimport i32 @CreateDirectoryW(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @GetLastError() local_unnamed_addr #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_start_arguments(i32 noundef %0, ptr noundef %1) local_unnamed_addr #4 {
  store i32 %0, ptr @argument_count, align 4, !tbaa !10
  store ptr %1, ptr @argument_values, align 8, !tbaa !224
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr @stack_base, align 8, !tbaa !19
  store ptr %0, ptr @test_name, align 8, !tbaa !19
  %4 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 67108864, ptr noundef nonnull @start_test, ptr noundef %1, i32 noundef 65536, ptr noundef null) #39
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #52
  unreachable

7:                                                ; preds = %2
  %8 = tail call i32 @WaitForSingleObject(ptr noundef nonnull %4, i32 noundef -1) #39
  %9 = tail call i32 @CloseHandle(ptr noundef nonnull %4) #39
  store ptr null, ptr @test_name, align 8, !tbaa !19
  store ptr null, ptr @trying, align 8, !tbaa !14
  store ptr %3, ptr @stack_base, align 8, !tbaa !19
  ret void
}

declare dllimport ptr @CreateThread(ptr noundef, i64 noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal noundef i32 @start_test(ptr noundef readonly captures(none) %0) #30 {
  tail call fastcc void @find_stack()
  tail call void %0() #39
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %3 = tail call i64 @fwrite(ptr nonnull @.str.90, i64 8, i64 1, ptr %2)
  %4 = load ptr, ptr @test_name, align 8, !tbaa !19
  %5 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %6 = tail call i32 @fputs(ptr noundef %4, ptr noundef %5)
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %8 = tail call i32 @fputc(i32 10, ptr %7)
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %10 = tail call i32 @fflush(ptr noundef %9)
  %11 = load i64, ptr @passed, align 8, !tbaa !22
  %12 = add nsw i64 %11, 1
  store i64 %12, ptr @passed, align 8, !tbaa !22
  tail call void @ExitThread(i32 noundef 0) #53
  unreachable
}

declare dllimport i32 @WaitForSingleObject(ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @CloseHandle(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #39
  %2 = load i64, ptr @passed, align 8, !tbaa !22
  %3 = load i64, ptr @failed, align 8, !tbaa !22
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.41, i64 noundef %2, i64 noundef %3)
  %5 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = call ptr @__acrt_iob_func(i32 noundef 1) #39
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !22
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #39
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i32 @_configure_wide_argv(i32 noundef 1) #39
  %5 = tail call ptr @__p___argc() #39
  %6 = load i32, ptr %5, align 4, !tbaa !10
  %7 = tail call ptr @__p___wargv() #39
  %8 = load ptr, ptr %7, align 8, !tbaa !242
  %9 = sext i32 %6 to i64
  %10 = shl nsw i64 %9, 3
  %11 = tail call ptr @malloc(i64 noundef %10) #55
  %12 = icmp sgt i32 %6, 0
  br i1 %12, label %13, label %15

13:                                               ; preds = %3
  %14 = zext nneg i32 %6 to i64
  br label %19

15:                                               ; preds = %19, %3
  %16 = add nsw i32 %6, -1
  %17 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %18 = tail call i32 %2(i32 noundef %16, ptr noundef nonnull %17) #39
  ret i32 %18

19:                                               ; preds = %13, %19
  %20 = phi i64 [ 0, %13 ], [ %29, %19 ]
  %21 = getelementptr inbounds nuw ptr, ptr %8, i64 %20
  %22 = load ptr, ptr %21, align 8, !tbaa !244
  %23 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %22, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #39
  %24 = sext i32 %23 to i64
  %25 = tail call ptr @malloc(i64 noundef %24) #55
  %26 = getelementptr inbounds nuw ptr, ptr %11, i64 %20
  store ptr %25, ptr %26, align 8, !tbaa !19
  %27 = load ptr, ptr %21, align 8, !tbaa !244
  %28 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %27, i32 noundef -1, ptr noundef %25, i32 noundef %23, ptr noundef null, ptr noundef null) #39
  %29 = add nuw nsw i64 %20, 1
  %30 = icmp eq i64 %29, %14
  br i1 %30, label %15, label %19, !llvm.loop !246
}

declare dllimport i32 @_configure_wide_argv(i32 noundef) local_unnamed_addr #9

declare dllimport ptr @__p___argc() local_unnamed_addr #9

declare dllimport ptr @__p___wargv() local_unnamed_addr #9

declare dllimport i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = alloca [16 x i8], align 16
  %2 = load i32, ptr @argument_count, align 4, !tbaa !10
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 3
  %5 = icmp sgt i32 %2, 0
  %6 = icmp ult i64 %4, 65
  %7 = select i1 %5, i1 %6, i1 false
  br i1 %7, label %8, label %13

8:                                                ; preds = %0
  %9 = add nuw nsw i64 %4, 24
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store i32 1, ptr %11, align 8, !tbaa !108
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %12, ptr %10, align 8, !tbaa !110
  br label %19

13:                                               ; preds = %0
  %14 = tail call ptr @rt_new(i64 noundef 3, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i32 1, ptr %15, align 8, !tbaa !108
  %16 = icmp eq i32 %2, 0
  br i1 %16, label %19, label %17

17:                                               ; preds = %13
  %18 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext true)
  store ptr %18, ptr %14, align 8, !tbaa !110
  br label %19

19:                                               ; preds = %8, %13, %17
  %20 = phi ptr [ %14, %13 ], [ %14, %17 ], [ %10, %8 ]
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 12
  store i32 %2, ptr %21, align 4, !tbaa !111
  %22 = load i32, ptr @argument_count, align 4, !tbaa !10
  %23 = icmp sgt i32 %22, 0
  br i1 %23, label %24, label %26

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 8
  br label %27

26:                                               ; preds = %82, %19
  ret ptr %20

27:                                               ; preds = %24, %82
  %28 = phi i64 [ 0, %24 ], [ %88, %82 ]
  %29 = load ptr, ptr @argument_values, align 8, !tbaa !224
  %30 = getelementptr inbounds nuw ptr, ptr %29, i64 %28
  %31 = load ptr, ptr %30, align 8, !tbaa !19
  %32 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %31) #39
  %33 = add i64 %32, 1
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  %35 = icmp ugt i64 %32, 32
  br i1 %35, label %36, label %37

36:                                               ; preds = %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull readonly align 1 %31, i64 %32, i1 false)
  br label %74

37:                                               ; preds = %27
  %38 = icmp samesign ugt i64 %32, 15
  br i1 %38, label %39, label %44

39:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %40 = getelementptr inbounds nuw i8, ptr %31, i64 %32
  %41 = getelementptr inbounds i8, ptr %40, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %1, ptr noundef nonnull readonly align 1 dereferenceable(16) %41, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %34, ptr noundef nonnull readonly align 1 dereferenceable(16) %31, i64 16, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  %43 = getelementptr inbounds i8, ptr %42, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %43, ptr noundef nonnull align 16 dereferenceable(16) %1, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  br label %74

44:                                               ; preds = %37
  %45 = icmp samesign ugt i64 %32, 7
  br i1 %45, label %46, label %53

46:                                               ; preds = %44
  %47 = load i64, ptr %31, align 1
  %48 = getelementptr inbounds nuw i8, ptr %31, i64 %32
  %49 = getelementptr inbounds i8, ptr %48, i64 -8
  %50 = load i64, ptr %49, align 1
  store i64 %47, ptr %34, align 1
  %51 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  %52 = getelementptr inbounds i8, ptr %51, i64 -8
  store i64 %50, ptr %52, align 1
  br label %74

53:                                               ; preds = %44
  %54 = icmp samesign ugt i64 %32, 3
  br i1 %54, label %55, label %62

55:                                               ; preds = %53
  %56 = load i32, ptr %31, align 1
  %57 = getelementptr inbounds nuw i8, ptr %31, i64 %32
  %58 = getelementptr inbounds i8, ptr %57, i64 -4
  %59 = load i32, ptr %58, align 1
  store i32 %56, ptr %34, align 1
  %60 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  %61 = getelementptr inbounds i8, ptr %60, i64 -4
  store i32 %59, ptr %61, align 1
  br label %74

62:                                               ; preds = %53
  %63 = icmp eq i64 %32, 0
  br i1 %63, label %74, label %64

64:                                               ; preds = %62
  %65 = lshr i64 %32, 1
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 %65
  %67 = load i8, ptr %66, align 1, !tbaa !21
  %68 = add nsw i64 %32, -1
  %69 = getelementptr inbounds nuw i8, ptr %31, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !21
  %71 = load i8, ptr %31, align 1, !tbaa !21
  store i8 %71, ptr %34, align 1, !tbaa !21
  %72 = getelementptr inbounds nuw i8, ptr %34, i64 %65
  store i8 %67, ptr %72, align 1, !tbaa !21
  %73 = getelementptr inbounds nuw i8, ptr %34, i64 %68
  store i8 %70, ptr %73, align 1, !tbaa !21
  br label %74

74:                                               ; preds = %36, %39, %46, %55, %62, %64
  %75 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  store i8 0, ptr %75, align 1, !tbaa !21
  %76 = ptrtoint ptr %34 to i64
  %77 = load i32, ptr %25, align 8, !tbaa !112
  %78 = load i32, ptr %21, align 4, !tbaa !111
  %79 = icmp eq i32 %77, %78
  br i1 %79, label %80, label %82

80:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %20)
  %81 = load i32, ptr %25, align 8, !tbaa !112
  br label %82

82:                                               ; preds = %74, %80
  %83 = phi i32 [ %81, %80 ], [ %77, %74 ]
  %84 = load ptr, ptr %20, align 8, !tbaa !110
  %85 = add i32 %83, 1
  store i32 %85, ptr %25, align 8, !tbaa !112
  %86 = zext i32 %83 to i64
  %87 = getelementptr inbounds nuw i64, ptr %84, i64 %86
  store i64 %76, ptr %87, align 8, !tbaa !22
  %88 = add nuw nsw i64 %28, 1
  %89 = load i32, ptr @argument_count, align 4, !tbaa !10
  %90 = sext i32 %89 to i64
  %91 = icmp slt i64 %88, %90
  br i1 %91, label %27, label %26, !llvm.loop !247
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 4294967296) i64 @rt_run_program(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc i64 @run_program(ptr noundef %0, ptr noundef null, ptr noundef null)
  ret i64 %2
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i64 -1, 4294967296) i64 @run_program(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca %struct._STARTUPINFOW, align 8
  %5 = alloca %struct._PROCESS_INFORMATION, align 8
  %6 = alloca %struct._SECURITY_ATTRIBUTES, align 8
  %7 = alloca i32, align 4
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %9 = tail call i32 @fflush(ptr noundef %8)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8, !tbaa !112
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %15, label %13

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %18

15:                                               ; preds = %61, %3
  %16 = phi ptr [ @.str.10, %3 ], [ %74, %61 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(104) %4, i8 0, i64 104, i1 false)
  store i32 104, ptr %4, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %17 = icmp eq ptr %2, null
  br i1 %17, label %100, label %80

18:                                               ; preds = %13, %61
  %19 = phi i64 [ 0, %13 ], [ %76, %61 ]
  %20 = phi ptr [ @.str.10, %13 ], [ %74, %61 ]
  %21 = load i32, ptr %14, align 8, !tbaa !108
  %22 = icmp ult i32 %21, 2
  br i1 %22, label %23, label %27

23:                                               ; preds = %18
  %24 = load ptr, ptr %0, align 8, !tbaa !110
  %25 = getelementptr inbounds nuw i64, ptr %24, i64 %19
  %26 = load i64, ptr %25, align 8, !tbaa !22
  br label %42

27:                                               ; preds = %18
  %28 = icmp eq i32 %21, 2
  %29 = load ptr, ptr %0, align 8, !tbaa !110
  br i1 %28, label %30, label %34

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i32, ptr %29, i64 %19
  %32 = load i32, ptr %31, align 4, !tbaa !10
  %33 = sext i32 %32 to i64
  br label %42

34:                                               ; preds = %27
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 %19
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = icmp eq i32 %21, 3
  %38 = zext i8 %36 to i64
  %39 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %38
  %40 = ptrtoint ptr %39 to i64
  %41 = select i1 %37, i64 %38, i64 %40
  br label %42

42:                                               ; preds = %23, %30, %34
  %43 = phi i64 [ %26, %23 ], [ %33, %30 ], [ %41, %34 ]
  %44 = inttoptr i64 %43 to ptr
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = icmp eq i8 %45, 0
  br i1 %46, label %50, label %47

47:                                               ; preds = %42
  %48 = tail call ptr @strpbrk(ptr noundef nonnull %44, ptr noundef nonnull @.str.91) #39
  %49 = icmp eq ptr %48, null
  br i1 %49, label %61, label %50

50:                                               ; preds = %47, %42
  %51 = tail call ptr @rt_replace(ptr noundef nonnull %44, ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.92)
  %52 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %51) #39
  %53 = add i64 %52, 1
  %54 = add i64 %52, 2
  %55 = tail call fastcc ptr @rt_alloc(i64 noundef %54, i1 noundef zeroext false)
  store i8 34, ptr %55, align 1
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %56, ptr nonnull readonly align 1 %51, i64 %53, i1 false)
  %57 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %55) #39
  %58 = add i64 %57, 2
  %59 = tail call fastcc ptr @rt_alloc(i64 noundef %58, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %59, ptr nonnull readonly align 1 %55, i64 %57, i1 false)
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 %57
  store i16 34, ptr %60, align 1
  br label %61

61:                                               ; preds = %50, %47
  %62 = phi ptr [ %59, %50 ], [ %44, %47 ]
  %63 = icmp eq i64 %19, 0
  %64 = select i1 %63, ptr @.str.10, ptr @.str.23
  %65 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %20) #39
  %66 = select i1 %63, i64 1, i64 2
  %67 = add i64 %65, %66
  %68 = tail call fastcc ptr @rt_alloc(i64 noundef %67, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %68, ptr nonnull readonly align 1 %20, i64 %65, i1 false)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 %65
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %69, ptr noundef nonnull readonly align 1 dereferenceable(1) %64, i64 %66, i1 false)
  %70 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %68) #39
  %71 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %62) #39
  %72 = add i64 %71, 1
  %73 = add i64 %72, %70
  %74 = tail call fastcc ptr @rt_alloc(i64 noundef %73, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %74, ptr nonnull readonly align 1 %68, i64 %70, i1 false)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 %70
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %75, ptr nonnull readonly align 1 %62, i64 %72, i1 false)
  %76 = add nuw nsw i64 %19, 1
  %77 = load i32, ptr %10, align 8, !tbaa !112
  %78 = zext i32 %77 to i64
  %79 = icmp samesign ult i64 %76, %78
  br i1 %79, label %18, label %15, !llvm.loop !248

80:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) @__const.run_program.shared, i64 24, i1 false)
  %81 = getelementptr inbounds nuw i8, ptr %4, i64 60
  store i32 256, ptr %81, align 4, !tbaa !249
  %82 = load i8, ptr %1, align 1, !tbaa !21
  %83 = icmp eq i8 %82, 0
  %84 = select i1 %83, ptr @.str.93, ptr %1
  %85 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %84, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %86 = sext i32 %85 to i64
  %87 = shl nsw i64 %86, 1
  %88 = tail call fastcc ptr @rt_alloc(i64 noundef %87, i1 noundef zeroext false)
  %89 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %84, i32 noundef -1, ptr noundef %88, i32 noundef %85) #39
  %90 = call ptr @CreateFileW(ptr noundef %88, i32 noundef -2147483648, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 3, i32 noundef 0, ptr noundef null) #39
  %91 = getelementptr inbounds nuw i8, ptr %4, i64 80
  store ptr %90, ptr %91, align 8, !tbaa !251
  %92 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %93 = sext i32 %92 to i64
  %94 = shl nsw i64 %93, 1
  %95 = call fastcc ptr @rt_alloc(i64 noundef %94, i1 noundef zeroext false)
  %96 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef %95, i32 noundef %92) #39
  %97 = call ptr @CreateFileW(ptr noundef %95, i32 noundef 1073741824, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0, ptr noundef null) #39
  %98 = getelementptr inbounds nuw i8, ptr %4, i64 96
  store ptr %97, ptr %98, align 8, !tbaa !252
  %99 = getelementptr inbounds nuw i8, ptr %4, i64 88
  store ptr %97, ptr %99, align 8, !tbaa !253
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  br label %100

100:                                              ; preds = %80, %15
  %101 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %16, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %102 = sext i32 %101 to i64
  %103 = shl nsw i64 %102, 1
  %104 = call fastcc ptr @rt_alloc(i64 noundef %103, i1 noundef zeroext false)
  %105 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %16, i32 noundef -1, ptr noundef %104, i32 noundef %101) #39
  %106 = call i32 @CreateProcessW(ptr noundef null, ptr noundef %104, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %5) #39
  %107 = icmp eq i32 %106, 0
  br i1 %17, label %115, label %108

108:                                              ; preds = %100
  %109 = getelementptr inbounds nuw i8, ptr %4, i64 80
  %110 = load ptr, ptr %109, align 8, !tbaa !251
  %111 = call i32 @CloseHandle(ptr noundef %110) #39
  %112 = getelementptr inbounds nuw i8, ptr %4, i64 88
  %113 = load ptr, ptr %112, align 8, !tbaa !253
  %114 = call i32 @CloseHandle(ptr noundef %113) #39
  br label %115

115:                                              ; preds = %108, %100
  br i1 %107, label %128, label %116

116:                                              ; preds = %115
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #39
  store i32 1, ptr %7, align 4, !tbaa !26
  %117 = load ptr, ptr %5, align 8, !tbaa !254
  %118 = call i32 @WaitForSingleObject(ptr noundef %117, i32 noundef -1) #39
  %119 = load ptr, ptr %5, align 8, !tbaa !254
  %120 = call i32 @GetExitCodeProcess(ptr noundef %119, ptr noundef nonnull %7) #39
  %121 = load ptr, ptr %5, align 8, !tbaa !254
  %122 = call i32 @CloseHandle(ptr noundef %121) #39
  %123 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %124 = load ptr, ptr %123, align 8, !tbaa !256
  %125 = call i32 @CloseHandle(ptr noundef %124) #39
  %126 = load i32, ptr %7, align 4, !tbaa !26
  %127 = zext i32 %126 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #39
  br label %128

128:                                              ; preds = %115, %116
  %129 = phi i64 [ %127, %116 ], [ -1, %115 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  ret i64 %129
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 4294967296) i64 @rt_run_with_files(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc i64 @run_program(ptr noundef %0, ptr noundef %1, ptr noundef %2)
  ret i64 %4
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_random_bits() local_unnamed_addr #6 {
  %1 = alloca %struct.timespec, align 8
  %2 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 0
  br i1 %3, label %4, label %14

4:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #39
  %5 = call i32 @_timespec64_get(ptr noundef nonnull %1, i32 noundef 1) #39
  %6 = load i64, ptr %1, align 8, !tbaa !257
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !259
  %10 = sext i32 %9 to i64
  %11 = ptrtoint ptr %1 to i64
  %12 = xor i64 %7, %11
  %13 = xor i64 %12, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #39
  br label %14

14:                                               ; preds = %4, %0
  %15 = phi i64 [ %13, %4 ], [ %2, %0 ]
  %16 = add i64 %15, -7046029254386353131
  store i64 %16, ptr @rt_random_bits.state, align 8, !tbaa !22
  %17 = lshr i64 %16, 30
  %18 = xor i64 %17, %16
  %19 = mul i64 %18, -4658895280553007687
  %20 = lshr i64 %19, 27
  %21 = xor i64 %20, %19
  %22 = mul i64 %21, -7723592293110705685
  %23 = lshr i64 %22, 31
  %24 = xor i64 %23, %22
  ret i64 %24
}

declare dso_local i32 @_timespec64_get(ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.42, i32 noundef %2) #52
  unreachable

8:                                                ; preds = %3
  %9 = sub i64 %1, %0
  %10 = add i64 %9, 1
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %12, label %36

12:                                               ; preds = %8
  %13 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !22
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %25

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %16 = call i32 @_timespec64_get(ptr noundef nonnull %5, i32 noundef 1) #39
  %17 = load i64, ptr %5, align 8, !tbaa !257
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i32, ptr %19, align 8, !tbaa !259
  %21 = sext i32 %20 to i64
  %22 = ptrtoint ptr %5 to i64
  %23 = xor i64 %18, %22
  %24 = xor i64 %23, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  br label %25

25:                                               ; preds = %12, %15
  %26 = phi i64 [ %24, %15 ], [ %13, %12 ]
  %27 = add i64 %26, -7046029254386353131
  store i64 %27, ptr @rt_random_bits.state, align 8, !tbaa !22
  %28 = lshr i64 %27, 30
  %29 = xor i64 %28, %27
  %30 = mul i64 %29, -4658895280553007687
  %31 = lshr i64 %30, 27
  %32 = xor i64 %31, %30
  %33 = mul i64 %32, -7723592293110705685
  %34 = lshr i64 %33, 31
  %35 = xor i64 %34, %33
  br label %68

36:                                               ; preds = %8
  %37 = urem i64 -1, %10
  %38 = xor i64 %37, -1
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %40 = ptrtoint ptr %4 to i64
  %41 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !22
  br label %42

42:                                               ; preds = %53, %36
  %43 = phi i64 [ %55, %53 ], [ %41, %36 ]
  %44 = icmp eq i64 %43, 0
  br i1 %44, label %45, label %53

45:                                               ; preds = %42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %46 = call i32 @_timespec64_get(ptr noundef nonnull %4, i32 noundef 1) #39
  %47 = load i64, ptr %4, align 8, !tbaa !257
  %48 = shl i64 %47, 30
  %49 = load i32, ptr %39, align 8, !tbaa !259
  %50 = sext i32 %49 to i64
  %51 = xor i64 %48, %40
  %52 = xor i64 %51, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br label %53

53:                                               ; preds = %42, %45
  %54 = phi i64 [ %52, %45 ], [ %43, %42 ]
  %55 = add i64 %54, -7046029254386353131
  store i64 %55, ptr @rt_random_bits.state, align 8, !tbaa !22
  %56 = lshr i64 %55, 30
  %57 = xor i64 %56, %55
  %58 = mul i64 %57, -4658895280553007687
  %59 = lshr i64 %58, 27
  %60 = xor i64 %59, %58
  %61 = mul i64 %60, -7723592293110705685
  %62 = lshr i64 %61, 31
  %63 = xor i64 %62, %61
  %64 = icmp ult i64 %63, %38
  br i1 %64, label %65, label %42, !llvm.loop !260

65:                                               ; preds = %53
  %66 = urem i64 %63, %10
  %67 = add i64 %66, %0
  br label %68

68:                                               ; preds = %65, %25
  %69 = phi i64 [ %35, %25 ], [ %67, %65 ]
  ret i64 %69
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_local_now() local_unnamed_addr #6 {
  %1 = alloca %struct._SYSTEMTIME, align 2
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #39
  call void @GetLocalTime(ptr noundef nonnull %1) #39
  %2 = load i16, ptr %1, align 2, !tbaa !261
  %3 = zext i16 %2 to i64
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %5 = load i16, ptr %4, align 2, !tbaa !263
  %6 = zext i16 %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %8 = load i16, ptr %7, align 2, !tbaa !264
  %9 = zext i16 %8 to i64
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i16, ptr %10, align 2, !tbaa !265
  %12 = zext i16 %11 to i64
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %14 = load i16, ptr %13, align 2, !tbaa !266
  %15 = zext i16 %14 to i64
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %17 = load i16, ptr %16, align 2, !tbaa !267
  %18 = zext i16 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %20 = load i16, ptr %19, align 2, !tbaa !268
  %21 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef zeroext true)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store i32 0, ptr %22, align 8, !tbaa !108
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 24
  store ptr %23, ptr %21, align 8, !tbaa !110
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 12
  store i32 7, ptr %24, align 4, !tbaa !111
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %26 = load i32, ptr %25, align 8, !tbaa !112
  %27 = icmp eq i32 %26, 7
  br i1 %27, label %28, label %32

28:                                               ; preds = %0
  call fastcc void @grow(ptr noundef nonnull %21)
  %29 = load i32, ptr %25, align 8, !tbaa !112
  %30 = load ptr, ptr %21, align 8, !tbaa !110
  %31 = load i32, ptr %24, align 4, !tbaa !111
  br label %32

32:                                               ; preds = %0, %28
  %33 = phi i32 [ %31, %28 ], [ 7, %0 ]
  %34 = phi ptr [ %30, %28 ], [ %23, %0 ]
  %35 = phi i32 [ %29, %28 ], [ %26, %0 ]
  %36 = add i32 %35, 1
  store i32 %36, ptr %25, align 8, !tbaa !112
  %37 = zext i32 %35 to i64
  %38 = getelementptr inbounds nuw i64, ptr %34, i64 %37
  store i64 %3, ptr %38, align 8, !tbaa !22
  %39 = icmp eq i32 %36, %33
  br i1 %39, label %40, label %44

40:                                               ; preds = %32
  call fastcc void @grow(ptr noundef nonnull %21)
  %41 = load i32, ptr %25, align 8, !tbaa !112
  %42 = load ptr, ptr %21, align 8, !tbaa !110
  %43 = load i32, ptr %24, align 4, !tbaa !111
  br label %44

44:                                               ; preds = %40, %32
  %45 = phi i32 [ %43, %40 ], [ %33, %32 ]
  %46 = phi ptr [ %42, %40 ], [ %34, %32 ]
  %47 = phi i32 [ %41, %40 ], [ %36, %32 ]
  %48 = add i32 %47, 1
  store i32 %48, ptr %25, align 8, !tbaa !112
  %49 = zext i32 %47 to i64
  %50 = getelementptr inbounds nuw i64, ptr %46, i64 %49
  store i64 %6, ptr %50, align 8, !tbaa !22
  %51 = icmp eq i32 %48, %45
  br i1 %51, label %52, label %56

52:                                               ; preds = %44
  call fastcc void @grow(ptr noundef nonnull %21)
  %53 = load i32, ptr %25, align 8, !tbaa !112
  %54 = load ptr, ptr %21, align 8, !tbaa !110
  %55 = load i32, ptr %24, align 4, !tbaa !111
  br label %56

56:                                               ; preds = %52, %44
  %57 = phi i32 [ %55, %52 ], [ %45, %44 ]
  %58 = phi ptr [ %54, %52 ], [ %46, %44 ]
  %59 = phi i32 [ %53, %52 ], [ %48, %44 ]
  %60 = add i32 %59, 1
  store i32 %60, ptr %25, align 8, !tbaa !112
  %61 = zext i32 %59 to i64
  %62 = getelementptr inbounds nuw i64, ptr %58, i64 %61
  store i64 %9, ptr %62, align 8, !tbaa !22
  %63 = icmp eq i32 %60, %57
  br i1 %63, label %64, label %68

64:                                               ; preds = %56
  call fastcc void @grow(ptr noundef nonnull %21)
  %65 = load i32, ptr %25, align 8, !tbaa !112
  %66 = load ptr, ptr %21, align 8, !tbaa !110
  %67 = load i32, ptr %24, align 4, !tbaa !111
  br label %68

68:                                               ; preds = %64, %56
  %69 = phi i32 [ %67, %64 ], [ %57, %56 ]
  %70 = phi ptr [ %66, %64 ], [ %58, %56 ]
  %71 = phi i32 [ %65, %64 ], [ %60, %56 ]
  %72 = add i32 %71, 1
  store i32 %72, ptr %25, align 8, !tbaa !112
  %73 = zext i32 %71 to i64
  %74 = getelementptr inbounds nuw i64, ptr %70, i64 %73
  store i64 %12, ptr %74, align 8, !tbaa !22
  %75 = icmp eq i32 %72, %69
  br i1 %75, label %76, label %80

76:                                               ; preds = %68
  call fastcc void @grow(ptr noundef nonnull %21)
  %77 = load i32, ptr %25, align 8, !tbaa !112
  %78 = load ptr, ptr %21, align 8, !tbaa !110
  %79 = load i32, ptr %24, align 4, !tbaa !111
  br label %80

80:                                               ; preds = %76, %68
  %81 = phi i32 [ %79, %76 ], [ %69, %68 ]
  %82 = phi ptr [ %78, %76 ], [ %70, %68 ]
  %83 = phi i32 [ %77, %76 ], [ %72, %68 ]
  %84 = add i32 %83, 1
  store i32 %84, ptr %25, align 8, !tbaa !112
  %85 = zext i32 %83 to i64
  %86 = getelementptr inbounds nuw i64, ptr %82, i64 %85
  store i64 %15, ptr %86, align 8, !tbaa !22
  %87 = icmp eq i32 %84, %81
  br i1 %87, label %88, label %92

88:                                               ; preds = %80
  call fastcc void @grow(ptr noundef nonnull %21)
  %89 = load i32, ptr %25, align 8, !tbaa !112
  %90 = load ptr, ptr %21, align 8, !tbaa !110
  %91 = load i32, ptr %24, align 4, !tbaa !111
  br label %92

92:                                               ; preds = %88, %80
  %93 = phi i32 [ %91, %88 ], [ %81, %80 ]
  %94 = phi ptr [ %90, %88 ], [ %82, %80 ]
  %95 = phi i32 [ %89, %88 ], [ %84, %80 ]
  %96 = add i32 %95, 1
  store i32 %96, ptr %25, align 8, !tbaa !112
  %97 = zext i32 %95 to i64
  %98 = getelementptr inbounds nuw i64, ptr %94, i64 %97
  store i64 %18, ptr %98, align 8, !tbaa !22
  %99 = icmp eq i32 %96, %93
  br i1 %99, label %100, label %103

100:                                              ; preds = %92
  call fastcc void @grow(ptr noundef nonnull %21)
  %101 = load i32, ptr %25, align 8, !tbaa !112
  %102 = load ptr, ptr %21, align 8, !tbaa !110
  br label %103

103:                                              ; preds = %100, %92
  %104 = phi ptr [ %102, %100 ], [ %94, %92 ]
  %105 = phi i32 [ %101, %100 ], [ %96, %92 ]
  %106 = zext i16 %20 to i64
  %107 = add i32 %105, 1
  store i32 %107, ptr %25, align 8, !tbaa !112
  %108 = zext i32 %105 to i64
  %109 = getelementptr inbounds nuw i64, ptr %104, i64 %108
  store i64 %106, ptr %109, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #39
  ret ptr %21
}

declare dllimport void @GetLocalTime(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 -11644473600, 1833029933771) i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = alloca %struct._FILETIME, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #39
  call void @GetSystemTimeAsFileTime(ptr noundef nonnull %1) #39
  %2 = load i64, ptr %1, align 8
  %3 = udiv i64 %2, 10000000
  %4 = add nsw i64 %3, -11644473600
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #39
  ret i64 %4
}

declare dllimport void @GetSystemTimeAsFileTime(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 -4294967, 4294968) i64 @rt_zone_offset(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  %6 = alloca [128 x i16], align 16
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.43) #39
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %68, label %9

9:                                                ; preds = %3
  %10 = load ptr, ptr @rt_zone_offset.open, align 8, !tbaa !180
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %22

12:                                               ; preds = %9
  %13 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.44, ptr noundef null, i32 noundef 2048) #39
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call void @rt_fail(ptr noundef nonnull @.str.45, i32 noundef %2) #52
  unreachable

16:                                               ; preds = %12
  %17 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.46) #39
  store ptr %17, ptr @rt_zone_offset.set, align 8, !tbaa !180
  %18 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.47) #39
  store ptr %18, ptr @rt_zone_offset.get, align 8, !tbaa !180
  %19 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.48) #39
  store ptr %19, ptr @rt_zone_offset.shut, align 8, !tbaa !180
  %20 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.49) #39
  store ptr %20, ptr @rt_zone_offset.official, align 8, !tbaa !180
  %21 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.50) #39
  store ptr %21, ptr @rt_zone_offset.open, align 8, !tbaa !180
  br label %22

22:                                               ; preds = %16, %9
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  store i32 0, ptr %4, align 4, !tbaa !10
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  store i8 1, ptr %5, align 1, !tbaa !21
  %23 = load i8, ptr %0, align 1, !tbaa !21
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  br label %41

26:                                               ; preds = %22
  %27 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %28 = sext i32 %27 to i64
  %29 = shl nsw i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  %31 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %0, i32 noundef -1, ptr noundef %30, i32 noundef %27) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  %32 = icmp eq ptr %30, null
  br i1 %32, label %41, label %33

33:                                               ; preds = %26
  %34 = load ptr, ptr @rt_zone_offset.official, align 8, !tbaa !180
  %35 = call i32 %34(ptr noundef nonnull %30, i32 noundef -1, ptr noundef nonnull %6, i32 noundef 128, ptr noundef nonnull %5, ptr noundef nonnull %4) #39
  %36 = load i32, ptr %4, align 4, !tbaa !10
  %37 = load i8, ptr %5, align 1
  %38 = icmp slt i32 %36, 1
  %39 = icmp ne i8 %37, 0
  %40 = select i1 %38, i1 %39, i1 false
  br i1 %40, label %41, label %65

41:                                               ; preds = %26, %25, %33
  %42 = phi ptr [ %30, %33 ], [ null, %25 ], [ null, %26 ]
  %43 = load ptr, ptr @rt_zone_offset.open, align 8, !tbaa !180
  %44 = call ptr %43(ptr noundef %42, i32 noundef -1, ptr noundef nonnull @.str.51, i32 noundef 0, ptr noundef nonnull %4) #39
  %45 = icmp ne ptr %44, null
  %46 = load i32, ptr %4, align 4
  %47 = icmp slt i32 %46, 1
  %48 = select i1 %45, i1 %47, i1 false
  br i1 %48, label %49, label %65

49:                                               ; preds = %41
  %50 = load ptr, ptr @rt_zone_offset.set, align 8, !tbaa !180
  %51 = sitofp i64 %1 to double
  %52 = fmul double %51, 1.000000e+03
  call void %50(ptr noundef nonnull %44, double noundef %52, ptr noundef nonnull %4) #39
  %53 = load ptr, ptr @rt_zone_offset.get, align 8, !tbaa !180
  %54 = call i32 %53(ptr noundef nonnull %44, i32 noundef 15, ptr noundef nonnull %4) #39
  %55 = load ptr, ptr @rt_zone_offset.get, align 8, !tbaa !180
  %56 = call i32 %55(ptr noundef nonnull %44, i32 noundef 16, ptr noundef nonnull %4) #39
  %57 = load ptr, ptr @rt_zone_offset.shut, align 8, !tbaa !180
  call void %57(ptr noundef nonnull %44) #39
  %58 = load i32, ptr %4, align 4, !tbaa !10
  %59 = icmp sgt i32 %58, 0
  br i1 %59, label %65, label %60

60:                                               ; preds = %49
  %61 = sext i32 %54 to i64
  %62 = sext i32 %56 to i64
  %63 = add nsw i64 %62, %61
  %64 = sdiv i64 %63, 1000
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br label %68

65:                                               ; preds = %33, %49, %41
  %66 = call ptr @rt_join(ptr noundef nonnull @.str.52, ptr noundef nonnull %0)
  %67 = call ptr @rt_join(ptr noundef %66, ptr noundef nonnull @.str.53)
  call void @rt_fail(ptr noundef %67, i32 noundef %2) #52
  unreachable

68:                                               ; preds = %3, %60
  %69 = phi i64 [ %64, %60 ], [ 0, %3 ]
  ret i64 %69
}

declare dllimport ptr @LoadLibraryExW(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport ptr @GetProcAddress(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.54, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #39, !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sqrt(double noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.55, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #52
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #35 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #39, !tbaa !10
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @pow(double noundef, double noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @exp(double noundef %0) #39, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @exp(double noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @sin(double noundef %0) #39, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sin(double noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @cos(double noundef %0) #39, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @cos(double noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @tan(double noundef %0) #39, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @tan(double noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal double @rt_round_to(double noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [400 x i8], align 16
  %4 = tail call double @llvm.fabs.f64(double %0)
  %5 = fcmp ueq double %4, 0x7FF0000000000000
  %6 = icmp sgt i64 %1, 15
  %7 = or i1 %5, %6
  br i1 %7, label %25, label %8

8:                                                ; preds = %2
  %9 = icmp eq i64 %1, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = tail call double @llvm.round.f64(double %0)
  br label %25

12:                                               ; preds = %8
  %13 = icmp slt i64 %1, 0
  br i1 %13, label %14, label %21

14:                                               ; preds = %12
  %15 = sub nsw i64 0, %1
  %16 = uitofp nneg i64 %15 to double
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #39, !tbaa !10
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.56, i32 noundef %22, double noundef %0)
  %24 = call double @strtod(ptr noundef nonnull captures(none) %3, ptr noundef null) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  br label %25

25:                                               ; preds = %2, %21, %14, %10
  %26 = phi double [ %24, %21 ], [ %11, %10 ], [ %20, %14 ], [ %0, %2 ]
  ret double %26
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #11

; Function Attrs: nounwind uwtable
define internal i64 @rt_round(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.round.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.94)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #52
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_floor(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.floor.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.94)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #52
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.floor.f64(double) #11

; Function Attrs: nounwind uwtable
define internal i64 @rt_ceil(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.ceil.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.94)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #52
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_environment(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #39
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #39
  %7 = tail call ptr @_wgetenv(ptr noundef %5) #39
  %8 = icmp eq ptr %7, null
  br i1 %8, label %14, label %9

9:                                                ; preds = %1
  %10 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %7, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #39
  %11 = sext i32 %10 to i64
  %12 = tail call fastcc ptr @rt_alloc(i64 noundef %11, i1 noundef zeroext false)
  %13 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %7, i32 noundef -1, ptr noundef %12, i32 noundef %10, ptr noundef null, ptr noundef null) #39
  br label %14

14:                                               ; preds = %1, %9
  %15 = phi ptr [ %12, %9 ], [ @.str.10, %1 ]
  ret ptr %15
}

declare dllimport ptr @_wgetenv(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal void @rt_wait(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp oge double %0, 0.000000e+00
  %4 = fcmp olt double %0, 1.000000e+09
  %5 = and i1 %3, %4
  br i1 %5, label %9, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %0)
  %8 = tail call ptr @rt_join(ptr noundef nonnull @.str.57, ptr noundef %7)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #52
  unreachable

9:                                                ; preds = %2
  %10 = fmul double %0, 1.000000e+03
  %11 = fptoui double %10 to i32
  tail call void @Sleep(i32 noundef %11) #39
  ret void
}

declare dllimport void @Sleep(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !269
  %7 = icmp eq i64 %5, 0
  br i1 %7, label %26, label %8

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 32
  br label %10

10:                                               ; preds = %23, %8
  %11 = phi i64 [ 0, %8 ], [ %24, %23 ]
  %12 = phi ptr [ %0, %8 ], [ %19, %23 ]
  %13 = phi i64 [ %5, %8 ], [ %20, %23 ]
  %14 = sub i64 64, %11
  %15 = tail call i64 @llvm.umin.i64(i64 %14, i64 %13)
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %11
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %16, ptr align 1 %12, i64 %15, i1 false)
  %17 = load i64, ptr %4, align 8, !tbaa !271
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !271
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !271
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !272

26:                                               ; preds = %23, %1
  call fastcc void @sha_end(ptr noundef %2, ptr noundef %3)
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %57, %28 ]
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %31 = load i8, ptr %30, align 2, !tbaa !21
  %32 = lshr i8 %31, 4
  %33 = zext nneg i8 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !21
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !21
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !21
  %43 = or disjoint i64 %29, 1
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = lshr i8 %45, 4
  %47 = zext nneg i8 %46 to i64
  %48 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !21
  %50 = shl nuw nsw i64 %43, 1
  %51 = getelementptr inbounds nuw i8, ptr %27, i64 %50
  store i8 %49, ptr %51, align 1, !tbaa !21
  %52 = and i8 %45, 15
  %53 = zext nneg i8 %52 to i64
  %54 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 %55, ptr %56, align 1, !tbaa !21
  %57 = add nuw nsw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !273

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #36 {
  %3 = alloca [72 x i8], align 16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !269
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) %3, i8 0, i64 72, i1 false)
  store i8 -128, ptr %3, align 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %8 = load i64, ptr %7, align 8, !tbaa !271
  %9 = icmp ult i64 %8, 56
  %10 = select i1 %9, i64 56, i64 120
  %11 = sub i64 %10, %8
  %12 = getelementptr i8, ptr %3, i64 %11
  %13 = lshr i64 %6, 56
  %14 = trunc nuw i64 %13 to i8
  store i8 %14, ptr %12, align 1, !tbaa !21
  %15 = lshr i64 %6, 48
  %16 = trunc i64 %15 to i8
  %17 = getelementptr i8, ptr %12, i64 1
  store i8 %16, ptr %17, align 1, !tbaa !21
  %18 = lshr i64 %6, 40
  %19 = trunc i64 %18 to i8
  %20 = getelementptr i8, ptr %12, i64 2
  store i8 %19, ptr %20, align 1, !tbaa !21
  %21 = lshr i64 %6, 32
  %22 = trunc i64 %21 to i8
  %23 = getelementptr i8, ptr %12, i64 3
  store i8 %22, ptr %23, align 1, !tbaa !21
  %24 = lshr i64 %6, 24
  %25 = trunc i64 %24 to i8
  %26 = getelementptr i8, ptr %12, i64 4
  store i8 %25, ptr %26, align 1, !tbaa !21
  %27 = lshr i64 %6, 16
  %28 = trunc i64 %27 to i8
  %29 = getelementptr i8, ptr %12, i64 5
  store i8 %28, ptr %29, align 1, !tbaa !21
  %30 = lshr i64 %6, 8
  %31 = trunc i64 %30 to i8
  %32 = getelementptr i8, ptr %12, i64 6
  store i8 %31, ptr %32, align 1, !tbaa !21
  %33 = trunc i64 %6 to i8
  %34 = getelementptr i8, ptr %12, i64 7
  store i8 %33, ptr %34, align 1, !tbaa !21
  %35 = add i64 %11, 8
  %36 = add i64 %35, %5
  store i64 %36, ptr %4, align 8, !tbaa !269
  %37 = icmp eq i64 %35, 0
  br i1 %37, label %38, label %39

38:                                               ; preds = %54, %2
  br label %58

39:                                               ; preds = %2
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %41

41:                                               ; preds = %54, %39
  %42 = phi i64 [ %8, %39 ], [ %55, %54 ]
  %43 = phi ptr [ %3, %39 ], [ %50, %54 ]
  %44 = phi i64 [ %35, %39 ], [ %51, %54 ]
  %45 = sub i64 64, %42
  %46 = tail call i64 @llvm.umin.i64(i64 %45, i64 %44)
  %47 = getelementptr inbounds nuw i8, ptr %40, i64 %42
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %47, ptr align 1 %43, i64 %46, i1 false)
  %48 = load i64, ptr %7, align 8, !tbaa !271
  %49 = add i64 %48, %46
  store i64 %49, ptr %7, align 8, !tbaa !271
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %46
  %51 = sub i64 %44, %46
  %52 = icmp eq i64 %49, 64
  br i1 %52, label %53, label %54

53:                                               ; preds = %41
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %40)
  store i64 0, ptr %7, align 8, !tbaa !271
  br label %54

54:                                               ; preds = %53, %41
  %55 = phi i64 [ 0, %53 ], [ %49, %41 ]
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %38, label %41, !llvm.loop !272

57:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret void

58:                                               ; preds = %58, %38
  %59 = phi i64 [ 0, %38 ], [ %83, %58 ]
  %60 = lshr i64 %59, 2
  %61 = and i64 %60, 1073741823
  %62 = getelementptr inbounds nuw i32, ptr %0, i64 %61
  %63 = load i32, ptr %62, align 4, !tbaa !10
  %64 = trunc i64 %59 to i32
  %65 = shl i32 %64, 3
  %66 = and i32 %65, 16
  %67 = xor i32 %66, 24
  %68 = lshr i32 %63, %67
  %69 = trunc i32 %68 to i8
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 %59
  store i8 %69, ptr %70, align 1, !tbaa !21
  %71 = lshr i64 %59, 2
  %72 = and i64 %71, 1073741823
  %73 = getelementptr inbounds nuw i32, ptr %0, i64 %72
  %74 = load i32, ptr %73, align 4, !tbaa !10
  %75 = trunc i64 %59 to i32
  %76 = shl i32 %75, 3
  %77 = and i32 %76, 16
  %78 = xor i32 %77, 16
  %79 = lshr i32 %74, %78
  %80 = trunc i32 %79 to i8
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 %59
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 1
  store i8 %80, ptr %82, align 1, !tbaa !21
  %83 = add nuw nsw i64 %59, 2
  %84 = icmp eq i64 %83, 32
  br i1 %84, label %57, label %58, !llvm.loop !274
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !269
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !269
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !271
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = tail call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %18, i64 %21, i1 false)
  %23 = load i64, ptr %13, align 8, !tbaa !271
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !271
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !271
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !272

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !269
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !269
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !271
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = tail call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %45, ptr align 1 %41, i64 %44, i1 false)
  %46 = load i64, ptr %36, align 8, !tbaa !271
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !271
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !271
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !272

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %86, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 2, !tbaa !21
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !21
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !21
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !21
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !21
  %72 = or disjoint i64 %58, 1
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 %72
  %74 = load i8, ptr %73, align 1, !tbaa !21
  %75 = lshr i8 %74, 4
  %76 = zext nneg i8 %75 to i64
  %77 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !21
  %79 = shl nuw nsw i64 %72, 1
  %80 = getelementptr inbounds nuw i8, ptr %56, i64 %79
  store i8 %78, ptr %80, align 1, !tbaa !21
  %81 = and i8 %74, 15
  %82 = zext nneg i8 %81 to i64
  %83 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %82
  %84 = load i8, ptr %83, align 1, !tbaa !21
  %85 = getelementptr inbounds nuw i8, ptr %80, i64 1
  store i8 %84, ptr %85, align 1, !tbaa !21
  %86 = add nuw nsw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !273

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  %3 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !180
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %15

5:                                                ; preds = %1
  %6 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.96, ptr noundef null, i32 noundef 2048) #39
  %7 = icmp eq ptr %6, null
  br i1 %7, label %10, label %8

8:                                                ; preds = %5
  %9 = tail call ptr @GetProcAddress(ptr noundef nonnull %6, ptr noundef nonnull @.str.97) #39
  store ptr %9, ptr @secure_bytes.generate, align 8, !tbaa !180
  br label %12

10:                                               ; preds = %5
  %11 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !180
  br label %12

12:                                               ; preds = %10, %8
  %13 = phi ptr [ %11, %10 ], [ %9, %8 ]
  %14 = icmp eq ptr %13, null
  br i1 %14, label %19, label %15

15:                                               ; preds = %12, %1
  %16 = phi ptr [ %13, %12 ], [ %3, %1 ]
  %17 = call i32 %16(ptr noundef null, ptr noundef nonnull %2, i32 noundef 32, i32 noundef 2) #39
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %20, label %19

19:                                               ; preds = %15, %12
  call void @rt_fail(ptr noundef nonnull @.str.98, i32 noundef %0) #52
  unreachable

20:                                               ; preds = %15
  %21 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %22

22:                                               ; preds = %59, %20
  %23 = phi ptr [ %21, %20 ], [ %64, %59 ]
  %24 = phi i64 [ 0, %20 ], [ %65, %59 ]
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 %24
  %26 = load i8, ptr %25, align 1, !tbaa !21
  %27 = zext i8 %26 to i32
  %28 = shl nuw nsw i32 %27, 16
  %29 = getelementptr inbounds nuw i8, ptr %25, i64 1
  %30 = load i8, ptr %29, align 1, !tbaa !21
  %31 = zext i8 %30 to i32
  %32 = shl nuw nsw i32 %31, 8
  %33 = or disjoint i32 %32, %28
  %34 = icmp samesign ult i64 %24, 30
  br i1 %34, label %35, label %40

35:                                               ; preds = %22
  %36 = getelementptr inbounds nuw i8, ptr %25, i64 2
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = zext i8 %37 to i32
  %39 = or disjoint i32 %33, %38
  br label %40

40:                                               ; preds = %35, %22
  %41 = phi i32 [ %39, %35 ], [ %33, %22 ]
  %42 = lshr i32 %41, 18
  %43 = zext nneg i32 %42 to i64
  %44 = getelementptr inbounds nuw i8, ptr @.str.99, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = getelementptr inbounds nuw i8, ptr %23, i64 1
  store i8 %45, ptr %23, align 1, !tbaa !21
  %47 = lshr i32 %41, 12
  %48 = and i32 %47, 63
  %49 = zext nneg i32 %48 to i64
  %50 = getelementptr inbounds nuw i8, ptr @.str.99, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !21
  %52 = getelementptr inbounds nuw i8, ptr %23, i64 2
  store i8 %51, ptr %46, align 1, !tbaa !21
  %53 = lshr i32 %41, 6
  %54 = and i32 %53, 63
  %55 = zext nneg i32 %54 to i64
  %56 = getelementptr inbounds nuw i8, ptr @.str.99, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = getelementptr inbounds nuw i8, ptr %23, i64 3
  store i8 %57, ptr %52, align 1, !tbaa !21
  br i1 %34, label %59, label %66

59:                                               ; preds = %40
  %60 = and i32 %41, 63
  %61 = zext nneg i32 %60 to i64
  %62 = getelementptr inbounds nuw i8, ptr @.str.99, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 4
  store i8 %63, ptr %58, align 1, !tbaa !21
  %65 = add nuw nsw i64 %24, 3
  br label %22

66:                                               ; preds = %40
  store i8 0, ptr %58, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 16
  %4 = alloca [32 x i8], align 16
  %5 = alloca [23 x i8], align 16
  %6 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %7 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !180
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %19

9:                                                ; preds = %2
  %10 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.96, ptr noundef null, i32 noundef 2048) #39
  %11 = icmp eq ptr %10, null
  br i1 %11, label %14, label %12

12:                                               ; preds = %9
  %13 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.97) #39
  store ptr %13, ptr @secure_bytes.generate, align 8, !tbaa !180
  br label %16

14:                                               ; preds = %9
  %15 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !180
  br label %16

16:                                               ; preds = %14, %12
  %17 = phi ptr [ %15, %14 ], [ %13, %12 ]
  %18 = icmp eq ptr %17, null
  br i1 %18, label %23, label %19

19:                                               ; preds = %16, %2
  %20 = phi ptr [ %17, %16 ], [ %7, %2 ]
  %21 = call i32 %20(ptr noundef null, ptr noundef nonnull %3, i32 noundef 22, i32 noundef 2) #39
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %80, label %23

23:                                               ; preds = %19, %16
  call void @rt_fail(ptr noundef nonnull @.str.98, i32 noundef %1) #52
  unreachable

24:                                               ; preds = %80
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %25, align 2, !tbaa !21
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  %26 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.59, i32 noundef 600000, ptr noundef nonnull %5)
  %27 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %65, %24
  %29 = phi ptr [ %27, %24 ], [ %70, %65 ]
  %30 = phi i64 [ 0, %24 ], [ %71, %65 ]
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 %30
  %32 = load i8, ptr %31, align 1, !tbaa !21
  %33 = zext i8 %32 to i32
  %34 = shl nuw nsw i32 %33, 16
  %35 = getelementptr inbounds nuw i8, ptr %31, i64 1
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = zext i8 %36 to i32
  %38 = shl nuw nsw i32 %37, 8
  %39 = or disjoint i32 %38, %34
  %40 = icmp samesign ult i64 %30, 30
  br i1 %40, label %41, label %46

41:                                               ; preds = %28
  %42 = getelementptr inbounds nuw i8, ptr %31, i64 2
  %43 = load i8, ptr %42, align 1, !tbaa !21
  %44 = zext i8 %43 to i32
  %45 = or disjoint i32 %39, %44
  br label %46

46:                                               ; preds = %41, %28
  %47 = phi i32 [ %45, %41 ], [ %39, %28 ]
  %48 = lshr i32 %47, 18
  %49 = zext nneg i32 %48 to i64
  %50 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !21
  %52 = getelementptr inbounds nuw i8, ptr %29, i64 1
  store i8 %51, ptr %29, align 1, !tbaa !21
  %53 = lshr i32 %47, 12
  %54 = and i32 %53, 63
  %55 = zext nneg i32 %54 to i64
  %56 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store i8 %57, ptr %52, align 1, !tbaa !21
  %59 = lshr i32 %47, 6
  %60 = and i32 %59, 63
  %61 = zext nneg i32 %60 to i64
  %62 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = getelementptr inbounds nuw i8, ptr %29, i64 3
  store i8 %63, ptr %58, align 1, !tbaa !21
  br i1 %40, label %65, label %72

65:                                               ; preds = %46
  %66 = and i32 %47, 63
  %67 = zext nneg i32 %66 to i64
  %68 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %67
  %69 = load i8, ptr %68, align 1, !tbaa !21
  %70 = getelementptr inbounds nuw i8, ptr %29, i64 4
  store i8 %69, ptr %64, align 1, !tbaa !21
  %71 = add nuw nsw i64 %30, 3
  br label %28

72:                                               ; preds = %46
  store i8 61, ptr %64, align 1, !tbaa !21
  %73 = getelementptr inbounds nuw i8, ptr %29, i64 4
  store i8 0, ptr %73, align 1, !tbaa !21
  %74 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #39
  %75 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %27) #39
  %76 = add i64 %75, 1
  %77 = add i64 %76, %74
  %78 = call fastcc ptr @rt_alloc(i64 noundef %77, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %78, ptr nonnull readonly align 16 %6, i64 %74, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 %74
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %79, ptr nonnull readonly align 1 %27, i64 %76, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret ptr %78

80:                                               ; preds = %19, %80
  %81 = phi i64 [ %97, %80 ], [ 0, %19 ]
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 %81
  %83 = load i8, ptr %82, align 2, !tbaa !21
  %84 = urem i8 %83, 62
  %85 = zext nneg i8 %84 to i64
  %86 = getelementptr inbounds nuw i8, ptr @.str.58, i64 %85
  %87 = load i8, ptr %86, align 1, !tbaa !21
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 %81
  store i8 %87, ptr %88, align 2, !tbaa !21
  %89 = or disjoint i64 %81, 1
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 %89
  %91 = load i8, ptr %90, align 1, !tbaa !21
  %92 = urem i8 %91, 62
  %93 = zext nneg i8 %92 to i64
  %94 = getelementptr inbounds nuw i8, ptr @.str.58, i64 %93
  %95 = load i8, ptr %94, align 1, !tbaa !21
  %96 = getelementptr inbounds nuw i8, ptr %5, i64 %89
  store i8 %95, ptr %96, align 1, !tbaa !21
  %97 = add nuw nsw i64 %81, 2
  %98 = icmp eq i64 %97, 22
  br i1 %98, label %24, label %80, !llvm.loop !275
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull captures(none) %3) unnamed_addr #37 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 16
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 16
  %11 = alloca [8 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #39
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !276
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #39
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !269
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !269
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !271
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !271
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = tail call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %30, ptr align 1 %26, i64 %29, i1 false)
  %31 = load i64, ptr %18, align 8, !tbaa !271
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !271
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !271
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !272

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !269
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !269
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.101, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = tail call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %54, ptr align 1 %50, i64 %53, i1 false)
  %55 = load i64, ptr %46, align 8, !tbaa !271
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !271
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !271
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !272

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #39
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !276
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !269
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !269
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !271
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = tail call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %77, ptr align 1 %73, i64 %76, i1 false)
  %78 = load i64, ptr %68, align 8, !tbaa !271
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !271
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !271
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !272

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #39
  %88 = getelementptr inbounds nuw i8, ptr %10, i64 32
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %88, i8 0, i64 32, i1 false)
  %89 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i8 -128, ptr %89, align 16, !tbaa !21
  %90 = getelementptr inbounds nuw i8, ptr %10, i64 62
  store i8 3, ptr %90, align 2, !tbaa !21
  %91 = icmp samesign ugt i64 %2, 1
  br i1 %91, label %92, label %107

92:                                               ; preds = %87
  %93 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %94 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %95 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %96 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %98 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %99 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %100 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %101 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %102 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %103 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %104 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %105 = getelementptr inbounds nuw i8, ptr %11, i64 28
  %106 = getelementptr inbounds nuw i8, ptr %10, i64 28
  br label %108

107:                                              ; preds = %171, %87
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  ret void

108:                                              ; preds = %92, %171
  %109 = phi i64 [ %172, %171 ], [ 1, %92 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %10, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %5, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %110 = load i32, ptr %11, align 16, !tbaa !10
  %111 = insertelement <4 x i32> poison, i32 %110, i64 0
  %112 = shufflevector <4 x i32> %111, <4 x i32> poison, <4 x i32> zeroinitializer
  %113 = lshr <4 x i32> %112, <i32 24, i32 16, i32 8, i32 0>
  %114 = trunc <4 x i32> %113 to <4 x i8>
  store <4 x i8> %114, ptr %10, align 16, !tbaa !21
  %115 = load i32, ptr %93, align 4, !tbaa !10
  %116 = insertelement <4 x i32> poison, i32 %115, i64 0
  %117 = shufflevector <4 x i32> %116, <4 x i32> poison, <4 x i32> zeroinitializer
  %118 = lshr <4 x i32> %117, <i32 24, i32 16, i32 8, i32 0>
  %119 = trunc <4 x i32> %118 to <4 x i8>
  store <4 x i8> %119, ptr %94, align 4, !tbaa !21
  %120 = load i32, ptr %95, align 8, !tbaa !10
  %121 = insertelement <4 x i32> poison, i32 %120, i64 0
  %122 = shufflevector <4 x i32> %121, <4 x i32> poison, <4 x i32> zeroinitializer
  %123 = lshr <4 x i32> %122, <i32 24, i32 16, i32 8, i32 0>
  %124 = trunc <4 x i32> %123 to <4 x i8>
  store <4 x i8> %124, ptr %96, align 8, !tbaa !21
  %125 = load i32, ptr %97, align 4, !tbaa !10
  %126 = insertelement <4 x i32> poison, i32 %125, i64 0
  %127 = shufflevector <4 x i32> %126, <4 x i32> poison, <4 x i32> zeroinitializer
  %128 = lshr <4 x i32> %127, <i32 24, i32 16, i32 8, i32 0>
  %129 = trunc <4 x i32> %128 to <4 x i8>
  store <4 x i8> %129, ptr %98, align 4, !tbaa !21
  %130 = load i32, ptr %99, align 16, !tbaa !10
  %131 = insertelement <4 x i32> poison, i32 %130, i64 0
  %132 = shufflevector <4 x i32> %131, <4 x i32> poison, <4 x i32> zeroinitializer
  %133 = lshr <4 x i32> %132, <i32 24, i32 16, i32 8, i32 0>
  %134 = trunc <4 x i32> %133 to <4 x i8>
  store <4 x i8> %134, ptr %100, align 16, !tbaa !21
  %135 = load i32, ptr %101, align 4, !tbaa !10
  %136 = insertelement <4 x i32> poison, i32 %135, i64 0
  %137 = shufflevector <4 x i32> %136, <4 x i32> poison, <4 x i32> zeroinitializer
  %138 = lshr <4 x i32> %137, <i32 24, i32 16, i32 8, i32 0>
  %139 = trunc <4 x i32> %138 to <4 x i8>
  store <4 x i8> %139, ptr %102, align 4, !tbaa !21
  %140 = load i32, ptr %103, align 8, !tbaa !10
  %141 = insertelement <4 x i32> poison, i32 %140, i64 0
  %142 = shufflevector <4 x i32> %141, <4 x i32> poison, <4 x i32> zeroinitializer
  %143 = lshr <4 x i32> %142, <i32 24, i32 16, i32 8, i32 0>
  %144 = trunc <4 x i32> %143 to <4 x i8>
  store <4 x i8> %144, ptr %104, align 8, !tbaa !21
  %145 = load i32, ptr %105, align 4, !tbaa !10
  %146 = insertelement <4 x i32> poison, i32 %145, i64 0
  %147 = shufflevector <4 x i32> %146, <4 x i32> poison, <4 x i32> zeroinitializer
  %148 = lshr <4 x i32> %147, <i32 24, i32 16, i32 8, i32 0>
  %149 = trunc <4 x i32> %148 to <4 x i8>
  store <4 x i8> %149, ptr %106, align 4, !tbaa !21
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %6, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  br label %150

150:                                              ; preds = %150, %108
  %151 = phi i64 [ 0, %108 ], [ %168, %150 ]
  %152 = phi <4 x i32> [ <i32 0, i32 1, i32 2, i32 3>, %108 ], [ %169, %150 ]
  %153 = lshr exact i64 %151, 2
  %154 = and i64 %153, 1073741823
  %155 = getelementptr inbounds nuw i32, ptr %11, i64 %154
  %156 = load i32, ptr %155, align 4, !tbaa !10
  %157 = insertelement <4 x i32> poison, i32 %156, i64 0
  %158 = shufflevector <4 x i32> %157, <4 x i32> poison, <4 x i32> zeroinitializer
  %159 = shl <4 x i32> %152, splat (i32 3)
  %160 = and <4 x i32> %159, splat (i32 24)
  %161 = xor <4 x i32> %160, splat (i32 24)
  %162 = lshr <4 x i32> %158, %161
  %163 = trunc <4 x i32> %162 to <4 x i8>
  %164 = getelementptr inbounds nuw i8, ptr %8, i64 %151
  store <4 x i8> %163, ptr %164, align 4, !tbaa !21
  %165 = getelementptr inbounds nuw i8, ptr %3, i64 %151
  %166 = load <4 x i8>, ptr %165, align 1, !tbaa !21
  %167 = xor <4 x i8> %166, %163
  store <4 x i8> %167, ptr %165, align 1, !tbaa !21
  %168 = add nuw i64 %151, 4
  %169 = add <4 x i32> %152, splat (i32 4)
  %170 = icmp eq i64 %168, 32
  br i1 %170, label %171, label %150, !llvm.loop !277

171:                                              ; preds = %150
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #39
  %172 = add nuw nsw i64 %109, 1
  %173 = icmp eq i64 %172, %2
  br i1 %173, label %107, label %108, !llvm.loop !278
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 16
  %4 = alloca ptr, align 8
  %5 = alloca [32 x i8], align 16
  %6 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.60, i64 noundef 14) #39
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %143

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %10 = call i64 @strtoll(ptr noundef nonnull %9, ptr noundef nonnull %4, i32 noundef 10)
  %11 = load ptr, ptr %4, align 8, !tbaa !19
  %12 = icmp eq ptr %11, %9
  br i1 %12, label %141, label %13

13:                                               ; preds = %8
  %14 = load i8, ptr %11, align 1, !tbaa !21
  %15 = icmp ne i8 %14, 36
  %16 = add i64 %10, -100000001
  %17 = icmp ult i64 %16, -100000000
  %18 = select i1 %15, i1 true, i1 %17
  br i1 %18, label %141, label %19

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %20, i32 noundef 36) #39
  %22 = icmp eq ptr %21, null
  br i1 %22, label %141, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  %24 = ptrtoint ptr %21 to i64
  %25 = ptrtoint ptr %20 to i64
  %26 = sub i64 %24, %25
  %27 = add i64 %26, 1
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef %27, i1 noundef zeroext false)
  %29 = icmp ugt i64 %26, 32
  br i1 %29, label %30, label %31

30:                                               ; preds = %23
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr nonnull readonly align 1 %20, i64 %26, i1 false)
  br label %68

31:                                               ; preds = %23
  %32 = icmp samesign ugt i64 %26, 15
  br i1 %32, label %33, label %38

33:                                               ; preds = %31
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %34 = getelementptr inbounds nuw i8, ptr %20, i64 %26
  %35 = getelementptr inbounds i8, ptr %34, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %35, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %28, ptr noundef nonnull readonly align 1 dereferenceable(16) %20, i64 16, i1 false)
  %36 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  %37 = getelementptr inbounds i8, ptr %36, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %37, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %68

38:                                               ; preds = %31
  %39 = icmp samesign ugt i64 %26, 7
  br i1 %39, label %40, label %47

40:                                               ; preds = %38
  %41 = load i64, ptr %20, align 1
  %42 = getelementptr inbounds nuw i8, ptr %20, i64 %26
  %43 = getelementptr inbounds i8, ptr %42, i64 -8
  %44 = load i64, ptr %43, align 1
  store i64 %41, ptr %28, align 1
  %45 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  %46 = getelementptr inbounds i8, ptr %45, i64 -8
  store i64 %44, ptr %46, align 1
  br label %68

47:                                               ; preds = %38
  %48 = icmp samesign ugt i64 %26, 3
  br i1 %48, label %49, label %56

49:                                               ; preds = %47
  %50 = load i32, ptr %20, align 1
  %51 = getelementptr inbounds nuw i8, ptr %20, i64 %26
  %52 = getelementptr inbounds i8, ptr %51, i64 -4
  %53 = load i32, ptr %52, align 1
  store i32 %50, ptr %28, align 1
  %54 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  %55 = getelementptr inbounds i8, ptr %54, i64 -4
  store i32 %53, ptr %55, align 1
  br label %68

56:                                               ; preds = %47
  %57 = icmp eq ptr %21, %20
  br i1 %57, label %68, label %58

58:                                               ; preds = %56
  %59 = lshr i64 %26, 1
  %60 = getelementptr inbounds nuw i8, ptr %20, i64 %59
  %61 = load i8, ptr %60, align 1, !tbaa !21
  %62 = getelementptr i8, ptr %11, i64 %26
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = load i8, ptr %20, align 1, !tbaa !21
  store i8 %64, ptr %28, align 1, !tbaa !21
  %65 = getelementptr inbounds nuw i8, ptr %28, i64 %59
  store i8 %61, ptr %65, align 1, !tbaa !21
  %66 = getelementptr i8, ptr %28, i64 %26
  %67 = getelementptr i8, ptr %66, i64 -1
  store i8 %63, ptr %67, align 1, !tbaa !21
  br label %68

68:                                               ; preds = %30, %33, %40, %49, %56, %58
  %69 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  store i8 0, ptr %69, align 1, !tbaa !21
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %28, i64 noundef %10, ptr noundef %5)
  %70 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %71

71:                                               ; preds = %108, %68
  %72 = phi ptr [ %70, %68 ], [ %113, %108 ]
  %73 = phi i64 [ 0, %68 ], [ %114, %108 ]
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 %73
  %75 = load i8, ptr %74, align 1, !tbaa !21
  %76 = zext i8 %75 to i32
  %77 = shl nuw nsw i32 %76, 16
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 1
  %79 = load i8, ptr %78, align 1, !tbaa !21
  %80 = zext i8 %79 to i32
  %81 = shl nuw nsw i32 %80, 8
  %82 = or disjoint i32 %81, %77
  %83 = icmp samesign ult i64 %73, 30
  br i1 %83, label %84, label %89

84:                                               ; preds = %71
  %85 = getelementptr inbounds nuw i8, ptr %74, i64 2
  %86 = load i8, ptr %85, align 1, !tbaa !21
  %87 = zext i8 %86 to i32
  %88 = or disjoint i32 %82, %87
  br label %89

89:                                               ; preds = %84, %71
  %90 = phi i32 [ %88, %84 ], [ %82, %71 ]
  %91 = lshr i32 %90, 18
  %92 = zext nneg i32 %91 to i64
  %93 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %92
  %94 = load i8, ptr %93, align 1, !tbaa !21
  %95 = getelementptr inbounds nuw i8, ptr %72, i64 1
  store i8 %94, ptr %72, align 1, !tbaa !21
  %96 = lshr i32 %90, 12
  %97 = and i32 %96, 63
  %98 = zext nneg i32 %97 to i64
  %99 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %98
  %100 = load i8, ptr %99, align 1, !tbaa !21
  %101 = getelementptr inbounds nuw i8, ptr %72, i64 2
  store i8 %100, ptr %95, align 1, !tbaa !21
  %102 = lshr i32 %90, 6
  %103 = and i32 %102, 63
  %104 = zext nneg i32 %103 to i64
  %105 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %104
  %106 = load i8, ptr %105, align 1, !tbaa !21
  %107 = getelementptr inbounds nuw i8, ptr %72, i64 3
  store i8 %106, ptr %101, align 1, !tbaa !21
  br i1 %83, label %108, label %115

108:                                              ; preds = %89
  %109 = and i32 %90, 63
  %110 = zext nneg i32 %109 to i64
  %111 = getelementptr inbounds nuw i8, ptr @.str.100, i64 %110
  %112 = load i8, ptr %111, align 1, !tbaa !21
  %113 = getelementptr inbounds nuw i8, ptr %72, i64 4
  store i8 %112, ptr %107, align 1, !tbaa !21
  %114 = add nuw nsw i64 %73, 3
  br label %71

115:                                              ; preds = %89
  store i8 61, ptr %107, align 1, !tbaa !21
  %116 = getelementptr inbounds nuw i8, ptr %72, i64 4
  store i8 0, ptr %116, align 1, !tbaa !21
  %117 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %118 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %117) #39
  %119 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %70) #39
  %120 = icmp eq i64 %118, %119
  br i1 %120, label %121, label %139

121:                                              ; preds = %115
  %122 = load i8, ptr %70, align 1, !tbaa !21
  %123 = icmp eq i8 %122, 0
  br i1 %123, label %139, label %127

124:                                              ; preds = %127
  %125 = icmp eq i8 %134, 0
  %126 = zext i1 %125 to i64
  br label %139

127:                                              ; preds = %121, %127
  %128 = phi i8 [ %137, %127 ], [ %122, %121 ]
  %129 = phi i64 [ %135, %127 ], [ 0, %121 ]
  %130 = phi i8 [ %134, %127 ], [ 0, %121 ]
  %131 = getelementptr inbounds nuw i8, ptr %117, i64 %129
  %132 = load i8, ptr %131, align 1, !tbaa !21
  %133 = xor i8 %132, %128
  %134 = or i8 %133, %130
  %135 = add i64 %129, 1
  %136 = getelementptr inbounds nuw i8, ptr %70, i64 %135
  %137 = load i8, ptr %136, align 1, !tbaa !21
  %138 = icmp eq i8 %137, 0
  br i1 %138, label %124, label %127, !llvm.loop !279

139:                                              ; preds = %121, %124, %115
  %140 = phi i64 [ 0, %115 ], [ 1, %121 ], [ %126, %124 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  br label %141

141:                                              ; preds = %139, %19, %8, %13
  %142 = phi i64 [ 0, %8 ], [ 0, %13 ], [ %140, %139 ], [ 0, %19 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br label %143

143:                                              ; preds = %2, %141
  %144 = phi i64 [ %142, %141 ], [ 0, %2 ]
  ret i64 %144
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare dso_local i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #38

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

declare dllimport void @GetCurrentThreadStackLimits(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @SetThreadStackGuarantee(ptr noundef) local_unnamed_addr #9

declare dllimport ptr @AddVectoredExceptionHandler(i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal noundef i32 @broken_access(ptr noundef readonly captures(none) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !280
  %3 = load i32, ptr %2, align 8, !tbaa !284
  %4 = icmp eq i32 %3, -1073741571
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  tail call fastcc void @stack_full() #52
  unreachable

6:                                                ; preds = %1
  ret i32 0
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !19
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.64, i32 noundef 0) #52
  unreachable

4:                                                ; preds = %0
  %5 = tail call ptr @__acrt_iob_func(i32 noundef 1) #39
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.65, ptr noundef %7)
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.64, ptr noundef %9)
  %11 = tail call ptr @__acrt_iob_func(i32 noundef 2) #39
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11)
  tail call void @_Exit(i32 noundef 1) #54
  unreachable
}

declare dllimport ptr @VirtualAlloc(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !19
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !19
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @next_cell(ptr noundef captures(none) %0, i64 noundef range(i64 0, 65536) %1, i1 noundef zeroext %2) unnamed_addr #0 {
  %4 = alloca i8, align 1
  %5 = zext i1 %2 to i8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load ptr, ptr %6, align 8, !tbaa !286
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %14

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = add nuw nsw i64 %1, 4294967295
  %13 = load ptr, ptr %10, align 8, !tbaa !287
  br label %16

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !tbaa !288
  store ptr %15, ptr %6, align 8, !tbaa !286
  br label %104

16:                                               ; preds = %9, %102
  %17 = phi ptr [ %13, %9 ], [ %103, %102 ]
  %18 = icmp eq ptr %17, null
  br i1 %18, label %76, label %19

19:                                               ; preds = %16
  %20 = load ptr, ptr @marks, align 8, !tbaa !30
  %21 = load ptr, ptr @blocks, align 8, !tbaa !32
  %22 = ptrtoint ptr %17 to i64
  %23 = ptrtoint ptr %21 to i64
  %24 = sub i64 %22, %23
  %25 = getelementptr inbounds i64, ptr %20, i64 %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %27 = load i64, ptr %26, align 8, !tbaa !290
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %29 = load i64, ptr %28, align 8, !tbaa !291
  %30 = icmp ult i64 %27, %29
  br i1 %30, label %31, label %76

31:                                               ; preds = %19, %40
  %32 = phi i64 [ %42, %40 ], [ %27, %19 ]
  %33 = lshr i64 %32, 6
  %34 = getelementptr inbounds nuw i64, ptr %25, i64 %33
  %35 = load i64, ptr %34, align 8, !tbaa !22
  %36 = xor i64 %35, -1
  %37 = and i64 %32, 63
  %38 = lshr i64 %36, %37
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %40, label %44

40:                                               ; preds = %31
  %41 = and i64 %32, -64
  %42 = add i64 %41, 64
  %43 = icmp ult i64 %42, %29
  br i1 %43, label %31, label %76

44:                                               ; preds = %31
  %45 = tail call range(i64 0, 65) i64 @llvm.cttz.i64(i64 %38, i1 true)
  %46 = add i64 %45, %32
  %47 = icmp ult i64 %46, %29
  br i1 %47, label %48, label %76

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr %17, i64 40
  br label %50

50:                                               ; preds = %48, %62
  %51 = phi i64 [ %64, %62 ], [ %46, %48 ]
  %52 = lshr i64 %51, 6
  %53 = getelementptr inbounds nuw i64, ptr %25, i64 %52
  %54 = load i64, ptr %53, align 8, !tbaa !22
  %55 = and i64 %51, 63
  %56 = lshr i64 %54, %55
  %57 = icmp eq i64 %56, 0
  br i1 %57, label %62, label %58

58:                                               ; preds = %50
  %59 = tail call range(i64 0, 65) i64 @llvm.cttz.i64(i64 %56, i1 true)
  %60 = add i64 %59, %51
  %61 = tail call i64 @llvm.umin.i64(i64 %60, i64 %29)
  br label %66

62:                                               ; preds = %50
  %63 = and i64 %51, -64
  %64 = add i64 %63, 64
  %65 = icmp ult i64 %64, %29
  br i1 %65, label %50, label %66

66:                                               ; preds = %62, %58
  %67 = phi i64 [ %61, %58 ], [ %29, %62 ]
  store i64 %67, ptr %49, align 8, !tbaa !290
  %68 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %69 = load ptr, ptr %68, align 8, !tbaa !41
  %70 = mul i64 %46, %1
  %71 = getelementptr inbounds nuw i8, ptr %69, i64 %70
  %72 = mul i64 %67, %1
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %73, ptr %74, align 8, !tbaa !47
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 %1
  store ptr %75, ptr %0, align 8, !tbaa !44
  br label %104

76:                                               ; preds = %40, %19, %44, %16
  %77 = load ptr, ptr %11, align 8, !tbaa !292
  %78 = icmp eq ptr %77, null
  br i1 %78, label %81, label %79

79:                                               ; preds = %76
  %80 = load ptr, ptr %77, align 8, !tbaa !293
  store ptr %80, ptr %11, align 8, !tbaa !292
  br label %102

81:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %82 = call fastcc ptr @take_units(i64 noundef 1, ptr noundef %4)
  %83 = udiv i64 %12, %1
  %84 = udiv i64 65536, %1
  store ptr null, ptr %82, align 8, !tbaa !32
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 %83, ptr %85, align 8, !tbaa !22
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  store i64 %1, ptr %86, align 8, !tbaa !22
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 24
  store i64 %84, ptr %87, align 8, !tbaa !22
  %88 = getelementptr inbounds nuw i8, ptr %82, i64 32
  store i64 1, ptr %88, align 8, !tbaa !22
  %89 = getelementptr inbounds nuw i8, ptr %82, i64 40
  store i64 0, ptr %89, align 8, !tbaa !22
  %90 = getelementptr inbounds nuw i8, ptr %82, i64 48
  store i8 %5, ptr %90, align 8, !tbaa !39
  %91 = getelementptr inbounds nuw i8, ptr %82, i64 49
  %92 = getelementptr inbounds nuw i8, ptr %82, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %91, i8 0, i64 7, i1 false)
  %93 = load ptr, ptr @marks, align 8, !tbaa !30
  %94 = load ptr, ptr @blocks, align 8, !tbaa !32
  %95 = ptrtoint ptr %82 to i64
  %96 = ptrtoint ptr %94 to i64
  %97 = sub i64 %95, %96
  %98 = getelementptr inbounds i64, ptr %93, i64 %97
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %98, i8 0, i64 512, i1 false)
  %99 = load ptr, ptr @heap, align 8, !tbaa !19
  %100 = shl i64 %97, 10
  %101 = getelementptr inbounds nuw i8, ptr %99, i64 %100
  store ptr %101, ptr %92, align 8, !tbaa !41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  br label %102

102:                                              ; preds = %81, %79
  %103 = phi ptr [ %82, %81 ], [ %77, %79 ]
  store ptr %103, ptr %10, align 8, !tbaa !287
  br label %16

104:                                              ; preds = %66, %14
  %105 = phi ptr [ %7, %14 ], [ %71, %66 ]
  ret ptr %105
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #39

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #40

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = alloca [8 x %struct.anon], align 16
  %3 = load ptr, ptr @marks, align 8, !tbaa !30
  %4 = load i64, ptr @top, align 8, !tbaa !22
  %5 = shl i64 %4, 9
  tail call void @llvm.memset.p0.i64(ptr align 8 %3, i8 0, i64 %5, i1 false)
  %6 = load i64, ptr @root_count, align 8, !tbaa !22
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %1
  %9 = load ptr, ptr @pending, align 8
  %10 = load i64, ptr @pending_size, align 8
  %11 = load i64, ptr @pending_count, align 8
  %12 = load ptr, ptr @heap, align 8, !tbaa !19
  %13 = ptrtoint ptr %12 to i64
  %14 = shl i64 %4, 16
  %15 = load ptr, ptr @table, align 8
  %16 = load ptr, ptr @blocks, align 8
  %17 = ptrtoint ptr %16 to i64
  br label %22

18:                                               ; preds = %91, %1
  %19 = load ptr, ptr @stack_base, align 8, !tbaa !19
  tail call fastcc void @mark_range(ptr noundef %0, ptr noundef %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %2, i8 0, i64 128, i1 false)
  %20 = load i64, ptr @pending_count, align 8, !tbaa !22
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %97, label %236

22:                                               ; preds = %8, %91
  %23 = phi i64 [ 0, %8 ], [ %95, %91 ]
  %24 = phi i64 [ %11, %8 ], [ %94, %91 ]
  %25 = phi i64 [ %10, %8 ], [ %93, %91 ]
  %26 = phi ptr [ %9, %8 ], [ %92, %91 ]
  %27 = getelementptr inbounds nuw ptr, ptr @roots, i64 %23
  %28 = load ptr, ptr %27, align 8, !tbaa !24
  %29 = load ptr, ptr %28, align 8, !tbaa !180
  %30 = ptrtoint ptr %29 to i64
  %31 = sub i64 %30, %13
  %32 = icmp ult i64 %31, %14
  br i1 %32, label %33, label %91

33:                                               ; preds = %22
  %34 = lshr i64 %31, 16
  %35 = getelementptr inbounds nuw ptr, ptr %15, i64 %34
  %36 = load ptr, ptr %35, align 8, !tbaa !32
  %37 = icmp eq ptr %36, null
  br i1 %37, label %91, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 56
  %40 = load ptr, ptr %39, align 8, !tbaa !41
  %41 = icmp ult ptr %29, %40
  br i1 %41, label %91, label %42

42:                                               ; preds = %38
  %43 = ptrtoint ptr %40 to i64
  %44 = sub nuw i64 %30, %43
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %46 = load i64, ptr %45, align 8, !tbaa !294
  %47 = mul i64 %46, %44
  %48 = lshr i64 %47, 32
  %49 = getelementptr inbounds nuw i8, ptr %36, i64 24
  %50 = load i64, ptr %49, align 8, !tbaa !291
  %51 = icmp ult i64 %48, %50
  br i1 %51, label %52, label %91

52:                                               ; preds = %42
  %53 = ptrtoint ptr %36 to i64
  %54 = sub i64 %53, %17
  %55 = getelementptr inbounds i64, ptr %3, i64 %54
  %56 = lshr i64 %47, 38
  %57 = getelementptr inbounds nuw i64, ptr %55, i64 %56
  %58 = and i64 %48, 63
  %59 = shl nuw i64 1, %58
  %60 = load i64, ptr %57, align 8, !tbaa !22
  %61 = and i64 %60, %59
  %62 = icmp eq i64 %61, 0
  br i1 %62, label %63, label %91

63:                                               ; preds = %52
  %64 = or i64 %60, %59
  store i64 %64, ptr %57, align 8, !tbaa !22
  %65 = getelementptr inbounds nuw i8, ptr %36, i64 48
  %66 = load i8, ptr %65, align 8, !tbaa !295, !range !43, !noundef !73
  %67 = trunc nuw i8 %66 to i1
  br i1 %67, label %68, label %91

68:                                               ; preds = %63
  %69 = icmp eq i64 %24, %25
  br i1 %69, label %70, label %80

70:                                               ; preds = %68
  %71 = icmp eq i64 %24, 0
  %72 = shl i64 %24, 1
  %73 = select i1 %71, i64 4096, i64 %72
  store i64 %73, ptr @pending_size, align 8, !tbaa !22
  %74 = shl i64 %73, 4
  %75 = tail call ptr @realloc(ptr noundef %26, i64 noundef %74) #56
  store ptr %75, ptr @pending, align 8, !tbaa !180
  %76 = icmp eq ptr %75, null
  br i1 %76, label %79, label %77

77:                                               ; preds = %70
  %78 = load ptr, ptr %39, align 8, !tbaa !41
  br label %80

79:                                               ; preds = %70
  tail call fastcc void @out_of_memory() #52
  unreachable

80:                                               ; preds = %77, %68
  %81 = phi ptr [ %75, %77 ], [ %26, %68 ]
  %82 = phi i64 [ %73, %77 ], [ %25, %68 ]
  %83 = phi ptr [ %78, %77 ], [ %40, %68 ]
  %84 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !296
  %86 = mul i64 %85, %48
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 %86
  %88 = getelementptr inbounds nuw %struct.anon.0, ptr %81, i64 %24
  store ptr %87, ptr %88, align 8, !tbaa !297
  %89 = add i64 %24, 1
  store i64 %89, ptr @pending_count, align 8, !tbaa !22
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 8
  store i64 %85, ptr %90, align 8, !tbaa !299
  br label %91

91:                                               ; preds = %22, %33, %38, %42, %52, %63, %80
  %92 = phi ptr [ %26, %22 ], [ %26, %33 ], [ %26, %38 ], [ %26, %42 ], [ %26, %52 ], [ %26, %63 ], [ %81, %80 ]
  %93 = phi i64 [ %25, %22 ], [ %25, %33 ], [ %25, %38 ], [ %25, %42 ], [ %25, %52 ], [ %25, %63 ], [ %82, %80 ]
  %94 = phi i64 [ %24, %22 ], [ %24, %33 ], [ %24, %38 ], [ %24, %42 ], [ %24, %52 ], [ %24, %63 ], [ %89, %80 ]
  %95 = add nuw i64 %23, 1
  %96 = icmp eq i64 %95, %6
  br i1 %96, label %18, label %22, !llvm.loop !300

97:                                               ; preds = %261, %18
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(2400) @runs, i8 0, i64 2400, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(384) @known, i8 0, i64 384, i1 false)
  %98 = load i64, ptr @top, align 8, !tbaa !22
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %234, label %100

100:                                              ; preds = %97
  %101 = load ptr, ptr @table, align 8, !tbaa !34
  br label %102

102:                                              ; preds = %214, %100
  %103 = phi ptr [ %215, %214 ], [ %101, %100 ]
  %104 = phi i64 [ %106, %214 ], [ %98, %100 ]
  %105 = phi i64 [ %216, %214 ], [ 0, %100 ]
  %106 = add i64 %104, -1
  %107 = getelementptr inbounds nuw ptr, ptr %103, i64 %106
  %108 = load ptr, ptr %107, align 8, !tbaa !32
  %109 = load ptr, ptr @blocks, align 8, !tbaa !32
  %110 = getelementptr inbounds nuw %struct.Block, ptr %109, i64 %106
  %111 = icmp eq ptr %108, %110
  br i1 %111, label %112, label %214, !llvm.loop !301

112:                                              ; preds = %102
  %113 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %114 = load i64, ptr %113, align 8, !tbaa !291
  %115 = icmp eq i64 %114, 0
  br i1 %115, label %116, label %120

116:                                              ; preds = %112
  %117 = ptrtoint ptr %108 to i64
  %118 = ptrtoint ptr %109 to i64
  %119 = sub i64 %117, %118
  br label %169

120:                                              ; preds = %112
  %121 = load ptr, ptr @marks, align 8, !tbaa !30
  %122 = ptrtoint ptr %108 to i64
  %123 = ptrtoint ptr %109 to i64
  %124 = sub i64 %122, %123
  %125 = getelementptr inbounds i64, ptr %121, i64 %124
  %126 = add i64 %114, -1
  %127 = lshr i64 %126, 6
  %128 = add nuw nsw i64 %127, 1
  %129 = icmp ult i64 %114, 193
  br i1 %129, label %153, label %130

130:                                              ; preds = %120
  %131 = and i64 %128, 576460752303423484
  %132 = shl i64 %131, 6
  br label %133

133:                                              ; preds = %133, %130
  %134 = phi i64 [ 0, %130 ], [ %147, %133 ]
  %135 = phi <2 x i64> [ zeroinitializer, %130 ], [ %145, %133 ]
  %136 = phi <2 x i64> [ zeroinitializer, %130 ], [ %146, %133 ]
  %137 = shl i64 %134, 3
  %138 = and i64 %137, 2305843009213693920
  %139 = getelementptr inbounds nuw i8, ptr %125, i64 %138
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load <2 x i64>, ptr %139, align 8, !tbaa !22
  %142 = load <2 x i64>, ptr %140, align 8, !tbaa !22
  %143 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %141)
  %144 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %142)
  %145 = add <2 x i64> %143, %135
  %146 = add <2 x i64> %144, %136
  %147 = add nuw i64 %134, 4
  %148 = icmp eq i64 %147, %131
  br i1 %148, label %149, label %133, !llvm.loop !302

149:                                              ; preds = %133
  %150 = add <2 x i64> %146, %145
  %151 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %150)
  %152 = icmp eq i64 %128, %131
  br i1 %152, label %156, label %153

153:                                              ; preds = %120, %149
  %154 = phi i64 [ 0, %120 ], [ %132, %149 ]
  %155 = phi i64 [ 0, %120 ], [ %151, %149 ]
  br label %159

156:                                              ; preds = %159, %149
  %157 = phi i64 [ %151, %149 ], [ %166, %159 ]
  %158 = icmp eq i64 %157, 0
  br i1 %158, label %169, label %191

159:                                              ; preds = %153, %159
  %160 = phi i64 [ %167, %159 ], [ %154, %153 ]
  %161 = phi i64 [ %166, %159 ], [ %155, %153 ]
  %162 = lshr exact i64 %160, 3
  %163 = getelementptr inbounds nuw i8, ptr %125, i64 %162
  %164 = load i64, ptr %163, align 8, !tbaa !22
  %165 = tail call range(i64 0, 65) i64 @llvm.ctpop.i64(i64 %164)
  %166 = add i64 %165, %161
  %167 = add nuw i64 %160, 64
  %168 = icmp ult i64 %167, %114
  br i1 %168, label %159, label %156, !llvm.loop !303

169:                                              ; preds = %116, %156
  %170 = phi i64 [ %119, %116 ], [ %124, %156 ]
  %171 = ashr exact i64 %170, 6
  %172 = getelementptr inbounds nuw i8, ptr %108, i64 32
  %173 = load i64, ptr %172, align 8, !tbaa !304
  %174 = getelementptr inbounds nuw ptr, ptr %103, i64 %171
  %175 = shl i64 %173, 3
  tail call void @llvm.memset.p0.i64(ptr align 8 %174, i8 0, i64 %175, i1 false)
  %176 = icmp ugt i64 %173, 1
  br i1 %176, label %177, label %186

177:                                              ; preds = %169
  %178 = load ptr, ptr @heap, align 8, !tbaa !19
  %179 = shl i64 %170, 10
  %180 = getelementptr inbounds nuw i8, ptr %178, i64 %179
  %181 = shl i64 %173, 16
  %182 = tail call i32 @VirtualFree(ptr noundef %180, i64 noundef %181, i32 noundef 16384) #39
  %183 = load ptr, ptr @usable, align 8, !tbaa !19
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 %171
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %184, i8 0, i64 range(i64 2, 0) %173, i1 false)
  %185 = load ptr, ptr @table, align 8, !tbaa !34
  br label %186

186:                                              ; preds = %177, %169
  %187 = phi ptr [ %185, %177 ], [ %103, %169 ]
  %188 = load i64, ptr @first_free, align 8, !tbaa !22
  %189 = icmp ult i64 %171, %188
  br i1 %189, label %190, label %214, !llvm.loop !301

190:                                              ; preds = %186
  store i64 %171, ptr @first_free, align 8, !tbaa !22
  br label %214, !llvm.loop !301

191:                                              ; preds = %156
  %192 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %193 = load i64, ptr %192, align 8, !tbaa !296
  %194 = mul i64 %193, %157
  %195 = add i64 %194, %105
  %196 = getelementptr inbounds nuw i8, ptr %108, i64 40
  store i64 0, ptr %196, align 8, !tbaa !290
  %197 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %198 = load i64, ptr %197, align 8, !tbaa !294
  %199 = icmp ne i64 %198, 0
  %200 = icmp ult i64 %157, %114
  %201 = and i1 %200, %199
  br i1 %201, label %202, label %214

202:                                              ; preds = %191
  %203 = lshr i64 %193, 3
  %204 = getelementptr inbounds nuw i8, ptr @class_of, i64 %203
  %205 = load i8, ptr %204, align 1, !tbaa !21
  %206 = zext i8 %205 to i64
  %207 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %206
  %208 = getelementptr inbounds nuw i8, ptr %108, i64 48
  %209 = load i8, ptr %208, align 8, !tbaa !295, !range !43, !noundef !73
  %210 = zext nneg i8 %209 to i64
  %211 = getelementptr inbounds nuw %struct.Run, ptr %207, i64 %210
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 24
  %213 = load ptr, ptr %212, align 8, !tbaa !292
  store ptr %213, ptr %108, align 8, !tbaa !293
  store ptr %108, ptr %212, align 8, !tbaa !292
  br label %214

214:                                              ; preds = %202, %191, %190, %186, %102
  %215 = phi ptr [ %103, %102 ], [ %103, %191 ], [ %103, %202 ], [ %187, %190 ], [ %187, %186 ]
  %216 = phi i64 [ %105, %102 ], [ %195, %191 ], [ %195, %202 ], [ %105, %190 ], [ %105, %186 ]
  %217 = icmp eq i64 %106, 0
  br i1 %217, label %218, label %102

218:                                              ; preds = %214
  %219 = load i64, ptr @top, align 8, !tbaa !22
  %220 = lshr i64 %216, 1
  %221 = add nuw i64 %220, 2097152
  %222 = icmp eq i64 %219, 0
  br i1 %222, label %234, label %223

223:                                              ; preds = %218
  %224 = load ptr, ptr @table, align 8, !tbaa !34
  br label %225

225:                                              ; preds = %231, %223
  %226 = phi i64 [ %219, %223 ], [ %232, %231 ]
  %227 = getelementptr ptr, ptr %224, i64 %226
  %228 = getelementptr i8, ptr %227, i64 -8
  %229 = load ptr, ptr %228, align 8, !tbaa !32
  %230 = icmp eq ptr %229, null
  br i1 %230, label %231, label %234

231:                                              ; preds = %225
  %232 = add i64 %226, -1
  store i64 %232, ptr @top, align 8, !tbaa !22
  %233 = icmp eq i64 %232, 0
  br i1 %233, label %234, label %225, !llvm.loop !305

234:                                              ; preds = %225, %231, %97, %218
  %235 = phi i64 [ 2097152, %97 ], [ %221, %218 ], [ %221, %231 ], [ %221, %225 ]
  store i64 0, ptr @allocated, align 8, !tbaa !22
  store i64 %235, ptr @next_collection, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #39
  ret void

236:                                              ; preds = %18, %261
  %237 = phi i64 [ %262, %261 ], [ %20, %18 ]
  %238 = phi i64 [ %263, %261 ], [ 0, %18 ]
  %239 = phi i64 [ %265, %261 ], [ 0, %18 ]
  %240 = getelementptr inbounds nuw %struct.anon, ptr %2, i64 %239
  %241 = load ptr, ptr %240, align 16, !tbaa !297
  %242 = getelementptr inbounds nuw i8, ptr %240, i64 8
  %243 = load i64, ptr %242, align 8, !tbaa !299
  store ptr null, ptr %240, align 16, !tbaa !297
  %244 = icmp eq i64 %237, 0
  br i1 %244, label %253, label %245

245:                                              ; preds = %236
  %246 = load ptr, ptr @pending, align 8, !tbaa !180
  %247 = add i64 %237, -1
  store i64 %247, ptr @pending_count, align 8, !tbaa !22
  %248 = getelementptr inbounds nuw %struct.anon.0, ptr %246, i64 %247
  %249 = load ptr, ptr %248, align 8, !tbaa !297
  store ptr %249, ptr %240, align 16, !tbaa !297
  %250 = getelementptr inbounds nuw i8, ptr %248, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !299
  store i64 %251, ptr %242, align 8, !tbaa !299
  tail call void @llvm.prefetch.p0(ptr %249, i32 0, i32 3, i32 1)
  %252 = add i64 %238, 1
  br label %253

253:                                              ; preds = %245, %236
  %254 = phi i64 [ %247, %245 ], [ 0, %236 ]
  %255 = phi i64 [ %252, %245 ], [ %238, %236 ]
  %256 = icmp eq ptr %241, null
  br i1 %256, label %261, label %257

257:                                              ; preds = %253
  %258 = add i64 %255, -1
  %259 = getelementptr inbounds nuw i8, ptr %241, i64 %243
  tail call fastcc void @mark_range(ptr noundef nonnull %241, ptr noundef nonnull %259)
  %260 = load i64, ptr @pending_count, align 8, !tbaa !22
  br label %261

261:                                              ; preds = %253, %257
  %262 = phi i64 [ %260, %257 ], [ %254, %253 ]
  %263 = phi i64 [ %258, %257 ], [ %255, %253 ]
  %264 = add nuw nsw i64 %239, 1
  %265 = and i64 %264, 7
  %266 = icmp ne i64 %262, 0
  %267 = icmp ne i64 %263, 0
  %268 = select i1 %266, i1 true, i1 %267
  br i1 %268, label %236, label %97, !llvm.loop !306
}

; Function Attrs: nounwind uwtable
define internal fastcc void @mark_range(ptr noundef %0, ptr noundef readnone captures(address) %1) unnamed_addr #6 {
  %3 = ptrtoint ptr %0 to i64
  %4 = add i64 %3, 7
  %5 = and i64 %4, -8
  %6 = inttoptr i64 %5 to ptr
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %8 = icmp ugt ptr %7, %1
  br i1 %8, label %94, label %9

9:                                                ; preds = %2
  %10 = load ptr, ptr @pending, align 8
  %11 = load i64, ptr @pending_size, align 8
  %12 = load i64, ptr @pending_count, align 8
  %13 = load ptr, ptr @heap, align 8, !tbaa !19
  %14 = ptrtoint ptr %13 to i64
  %15 = load i64, ptr @top, align 8, !tbaa !22
  %16 = shl i64 %15, 16
  %17 = load ptr, ptr @table, align 8
  %18 = load ptr, ptr @marks, align 8
  %19 = load ptr, ptr @blocks, align 8
  %20 = ptrtoint ptr %19 to i64
  br label %21

21:                                               ; preds = %9, %88
  %22 = phi ptr [ %7, %9 ], [ %92, %88 ]
  %23 = phi ptr [ %6, %9 ], [ %22, %88 ]
  %24 = phi i64 [ %12, %9 ], [ %91, %88 ]
  %25 = phi i64 [ %11, %9 ], [ %90, %88 ]
  %26 = phi ptr [ %10, %9 ], [ %89, %88 ]
  %27 = load i64, ptr %23, align 8, !tbaa !22
  %28 = sub i64 %27, %14
  %29 = icmp ult i64 %28, %16
  br i1 %29, label %30, label %88

30:                                               ; preds = %21
  %31 = lshr i64 %28, 16
  %32 = getelementptr inbounds nuw ptr, ptr %17, i64 %31
  %33 = load ptr, ptr %32, align 8, !tbaa !32
  %34 = icmp eq ptr %33, null
  br i1 %34, label %88, label %35

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 56
  %37 = load ptr, ptr %36, align 8, !tbaa !41
  %38 = ptrtoint ptr %37 to i64
  %39 = icmp ult i64 %27, %38
  br i1 %39, label %88, label %40

40:                                               ; preds = %35
  %41 = sub nuw i64 %27, %38
  %42 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %43 = load i64, ptr %42, align 8, !tbaa !294
  %44 = mul i64 %43, %41
  %45 = lshr i64 %44, 32
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %47 = load i64, ptr %46, align 8, !tbaa !291
  %48 = icmp ult i64 %45, %47
  br i1 %48, label %49, label %88

49:                                               ; preds = %40
  %50 = ptrtoint ptr %33 to i64
  %51 = sub i64 %50, %20
  %52 = getelementptr inbounds i64, ptr %18, i64 %51
  %53 = lshr i64 %44, 38
  %54 = getelementptr inbounds nuw i64, ptr %52, i64 %53
  %55 = and i64 %45, 63
  %56 = shl nuw i64 1, %55
  %57 = load i64, ptr %54, align 8, !tbaa !22
  %58 = and i64 %57, %56
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %60, label %88

60:                                               ; preds = %49
  %61 = or i64 %57, %56
  store i64 %61, ptr %54, align 8, !tbaa !22
  %62 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %63 = load i8, ptr %62, align 8, !tbaa !295, !range !43, !noundef !73
  %64 = trunc nuw i8 %63 to i1
  br i1 %64, label %65, label %88

65:                                               ; preds = %60
  %66 = icmp eq i64 %24, %25
  br i1 %66, label %67, label %77

67:                                               ; preds = %65
  %68 = icmp eq i64 %24, 0
  %69 = shl i64 %24, 1
  %70 = select i1 %68, i64 4096, i64 %69
  store i64 %70, ptr @pending_size, align 8, !tbaa !22
  %71 = shl i64 %70, 4
  %72 = tail call ptr @realloc(ptr noundef %26, i64 noundef %71) #56
  store ptr %72, ptr @pending, align 8, !tbaa !180
  %73 = icmp eq ptr %72, null
  br i1 %73, label %76, label %74

74:                                               ; preds = %67
  %75 = load ptr, ptr %36, align 8, !tbaa !41
  br label %77

76:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #52
  unreachable

77:                                               ; preds = %74, %65
  %78 = phi ptr [ %72, %74 ], [ %26, %65 ]
  %79 = phi i64 [ %70, %74 ], [ %25, %65 ]
  %80 = phi ptr [ %75, %74 ], [ %37, %65 ]
  %81 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %82 = load i64, ptr %81, align 8, !tbaa !296
  %83 = mul i64 %82, %45
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 %83
  %85 = getelementptr inbounds nuw %struct.anon.0, ptr %78, i64 %24
  store ptr %84, ptr %85, align 8, !tbaa !297
  %86 = add i64 %24, 1
  store i64 %86, ptr @pending_count, align 8, !tbaa !22
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 8
  store i64 %82, ptr %87, align 8, !tbaa !299
  br label %88

88:                                               ; preds = %21, %30, %35, %40, %49, %60, %77
  %89 = phi ptr [ %26, %21 ], [ %26, %30 ], [ %26, %35 ], [ %26, %40 ], [ %26, %49 ], [ %26, %60 ], [ %78, %77 ]
  %90 = phi i64 [ %25, %21 ], [ %25, %30 ], [ %25, %35 ], [ %25, %40 ], [ %25, %49 ], [ %25, %60 ], [ %79, %77 ]
  %91 = phi i64 [ %24, %21 ], [ %24, %30 ], [ %24, %35 ], [ %24, %40 ], [ %24, %49 ], [ %24, %60 ], [ %86, %77 ]
  %92 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %93 = icmp ugt ptr %92, %1
  br i1 %93, label %94, label %21, !llvm.loop !307

94:                                               ; preds = %88, %2
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @llvm.prefetch.p0(ptr readonly captures(none), i32 immarg, i32 immarg, i32 immarg) #41

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #11

declare dllimport i32 @VirtualFree(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @take_units(i64 noundef range(i64 0, 281474976710656) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #6 {
  %3 = load i64, ptr @top, align 8, !tbaa !22
  %4 = load i64, ptr @first_free, align 8, !tbaa !22
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %16

6:                                                ; preds = %2
  %7 = load ptr, ptr @table, align 8, !tbaa !34
  br label %8

8:                                                ; preds = %6, %13
  %9 = phi i64 [ %4, %6 ], [ %14, %13 ]
  %10 = getelementptr inbounds nuw ptr, ptr %7, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !32
  %12 = icmp eq ptr %11, null
  br i1 %12, label %16, label %13

13:                                               ; preds = %8
  %14 = add i64 %9, 1
  store i64 %14, ptr @first_free, align 8, !tbaa !22
  %15 = icmp eq i64 %14, %3
  br i1 %15, label %23, label %8, !llvm.loop !308

16:                                               ; preds = %8, %2
  %17 = phi i64 [ %4, %2 ], [ %9, %8 ]
  %18 = icmp ne i64 %0, 0
  %19 = icmp ult i64 %17, %3
  %20 = and i1 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %16
  %22 = load ptr, ptr @table, align 8
  br label %30

23:                                               ; preds = %13, %50, %47, %16
  %24 = phi i64 [ %17, %16 ], [ %3, %47 ], [ %52, %50 ], [ %3, %13 ]
  %25 = tail call i64 @llvm.umin.i64(i64 %24, i64 %3)
  store i8 1, ptr %1, align 1, !tbaa !39
  %26 = icmp eq i64 %0, 0
  br i1 %26, label %62, label %27

27:                                               ; preds = %23
  %28 = load i64, ptr @ready, align 8, !tbaa !22
  %29 = load ptr, ptr @usable, align 8
  br label %57

30:                                               ; preds = %21, %50
  %31 = phi i64 [ %17, %21 ], [ %52, %50 ]
  %32 = phi i64 [ 0, %21 ], [ %53, %50 ]
  %33 = add i64 %31, %32
  %34 = icmp ult i64 %33, %3
  br i1 %34, label %35, label %50

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw ptr, ptr %22, i64 %33
  %37 = load ptr, ptr %36, align 8, !tbaa !32
  %38 = icmp eq ptr %37, null
  br i1 %38, label %50, label %39

39:                                               ; preds = %35
  %40 = add nuw i64 %33, 1
  %41 = icmp ult i64 %40, %3
  br i1 %41, label %42, label %50

42:                                               ; preds = %39, %47
  %43 = phi i64 [ %48, %47 ], [ %40, %39 ]
  %44 = getelementptr inbounds nuw ptr, ptr %22, i64 %43
  %45 = load ptr, ptr %44, align 8, !tbaa !32
  %46 = icmp eq ptr %45, null
  br i1 %46, label %50, label %47

47:                                               ; preds = %42
  %48 = add nuw i64 %43, 1
  %49 = icmp ult i64 %48, %3
  br i1 %49, label %42, label %23, !llvm.loop !309

50:                                               ; preds = %42, %39, %30, %35
  %51 = phi i64 [ %32, %30 ], [ %32, %35 ], [ -1, %39 ], [ -1, %42 ]
  %52 = phi i64 [ %31, %30 ], [ %31, %35 ], [ %40, %39 ], [ %43, %42 ]
  %53 = add i64 %51, 1
  %54 = icmp ult i64 %53, %0
  %55 = icmp ult i64 %52, %3
  %56 = and i1 %54, %55
  br i1 %56, label %30, label %23, !llvm.loop !310

57:                                               ; preds = %27, %65
  %58 = phi i1 [ true, %27 ], [ %69, %65 ]
  %59 = phi i64 [ 0, %27 ], [ %71, %65 ]
  %60 = add nuw i64 %59, %25
  %61 = icmp ult i64 %60, %28
  br i1 %61, label %65, label %62

62:                                               ; preds = %57, %65, %23
  %63 = load ptr, ptr @blocks, align 8, !tbaa !32
  %64 = getelementptr inbounds nuw %struct.Block, ptr %63, i64 %25
  tail call fastcc void @own(ptr noundef %64, i64 noundef %25, i64 noundef %0)
  ret ptr %64

65:                                               ; preds = %57
  %66 = getelementptr inbounds nuw i8, ptr %29, i64 %60
  %67 = load i8, ptr %66, align 1, !tbaa !21
  %68 = icmp eq i8 %67, 0
  %69 = and i1 %68, %58
  %70 = zext i1 %69 to i8
  store i8 %70, ptr %1, align 1, !tbaa !39
  %71 = add nuw nsw i64 %59, 1
  %72 = icmp eq i64 %71, %0
  br i1 %72, label %62, label %57, !llvm.loop !311
}

; Function Attrs: nounwind uwtable
define internal fastcc void @own(ptr noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #6 {
  %4 = add i64 %2, %1
  %5 = load i64, ptr @heap_units, align 8, !tbaa !22
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr @ready, align 8, !tbaa !22
  %9 = icmp ugt i64 %4, %8
  br i1 %9, label %15, label %11

10:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #52
  unreachable

11:                                               ; preds = %44, %7
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %96, label %13

13:                                               ; preds = %11
  %14 = load ptr, ptr @usable, align 8, !tbaa !19
  br label %48

15:                                               ; preds = %7, %44
  %16 = phi i64 [ %46, %44 ], [ %8, %7 ]
  %17 = load ptr, ptr @table, align 8, !tbaa !34
  %18 = getelementptr inbounds nuw ptr, ptr %17, i64 %16
  %19 = tail call ptr @VirtualAlloc(ptr noundef %18, i64 noundef 65536, i32 noundef 4096, i32 noundef 4) #39
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %15
  tail call fastcc void @out_of_memory() #52
  unreachable

22:                                               ; preds = %15
  %23 = load ptr, ptr @usable, align 8, !tbaa !19
  %24 = load i64, ptr @ready, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %24
  %26 = tail call ptr @VirtualAlloc(ptr noundef %25, i64 noundef 8192, i32 noundef 4096, i32 noundef 4) #39
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %29

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #52
  unreachable

29:                                               ; preds = %22
  %30 = load ptr, ptr @blocks, align 8, !tbaa !32
  %31 = load i64, ptr @ready, align 8, !tbaa !22
  %32 = getelementptr inbounds nuw %struct.Block, ptr %30, i64 %31
  %33 = tail call ptr @VirtualAlloc(ptr noundef %32, i64 noundef 524288, i32 noundef 4096, i32 noundef 4) #39
  %34 = icmp eq ptr %33, null
  br i1 %34, label %35, label %36

35:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #52
  unreachable

36:                                               ; preds = %29
  %37 = load ptr, ptr @marks, align 8, !tbaa !30
  %38 = load i64, ptr @ready, align 8, !tbaa !22
  %39 = shl i64 %38, 9
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 %39
  %41 = tail call ptr @VirtualAlloc(ptr noundef %40, i64 noundef 4194304, i32 noundef 4096, i32 noundef 4) #39
  %42 = icmp eq ptr %41, null
  br i1 %42, label %43, label %44

43:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #52
  unreachable

44:                                               ; preds = %36
  %45 = load i64, ptr @ready, align 8, !tbaa !22
  %46 = add i64 %45, 8192
  store i64 %46, ptr @ready, align 8, !tbaa !22
  %47 = icmp ugt i64 %4, %46
  br i1 %47, label %15, label %11, !llvm.loop !312

48:                                               ; preds = %13, %92
  %49 = phi ptr [ %93, %92 ], [ %14, %13 ]
  %50 = phi i64 [ %94, %92 ], [ 0, %13 ]
  %51 = getelementptr i8, ptr %49, i64 %1
  br label %70

52:                                               ; preds = %92
  %53 = load ptr, ptr @table, align 8, !tbaa !34
  %54 = getelementptr ptr, ptr %53, i64 %1
  %55 = icmp ult i64 %2, 4
  br i1 %55, label %68, label %56

56:                                               ; preds = %52
  %57 = and i64 %2, -4
  %58 = insertelement <2 x ptr> poison, ptr %0, i64 0
  %59 = shufflevector <2 x ptr> %58, <2 x ptr> poison, <2 x i32> zeroinitializer
  br label %60

60:                                               ; preds = %60, %56
  %61 = phi i64 [ 0, %56 ], [ %64, %60 ]
  %62 = getelementptr ptr, ptr %54, i64 %61
  %63 = getelementptr i8, ptr %62, i64 16
  store <2 x ptr> %59, ptr %62, align 8, !tbaa !32
  store <2 x ptr> %59, ptr %63, align 8, !tbaa !32
  %64 = add nuw i64 %61, 4
  %65 = icmp eq i64 %64, %57
  br i1 %65, label %66, label %60, !llvm.loop !313

66:                                               ; preds = %60
  %67 = icmp eq i64 %2, %57
  br i1 %67, label %96, label %68

68:                                               ; preds = %52, %66
  %69 = phi i64 [ 0, %52 ], [ %57, %66 ]
  br label %99

70:                                               ; preds = %48, %75
  %71 = phi i64 [ %50, %48 ], [ %76, %75 ]
  %72 = getelementptr i8, ptr %51, i64 %71
  %73 = load i8, ptr %72, align 1, !tbaa !21
  %74 = icmp eq i8 %73, 0
  br i1 %74, label %75, label %78

75:                                               ; preds = %70
  %76 = add nuw i64 %71, 1
  store i8 1, ptr %72, align 1, !tbaa !21
  %77 = icmp ult i64 %76, %2
  br i1 %77, label %70, label %78, !llvm.loop !314

78:                                               ; preds = %75, %70
  %79 = phi i64 [ %76, %75 ], [ %71, %70 ]
  %80 = icmp ugt i64 %79, %50
  br i1 %80, label %81, label %92

81:                                               ; preds = %78
  %82 = load ptr, ptr @heap, align 8, !tbaa !19
  %83 = add i64 %50, %1
  %84 = shl i64 %83, 16
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 %84
  %86 = sub nuw i64 %79, %50
  %87 = shl i64 %86, 16
  %88 = tail call ptr @VirtualAlloc(ptr noundef %85, i64 noundef %87, i32 noundef 4096, i32 noundef 4) #39
  %89 = icmp eq ptr %88, null
  %90 = load ptr, ptr @usable, align 8, !tbaa !19
  br i1 %89, label %91, label %92

91:                                               ; preds = %81
  tail call fastcc void @out_of_memory() #52
  unreachable

92:                                               ; preds = %81, %78
  %93 = phi ptr [ %90, %81 ], [ %49, %78 ]
  %94 = add i64 %79, 1
  %95 = icmp ult i64 %94, %2
  br i1 %95, label %48, label %52, !llvm.loop !315

96:                                               ; preds = %99, %66, %11
  %97 = load i64, ptr @top, align 8, !tbaa !22
  %98 = icmp ugt i64 %4, %97
  br i1 %98, label %104, label %105

99:                                               ; preds = %68, %99
  %100 = phi i64 [ %102, %99 ], [ %69, %68 ]
  %101 = getelementptr ptr, ptr %54, i64 %100
  store ptr %0, ptr %101, align 8, !tbaa !32
  %102 = add nuw i64 %100, 1
  %103 = icmp eq i64 %102, %2
  br i1 %103, label %96, label %99, !llvm.loop !316

104:                                              ; preds = %96
  store i64 %4, ptr @top, align 8, !tbaa !22
  br label %105

105:                                              ; preds = %104, %96
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #42

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #43

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #43

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i32 @compare_rest(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #44 {
  %3 = load i8, ptr %0, align 1, !tbaa !21
  %4 = zext i8 %3 to i32
  %5 = load i8, ptr %1, align 1, !tbaa !21
  %6 = zext i8 %5 to i32
  %7 = sub nsw i32 %4, %6
  %8 = icmp eq i8 %3, %5
  %9 = icmp ne i8 %5, 0
  %10 = and i1 %8, %9
  br i1 %10, label %11, label %180

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %13 = load i8, ptr %12, align 1, !tbaa !21
  %14 = zext i8 %13 to i32
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %16 = load i8, ptr %15, align 1, !tbaa !21
  %17 = zext i8 %16 to i32
  %18 = sub nsw i32 %14, %17
  %19 = icmp eq i8 %13, %16
  %20 = icmp ne i8 %16, 0
  %21 = and i1 %19, %20
  br i1 %21, label %22, label %180

22:                                               ; preds = %11
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 2
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = zext i8 %24 to i32
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %27 = load i8, ptr %26, align 1, !tbaa !21
  %28 = zext i8 %27 to i32
  %29 = sub nsw i32 %25, %28
  %30 = icmp eq i8 %24, %27
  %31 = icmp ne i8 %27, 0
  %32 = and i1 %30, %31
  br i1 %32, label %33, label %180

33:                                               ; preds = %22
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3
  %35 = load i8, ptr %34, align 1, !tbaa !21
  %36 = zext i8 %35 to i32
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %38 = load i8, ptr %37, align 1, !tbaa !21
  %39 = zext i8 %38 to i32
  %40 = sub nsw i32 %36, %39
  %41 = icmp eq i8 %35, %38
  %42 = icmp ne i8 %38, 0
  %43 = and i1 %41, %42
  br i1 %43, label %44, label %180

44:                                               ; preds = %33
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %46 = load i8, ptr %45, align 1, !tbaa !21
  %47 = zext i8 %46 to i32
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %49 = load i8, ptr %48, align 1, !tbaa !21
  %50 = zext i8 %49 to i32
  %51 = sub nsw i32 %47, %50
  %52 = icmp eq i8 %46, %49
  %53 = icmp ne i8 %49, 0
  %54 = and i1 %52, %53
  br i1 %54, label %55, label %180

55:                                               ; preds = %44
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 5
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = zext i8 %57 to i32
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %60 = load i8, ptr %59, align 1, !tbaa !21
  %61 = zext i8 %60 to i32
  %62 = sub nsw i32 %58, %61
  %63 = icmp eq i8 %57, %60
  %64 = icmp ne i8 %60, 0
  %65 = and i1 %63, %64
  br i1 %65, label %66, label %180

66:                                               ; preds = %55
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 6
  %68 = load i8, ptr %67, align 1, !tbaa !21
  %69 = zext i8 %68 to i32
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %71 = load i8, ptr %70, align 1, !tbaa !21
  %72 = zext i8 %71 to i32
  %73 = sub nsw i32 %69, %72
  %74 = icmp eq i8 %68, %71
  %75 = icmp ne i8 %71, 0
  %76 = and i1 %74, %75
  br i1 %76, label %77, label %180

77:                                               ; preds = %66
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 7
  %79 = load i8, ptr %78, align 1, !tbaa !21
  %80 = zext i8 %79 to i32
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %82 = load i8, ptr %81, align 1, !tbaa !21
  %83 = zext i8 %82 to i32
  %84 = sub nsw i32 %80, %83
  %85 = icmp eq i8 %79, %82
  %86 = icmp ne i8 %82, 0
  %87 = and i1 %85, %86
  br i1 %87, label %88, label %180

88:                                               ; preds = %77
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %90 = load i8, ptr %89, align 1, !tbaa !21
  %91 = zext i8 %90 to i32
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %93 = load i8, ptr %92, align 1, !tbaa !21
  %94 = zext i8 %93 to i32
  %95 = sub nsw i32 %91, %94
  %96 = icmp eq i8 %90, %93
  %97 = icmp ne i8 %93, 0
  %98 = and i1 %96, %97
  br i1 %98, label %99, label %180

99:                                               ; preds = %88
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 9
  %101 = load i8, ptr %100, align 1, !tbaa !21
  %102 = zext i8 %101 to i32
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %104 = load i8, ptr %103, align 1, !tbaa !21
  %105 = zext i8 %104 to i32
  %106 = sub nsw i32 %102, %105
  %107 = icmp eq i8 %101, %104
  %108 = icmp ne i8 %104, 0
  %109 = and i1 %107, %108
  br i1 %109, label %110, label %180

110:                                              ; preds = %99
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 10
  %112 = load i8, ptr %111, align 1, !tbaa !21
  %113 = zext i8 %112 to i32
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %115 = load i8, ptr %114, align 1, !tbaa !21
  %116 = zext i8 %115 to i32
  %117 = sub nsw i32 %113, %116
  %118 = icmp eq i8 %112, %115
  %119 = icmp ne i8 %115, 0
  %120 = and i1 %118, %119
  br i1 %120, label %121, label %180

121:                                              ; preds = %110
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 11
  %123 = load i8, ptr %122, align 1, !tbaa !21
  %124 = zext i8 %123 to i32
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %126 = load i8, ptr %125, align 1, !tbaa !21
  %127 = zext i8 %126 to i32
  %128 = sub nsw i32 %124, %127
  %129 = icmp eq i8 %123, %126
  %130 = icmp ne i8 %126, 0
  %131 = and i1 %129, %130
  br i1 %131, label %132, label %180

132:                                              ; preds = %121
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %134 = load i8, ptr %133, align 1, !tbaa !21
  %135 = zext i8 %134 to i32
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %137 = load i8, ptr %136, align 1, !tbaa !21
  %138 = zext i8 %137 to i32
  %139 = sub nsw i32 %135, %138
  %140 = icmp eq i8 %134, %137
  %141 = icmp ne i8 %137, 0
  %142 = and i1 %140, %141
  br i1 %142, label %143, label %180

143:                                              ; preds = %132
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 13
  %145 = load i8, ptr %144, align 1, !tbaa !21
  %146 = zext i8 %145 to i32
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %148 = load i8, ptr %147, align 1, !tbaa !21
  %149 = zext i8 %148 to i32
  %150 = sub nsw i32 %146, %149
  %151 = icmp eq i8 %145, %148
  %152 = icmp ne i8 %148, 0
  %153 = and i1 %151, %152
  br i1 %153, label %154, label %180

154:                                              ; preds = %143
  %155 = getelementptr inbounds nuw i8, ptr %0, i64 14
  %156 = load i8, ptr %155, align 1, !tbaa !21
  %157 = zext i8 %156 to i32
  %158 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %159 = load i8, ptr %158, align 1, !tbaa !21
  %160 = zext i8 %159 to i32
  %161 = sub nsw i32 %157, %160
  %162 = icmp eq i8 %156, %159
  %163 = icmp ne i8 %159, 0
  %164 = and i1 %162, %163
  br i1 %164, label %165, label %180

165:                                              ; preds = %154
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 15
  %167 = load i8, ptr %166, align 1, !tbaa !21
  %168 = zext i8 %167 to i32
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %170 = load i8, ptr %169, align 1, !tbaa !21
  %171 = zext i8 %170 to i32
  %172 = sub nsw i32 %168, %171
  %173 = icmp eq i8 %167, %170
  %174 = icmp ne i8 %170, 0
  %175 = and i1 %173, %174
  br i1 %175, label %176, label %180

176:                                              ; preds = %165
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %179 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %177, ptr noundef nonnull dereferenceable(1) %178) #39
  br label %180

180:                                              ; preds = %2, %11, %22, %33, %44, %55, %66, %77, %88, %99, %110, %121, %132, %143, %154, %165, %176
  %181 = phi i32 [ %179, %176 ], [ %7, %2 ], [ %18, %11 ], [ %29, %22 ], [ %40, %33 ], [ %51, %44 ], [ %62, %55 ], [ %73, %66 ], [ %84, %77 ], [ %95, %88 ], [ %106, %99 ], [ %117, %110 ], [ %128, %121 ], [ %139, %132 ], [ %150, %143 ], [ %161, %154 ], [ %172, %165 ]
  ret i32 %181
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @count_letters(ptr dead_on_unwind noalias nonnull writable sret(%struct.Known) align 8 captures(none) %0, ptr noundef %1) unnamed_addr #45 {
  %3 = load i8, ptr %1, align 1, !tbaa !21
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %15, label %5

5:                                                ; preds = %2, %5
  %6 = phi i8 [ %13, %5 ], [ %3, %2 ]
  %7 = phi ptr [ %12, %5 ], [ %1, %2 ]
  %8 = phi i64 [ %11, %5 ], [ 0, %2 ]
  %9 = icmp sgt i8 %6, -65
  %10 = zext i1 %9 to i64
  %11 = add nuw nsw i64 %8, %10
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %13 = load i8, ptr %12, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %15, label %5, !llvm.loop !317

15:                                               ; preds = %5, %2
  %16 = phi i64 [ 0, %2 ], [ %11, %5 ]
  %17 = phi ptr [ %1, %2 ], [ %12, %5 ]
  store ptr %1, ptr %0, align 8, !tbaa !64
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %16, ptr %18, align 8, !tbaa !70
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %20 = ptrtoint ptr %17 to i64
  %21 = ptrtoint ptr %1 to i64
  %22 = sub i64 %20, %21
  %23 = icmp eq i64 %16, %22
  %24 = zext i1 %23 to i8
  store i8 %24, ptr %19, align 8, !tbaa !72
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 17
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %25, i8 0, i64 7, i1 false)
  %26 = icmp samesign ugt i64 %16, 16
  br i1 %26, label %27, label %31

27:                                               ; preds = %15
  %28 = lshr i64 %21, 4
  %29 = and i64 %28, 15
  %30 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %30, ptr noundef nonnull align 8 dereferenceable(24) %0, i64 24, i1 false), !tbaa.struct !69
  br label %31

31:                                               ; preds = %27, %15
  ret void
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.70, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #52
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @give_back(ptr noundef %0) unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %55, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr @table, align 8, !tbaa !34
  %5 = load ptr, ptr @heap, align 8, !tbaa !19
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = lshr i64 %8, 16
  %10 = getelementptr inbounds nuw ptr, ptr %4, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !32
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !294
  %14 = icmp eq i64 %13, 0
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %16 = load i64, ptr %15, align 8, !tbaa !296
  br i1 %14, label %17, label %41

17:                                               ; preds = %3
  %18 = load i64, ptr @allocated, align 8, !tbaa !22
  %19 = tail call i64 @llvm.usub.sat.i64(i64 %18, i64 %16)
  store i64 %19, ptr @allocated, align 8, !tbaa !22
  %20 = load ptr, ptr @blocks, align 8, !tbaa !32
  %21 = ptrtoint ptr %11 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = ashr exact i64 %23, 6
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %26 = load i64, ptr %25, align 8, !tbaa !304
  %27 = getelementptr inbounds nuw ptr, ptr %4, i64 %24
  %28 = shl i64 %26, 3
  tail call void @llvm.memset.p0.i64(ptr align 8 %27, i8 0, i64 %28, i1 false)
  %29 = icmp ugt i64 %26, 1
  br i1 %29, label %30, label %37

30:                                               ; preds = %17
  %31 = shl i64 %23, 10
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 %31
  %33 = shl i64 %26, 16
  %34 = tail call i32 @VirtualFree(ptr noundef %32, i64 noundef %33, i32 noundef 16384) #39
  %35 = load ptr, ptr @usable, align 8, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %36, i8 0, i64 range(i64 2, 0) %26, i1 false)
  br label %37

37:                                               ; preds = %30, %17
  %38 = load i64, ptr @first_free, align 8, !tbaa !22
  %39 = icmp ult i64 %24, %38
  br i1 %39, label %40, label %55

40:                                               ; preds = %37
  store i64 %24, ptr @first_free, align 8, !tbaa !22
  br label %55

41:                                               ; preds = %3
  %42 = lshr i64 %16, 3
  %43 = getelementptr inbounds nuw i8, ptr @class_of, i64 %42
  %44 = load i8, ptr %43, align 1, !tbaa !21
  %45 = zext i8 %44 to i64
  %46 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %45
  %47 = getelementptr inbounds nuw i8, ptr %11, i64 48
  %48 = load i8, ptr %47, align 8, !tbaa !295, !range !43, !noundef !73
  %49 = zext nneg i8 %48 to i64
  %50 = getelementptr inbounds nuw %struct.Run, ptr %46, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load ptr, ptr %51, align 8, !tbaa !286
  store ptr %52, ptr %0, align 8, !tbaa !288
  store ptr %0, ptr %51, align 8, !tbaa !286
  %53 = load i64, ptr @allocated, align 8, !tbaa !22
  %54 = tail call i64 @llvm.usub.sat.i64(i64 %53, i64 %16)
  store i64 %54, ptr @allocated, align 8, !tbaa !22
  br label %55

55:                                               ; preds = %40, %37, %41, %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @enlarge(ptr noundef nonnull %0, i64 noundef range(i64 0, 34359738361) %1, i64 noundef range(i64 0, 34359738361) %2, i1 noundef zeroext %3) unnamed_addr #0 {
  %5 = icmp samesign ugt i64 %2, 8256
  br i1 %5, label %6, label %88

6:                                                ; preds = %4
  %7 = load ptr, ptr @table, align 8, !tbaa !34
  %8 = load ptr, ptr @heap, align 8, !tbaa !19
  %9 = ptrtoint ptr %0 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = sub i64 %9, %10
  %12 = lshr i64 %11, 16
  %13 = getelementptr inbounds nuw ptr, ptr %7, i64 %12
  %14 = load ptr, ptr %13, align 8, !tbaa !32
  %15 = add nuw nsw i64 %2, 1
  %16 = add nuw nsw i64 %2, 67584
  %17 = lshr i64 %16, 16
  %18 = load ptr, ptr @blocks, align 8, !tbaa !32
  %19 = ptrtoint ptr %14 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = ashr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !294
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %26, label %88

26:                                               ; preds = %6
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !304
  %29 = add i64 %28, %22
  %30 = sub i64 %17, %28
  %31 = icmp eq i64 %17, %28
  br i1 %31, label %53, label %32

32:                                               ; preds = %26
  %33 = load i64, ptr @top, align 8, !tbaa !22
  br label %34

34:                                               ; preds = %42, %32
  %35 = phi i64 [ 0, %32 ], [ %43, %42 ]
  %36 = add i64 %35, %29
  %37 = icmp ult i64 %36, %33
  br i1 %37, label %38, label %42

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw ptr, ptr %7, i64 %36
  %40 = load ptr, ptr %39, align 8, !tbaa !32
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %88

42:                                               ; preds = %38, %34
  %43 = add nuw i64 %35, 1
  %44 = icmp eq i64 %43, %30
  br i1 %44, label %45, label %34, !llvm.loop !318

45:                                               ; preds = %42
  %46 = load i64, ptr @ready, align 8, !tbaa !22
  %47 = load ptr, ptr @usable, align 8
  br label %48

48:                                               ; preds = %45, %62
  %49 = phi i1 [ true, %45 ], [ %66, %62 ]
  %50 = phi i64 [ 0, %45 ], [ %67, %62 ]
  %51 = add nuw i64 %50, %29
  %52 = icmp ult i64 %51, %46
  br i1 %52, label %62, label %53

53:                                               ; preds = %48, %62, %26
  %54 = phi i1 [ true, %26 ], [ %66, %62 ], [ %49, %48 ]
  tail call fastcc void @own(ptr noundef %14, i64 noundef %29, i64 noundef %30)
  %55 = load ptr, ptr @heap, align 8, !tbaa !19
  %56 = load i64, ptr %27, align 8, !tbaa !304
  %57 = add i64 %56, %22
  %58 = shl i64 %57, 16
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 %58
  %60 = xor i1 %3, true
  %61 = select i1 %60, i1 true, i1 %54
  br i1 %61, label %71, label %69

62:                                               ; preds = %48
  %63 = getelementptr inbounds nuw i8, ptr %47, i64 %51
  %64 = load i8, ptr %63, align 1, !tbaa !21
  %65 = icmp eq i8 %64, 0
  %66 = and i1 %49, %65
  %67 = add nuw i64 %50, 1
  %68 = icmp eq i64 %67, %30
  br i1 %68, label %53, label %48, !llvm.loop !319

69:                                               ; preds = %53
  %70 = shl i64 %30, 16
  tail call void @llvm.memset.p0.i64(ptr align 1 %59, i8 0, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %69, %53
  br i1 %3, label %72, label %82

72:                                               ; preds = %71
  %73 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %74 = load ptr, ptr %73, align 8, !tbaa !41
  %75 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !296
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 %76
  %78 = ptrtoint ptr %59 to i64
  %79 = ptrtoint ptr %74 to i64
  %80 = add i64 %76, %79
  %81 = sub i64 %78, %80
  tail call void @llvm.memset.p0.i64(ptr align 1 %77, i8 0, i64 %81, i1 false)
  br label %82

82:                                               ; preds = %71, %72
  %83 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %84 = load i64, ptr %83, align 8, !tbaa !296
  %85 = sub i64 %15, %84
  %86 = load i64, ptr @allocated, align 8, !tbaa !22
  %87 = add i64 %85, %86
  store i64 %87, ptr @allocated, align 8, !tbaa !22
  store i64 %17, ptr %27, align 8, !tbaa !304
  store i64 %15, ptr %83, align 8, !tbaa !296
  br label %92

88:                                               ; preds = %38, %6, %4
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef zeroext %3)
  %90 = icmp eq i64 %1, 0
  br i1 %90, label %92, label %91

91:                                               ; preds = %88
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %89, ptr nonnull align 1 %0, i64 %1, i1 false)
  br label %92

92:                                               ; preds = %82, %88, %91
  %93 = phi ptr [ %0, %82 ], [ %89, %91 ], [ %89, %88 ]
  ret ptr %93
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc ptr @case_line(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #24 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #39
  %6 = tail call i64 @llvm.abs.i64(i64 %2, i1 false)
  br label %7

7:                                                ; preds = %7, %3
  %8 = phi i64 [ 0, %3 ], [ %13, %7 ]
  %9 = phi i64 [ %6, %3 ], [ %15, %7 ]
  %10 = urem i64 %9, 10
  %11 = trunc nuw nsw i64 %10 to i8
  %12 = or disjoint i8 %11, 48
  %13 = add i64 %8, 1
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 %8
  store i8 %12, ptr %14, align 1, !tbaa !21
  %15 = udiv i64 %9, 10
  %16 = icmp ult i64 %9, 10
  br i1 %16, label %17, label %7, !llvm.loop !48

17:                                               ; preds = %7
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %19 = icmp slt i64 %2, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %17
  store i8 45, ptr %18, align 1, !tbaa !21
  br label %21

21:                                               ; preds = %20, %17
  %22 = phi i64 [ 1, %20 ], [ 0, %17 ]
  %23 = icmp eq i64 %13, 0
  br i1 %23, label %59, label %24

24:                                               ; preds = %21
  %25 = icmp ult i64 %13, 32
  br i1 %25, label %47, label %26

26:                                               ; preds = %24
  %27 = and i64 %13, -32
  %28 = or disjoint i64 %22, %27
  %29 = and i64 %13, 31
  %30 = getelementptr inbounds nuw i8, ptr %18, i64 %22
  br label %31

31:                                               ; preds = %31, %26
  %32 = phi i64 [ 0, %26 ], [ %43, %31 ]
  %33 = sub i64 %8, %32
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 %33
  %35 = getelementptr inbounds i8, ptr %34, i64 -15
  %36 = getelementptr inbounds i8, ptr %34, i64 -31
  %37 = load <16 x i8>, ptr %35, align 1, !tbaa !21
  %38 = load <16 x i8>, ptr %36, align 1, !tbaa !21
  %39 = shufflevector <16 x i8> %37, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %40 = shufflevector <16 x i8> %38, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %41 = getelementptr inbounds nuw i8, ptr %30, i64 %32
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  store <16 x i8> %39, ptr %41, align 1, !tbaa !21
  store <16 x i8> %40, ptr %42, align 1, !tbaa !21
  %43 = add nuw i64 %32, 32
  %44 = icmp eq i64 %43, %27
  br i1 %44, label %45, label %31, !llvm.loop !320

45:                                               ; preds = %31
  %46 = icmp eq i64 %13, %27
  br i1 %46, label %59, label %47

47:                                               ; preds = %24, %45
  %48 = phi i64 [ %22, %24 ], [ %28, %45 ]
  %49 = phi i64 [ %13, %24 ], [ %29, %45 ]
  br label %50

50:                                               ; preds = %47, %50
  %51 = phi i64 [ %56, %50 ], [ %48, %47 ]
  %52 = phi i64 [ %53, %50 ], [ %49, %47 ]
  %53 = add i64 %52, -1
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = add i64 %51, 1
  %57 = getelementptr inbounds nuw i8, ptr %18, i64 %51
  store i8 %55, ptr %57, align 1, !tbaa !21
  %58 = icmp eq i64 %53, 0
  br i1 %58, label %59, label %50, !llvm.loop !321

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %22, %21 ], [ %28, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #39
  store i8 35, ptr %5, align 16, !tbaa !21
  %61 = add i64 %60, 2
  %62 = getelementptr i8, ptr %5, i64 %60
  %63 = getelementptr i8, ptr %62, i64 1
  store i8 9, ptr %63, align 1, !tbaa !21
  %64 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %65 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %64, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %66 = icmp eq ptr %65, null
  br i1 %66, label %81, label %67

67:                                               ; preds = %59, %78
  %68 = phi ptr [ %79, %78 ], [ %65, %59 ]
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 2
  %70 = tail call i32 @strncmp(ptr noundef nonnull %69, ptr noundef %0, i64 noundef %1) #39
  %71 = icmp eq i32 %70, 0
  br i1 %71, label %72, label %78

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 %1
  %74 = call i32 @strncmp(ptr noundef nonnull %73, ptr noundef nonnull %5, i64 noundef %61) #39
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %76, label %78

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %73, i64 %61
  br label %81

78:                                               ; preds = %67, %72
  %79 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %69, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %80 = icmp eq ptr %79, null
  br i1 %80, label %81, label %67, !llvm.loop !322

81:                                               ; preds = %78, %59, %76
  %82 = phi ptr [ %77, %76 ], [ null, %59 ], [ null, %78 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  ret ptr %82
}

; Function Attrs: nounwind uwtable
define internal fastcc noundef nonnull ptr @fields_of(ptr noundef %0, i64 noundef %1) unnamed_addr #6 {
  %3 = ptrtoint ptr %0 to i64
  %4 = lshr i64 %3, 6
  %5 = mul i64 %1, 5
  %6 = add i64 %5, 5
  %7 = xor i64 %4, %6
  %8 = xor i64 %7, %3
  %9 = and i64 %8, 63
  %10 = getelementptr inbounds nuw %struct.Fields, ptr @fields_of.found_before, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !323
  %12 = icmp eq ptr %11, %0
  br i1 %12, label %13, label %22

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %15 = load ptr, ptr %14, align 8, !tbaa !325
  %16 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %17 = icmp eq ptr %15, %16
  br i1 %17, label %18, label %22

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %20 = load i64, ptr %19, align 8, !tbaa !326
  %21 = icmp eq i64 %20, %1
  br i1 %21, label %173, label %22

22:                                               ; preds = %18, %13, %2
  br label %23

23:                                               ; preds = %22, %23
  %24 = phi i64 [ %37, %23 ], [ 0, %22 ]
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 %24
  %26 = load i8, ptr %25, align 1, !tbaa !21
  %27 = icmp eq i8 %26, 95
  %28 = and i8 %26, -33
  %29 = add i8 %28, -65
  %30 = icmp ult i8 %29, 26
  %31 = or i1 %27, %30
  %32 = add i8 %26, -48
  %33 = icmp ult i8 %32, 10
  %34 = or i1 %33, %31
  %35 = icmp slt i8 %26, 0
  %36 = or i1 %35, %34
  %37 = add i64 %24, 1
  br i1 %36, label %23, label %38, !llvm.loop !327

38:                                               ; preds = %23
  %39 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %40 = icmp eq ptr %39, null
  br i1 %40, label %57, label %41

41:                                               ; preds = %38
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %43 = icmp eq ptr %42, null
  br i1 %43, label %57, label %44

44:                                               ; preds = %41, %54
  %45 = phi ptr [ %55, %54 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 2
  %47 = tail call i32 @strncmp(ptr noundef nonnull %46, ptr noundef %0, i64 noundef %24) #39
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %54

49:                                               ; preds = %44
  %50 = getelementptr i8, ptr %45, i64 %24
  %51 = getelementptr i8, ptr %50, i64 2
  %52 = load i8, ptr %51, align 1, !tbaa !21
  %53 = icmp eq i8 %52, 9
  br i1 %53, label %60, label %54

54:                                               ; preds = %49, %44
  %55 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) @.str.82) #39
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %44

57:                                               ; preds = %54, %41, %38
  %58 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !328
  tail call void @free(ptr noundef %59)
  br label %68

60:                                               ; preds = %49
  %61 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !328
  tail call void @free(ptr noundef %62)
  %63 = icmp slt i64 %1, 0
  br i1 %63, label %64, label %79

64:                                               ; preds = %60
  %65 = getelementptr i8, ptr %50, i64 3
  %66 = load i8, ptr %65, align 1, !tbaa !21
  %67 = icmp eq i8 %66, 35
  br i1 %67, label %68, label %74

68:                                               ; preds = %64, %57
  %69 = phi ptr [ %58, %57 ], [ %61, %64 ]
  %70 = phi i64 [ -1, %57 ], [ -2, %64 ]
  store ptr %0, ptr %10, align 8, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %71, align 8, !tbaa !19
  store ptr null, ptr %69, align 8, !tbaa !224
  %72 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %70, ptr %72, align 8, !tbaa !22
  %73 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 %1, ptr %73, align 8, !tbaa !22
  br label %173

74:                                               ; preds = %64
  store ptr %0, ptr %10, align 8, !tbaa !19
  %75 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %75, align 8, !tbaa !19
  %76 = getelementptr inbounds nuw i8, ptr %10, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %61, i8 0, i64 16, i1 false)
  store i64 %1, ptr %76, align 8, !tbaa !22
  %77 = getelementptr inbounds nuw i8, ptr %45, i64 3
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 %24
  br label %89

79:                                               ; preds = %60
  store ptr %0, ptr %10, align 8, !tbaa !19
  %80 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %80, align 8, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %10, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %61, i8 0, i64 16, i1 false)
  store i64 %1, ptr %81, align 8, !tbaa !22
  %82 = tail call fastcc ptr @case_line(ptr noundef %0, i64 noundef %24, i64 noundef %1)
  %83 = tail call i64 @strcspn(ptr noundef %82, ptr noundef nonnull @.str.83)
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !21
  %86 = icmp eq i8 %85, 9
  %87 = zext i1 %86 to i64
  %88 = getelementptr inbounds nuw i8, ptr %84, i64 %87
  br label %89

89:                                               ; preds = %74, %79
  %90 = phi ptr [ %78, %74 ], [ %88, %79 ]
  %91 = ptrtoint ptr %90 to i64
  %92 = getelementptr i8, ptr %10, i64 24
  %93 = tail call i64 @strcspn(ptr noundef nonnull %90, ptr noundef nonnull @.str.6)
  %94 = getelementptr inbounds nuw i8, ptr %90, i64 %93
  %95 = icmp eq i64 %93, 0
  br i1 %95, label %140, label %96

96:                                               ; preds = %89
  %97 = add i64 %93, %91
  %98 = add i64 %91, 1
  %99 = tail call i64 @llvm.umax.i64(i64 %97, i64 %98)
  %100 = sub i64 %99, %91
  %101 = icmp ult i64 %100, 20
  br i1 %101, label %137, label %102

102:                                              ; preds = %96
  %103 = mul nuw nsw i64 %9, 40
  %104 = getelementptr i8, ptr @fields_of.found_before, i64 %103
  %105 = getelementptr i8, ptr %104, i64 32
  %106 = add i64 %93, %91
  %107 = add i64 %91, 1
  %108 = tail call i64 @llvm.umax.i64(i64 %106, i64 %107)
  %109 = sub i64 %108, %91
  %110 = getelementptr i8, ptr %90, i64 %109
  %111 = icmp ult ptr %92, %110
  %112 = icmp ult ptr %90, %105
  %113 = and i1 %111, %112
  br i1 %113, label %137, label %114

114:                                              ; preds = %102
  %115 = and i64 %100, -4
  %116 = getelementptr i8, ptr %90, i64 %115
  br label %117

117:                                              ; preds = %117, %114
  %118 = phi i64 [ 0, %114 ], [ %131, %117 ]
  %119 = phi <2 x i64> [ zeroinitializer, %114 ], [ %129, %117 ]
  %120 = phi <2 x i64> [ zeroinitializer, %114 ], [ %130, %117 ]
  %121 = getelementptr i8, ptr %90, i64 %118
  %122 = getelementptr i8, ptr %121, i64 2
  %123 = load <2 x i8>, ptr %121, align 1, !tbaa !21, !alias.scope !329
  %124 = load <2 x i8>, ptr %122, align 1, !tbaa !21, !alias.scope !329
  %125 = icmp eq <2 x i8> %123, splat (i8 9)
  %126 = icmp eq <2 x i8> %124, splat (i8 9)
  %127 = zext <2 x i1> %125 to <2 x i64>
  %128 = zext <2 x i1> %126 to <2 x i64>
  %129 = add <2 x i64> %119, %127
  %130 = add <2 x i64> %120, %128
  %131 = add nuw i64 %118, 4
  %132 = icmp eq i64 %131, %115
  br i1 %132, label %133, label %117, !llvm.loop !332

133:                                              ; preds = %117
  %134 = add <2 x i64> %130, %129
  %135 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %134)
  store i64 %135, ptr %92, align 8, !tbaa !333, !alias.scope !334, !noalias !329
  %136 = icmp eq i64 %100, %115
  br i1 %136, label %140, label %137

137:                                              ; preds = %102, %96, %133
  %138 = phi i64 [ 0, %102 ], [ 0, %96 ], [ %135, %133 ]
  %139 = phi ptr [ %90, %102 ], [ %90, %96 ], [ %116, %133 ]
  br label %152

140:                                              ; preds = %152, %133, %89
  %141 = phi i64 [ 0, %89 ], [ %135, %133 ], [ %158, %152 ]
  %142 = add nsw i64 %141, 1
  %143 = sdiv i64 %142, 2
  store i64 %143, ptr %92, align 8, !tbaa !333
  %144 = shl i64 %143, 3
  %145 = add i64 %144, 8
  %146 = tail call ptr @malloc(i64 noundef %145) #55
  store ptr %146, ptr %61, align 8, !tbaa !328
  %147 = icmp eq ptr %146, null
  br i1 %147, label %161, label %148

148:                                              ; preds = %140
  %149 = icmp sgt i64 %141, 0
  br i1 %149, label %150, label %173

150:                                              ; preds = %148
  %151 = tail call i64 @llvm.smax.i64(i64 %143, i64 1)
  br label %162

152:                                              ; preds = %137, %152
  %153 = phi i64 [ %158, %152 ], [ %138, %137 ]
  %154 = phi ptr [ %159, %152 ], [ %139, %137 ]
  %155 = load i8, ptr %154, align 1, !tbaa !21
  %156 = icmp eq i8 %155, 9
  %157 = zext i1 %156 to i64
  %158 = add nuw nsw i64 %153, %157
  store i64 %158, ptr %92, align 8, !tbaa !333
  %159 = getelementptr inbounds nuw i8, ptr %154, i64 1
  %160 = icmp ult ptr %159, %94
  br i1 %160, label %152, label %140, !llvm.loop !336

161:                                              ; preds = %140
  tail call fastcc void @out_of_memory() #52
  unreachable

162:                                              ; preds = %150, %162
  %163 = phi i64 [ %171, %162 ], [ 0, %150 ]
  %164 = phi ptr [ %170, %162 ], [ %90, %150 ]
  %165 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %164, i32 noundef 9) #39
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 1
  %167 = getelementptr inbounds nuw ptr, ptr %146, i64 %163
  store ptr %166, ptr %167, align 8, !tbaa !19
  %168 = tail call i64 @strcspn(ptr noundef nonnull %166, ptr noundef nonnull @.str.83)
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 %168
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 1
  %171 = add nuw nsw i64 %163, 1
  %172 = icmp eq i64 %171, %151
  br i1 %172, label %173, label %162, !llvm.loop !337

173:                                              ; preds = %162, %148, %68, %18
  ret ptr %10
}

declare dllimport ptr @_wfopen(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @MultiByteToWideChar(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #30 {
  tail call void @ExitThread(i32 noundef 0) #53
  unreachable
}

; Function Attrs: noreturn
declare dllimport void @ExitThread(i32 noundef) local_unnamed_addr #46

declare dllimport ptr @CreateFileW(ptr noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @CreateProcessW(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @GetExitCodeProcess(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #36 {
  %3 = alloca [64 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #39
  br label %4

4:                                                ; preds = %2, %4
  %5 = phi i64 [ 0, %2 ], [ %26, %4 ]
  %6 = shl nuw nsw i64 %5, 2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 %6
  %8 = load i8, ptr %7, align 1, !tbaa !21
  %9 = zext i8 %8 to i32
  %10 = shl nuw i32 %9, 24
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = zext i8 %12 to i32
  %14 = shl nuw nsw i32 %13, 16
  %15 = or disjoint i32 %14, %10
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 2
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = zext i8 %17 to i32
  %19 = shl nuw nsw i32 %18, 8
  %20 = or disjoint i32 %15, %19
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 3
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = zext i8 %22 to i32
  %24 = or disjoint i32 %20, %23
  %25 = getelementptr inbounds nuw i32, ptr %3, i64 %5
  store i32 %24, ptr %25, align 4, !tbaa !10
  %26 = add nuw nsw i64 %5, 1
  %27 = icmp eq i64 %26, 16
  br i1 %27, label %44, label %4, !llvm.loop !338

28:                                               ; preds = %44
  %29 = load i32, ptr %0, align 4, !tbaa !10
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %31 = load i32, ptr %30, align 4, !tbaa !10
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i32, ptr %32, align 4, !tbaa !10
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %35 = load i32, ptr %34, align 4, !tbaa !10
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %37 = load i32, ptr %36, align 4, !tbaa !10
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %39 = load i32, ptr %38, align 4, !tbaa !10
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %41 = load i32, ptr %40, align 4, !tbaa !10
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %43 = load i32, ptr %42, align 4, !tbaa !10
  br label %79

44:                                               ; preds = %4, %44
  %45 = phi i64 [ %68, %44 ], [ 16, %4 ]
  %46 = getelementptr i32, ptr %3, i64 %45
  %47 = getelementptr i8, ptr %46, i64 -60
  %48 = load i32, ptr %47, align 4, !tbaa !10
  %49 = tail call i32 @llvm.fshl.i32(i32 %48, i32 %48, i32 25)
  %50 = tail call i32 @llvm.fshl.i32(i32 %48, i32 %48, i32 14)
  %51 = xor i32 %49, %50
  %52 = lshr i32 %48, 3
  %53 = xor i32 %51, %52
  %54 = getelementptr i8, ptr %46, i64 -8
  %55 = load i32, ptr %54, align 4, !tbaa !10
  %56 = tail call i32 @llvm.fshl.i32(i32 %55, i32 %55, i32 15)
  %57 = tail call i32 @llvm.fshl.i32(i32 %55, i32 %55, i32 13)
  %58 = xor i32 %56, %57
  %59 = lshr i32 %55, 10
  %60 = xor i32 %58, %59
  %61 = getelementptr i8, ptr %46, i64 -64
  %62 = load i32, ptr %61, align 4, !tbaa !10
  %63 = add i32 %53, %62
  %64 = getelementptr i8, ptr %46, i64 -28
  %65 = load i32, ptr %64, align 4, !tbaa !10
  %66 = add i32 %63, %65
  %67 = add i32 %66, %60
  store i32 %67, ptr %46, align 4, !tbaa !10
  %68 = add nuw nsw i64 %45, 1
  %69 = icmp eq i64 %68, 64
  br i1 %69, label %28, label %44, !llvm.loop !339

70:                                               ; preds = %79
  %71 = add i32 %117, %29
  store i32 %71, ptr %0, align 4, !tbaa !10
  %72 = add i32 %88, %31
  store i32 %72, ptr %30, align 4, !tbaa !10
  %73 = add i32 %87, %33
  store i32 %73, ptr %32, align 4, !tbaa !10
  %74 = add i32 %86, %35
  store i32 %74, ptr %34, align 4, !tbaa !10
  %75 = add i32 %116, %37
  store i32 %75, ptr %36, align 4, !tbaa !10
  %76 = add i32 %84, %39
  store i32 %76, ptr %38, align 4, !tbaa !10
  %77 = add i32 %83, %41
  store i32 %77, ptr %40, align 4, !tbaa !10
  %78 = add i32 %82, %43
  store i32 %78, ptr %42, align 4, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #39
  ret void

79:                                               ; preds = %28, %79
  %80 = phi i64 [ 0, %28 ], [ %118, %79 ]
  %81 = phi i32 [ %43, %28 ], [ %82, %79 ]
  %82 = phi i32 [ %41, %28 ], [ %83, %79 ]
  %83 = phi i32 [ %39, %28 ], [ %84, %79 ]
  %84 = phi i32 [ %37, %28 ], [ %116, %79 ]
  %85 = phi i32 [ %35, %28 ], [ %86, %79 ]
  %86 = phi i32 [ %33, %28 ], [ %87, %79 ]
  %87 = phi i32 [ %31, %28 ], [ %88, %79 ]
  %88 = phi i32 [ %29, %28 ], [ %117, %79 ]
  %89 = tail call i32 @llvm.fshl.i32(i32 %84, i32 %84, i32 26)
  %90 = tail call i32 @llvm.fshl.i32(i32 %84, i32 %84, i32 21)
  %91 = xor i32 %89, %90
  %92 = tail call i32 @llvm.fshl.i32(i32 %84, i32 %84, i32 7)
  %93 = xor i32 %91, %92
  %94 = add i32 %81, %93
  %95 = and i32 %83, %84
  %96 = xor i32 %84, -1
  %97 = and i32 %82, %96
  %98 = or i32 %97, %95
  %99 = add i32 %94, %98
  %100 = getelementptr inbounds nuw i32, ptr @SHA_ROUNDS, i64 %80
  %101 = load i32, ptr %100, align 4, !tbaa !10
  %102 = add i32 %99, %101
  %103 = getelementptr inbounds nuw i32, ptr %3, i64 %80
  %104 = load i32, ptr %103, align 4, !tbaa !10
  %105 = add i32 %102, %104
  %106 = tail call i32 @llvm.fshl.i32(i32 %88, i32 %88, i32 30)
  %107 = tail call i32 @llvm.fshl.i32(i32 %88, i32 %88, i32 19)
  %108 = xor i32 %106, %107
  %109 = tail call i32 @llvm.fshl.i32(i32 %88, i32 %88, i32 10)
  %110 = xor i32 %108, %109
  %111 = xor i32 %86, %87
  %112 = and i32 %111, %88
  %113 = and i32 %86, %87
  %114 = xor i32 %112, %113
  %115 = add i32 %114, %110
  %116 = add i32 %105, %85
  %117 = add i32 %115, %105
  %118 = add nuw nsw i64 %80, 1
  %119 = icmp eq i64 %118, 64
  br i1 %119, label %70, label %79, !llvm.loop !340
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #36 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #39
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !269
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 32
  br label %12

12:                                               ; preds = %25, %8
  %13 = phi i64 [ 0, %8 ], [ %26, %25 ]
  %14 = phi ptr [ %2, %8 ], [ %21, %25 ]
  %15 = phi i64 [ %3, %8 ], [ %22, %25 ]
  %16 = sub i64 64, %13
  %17 = tail call i64 @llvm.umin.i64(i64 %16, i64 %15)
  %18 = getelementptr inbounds nuw i8, ptr %11, i64 %13
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %18, ptr align 1 %14, i64 %17, i1 false)
  %19 = load i64, ptr %9, align 8, !tbaa !271
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !271
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !271
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !272

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #39
  br label %30

29:                                               ; preds = %4
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 16 %5, ptr align 1 %2, i64 %3, i1 false)
  br label %30

30:                                               ; preds = %29, %28
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %32 = load <16 x i8>, ptr %5, align 16, !tbaa !21
  %33 = load <16 x i8>, ptr %31, align 16, !tbaa !21
  %34 = xor <16 x i8> %32, splat (i8 54)
  %35 = xor <16 x i8> %33, splat (i8 54)
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %38 = load <16 x i8>, ptr %36, align 16, !tbaa !21
  %39 = load <16 x i8>, ptr %37, align 16, !tbaa !21
  %40 = xor <16 x i8> %38, splat (i8 54)
  %41 = xor <16 x i8> %39, splat (i8 54)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 0, ptr %42, align 8
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 104
  store i64 64, ptr %43, align 8, !tbaa !269
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %34, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %35, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %40, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %41, ptr %47, align 8
  store i64 64, ptr %42, align 8, !tbaa !271
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %44)
  store i64 0, ptr %42, align 8, !tbaa !271
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %49 = load <16 x i8>, ptr %5, align 16, !tbaa !21
  %50 = load <16 x i8>, ptr %48, align 16, !tbaa !21
  %51 = xor <16 x i8> %49, splat (i8 92)
  %52 = xor <16 x i8> %50, splat (i8 92)
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %55 = load <16 x i8>, ptr %53, align 16, !tbaa !21
  %56 = load <16 x i8>, ptr %54, align 16, !tbaa !21
  %57 = xor <16 x i8> %55, splat (i8 92)
  %58 = xor <16 x i8> %56, splat (i8 92)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store i64 0, ptr %59, align 8
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 104
  store i64 64, ptr %60, align 8, !tbaa !269
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %51, ptr %61, align 8
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %52, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %57, ptr %63, align 8
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %58, ptr %64, align 8
  store i64 64, ptr %59, align 8, !tbaa !271
  tail call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %61)
  store i64 0, ptr %59, align 8, !tbaa !271
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #39
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #47

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #48

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #47

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #47

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #50

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #48

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v16i8(<16 x i8>) #48

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v4i8(<4 x i8>) #48

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.ctpop.v2i64(<2 x i64>) #47

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind returns_twice "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { cold noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { nounwind }
attributes #40 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #41 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) }
attributes #42 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #43 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #44 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #47 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #48 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #49 = { nofree nounwind }
attributes #50 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #51 = { nounwind returns_twice }
attributes #52 = { cold noreturn }
attributes #53 = { noreturn nounwind }
attributes #54 = { cold noreturn nounwind }
attributes #55 = { allocsize(0) }
attributes #56 = { allocsize(1) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!llvm.errno.tbaa = !{!10}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "runtime.c", directory: ".")
!2 = !{i32 2, !"CodeView", i32 1}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 7, !"frame-pointer", i32 2}
!8 = !{i32 1, !"MaxTLSAlign", i32 65536}
!9 = !{!"clang version 22.1.8"}
!10 = !{!11, !11, i64 0}
!11 = !{!"int", !12, i64 0}
!12 = !{!"omnipotent char", !13, i64 0}
!13 = !{!"Simple C/C++ TBAA"}
!14 = !{!15, !15, i64 0}
!15 = !{!"p1 _ZTS3Try", !16, i64 0}
!16 = !{!"any pointer", !12, i64 0}
!17 = !{!18, !15, i64 0}
!18 = !{!"Try", !15, i64 0, !12, i64 16}
!19 = !{!20, !20, i64 0}
!20 = !{!"p1 omnipotent char", !16, i64 0}
!21 = !{!12, !12, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"long long", !12, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"any p2 pointer", !16, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"long", !12, i64 0}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!31, !31, i64 0}
!31 = !{!"p1 long long", !16, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"p1 _ZTS5Block", !16, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"p2 _ZTS5Block", !25, i64 0}
!36 = !{!37, !37, i64 0}
!37 = !{!"short", !12, i64 0}
!38 = distinct !{!38, !29}
!39 = !{!40, !40, i64 0}
!40 = !{!"_Bool", !12, i64 0}
!41 = !{!42, !20, i64 56}
!42 = !{!"Block", !33, i64 0, !23, i64 8, !23, i64 16, !23, i64 24, !23, i64 32, !23, i64 40, !40, i64 48, !20, i64 56}
!43 = !{i8 0, i8 2}
!44 = !{!45, !20, i64 0}
!45 = !{!"Run", !20, i64 0, !20, i64 8, !33, i64 16, !33, i64 24, !46, i64 32}
!46 = !{!"p1 _ZTS4Cell", !16, i64 0}
!47 = !{!45, !20, i64 8}
!48 = distinct !{!48, !29}
!49 = distinct !{!49, !29, !50, !51}
!50 = !{!"llvm.loop.isvectorized", i32 1}
!51 = !{!"llvm.loop.unroll.runtime.disable"}
!52 = distinct !{!52, !29, !51, !50}
!53 = distinct !{!53, !29, !50, !51}
!54 = distinct !{!54, !29, !51, !50}
!55 = distinct !{!55, !29}
!56 = distinct !{!56, !29}
!57 = distinct !{!57, !29}
!58 = distinct !{!58, !29, !50, !51}
!59 = distinct !{!59, !29, !51, !50}
!60 = distinct !{!60, !29}
!61 = distinct !{!61, !62}
!62 = !{!"llvm.loop.unroll.disable"}
!63 = distinct !{!63, !29}
!64 = !{!65, !20, i64 0}
!65 = !{!"Known", !20, i64 0, !23, i64 8, !40, i64 16}
!66 = !{!67}
!67 = distinct !{!67, !68, !"about: argument 0"}
!68 = distinct !{!68, !"about"}
!69 = !{i64 0, i64 8, !19, i64 8, i64 8, !22, i64 16, i64 1, !39}
!70 = !{!65, !23, i64 8}
!71 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!72 = !{!65, !40, i64 16}
!73 = !{}
!74 = !{!75}
!75 = distinct !{!75, !76, !"about: argument 0"}
!76 = distinct !{!76, !"about"}
!77 = distinct !{!77, !29}
!78 = distinct !{!78, !29}
!79 = !{!80}
!80 = distinct !{!80, !81, !"about: argument 0"}
!81 = distinct !{!81, !"about"}
!82 = distinct !{!82, !29}
!83 = distinct !{!83, !29}
!84 = distinct !{!84, !29}
!85 = !{!86}
!86 = distinct !{!86, !87, !"about: argument 0"}
!87 = distinct !{!87, !"about"}
!88 = distinct !{!88, !29, !50, !51}
!89 = distinct !{!89, !29, !51, !50}
!90 = !{!91}
!91 = distinct !{!91, !92, !"about: argument 0"}
!92 = distinct !{!92, !"about"}
!93 = distinct !{!93, !29, !50, !51}
!94 = distinct !{!94, !29, !51, !50}
!95 = distinct !{!95, !29}
!96 = distinct !{!96, !29}
!97 = distinct !{!97, !29}
!98 = distinct !{!98, !62}
!99 = distinct !{!99, !29}
!100 = distinct !{!100, !29}
!101 = distinct !{!101, !29}
!102 = distinct !{!102, !29}
!103 = distinct !{!103, !29}
!104 = distinct !{!104, !29}
!105 = distinct !{!105, !29}
!106 = !{!107, !107, i64 0}
!107 = !{!"double", !12, i64 0}
!108 = !{!109, !27, i64 16}
!109 = !{!"List", !16, i64 0, !27, i64 8, !27, i64 12, !27, i64 16}
!110 = !{!109, !16, i64 0}
!111 = !{!109, !27, i64 12}
!112 = !{!109, !27, i64 8}
!113 = !{!"branch_weights", i32 1, i32 4000, i32 1}
!114 = !{!"branch_weights", i32 4000000, i32 4001}
!115 = distinct !{!115, !29}
!116 = distinct !{!116, !29}
!117 = distinct !{!117, !29}
!118 = distinct !{!118, !29}
!119 = distinct !{!119, !29}
!120 = distinct !{!120, !29}
!121 = distinct !{!121, !29}
!122 = distinct !{!122, !62}
!123 = distinct !{!123, !29}
!124 = distinct !{!124, !29}
!125 = distinct !{!125, !29}
!126 = distinct !{!126, !29}
!127 = distinct !{!127, !29}
!128 = distinct !{!128, !29}
!129 = distinct !{!129, !29}
!130 = distinct !{!130, !29}
!131 = distinct !{!131, !29}
!132 = distinct !{!132, !29}
!133 = !{!134, !23, i64 0}
!134 = !{!"Sorted", !23, i64 0, !23, i64 8}
!135 = !{i64 0, i64 8, !22, i64 8, i64 8, !22}
!136 = distinct !{!136, !29}
!137 = distinct !{!137, !29}
!138 = distinct !{!138, !29}
!139 = distinct !{!139, !29}
!140 = distinct !{!140, !29}
!141 = distinct !{!141, !29}
!142 = distinct !{!142, !29}
!143 = !{!134, !23, i64 8}
!144 = distinct !{!144, !29}
!145 = distinct !{!145, !29}
!146 = distinct !{!146, !29}
!147 = distinct !{!147, !29}
!148 = distinct !{!148, !29}
!149 = distinct !{!149, !29}
!150 = distinct !{!150, !29}
!151 = distinct !{!151, !29}
!152 = distinct !{!152, !29}
!153 = distinct !{!153, !29}
!154 = distinct !{!154, !29}
!155 = distinct !{!155, !29, !50, !51}
!156 = !{!"branch_weights", i32 4, i32 28}
!157 = distinct !{!157, !29, !50, !51}
!158 = distinct !{!158, !29, !51, !50}
!159 = !{!160}
!160 = distinct !{!160, !161, !"about: argument 0"}
!161 = distinct !{!161, !"about"}
!162 = distinct !{!162, !29}
!163 = distinct !{!163, !29}
!164 = distinct !{!164, !29}
!165 = distinct !{!165, !29}
!166 = distinct !{!166, !29}
!167 = distinct !{!167, !29}
!168 = distinct !{!168, !29}
!169 = !{!170}
!170 = distinct !{!170, !171, !"about: argument 0"}
!171 = distinct !{!171, !"about"}
!172 = distinct !{!172, !29}
!173 = distinct !{!173, !29}
!174 = distinct !{!174, !29}
!175 = !{!176, !40, i64 28}
!176 = !{!"Map", !177, i64 0, !178, i64 8, !11, i64 16, !11, i64 20, !11, i64 24, !40, i64 28, !40, i64 29}
!177 = !{!"p1 _ZTS5Entry", !16, i64 0}
!178 = !{!"p1 int", !16, i64 0}
!179 = !{!176, !40, i64 29}
!180 = !{!16, !16, i64 0}
!181 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!182 = distinct !{!182, !29}
!183 = !{!176, !177, i64 0}
!184 = !{!176, !11, i64 20}
!185 = !{!176, !11, i64 24}
!186 = !{!176, !11, i64 16}
!187 = distinct !{!187, !29}
!188 = !{!176, !178, i64 8}
!189 = distinct !{!189, !29}
!190 = !{!191, !23, i64 0}
!191 = !{!"Entry", !23, i64 0, !23, i64 8}
!192 = distinct !{!192, !29}
!193 = distinct !{!193, !29}
!194 = distinct !{!194, !29}
!195 = distinct !{!195, !29}
!196 = !{!191, !23, i64 8}
!197 = distinct !{!197, !29}
!198 = distinct !{!198, !29}
!199 = distinct !{!199, !29}
!200 = distinct !{!200, !29}
!201 = distinct !{!201, !29}
!202 = distinct !{!202, !29}
!203 = distinct !{!203, !29}
!204 = distinct !{!204, !29}
!205 = distinct !{!205, !29}
!206 = distinct !{!206, !29}
!207 = distinct !{!207, !29}
!208 = distinct !{!208, !29}
!209 = distinct !{!209, !29}
!210 = distinct !{!210, !29, !50, !51}
!211 = distinct !{!211, !29, !51, !50}
!212 = distinct !{!212, !29}
!213 = distinct !{!213, !29}
!214 = distinct !{!214, !29, !215}
!215 = !{!"llvm.loop.peeled.count", i32 1}
!216 = distinct !{!216, !29}
!217 = distinct !{!217, !29}
!218 = !{!219, !23, i64 0}
!219 = !{!"Pair", !23, i64 0, !23, i64 8, !11, i64 16, !11, i64 20}
!220 = !{!219, !23, i64 8}
!221 = !{!219, !11, i64 16}
!222 = !{!219, !11, i64 20}
!223 = !{i64 0, i64 8, !22, i64 8, i64 8, !22, i64 16, i64 4, !10, i64 20, i64 4, !10}
!224 = !{!225, !225, i64 0}
!225 = !{!"p2 omnipotent char", !25, i64 0}
!226 = distinct !{!226, !29}
!227 = distinct !{!227, !29}
!228 = distinct !{!228, !29}
!229 = distinct !{!229, !29}
!230 = distinct !{!230, !29}
!231 = distinct !{!231, !29, !50, !51}
!232 = distinct !{!232, !29, !51, !50}
!233 = distinct !{!233, !29}
!234 = distinct !{!234, !29}
!235 = distinct !{!235, !29}
!236 = distinct !{!236, !29}
!237 = distinct !{!237, !29}
!238 = distinct !{!238, !29}
!239 = distinct !{!239, !29}
!240 = distinct !{!240, !29}
!241 = distinct !{!241, !29}
!242 = !{!243, !243, i64 0}
!243 = !{!"p2 short", !25, i64 0}
!244 = !{!245, !245, i64 0}
!245 = !{!"p1 short", !16, i64 0}
!246 = distinct !{!246, !29}
!247 = distinct !{!247, !29}
!248 = distinct !{!248, !29}
!249 = !{!250, !27, i64 60}
!250 = !{!"_STARTUPINFOW", !27, i64 0, !245, i64 8, !245, i64 16, !245, i64 24, !27, i64 32, !27, i64 36, !27, i64 40, !27, i64 44, !27, i64 48, !27, i64 52, !27, i64 56, !27, i64 60, !37, i64 64, !37, i64 66, !20, i64 72, !16, i64 80, !16, i64 88, !16, i64 96}
!251 = !{!250, !16, i64 80}
!252 = !{!250, !16, i64 96}
!253 = !{!250, !16, i64 88}
!254 = !{!255, !16, i64 0}
!255 = !{!"_PROCESS_INFORMATION", !16, i64 0, !16, i64 8, !27, i64 16, !27, i64 20}
!256 = !{!255, !16, i64 8}
!257 = !{!258, !23, i64 0}
!258 = !{!"timespec", !23, i64 0, !27, i64 8}
!259 = !{!258, !27, i64 8}
!260 = distinct !{!260, !29}
!261 = !{!262, !37, i64 0}
!262 = !{!"_SYSTEMTIME", !37, i64 0, !37, i64 2, !37, i64 4, !37, i64 6, !37, i64 8, !37, i64 10, !37, i64 12, !37, i64 14}
!263 = !{!262, !37, i64 2}
!264 = !{!262, !37, i64 6}
!265 = !{!262, !37, i64 8}
!266 = !{!262, !37, i64 10}
!267 = !{!262, !37, i64 12}
!268 = !{!262, !37, i64 14}
!269 = !{!270, !23, i64 104}
!270 = !{!"Sha", !12, i64 0, !12, i64 32, !23, i64 96, !23, i64 104}
!271 = !{!270, !23, i64 96}
!272 = distinct !{!272, !29}
!273 = distinct !{!273, !29}
!274 = distinct !{!274, !29}
!275 = distinct !{!275, !29}
!276 = !{i64 0, i64 32, !21, i64 32, i64 64, !21, i64 96, i64 8, !22, i64 104, i64 8, !22}
!277 = distinct !{!277, !29, !50, !51}
!278 = distinct !{!278, !29}
!279 = distinct !{!279, !29}
!280 = !{!281, !282, i64 0}
!281 = !{!"_EXCEPTION_POINTERS", !282, i64 0, !283, i64 8}
!282 = !{!"p1 _ZTS17_EXCEPTION_RECORD", !16, i64 0}
!283 = !{!"p1 _ZTS8_CONTEXT", !16, i64 0}
!284 = !{!285, !27, i64 0}
!285 = !{!"_EXCEPTION_RECORD", !27, i64 0, !27, i64 4, !282, i64 8, !16, i64 16, !27, i64 24, !12, i64 32}
!286 = !{!45, !46, i64 32}
!287 = !{!45, !33, i64 16}
!288 = !{!289, !46, i64 0}
!289 = !{!"Cell", !46, i64 0}
!290 = !{!42, !23, i64 40}
!291 = !{!42, !23, i64 24}
!292 = !{!45, !33, i64 24}
!293 = !{!42, !33, i64 0}
!294 = !{!42, !23, i64 8}
!295 = !{!42, !40, i64 48}
!296 = !{!42, !23, i64 16}
!297 = !{!298, !20, i64 0}
!298 = !{!"", !20, i64 0, !23, i64 8}
!299 = !{!298, !23, i64 8}
!300 = distinct !{!300, !29}
!301 = distinct !{!301, !29}
!302 = distinct !{!302, !29, !50, !51}
!303 = distinct !{!303, !29, !51, !50}
!304 = !{!42, !23, i64 32}
!305 = distinct !{!305, !29}
!306 = distinct !{!306, !29}
!307 = distinct !{!307, !29}
!308 = distinct !{!308, !29}
!309 = distinct !{!309, !29}
!310 = distinct !{!310, !29}
!311 = distinct !{!311, !29}
!312 = distinct !{!312, !29}
!313 = distinct !{!313, !29, !50, !51}
!314 = distinct !{!314, !29}
!315 = distinct !{!315, !29}
!316 = distinct !{!316, !29, !51, !50}
!317 = distinct !{!317, !29}
!318 = distinct !{!318, !29}
!319 = distinct !{!319, !29}
!320 = distinct !{!320, !29, !50, !51}
!321 = distinct !{!321, !29, !51, !50}
!322 = distinct !{!322, !29}
!323 = !{!324, !20, i64 0}
!324 = !{!"Fields", !20, i64 0, !20, i64 8, !225, i64 16, !23, i64 24, !23, i64 32}
!325 = !{!324, !20, i64 8}
!326 = !{!324, !23, i64 32}
!327 = distinct !{!327, !29}
!328 = !{!324, !225, i64 16}
!329 = !{!330}
!330 = distinct !{!330, !331}
!331 = distinct !{!331, !"LVerDomain"}
!332 = distinct !{!332, !29, !50, !51}
!333 = !{!324, !23, i64 24}
!334 = !{!335}
!335 = distinct !{!335, !331}
!336 = distinct !{!336, !29, !50}
!337 = distinct !{!337, !29}
!338 = distinct !{!338, !29}
!339 = distinct !{!339, !29}
!340 = distinct !{!340, !29}

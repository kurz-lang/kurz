; translated from runtime.c 597540793
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux5.10.0-gnu2.28.0"

%struct.Known = type { ptr, i64, i8 }
%struct.List = type { ptr, i64, i64, i64 }
%struct.Run = type { ptr, ptr, ptr, ptr, ptr }
%struct.Fields = type { ptr, ptr, ptr, i64, i64 }
%struct.Try = type { ptr, [1 x %struct.__jmp_buf_tag] }
%struct.__jmp_buf_tag = type { [22 x i64], i32, %struct.__sigset_t }
%struct.__sigset_t = type { [16 x i64] }
%struct.stack_t = type { ptr, i32, i64 }
%struct.sigaction = type { %union.anon, %struct.__sigset_t, i32, ptr }
%union.anon = type { ptr }
%union.pthread_attr_t = type { i64, [56 x i8] }
%struct.Block = type { ptr, i64, i64, i64, i64, i64, i8, ptr }
%struct.__va_list = type { ptr, ptr, ptr, i32, i32 }
%struct.Sorted = type { i64, i64 }
%struct.Map = type { ptr, ptr, i32, i32, i32, i8, i8 }
%struct.Entry = type { i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct.stat = type { i64, i64, i32, i32, i32, i32, i64, i64, i64, i32, i32, i64, %struct.timespec, %struct.timespec, %struct.timespec, [2 x i32] }
%struct.timespec = type { i64, i64 }
%struct.Launch = type { ptr, i32, ptr, i32 }
%struct.tm = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i64, ptr }
%struct.Sha = type { [8 x i32], [64 x i8], i64, i64 }
%struct.anon.9 = type { ptr, i64 }
%struct.anon.10 = type { ptr, i64 }

@trying = internal unnamed_addr global ptr null, align 8
@problem = internal global ptr null, align 8
@file_names = internal unnamed_addr global ptr null, align 8
@.str = private unnamed_addr constant [47 x i8] c"the status in fail is a number from 400 to 599\00", align 1
@.str.1 = private unnamed_addr constant [32 x i8] c"this is nothing, so it has no \22\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"\22\00", align 1
@.str.3 = private unnamed_addr constant [40 x i8] c"\22 is nothing here, but it needs a value\00", align 1
@test_name = internal unnamed_addr global ptr null, align 8
@stdout = external local_unnamed_addr global ptr, align 8
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@stderr = external local_unnamed_addr global ptr, align 8
@.str.5 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.6 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.7 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.8 = private unnamed_addr constant [33 x i8] c"cannot shift by a number below 0\00", align 1
@.str.9 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 8
@.str.10 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@known = internal unnamed_addr global [16 x %struct.Known] zeroinitializer, align 8
@single = internal constant [128 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] c"\01\00", [2 x i8] c"\02\00", [2 x i8] c"\03\00", [2 x i8] c"\04\00", [2 x i8] c"\05\00", [2 x i8] c"\06\00", [2 x i8] c"\07\00", [2 x i8] c"\08\00", [2 x i8] c"\09\00", [2 x i8] c"\0A\00", [2 x i8] c"\0B\00", [2 x i8] c"\0C\00", [2 x i8] c"\0D\00", [2 x i8] c"\0E\00", [2 x i8] c"\0F\00", [2 x i8] c"\10\00", [2 x i8] c"\11\00", [2 x i8] c"\12\00", [2 x i8] c"\13\00", [2 x i8] c"\14\00", [2 x i8] c"\15\00", [2 x i8] c"\16\00", [2 x i8] c"\17\00", [2 x i8] c"\18\00", [2 x i8] c"\19\00", [2 x i8] c"\1A\00", [2 x i8] c"\1B\00", [2 x i8] c"\1C\00", [2 x i8] c"\1D\00", [2 x i8] c"\1E\00", [2 x i8] c"\1F\00", [2 x i8] c" \00", [2 x i8] c"!\00", [2 x i8] c"\22\00", [2 x i8] c"#\00", [2 x i8] c"$\00", [2 x i8] c"%\00", [2 x i8] c"&\00", [2 x i8] c"'\00", [2 x i8] c"(\00", [2 x i8] c")\00", [2 x i8] c"*\00", [2 x i8] c"+\00", [2 x i8] c",\00", [2 x i8] c"-\00", [2 x i8] c".\00", [2 x i8] c"/\00", [2 x i8] c"0\00", [2 x i8] c"1\00", [2 x i8] c"2\00", [2 x i8] c"3\00", [2 x i8] c"4\00", [2 x i8] c"5\00", [2 x i8] c"6\00", [2 x i8] c"7\00", [2 x i8] c"8\00", [2 x i8] c"9\00", [2 x i8] c":\00", [2 x i8] c";\00", [2 x i8] c"<\00", [2 x i8] c"=\00", [2 x i8] c">\00", [2 x i8] c"?\00", [2 x i8] c"@\00", [2 x i8] c"A\00", [2 x i8] c"B\00", [2 x i8] c"C\00", [2 x i8] c"D\00", [2 x i8] c"E\00", [2 x i8] c"F\00", [2 x i8] c"G\00", [2 x i8] c"H\00", [2 x i8] c"I\00", [2 x i8] c"J\00", [2 x i8] c"K\00", [2 x i8] c"L\00", [2 x i8] c"M\00", [2 x i8] c"N\00", [2 x i8] c"O\00", [2 x i8] c"P\00", [2 x i8] c"Q\00", [2 x i8] c"R\00", [2 x i8] c"S\00", [2 x i8] c"T\00", [2 x i8] c"U\00", [2 x i8] c"V\00", [2 x i8] c"W\00", [2 x i8] c"X\00", [2 x i8] c"Y\00", [2 x i8] c"Z\00", [2 x i8] c"[\00", [2 x i8] c"\\\00", [2 x i8] c"]\00", [2 x i8] c"^\00", [2 x i8] c"_\00", [2 x i8] c"`\00", [2 x i8] c"a\00", [2 x i8] c"b\00", [2 x i8] c"c\00", [2 x i8] c"d\00", [2 x i8] c"e\00", [2 x i8] c"f\00", [2 x i8] c"g\00", [2 x i8] c"h\00", [2 x i8] c"i\00", [2 x i8] c"j\00", [2 x i8] c"k\00", [2 x i8] c"l\00", [2 x i8] c"m\00", [2 x i8] c"n\00", [2 x i8] c"o\00", [2 x i8] c"p\00", [2 x i8] c"q\00", [2 x i8] c"r\00", [2 x i8] c"s\00", [2 x i8] c"t\00", [2 x i8] c"u\00", [2 x i8] c"v\00", [2 x i8] c"w\00", [2 x i8] c"x\00", [2 x i8] c"y\00", [2 x i8] c"z\00", [2 x i8] c"{\00", [2 x i8] c"|\00", [2 x i8] c"}\00", [2 x i8] c"~\00", [2 x i8] c"\7F\00"], align 1
@.str.11 = private unnamed_addr constant [34 x i8] c"count needs some text to look for\00", align 1
@.str.12 = private unnamed_addr constant [34 x i8] c"an empty text has no first letter\00", align 1
@.str.13 = private unnamed_addr constant [36 x i8] c"there is no letter with this number\00", align 1
@.str.14 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.15 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@rt_text_to_dec.powers = internal unnamed_addr constant [16 x double] [double 1.000000e+00, double 1.000000e+01, double 1.000000e+02, double 1.000000e+03, double 1.000000e+04, double 1.000000e+05, double 1.000000e+06, double 1.000000e+07, double 1.000000e+08, double 1.000000e+09, double 1.000000e+10, double 1.000000e+11, double 1.000000e+12, double 1.000000e+13, double 1.000000e+14, double 1.000000e+15], align 8
@.str.16 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.17 = private unnamed_addr constant [47 x i8] c"this list is empty, so it has no smallest item\00", align 1
@.str.18 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.19 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.20 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@.str.21 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.22 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.23 = private unnamed_addr constant [2 x i8] c" \00", align 1
@empty_lists = internal constant [4 x %struct.List] [%struct.List zeroinitializer, %struct.List { ptr null, i64 0, i64 0, i64 1 }, %struct.List { ptr null, i64 0, i64 0, i64 2 }, %struct.List { ptr null, i64 0, i64 0, i64 3 }], align 8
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
@test_pipe = internal global [2 x i32] zeroinitializer, align 4
@.str.41 = private unnamed_addr constant [24 x i8] c"%ld passed, %ld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.42 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.43 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@.str.44 = private unnamed_addr constant [21 x i8] c"/usr/share/zoneinfo/\00", align 1
@.str.45 = private unnamed_addr constant [25 x i8] c"/usr/share/lib/zoneinfo/\00", align 1
@.str.46 = private unnamed_addr constant [15 x i8] c"/etc/zoneinfo/\00", align 1
@.str.47 = private unnamed_addr constant [3 x i8] c"..\00", align 1
@.str.49 = private unnamed_addr constant [3 x i8] c"TZ\00", align 1
@.str.51 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.52 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.53 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.54 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.55 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.56 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.57 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.58 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.59 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@.str.60 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.61 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.62 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [30 x i16] [i16 16, i16 24, i16 32, i16 40, i16 48, i16 56, i16 64, i16 72, i16 80, i16 96, i16 112, i16 128, i16 144, i16 168, i16 200, i16 240, i16 272, i16 336, i16 400, i16 528, i16 656, i16 784, i16 936, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 2
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 1
@stack_low = internal unnamed_addr global ptr null, align 8
@.str.63 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.64 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@heap = internal unnamed_addr global ptr null, align 8
@heap_units = internal unnamed_addr global i64 0, align 8
@marks = internal unnamed_addr global ptr null, align 8
@blocks = internal unnamed_addr global ptr null, align 8
@table = internal unnamed_addr global ptr null, align 8
@usable = internal unnamed_addr global ptr null, align 8
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 2097152, align 8
@runs = internal global [30 x [2 x %struct.Run]] zeroinitializer, align 8
@top = internal unnamed_addr global i64 0, align 8
@pending_count = internal unnamed_addr global i64 0, align 8
@pending = internal unnamed_addr global ptr null, align 8
@pending_size = internal unnamed_addr global i64 0, align 8
@first_free = internal unnamed_addr global i64 0, align 8
@ready = internal unnamed_addr global i64 0, align 8
@.str.65 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@.str.66 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.67 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.68 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.69 = private unnamed_addr constant [36 x i8] c"there is no item %ld; there are %ld\00", align 1
@empty_maps = internal constant [4 x { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] }] [{ ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } zeroinitializer, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 0, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 0, i8 1, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 1, [2 x i8] zeroinitializer }], align 8
@.str.71 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.72 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.73 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.74 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.75 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.76 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.77 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.78 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.79 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.80 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@.str.81 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 8
@.str.82 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.83 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.84 = private unnamed_addr constant [2 x i8] c")\00", align 1
@fields_of.found_before = internal global [64 x %struct.Fields] zeroinitializer, align 8
@stdin = external local_unnamed_addr global ptr, align 8
@.str.85 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.86 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.87 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.88 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.89 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@.str.90 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 4
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 4
@.str.91 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.92 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.93 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.94 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.95 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.96 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #57
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #45
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %11
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: nounwind returns_twice
declare i32 @_setjmp(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_problem() local_unnamed_addr #3 {
  %1 = load ptr, ptr @problem, align 8, !tbaa !15
  ret ptr %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_files(ptr noundef %0) local_unnamed_addr #4 {
  store ptr %0, ptr @file_names, align 8, !tbaa !15
  ret void
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_status(i64 noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 {
  %4 = add i64 %0, -600
  %5 = icmp ult i64 %4, -200
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #58
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #58
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !15
  %8 = load ptr, ptr @trying, align 8, !tbaa !10
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  tail call void @_longjmp(ptr noundef nonnull %9, i32 noundef 1) #59
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr @test_name, align 8, !tbaa !15
  %12 = icmp eq ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %10
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #58
  unreachable

14:                                               ; preds = %10
  %15 = load ptr, ptr @stdout, align 8, !tbaa !17
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = load ptr, ptr @stderr, align 8, !tbaa !17
  %18 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %17) #60
  %19 = load ptr, ptr @stderr, align 8, !tbaa !17
  %20 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %19) #60
  %21 = load ptr, ptr @stderr, align 8, !tbaa !17
  %22 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %21) #60
  %23 = load ptr, ptr @stderr, align 8, !tbaa !17
  %24 = tail call i32 @fputs(ptr noundef %0, ptr noundef %23) #60
  %25 = load ptr, ptr @stderr, align 8, !tbaa !17
  %26 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %25) #60
  tail call void @_Exit(i32 noundef 1) #61
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #58
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef false)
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #58
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %4 = add i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %14 = getelementptr inbounds i8, ptr %13, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %14, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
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
  %38 = load i8, ptr %37, align 1, !tbaa !19
  %39 = add nsw i64 %3, -1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = load i8, ptr %0, align 1, !tbaa !19
  store i8 %42, ptr %5, align 1, !tbaa !19
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 %36
  store i8 %38, ptr %43, align 1, !tbaa !19
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 %39
  store i8 %41, ptr %44, align 1, !tbaa !19
  br label %45

45:                                               ; preds = %7, %10, %17, %26, %33, %35
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %46, align 1, !tbaa !19
  ret ptr %5
}

; Function Attrs: noreturn nounwind
declare void @_longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @stdout, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.86, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @bcmp(ptr noundef nonnull dereferenceable(4) %3, ptr noundef nonnull dereferenceable(4) @.str.87, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.72, ptr @.str.23
  %14 = load ptr, ptr @stdout, align 8, !tbaa !17
  %15 = tail call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = select i1 %12, i64 4, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 %16
  %18 = load ptr, ptr @stdout, align 8, !tbaa !17
  %19 = call i32 @fputs(ptr noundef nonnull %17, ptr noundef %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %20

20:                                               ; preds = %10, %2
  %21 = load ptr, ptr @stdout, align 8, !tbaa !17
  %22 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %21)
  %23 = load ptr, ptr @stdout, align 8, !tbaa !17
  %24 = tail call i32 @fputs(ptr noundef %0, ptr noundef %23)
  %25 = load ptr, ptr @stdout, align 8, !tbaa !17
  %26 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %25)
  %27 = load ptr, ptr @stdout, align 8, !tbaa !17
  %28 = tail call i32 @fflush(ptr noundef %27)
  %29 = load i64, ptr @failed, align 8, !tbaa !20
  %30 = add nsw i64 %29, 1
  store i64 %30, ptr @failed, align 8, !tbaa !20
  tail call fastcc void @end_test()
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @fflush(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_place(ptr noundef nonnull captures(none) %0, i32 noundef %1) unnamed_addr #9 {
  %3 = load ptr, ptr @file_names, align 8, !tbaa !15
  %4 = icmp eq ptr %3, null
  br i1 %4, label %33, label %5

5:                                                ; preds = %2
  %6 = load i8, ptr %3, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %25, label %8

8:                                                ; preds = %5, %18
  %9 = phi i32 [ %20, %18 ], [ 0, %5 ]
  %10 = phi ptr [ %11, %18 ], [ @.str.10, %5 ]
  %11 = phi ptr [ %22, %18 ], [ %3, %5 ]
  %12 = phi i32 [ %16, %18 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #62
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i64 @strtol(ptr noundef nonnull captures(none) %14, ptr noundef null, i32 noundef 10) #45
  %16 = trunc i64 %15 to i32
  %17 = icmp sgt i32 %1, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %8
  %19 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.60) #62
  %20 = trunc i64 %19 to i32
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #62
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %8

25:                                               ; preds = %8, %18, %5
  %26 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %16, %18 ]
  %27 = phi ptr [ @.str.10, %5 ], [ %10, %8 ], [ %11, %18 ]
  %28 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %20, %18 ]
  %29 = icmp eq i32 %26, 0
  br i1 %29, label %33, label %30

30:                                               ; preds = %25
  %31 = sub nsw i32 %1, %26
  %32 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.61, i32 noundef %28, ptr noundef nonnull %27, i32 noundef %31)
  br label %35

33:                                               ; preds = %2, %25
  %34 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.62, i32 noundef %1)
  br label %35

35:                                               ; preds = %33, %30
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @fputs(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree noreturn nounwind
declare void @_Exit(i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal void @rt_start() local_unnamed_addr #6 {
  tail call fastcc void @find_stack()
  %1 = load i64, ptr @root_count, align 8, !tbaa !20
  %2 = icmp eq i64 %1, 4096
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  tail call fastcc void @out_of_memory() #58
  unreachable

4:                                                ; preds = %0
  %5 = add i64 %1, 1
  store i64 %5, ptr @root_count, align 8, !tbaa !20
  %6 = getelementptr inbounds nuw ptr, ptr @roots, i64 %1
  store ptr @problem, ptr %6, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @find_stack() unnamed_addr #6 {
  %1 = alloca %struct.stack_t, align 8
  %2 = alloca %struct.sigaction, align 8
  %3 = alloca %union.pthread_attr_t, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %6 = tail call i64 @pthread_self() #63
  %7 = call i32 @pthread_getattr_np(i64 noundef %6, ptr noundef nonnull %3) #45
  %8 = call i32 @pthread_attr_getstack(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #45
  %9 = call i32 @pthread_attr_destroy(ptr noundef nonnull %3) #45
  %10 = load ptr, ptr %4, align 8, !tbaa !24
  %11 = load i64, ptr %5, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  store ptr %12, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %13 = call noalias dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #64
  store ptr %13, ptr %1, align 8, !tbaa !25
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store <2 x i32> zeroinitializer, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 65536, ptr %15, align 8, !tbaa !27
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(144) %16, i8 0, i64 144, i1 false)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 136
  store i32 134217732, ptr %17, align 8
  store ptr %10, ptr @stack_low, align 8, !tbaa !15
  %18 = icmp eq ptr %13, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %0
  %20 = call i32 @sigaltstack(ptr noundef nonnull %1, ptr noundef null) #45
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %26

22:                                               ; preds = %19
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %23 = call i32 @sigemptyset(ptr noundef nonnull %16) #45
  %24 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #45
  %25 = call i32 @sigaction(i32 noundef 7, ptr noundef nonnull %2, ptr noundef null) #45
  br label %26

26:                                               ; preds = %0, %19, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  br label %56

27:                                               ; preds = %56
  %28 = load ptr, ptr @heap, align 8, !tbaa !15
  %29 = icmp eq ptr %28, null
  br i1 %29, label %30, label %55

30:                                               ; preds = %27
  store i64 16777216, ptr @heap_units, align 8, !tbaa !20
  br label %32

31:                                               ; preds = %40
  call fastcc void @out_of_memory() #58
  unreachable

32:                                               ; preds = %40, %30
  %33 = phi i64 [ 16777216, %30 ], [ %42, %40 ]
  %34 = mul nuw nsw i64 %33, 66121
  %35 = add nuw nsw i64 %34, 65536
  %36 = call ptr @mmap(ptr noundef null, i64 noundef range(i64 541728768, 1109326364673) %35, i32 noundef 0, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #45
  %37 = ptrtoint ptr %36 to i64
  %38 = add i64 %37, -1
  %39 = icmp ult i64 %38, -2
  br i1 %39, label %44, label %40

40:                                               ; preds = %32
  %41 = load i64, ptr @heap_units, align 8, !tbaa !20
  %42 = lshr i64 %41, 1
  store i64 %42, ptr @heap_units, align 8, !tbaa !20
  %43 = icmp ult i64 %41, 16384
  br i1 %43, label %31, label %32, !llvm.loop !28

44:                                               ; preds = %32
  %45 = add i64 %37, 65535
  %46 = and i64 %45, -65536
  %47 = inttoptr i64 %46 to ptr
  store ptr %47, ptr @heap, align 8, !tbaa !15
  %48 = load i64, ptr @heap_units, align 8, !tbaa !20
  %49 = shl nuw nsw i64 %48, 16
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  store ptr %50, ptr @marks, align 8, !tbaa !30
  %51 = shl nuw nsw i64 %48, 9
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 %51
  store ptr %52, ptr @blocks, align 8, !tbaa !32
  %53 = getelementptr inbounds nuw %struct.Block, ptr %52, i64 %48
  store ptr %53, ptr @table, align 8, !tbaa !34
  %54 = getelementptr inbounds nuw ptr, ptr %53, i64 %48
  store ptr %54, ptr @usable, align 8, !tbaa !15
  br label %55

55:                                               ; preds = %27, %44
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void

56:                                               ; preds = %26, %56
  %57 = phi i64 [ 0, %26 ], [ %65, %56 ]
  %58 = phi i64 [ 0, %26 ], [ %68, %56 ]
  %59 = shl nuw nsw i64 %58, 3
  %60 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %57
  %61 = load i16, ptr %60, align 2, !tbaa !36
  %62 = zext i16 %61 to i64
  %63 = icmp samesign ugt i64 %59, %62
  %64 = zext i1 %63 to i64
  %65 = add i64 %57, %64
  %66 = trunc i64 %65 to i8
  %67 = getelementptr inbounds nuw i8, ptr @class_of, i64 %58
  store i8 %66, ptr %67, align 1, !tbaa !19
  %68 = add nuw nsw i64 %58, 1
  %69 = icmp eq i64 %68, 1033
  br i1 %69, label %27, label %56, !llvm.loop !38
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #9 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !20
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #58
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !20
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !22
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_end() local_unnamed_addr #9 {
  %1 = load ptr, ptr @stdout, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_add(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #58
  unreachable

17:                                               ; preds = %11, %6
  ret i64 %9
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_right(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #58
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #58
  unreachable

9:                                                ; preds = %5
  %10 = extractvalue { i64, i1 } %6, 0
  br label %20

11:                                               ; preds = %3
  %12 = sdiv i64 %0, %1
  %13 = mul i64 %12, %1
  %14 = sub i64 %0, %13
  %15 = icmp eq i64 %14, 0
  %16 = xor i64 %14, %1
  %17 = ashr i64 %16, 63
  %18 = select i1 %15, i64 0, i64 %17
  %19 = add i64 %18, %12
  br label %20

20:                                               ; preds = %11, %9
  %21 = phi i64 [ %10, %9 ], [ %19, %11 ]
  ret i64 %21
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_mod(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  switch i64 %1, label %5 [
    i64 0, label %4
    i64 -1, label %13
  ]

4:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #58
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: noinline nounwind uwtable
define internal ptr @rt_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = alloca i8, align 4
  %4 = shl i64 %0, 3
  %5 = icmp ne i64 %1, 0
  %6 = load i64, ptr @allocated, align 8, !tbaa !20
  %7 = load i64, ptr @next_collection, align 8, !tbaa !20
  %8 = icmp ugt i64 %6, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %10

10:                                               ; preds = %9, %2
  %11 = icmp ugt i64 %4, 8256
  br i1 %11, label %12, label %47

12:                                               ; preds = %10
  %13 = load i64, ptr @allocated, align 8, !tbaa !20
  %14 = add i64 %13, %4
  store i64 %14, ptr @allocated, align 8, !tbaa !20
  %15 = zext i1 %5 to i8
  %16 = add i64 %4, 67583
  %17 = lshr i64 %16, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %18 = call fastcc ptr @take_units(i64 noundef %17, ptr noundef %3)
  %19 = load ptr, ptr @blocks, align 8, !tbaa !32
  %20 = ptrtoint ptr %18 to i64
  %21 = ptrtoint ptr %19 to i64
  %22 = sub i64 %20, %21
  %23 = lshr exact i64 %22, 6
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %18, i8 0, i64 16, i1 false)
  store i64 %4, ptr %24, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 24
  store i64 1, ptr %25, align 8, !tbaa !20
  %26 = getelementptr inbounds nuw i8, ptr %18, i64 32
  store i64 %17, ptr %26, align 8, !tbaa !20
  %27 = getelementptr inbounds nuw i8, ptr %18, i64 40
  store i64 0, ptr %27, align 8, !tbaa !20
  %28 = getelementptr inbounds nuw i8, ptr %18, i64 48
  store i8 %15, ptr %28, align 8, !tbaa !39
  %29 = getelementptr inbounds nuw i8, ptr %18, i64 49
  %30 = getelementptr inbounds nuw i8, ptr %18, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %29, i8 0, i64 7, i1 false)
  %31 = load ptr, ptr @marks, align 8, !tbaa !30
  %32 = getelementptr inbounds i64, ptr %31, i64 %22
  store i64 0, ptr %32, align 8, !tbaa !20
  %33 = load ptr, ptr @heap, align 8, !tbaa !15
  %34 = shl i64 %22, 10
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 %34
  %36 = mul i64 %23, 320
  %37 = and i64 %36, 1984
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 %37
  store ptr %38, ptr %30, align 8, !tbaa !41
  %39 = xor i1 %5, true
  %40 = load i8, ptr %3, align 4, !range !43
  %41 = trunc nuw i8 %40 to i1
  %42 = select i1 %39, i1 true, i1 %41
  br i1 %42, label %45, label %43

43:                                               ; preds = %12
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %38, i8 0, i64 range(i64 8257, 0) %4, i1 false)
  %44 = load ptr, ptr %30, align 8, !tbaa !41
  br label %45

45:                                               ; preds = %12, %43
  %46 = phi ptr [ %44, %43 ], [ %38, %12 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %84

47:                                               ; preds = %10
  %48 = and i64 %0, 2305843009213693951
  %49 = getelementptr inbounds nuw i8, ptr @class_of, i64 %48
  %50 = load i8, ptr %49, align 1, !tbaa !19
  %51 = zext i8 %50 to i64
  %52 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %51
  %53 = load i16, ptr %52, align 2, !tbaa !36
  %54 = zext i16 %53 to i64
  %55 = load i64, ptr @allocated, align 8, !tbaa !20
  %56 = add i64 %55, %54
  store i64 %56, ptr @allocated, align 8, !tbaa !20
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
  %67 = tail call fastcc ptr @next_cell(ptr noundef nonnull %59, i64 noundef %54, i1 noundef %5)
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

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #12 {
  %1 = load ptr, ptr @stdout, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = load ptr, ptr @stderr, align 8, !tbaa !17
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.65, ptr noundef %3) #60
  tail call void @_Exit(i32 noundef 1) #61
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @rt_alloc(i64 noundef %0, i1 noundef %1) unnamed_addr #0 {
  %3 = alloca i8, align 4
  %4 = add i64 %0, 1
  %5 = load i64, ptr @allocated, align 8, !tbaa !20
  %6 = load i64, ptr @next_collection, align 8, !tbaa !20
  %7 = icmp ugt i64 %5, %6
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %9

9:                                                ; preds = %8, %2
  %10 = icmp ugt i64 %4, 8256
  br i1 %10, label %11, label %46

11:                                               ; preds = %9
  %12 = load i64, ptr @allocated, align 8, !tbaa !20
  %13 = add i64 %12, %4
  store i64 %13, ptr @allocated, align 8, !tbaa !20
  %14 = zext i1 %1 to i8
  %15 = add i64 %0, 67584
  %16 = lshr i64 %15, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %17 = call fastcc ptr @take_units(i64 noundef %16, ptr noundef %3)
  %18 = load ptr, ptr @blocks, align 8, !tbaa !32
  %19 = ptrtoint ptr %17 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = lshr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %17, i8 0, i64 16, i1 false)
  store i64 %4, ptr %23, align 8, !tbaa !20
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store i64 1, ptr %24, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 32
  store i64 %16, ptr %25, align 8, !tbaa !20
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 40
  store i64 0, ptr %26, align 8, !tbaa !20
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 48
  store i8 %14, ptr %27, align 8, !tbaa !39
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 49
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %28, i8 0, i64 7, i1 false)
  %30 = load ptr, ptr @marks, align 8, !tbaa !30
  %31 = getelementptr inbounds i64, ptr %30, i64 %21
  store i64 0, ptr %31, align 8, !tbaa !20
  %32 = load ptr, ptr @heap, align 8, !tbaa !15
  %33 = shl i64 %21, 10
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 %33
  %35 = mul i64 %22, 320
  %36 = and i64 %35, 1984
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 %36
  store ptr %37, ptr %29, align 8, !tbaa !41
  %38 = xor i1 %1, true
  %39 = load i8, ptr %3, align 4, !range !43
  %40 = trunc nuw i8 %39 to i1
  %41 = select i1 %38, i1 true, i1 %40
  br i1 %41, label %44, label %42

42:                                               ; preds = %11
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %37, i8 0, i64 range(i64 8257, 0) %4, i1 false)
  %43 = load ptr, ptr %29, align 8, !tbaa !41
  br label %44

44:                                               ; preds = %11, %42
  %45 = phi ptr [ %43, %42 ], [ %37, %11 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %84

46:                                               ; preds = %9
  %47 = add nsw i64 %0, 8
  %48 = lshr i64 %47, 3
  %49 = getelementptr inbounds nuw i8, ptr @class_of, i64 %48
  %50 = load i8, ptr %49, align 1, !tbaa !19
  %51 = zext i8 %50 to i64
  %52 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %51
  %53 = load i16, ptr %52, align 2, !tbaa !36
  %54 = zext i16 %53 to i64
  %55 = load i64, ptr @allocated, align 8, !tbaa !20
  %56 = add i64 %55, %54
  store i64 %56, ptr @allocated, align 8, !tbaa !20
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
  %67 = tail call fastcc ptr @next_cell(ptr noundef nonnull %59, i64 noundef %54, i1 noundef %1)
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %4 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %6

6:                                                ; preds = %6, %1
  %7 = phi i64 [ 0, %1 ], [ %15, %6 ]
  %8 = phi i64 [ %4, %1 ], [ %10, %6 ]
  %9 = freeze i64 %8
  %10 = udiv i64 %9, 10
  %11 = mul i64 %10, 10
  %12 = sub i64 %9, %11
  %13 = trunc nuw nsw i64 %12 to i8
  %14 = or disjoint i8 %13, 48
  %15 = add i64 %7, 1
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 %7
  store i8 %14, ptr %16, align 1, !tbaa !19
  %17 = icmp ult i64 %8, 10
  br i1 %17, label %18, label %6, !llvm.loop !48

18:                                               ; preds = %6
  %19 = icmp slt i64 %0, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %18
  store i8 45, ptr %3, align 8, !tbaa !19
  br label %21

21:                                               ; preds = %20, %18
  %22 = phi ptr [ %5, %20 ], [ %3, %18 ]
  %23 = phi i64 [ 1, %20 ], [ 0, %18 ]
  %24 = icmp eq i64 %15, 0
  br i1 %24, label %51, label %25

25:                                               ; preds = %21
  %26 = icmp ult i64 %15, 32
  br i1 %26, label %48, label %27

27:                                               ; preds = %25
  %28 = and i64 %15, -32
  %29 = or disjoint i64 %23, %28
  %30 = and i64 %15, 31
  br label %31

31:                                               ; preds = %31, %27
  %32 = phi i64 [ 0, %27 ], [ %43, %31 ]
  %33 = sub i64 %7, %32
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 %33
  %35 = getelementptr inbounds i8, ptr %34, i64 -15
  %36 = getelementptr inbounds i8, ptr %34, i64 -31
  %37 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %38 = load <16 x i8>, ptr %36, align 1, !tbaa !19
  %39 = shufflevector <16 x i8> %37, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %40 = shufflevector <16 x i8> %38, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %41 = getelementptr inbounds nuw i8, ptr %22, i64 %32
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  store <16 x i8> %39, ptr %41, align 1, !tbaa !19
  store <16 x i8> %40, ptr %42, align 1, !tbaa !19
  %43 = add nuw i64 %32, 32
  %44 = icmp eq i64 %43, %28
  br i1 %44, label %45, label %31, !llvm.loop !49

45:                                               ; preds = %31
  %46 = icmp eq i64 %15, %28
  %47 = add i64 %29, -1
  br i1 %46, label %63, label %48

48:                                               ; preds = %25, %45
  %49 = phi i64 [ %23, %25 ], [ %29, %45 ]
  %50 = phi i64 [ %15, %25 ], [ %30, %45 ]
  br label %54

51:                                               ; preds = %21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %52 = add nuw nsw i64 %23, 1
  %53 = tail call fastcc ptr @rt_alloc(i64 noundef %52, i1 noundef false)
  br label %95

54:                                               ; preds = %48, %54
  %55 = phi i64 [ %60, %54 ], [ %49, %48 ]
  %56 = phi i64 [ %57, %54 ], [ %50, %48 ]
  %57 = add i64 %56, -1
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = add i64 %55, 1
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 %55
  store i8 %59, ptr %61, align 1, !tbaa !19
  %62 = icmp eq i64 %57, 0
  br i1 %62, label %63, label %54, !llvm.loop !52

63:                                               ; preds = %54, %45
  %64 = phi i64 [ %47, %45 ], [ %55, %54 ]
  %65 = phi i64 [ %29, %45 ], [ %60, %54 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %66 = add i64 %64, 2
  %67 = tail call fastcc ptr @rt_alloc(i64 noundef %66, i1 noundef false)
  %68 = icmp ugt i64 %65, 32
  br i1 %68, label %69, label %70

69:                                               ; preds = %63
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %67, ptr nonnull readonly align 8 %3, i64 %65, i1 false)
  br label %109

70:                                               ; preds = %63
  %71 = icmp samesign ugt i64 %65, 15
  br i1 %71, label %72, label %77

72:                                               ; preds = %70
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 %65
  %74 = getelementptr inbounds i8, ptr %73, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %67, ptr noundef nonnull readonly align 8 dereferenceable(16) %3, i64 16, i1 false)
  %75 = getelementptr inbounds nuw i8, ptr %67, i64 %65
  %76 = getelementptr inbounds i8, ptr %75, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %76, ptr noundef nonnull align 1 dereferenceable(16) %74, i64 16, i1 false)
  br label %109

77:                                               ; preds = %70
  %78 = icmp samesign ugt i64 %65, 7
  br i1 %78, label %79, label %86

79:                                               ; preds = %77
  %80 = load i64, ptr %3, align 8
  %81 = getelementptr inbounds nuw i8, ptr %3, i64 %65
  %82 = getelementptr inbounds i8, ptr %81, i64 -8
  %83 = load i64, ptr %82, align 1
  store i64 %80, ptr %67, align 1
  %84 = getelementptr inbounds nuw i8, ptr %67, i64 %65
  %85 = getelementptr inbounds i8, ptr %84, i64 -8
  store i64 %83, ptr %85, align 1
  br label %109

86:                                               ; preds = %77
  %87 = icmp samesign ugt i64 %65, 3
  br i1 %87, label %88, label %95

88:                                               ; preds = %86
  %89 = load i32, ptr %3, align 8
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 %65
  %91 = getelementptr inbounds i8, ptr %90, i64 -4
  %92 = load i32, ptr %91, align 1
  store i32 %89, ptr %67, align 1
  %93 = getelementptr inbounds nuw i8, ptr %67, i64 %65
  %94 = getelementptr inbounds i8, ptr %93, i64 -4
  store i32 %92, ptr %94, align 1
  br label %109

95:                                               ; preds = %51, %86
  %96 = phi i64 [ %23, %51 ], [ %65, %86 ]
  %97 = phi ptr [ %53, %51 ], [ %67, %86 ]
  %98 = icmp eq i64 %96, 0
  br i1 %98, label %109, label %99

99:                                               ; preds = %95
  %100 = lshr i64 %96, 1
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 %100
  %102 = load i8, ptr %101, align 1, !tbaa !19
  %103 = add nsw i64 %96, -1
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 %103
  %105 = load i8, ptr %104, align 1, !tbaa !19
  %106 = load i8, ptr %3, align 8, !tbaa !19
  store i8 %106, ptr %97, align 1, !tbaa !19
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 %100
  store i8 %102, ptr %107, align 1, !tbaa !19
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 %103
  store i8 %105, ptr %108, align 1, !tbaa !19
  br label %109

109:                                              ; preds = %69, %72, %79, %88, %95, %99
  %110 = phi ptr [ %67, %69 ], [ %67, %72 ], [ %67, %79 ], [ %67, %88 ], [ %97, %95 ], [ %97, %99 ]
  %111 = phi i64 [ %65, %69 ], [ %65, %72 ], [ %65, %79 ], [ %65, %88 ], [ 0, %95 ], [ %96, %99 ]
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 %111
  store i8 0, ptr %112, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %110
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = alloca [40 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_dec(ptr noundef nonnull %3, double noundef %0)
  %4 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %3) #62
  %5 = add i64 %4, 1
  %6 = call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef false)
  %7 = icmp ugt i64 %4, 32
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %6, ptr nonnull readonly align 8 %3, i64 %4, i1 false)
  br label %46

9:                                                ; preds = %1
  %10 = icmp samesign ugt i64 %4, 15
  br i1 %10, label %11, label %16

11:                                               ; preds = %9
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 %4
  %13 = getelementptr inbounds i8, ptr %12, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %13, i64 16, i1 false)
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %6, ptr noundef nonnull readonly align 8 dereferenceable(16) %3, i64 16, i1 false)
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  %15 = getelementptr inbounds i8, ptr %14, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %15, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %46

16:                                               ; preds = %9
  %17 = icmp samesign ugt i64 %4, 7
  br i1 %17, label %18, label %25

18:                                               ; preds = %16
  %19 = load i64, ptr %3, align 8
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
  %28 = load i32, ptr %3, align 8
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
  %39 = load i8, ptr %38, align 1, !tbaa !19
  %40 = add nsw i64 %4, -1
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 %40
  %42 = load i8, ptr %41, align 1, !tbaa !19
  %43 = load i8, ptr %3, align 8, !tbaa !19
  store i8 %43, ptr %6, align 1, !tbaa !19
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 %37
  store i8 %39, ptr %44, align 1, !tbaa !19
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 %40
  store i8 %42, ptr %45, align 1, !tbaa !19
  br label %46

46:                                               ; preds = %8, %11, %18, %27, %34, %36
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 %4
  store i8 0, ptr %47, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #9 {
  %3 = alloca [20 x i8], align 1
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
  br i1 %14, label %19, label %102

15:                                               ; preds = %132, %2
  %16 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.66, i32 noundef 15, double noundef %1)
  %17 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  %18 = fcmp oeq double %17, %1
  br i1 %18, label %147, label %140

19:                                               ; preds = %132, %126, %120, %114, %108, %102, %10
  %20 = phi i64 [ 1, %10 ], [ 10, %102 ], [ 100, %108 ], [ 1000, %114 ], [ 10000, %120 ], [ 100000, %126 ], [ 1000000, %132 ]
  %21 = phi i64 [ %12, %10 ], [ %104, %102 ], [ %110, %108 ], [ %116, %114 ], [ %122, %120 ], [ %128, %126 ], [ %134, %132 ]
  br i1 %4, label %22, label %24

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1
  store i8 45, ptr %0, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %22, %19
  %25 = phi ptr [ %23, %22 ], [ %0, %19 ]
  %26 = freeze i64 %21
  %27 = sdiv i64 %26, %20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %28 = tail call i64 @llvm.abs.i64(i64 %27, i1 false)
  br label %29

29:                                               ; preds = %29, %24
  %30 = phi i64 [ 0, %24 ], [ %38, %29 ]
  %31 = phi i64 [ %28, %24 ], [ %33, %29 ]
  %32 = freeze i64 %31
  %33 = udiv i64 %32, 10
  %34 = mul i64 %33, 10
  %35 = sub i64 %32, %34
  %36 = trunc nuw nsw i64 %35 to i8
  %37 = or disjoint i8 %36, 48
  %38 = add i64 %30, 1
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 %30
  store i8 %37, ptr %39, align 1, !tbaa !19
  %40 = icmp ult i64 %31, 10
  br i1 %40, label %41, label %29, !llvm.loop !48

41:                                               ; preds = %29
  %42 = icmp slt i64 %27, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %41
  store i8 45, ptr %25, align 1, !tbaa !19
  br label %44

44:                                               ; preds = %43, %41
  %45 = phi i64 [ 1, %43 ], [ 0, %41 ]
  %46 = icmp eq i64 %38, 0
  br i1 %46, label %82, label %47

47:                                               ; preds = %44
  %48 = icmp ult i64 %38, 32
  br i1 %48, label %70, label %49

49:                                               ; preds = %47
  %50 = and i64 %38, -32
  %51 = or disjoint i64 %45, %50
  %52 = and i64 %38, 31
  %53 = getelementptr inbounds nuw i8, ptr %25, i64 %45
  br label %54

54:                                               ; preds = %54, %49
  %55 = phi i64 [ 0, %49 ], [ %66, %54 ]
  %56 = sub i64 %30, %55
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 %56
  %58 = getelementptr inbounds i8, ptr %57, i64 -15
  %59 = getelementptr inbounds i8, ptr %57, i64 -31
  %60 = load <16 x i8>, ptr %58, align 1, !tbaa !19
  %61 = load <16 x i8>, ptr %59, align 1, !tbaa !19
  %62 = shufflevector <16 x i8> %60, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %63 = shufflevector <16 x i8> %61, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %64 = getelementptr inbounds nuw i8, ptr %53, i64 %55
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  store <16 x i8> %62, ptr %64, align 1, !tbaa !19
  store <16 x i8> %63, ptr %65, align 1, !tbaa !19
  %66 = add nuw i64 %55, 32
  %67 = icmp eq i64 %66, %50
  br i1 %67, label %68, label %54, !llvm.loop !53

68:                                               ; preds = %54
  %69 = icmp eq i64 %38, %50
  br i1 %69, label %82, label %70

70:                                               ; preds = %47, %68
  %71 = phi i64 [ %45, %47 ], [ %51, %68 ]
  %72 = phi i64 [ %38, %47 ], [ %52, %68 ]
  br label %73

73:                                               ; preds = %70, %73
  %74 = phi i64 [ %79, %73 ], [ %71, %70 ]
  %75 = phi i64 [ %76, %73 ], [ %72, %70 ]
  %76 = add i64 %75, -1
  %77 = getelementptr inbounds nuw i8, ptr %3, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !19
  %79 = add i64 %74, 1
  %80 = getelementptr inbounds nuw i8, ptr %25, i64 %74
  store i8 %78, ptr %80, align 1, !tbaa !19
  %81 = icmp eq i64 %76, 0
  br i1 %81, label %82, label %73, !llvm.loop !54

82:                                               ; preds = %73, %68, %44
  %83 = phi i64 [ %45, %44 ], [ %51, %68 ], [ %79, %73 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %84 = getelementptr inbounds nuw i8, ptr %25, i64 %83
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 1
  store i8 46, ptr %84, align 1, !tbaa !19
  %86 = mul i64 %27, %20
  %87 = sub i64 %26, %86
  br i1 %14, label %88, label %90

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr %84, i64 2
  store i8 48, ptr %85, align 1, !tbaa !19
  br label %138

90:                                               ; preds = %82, %90
  %91 = phi i64 [ %93, %90 ], [ %20, %82 ]
  %92 = phi ptr [ %99, %90 ], [ %85, %82 ]
  %93 = sdiv i64 %91, 10
  %94 = sdiv i64 %87, %93
  %95 = trunc i64 %94 to i32
  %96 = srem i32 %95, 10
  %97 = trunc nsw i32 %96 to i8
  %98 = add nsw i8 %97, 48
  %99 = getelementptr inbounds nuw i8, ptr %92, i64 1
  store i8 %98, ptr %92, align 1, !tbaa !19
  %100 = add nsw i64 %93, 9
  %101 = icmp ult i64 %100, 19
  br i1 %101, label %138, label %90, !llvm.loop !55

102:                                              ; preds = %10
  %103 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+01, double 5.000000e-01)
  %104 = fptosi double %103 to i64
  %105 = sitofp i64 %104 to double
  %106 = fdiv double %105, 1.000000e+01
  %107 = fcmp une double %106, %6
  br i1 %107, label %108, label %19

108:                                              ; preds = %102
  %109 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+02, double 5.000000e-01)
  %110 = fptosi double %109 to i64
  %111 = sitofp i64 %110 to double
  %112 = fdiv double %111, 1.000000e+02
  %113 = fcmp une double %112, %6
  br i1 %113, label %114, label %19

114:                                              ; preds = %108
  %115 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+03, double 5.000000e-01)
  %116 = fptosi double %115 to i64
  %117 = sitofp i64 %116 to double
  %118 = fdiv double %117, 1.000000e+03
  %119 = fcmp une double %118, %6
  br i1 %119, label %120, label %19

120:                                              ; preds = %114
  %121 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+04, double 5.000000e-01)
  %122 = fptosi double %121 to i64
  %123 = sitofp i64 %122 to double
  %124 = fdiv double %123, 1.000000e+04
  %125 = fcmp une double %124, %6
  br i1 %125, label %126, label %19

126:                                              ; preds = %120
  %127 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+05, double 5.000000e-01)
  %128 = fptosi double %127 to i64
  %129 = sitofp i64 %128 to double
  %130 = fdiv double %129, 1.000000e+05
  %131 = fcmp une double %130, %6
  br i1 %131, label %132, label %19

132:                                              ; preds = %126
  %133 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+06, double 5.000000e-01)
  %134 = fptosi double %133 to i64
  %135 = sitofp i64 %134 to double
  %136 = fdiv double %135, 1.000000e+06
  %137 = fcmp une double %136, %6
  br i1 %137, label %15, label %19

138:                                              ; preds = %90, %88
  %139 = phi ptr [ %89, %88 ], [ %99, %90 ]
  store i8 0, ptr %139, align 1, !tbaa !19
  br label %156

140:                                              ; preds = %15
  %141 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.66, i32 noundef 16, double noundef %1)
  %142 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  %143 = fcmp oeq double %142, %1
  br i1 %143, label %147, label %144

144:                                              ; preds = %140
  %145 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.66, i32 noundef 17, double noundef %1)
  %146 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  br label %147

147:                                              ; preds = %144, %140, %15
  %148 = tail call double @llvm.fabs.f64(double %1)
  %149 = fcmp ueq double %148, 0x7FF0000000000000
  br i1 %149, label %156, label %150

150:                                              ; preds = %147
  %151 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.67) #62
  %152 = icmp eq ptr %151, null
  br i1 %152, label %153, label %156

153:                                              ; preds = %150
  %154 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %155 = getelementptr inbounds i8, ptr %0, i64 %154
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %155, ptr noundef nonnull align 1 dereferenceable(3) @.str.68, i64 3, i1 false)
  br label %156

156:                                              ; preds = %138, %147, %150, %153
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_format(ptr noundef readonly captures(none) %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef %0, double noundef %1)
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define internal noundef i32 @write_text(ptr noundef captures(none) %0, i64 noundef range(i64 -2147483647, 2147483648) %1, ptr noundef readonly captures(none) %2, ...) unnamed_addr #9 {
  %4 = alloca %struct.__va_list, align 8
  %5 = alloca %struct.__va_list, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.va_start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef nonnull align 8 dereferenceable(32) %4, i64 32, i1 false), !tbaa.struct !56
  %6 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i32 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_pad(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !19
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
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %6, label %9, !llvm.loop !57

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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %28 = add i64 %27, %20
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef false)
  %31 = select i1 %21, i8 48, i8 32
  tail call void @llvm.memset.p0.i64(ptr align 1 %30, i8 %31, i64 %26, i1 false)
  %32 = getelementptr inbounds i8, ptr %30, i64 %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr nonnull align 1 %0, i64 %27, i1 false)
  br i1 %21, label %33, label %37

33:                                               ; preds = %25
  %34 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %34, label %37 [
    i8 45, label %35
    i8 43, label %35
  ]

35:                                               ; preds = %33, %33
  store i8 48, ptr %32, align 1, !tbaa !19
  %36 = load i8, ptr %0, align 1, !tbaa !19
  store i8 %36, ptr %30, align 1, !tbaa !19
  br label %37

37:                                               ; preds = %33, %35, %25
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 %27
  %39 = sub nsw i64 %20, %26
  tail call void @llvm.memset.p0.i64(ptr align 1 %38, i8 32, i64 %39, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %30, i64 %28
  store i8 0, ptr %40, align 1, !tbaa !19
  br label %41

41:                                               ; preds = %6, %37
  %42 = phi ptr [ %30, %37 ], [ %0, %6 ]
  ret ptr %42
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #15

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 1
  %5 = alloca [20 x i8], align 1
  %6 = alloca [512 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %7 = icmp sgt i64 %0, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !tbaa !19
  br label %109

9:                                                ; preds = %22
  %10 = icmp ult i64 %24, 513
  br i1 %10, label %29, label %27

11:                                               ; preds = %3, %22
  %12 = phi i64 [ %24, %22 ], [ 1, %3 ]
  %13 = phi i64 [ %25, %22 ], [ 0, %3 ]
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 116
  br i1 %16, label %17, label %22

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i64, ptr %2, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  %20 = inttoptr i64 %19 to ptr
  %21 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %20) #62
  br label %22

22:                                               ; preds = %11, %17
  %23 = phi i64 [ %21, %17 ], [ 40, %11 ]
  %24 = add i64 %23, %12
  %25 = add nuw nsw i64 %13, 1
  %26 = icmp eq i64 %25, %0
  br i1 %26, label %9, label %11, !llvm.loop !58

27:                                               ; preds = %9
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef false)
  br label %29

29:                                               ; preds = %9, %27
  %30 = phi ptr [ %28, %27 ], [ %6, %9 ]
  br label %33

31:                                               ; preds = %104
  store i8 0, ptr %106, align 1, !tbaa !19
  %32 = icmp eq ptr %30, %6
  br i1 %32, label %109, label %157

33:                                               ; preds = %29, %104
  %34 = phi i64 [ %107, %104 ], [ 0, %29 ]
  %35 = phi ptr [ %106, %104 ], [ %30, %29 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 %34
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = getelementptr inbounds nuw i64, ptr %2, i64 %34
  switch i8 %37, label %100 [
    i8 105, label %39
    i8 102, label %97
  ]

39:                                               ; preds = %33
  %40 = load i64, ptr %38, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %41 = call i64 @llvm.abs.i64(i64 %40, i1 false)
  br label %42

42:                                               ; preds = %42, %39
  %43 = phi i64 [ 0, %39 ], [ %51, %42 ]
  %44 = phi i64 [ %41, %39 ], [ %46, %42 ]
  %45 = freeze i64 %44
  %46 = udiv i64 %45, 10
  %47 = mul i64 %46, 10
  %48 = sub i64 %45, %47
  %49 = trunc nuw nsw i64 %48 to i8
  %50 = or disjoint i8 %49, 48
  %51 = add i64 %43, 1
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 %43
  store i8 %50, ptr %52, align 1, !tbaa !19
  %53 = icmp ult i64 %44, 10
  br i1 %53, label %54, label %42, !llvm.loop !48

54:                                               ; preds = %42
  %55 = icmp slt i64 %40, 0
  br i1 %55, label %56, label %57

56:                                               ; preds = %54
  store i8 45, ptr %35, align 1, !tbaa !19
  br label %57

57:                                               ; preds = %56, %54
  %58 = phi i64 [ 1, %56 ], [ 0, %54 ]
  %59 = icmp eq i64 %51, 0
  br i1 %59, label %95, label %60

60:                                               ; preds = %57
  %61 = icmp ult i64 %51, 32
  br i1 %61, label %83, label %62

62:                                               ; preds = %60
  %63 = and i64 %51, -32
  %64 = or disjoint i64 %58, %63
  %65 = and i64 %51, 31
  %66 = getelementptr inbounds nuw i8, ptr %35, i64 %58
  br label %67

67:                                               ; preds = %67, %62
  %68 = phi i64 [ 0, %62 ], [ %79, %67 ]
  %69 = sub i64 %43, %68
  %70 = getelementptr inbounds nuw i8, ptr %5, i64 %69
  %71 = getelementptr inbounds i8, ptr %70, i64 -15
  %72 = getelementptr inbounds i8, ptr %70, i64 -31
  %73 = load <16 x i8>, ptr %71, align 1, !tbaa !19
  %74 = load <16 x i8>, ptr %72, align 1, !tbaa !19
  %75 = shufflevector <16 x i8> %73, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %76 = shufflevector <16 x i8> %74, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %77 = getelementptr inbounds nuw i8, ptr %66, i64 %68
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  store <16 x i8> %75, ptr %77, align 1, !tbaa !19
  store <16 x i8> %76, ptr %78, align 1, !tbaa !19
  %79 = add nuw i64 %68, 32
  %80 = icmp eq i64 %79, %63
  br i1 %80, label %81, label %67, !llvm.loop !59

81:                                               ; preds = %67
  %82 = icmp eq i64 %51, %63
  br i1 %82, label %95, label %83

83:                                               ; preds = %60, %81
  %84 = phi i64 [ %58, %60 ], [ %64, %81 ]
  %85 = phi i64 [ %51, %60 ], [ %65, %81 ]
  br label %86

86:                                               ; preds = %83, %86
  %87 = phi i64 [ %92, %86 ], [ %84, %83 ]
  %88 = phi i64 [ %89, %86 ], [ %85, %83 ]
  %89 = add i64 %88, -1
  %90 = getelementptr inbounds nuw i8, ptr %5, i64 %89
  %91 = load i8, ptr %90, align 1, !tbaa !19
  %92 = add i64 %87, 1
  %93 = getelementptr inbounds nuw i8, ptr %35, i64 %87
  store i8 %91, ptr %93, align 1, !tbaa !19
  %94 = icmp eq i64 %89, 0
  br i1 %94, label %95, label %86, !llvm.loop !60

95:                                               ; preds = %86, %81, %57
  %96 = phi i64 [ %58, %57 ], [ %64, %81 ], [ %92, %86 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %104

97:                                               ; preds = %33
  %98 = load double, ptr %38, align 8
  call fastcc void @write_dec(ptr noundef %35, double noundef %98)
  %99 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %35) #62
  br label %104

100:                                              ; preds = %33
  %101 = load i64, ptr %38, align 8, !tbaa !20
  %102 = inttoptr i64 %101 to ptr
  %103 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %102) #62
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %35, ptr nonnull align 1 %102, i64 %103, i1 false)
  br label %104

104:                                              ; preds = %95, %100, %97
  %105 = phi i64 [ %96, %95 ], [ %103, %100 ], [ %99, %97 ]
  %106 = getelementptr inbounds nuw i8, ptr %35, i64 %105
  %107 = add nuw nsw i64 %34, 1
  %108 = icmp eq i64 %107, %0
  br i1 %108, label %31, label %33, !llvm.loop !61

109:                                              ; preds = %8, %31
  %110 = phi ptr [ %6, %8 ], [ %106, %31 ]
  %111 = ptrtoint ptr %110 to i64
  %112 = ptrtoint ptr %6 to i64
  %113 = sub i64 %111, %112
  %114 = add i64 %113, 1
  %115 = call fastcc ptr @rt_alloc(i64 noundef %114, i1 noundef false)
  %116 = icmp ugt i64 %113, 32
  br i1 %116, label %117, label %118

117:                                              ; preds = %109
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %115, ptr nonnull readonly align 8 %6, i64 %113, i1 false)
  br label %155

118:                                              ; preds = %109
  %119 = icmp samesign ugt i64 %113, 15
  br i1 %119, label %120, label %125

120:                                              ; preds = %118
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %121 = getelementptr inbounds nuw i8, ptr %6, i64 %113
  %122 = getelementptr inbounds i8, ptr %121, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %122, i64 16, i1 false)
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %115, ptr noundef nonnull readonly align 8 dereferenceable(16) %6, i64 16, i1 false)
  %123 = getelementptr inbounds nuw i8, ptr %115, i64 %113
  %124 = getelementptr inbounds i8, ptr %123, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %124, ptr noundef nonnull align 1 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %155

125:                                              ; preds = %118
  %126 = icmp samesign ugt i64 %113, 7
  br i1 %126, label %127, label %134

127:                                              ; preds = %125
  %128 = load i64, ptr %6, align 8
  %129 = getelementptr inbounds nuw i8, ptr %6, i64 %113
  %130 = getelementptr inbounds i8, ptr %129, i64 -8
  %131 = load i64, ptr %130, align 1
  store i64 %128, ptr %115, align 1
  %132 = getelementptr inbounds nuw i8, ptr %115, i64 %113
  %133 = getelementptr inbounds i8, ptr %132, i64 -8
  store i64 %131, ptr %133, align 1
  br label %155

134:                                              ; preds = %125
  %135 = icmp samesign ugt i64 %113, 3
  br i1 %135, label %136, label %143

136:                                              ; preds = %134
  %137 = load i32, ptr %6, align 8
  %138 = getelementptr inbounds nuw i8, ptr %6, i64 %113
  %139 = getelementptr inbounds i8, ptr %138, i64 -4
  %140 = load i32, ptr %139, align 1
  store i32 %137, ptr %115, align 1
  %141 = getelementptr inbounds nuw i8, ptr %115, i64 %113
  %142 = getelementptr inbounds i8, ptr %141, i64 -4
  store i32 %140, ptr %142, align 1
  br label %155

143:                                              ; preds = %134
  %144 = icmp eq ptr %110, %6
  br i1 %144, label %155, label %145

145:                                              ; preds = %143
  %146 = lshr i64 %113, 1
  %147 = getelementptr inbounds nuw i8, ptr %6, i64 %146
  %148 = load i8, ptr %147, align 1, !tbaa !19
  %149 = add nsw i64 %113, -1
  %150 = getelementptr inbounds nuw i8, ptr %6, i64 %149
  %151 = load i8, ptr %150, align 1, !tbaa !19
  %152 = load i8, ptr %6, align 8, !tbaa !19
  store i8 %152, ptr %115, align 1, !tbaa !19
  %153 = getelementptr inbounds nuw i8, ptr %115, i64 %146
  store i8 %148, ptr %153, align 1, !tbaa !19
  %154 = getelementptr inbounds nuw i8, ptr %115, i64 %149
  store i8 %151, ptr %154, align 1, !tbaa !19
  br label %155

155:                                              ; preds = %117, %120, %127, %136, %143, %145
  %156 = getelementptr inbounds nuw i8, ptr %115, i64 %113
  store i8 0, ptr %156, align 1, !tbaa !19
  br label %157

157:                                              ; preds = %31, %155
  %158 = phi ptr [ %115, %155 ], [ %30, %31 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  ret ptr %158
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %23

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #58
  unreachable

11:                                               ; preds = %7
  %12 = mul i64 %3, %1
  %13 = add i64 %12, 1
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef false)
  br label %17

15:                                               ; preds = %17
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %12
  store i8 0, ptr %16, align 1, !tbaa !19
  br label %23

17:                                               ; preds = %11, %17
  %18 = phi i64 [ %21, %17 ], [ 0, %11 ]
  %19 = mul i64 %18, %3
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 %19
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr nonnull align 1 %0, i64 %3, i1 false)
  %21 = add nuw nsw i64 %18, 1
  %22 = icmp eq i64 %21, %1
  br i1 %22, label %15, label %17, !llvm.loop !62

23:                                               ; preds = %2, %15
  %24 = phi ptr [ %14, %15 ], [ @.str.10, %2 ]
  ret ptr %24
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #16 {
  %3 = icmp eq ptr %0, %1
  br i1 %3, label %28, label %4

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = zext i8 %5 to i32
  %7 = load i8, ptr %1, align 1, !tbaa !19
  %8 = zext i8 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = icmp ne i32 %9, 0
  %11 = icmp eq i8 %7, 0
  %12 = or i1 %11, %10
  br i1 %12, label %28, label %13

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = zext i8 %15 to i32
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %18 = load i8, ptr %17, align 1, !tbaa !19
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
define internal i64 @rt_text_length(ptr noundef %0) local_unnamed_addr #17 {
  %2 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = ptrtoint ptr %0 to i64
  %4 = lshr i64 %3, 4
  %5 = and i64 %4, 15
  %6 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %5
  %7 = load ptr, ptr %6, align 8, !tbaa !63, !noalias !65
  %8 = icmp eq ptr %7, %0
  br i1 %8, label %9, label %10

9:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !68
  br label %11

10:                                               ; preds = %1
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %2, ptr noundef %0)
  br label %11

11:                                               ; preds = %9, %10
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !69
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret i64 %13
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = ptrtoint ptr %0 to i64
  %5 = lshr i64 %4, 4
  %6 = and i64 %5, 15
  %7 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %6
  %8 = load ptr, ptr %7, align 8, !tbaa !63
  %9 = icmp eq ptr %8, %0
  br i1 %9, label %10, label %23, !prof !70

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %12 = load i8, ptr %11, align 8, !tbaa !71, !range !43, !noundef !72
  %13 = trunc nuw i8 %12 to i1
  br i1 %13, label %14, label %23, !prof !70

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %16 = load i64, ptr %15, align 8, !tbaa !69
  %17 = icmp ult i64 %1, %16
  br i1 %17, label %18, label %23, !prof !70

18:                                               ; preds = %14
  %19 = getelementptr inbounds i8, ptr %0, i64 %1
  %20 = load i8, ptr %19, align 1, !tbaa !19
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
  %4 = alloca [16 x i8], align 1
  %5 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %6 = ptrtoint ptr %0 to i64
  %7 = lshr i64 %6, 4
  %8 = and i64 %7, 15
  %9 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %8
  %10 = load ptr, ptr %9, align 8, !tbaa !63, !noalias !73
  %11 = icmp eq ptr %10, %0
  br i1 %11, label %12, label %13

12:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %9, i64 24, i1 false), !tbaa.struct !68
  br label %14

13:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %5, ptr noundef %0)
  br label %14

14:                                               ; preds = %12, %13
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %16 = load i64, ptr %15, align 8, !tbaa !69
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %16, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %16
  br i1 %20, label %22, label %21

21:                                               ; preds = %14
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %16, i32 noundef %2) #58
  unreachable

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %24 = load i8, ptr %23, align 8, !tbaa !71, !range !43, !noundef !72
  %25 = trunc nuw i8 %24 to i1
  br i1 %25, label %26, label %28

26:                                               ; preds = %22
  %27 = getelementptr inbounds i8, ptr %0, i64 %19
  br label %45

28:                                               ; preds = %22
  %29 = icmp sgt i64 %19, 0
  br i1 %29, label %30, label %45

30:                                               ; preds = %28
  %31 = load i8, ptr %0, align 1, !tbaa !19
  br label %34

32:                                               ; preds = %40
  %33 = icmp samesign ugt i64 %36, 1
  br i1 %33, label %34, label %48, !llvm.loop !76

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
  %43 = load i8, ptr %42, align 1, !tbaa !19
  %44 = icmp slt i8 %43, -64
  br i1 %44, label %40, label %32, !llvm.loop !77

45:                                               ; preds = %34, %26, %28
  %46 = phi ptr [ %27, %26 ], [ %0, %28 ], [ %37, %34 ]
  %47 = load i8, ptr %46, align 1, !tbaa !19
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
  %58 = load i8, ptr %57, align 1, !tbaa !19
  %59 = icmp slt i8 %58, -64
  br i1 %59, label %55, label %60, !llvm.loop !77

60:                                               ; preds = %55
  %61 = ptrtoint ptr %57 to i64
  %62 = ptrtoint ptr %50 to i64
  %63 = sub i64 %61, %62
  %64 = add i64 %63, 1
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %64, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %72, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %65, ptr noundef nonnull readonly align 1 dereferenceable(16) %50, i64 16, i1 false)
  %73 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  %74 = getelementptr inbounds i8, ptr %73, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %74, ptr noundef nonnull align 1 dereferenceable(16) %4, i64 16, i1 false)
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
  %96 = load i8, ptr %95, align 1, !tbaa !19
  %97 = add nsw i64 %63, -1
  %98 = getelementptr inbounds nuw i8, ptr %50, i64 %97
  %99 = load i8, ptr %98, align 1, !tbaa !19
  %100 = load i8, ptr %50, align 1, !tbaa !19
  store i8 %100, ptr %65, align 1, !tbaa !19
  %101 = getelementptr inbounds nuw i8, ptr %65, i64 %94
  store i8 %96, ptr %101, align 1, !tbaa !19
  %102 = getelementptr inbounds nuw i8, ptr %65, i64 %97
  store i8 %99, ptr %102, align 1, !tbaa !19
  br label %103

103:                                              ; preds = %93, %86, %77, %70, %67
  %104 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  store i8 0, ptr %104, align 1, !tbaa !19
  br label %105

105:                                              ; preds = %52, %103
  %106 = phi ptr [ %54, %52 ], [ %65, %103 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %106
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 1
  %5 = alloca [16 x i8], align 1
  %6 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %7 = ptrtoint ptr %0 to i64
  %8 = lshr i64 %7, 4
  %9 = and i64 %8, 15
  %10 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !63, !noalias !78
  %12 = icmp eq ptr %11, %0
  br i1 %12, label %13, label %14

13:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %10, i64 24, i1 false), !tbaa.struct !68
  br label %15

14:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %6, ptr noundef %0)
  br label %15

15:                                               ; preds = %13, %14
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !69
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
  %33 = load i8, ptr %32, align 8, !tbaa !71, !range !43, !noundef !72
  %34 = trunc nuw i8 %33 to i1
  br i1 %34, label %35, label %87

35:                                               ; preds = %31
  %36 = sub nsw i64 %29, %23
  %37 = icmp eq i64 %36, 1
  %38 = getelementptr inbounds i8, ptr %0, i64 %23
  br i1 %37, label %39, label %43

39:                                               ; preds = %35
  %40 = load i8, ptr %38, align 1, !tbaa !19
  %41 = zext i8 %40 to i64
  %42 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %41
  br label %168

43:                                               ; preds = %35
  %44 = add i64 %36, 1
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %52, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %45, ptr noundef nonnull readonly align 1 dereferenceable(16) %38, i64 16, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  %54 = getelementptr inbounds i8, ptr %53, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %54, ptr noundef nonnull align 1 dereferenceable(16) %5, i64 16, i1 false)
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
  %78 = load i8, ptr %77, align 1, !tbaa !19
  %79 = add nsw i64 %36, -1
  %80 = getelementptr inbounds nuw i8, ptr %38, i64 %79
  %81 = load i8, ptr %80, align 1, !tbaa !19
  %82 = load i8, ptr %38, align 1, !tbaa !19
  store i8 %82, ptr %45, align 1, !tbaa !19
  %83 = getelementptr inbounds nuw i8, ptr %45, i64 %76
  store i8 %78, ptr %83, align 1, !tbaa !19
  %84 = getelementptr inbounds nuw i8, ptr %45, i64 %79
  store i8 %81, ptr %84, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %47, %50, %57, %66, %73, %75
  %86 = getelementptr inbounds nuw i8, ptr %45, i64 %36
  store i8 0, ptr %86, align 1, !tbaa !19
  br label %168

87:                                               ; preds = %31
  %88 = icmp sgt i64 %23, 0
  %89 = load i8, ptr %0, align 1, !tbaa !19
  br i1 %88, label %92, label %103

90:                                               ; preds = %98
  %91 = icmp samesign ugt i64 %94, 1
  br i1 %91, label %92, label %103, !llvm.loop !76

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
  %101 = load i8, ptr %100, align 1, !tbaa !19
  %102 = icmp slt i8 %101, -64
  br i1 %102, label %98, label %90, !llvm.loop !77

103:                                              ; preds = %90, %92, %87
  %104 = phi i8 [ %89, %87 ], [ 0, %92 ], [ %101, %90 ]
  %105 = phi ptr [ %0, %87 ], [ %95, %92 ], [ %100, %90 ]
  %106 = sub nsw i64 %29, %23
  br label %109

107:                                              ; preds = %115
  %108 = icmp samesign ugt i64 %111, 1
  br i1 %108, label %109, label %120, !llvm.loop !76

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
  %118 = load i8, ptr %117, align 1, !tbaa !19
  %119 = icmp slt i8 %118, -64
  br i1 %119, label %115, label %107, !llvm.loop !77

120:                                              ; preds = %107, %109
  %121 = phi ptr [ %112, %109 ], [ %117, %107 ]
  %122 = ptrtoint ptr %121 to i64
  %123 = ptrtoint ptr %105 to i64
  %124 = sub i64 %122, %123
  %125 = add i64 %124, 1
  %126 = tail call fastcc ptr @rt_alloc(i64 noundef %125, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %133, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %126, ptr noundef nonnull readonly align 1 dereferenceable(16) %105, i64 16, i1 false)
  %134 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  %135 = getelementptr inbounds i8, ptr %134, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %135, ptr noundef nonnull align 1 dereferenceable(16) %4, i64 16, i1 false)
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
  %159 = load i8, ptr %158, align 1, !tbaa !19
  %160 = add nsw i64 %124, -1
  %161 = getelementptr inbounds nuw i8, ptr %105, i64 %160
  %162 = load i8, ptr %161, align 1, !tbaa !19
  %163 = load i8, ptr %105, align 1, !tbaa !19
  store i8 %163, ptr %126, align 1, !tbaa !19
  %164 = getelementptr inbounds nuw i8, ptr %126, i64 %157
  store i8 %159, ptr %164, align 1, !tbaa !19
  %165 = getelementptr inbounds nuw i8, ptr %126, i64 %160
  store i8 %162, ptr %165, align 1, !tbaa !19
  br label %166

166:                                              ; preds = %128, %131, %138, %147, %154, %156
  %167 = getelementptr inbounds nuw i8, ptr %126, i64 %124
  store i8 0, ptr %167, align 1, !tbaa !19
  br label %168

168:                                              ; preds = %39, %85, %15, %166
  %169 = phi ptr [ %126, %166 ], [ @.str.10, %15 ], [ %42, %39 ], [ %45, %85 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  ret ptr %169
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
  %4 = zext i8 %3 to i32
  %5 = icmp eq i8 %3, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #62
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #62
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp ne ptr %15, null
  %17 = zext i1 %16 to i64
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_digit(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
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
  %11 = load i8, ptr %10, align 1, !tbaa !19
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %13, label %4, !llvm.loop !81

13:                                               ; preds = %9, %4, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %9 ], [ 0, %4 ]
  ret i64 %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_letter(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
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
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %4, !llvm.loop !82

16:                                               ; preds = %4, %12, %1
  %17 = phi i64 [ 0, %1 ], [ 1, %12 ], [ 0, %4 ]
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_space(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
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
  %12 = load i8, ptr %11, align 1, !tbaa !19
  br label %4, !llvm.loop !83

13:                                               ; preds = %4, %7, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %4 ], [ 0, %7 ]
  ret i64 %14
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #62
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #62
  %11 = icmp eq i32 %10, 0
  %12 = zext i1 %11 to i64
  br label %13

13:                                               ; preds = %6, %2
  %14 = phi i64 [ 0, %2 ], [ %12, %6 ]
  ret i64 %14
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_before(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = load i8, ptr %1, align 1, !tbaa !19
  %5 = zext i8 %4 to i32
  %6 = icmp eq i8 %4, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %9 = load i8, ptr %8, align 1, !tbaa !19
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  %12 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %5) #62
  br label %15

13:                                               ; preds = %7, %2
  %14 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #62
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
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %30, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %32 = getelementptr inbounds i8, ptr %31, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %32, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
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
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = add nsw i64 %21, -1
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = load i8, ptr %0, align 1, !tbaa !19
  store i8 %60, ptr %23, align 1, !tbaa !19
  %61 = getelementptr inbounds nuw i8, ptr %23, i64 %54
  store i8 %56, ptr %61, align 1, !tbaa !19
  %62 = getelementptr inbounds nuw i8, ptr %23, i64 %57
  store i8 %59, ptr %62, align 1, !tbaa !19
  br label %63

63:                                               ; preds = %25, %28, %35, %44, %51, %53
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %64, align 1, !tbaa !19
  br label %65

65:                                               ; preds = %15, %63
  %66 = phi ptr [ %23, %63 ], [ %0, %15 ]
  ret ptr %66
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_after(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = load i8, ptr %1, align 1, !tbaa !19
  %5 = zext i8 %4 to i32
  %6 = icmp eq i8 %4, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %9 = load i8, ptr %8, align 1, !tbaa !19
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  %12 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %5) #62
  br label %15

13:                                               ; preds = %7, %2
  %14 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #62
  br label %15

15:                                               ; preds = %11, %13
  %16 = phi ptr [ %12, %11 ], [ %14, %13 ]
  %17 = icmp eq ptr %16, null
  br i1 %17, label %65, label %18

18:                                               ; preds = %15
  %19 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 %19
  %21 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %20) #62
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %30, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %20, i64 16, i1 false)
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  %32 = getelementptr inbounds i8, ptr %31, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %32, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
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
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = add nsw i64 %21, -1
  %58 = getelementptr inbounds nuw i8, ptr %20, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = load i8, ptr %20, align 1, !tbaa !19
  store i8 %60, ptr %23, align 1, !tbaa !19
  %61 = getelementptr inbounds nuw i8, ptr %23, i64 %54
  store i8 %56, ptr %61, align 1, !tbaa !19
  %62 = getelementptr inbounds nuw i8, ptr %23, i64 %57
  store i8 %59, ptr %62, align 1, !tbaa !19
  br label %63

63:                                               ; preds = %25, %28, %35, %44, %51, %53
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %64, align 1, !tbaa !19
  br label %65

65:                                               ; preds = %15, %63
  %66 = phi ptr [ %23, %63 ], [ @.str.10, %15 ]
  ret ptr %66
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #19 {
  %3 = ptrtoint ptr %0 to i64
  %4 = alloca %struct.Known, align 8
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #62
  %6 = ptrtoint ptr %5 to i64
  %7 = icmp eq ptr %5, null
  br i1 %7, label %86, label %8

8:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %9 = lshr i64 %3, 4
  %10 = and i64 %9, 15
  %11 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %10
  %12 = load ptr, ptr %11, align 8, !tbaa !63, !noalias !84
  %13 = icmp eq ptr %12, %0
  br i1 %13, label %14, label %15

14:                                               ; preds = %8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %11, i64 24, i1 false), !tbaa.struct !68
  br label %16

15:                                               ; preds = %8
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef nonnull %0)
  br label %16

16:                                               ; preds = %14, %15
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %18 = load i8, ptr %17, align 8, !tbaa !71, !range !43, !noundef !72
  %19 = trunc nuw i8 %18 to i1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br i1 %19, label %75, label %20

20:                                               ; preds = %16
  %21 = icmp ult ptr %0, %5
  br i1 %21, label %22, label %86

22:                                               ; preds = %20
  %23 = sub i64 %6, %3
  %24 = icmp ult i64 %23, 8
  br i1 %24, label %72, label %25

25:                                               ; preds = %22
  %26 = icmp ult i64 %23, 32
  br i1 %26, label %53, label %27

27:                                               ; preds = %25
  %28 = and i64 %23, 24
  %29 = and i64 %23, -32
  br label %30

30:                                               ; preds = %30, %27
  %31 = phi i64 [ 0, %27 ], [ %44, %30 ]
  %32 = phi <16 x i64> [ zeroinitializer, %27 ], [ %42, %30 ]
  %33 = phi <16 x i64> [ zeroinitializer, %27 ], [ %43, %30 ]
  %34 = getelementptr i8, ptr %0, i64 %31
  %35 = getelementptr i8, ptr %34, i64 16
  %36 = load <16 x i8>, ptr %34, align 1, !tbaa !19
  %37 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %38 = icmp sgt <16 x i8> %36, splat (i8 -65)
  %39 = icmp sgt <16 x i8> %37, splat (i8 -65)
  %40 = zext <16 x i1> %38 to <16 x i64>
  %41 = zext <16 x i1> %39 to <16 x i64>
  %42 = add <16 x i64> %32, %40
  %43 = add <16 x i64> %33, %41
  %44 = add nuw i64 %31, 32
  %45 = icmp eq i64 %44, %29
  br i1 %45, label %46, label %30, !llvm.loop !87

46:                                               ; preds = %30
  %47 = add <16 x i64> %43, %42
  %48 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %47)
  %49 = icmp eq i64 %23, %29
  br i1 %49, label %86, label %50

50:                                               ; preds = %46
  %51 = getelementptr i8, ptr %0, i64 %29
  %52 = icmp eq i64 %28, 0
  br i1 %52, label %72, label %53, !prof !88

53:                                               ; preds = %25, %50
  %54 = phi i64 [ %29, %50 ], [ 0, %25 ]
  %55 = phi i64 [ %48, %50 ], [ 0, %25 ]
  %56 = and i64 %23, -8
  %57 = getelementptr i8, ptr %0, i64 %56
  %58 = insertelement <8 x i64> <i64 poison, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0>, i64 %55, i64 0
  br label %59

59:                                               ; preds = %59, %53
  %60 = phi i64 [ %54, %53 ], [ %67, %59 ]
  %61 = phi <8 x i64> [ %58, %53 ], [ %66, %59 ]
  %62 = getelementptr i8, ptr %0, i64 %60
  %63 = load <8 x i8>, ptr %62, align 1, !tbaa !19
  %64 = icmp sgt <8 x i8> %63, splat (i8 -65)
  %65 = zext <8 x i1> %64 to <8 x i64>
  %66 = add <8 x i64> %61, %65
  %67 = add nuw i64 %60, 8
  %68 = icmp eq i64 %67, %56
  br i1 %68, label %69, label %59, !llvm.loop !89

69:                                               ; preds = %59
  %70 = tail call i64 @llvm.vector.reduce.add.v8i64(<8 x i64> %66)
  %71 = icmp eq i64 %23, %56
  br i1 %71, label %86, label %72

72:                                               ; preds = %22, %50, %69
  %73 = phi i64 [ 0, %22 ], [ %48, %50 ], [ %70, %69 ]
  %74 = phi ptr [ %0, %22 ], [ %51, %50 ], [ %57, %69 ]
  br label %77

75:                                               ; preds = %16
  %76 = sub i64 %6, %3
  br label %86

77:                                               ; preds = %72, %77
  %78 = phi i64 [ %83, %77 ], [ %73, %72 ]
  %79 = phi ptr [ %84, %77 ], [ %74, %72 ]
  %80 = load i8, ptr %79, align 1, !tbaa !19
  %81 = icmp sgt i8 %80, -65
  %82 = zext i1 %81 to i64
  %83 = add nuw nsw i64 %78, %82
  %84 = getelementptr inbounds nuw i8, ptr %79, i64 1
  %85 = icmp eq ptr %84, %5
  br i1 %85, label %86, label %77, !llvm.loop !90

86:                                               ; preds = %77, %46, %69, %20, %2, %75
  %87 = phi i64 [ %76, %75 ], [ -1, %2 ], [ 0, %20 ], [ %70, %69 ], [ %48, %46 ], [ %83, %77 ]
  ret i64 %87
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find_from(ptr noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #19 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = ptrtoint ptr %0 to i64
  %6 = lshr i64 %5, 4
  %7 = and i64 %6, 15
  %8 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %7
  %9 = load ptr, ptr %8, align 8, !tbaa !63, !noalias !91
  %10 = icmp eq ptr %9, %0
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %8, i64 24, i1 false), !tbaa.struct !68
  br label %13

12:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %0)
  br label %13

13:                                               ; preds = %11, %12
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !69
  %16 = icmp slt i64 %2, 0
  %17 = select i1 %16, i64 %15, i64 0
  %18 = add nsw i64 %17, %2
  %19 = icmp slt i64 %18, 0
  %20 = tail call i64 @llvm.smin.i64(i64 %18, i64 %15)
  %21 = select i1 %19, i64 0, i64 %20
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %23 = load i8, ptr %22, align 8, !tbaa !71, !range !43, !noundef !72
  %24 = trunc nuw i8 %23 to i1
  br i1 %24, label %46, label %25

25:                                               ; preds = %13
  %26 = icmp sgt i64 %21, 0
  br i1 %26, label %27, label %50

27:                                               ; preds = %25
  %28 = load i8, ptr %0, align 1, !tbaa !19
  br label %31

29:                                               ; preds = %37
  %30 = icmp samesign ugt i64 %33, 1
  br i1 %30, label %31, label %42, !llvm.loop !76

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
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = icmp slt i8 %40, -64
  br i1 %41, label %37, label %29, !llvm.loop !77

42:                                               ; preds = %31, %29
  %43 = phi ptr [ %39, %29 ], [ %34, %31 ]
  %44 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %43, ptr noundef nonnull dereferenceable(1) %1) #62
  %45 = icmp eq ptr %44, null
  br i1 %45, label %125, label %53

46:                                               ; preds = %13
  %47 = getelementptr inbounds i8, ptr %0, i64 %21
  %48 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %47, ptr noundef nonnull dereferenceable(1) %1) #62
  %49 = icmp eq ptr %48, null
  br i1 %49, label %125, label %113

50:                                               ; preds = %25
  %51 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #62
  %52 = icmp eq ptr %51, null
  br i1 %52, label %125, label %53

53:                                               ; preds = %42, %50
  %54 = phi ptr [ %0, %50 ], [ %43, %42 ]
  %55 = phi ptr [ %51, %50 ], [ %44, %42 ]
  %56 = icmp ult ptr %54, %55
  br i1 %56, label %57, label %125

57:                                               ; preds = %53
  %58 = ptrtoint ptr %54 to i64
  %59 = ptrtoint ptr %55 to i64
  %60 = sub i64 %59, %58
  %61 = icmp ult i64 %60, 8
  br i1 %61, label %110, label %62

62:                                               ; preds = %57
  %63 = icmp ult i64 %60, 32
  br i1 %63, label %91, label %64

64:                                               ; preds = %62
  %65 = and i64 %60, 24
  %66 = and i64 %60, -32
  %67 = insertelement <16 x i64> <i64 poison, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0>, i64 %21, i64 0
  br label %68

68:                                               ; preds = %68, %64
  %69 = phi i64 [ 0, %64 ], [ %82, %68 ]
  %70 = phi <16 x i64> [ %67, %64 ], [ %80, %68 ]
  %71 = phi <16 x i64> [ zeroinitializer, %64 ], [ %81, %68 ]
  %72 = getelementptr i8, ptr %54, i64 %69
  %73 = getelementptr i8, ptr %72, i64 16
  %74 = load <16 x i8>, ptr %72, align 1, !tbaa !19
  %75 = load <16 x i8>, ptr %73, align 1, !tbaa !19
  %76 = icmp sgt <16 x i8> %74, splat (i8 -65)
  %77 = icmp sgt <16 x i8> %75, splat (i8 -65)
  %78 = zext <16 x i1> %76 to <16 x i64>
  %79 = zext <16 x i1> %77 to <16 x i64>
  %80 = add <16 x i64> %70, %78
  %81 = add <16 x i64> %71, %79
  %82 = add nuw i64 %69, 32
  %83 = icmp eq i64 %82, %66
  br i1 %83, label %84, label %68, !llvm.loop !94

84:                                               ; preds = %68
  %85 = add <16 x i64> %81, %80
  %86 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %85)
  %87 = icmp eq i64 %60, %66
  br i1 %87, label %125, label %88

88:                                               ; preds = %84
  %89 = getelementptr i8, ptr %54, i64 %66
  %90 = icmp eq i64 %65, 0
  br i1 %90, label %110, label %91, !prof !88

91:                                               ; preds = %62, %88
  %92 = phi i64 [ %66, %88 ], [ 0, %62 ]
  %93 = phi i64 [ %86, %88 ], [ %21, %62 ]
  %94 = and i64 %60, -8
  %95 = getelementptr i8, ptr %54, i64 %94
  %96 = insertelement <8 x i64> <i64 poison, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0>, i64 %93, i64 0
  br label %97

97:                                               ; preds = %97, %91
  %98 = phi i64 [ %92, %91 ], [ %105, %97 ]
  %99 = phi <8 x i64> [ %96, %91 ], [ %104, %97 ]
  %100 = getelementptr i8, ptr %54, i64 %98
  %101 = load <8 x i8>, ptr %100, align 1, !tbaa !19
  %102 = icmp sgt <8 x i8> %101, splat (i8 -65)
  %103 = zext <8 x i1> %102 to <8 x i64>
  %104 = add <8 x i64> %99, %103
  %105 = add nuw i64 %98, 8
  %106 = icmp eq i64 %105, %94
  br i1 %106, label %107, label %97, !llvm.loop !95

107:                                              ; preds = %97
  %108 = tail call i64 @llvm.vector.reduce.add.v8i64(<8 x i64> %104)
  %109 = icmp eq i64 %60, %94
  br i1 %109, label %125, label %110

110:                                              ; preds = %57, %88, %107
  %111 = phi ptr [ %54, %57 ], [ %89, %88 ], [ %95, %107 ]
  %112 = phi i64 [ %21, %57 ], [ %86, %88 ], [ %108, %107 ]
  br label %116

113:                                              ; preds = %46
  %114 = ptrtoint ptr %48 to i64
  %115 = sub i64 %114, %5
  br label %125

116:                                              ; preds = %110, %116
  %117 = phi ptr [ %123, %116 ], [ %111, %110 ]
  %118 = phi i64 [ %122, %116 ], [ %112, %110 ]
  %119 = load i8, ptr %117, align 1, !tbaa !19
  %120 = icmp sgt i8 %119, -65
  %121 = zext i1 %120 to i64
  %122 = add nsw i64 %118, %121
  %123 = getelementptr inbounds nuw i8, ptr %117, i64 1
  %124 = icmp eq ptr %123, %55
  br i1 %124, label %125, label %116, !llvm.loop !96

125:                                              ; preds = %116, %84, %107, %46, %50, %53, %42, %113
  %126 = phi i64 [ %115, %113 ], [ -1, %42 ], [ %21, %53 ], [ -1, %46 ], [ -1, %50 ], [ %108, %107 ], [ %86, %84 ], [ %122, %116 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i64 %126
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_count(ptr noundef readonly %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %9, label %6

6:                                                ; preds = %3
  %7 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #62
  %8 = icmp eq ptr %7, null
  br i1 %8, label %17, label %10

9:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.11, i32 noundef %2) #58
  unreachable

10:                                               ; preds = %6, %10
  %11 = phi ptr [ %15, %10 ], [ %7, %6 ]
  %12 = phi i64 [ %13, %10 ], [ 0, %6 ]
  %13 = add nuw nsw i64 %12, 1
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 %4
  %15 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %14, ptr noundef nonnull dereferenceable(1) %1) #62
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %10, !llvm.loop !97

17:                                               ; preds = %10, %6
  %18 = phi i64 [ 0, %6 ], [ %13, %10 ]
  ret i64 %18
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_reverse(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  %6 = load i8, ptr %0, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %24, label %8

8:                                                ; preds = %1, %16
  %9 = phi ptr [ %13, %16 ], [ %0, %1 ]
  %10 = phi ptr [ %21, %16 ], [ %5, %1 ]
  br label %11

11:                                               ; preds = %8, %11
  %12 = phi ptr [ %13, %11 ], [ %9, %8 ]
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp slt i8 %14, -64
  br i1 %15, label %11, label %16, !llvm.loop !77

16:                                               ; preds = %11
  %17 = ptrtoint ptr %13 to i64
  %18 = ptrtoint ptr %9 to i64
  %19 = sub i64 %17, %18
  %20 = sub i64 0, %19
  %21 = getelementptr inbounds i8, ptr %10, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %21, ptr noundef nonnull align 1 dereferenceable(1) %9, i64 %19, i1 false)
  %22 = load i8, ptr %13, align 1, !tbaa !19
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %24, label %8, !llvm.loop !98

24:                                               ; preds = %16, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_code(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = load i8, ptr %0, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.12, i32 noundef %1) #58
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
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = icmp slt i8 %24, -64
  br i1 %25, label %26, label %33

26:                                               ; preds = %19
  %27 = add nsw i32 %20, -1
  %28 = shl i64 %21, 6
  %29 = and i8 %24, 63
  %30 = zext nneg i8 %29 to i64
  %31 = or disjoint i64 %28, %30
  %32 = icmp eq i32 %27, 0
  br i1 %32, label %33, label %19, !llvm.loop !99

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
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %1) #58
  unreachable

10:                                               ; preds = %2
  %11 = icmp samesign ult i64 %0, 128
  br i1 %11, label %12, label %14

12:                                               ; preds = %10
  %13 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %0
  br label %57

14:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %15 = icmp samesign ult i64 %0, 2048
  %16 = icmp samesign ult i64 %0, 65536
  %17 = select i1 %16, i32 3, i32 4
  %18 = select i1 %15, i32 2, i32 %17
  %19 = zext nneg i32 %18 to i64
  %20 = add nsw i64 %19, -1
  br label %47

21:                                               ; preds = %47
  %22 = lshr exact i32 3840, %18
  %23 = and i32 %22, 240
  %24 = zext nneg i32 %23 to i64
  %25 = or i64 %54, %24
  %26 = trunc i64 %25 to i8
  store i8 %26, ptr %3, align 4, !tbaa !19
  %27 = add nuw nsw i64 %19, 1
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef %27, i1 noundef false)
  %29 = icmp samesign ugt i32 %18, 3
  br i1 %29, label %30, label %37

30:                                               ; preds = %21
  %31 = load i32, ptr %3, align 4
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 %19
  %33 = getelementptr inbounds i8, ptr %32, i64 -4
  %34 = load i32, ptr %33, align 1
  store i32 %31, ptr %28, align 1
  %35 = getelementptr inbounds nuw i8, ptr %28, i64 %19
  %36 = getelementptr inbounds i8, ptr %35, i64 -4
  store i32 %34, ptr %36, align 1
  br label %45

37:                                               ; preds = %21
  %38 = lshr i64 %19, 1
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 %38
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 %20
  %42 = load i8, ptr %41, align 1, !tbaa !19
  store i8 %26, ptr %28, align 1, !tbaa !19
  %43 = getelementptr inbounds nuw i8, ptr %28, i64 %38
  store i8 %40, ptr %43, align 1, !tbaa !19
  %44 = getelementptr inbounds nuw i8, ptr %28, i64 %20
  store i8 %42, ptr %44, align 1, !tbaa !19
  br label %45

45:                                               ; preds = %30, %37
  %46 = getelementptr inbounds nuw i8, ptr %28, i64 %19
  store i8 0, ptr %46, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %57

47:                                               ; preds = %14, %47
  %48 = phi i64 [ %55, %47 ], [ %20, %14 ]
  %49 = phi i64 [ %54, %47 ], [ %0, %14 ]
  %50 = trunc i64 %49 to i8
  %51 = and i8 %50, 63
  %52 = or disjoint i8 %51, -128
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 %48
  store i8 %52, ptr %53, align 1, !tbaa !19
  %54 = lshr i64 %49, 6
  %55 = add nsw i64 %48, -1
  %56 = icmp eq i64 %55, 0
  br i1 %56, label %21, label %47, !llvm.loop !100

57:                                               ; preds = %45, %12
  %58 = phi ptr [ %13, %12 ], [ %28, %45 ]
  ret ptr %58
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #62
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %62, label %7

7:                                                ; preds = %3
  %8 = load i8, ptr %1, align 1, !tbaa !19
  %9 = zext i8 %8 to i32
  %10 = icmp eq i8 %8, 0
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 1
  br label %12

12:                                               ; preds = %7, %27
  %13 = phi i64 [ %28, %27 ], [ 0, %7 ]
  %14 = phi ptr [ %29, %27 ], [ %0, %7 ]
  br i1 %10, label %20, label %15

15:                                               ; preds = %12
  %16 = load i8, ptr %11, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %15
  %19 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %14, i32 noundef %9) #62
  br label %22

20:                                               ; preds = %15, %12
  %21 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %14, ptr noundef nonnull readonly dereferenceable(1) %1) #62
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
  br label %12, !llvm.loop !101

30:                                               ; preds = %25
  %31 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %32 = sub i64 %5, %4
  %33 = mul i64 %32, %13
  %34 = add i64 %33, 1
  %35 = add i64 %34, %31
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef false)
  br label %37

37:                                               ; preds = %55, %30
  %38 = phi ptr [ %0, %30 ], [ %61, %55 ]
  %39 = phi ptr [ %36, %30 ], [ %60, %55 ]
  %40 = load i8, ptr %1, align 1, !tbaa !19
  %41 = zext i8 %40 to i32
  %42 = icmp eq i8 %40, 0
  br i1 %42, label %48, label %43

43:                                               ; preds = %37
  %44 = load i8, ptr %11, align 1, !tbaa !19
  %45 = icmp eq i8 %44, 0
  br i1 %45, label %46, label %48

46:                                               ; preds = %43
  %47 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %38, i32 noundef %41) #62
  br label %50

48:                                               ; preds = %43, %37
  %49 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %38, ptr noundef nonnull readonly dereferenceable(1) %1) #62
  br label %50

50:                                               ; preds = %46, %48
  %51 = phi ptr [ %47, %46 ], [ %49, %48 ]
  %52 = icmp eq ptr %51, null
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) %38) #45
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
  br label %37, !llvm.loop !102

62:                                               ; preds = %25, %3, %53
  %63 = phi ptr [ %36, %53 ], [ %0, %3 ], [ %0, %25 ]
  ret ptr %63
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #20

; Function Attrs: nounwind uwtable
define internal ptr @rt_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  br label %3

3:                                                ; preds = %6, %1
  %4 = phi ptr [ %0, %1 ], [ %7, %6 ]
  %5 = load i8, ptr %4, align 1, !tbaa !19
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
  br label %3, !llvm.loop !103

8:                                                ; preds = %3
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %4) #62
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %18, %8
  %12 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef false)
  br label %58

13:                                               ; preds = %8, %18
  %14 = phi i64 [ %19, %18 ], [ %9, %8 ]
  %15 = getelementptr i8, ptr %4, i64 %14
  %16 = getelementptr i8, ptr %15, i64 -1
  %17 = load i8, ptr %16, align 1, !tbaa !19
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
  br i1 %20, label %11, label %13, !llvm.loop !104

21:                                               ; preds = %13
  %22 = add i64 %14, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %29, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %23, ptr noundef nonnull readonly align 1 dereferenceable(16) %4, i64 16, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %31 = getelementptr inbounds i8, ptr %30, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %31, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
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
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = add nsw i64 %14, -1
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 %52
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = load i8, ptr %4, align 1, !tbaa !19
  store i8 %55, ptr %23, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw i8, ptr %23, i64 %49
  store i8 %51, ptr %56, align 1, !tbaa !19
  %57 = getelementptr inbounds nuw i8, ptr %23, i64 %52
  store i8 %54, ptr %57, align 1, !tbaa !19
  br label %58

58:                                               ; preds = %11, %25, %28, %34, %42, %48
  %59 = phi i64 [ %14, %25 ], [ %14, %28 ], [ %14, %34 ], [ %14, %42 ], [ 0, %11 ], [ %14, %48 ]
  %60 = phi ptr [ %23, %25 ], [ %23, %28 ], [ %23, %34 ], [ %23, %42 ], [ %12, %11 ], [ %23, %48 ]
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %59
  store i8 0, ptr %61, align 1, !tbaa !19
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @change_case(ptr noundef %0, i8 noundef 65, i8 noundef 90, i32 noundef 32)
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @change_case(ptr noundef readonly captures(none) %0, i8 noundef range(i8 65, 98) %1, i8 noundef range(i8 90, 123) %2, i32 noundef range(i32 -32, 33) %3) unnamed_addr #6 {
  %5 = alloca [16 x i8], align 1
  %6 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %7 = add i64 %6, 1
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %15, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %8, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  %17 = getelementptr inbounds i8, ptr %16, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %17, ptr noundef nonnull align 1 dereferenceable(16) %5, i64 16, i1 false)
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
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = add nsw i64 %6, -1
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 %42
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = load i8, ptr %0, align 1, !tbaa !19
  store i8 %45, ptr %8, align 1, !tbaa !19
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 %39
  store i8 %41, ptr %46, align 1, !tbaa !19
  %47 = getelementptr inbounds nuw i8, ptr %8, i64 %42
  store i8 %44, ptr %47, align 1, !tbaa !19
  br label %48

48:                                               ; preds = %10, %13, %20, %29, %36, %38
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  store i8 0, ptr %49, align 1, !tbaa !19
  %50 = load i8, ptr %8, align 1, !tbaa !19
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
  %58 = icmp ult i8 %56, %1
  %59 = icmp ugt i8 %56, %2
  %60 = or i1 %58, %59
  br i1 %60, label %63, label %61

61:                                               ; preds = %55
  %62 = add i8 %56, %53
  store i8 %62, ptr %57, align 1, !tbaa !19
  br label %63

63:                                               ; preds = %55, %61
  %64 = getelementptr inbounds nuw i8, ptr %57, i64 1
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = icmp eq i8 %65, 0
  br i1 %66, label %54, label %55, !llvm.loop !105
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @change_case(ptr noundef %0, i8 noundef 97, i8 noundef 122, i32 noundef -32)
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %4 = add i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %0, i64 16, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  %14 = getelementptr inbounds i8, ptr %13, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %14, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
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
  %38 = load i8, ptr %37, align 1, !tbaa !19
  %39 = add nsw i64 %3, -1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = load i8, ptr %0, align 1, !tbaa !19
  store i8 %42, ptr %5, align 1, !tbaa !19
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 %36
  store i8 %38, ptr %43, align 1, !tbaa !19
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 %39
  store i8 %41, ptr %44, align 1, !tbaa !19
  br label %45

45:                                               ; preds = %7, %10, %17, %26, %33, %35
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %46, align 1, !tbaa !19
  %47 = load i8, ptr %5, align 1, !tbaa !19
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
  store i8 %65, ptr %53, align 1, !tbaa !19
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
  %75 = load i8, ptr %74, align 1, !tbaa !19
  %76 = icmp eq i8 %75, 0
  br i1 %76, label %49, label %50, !llvm.loop !106
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 45
  %6 = zext i1 %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %8 = select i1 %5, i64 19, i64 18
  %9 = getelementptr i8, ptr %0, i64 %8
  %10 = load i8, ptr %7, align 1, !tbaa !19
  %11 = add i8 %10, -58
  %12 = icmp ult i8 %11, -10
  br i1 %12, label %177, label %13

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %15 = and i8 %10, 15
  %16 = zext nneg i8 %15 to i64
  %17 = load i8, ptr %14, align 1, !tbaa !19
  %18 = add i8 %17, -48
  %19 = icmp ult i8 %18, 10
  br i1 %19, label %20, label %170

20:                                               ; preds = %13
  %21 = mul nuw nsw i64 %16, 10
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 2
  %23 = and i8 %17, 15
  %24 = zext nneg i8 %23 to i64
  %25 = add nuw nsw i64 %21, %24
  %26 = load i8, ptr %22, align 1, !tbaa !19
  %27 = add i8 %26, -48
  %28 = icmp ult i8 %27, 10
  br i1 %28, label %29, label %170

29:                                               ; preds = %20
  %30 = mul nuw nsw i64 %25, 10
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 3
  %32 = and i8 %26, 15
  %33 = zext nneg i8 %32 to i64
  %34 = add nuw nsw i64 %30, %33
  %35 = load i8, ptr %31, align 1, !tbaa !19
  %36 = add i8 %35, -48
  %37 = icmp ult i8 %36, 10
  br i1 %37, label %38, label %170

38:                                               ; preds = %29
  %39 = mul nuw nsw i64 %34, 10
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %41 = and i8 %35, 15
  %42 = zext nneg i8 %41 to i64
  %43 = add nuw nsw i64 %39, %42
  %44 = load i8, ptr %40, align 1, !tbaa !19
  %45 = add i8 %44, -48
  %46 = icmp ult i8 %45, 10
  br i1 %46, label %47, label %170

47:                                               ; preds = %38
  %48 = mul nuw nsw i64 %43, 10
  %49 = getelementptr inbounds nuw i8, ptr %7, i64 5
  %50 = and i8 %44, 15
  %51 = zext nneg i8 %50 to i64
  %52 = add nuw nsw i64 %48, %51
  %53 = load i8, ptr %49, align 1, !tbaa !19
  %54 = add i8 %53, -48
  %55 = icmp ult i8 %54, 10
  br i1 %55, label %56, label %170

56:                                               ; preds = %47
  %57 = mul nuw nsw i64 %52, 10
  %58 = getelementptr inbounds nuw i8, ptr %7, i64 6
  %59 = and i8 %53, 15
  %60 = zext nneg i8 %59 to i64
  %61 = add nuw nsw i64 %57, %60
  %62 = load i8, ptr %58, align 1, !tbaa !19
  %63 = add i8 %62, -48
  %64 = icmp ult i8 %63, 10
  br i1 %64, label %65, label %170

65:                                               ; preds = %56
  %66 = mul nuw nsw i64 %61, 10
  %67 = getelementptr inbounds nuw i8, ptr %7, i64 7
  %68 = and i8 %62, 15
  %69 = zext nneg i8 %68 to i64
  %70 = add nuw nsw i64 %66, %69
  %71 = load i8, ptr %67, align 1, !tbaa !19
  %72 = add i8 %71, -48
  %73 = icmp ult i8 %72, 10
  br i1 %73, label %74, label %170

74:                                               ; preds = %65
  %75 = mul nuw nsw i64 %70, 10
  %76 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %77 = and i8 %71, 15
  %78 = zext nneg i8 %77 to i64
  %79 = add nuw nsw i64 %75, %78
  %80 = load i8, ptr %76, align 1, !tbaa !19
  %81 = add i8 %80, -48
  %82 = icmp ult i8 %81, 10
  br i1 %82, label %83, label %170

83:                                               ; preds = %74
  %84 = mul nuw nsw i64 %79, 10
  %85 = getelementptr inbounds nuw i8, ptr %7, i64 9
  %86 = and i8 %80, 15
  %87 = zext nneg i8 %86 to i64
  %88 = add nuw nsw i64 %84, %87
  %89 = load i8, ptr %85, align 1, !tbaa !19
  %90 = add i8 %89, -48
  %91 = icmp ult i8 %90, 10
  br i1 %91, label %92, label %170

92:                                               ; preds = %83
  %93 = mul nuw nsw i64 %88, 10
  %94 = getelementptr inbounds nuw i8, ptr %7, i64 10
  %95 = and i8 %89, 15
  %96 = zext nneg i8 %95 to i64
  %97 = add nuw nsw i64 %93, %96
  %98 = load i8, ptr %94, align 1, !tbaa !19
  %99 = add i8 %98, -48
  %100 = icmp ult i8 %99, 10
  br i1 %100, label %101, label %170

101:                                              ; preds = %92
  %102 = mul nuw nsw i64 %97, 10
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 11
  %104 = and i8 %98, 15
  %105 = zext nneg i8 %104 to i64
  %106 = add nuw nsw i64 %102, %105
  %107 = load i8, ptr %103, align 1, !tbaa !19
  %108 = add i8 %107, -48
  %109 = icmp ult i8 %108, 10
  br i1 %109, label %110, label %170

110:                                              ; preds = %101
  %111 = mul nuw nsw i64 %106, 10
  %112 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %113 = and i8 %107, 15
  %114 = zext nneg i8 %113 to i64
  %115 = add nuw nsw i64 %111, %114
  %116 = load i8, ptr %112, align 1, !tbaa !19
  %117 = add i8 %116, -48
  %118 = icmp ult i8 %117, 10
  br i1 %118, label %119, label %170

119:                                              ; preds = %110
  %120 = mul nuw nsw i64 %115, 10
  %121 = getelementptr inbounds nuw i8, ptr %7, i64 13
  %122 = and i8 %116, 15
  %123 = zext nneg i8 %122 to i64
  %124 = add nuw nsw i64 %120, %123
  %125 = load i8, ptr %121, align 1, !tbaa !19
  %126 = add i8 %125, -48
  %127 = icmp ult i8 %126, 10
  br i1 %127, label %128, label %170

128:                                              ; preds = %119
  %129 = mul nuw nsw i64 %124, 10
  %130 = getelementptr inbounds nuw i8, ptr %7, i64 14
  %131 = and i8 %125, 15
  %132 = zext nneg i8 %131 to i64
  %133 = add nuw nsw i64 %129, %132
  %134 = load i8, ptr %130, align 1, !tbaa !19
  %135 = add i8 %134, -48
  %136 = icmp ult i8 %135, 10
  br i1 %136, label %137, label %170

137:                                              ; preds = %128
  %138 = mul nuw nsw i64 %133, 10
  %139 = getelementptr inbounds nuw i8, ptr %7, i64 15
  %140 = and i8 %134, 15
  %141 = zext nneg i8 %140 to i64
  %142 = add nuw nsw i64 %138, %141
  %143 = load i8, ptr %139, align 1, !tbaa !19
  %144 = add i8 %143, -48
  %145 = icmp ult i8 %144, 10
  br i1 %145, label %146, label %170

146:                                              ; preds = %137
  %147 = mul nuw nsw i64 %142, 10
  %148 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %149 = and i8 %143, 15
  %150 = zext nneg i8 %149 to i64
  %151 = add nuw nsw i64 %147, %150
  %152 = load i8, ptr %148, align 1, !tbaa !19
  %153 = add i8 %152, -48
  %154 = icmp ult i8 %153, 10
  br i1 %154, label %155, label %170

155:                                              ; preds = %146
  %156 = mul nuw nsw i64 %151, 10
  %157 = getelementptr inbounds nuw i8, ptr %7, i64 17
  %158 = and i8 %152, 15
  %159 = zext nneg i8 %158 to i64
  %160 = add nuw nsw i64 %156, %159
  %161 = load i8, ptr %157, align 1, !tbaa !19
  %162 = add i8 %161, -48
  %163 = icmp ult i8 %162, 10
  br i1 %163, label %164, label %170

164:                                              ; preds = %155
  %165 = mul nuw nsw i64 %160, 10
  %166 = and i8 %161, 15
  %167 = zext nneg i8 %166 to i64
  %168 = add nuw nsw i64 %165, %167
  %169 = load i8, ptr %9, align 1, !tbaa !19
  br label %170

170:                                              ; preds = %13, %20, %29, %38, %47, %56, %65, %74, %83, %92, %101, %110, %119, %128, %137, %146, %155, %164
  %171 = phi i8 [ %17, %13 ], [ %26, %20 ], [ %35, %29 ], [ %44, %38 ], [ %53, %47 ], [ %62, %56 ], [ %71, %65 ], [ %80, %74 ], [ %89, %83 ], [ %98, %92 ], [ %107, %101 ], [ %116, %110 ], [ %125, %119 ], [ %134, %128 ], [ %143, %137 ], [ %152, %146 ], [ %161, %155 ], [ %169, %164 ]
  %172 = phi i64 [ %16, %13 ], [ %25, %20 ], [ %34, %29 ], [ %43, %38 ], [ %52, %47 ], [ %61, %56 ], [ %70, %65 ], [ %79, %74 ], [ %88, %83 ], [ %97, %92 ], [ %106, %101 ], [ %115, %110 ], [ %124, %119 ], [ %133, %128 ], [ %142, %137 ], [ %151, %146 ], [ %160, %155 ], [ %168, %164 ]
  %173 = icmp eq i8 %171, 0
  br i1 %173, label %174, label %177

174:                                              ; preds = %170
  %175 = sub nsw i64 0, %172
  %176 = select i1 %5, i64 %175, i64 %172
  br label %194

177:                                              ; preds = %2, %170
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %178 = tail call ptr @__errno_location() #63
  store i32 0, ptr %178, align 4, !tbaa !6
  %179 = call i64 @strtoll(ptr noundef nonnull %0, ptr noundef nonnull %3, i32 noundef 10) #45
  %180 = load ptr, ptr %3, align 8, !tbaa !15
  %181 = icmp eq ptr %180, %0
  br i1 %181, label %190, label %182

182:                                              ; preds = %177
  %183 = load i32, ptr %178, align 4, !tbaa !6
  %184 = icmp eq i32 %183, 0
  br i1 %184, label %185, label %190

185:                                              ; preds = %182
  %186 = tail call i64 @strspn(ptr noundef %180, ptr noundef nonnull @.str.14) #62
  %187 = getelementptr inbounds nuw i8, ptr %180, i64 %186
  %188 = load i8, ptr %187, align 1, !tbaa !19
  %189 = icmp eq i8 %188, 0
  br i1 %189, label %193, label %190

190:                                              ; preds = %185, %182, %177
  %191 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %0)
  %192 = tail call ptr @rt_join(ptr noundef %191, ptr noundef nonnull @.str.15)
  tail call void @rt_fail(ptr noundef %192, i32 noundef %1) #58
  unreachable

193:                                              ; preds = %185
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %194

194:                                              ; preds = %193, %174
  %195 = phi i64 [ %179, %193 ], [ %176, %174 ]
  ret i64 %195
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #21

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #22

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 45
  %6 = zext i1 %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  br label %8

8:                                                ; preds = %2, %29
  %9 = phi ptr [ %7, %2 ], [ %33, %29 ]
  %10 = phi i64 [ -1, %2 ], [ %32, %29 ]
  %11 = phi i64 [ 0, %2 ], [ %31, %29 ]
  %12 = phi i64 [ 0, %2 ], [ %30, %29 ]
  %13 = load i8, ptr %9, align 1, !tbaa !19
  %14 = add i8 %13, -48
  %15 = icmp ult i8 %14, 10
  br i1 %15, label %16, label %25

16:                                               ; preds = %8
  %17 = mul nsw i64 %12, 10
  %18 = and i8 %13, 15
  %19 = zext nneg i8 %18 to i64
  %20 = add nsw i64 %17, %19
  %21 = add nsw i64 %11, 1
  %22 = icmp sgt i64 %10, -1
  %23 = zext i1 %22 to i64
  %24 = add nsw i64 %10, %23
  br label %29

25:                                               ; preds = %8
  %26 = icmp eq i8 %13, 46
  %27 = icmp slt i64 %10, 0
  %28 = select i1 %26, i1 %27, i1 false
  br i1 %28, label %29, label %35

29:                                               ; preds = %25, %16
  %30 = phi i64 [ %20, %16 ], [ %12, %25 ]
  %31 = phi i64 [ %21, %16 ], [ %11, %25 ]
  %32 = phi i64 [ %24, %16 ], [ 0, %25 ]
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %34 = icmp slt i64 %31, 15
  br i1 %34, label %8, label %37, !llvm.loop !107

35:                                               ; preds = %25
  %36 = icmp eq i64 %11, 0
  br i1 %36, label %51, label %37

37:                                               ; preds = %29, %35
  %38 = phi i64 [ %12, %35 ], [ %30, %29 ]
  %39 = phi i64 [ %10, %35 ], [ %32, %29 ]
  %40 = phi ptr [ %9, %35 ], [ %33, %29 ]
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %51

43:                                               ; preds = %37
  %44 = sitofp i64 %38 to double
  %45 = tail call i64 @llvm.smax.i64(i64 %39, i64 0)
  %46 = getelementptr inbounds nuw double, ptr @rt_text_to_dec.powers, i64 %45
  %47 = load double, ptr %46, align 8, !tbaa !108
  %48 = fdiv double %44, %47
  %49 = fneg double %48
  %50 = select i1 %5, double %49, double %48
  br label %64

51:                                               ; preds = %37, %35
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %52 = call double @strtod(ptr noundef nonnull %0, ptr noundef nonnull %3) #45
  %53 = load ptr, ptr %3, align 8, !tbaa !15
  %54 = icmp eq ptr %53, %0
  br i1 %54, label %60, label %55

55:                                               ; preds = %51
  %56 = tail call i64 @strspn(ptr noundef %53, ptr noundef nonnull @.str.14) #62
  %57 = getelementptr inbounds nuw i8, ptr %53, i64 %56
  %58 = load i8, ptr %57, align 1, !tbaa !19
  %59 = icmp eq i8 %58, 0
  br i1 %59, label %63, label %60

60:                                               ; preds = %55, %51
  %61 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %0)
  %62 = tail call ptr @rt_join(ptr noundef %61, ptr noundef nonnull @.str.16)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #58
  unreachable

63:                                               ; preds = %55
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %64

64:                                               ; preds = %63, %43
  %65 = phi double [ %52, %63 ], [ %50, %43 ]
  ret double %65
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #22

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #58
  unreachable

6:                                                ; preds = %2
  %7 = fptosi double %0 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_order(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #23 {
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
  %9 = load i8, ptr %5, align 1, !tbaa !19
  %10 = zext i8 %9 to i32
  %11 = load i8, ptr %6, align 1, !tbaa !19
  %12 = zext i8 %11 to i32
  %13 = sub nsw i32 %10, %12
  %14 = icmp ne i32 %13, 0
  %15 = icmp eq i8 %11, 0
  %16 = or i1 %15, %14
  br i1 %16, label %42, label %17

17:                                               ; preds = %8
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %19 = load i8, ptr %18, align 1, !tbaa !19
  %20 = zext i8 %19 to i32
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !19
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
  %3 = icmp sgt i64 %0, 576460752303423487
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #58
  unreachable

5:                                                ; preds = %2
  %6 = icmp ult i64 %1, 2
  %7 = icmp eq i64 %1, 2
  %8 = select i1 %7, i64 2, i64 0
  %9 = select i1 %6, i64 3, i64 %8
  %10 = shl i64 %0, %9
  %11 = icmp sgt i64 %0, 0
  %12 = icmp ult i64 %10, 65
  %13 = select i1 %11, i1 %12, i1 false
  br i1 %13, label %14, label %19

14:                                               ; preds = %5
  %15 = add nuw nsw i64 %10, 32
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %1, ptr %17, align 8, !tbaa !110
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !113
  br label %26

19:                                               ; preds = %5
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !110
  %22 = icmp eq i64 %0, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef %24)
  store ptr %25, ptr %20, align 8, !tbaa !113
  br label %26

26:                                               ; preds = %19, %23, %14
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %0, ptr %28, align 8, !tbaa !114
  ret ptr %27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !115
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = load ptr, ptr %0, align 8, !tbaa !113
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !20
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_int(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = load ptr, ptr %0, align 8, !tbaa !113
  switch i64 %4, label %14 [
    i64 2, label %6
    i64 3, label %10
  ], !prof !116

6:                                                ; preds = %2
  %7 = getelementptr inbounds i32, ptr %5, i64 %1
  %8 = load i32, ptr %7, align 4, !tbaa !6
  %9 = sext i32 %8 to i64
  br label %17

10:                                               ; preds = %2
  %11 = getelementptr inbounds i8, ptr %5, i64 %1
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = zext i8 %12 to i64
  br label %17

14:                                               ; preds = %2
  %15 = getelementptr inbounds i64, ptr %5, i64 %1
  %16 = load i64, ptr %15, align 8, !tbaa !20
  br label %17

17:                                               ; preds = %10, %14, %6
  %18 = phi i64 [ %9, %6 ], [ %13, %10 ], [ %16, %14 ]
  ret i64 %18
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 256) i64 @rt_item_bool(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = load ptr, ptr %0, align 8, !tbaa !113
  %4 = getelementptr inbounds i8, ptr %3, i64 %1
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = zext i8 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_text(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 4
  %6 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %5, label %7, label %13

7:                                                ; preds = %2
  %8 = getelementptr inbounds i8, ptr %6, i64 %1
  %9 = load i8, ptr %8, align 1, !tbaa !19
  %10 = zext i8 %9 to i64
  %11 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %10
  %12 = ptrtoint ptr %11 to i64
  br label %16

13:                                               ; preds = %2
  %14 = getelementptr inbounds i64, ptr %6, i64 %1
  %15 = load i64, ptr %14, align 8, !tbaa !20
  br label %16

16:                                               ; preds = %13, %7
  %17 = phi i64 [ %12, %7 ], [ %15, %13 ]
  ret i64 %17
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #58
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !113
  %13 = getelementptr inbounds i64, ptr %12, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_int(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #58
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !110
  %14 = load ptr, ptr %0, align 8, !tbaa !113
  switch i64 %13, label %23 [
    i64 2, label %15
    i64 3, label %19
  ], !prof !116

15:                                               ; preds = %11
  %16 = getelementptr inbounds i32, ptr %14, i64 %8
  %17 = load i32, ptr %16, align 4, !tbaa !6
  %18 = sext i32 %17 to i64
  br label %26

19:                                               ; preds = %11
  %20 = getelementptr inbounds i8, ptr %14, i64 %8
  %21 = load i8, ptr %20, align 1, !tbaa !19
  %22 = zext i8 %21 to i64
  br label %26

23:                                               ; preds = %11
  %24 = getelementptr inbounds i64, ptr %14, i64 %8
  %25 = load i64, ptr %24, align 8, !tbaa !20
  br label %26

26:                                               ; preds = %15, %19, %23
  %27 = phi i64 [ %18, %15 ], [ %22, %19 ], [ %25, %23 ]
  ret i64 %27
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 256) i64 @rt_get_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #58
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !113
  %13 = getelementptr inbounds i8, ptr %12, i64 %8
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = zext i8 %14 to i64
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_text(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #58
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !110
  %14 = icmp eq i64 %13, 4
  %15 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %14, label %16, label %22

16:                                               ; preds = %11
  %17 = getelementptr inbounds i8, ptr %15, i64 %8
  %18 = load i8, ptr %17, align 1, !tbaa !19
  %19 = zext i8 %18 to i64
  %20 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %19
  %21 = ptrtoint ptr %20 to i64
  br label %25

22:                                               ; preds = %11
  %23 = getelementptr inbounds i64, ptr %15, i64 %8
  %24 = load i64, ptr %23, align 8, !tbaa !20
  br label %25

25:                                               ; preds = %16, %22
  %26 = phi i64 [ %21, %16 ], [ %24, %22 ]
  ret i64 %26
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #58
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !113
  %14 = getelementptr inbounds i64, ptr %13, i64 %9
  store i64 %2, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_int(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #58
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !110
  %15 = icmp eq i64 %14, 2
  %16 = add i64 %2, 2147483648
  %17 = icmp ult i64 %16, 4294967296
  %18 = and i1 %17, %15
  br i1 %18, label %19, label %23, !prof !70

19:                                               ; preds = %12
  %20 = trunc nsw i64 %2 to i32
  %21 = load ptr, ptr %0, align 8, !tbaa !113
  %22 = getelementptr inbounds i32, ptr %21, i64 %9
  store i32 %20, ptr %22, align 4, !tbaa !6
  br label %29

23:                                               ; preds = %12
  %24 = icmp eq i64 %14, 0
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = load ptr, ptr %0, align 8, !tbaa !113
  %27 = getelementptr inbounds i64, ptr %26, i64 %9
  store i64 %2, ptr %27, align 8, !tbaa !20
  br label %29

28:                                               ; preds = %23
  tail call fastcc void @put_other(ptr noundef nonnull %0, i64 noundef %9, i64 noundef %2)
  br label %29

29:                                               ; preds = %25, %28, %19
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @put_other(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !110
  %6 = icmp ult i64 %5, 2
  br i1 %6, label %24, label %7

7:                                                ; preds = %3
  switch i64 %5, label %10 [
    i64 2, label %18
    i64 3, label %8
  ]

8:                                                ; preds = %7
  %9 = icmp ult i64 %2, 256
  br i1 %9, label %33, label %21

10:                                               ; preds = %7
  %11 = inttoptr i64 %2 to ptr
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %21, label %14

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %27, label %21

18:                                               ; preds = %7
  %19 = add i64 %2, 2147483648
  %20 = icmp ult i64 %19, 4294967296
  br i1 %20, label %29, label %21

21:                                               ; preds = %18, %14, %8, %10
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %22 = load i64, ptr %4, align 8, !tbaa !110
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %27

24:                                               ; preds = %3, %21
  %25 = load ptr, ptr %0, align 8, !tbaa !113
  %26 = getelementptr inbounds i64, ptr %25, i64 %1
  store i64 %2, ptr %26, align 8, !tbaa !20
  br label %42

27:                                               ; preds = %14, %21
  %28 = phi i64 [ %22, %21 ], [ %5, %14 ]
  switch i64 %28, label %35 [
    i64 2, label %29
    i64 3, label %33
  ]

29:                                               ; preds = %18, %27
  %30 = trunc i64 %2 to i32
  %31 = load ptr, ptr %0, align 8, !tbaa !113
  %32 = getelementptr inbounds i32, ptr %31, i64 %1
  store i32 %30, ptr %32, align 4, !tbaa !6
  br label %42

33:                                               ; preds = %8, %27
  %34 = trunc i64 %2 to i8
  br label %38

35:                                               ; preds = %27
  %36 = inttoptr i64 %2 to ptr
  %37 = load i8, ptr %36, align 1, !tbaa !19
  br label %38

38:                                               ; preds = %35, %33
  %39 = phi i8 [ %34, %33 ], [ %37, %35 ]
  %40 = load ptr, ptr %0, align 8, !tbaa !113
  %41 = getelementptr inbounds i8, ptr %40, i64 %1
  store i8 %39, ptr %41, align 1, !tbaa !19
  br label %42

42:                                               ; preds = %24, %29, %38
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #58
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !113
  %14 = trunc i64 %2 to i8
  %15 = getelementptr inbounds i8, ptr %13, i64 %9
  store i8 %14, ptr %15, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_text(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #58
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !110
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %33, label %16

16:                                               ; preds = %12
  switch i64 %14, label %19 [
    i64 2, label %27
    i64 3, label %17
  ]

17:                                               ; preds = %16
  %18 = icmp ult i64 %2, 256
  br i1 %18, label %42, label %30

19:                                               ; preds = %16
  %20 = inttoptr i64 %2 to ptr
  %21 = load i8, ptr %20, align 1, !tbaa !19
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %30, label %23

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %25 = load i8, ptr %24, align 1, !tbaa !19
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %36, label %30

27:                                               ; preds = %16
  %28 = add i64 %2, 2147483648
  %29 = icmp ult i64 %28, 4294967296
  br i1 %29, label %38, label %30

30:                                               ; preds = %27, %23, %17, %19
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %31 = load i64, ptr %13, align 8, !tbaa !110
  %32 = icmp ult i64 %31, 2
  br i1 %32, label %33, label %36

33:                                               ; preds = %12, %30
  %34 = load ptr, ptr %0, align 8, !tbaa !113
  %35 = getelementptr inbounds i64, ptr %34, i64 %9
  store i64 %2, ptr %35, align 8, !tbaa !20
  br label %51

36:                                               ; preds = %23, %30
  %37 = phi i64 [ %31, %30 ], [ %14, %23 ]
  switch i64 %37, label %44 [
    i64 2, label %38
    i64 3, label %42
  ]

38:                                               ; preds = %27, %36
  %39 = trunc i64 %2 to i32
  %40 = load ptr, ptr %0, align 8, !tbaa !113
  %41 = getelementptr inbounds i32, ptr %40, i64 %9
  store i32 %39, ptr %41, align 4, !tbaa !6
  br label %51

42:                                               ; preds = %17, %36
  %43 = trunc i64 %2 to i8
  br label %47

44:                                               ; preds = %36
  %45 = inttoptr i64 %2 to ptr
  %46 = load i8, ptr %45, align 1, !tbaa !19
  br label %47

47:                                               ; preds = %44, %42
  %48 = phi i8 [ %43, %42 ], [ %46, %44 ]
  %49 = load ptr, ptr %0, align 8, !tbaa !113
  %50 = getelementptr inbounds i8, ptr %49, i64 %9
  store i8 %48, ptr %50, align 1, !tbaa !19
  br label %51

51:                                               ; preds = %33, %38, %47
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @widen(ptr noundef captures(address) %0, i64 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 4
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = select i1 %7, i64 2, i64 0
  %9 = select i1 %5, i64 1, i64 %8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i64, ptr %10, align 8, !tbaa !114
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %12, i64 4, i64 %11
  tail call fastcc void @move_items(ptr noundef %0, i64 noundef %13, i64 noundef %9)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !114
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %3, align 8, !tbaa !115
  br label %10

10:                                               ; preds = %8, %2
  %11 = phi i64 [ %9, %8 ], [ %4, %2 ]
  %12 = load ptr, ptr %0, align 8, !tbaa !113
  %13 = add i64 %11, 1
  store i64 %13, ptr %3, align 8, !tbaa !115
  %14 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(address) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !114
  %4 = icmp slt i64 %3, 4
  br i1 %4, label %12, label %5

5:                                                ; preds = %1
  %6 = icmp samesign ult i64 %3, 65536
  br i1 %6, label %7, label %9

7:                                                ; preds = %5
  %8 = shl nuw nsw i64 %3, 1
  br label %12

9:                                                ; preds = %5
  %10 = lshr i64 %3, 1
  %11 = add nuw nsw i64 %10, %3
  br label %12

12:                                               ; preds = %7, %9, %1
  %13 = phi i64 [ 4, %1 ], [ %8, %7 ], [ %11, %9 ]
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = load i64, ptr %14, align 8, !tbaa !110
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %13, i64 noundef %15)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_int(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 2
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = and i1 %7, %5
  br i1 %8, label %9, label %20, !prof !117

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !115
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !114
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %32, !prof !70

15:                                               ; preds = %9
  %16 = trunc nsw i64 %1 to i32
  %17 = load ptr, ptr %0, align 8, !tbaa !113
  %18 = add nuw i64 %11, 1
  store i64 %18, ptr %10, align 8, !tbaa !115
  %19 = getelementptr inbounds nuw i32, ptr %17, i64 %11
  store i32 %16, ptr %19, align 4, !tbaa !6
  br label %33

20:                                               ; preds = %2
  %21 = icmp eq i64 %4, 0
  br i1 %21, label %22, label %32

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !115
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %26 = load i64, ptr %25, align 8, !tbaa !114
  %27 = icmp ult i64 %24, %26
  br i1 %27, label %28, label %32

28:                                               ; preds = %22
  %29 = load ptr, ptr %0, align 8, !tbaa !113
  %30 = add nuw i64 %24, 1
  store i64 %30, ptr %23, align 8, !tbaa !115
  %31 = getelementptr inbounds nuw i64, ptr %29, i64 %24
  store i64 %1, ptr %31, align 8, !tbaa !20
  br label %33

32:                                               ; preds = %9, %22, %20
  tail call fastcc void @add_other(ptr noundef nonnull %0, i64 noundef %1, i64 noundef 2)
  br label %33

33:                                               ; preds = %28, %32, %15
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @add_other(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !110
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %7, label %18

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !115
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %11, label %36

11:                                               ; preds = %7
  %12 = load ptr, ptr %0, align 8, !tbaa !113
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  tail call fastcc void @give_back(ptr noundef %12)
  br label %16

16:                                               ; preds = %15, %11
  store ptr null, ptr %0, align 8, !tbaa !113
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %17, align 8, !tbaa !114
  store i64 %2, ptr %4, align 8, !tbaa !110
  br label %18

18:                                               ; preds = %3, %16
  %19 = phi i64 [ %2, %16 ], [ %5, %3 ]
  %20 = icmp ult i64 %19, 2
  br i1 %20, label %36, label %21

21:                                               ; preds = %18
  switch i64 %19, label %24 [
    i64 2, label %32
    i64 3, label %22
  ]

22:                                               ; preds = %21
  %23 = icmp ult i64 %1, 256
  br i1 %23, label %36, label %35

24:                                               ; preds = %21
  %25 = inttoptr i64 %1 to ptr
  %26 = load i8, ptr %25, align 1, !tbaa !19
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %35, label %28

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %25, i64 1
  %30 = load i8, ptr %29, align 1, !tbaa !19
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
  %38 = load i64, ptr %37, align 8, !tbaa !115
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %40 = load i64, ptr %39, align 8, !tbaa !114
  %41 = icmp eq i64 %38, %40
  br i1 %41, label %42, label %44

42:                                               ; preds = %36
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %43 = load i64, ptr %37, align 8, !tbaa !115
  br label %44

44:                                               ; preds = %42, %36
  %45 = phi i64 [ %43, %42 ], [ %38, %36 ]
  %46 = load i64, ptr %4, align 8, !tbaa !110
  %47 = icmp ult i64 %46, 2
  br i1 %47, label %48, label %51

48:                                               ; preds = %44
  %49 = load ptr, ptr %0, align 8, !tbaa !113
  %50 = getelementptr inbounds i64, ptr %49, i64 %45
  store i64 %1, ptr %50, align 8, !tbaa !20
  br label %66

51:                                               ; preds = %44
  switch i64 %46, label %58 [
    i64 2, label %52
    i64 3, label %56
  ]

52:                                               ; preds = %51
  %53 = trunc i64 %1 to i32
  %54 = load ptr, ptr %0, align 8, !tbaa !113
  %55 = getelementptr inbounds i32, ptr %54, i64 %45
  store i32 %53, ptr %55, align 4, !tbaa !6
  br label %66

56:                                               ; preds = %51
  %57 = trunc i64 %1 to i8
  br label %61

58:                                               ; preds = %51
  %59 = inttoptr i64 %1 to ptr
  %60 = load i8, ptr %59, align 1, !tbaa !19
  br label %61

61:                                               ; preds = %58, %56
  %62 = phi i8 [ %57, %56 ], [ %60, %58 ]
  %63 = load ptr, ptr %0, align 8, !tbaa !113
  %64 = getelementptr inbounds i8, ptr %63, i64 %45
  store i8 %62, ptr %64, align 1, !tbaa !19
  %65 = load i64, ptr %37, align 8, !tbaa !115
  br label %66

66:                                               ; preds = %48, %52, %61
  %67 = phi i64 [ %45, %48 ], [ %45, %52 ], [ %65, %61 ]
  %68 = add i64 %67, 1
  store i64 %68, ptr %37, align 8, !tbaa !115
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_bool(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !115
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !113
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !113
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store <2 x i64> <i64 0, i64 3>, ptr %16, align 8, !tbaa !118
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !115
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !114
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !115
  br label %25

25:                                               ; preds = %23, %17
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = trunc i64 %1 to i8
  %28 = load ptr, ptr %0, align 8, !tbaa !113
  %29 = add i64 %26, 1
  store i64 %29, ptr %18, align 8, !tbaa !115
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  store i8 %27, ptr %30, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_decimal(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !115
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !113
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !113
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %16, i8 0, i64 16, i1 false)
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !115
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !114
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !115
  br label %25

25:                                               ; preds = %17, %23
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = load ptr, ptr %0, align 8, !tbaa !113
  %28 = add i64 %26, 1
  store i64 %28, ptr %18, align 8, !tbaa !115
  %29 = getelementptr inbounds nuw i64, ptr %27, i64 %26
  store i64 %1, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_text(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !110
  %5 = icmp eq i64 %4, 4
  br i1 %5, label %6, label %47

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %14, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %10, %6
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %1)
  br label %15

15:                                               ; preds = %14, %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !115
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load i64, ptr %18, align 8, !tbaa !114
  %20 = icmp eq i64 %17, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %22 = load i64, ptr %16, align 8, !tbaa !115
  br label %23

23:                                               ; preds = %21, %15
  %24 = phi i64 [ %22, %21 ], [ %17, %15 ]
  %25 = load i64, ptr %3, align 8, !tbaa !110
  %26 = icmp ult i64 %25, 2
  br i1 %26, label %27, label %30

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8, !tbaa !113
  %29 = getelementptr inbounds i64, ptr %28, i64 %24
  store i64 %1, ptr %29, align 8, !tbaa !20
  br label %44

30:                                               ; preds = %23
  switch i64 %25, label %37 [
    i64 2, label %31
    i64 3, label %35
  ]

31:                                               ; preds = %30
  %32 = trunc i64 %1 to i32
  %33 = load ptr, ptr %0, align 8, !tbaa !113
  %34 = getelementptr inbounds i32, ptr %33, i64 %24
  store i32 %32, ptr %34, align 4, !tbaa !6
  br label %44

35:                                               ; preds = %30
  %36 = trunc i64 %1 to i8
  br label %39

37:                                               ; preds = %30
  %38 = load i8, ptr %7, align 1, !tbaa !19
  br label %39

39:                                               ; preds = %37, %35
  %40 = phi i8 [ %36, %35 ], [ %38, %37 ]
  %41 = load ptr, ptr %0, align 8, !tbaa !113
  %42 = getelementptr inbounds i8, ptr %41, i64 %24
  store i8 %40, ptr %42, align 1, !tbaa !19
  %43 = load i64, ptr %16, align 8, !tbaa !115
  br label %44

44:                                               ; preds = %27, %31, %39
  %45 = phi i64 [ %24, %27 ], [ %24, %31 ], [ %43, %39 ]
  %46 = add i64 %45, 1
  store i64 %46, ptr %16, align 8, !tbaa !115
  br label %60

47:                                               ; preds = %2
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %49 = load i64, ptr %48, align 8, !tbaa !115
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %51 = load i64, ptr %50, align 8, !tbaa !114
  %52 = icmp eq i64 %49, %51
  br i1 %52, label %53, label %55

53:                                               ; preds = %47
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %54 = load i64, ptr %48, align 8, !tbaa !115
  br label %55

55:                                               ; preds = %47, %53
  %56 = phi i64 [ %54, %53 ], [ %49, %47 ]
  %57 = load ptr, ptr %0, align 8, !tbaa !113
  %58 = add i64 %56, 1
  store i64 %58, ptr %48, align 8, !tbaa !115
  %59 = getelementptr inbounds nuw i64, ptr %57, i64 %56
  store i64 %1, ptr %59, align 8, !tbaa !20
  br label %60

60:                                               ; preds = %55, %44
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %129, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !110
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !110
  %13 = icmp eq i64 %12, 1
  %14 = icmp eq i64 %4, 0
  %15 = select i1 %13, i1 %14, i1 false
  br i1 %15, label %16, label %24

16:                                               ; preds = %8
  %17 = load ptr, ptr %0, align 8, !tbaa !113
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %19 = icmp eq ptr %17, %18
  br i1 %19, label %21, label %20

20:                                               ; preds = %16
  tail call fastcc void @give_back(ptr noundef %17)
  br label %21

21:                                               ; preds = %20, %16
  store ptr null, ptr %0, align 8, !tbaa !113
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %22, align 8, !tbaa !114
  store i64 %10, ptr %11, align 8, !tbaa !110
  %23 = load i64, ptr %9, align 8, !tbaa !110
  br label %24

24:                                               ; preds = %8, %21
  %25 = phi i64 [ %10, %8 ], [ %23, %21 ]
  %26 = phi i64 [ %12, %8 ], [ %10, %21 ]
  %27 = icmp eq i64 %26, %25
  br i1 %27, label %32, label %28

28:                                               ; preds = %24
  %29 = icmp sgt i64 %6, 0
  br i1 %29, label %30, label %129

30:                                               ; preds = %28
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %54

32:                                               ; preds = %24
  %33 = add nsw i64 %6, %4
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %35 = load i64, ptr %34, align 8, !tbaa !114
  %36 = icmp sgt i64 %33, %35
  br i1 %36, label %37, label %41

37:                                               ; preds = %32
  %38 = shl nsw i64 %35, 1
  %39 = tail call i64 @llvm.smax.i64(i64 %33, i64 %38)
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %39, i64 noundef %25)
  %40 = load i64, ptr %11, align 8, !tbaa !110
  br label %41

41:                                               ; preds = %37, %32
  %42 = phi i64 [ %40, %37 ], [ %25, %32 ]
  %43 = icmp ult i64 %42, 2
  %44 = icmp eq i64 %42, 2
  %45 = load ptr, ptr %0, align 8, !tbaa !113
  %46 = select i1 %44, i64 2, i64 0
  %47 = select i1 %43, i64 3, i64 %46
  %48 = shl i64 %4, %47
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 %48
  %50 = load ptr, ptr %1, align 8, !tbaa !113
  %51 = shl i64 %6, %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %49, ptr align 1 %50, i64 %51, i1 false)
  %52 = load i64, ptr %3, align 8, !tbaa !115
  %53 = add i64 %52, %6
  store i64 %53, ptr %3, align 8, !tbaa !115
  br label %129

54:                                               ; preds = %30, %124
  %55 = phi i64 [ 0, %30 ], [ %127, %124 ]
  %56 = load i64, ptr %9, align 8, !tbaa !110
  %57 = icmp ult i64 %56, 2
  br i1 %57, label %58, label %62

58:                                               ; preds = %54
  %59 = load ptr, ptr %1, align 8, !tbaa !113
  %60 = getelementptr inbounds nuw i64, ptr %59, i64 %55
  %61 = load i64, ptr %60, align 8, !tbaa !20
  br label %77

62:                                               ; preds = %54
  %63 = icmp eq i64 %56, 2
  %64 = load ptr, ptr %1, align 8, !tbaa !113
  br i1 %63, label %65, label %69

65:                                               ; preds = %62
  %66 = getelementptr inbounds nuw i32, ptr %64, i64 %55
  %67 = load i32, ptr %66, align 4, !tbaa !6
  %68 = sext i32 %67 to i64
  br label %77

69:                                               ; preds = %62
  %70 = getelementptr inbounds nuw i8, ptr %64, i64 %55
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = icmp eq i64 %56, 3
  %73 = zext i8 %71 to i64
  %74 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %73
  %75 = ptrtoint ptr %74 to i64
  %76 = select i1 %72, i64 %73, i64 %75
  br label %77

77:                                               ; preds = %58, %65, %69
  %78 = phi i64 [ %61, %58 ], [ %68, %65 ], [ %76, %69 ]
  %79 = load i64, ptr %11, align 8, !tbaa !110
  %80 = icmp ult i64 %79, 2
  br i1 %80, label %96, label %81

81:                                               ; preds = %77
  switch i64 %79, label %84 [
    i64 2, label %92
    i64 3, label %82
  ]

82:                                               ; preds = %81
  %83 = icmp ult i64 %78, 256
  br i1 %83, label %96, label %95

84:                                               ; preds = %81
  %85 = inttoptr i64 %78 to ptr
  %86 = load i8, ptr %85, align 1, !tbaa !19
  %87 = icmp eq i8 %86, 0
  br i1 %87, label %95, label %88

88:                                               ; preds = %84
  %89 = getelementptr inbounds nuw i8, ptr %85, i64 1
  %90 = load i8, ptr %89, align 1, !tbaa !19
  %91 = icmp eq i8 %90, 0
  br i1 %91, label %96, label %95

92:                                               ; preds = %81
  %93 = add i64 %78, 2147483648
  %94 = icmp ult i64 %93, 4294967296
  br i1 %94, label %96, label %95

95:                                               ; preds = %92, %88, %84, %82
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %78)
  br label %96

96:                                               ; preds = %95, %92, %88, %82, %77
  %97 = load i64, ptr %3, align 8, !tbaa !115
  %98 = load i64, ptr %31, align 8, !tbaa !114
  %99 = icmp eq i64 %97, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %96
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %101 = load i64, ptr %3, align 8, !tbaa !115
  br label %102

102:                                              ; preds = %100, %96
  %103 = phi i64 [ %101, %100 ], [ %97, %96 ]
  %104 = load i64, ptr %11, align 8, !tbaa !110
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %0, align 8, !tbaa !113
  %108 = getelementptr inbounds i64, ptr %107, i64 %103
  store i64 %78, ptr %108, align 8, !tbaa !20
  br label %124

109:                                              ; preds = %102
  switch i64 %104, label %116 [
    i64 2, label %110
    i64 3, label %114
  ]

110:                                              ; preds = %109
  %111 = trunc i64 %78 to i32
  %112 = load ptr, ptr %0, align 8, !tbaa !113
  %113 = getelementptr inbounds i32, ptr %112, i64 %103
  store i32 %111, ptr %113, align 4, !tbaa !6
  br label %124

114:                                              ; preds = %109
  %115 = trunc i64 %78 to i8
  br label %119

116:                                              ; preds = %109
  %117 = inttoptr i64 %78 to ptr
  %118 = load i8, ptr %117, align 1, !tbaa !19
  br label %119

119:                                              ; preds = %116, %114
  %120 = phi i8 [ %115, %114 ], [ %118, %116 ]
  %121 = load ptr, ptr %0, align 8, !tbaa !113
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %3, align 8, !tbaa !115
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %3, align 8, !tbaa !115
  %127 = add nuw nsw i64 %55, 1
  %128 = icmp eq i64 %127, %6
  br i1 %128, label %129, label %54, !llvm.loop !119

129:                                              ; preds = %124, %28, %2, %41
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @move_items(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #6 {
  %4 = icmp sgt i64 %1, 576460752303423487
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call fastcc void @out_of_memory() #58
  unreachable

6:                                                ; preds = %3
  %7 = load ptr, ptr %0, align 8, !tbaa !113
  %8 = icmp ult i64 %2, 2
  %9 = icmp eq i64 %2, 2
  %10 = select i1 %9, i64 2, i64 0
  %11 = select i1 %8, i64 3, i64 %10
  %12 = shl i64 %1, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !115
  %15 = icmp eq ptr %7, null
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = icmp eq ptr %7, %16
  %18 = select i1 %15, i1 true, i1 %17
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !110
  %21 = icmp eq i64 %2, %20
  br i1 %21, label %22, label %32

22:                                               ; preds = %6
  %23 = shl i64 %14, %11
  %24 = icmp eq i64 %2, 1
  br i1 %18, label %28, label %25

25:                                               ; preds = %22
  %26 = tail call fastcc ptr @enlarge(ptr noundef %7, i64 noundef %23, i64 noundef %12, i1 noundef %24)
  store ptr %26, ptr %0, align 8, !tbaa !113
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %27, align 8, !tbaa !114
  br label %87

28:                                               ; preds = %22
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef %24)
  store ptr %29, ptr %0, align 8, !tbaa !113
  %30 = icmp eq i64 %23, 0
  br i1 %30, label %81, label %31

31:                                               ; preds = %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %29, ptr align 1 %7, i64 %23, i1 false)
  br label %81

32:                                               ; preds = %6
  %33 = icmp eq i64 %2, 1
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef %33)
  store ptr %34, ptr %0, align 8, !tbaa !113
  store i64 %2, ptr %19, align 8, !tbaa !110
  %35 = icmp sgt i64 %14, 0
  br i1 %35, label %36, label %83

36:                                               ; preds = %32
  %37 = icmp ult i64 %20, 2
  %38 = icmp eq i64 %20, 2
  %39 = icmp eq i64 %20, 3
  br label %40

40:                                               ; preds = %36, %78
  %41 = phi i64 [ 0, %36 ], [ %79, %78 ]
  br i1 %37, label %42, label %45

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i64, ptr %7, i64 %41
  %44 = load i64, ptr %43, align 8, !tbaa !20
  br label %57

45:                                               ; preds = %40
  br i1 %38, label %46, label %50

46:                                               ; preds = %45
  %47 = getelementptr inbounds nuw i32, ptr %7, i64 %41
  %48 = load i32, ptr %47, align 4, !tbaa !6
  %49 = sext i32 %48 to i64
  br label %57

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 %41
  %52 = load i8, ptr %51, align 1, !tbaa !19
  %53 = zext i8 %52 to i64
  %54 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %53
  %55 = ptrtoint ptr %54 to i64
  %56 = select i1 %39, i64 %53, i64 %55
  br label %57

57:                                               ; preds = %42, %46, %50
  %58 = phi i64 [ %44, %42 ], [ %49, %46 ], [ %56, %50 ]
  %59 = load i64, ptr %19, align 8, !tbaa !110
  %60 = icmp ult i64 %59, 2
  br i1 %60, label %61, label %64

61:                                               ; preds = %57
  %62 = load ptr, ptr %0, align 8, !tbaa !113
  %63 = getelementptr inbounds nuw i64, ptr %62, i64 %41
  store i64 %58, ptr %63, align 8, !tbaa !20
  br label %78

64:                                               ; preds = %57
  switch i64 %59, label %71 [
    i64 2, label %65
    i64 3, label %69
  ]

65:                                               ; preds = %64
  %66 = trunc i64 %58 to i32
  %67 = load ptr, ptr %0, align 8, !tbaa !113
  %68 = getelementptr inbounds nuw i32, ptr %67, i64 %41
  store i32 %66, ptr %68, align 4, !tbaa !6
  br label %78

69:                                               ; preds = %64
  %70 = trunc i64 %58 to i8
  br label %74

71:                                               ; preds = %64
  %72 = inttoptr i64 %58 to ptr
  %73 = load i8, ptr %72, align 1, !tbaa !19
  br label %74

74:                                               ; preds = %71, %69
  %75 = phi i8 [ %70, %69 ], [ %73, %71 ]
  %76 = load ptr, ptr %0, align 8, !tbaa !113
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 %41
  store i8 %75, ptr %77, align 1, !tbaa !19
  br label %78

78:                                               ; preds = %61, %65, %74
  %79 = add nuw nsw i64 %41, 1
  %80 = icmp eq i64 %79, %14
  br i1 %80, label %83, label %40, !llvm.loop !120

81:                                               ; preds = %28, %31
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %82, align 8, !tbaa !114
  br label %91

83:                                               ; preds = %78, %32
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %84, align 8, !tbaa !114
  br i1 %18, label %91, label %85

85:                                               ; preds = %83
  %86 = load ptr, ptr %0, align 8, !tbaa !113
  br label %87

87:                                               ; preds = %85, %25
  %88 = phi ptr [ %86, %85 ], [ %26, %25 ]
  %89 = icmp eq ptr %88, %7
  br i1 %89, label %91, label %90

90:                                               ; preds = %87
  tail call fastcc void @give_back(ptr noundef nonnull %7)
  br label %91

91:                                               ; preds = %81, %90, %87, %83
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !110
  %7 = icmp eq i64 %6, 1
  br i1 %7, label %8, label %19

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !115
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load ptr, ptr %0, align 8, !tbaa !113
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  tail call fastcc void @give_back(ptr noundef %13)
  br label %17

17:                                               ; preds = %16, %12
  store ptr null, ptr %0, align 8, !tbaa !113
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %18, align 8, !tbaa !114
  store i64 %3, ptr %5, align 8, !tbaa !110
  br label %19

19:                                               ; preds = %4, %8, %17
  %20 = phi i64 [ %6, %4 ], [ 1, %8 ], [ %3, %17 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = load i64, ptr %21, align 8, !tbaa !115
  %23 = icmp slt i64 %1, 0
  %24 = select i1 %23, i64 %22, i64 0
  %25 = add nsw i64 %24, %1
  %26 = icmp slt i64 %25, 0
  %27 = tail call i64 @llvm.smin.i64(i64 %25, i64 %22)
  %28 = select i1 %26, i64 0, i64 %27
  %29 = icmp ult i64 %20, 2
  br i1 %29, label %46, label %30

30:                                               ; preds = %19
  switch i64 %20, label %33 [
    i64 2, label %41
    i64 3, label %31
  ]

31:                                               ; preds = %30
  %32 = icmp ult i64 %2, 256
  br i1 %32, label %46, label %44

33:                                               ; preds = %30
  %34 = inttoptr i64 %2 to ptr
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = icmp eq i8 %35, 0
  br i1 %36, label %44, label %37

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %39 = load i8, ptr %38, align 1, !tbaa !19
  %40 = icmp eq i8 %39, 0
  br i1 %40, label %46, label %44

41:                                               ; preds = %30
  %42 = add i64 %2, 2147483648
  %43 = icmp ult i64 %42, 4294967296
  br i1 %43, label %46, label %44

44:                                               ; preds = %41, %37, %33, %31
  tail call fastcc void @widen(ptr noundef nonnull %0, i64 noundef %2)
  %45 = load i64, ptr %21, align 8, !tbaa !115
  br label %46

46:                                               ; preds = %44, %41, %37, %31, %19
  %47 = phi i64 [ %45, %44 ], [ %22, %41 ], [ %22, %37 ], [ %22, %31 ], [ %22, %19 ]
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i64, ptr %48, align 8, !tbaa !114
  %50 = icmp eq i64 %47, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %46
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %52 = load i64, ptr %21, align 8, !tbaa !115
  br label %53

53:                                               ; preds = %51, %46
  %54 = phi i64 [ %52, %51 ], [ %47, %46 ]
  %55 = load i64, ptr %5, align 8, !tbaa !110
  %56 = icmp ult i64 %55, 2
  br i1 %56, label %57, label %60

57:                                               ; preds = %53
  %58 = load ptr, ptr %0, align 8, !tbaa !113
  %59 = getelementptr inbounds i64, ptr %58, i64 %54
  store i64 %2, ptr %59, align 8, !tbaa !20
  br label %77

60:                                               ; preds = %53
  switch i64 %55, label %67 [
    i64 2, label %61
    i64 3, label %65
  ]

61:                                               ; preds = %60
  %62 = trunc i64 %2 to i32
  %63 = load ptr, ptr %0, align 8, !tbaa !113
  %64 = getelementptr inbounds i32, ptr %63, i64 %54
  store i32 %62, ptr %64, align 4, !tbaa !6
  br label %77

65:                                               ; preds = %60
  %66 = trunc i64 %2 to i8
  br label %70

67:                                               ; preds = %60
  %68 = inttoptr i64 %2 to ptr
  %69 = load i8, ptr %68, align 1, !tbaa !19
  br label %70

70:                                               ; preds = %67, %65
  %71 = phi i8 [ %66, %65 ], [ %69, %67 ]
  %72 = load ptr, ptr %0, align 8, !tbaa !113
  %73 = getelementptr inbounds i8, ptr %72, i64 %54
  store i8 %71, ptr %73, align 1, !tbaa !19
  %74 = load i64, ptr %21, align 8, !tbaa !115
  %75 = load i64, ptr %5, align 8, !tbaa !110
  %76 = load ptr, ptr %0, align 8, !tbaa !113
  br label %77

77:                                               ; preds = %57, %61, %70
  %78 = phi ptr [ %58, %57 ], [ %63, %61 ], [ %76, %70 ]
  %79 = phi i64 [ %55, %57 ], [ 2, %61 ], [ %75, %70 ]
  %80 = phi i64 [ %54, %57 ], [ %54, %61 ], [ %74, %70 ]
  %81 = add i64 %80, 1
  store i64 %81, ptr %21, align 8, !tbaa !115
  %82 = icmp ult i64 %79, 2
  %83 = icmp eq i64 %79, 2
  %84 = select i1 %83, i64 4, i64 1
  %85 = select i1 %82, i64 8, i64 %84
  %86 = select i1 %83, i64 2, i64 0
  %87 = select i1 %82, i64 3, i64 %86
  %88 = shl i64 %28, %87
  %89 = getelementptr inbounds nuw i8, ptr %78, i64 %88
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 %85
  %91 = sub i64 %80, %28
  %92 = shl i64 %91, %87
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %90, ptr align 1 %89, i64 %92, i1 false)
  %93 = load i64, ptr %5, align 8, !tbaa !110
  %94 = icmp ult i64 %93, 2
  br i1 %94, label %95, label %98

95:                                               ; preds = %77
  %96 = load ptr, ptr %0, align 8, !tbaa !113
  %97 = getelementptr inbounds i64, ptr %96, i64 %28
  store i64 %2, ptr %97, align 8, !tbaa !20
  br label %112

98:                                               ; preds = %77
  switch i64 %93, label %105 [
    i64 2, label %99
    i64 3, label %103
  ]

99:                                               ; preds = %98
  %100 = trunc i64 %2 to i32
  %101 = load ptr, ptr %0, align 8, !tbaa !113
  %102 = getelementptr inbounds i32, ptr %101, i64 %28
  store i32 %100, ptr %102, align 4, !tbaa !6
  br label %112

103:                                              ; preds = %98
  %104 = trunc i64 %2 to i8
  br label %108

105:                                              ; preds = %98
  %106 = inttoptr i64 %2 to ptr
  %107 = load i8, ptr %106, align 1, !tbaa !19
  br label %108

108:                                              ; preds = %105, %103
  %109 = phi i8 [ %104, %103 ], [ %107, %105 ]
  %110 = load ptr, ptr %0, align 8, !tbaa !113
  %111 = getelementptr inbounds i8, ptr %110, i64 %28
  store i8 %109, ptr %111, align 1, !tbaa !19
  br label %112

112:                                              ; preds = %95, %99, %108
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #58
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !110
  %14 = icmp ult i64 %13, 2
  br i1 %14, label %15, label %19

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8, !tbaa !113
  %17 = getelementptr inbounds i64, ptr %16, i64 %8
  %18 = load i64, ptr %17, align 8, !tbaa !20
  br label %34

19:                                               ; preds = %11
  %20 = icmp eq i64 %13, 2
  %21 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %20, label %22, label %26

22:                                               ; preds = %19
  %23 = getelementptr inbounds i32, ptr %21, i64 %8
  %24 = load i32, ptr %23, align 4, !tbaa !6
  %25 = sext i32 %24 to i64
  br label %34

26:                                               ; preds = %19
  %27 = getelementptr inbounds i8, ptr %21, i64 %8
  %28 = load i8, ptr %27, align 1, !tbaa !19
  %29 = icmp eq i64 %13, 3
  %30 = zext i8 %28 to i64
  %31 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %30
  %32 = ptrtoint ptr %31 to i64
  %33 = select i1 %29, i64 %30, i64 %32
  br label %34

34:                                               ; preds = %15, %22, %26
  %35 = phi ptr [ %16, %15 ], [ %21, %22 ], [ %21, %26 ]
  %36 = phi i64 [ %18, %15 ], [ %25, %22 ], [ %33, %26 ]
  %37 = add i64 %5, -1
  store i64 %37, ptr %4, align 8, !tbaa !115
  %38 = icmp eq i64 %13, 2
  %39 = select i1 %38, i64 4, i64 1
  %40 = select i1 %14, i64 8, i64 %39
  %41 = select i1 %38, i64 2, i64 0
  %42 = select i1 %14, i64 3, i64 %41
  %43 = shl i64 %8, %42
  %44 = getelementptr inbounds nuw i8, ptr %35, i64 %43
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 %40
  %46 = sub nsw i64 %37, %8
  %47 = shl i64 %46, %42
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %44, ptr nonnull align 1 %45, i64 %47, i1 false)
  %48 = load i64, ptr %12, align 8, !tbaa !110
  %49 = icmp eq i64 %48, 1
  br i1 %49, label %50, label %54

50:                                               ; preds = %34
  %51 = load ptr, ptr %0, align 8, !tbaa !113
  %52 = load i64, ptr %4, align 8, !tbaa !115
  %53 = getelementptr inbounds nuw i64, ptr %51, i64 %52
  store i64 0, ptr %53, align 8, !tbaa !20
  br label %54

54:                                               ; preds = %50, %34
  ret i64 %36
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !115
  %9 = load ptr, ptr %0, align 8, !tbaa !113
  %10 = getelementptr inbounds i64, ptr %9, i64 %8
  %11 = load i64, ptr %10, align 8, !tbaa !20
  store i64 0, ptr %10, align 8, !tbaa !20
  ret i64 %11
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_int(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !115
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !110
  %11 = load ptr, ptr %0, align 8, !tbaa !113
  switch i64 %10, label %20 [
    i64 2, label %12
    i64 3, label %16
  ], !prof !116

12:                                               ; preds = %7
  %13 = getelementptr inbounds i32, ptr %11, i64 %8
  %14 = load i32, ptr %13, align 4, !tbaa !6
  %15 = sext i32 %14 to i64
  br label %23

16:                                               ; preds = %7
  %17 = getelementptr inbounds i8, ptr %11, i64 %8
  %18 = load i8, ptr %17, align 1, !tbaa !19
  %19 = zext i8 %18 to i64
  br label %23

20:                                               ; preds = %7
  %21 = getelementptr inbounds i64, ptr %11, i64 %8
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %23

23:                                               ; preds = %12, %16, %20
  %24 = phi i64 [ %15, %12 ], [ %19, %16 ], [ %22, %20 ]
  ret i64 %24
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 256) i64 @rt_remove_last_bool(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !115
  %9 = load ptr, ptr %0, align 8, !tbaa !113
  %10 = getelementptr inbounds i8, ptr %9, i64 %8
  %11 = load i8, ptr %10, align 1, !tbaa !19
  %12 = zext i8 %11 to i64
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_text(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !115
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !110
  %11 = icmp eq i64 %10, 4
  %12 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %11, label %13, label %19

13:                                               ; preds = %7
  %14 = getelementptr inbounds i8, ptr %12, i64 %8
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = zext i8 %15 to i64
  %17 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %16
  %18 = ptrtoint ptr %17 to i64
  br label %24

19:                                               ; preds = %7
  %20 = getelementptr inbounds i64, ptr %12, i64 %8
  %21 = load i64, ptr %20, align 8, !tbaa !20
  %22 = icmp eq i64 %10, 1
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  store i64 0, ptr %20, align 8, !tbaa !20
  br label %24

24:                                               ; preds = %13, %23, %19
  %25 = phi i64 [ %18, %13 ], [ %21, %23 ], [ %21, %19 ]
  ret i64 %25
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp slt i64 %8, 0
  %10 = tail call i64 @llvm.smin.i64(i64 %8, i64 %5)
  %11 = select i1 %9, i64 0, i64 %10
  %12 = icmp slt i64 %2, 0
  %13 = select i1 %12, i64 %5, i64 0
  %14 = add nsw i64 %13, %2
  %15 = icmp slt i64 %14, 0
  %16 = tail call i64 @llvm.smin.i64(i64 %14, i64 %5)
  %17 = select i1 %15, i64 0, i64 %16
  %18 = icmp sgt i64 %17, %11
  %19 = sub nsw i64 %17, %11
  %20 = select i1 %18, i64 %19, i64 0
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load i64, ptr %21, align 8, !tbaa !110
  %23 = icmp sgt i64 %20, 576460752303423487
  br i1 %23, label %24, label %25

24:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #58
  unreachable

25:                                               ; preds = %3
  %26 = icmp ult i64 %22, 2
  %27 = icmp eq i64 %22, 2
  %28 = select i1 %27, i64 2, i64 0
  %29 = select i1 %26, i64 3, i64 %28
  %30 = shl i64 %20, %29
  %31 = icmp sgt i64 %20, 0
  %32 = icmp ult i64 %30, 65
  %33 = select i1 %31, i1 %32, i1 false
  br i1 %33, label %43, label %34

34:                                               ; preds = %25
  %35 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store i64 %22, ptr %36, align 8, !tbaa !110
  br i1 %18, label %39, label %37

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 0, ptr %38, align 8, !tbaa !114
  br label %61

39:                                               ; preds = %34
  %40 = icmp eq i64 %22, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef %40)
  store ptr %41, ptr %35, align 8, !tbaa !113
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 %19, ptr %42, align 8, !tbaa !114
  br label %49

43:                                               ; preds = %25
  %44 = add nuw nsw i64 %30, 32
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef true)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  store i64 %22, ptr %46, align 8, !tbaa !110
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 32
  store ptr %47, ptr %45, align 8, !tbaa !113
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %20, ptr %48, align 8, !tbaa !114
  br i1 %18, label %49, label %61

49:                                               ; preds = %39, %43
  %50 = phi ptr [ %35, %39 ], [ %45, %43 ]
  %51 = load i64, ptr %21, align 8, !tbaa !110
  %52 = icmp ult i64 %51, 2
  %53 = icmp eq i64 %51, 2
  %54 = load ptr, ptr %50, align 8, !tbaa !113
  %55 = load ptr, ptr %0, align 8, !tbaa !113
  %56 = select i1 %53, i64 2, i64 0
  %57 = select i1 %52, i64 3, i64 %56
  %58 = shl i64 %11, %57
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 %58
  %60 = shl i64 %19, %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr align 1 %59, i64 %60, i1 false)
  br label %61

61:                                               ; preds = %37, %49, %43
  %62 = phi ptr [ %50, %49 ], [ %45, %43 ], [ %35, %37 ]
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store i64 %20, ptr %63, align 8, !tbaa !115
  ret ptr %62
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #26 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %77

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !110
  %10 = icmp ult i64 %9, 2
  %11 = icmp eq i64 %9, 2
  %12 = icmp eq i64 %9, 3
  %13 = bitcast i64 %1 to double
  %14 = inttoptr i64 %1 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %17 = load ptr, ptr %0, align 8, !tbaa !113
  br label %18

18:                                               ; preds = %7, %74
  %19 = phi i64 [ 0, %7 ], [ %75, %74 ]
  br i1 %10, label %20, label %23

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw i64, ptr %17, i64 %19
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %35

23:                                               ; preds = %18
  br i1 %11, label %24, label %28

24:                                               ; preds = %23
  %25 = getelementptr inbounds nuw i32, ptr %17, i64 %19
  %26 = load i32, ptr %25, align 4, !tbaa !6
  %27 = sext i32 %26 to i64
  br label %35

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 %19
  %30 = load i8, ptr %29, align 1, !tbaa !19
  %31 = zext i8 %30 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %12, i64 %31, i64 %33
  br label %35

35:                                               ; preds = %20, %24, %28
  %36 = phi i64 [ %22, %20 ], [ %27, %24 ], [ %34, %28 ]
  switch i64 %2, label %69 [
    i64 2, label %37
    i64 1, label %62
  ]

37:                                               ; preds = %35
  %38 = inttoptr i64 %36 to ptr
  %39 = icmp eq i64 %36, %1
  br i1 %39, label %77, label %40

40:                                               ; preds = %37
  %41 = load i8, ptr %38, align 1, !tbaa !19
  %42 = zext i8 %41 to i32
  %43 = load i8, ptr %14, align 1, !tbaa !19
  %44 = zext i8 %43 to i32
  %45 = sub nsw i32 %42, %44
  %46 = icmp ne i32 %45, 0
  %47 = icmp eq i8 %43, 0
  %48 = or i1 %47, %46
  br i1 %48, label %71, label %49

49:                                               ; preds = %40
  %50 = getelementptr inbounds nuw i8, ptr %38, i64 1
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = zext i8 %51 to i32
  %53 = load i8, ptr %15, align 1, !tbaa !19
  %54 = zext i8 %53 to i32
  %55 = sub nsw i32 %52, %54
  %56 = icmp ne i32 %55, 0
  %57 = icmp eq i8 %53, 0
  %58 = or i1 %57, %56
  br i1 %58, label %71, label %59

59:                                               ; preds = %49
  %60 = getelementptr inbounds nuw i8, ptr %38, i64 2
  %61 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %60, ptr noundef nonnull readonly %16)
  br label %71

62:                                               ; preds = %35
  %63 = bitcast i64 %36 to double
  %64 = fcmp ogt double %63, %13
  %65 = zext i1 %64 to i32
  %66 = fcmp olt double %63, %13
  %67 = sext i1 %66 to i32
  %68 = add nsw i32 %67, %65
  br label %71

69:                                               ; preds = %35
  %70 = tail call i32 @llvm.scmp.i32.i64(i64 %36, i64 %1)
  br label %71

71:                                               ; preds = %40, %49, %59, %62, %69
  %72 = phi i32 [ %70, %69 ], [ %68, %62 ], [ %55, %49 ], [ %45, %40 ], [ %61, %59 ]
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %77, label %74

74:                                               ; preds = %71
  %75 = add nuw nsw i64 %19, 1
  %76 = icmp eq i64 %75, %5
  br i1 %76, label %77, label %18, !llvm.loop !121

77:                                               ; preds = %74, %71, %37, %3
  %78 = phi i64 [ -1, %3 ], [ %19, %37 ], [ %19, %71 ], [ -1, %74 ]
  ret i64 %78
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [256 x i64], align 8
  %5 = alloca [4 x [256 x i64]], align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !115
  %8 = and i64 %2, 4
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %9, i32 1, i32 -1
  %11 = and i64 %2, -5
  %12 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef 0, i64 noundef %7)
  %13 = icmp slt i64 %7, 2
  br i1 %13, label %1157, label %14

14:                                               ; preds = %3
  %15 = icmp eq ptr %0, %1
  br i1 %15, label %16, label %678

16:                                               ; preds = %14
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = load i64, ptr %17, align 8, !tbaa !110
  %19 = icmp ugt i64 %18, 2
  br i1 %19, label %191, label %20

20:                                               ; preds = %16
  %21 = icmp eq i64 %18, 2
  %22 = icmp samesign ugt i64 %7, 256
  %23 = and i1 %22, %21
  br i1 %23, label %24, label %285

24:                                               ; preds = %20
  %25 = load ptr, ptr %12, align 8, !tbaa !113
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(8192) %5, i8 0, i64 8192, i1 false)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 2048
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 4096
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 6144
  br label %41

29:                                               ; preds = %41
  %30 = shl i64 %7, 2
  %31 = tail call noalias ptr @malloc(i64 noundef %30) #64
  %32 = icmp eq ptr %31, null
  br i1 %32, label %40, label %33

33:                                               ; preds = %29
  %34 = load i32, ptr %25, align 4, !tbaa !6
  %35 = and i32 %34, 255
  %36 = zext nneg i32 %35 to i64
  %37 = getelementptr inbounds nuw i64, ptr %5, i64 %36
  %38 = load i64, ptr %37, align 8, !tbaa !20
  %39 = icmp eq i64 %38, %7
  br i1 %39, label %90, label %70

40:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #58
  unreachable

41:                                               ; preds = %41, %24
  %42 = phi i64 [ 0, %24 ], [ %68, %41 ]
  %43 = getelementptr inbounds nuw i32, ptr %25, i64 %42
  %44 = load i32, ptr %43, align 4, !tbaa !6
  %45 = and i32 %44, 255
  %46 = zext nneg i32 %45 to i64
  %47 = getelementptr inbounds nuw i64, ptr %5, i64 %46
  %48 = load i64, ptr %47, align 8, !tbaa !20
  %49 = add nsw i64 %48, 1
  store i64 %49, ptr %47, align 8, !tbaa !20
  %50 = lshr i32 %44, 8
  %51 = and i32 %50, 255
  %52 = zext nneg i32 %51 to i64
  %53 = getelementptr inbounds nuw i64, ptr %26, i64 %52
  %54 = load i64, ptr %53, align 8, !tbaa !20
  %55 = add nsw i64 %54, 1
  store i64 %55, ptr %53, align 8, !tbaa !20
  %56 = lshr i32 %44, 16
  %57 = and i32 %56, 255
  %58 = zext nneg i32 %57 to i64
  %59 = getelementptr inbounds nuw i64, ptr %27, i64 %58
  %60 = load i64, ptr %59, align 8, !tbaa !20
  %61 = add nsw i64 %60, 1
  store i64 %61, ptr %59, align 8, !tbaa !20
  %62 = lshr i32 %44, 24
  %63 = xor i32 %62, 128
  %64 = zext nneg i32 %63 to i64
  %65 = getelementptr inbounds nuw i64, ptr %28, i64 %64
  %66 = load i64, ptr %65, align 8, !tbaa !20
  %67 = add nsw i64 %66, 1
  store i64 %67, ptr %65, align 8, !tbaa !20
  %68 = add nuw nsw i64 %42, 1
  %69 = icmp eq i64 %68, %7
  br i1 %69, label %29, label %41, !llvm.loop !122

70:                                               ; preds = %33, %70
  %71 = phi i64 [ %76, %70 ], [ 0, %33 ]
  %72 = phi i64 [ %75, %70 ], [ 0, %33 ]
  %73 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %74 = load i64, ptr %73, align 8, !tbaa !20
  store i64 %72, ptr %73, align 8, !tbaa !20
  %75 = add nsw i64 %74, %72
  %76 = add nuw nsw i64 %71, 1
  %77 = icmp eq i64 %76, 256
  br i1 %77, label %78, label %70, !llvm.loop !123

78:                                               ; preds = %70, %78
  %79 = phi i64 [ %88, %78 ], [ 0, %70 ]
  %80 = getelementptr inbounds nuw i32, ptr %25, i64 %79
  %81 = load i32, ptr %80, align 4, !tbaa !6
  %82 = and i32 %81, 255
  %83 = zext nneg i32 %82 to i64
  %84 = getelementptr inbounds nuw i64, ptr %5, i64 %83
  %85 = load i64, ptr %84, align 8, !tbaa !20
  %86 = add nsw i64 %85, 1
  store i64 %86, ptr %84, align 8, !tbaa !20
  %87 = getelementptr inbounds i32, ptr %31, i64 %85
  store i32 %81, ptr %87, align 4, !tbaa !6
  %88 = add nuw nsw i64 %79, 1
  %89 = icmp eq i64 %88, %7
  br i1 %89, label %90, label %78, !llvm.loop !124

90:                                               ; preds = %78, %33
  %91 = phi ptr [ %25, %33 ], [ %31, %78 ]
  %92 = phi ptr [ %31, %33 ], [ %25, %78 ]
  %93 = lshr i32 %34, 8
  %94 = and i32 %93, 255
  %95 = zext nneg i32 %94 to i64
  %96 = getelementptr inbounds nuw i64, ptr %26, i64 %95
  %97 = load i64, ptr %96, align 8, !tbaa !20
  %98 = icmp eq i64 %97, %7
  br i1 %98, label %122, label %99

99:                                               ; preds = %90, %99
  %100 = phi i64 [ %105, %99 ], [ 0, %90 ]
  %101 = phi i64 [ %104, %99 ], [ 0, %90 ]
  %102 = getelementptr inbounds nuw i64, ptr %26, i64 %100
  %103 = load i64, ptr %102, align 8, !tbaa !20
  store i64 %101, ptr %102, align 8, !tbaa !20
  %104 = add nsw i64 %103, %101
  %105 = add nuw nsw i64 %100, 1
  %106 = icmp eq i64 %105, 256
  br i1 %106, label %107, label %99, !llvm.loop !123

107:                                              ; preds = %99, %107
  %108 = phi i64 [ %118, %107 ], [ 0, %99 ]
  %109 = getelementptr inbounds nuw i32, ptr %91, i64 %108
  %110 = load i32, ptr %109, align 4, !tbaa !6
  %111 = lshr i32 %110, 8
  %112 = and i32 %111, 255
  %113 = zext nneg i32 %112 to i64
  %114 = getelementptr inbounds nuw i64, ptr %26, i64 %113
  %115 = load i64, ptr %114, align 8, !tbaa !20
  %116 = add nsw i64 %115, 1
  store i64 %116, ptr %114, align 8, !tbaa !20
  %117 = getelementptr inbounds i32, ptr %92, i64 %115
  store i32 %110, ptr %117, align 4, !tbaa !6
  %118 = add nuw nsw i64 %108, 1
  %119 = icmp eq i64 %118, %7
  br i1 %119, label %120, label %107, !llvm.loop !124

120:                                              ; preds = %107
  %121 = load i32, ptr %25, align 4, !tbaa !6
  br label %122

122:                                              ; preds = %120, %90
  %123 = phi i32 [ %121, %120 ], [ %34, %90 ]
  %124 = phi ptr [ %92, %120 ], [ %91, %90 ]
  %125 = phi ptr [ %91, %120 ], [ %92, %90 ]
  %126 = lshr i32 %123, 16
  %127 = and i32 %126, 255
  %128 = zext nneg i32 %127 to i64
  %129 = getelementptr inbounds nuw i64, ptr %27, i64 %128
  %130 = load i64, ptr %129, align 8, !tbaa !20
  %131 = icmp eq i64 %130, %7
  br i1 %131, label %155, label %132

132:                                              ; preds = %122, %132
  %133 = phi i64 [ %138, %132 ], [ 0, %122 ]
  %134 = phi i64 [ %137, %132 ], [ 0, %122 ]
  %135 = getelementptr inbounds nuw i64, ptr %27, i64 %133
  %136 = load i64, ptr %135, align 8, !tbaa !20
  store i64 %134, ptr %135, align 8, !tbaa !20
  %137 = add nsw i64 %136, %134
  %138 = add nuw nsw i64 %133, 1
  %139 = icmp eq i64 %138, 256
  br i1 %139, label %140, label %132, !llvm.loop !123

140:                                              ; preds = %132, %140
  %141 = phi i64 [ %151, %140 ], [ 0, %132 ]
  %142 = getelementptr inbounds nuw i32, ptr %124, i64 %141
  %143 = load i32, ptr %142, align 4, !tbaa !6
  %144 = lshr i32 %143, 16
  %145 = and i32 %144, 255
  %146 = zext nneg i32 %145 to i64
  %147 = getelementptr inbounds nuw i64, ptr %27, i64 %146
  %148 = load i64, ptr %147, align 8, !tbaa !20
  %149 = add nsw i64 %148, 1
  store i64 %149, ptr %147, align 8, !tbaa !20
  %150 = getelementptr inbounds i32, ptr %125, i64 %148
  store i32 %143, ptr %150, align 4, !tbaa !6
  %151 = add nuw nsw i64 %141, 1
  %152 = icmp eq i64 %151, %7
  br i1 %152, label %153, label %140, !llvm.loop !124

153:                                              ; preds = %140
  %154 = load i32, ptr %25, align 4, !tbaa !6
  br label %155

155:                                              ; preds = %153, %122
  %156 = phi i32 [ %154, %153 ], [ %123, %122 ]
  %157 = phi ptr [ %125, %153 ], [ %124, %122 ]
  %158 = phi ptr [ %124, %153 ], [ %125, %122 ]
  %159 = lshr i32 %156, 24
  %160 = xor i32 %159, 128
  %161 = zext nneg i32 %160 to i64
  %162 = getelementptr inbounds nuw i64, ptr %28, i64 %161
  %163 = load i64, ptr %162, align 8, !tbaa !20
  %164 = icmp eq i64 %163, %7
  br i1 %164, label %186, label %165

165:                                              ; preds = %155, %165
  %166 = phi i64 [ %171, %165 ], [ 0, %155 ]
  %167 = phi i64 [ %170, %165 ], [ 0, %155 ]
  %168 = getelementptr inbounds nuw i64, ptr %28, i64 %166
  %169 = load i64, ptr %168, align 8, !tbaa !20
  store i64 %167, ptr %168, align 8, !tbaa !20
  %170 = add nsw i64 %169, %167
  %171 = add nuw nsw i64 %166, 1
  %172 = icmp eq i64 %171, 256
  br i1 %172, label %173, label %165, !llvm.loop !123

173:                                              ; preds = %165, %173
  %174 = phi i64 [ %184, %173 ], [ 0, %165 ]
  %175 = getelementptr inbounds nuw i32, ptr %157, i64 %174
  %176 = load i32, ptr %175, align 4, !tbaa !6
  %177 = lshr i32 %176, 24
  %178 = xor i32 %177, 128
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw i64, ptr %28, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !20
  %182 = add nsw i64 %181, 1
  store i64 %182, ptr %180, align 8, !tbaa !20
  %183 = getelementptr inbounds i32, ptr %158, i64 %181
  store i32 %176, ptr %183, align 4, !tbaa !6
  %184 = add nuw nsw i64 %174, 1
  %185 = icmp eq i64 %184, %7
  br i1 %185, label %186, label %173, !llvm.loop !124

186:                                              ; preds = %173, %155
  %187 = phi ptr [ %157, %155 ], [ %158, %173 ]
  %188 = icmp eq ptr %187, %25
  br i1 %188, label %190, label %189

189:                                              ; preds = %186
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 %25, ptr nonnull align 4 %187, i64 %30, i1 false)
  br label %190

190:                                              ; preds = %186, %189
  tail call void @free(ptr noundef nonnull %31) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %213

191:                                              ; preds = %16
  %192 = load ptr, ptr %12, align 8, !tbaa !113
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(2048) %4, i8 0, i64 2048, i1 false)
  br label %193

193:                                              ; preds = %193, %191
  %194 = phi i64 [ 0, %191 ], [ %201, %193 ]
  %195 = getelementptr inbounds nuw i8, ptr %192, i64 %194
  %196 = load i8, ptr %195, align 1, !tbaa !19
  %197 = zext i8 %196 to i64
  %198 = getelementptr inbounds nuw i64, ptr %4, i64 %197
  %199 = load i64, ptr %198, align 8, !tbaa !20
  %200 = add nsw i64 %199, 1
  store i64 %200, ptr %198, align 8, !tbaa !20
  %201 = add nuw nsw i64 %194, 1
  %202 = icmp eq i64 %201, %7
  br i1 %202, label %203, label %193, !llvm.loop !125

203:                                              ; preds = %193, %203
  %204 = phi i64 [ %209, %203 ], [ 0, %193 ]
  %205 = phi ptr [ %210, %203 ], [ %192, %193 ]
  %206 = trunc i64 %204 to i8
  %207 = getelementptr inbounds nuw i64, ptr %4, i64 %204
  %208 = load i64, ptr %207, align 8, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %205, i8 %206, i64 %208, i1 false)
  %209 = add nuw nsw i64 %204, 1
  %210 = getelementptr inbounds i8, ptr %205, i64 %208
  %211 = icmp eq i64 %209, 256
  br i1 %211, label %212, label %203, !llvm.loop !126

212:                                              ; preds = %203
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %213

213:                                              ; preds = %212, %190
  br i1 %9, label %1157, label %214

214:                                              ; preds = %213
  %215 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %216 = load i64, ptr %215, align 8, !tbaa !115
  %217 = icmp sgt i64 %216, 1
  br i1 %217, label %218, label %1157

218:                                              ; preds = %214
  %219 = add nsw i64 %216, -1
  %220 = getelementptr inbounds nuw i8, ptr %12, i64 24
  br label %221

221:                                              ; preds = %281, %218
  %222 = phi i64 [ %219, %218 ], [ %283, %281 ]
  %223 = phi i64 [ 0, %218 ], [ %282, %281 ]
  %224 = load i64, ptr %220, align 8, !tbaa !110
  %225 = icmp ult i64 %224, 2
  br i1 %225, label %234, label %226

226:                                              ; preds = %221
  %227 = icmp eq i64 %224, 2
  %228 = load ptr, ptr %12, align 8, !tbaa !113
  br i1 %227, label %229, label %240

229:                                              ; preds = %226
  %230 = getelementptr inbounds nuw i32, ptr %228, i64 %223
  %231 = load i32, ptr %230, align 4, !tbaa !6
  %232 = getelementptr inbounds i32, ptr %228, i64 %222
  %233 = load i32, ptr %232, align 4, !tbaa !6
  store i32 %233, ptr %230, align 4, !tbaa !6
  br label %268

234:                                              ; preds = %221
  %235 = load ptr, ptr %12, align 8, !tbaa !113
  %236 = getelementptr inbounds nuw i64, ptr %235, i64 %223
  %237 = load i64, ptr %236, align 8, !tbaa !20
  %238 = getelementptr inbounds i64, ptr %235, i64 %222
  %239 = load i64, ptr %238, align 8, !tbaa !20
  store i64 %239, ptr %236, align 8, !tbaa !20
  br label %260

240:                                              ; preds = %226
  %241 = getelementptr inbounds nuw i8, ptr %228, i64 %223
  %242 = load i8, ptr %241, align 1, !tbaa !19
  %243 = icmp eq i64 %224, 3
  %244 = zext i8 %242 to i64
  %245 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %244
  %246 = ptrtoint ptr %245 to i64
  %247 = select i1 %243, i64 %244, i64 %246
  %248 = getelementptr inbounds i8, ptr %228, i64 %222
  %249 = load i8, ptr %248, align 1, !tbaa !19
  br i1 %243, label %254, label %250

250:                                              ; preds = %240
  %251 = zext i8 %249 to i64
  %252 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %251
  %253 = load i8, ptr %252, align 1, !tbaa !19
  br label %254

254:                                              ; preds = %250, %240
  %255 = phi i8 [ %253, %250 ], [ %249, %240 ]
  store i8 %255, ptr %241, align 1, !tbaa !19
  %256 = load i64, ptr %220, align 8, !tbaa !110
  %257 = icmp ult i64 %256, 2
  br i1 %257, label %258, label %264

258:                                              ; preds = %254
  %259 = load ptr, ptr %12, align 8, !tbaa !113
  br label %260

260:                                              ; preds = %258, %234
  %261 = phi ptr [ %235, %234 ], [ %259, %258 ]
  %262 = phi i64 [ %237, %234 ], [ %247, %258 ]
  %263 = getelementptr inbounds i64, ptr %261, i64 %222
  store i64 %262, ptr %263, align 8, !tbaa !20
  br label %281

264:                                              ; preds = %254
  switch i64 %256, label %274 [
    i64 2, label %265
    i64 3, label %272
  ]

265:                                              ; preds = %264
  %266 = load ptr, ptr %12, align 8, !tbaa !113
  %267 = trunc i64 %247 to i32
  br label %268

268:                                              ; preds = %265, %229
  %269 = phi ptr [ %228, %229 ], [ %266, %265 ]
  %270 = phi i32 [ %231, %229 ], [ %267, %265 ]
  %271 = getelementptr inbounds i32, ptr %269, i64 %222
  store i32 %270, ptr %271, align 4, !tbaa !6
  br label %281

272:                                              ; preds = %264
  %273 = trunc i64 %247 to i8
  br label %277

274:                                              ; preds = %264
  %275 = inttoptr i64 %247 to ptr
  %276 = load i8, ptr %275, align 1, !tbaa !19
  br label %277

277:                                              ; preds = %274, %272
  %278 = phi i8 [ %273, %272 ], [ %276, %274 ]
  %279 = load ptr, ptr %12, align 8, !tbaa !113
  %280 = getelementptr inbounds i8, ptr %279, i64 %222
  store i8 %278, ptr %280, align 1, !tbaa !19
  br label %281

281:                                              ; preds = %277, %268, %260
  %282 = add nuw nsw i64 %223, 1
  %283 = add nsw i64 %222, -1
  %284 = icmp slt i64 %282, %283
  br i1 %284, label %221, label %1157, !llvm.loop !127

285:                                              ; preds = %20
  br i1 %21, label %678, label %286

286:                                              ; preds = %285
  %287 = load ptr, ptr %12, align 8, !tbaa !113
  %288 = shl i64 %7, 3
  %289 = tail call noalias ptr @malloc(i64 noundef %288) #64
  %290 = icmp eq ptr %289, null
  br i1 %290, label %291, label %292

291:                                              ; preds = %286
  tail call fastcc void @out_of_memory() #58
  unreachable

292:                                              ; preds = %286
  switch i64 %11, label %575 [
    i64 2, label %298
    i64 1, label %460
  ]

293:                                              ; preds = %351, %298
  %294 = icmp samesign ult i64 %302, %7
  %295 = add nuw i64 %299, 8
  br i1 %294, label %298, label %296, !llvm.loop !128

296:                                              ; preds = %293
  %297 = icmp samesign ugt i64 %7, 8
  br i1 %297, label %356, label %1155

298:                                              ; preds = %292, %293
  %299 = phi i64 [ %295, %293 ], [ 8, %292 ]
  %300 = phi i64 [ %302, %293 ], [ 0, %292 ]
  %301 = tail call i64 @llvm.umin.i64(i64 %7, i64 %299)
  %302 = add nuw nsw i64 %300, 8
  %303 = tail call i64 @llvm.umin.i64(i64 %302, i64 range(i64 2, -9223372036854775808) %7)
  %304 = or disjoint i64 %300, 1
  %305 = icmp samesign ult i64 %304, %303
  br i1 %305, label %306, label %293

306:                                              ; preds = %298, %351
  %307 = phi i64 [ %354, %351 ], [ %304, %298 ]
  %308 = getelementptr inbounds nuw i64, ptr %287, i64 %307
  %309 = load i64, ptr %308, align 8, !tbaa !20
  %310 = icmp samesign ugt i64 %307, %300
  br i1 %310, label %311, label %351

311:                                              ; preds = %306
  %312 = inttoptr i64 %309 to ptr
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 1
  %314 = getelementptr inbounds nuw i8, ptr %312, i64 2
  br label %315

315:                                              ; preds = %311, %348
  %316 = phi i64 [ %307, %311 ], [ %349, %348 ]
  %317 = getelementptr i64, ptr %287, i64 %316
  %318 = getelementptr i8, ptr %317, i64 -8
  %319 = load i64, ptr %318, align 8, !tbaa !20
  %320 = inttoptr i64 %319 to ptr
  %321 = icmp eq i64 %319, %309
  br i1 %321, label %344, label %322

322:                                              ; preds = %315
  %323 = load i8, ptr %320, align 1, !tbaa !19
  %324 = zext i8 %323 to i32
  %325 = load i8, ptr %312, align 1, !tbaa !19
  %326 = zext i8 %325 to i32
  %327 = sub nsw i32 %324, %326
  %328 = icmp ne i32 %327, 0
  %329 = icmp eq i8 %325, 0
  %330 = or i1 %329, %328
  br i1 %330, label %344, label %331

331:                                              ; preds = %322
  %332 = getelementptr inbounds nuw i8, ptr %320, i64 1
  %333 = load i8, ptr %332, align 1, !tbaa !19
  %334 = zext i8 %333 to i32
  %335 = load i8, ptr %313, align 1, !tbaa !19
  %336 = zext i8 %335 to i32
  %337 = sub nsw i32 %334, %336
  %338 = icmp ne i32 %337, 0
  %339 = icmp eq i8 %335, 0
  %340 = or i1 %339, %338
  br i1 %340, label %344, label %341

341:                                              ; preds = %331
  %342 = getelementptr inbounds nuw i8, ptr %320, i64 2
  %343 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %342, ptr noundef nonnull readonly %314)
  br label %344

344:                                              ; preds = %315, %322, %331, %341
  %345 = phi i32 [ %343, %341 ], [ %337, %331 ], [ 0, %315 ], [ %327, %322 ]
  %346 = mul nsw i32 %345, %10
  %347 = icmp sgt i32 %346, 0
  br i1 %347, label %348, label %351

348:                                              ; preds = %344
  store i64 %319, ptr %317, align 8, !tbaa !20
  %349 = add nsw i64 %316, -1
  %350 = icmp sgt i64 %349, %300
  br i1 %350, label %315, label %351, !llvm.loop !129

351:                                              ; preds = %348, %344, %306
  %352 = phi i64 [ %307, %306 ], [ %316, %344 ], [ %349, %348 ]
  %353 = getelementptr inbounds nuw i64, ptr %287, i64 %352
  store i64 %309, ptr %353, align 8, !tbaa !20
  %354 = add nuw nsw i64 %307, 1
  %355 = icmp eq i64 %354, %301
  br i1 %355, label %293, label %306, !llvm.loop !130

356:                                              ; preds = %296, %361
  %357 = phi ptr [ %358, %361 ], [ %287, %296 ]
  %358 = phi ptr [ %357, %361 ], [ %289, %296 ]
  %359 = phi i64 [ %360, %361 ], [ 8, %296 ]
  %360 = shl i64 %359, 1
  br label %363

361:                                              ; preds = %451
  %362 = icmp samesign ult i64 %360, %7
  br i1 %362, label %356, label %674, !llvm.loop !131

363:                                              ; preds = %356, %451
  %364 = phi i64 [ %359, %356 ], [ %454, %451 ]
  %365 = phi i64 [ 0, %356 ], [ %452, %451 ]
  %366 = tail call i64 @llvm.smin.i64(i64 %7, i64 %364)
  %367 = add i64 %359, %366
  %368 = tail call i64 @llvm.smin.i64(i64 %7, i64 %367)
  %369 = add nsw i64 %359, %365
  %370 = tail call i64 @llvm.smin.i64(i64 %7, i64 %369)
  %371 = add nsw i64 %370, %359
  %372 = tail call i64 @llvm.smin.i64(i64 %371, i64 range(i64 2, -9223372036854775808) %7)
  %373 = icmp slt i64 %365, %370
  %374 = icmp slt i64 %369, %372
  %375 = select i1 %373, i1 %374, i1 false
  br i1 %375, label %390, label %376

376:                                              ; preds = %425, %363
  %377 = phi i64 [ %365, %363 ], [ %430, %425 ]
  %378 = phi i64 [ %370, %363 ], [ %433, %425 ]
  %379 = phi i64 [ %365, %363 ], [ %436, %425 ]
  %380 = icmp slt i64 %377, %370
  br i1 %380, label %381, label %441

381:                                              ; preds = %376
  %382 = shl i64 %379, 3
  %383 = getelementptr i8, ptr %358, i64 %382
  %384 = shl i64 %377, 3
  %385 = getelementptr i8, ptr %357, i64 %384
  %386 = sub i64 %370, %377
  %387 = shl i64 %386, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %383, ptr align 8 %385, i64 %387, i1 false), !tbaa !20
  %388 = add i64 %379, %366
  %389 = sub i64 %388, %377
  br label %441

390:                                              ; preds = %363, %425
  %391 = phi i64 [ %436, %425 ], [ %365, %363 ]
  %392 = phi i64 [ %433, %425 ], [ %370, %363 ]
  %393 = phi i64 [ %430, %425 ], [ %365, %363 ]
  %394 = getelementptr inbounds nuw i64, ptr %357, i64 %393
  %395 = load i64, ptr %394, align 8, !tbaa !20
  %396 = getelementptr inbounds nuw i64, ptr %357, i64 %392
  %397 = load i64, ptr %396, align 8, !tbaa !20
  %398 = inttoptr i64 %395 to ptr
  %399 = inttoptr i64 %397 to ptr
  %400 = icmp eq i64 %395, %397
  br i1 %400, label %425, label %401

401:                                              ; preds = %390
  %402 = load i8, ptr %398, align 1, !tbaa !19
  %403 = zext i8 %402 to i32
  %404 = load i8, ptr %399, align 1, !tbaa !19
  %405 = zext i8 %404 to i32
  %406 = sub nsw i32 %403, %405
  %407 = icmp ne i32 %406, 0
  %408 = icmp eq i8 %404, 0
  %409 = or i1 %408, %407
  br i1 %409, label %425, label %410

410:                                              ; preds = %401
  %411 = getelementptr inbounds nuw i8, ptr %398, i64 1
  %412 = load i8, ptr %411, align 1, !tbaa !19
  %413 = zext i8 %412 to i32
  %414 = getelementptr inbounds nuw i8, ptr %399, i64 1
  %415 = load i8, ptr %414, align 1, !tbaa !19
  %416 = zext i8 %415 to i32
  %417 = sub nsw i32 %413, %416
  %418 = icmp ne i32 %417, 0
  %419 = icmp eq i8 %415, 0
  %420 = or i1 %419, %418
  br i1 %420, label %425, label %421

421:                                              ; preds = %410
  %422 = getelementptr inbounds nuw i8, ptr %398, i64 2
  %423 = getelementptr inbounds nuw i8, ptr %399, i64 2
  %424 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %422, ptr noundef nonnull readonly %423)
  br label %425

425:                                              ; preds = %390, %401, %410, %421
  %426 = phi i32 [ %424, %421 ], [ %417, %410 ], [ 0, %390 ], [ %406, %401 ]
  %427 = mul nsw i32 %426, %10
  %428 = icmp slt i32 %427, 1
  %429 = zext i1 %428 to i64
  %430 = add nuw nsw i64 %393, %429
  %431 = xor i1 %428, true
  %432 = zext i1 %431 to i64
  %433 = add nuw nsw i64 %392, %432
  %434 = select i1 %428, ptr %394, ptr %396
  %435 = load i64, ptr %434, align 8, !tbaa !20
  %436 = add nuw nsw i64 %391, 1
  %437 = getelementptr inbounds nuw i64, ptr %358, i64 %391
  store i64 %435, ptr %437, align 8, !tbaa !20
  %438 = icmp slt i64 %430, %370
  %439 = icmp slt i64 %433, %372
  %440 = select i1 %438, i1 %439, i1 false
  br i1 %440, label %390, label %376, !llvm.loop !132

441:                                              ; preds = %381, %376
  %442 = phi i64 [ %379, %376 ], [ %389, %381 ]
  %443 = icmp slt i64 %378, %372
  br i1 %443, label %444, label %451

444:                                              ; preds = %441
  %445 = shl i64 %442, 3
  %446 = getelementptr i8, ptr %358, i64 %445
  %447 = shl i64 %378, 3
  %448 = getelementptr i8, ptr %357, i64 %447
  %449 = sub i64 %368, %378
  %450 = shl i64 %449, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %446, ptr align 8 %448, i64 %450, i1 false), !tbaa !20
  br label %451

451:                                              ; preds = %444, %441
  %452 = add nsw i64 %365, %360
  %453 = icmp samesign ult i64 %452, %7
  %454 = add i64 %364, %360
  br i1 %453, label %363, label %361, !llvm.loop !133

455:                                              ; preds = %491, %460
  %456 = icmp samesign ult i64 %464, %7
  %457 = add nuw i64 %461, 8
  br i1 %456, label %460, label %458, !llvm.loop !128

458:                                              ; preds = %455
  %459 = icmp samesign ugt i64 %7, 8
  br i1 %459, label %496, label %1155

460:                                              ; preds = %292, %455
  %461 = phi i64 [ %457, %455 ], [ 8, %292 ]
  %462 = phi i64 [ %464, %455 ], [ 0, %292 ]
  %463 = tail call i64 @llvm.umin.i64(i64 %7, i64 %461)
  %464 = add nuw nsw i64 %462, 8
  %465 = tail call i64 @llvm.umin.i64(i64 %464, i64 range(i64 2, -9223372036854775808) %7)
  %466 = or disjoint i64 %462, 1
  %467 = icmp samesign ult i64 %466, %465
  br i1 %467, label %468, label %455

468:                                              ; preds = %460, %491
  %469 = phi i64 [ %494, %491 ], [ %466, %460 ]
  %470 = getelementptr inbounds nuw i64, ptr %287, i64 %469
  %471 = load i64, ptr %470, align 8, !tbaa !20
  %472 = icmp samesign ugt i64 %469, %462
  br i1 %472, label %473, label %491

473:                                              ; preds = %468
  %474 = bitcast i64 %471 to double
  br label %475

475:                                              ; preds = %473, %488
  %476 = phi i64 [ %469, %473 ], [ %489, %488 ]
  %477 = getelementptr i64, ptr %287, i64 %476
  %478 = getelementptr i8, ptr %477, i64 -8
  %479 = load i64, ptr %478, align 8, !tbaa !20
  %480 = bitcast i64 %479 to double
  %481 = fcmp ogt double %480, %474
  %482 = zext i1 %481 to i32
  %483 = fcmp olt double %480, %474
  %484 = sext i1 %483 to i32
  %485 = add nsw i32 %484, %482
  %486 = mul nsw i32 %485, %10
  %487 = icmp sgt i32 %486, 0
  br i1 %487, label %488, label %491

488:                                              ; preds = %475
  store i64 %479, ptr %477, align 8, !tbaa !20
  %489 = add nsw i64 %476, -1
  %490 = icmp sgt i64 %489, %462
  br i1 %490, label %475, label %491, !llvm.loop !129

491:                                              ; preds = %488, %475, %468
  %492 = phi i64 [ %469, %468 ], [ %476, %475 ], [ %489, %488 ]
  %493 = getelementptr inbounds nuw i64, ptr %287, i64 %492
  store i64 %471, ptr %493, align 8, !tbaa !20
  %494 = add nuw nsw i64 %469, 1
  %495 = icmp eq i64 %494, %463
  br i1 %495, label %455, label %468, !llvm.loop !130

496:                                              ; preds = %458, %501
  %497 = phi ptr [ %498, %501 ], [ %287, %458 ]
  %498 = phi ptr [ %497, %501 ], [ %289, %458 ]
  %499 = phi i64 [ %500, %501 ], [ 8, %458 ]
  %500 = shl i64 %499, 1
  br label %503

501:                                              ; preds = %566
  %502 = icmp samesign ult i64 %500, %7
  br i1 %502, label %496, label %674, !llvm.loop !131

503:                                              ; preds = %496, %566
  %504 = phi i64 [ %499, %496 ], [ %569, %566 ]
  %505 = phi i64 [ 0, %496 ], [ %567, %566 ]
  %506 = tail call i64 @llvm.smin.i64(i64 %7, i64 %504)
  %507 = add i64 %499, %506
  %508 = tail call i64 @llvm.smin.i64(i64 %7, i64 %507)
  %509 = add nsw i64 %499, %505
  %510 = tail call i64 @llvm.smin.i64(i64 %7, i64 %509)
  %511 = add nsw i64 %510, %499
  %512 = tail call i64 @llvm.smin.i64(i64 %511, i64 range(i64 2, -9223372036854775808) %7)
  %513 = icmp slt i64 %505, %510
  %514 = icmp slt i64 %509, %512
  %515 = select i1 %513, i1 %514, i1 false
  br i1 %515, label %530, label %516

516:                                              ; preds = %530, %503
  %517 = phi i64 [ %505, %503 ], [ %546, %530 ]
  %518 = phi i64 [ %510, %503 ], [ %549, %530 ]
  %519 = phi i64 [ %505, %503 ], [ %551, %530 ]
  %520 = icmp slt i64 %517, %510
  br i1 %520, label %521, label %556

521:                                              ; preds = %516
  %522 = shl i64 %519, 3
  %523 = getelementptr i8, ptr %498, i64 %522
  %524 = shl i64 %517, 3
  %525 = getelementptr i8, ptr %497, i64 %524
  %526 = sub i64 %510, %517
  %527 = shl i64 %526, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %523, ptr align 8 %525, i64 %527, i1 false), !tbaa !20
  %528 = add i64 %519, %506
  %529 = sub i64 %528, %517
  br label %556

530:                                              ; preds = %503, %530
  %531 = phi i64 [ %551, %530 ], [ %505, %503 ]
  %532 = phi i64 [ %549, %530 ], [ %510, %503 ]
  %533 = phi i64 [ %546, %530 ], [ %505, %503 ]
  %534 = getelementptr inbounds nuw i64, ptr %497, i64 %533
  %535 = load double, ptr %534, align 8
  %536 = getelementptr inbounds nuw i64, ptr %497, i64 %532
  %537 = load double, ptr %536, align 8
  %538 = fcmp ogt double %535, %537
  %539 = zext i1 %538 to i32
  %540 = fcmp olt double %535, %537
  %541 = sext i1 %540 to i32
  %542 = add nsw i32 %541, %539
  %543 = mul nsw i32 %542, %10
  %544 = icmp slt i32 %543, 1
  %545 = zext i1 %544 to i64
  %546 = add nuw nsw i64 %533, %545
  %547 = xor i1 %544, true
  %548 = zext i1 %547 to i64
  %549 = add nuw nsw i64 %532, %548
  %550 = select i1 %544, double %535, double %537
  %551 = add nuw nsw i64 %531, 1
  %552 = getelementptr inbounds nuw i64, ptr %498, i64 %531
  store double %550, ptr %552, align 8, !tbaa !20
  %553 = icmp slt i64 %546, %510
  %554 = icmp slt i64 %549, %512
  %555 = select i1 %553, i1 %554, i1 false
  br i1 %555, label %530, label %516, !llvm.loop !132

556:                                              ; preds = %521, %516
  %557 = phi i64 [ %519, %516 ], [ %529, %521 ]
  %558 = icmp slt i64 %518, %512
  br i1 %558, label %559, label %566

559:                                              ; preds = %556
  %560 = shl i64 %557, 3
  %561 = getelementptr i8, ptr %498, i64 %560
  %562 = shl i64 %518, 3
  %563 = getelementptr i8, ptr %497, i64 %562
  %564 = sub i64 %508, %518
  %565 = shl i64 %564, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %561, ptr align 8 %563, i64 %565, i1 false), !tbaa !20
  br label %566

566:                                              ; preds = %559, %556
  %567 = add nsw i64 %505, %500
  %568 = icmp samesign ult i64 %567, %7
  %569 = add i64 %504, %500
  br i1 %568, label %503, label %501, !llvm.loop !133

570:                                              ; preds = %599, %575
  %571 = icmp samesign ult i64 %579, %7
  %572 = add nuw i64 %576, 8
  br i1 %571, label %575, label %573, !llvm.loop !128

573:                                              ; preds = %570
  %574 = icmp samesign ugt i64 %7, 8
  br i1 %574, label %604, label %1155

575:                                              ; preds = %292, %570
  %576 = phi i64 [ %572, %570 ], [ 8, %292 ]
  %577 = phi i64 [ %579, %570 ], [ 0, %292 ]
  %578 = tail call i64 @llvm.umin.i64(i64 %7, i64 %576)
  %579 = add nuw nsw i64 %577, 8
  %580 = tail call i64 @llvm.umin.i64(i64 %579, i64 range(i64 2, -9223372036854775808) %7)
  %581 = or disjoint i64 %577, 1
  %582 = icmp samesign ult i64 %581, %580
  br i1 %582, label %583, label %570

583:                                              ; preds = %575, %599
  %584 = phi i64 [ %602, %599 ], [ %581, %575 ]
  %585 = getelementptr inbounds nuw i64, ptr %287, i64 %584
  %586 = load i64, ptr %585, align 8, !tbaa !20
  %587 = icmp samesign ugt i64 %584, %577
  br i1 %587, label %588, label %599

588:                                              ; preds = %583, %596
  %589 = phi i64 [ %597, %596 ], [ %584, %583 ]
  %590 = getelementptr i64, ptr %287, i64 %589
  %591 = getelementptr i8, ptr %590, i64 -8
  %592 = load i64, ptr %591, align 8, !tbaa !20
  %593 = tail call i32 @llvm.scmp.i32.i64(i64 %592, i64 %586)
  %594 = mul nsw i32 %593, %10
  %595 = icmp sgt i32 %594, 0
  br i1 %595, label %596, label %599

596:                                              ; preds = %588
  store i64 %592, ptr %590, align 8, !tbaa !20
  %597 = add nsw i64 %589, -1
  %598 = icmp sgt i64 %597, %577
  br i1 %598, label %588, label %599, !llvm.loop !129

599:                                              ; preds = %596, %588, %583
  %600 = phi i64 [ %584, %583 ], [ %589, %588 ], [ %597, %596 ]
  %601 = getelementptr inbounds nuw i64, ptr %287, i64 %600
  store i64 %586, ptr %601, align 8, !tbaa !20
  %602 = add nuw nsw i64 %584, 1
  %603 = icmp eq i64 %602, %578
  br i1 %603, label %570, label %583, !llvm.loop !130

604:                                              ; preds = %573, %609
  %605 = phi ptr [ %606, %609 ], [ %287, %573 ]
  %606 = phi ptr [ %605, %609 ], [ %289, %573 ]
  %607 = phi i64 [ %608, %609 ], [ 8, %573 ]
  %608 = shl i64 %607, 1
  br label %611

609:                                              ; preds = %670
  %610 = icmp samesign ult i64 %608, %7
  br i1 %610, label %604, label %674, !llvm.loop !131

611:                                              ; preds = %604, %670
  %612 = phi i64 [ %607, %604 ], [ %673, %670 ]
  %613 = phi i64 [ 0, %604 ], [ %671, %670 ]
  %614 = tail call i64 @llvm.smin.i64(i64 %7, i64 %612)
  %615 = add i64 %607, %614
  %616 = tail call i64 @llvm.smin.i64(i64 %7, i64 %615)
  %617 = add nsw i64 %607, %613
  %618 = tail call i64 @llvm.smin.i64(i64 %7, i64 %617)
  %619 = add nsw i64 %618, %607
  %620 = tail call i64 @llvm.smin.i64(i64 %619, i64 range(i64 2, -9223372036854775808) %7)
  %621 = icmp slt i64 %613, %618
  %622 = icmp slt i64 %617, %620
  %623 = select i1 %621, i1 %622, i1 false
  br i1 %623, label %638, label %624

624:                                              ; preds = %638, %611
  %625 = phi i64 [ %613, %611 ], [ %650, %638 ]
  %626 = phi i64 [ %618, %611 ], [ %653, %638 ]
  %627 = phi i64 [ %613, %611 ], [ %655, %638 ]
  %628 = icmp slt i64 %625, %618
  br i1 %628, label %629, label %660

629:                                              ; preds = %624
  %630 = shl i64 %627, 3
  %631 = getelementptr i8, ptr %606, i64 %630
  %632 = shl i64 %625, 3
  %633 = getelementptr i8, ptr %605, i64 %632
  %634 = sub i64 %618, %625
  %635 = shl i64 %634, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %631, ptr align 8 %633, i64 %635, i1 false), !tbaa !20
  %636 = add i64 %627, %614
  %637 = sub i64 %636, %625
  br label %660

638:                                              ; preds = %611, %638
  %639 = phi i64 [ %655, %638 ], [ %613, %611 ]
  %640 = phi i64 [ %653, %638 ], [ %618, %611 ]
  %641 = phi i64 [ %650, %638 ], [ %613, %611 ]
  %642 = getelementptr inbounds nuw i64, ptr %605, i64 %641
  %643 = load i64, ptr %642, align 8, !tbaa !20
  %644 = getelementptr inbounds nuw i64, ptr %605, i64 %640
  %645 = load i64, ptr %644, align 8, !tbaa !20
  %646 = tail call i32 @llvm.scmp.i32.i64(i64 %643, i64 %645)
  %647 = mul nsw i32 %646, %10
  %648 = icmp slt i32 %647, 1
  %649 = zext i1 %648 to i64
  %650 = add nuw nsw i64 %641, %649
  %651 = xor i1 %648, true
  %652 = zext i1 %651 to i64
  %653 = add nuw nsw i64 %640, %652
  %654 = select i1 %648, i64 %643, i64 %645
  %655 = add nuw nsw i64 %639, 1
  %656 = getelementptr inbounds nuw i64, ptr %606, i64 %639
  store i64 %654, ptr %656, align 8, !tbaa !20
  %657 = icmp slt i64 %650, %618
  %658 = icmp slt i64 %653, %620
  %659 = select i1 %657, i1 %658, i1 false
  br i1 %659, label %638, label %624, !llvm.loop !132

660:                                              ; preds = %629, %624
  %661 = phi i64 [ %627, %624 ], [ %637, %629 ]
  %662 = icmp slt i64 %626, %620
  br i1 %662, label %663, label %670

663:                                              ; preds = %660
  %664 = shl i64 %661, 3
  %665 = getelementptr i8, ptr %606, i64 %664
  %666 = shl i64 %626, 3
  %667 = getelementptr i8, ptr %605, i64 %666
  %668 = sub i64 %616, %626
  %669 = shl i64 %668, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %665, ptr align 8 %667, i64 %669, i1 false), !tbaa !20
  br label %670

670:                                              ; preds = %663, %660
  %671 = add nsw i64 %613, %608
  %672 = icmp samesign ult i64 %671, %7
  %673 = add i64 %612, %608
  br i1 %672, label %611, label %609, !llvm.loop !133

674:                                              ; preds = %501, %361, %609
  %675 = phi ptr [ %606, %609 ], [ %358, %361 ], [ %498, %501 ]
  %676 = icmp eq ptr %675, %287
  br i1 %676, label %1155, label %677

677:                                              ; preds = %674
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %287, ptr align 8 %675, i64 %288, i1 false)
  br label %1155

678:                                              ; preds = %14, %285
  %679 = shl i64 %7, 5
  %680 = tail call noalias ptr @malloc(i64 noundef %679) #64
  %681 = icmp eq ptr %680, null
  br i1 %681, label %695, label %682

682:                                              ; preds = %678
  %683 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %684 = load i64, ptr %683, align 8, !tbaa !110
  %685 = icmp ult i64 %684, 2
  %686 = icmp eq i64 %684, 2
  %687 = icmp eq i64 %684, 3
  %688 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %689 = load i64, ptr %688, align 8, !tbaa !110
  %690 = icmp ult i64 %689, 2
  %691 = icmp eq i64 %689, 2
  %692 = icmp eq i64 %689, 3
  %693 = load ptr, ptr %1, align 8, !tbaa !113
  %694 = load ptr, ptr %0, align 8, !tbaa !113
  br label %697

695:                                              ; preds = %678
  tail call fastcc void @out_of_memory() #58
  unreachable

696:                                              ; preds = %732
  switch i64 %11, label %1017 [
    i64 2, label %744
    i64 1, label %908
  ]

697:                                              ; preds = %682, %732
  %698 = phi i64 [ 0, %682 ], [ %735, %732 ]
  %699 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %698
  br i1 %685, label %700, label %703

700:                                              ; preds = %697
  %701 = getelementptr inbounds nuw i64, ptr %693, i64 %698
  %702 = load i64, ptr %701, align 8, !tbaa !20
  br label %715

703:                                              ; preds = %697
  br i1 %686, label %704, label %708

704:                                              ; preds = %703
  %705 = getelementptr inbounds nuw i32, ptr %693, i64 %698
  %706 = load i32, ptr %705, align 4, !tbaa !6
  %707 = sext i32 %706 to i64
  br label %715

708:                                              ; preds = %703
  %709 = getelementptr inbounds nuw i8, ptr %693, i64 %698
  %710 = load i8, ptr %709, align 1, !tbaa !19
  %711 = zext i8 %710 to i64
  %712 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %711
  %713 = ptrtoint ptr %712 to i64
  %714 = select i1 %687, i64 %711, i64 %713
  br label %715

715:                                              ; preds = %700, %704, %708
  %716 = phi i64 [ %702, %700 ], [ %707, %704 ], [ %714, %708 ]
  br i1 %690, label %717, label %720

717:                                              ; preds = %715
  %718 = getelementptr inbounds nuw i64, ptr %694, i64 %698
  %719 = load i64, ptr %718, align 8, !tbaa !20
  br label %732

720:                                              ; preds = %715
  br i1 %691, label %721, label %725

721:                                              ; preds = %720
  %722 = getelementptr inbounds nuw i32, ptr %694, i64 %698
  %723 = load i32, ptr %722, align 4, !tbaa !6
  %724 = sext i32 %723 to i64
  br label %732

725:                                              ; preds = %720
  %726 = getelementptr inbounds nuw i8, ptr %694, i64 %698
  %727 = load i8, ptr %726, align 1, !tbaa !19
  %728 = zext i8 %727 to i64
  %729 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %728
  %730 = ptrtoint ptr %729 to i64
  %731 = select i1 %692, i64 %728, i64 %730
  br label %732

732:                                              ; preds = %717, %721, %725
  %733 = phi i64 [ %719, %717 ], [ %724, %721 ], [ %731, %725 ]
  store i64 %716, ptr %699, align 8, !tbaa !20
  %734 = getelementptr inbounds nuw i8, ptr %699, i64 8
  store i64 %733, ptr %734, align 8, !tbaa !20
  %735 = add nuw nsw i64 %698, 1
  %736 = icmp eq i64 %735, %7
  br i1 %736, label %696, label %697, !llvm.loop !134

737:                                              ; preds = %798, %744
  %738 = icmp samesign ult i64 %748, %7
  %739 = add nuw i64 %745, 8
  br i1 %738, label %744, label %740, !llvm.loop !135

740:                                              ; preds = %737
  %741 = icmp samesign ugt i64 %7, 8
  br i1 %741, label %742, label %1124

742:                                              ; preds = %740
  %743 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %7
  br label %803

744:                                              ; preds = %696, %737
  %745 = phi i64 [ %739, %737 ], [ 8, %696 ]
  %746 = phi i64 [ %748, %737 ], [ 0, %696 ]
  %747 = tail call i64 @llvm.umin.i64(i64 %7, i64 %745)
  %748 = add nuw nsw i64 %746, 8
  %749 = tail call i64 @llvm.umin.i64(i64 %748, i64 range(i64 2, -9223372036854775808) %7)
  %750 = or disjoint i64 %746, 1
  %751 = icmp samesign ult i64 %750, %749
  br i1 %751, label %752, label %737

752:                                              ; preds = %744, %798
  %753 = phi i64 [ %801, %798 ], [ %750, %744 ]
  %754 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %753
  %755 = load <2 x i64>, ptr %754, align 8, !tbaa !20
  %756 = load i64, ptr %754, align 8, !tbaa !20
  %757 = icmp samesign ugt i64 %753, %746
  br i1 %757, label %758, label %798

758:                                              ; preds = %752
  %759 = inttoptr i64 %756 to ptr
  %760 = getelementptr inbounds nuw i8, ptr %759, i64 1
  %761 = getelementptr inbounds nuw i8, ptr %759, i64 2
  br label %762

762:                                              ; preds = %758, %795
  %763 = phi i64 [ %753, %758 ], [ %796, %795 ]
  %764 = getelementptr %struct.Sorted, ptr %680, i64 %763
  %765 = getelementptr i8, ptr %764, i64 -16
  %766 = load i64, ptr %765, align 8, !tbaa !136
  %767 = inttoptr i64 %766 to ptr
  %768 = icmp eq i64 %766, %756
  br i1 %768, label %791, label %769

769:                                              ; preds = %762
  %770 = load i8, ptr %767, align 1, !tbaa !19
  %771 = zext i8 %770 to i32
  %772 = load i8, ptr %759, align 1, !tbaa !19
  %773 = zext i8 %772 to i32
  %774 = sub nsw i32 %771, %773
  %775 = icmp ne i32 %774, 0
  %776 = icmp eq i8 %772, 0
  %777 = or i1 %776, %775
  br i1 %777, label %791, label %778

778:                                              ; preds = %769
  %779 = getelementptr inbounds nuw i8, ptr %767, i64 1
  %780 = load i8, ptr %779, align 1, !tbaa !19
  %781 = zext i8 %780 to i32
  %782 = load i8, ptr %760, align 1, !tbaa !19
  %783 = zext i8 %782 to i32
  %784 = sub nsw i32 %781, %783
  %785 = icmp ne i32 %784, 0
  %786 = icmp eq i8 %782, 0
  %787 = or i1 %786, %785
  br i1 %787, label %791, label %788

788:                                              ; preds = %778
  %789 = getelementptr inbounds nuw i8, ptr %767, i64 2
  %790 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %789, ptr noundef nonnull readonly %761)
  br label %791

791:                                              ; preds = %762, %769, %778, %788
  %792 = phi i32 [ %790, %788 ], [ %784, %778 ], [ 0, %762 ], [ %774, %769 ]
  %793 = mul nsw i32 %792, %10
  %794 = icmp sgt i32 %793, 0
  br i1 %794, label %795, label %798

795:                                              ; preds = %791
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %764, ptr noundef nonnull align 8 dereferenceable(16) %765, i64 16, i1 false), !tbaa.struct !138
  %796 = add nsw i64 %763, -1
  %797 = icmp sgt i64 %796, %746
  br i1 %797, label %762, label %798, !llvm.loop !139

798:                                              ; preds = %795, %791, %752
  %799 = phi i64 [ %753, %752 ], [ %763, %791 ], [ %796, %795 ]
  %800 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %799
  store <2 x i64> %755, ptr %800, align 8, !tbaa !20
  %801 = add nuw nsw i64 %753, 1
  %802 = icmp eq i64 %801, %747
  br i1 %802, label %737, label %752, !llvm.loop !140

803:                                              ; preds = %742, %808
  %804 = phi ptr [ %805, %808 ], [ %680, %742 ]
  %805 = phi ptr [ %804, %808 ], [ %743, %742 ]
  %806 = phi i64 [ %807, %808 ], [ 8, %742 ]
  %807 = shl i64 %806, 1
  br label %810

808:                                              ; preds = %897
  %809 = icmp samesign ult i64 %807, %7
  br i1 %809, label %803, label %1124, !llvm.loop !141

810:                                              ; preds = %803, %897
  %811 = phi i64 [ %806, %803 ], [ %900, %897 ]
  %812 = phi i64 [ 0, %803 ], [ %898, %897 ]
  %813 = tail call i64 @llvm.smin.i64(i64 %7, i64 %811)
  %814 = add i64 %806, %813
  %815 = tail call i64 @llvm.smin.i64(i64 %7, i64 %814)
  %816 = add nsw i64 %812, %806
  %817 = tail call i64 @llvm.smin.i64(i64 %816, i64 range(i64 2, -9223372036854775808) %7)
  %818 = add nsw i64 %817, %806
  %819 = tail call i64 @llvm.smin.i64(i64 %818, i64 range(i64 2, -9223372036854775808) %7)
  %820 = icmp slt i64 %812, %817
  %821 = icmp slt i64 %816, %819
  %822 = select i1 %820, i1 %821, i1 false
  br i1 %822, label %828, label %823

823:                                              ; preds = %865, %810
  %824 = phi i64 [ %812, %810 ], [ %871, %865 ]
  %825 = phi i64 [ %817, %810 ], [ %874, %865 ]
  %826 = phi i64 [ %812, %810 ], [ %832, %865 ]
  %827 = icmp slt i64 %824, %817
  br i1 %827, label %881, label %878

828:                                              ; preds = %810, %865
  %829 = phi i64 [ %832, %865 ], [ %812, %810 ]
  %830 = phi i64 [ %874, %865 ], [ %817, %810 ]
  %831 = phi i64 [ %871, %865 ], [ %812, %810 ]
  %832 = add nsw i64 %829, 1
  %833 = getelementptr inbounds %struct.Sorted, ptr %805, i64 %829
  %834 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %831
  %835 = load i64, ptr %834, align 8, !tbaa !136
  %836 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %830
  %837 = load i64, ptr %836, align 8, !tbaa !136
  %838 = inttoptr i64 %835 to ptr
  %839 = inttoptr i64 %837 to ptr
  %840 = icmp eq i64 %835, %837
  br i1 %840, label %865, label %841

841:                                              ; preds = %828
  %842 = load i8, ptr %838, align 1, !tbaa !19
  %843 = zext i8 %842 to i32
  %844 = load i8, ptr %839, align 1, !tbaa !19
  %845 = zext i8 %844 to i32
  %846 = sub nsw i32 %843, %845
  %847 = icmp ne i32 %846, 0
  %848 = icmp eq i8 %844, 0
  %849 = or i1 %848, %847
  br i1 %849, label %865, label %850

850:                                              ; preds = %841
  %851 = getelementptr inbounds nuw i8, ptr %838, i64 1
  %852 = load i8, ptr %851, align 1, !tbaa !19
  %853 = zext i8 %852 to i32
  %854 = getelementptr inbounds nuw i8, ptr %839, i64 1
  %855 = load i8, ptr %854, align 1, !tbaa !19
  %856 = zext i8 %855 to i32
  %857 = sub nsw i32 %853, %856
  %858 = icmp ne i32 %857, 0
  %859 = icmp eq i8 %855, 0
  %860 = or i1 %859, %858
  br i1 %860, label %865, label %861

861:                                              ; preds = %850
  %862 = getelementptr inbounds nuw i8, ptr %838, i64 2
  %863 = getelementptr inbounds nuw i8, ptr %839, i64 2
  %864 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %862, ptr noundef nonnull readonly %863)
  br label %865

865:                                              ; preds = %828, %841, %850, %861
  %866 = phi i32 [ %864, %861 ], [ %857, %850 ], [ 0, %828 ], [ %846, %841 ]
  %867 = mul nsw i32 %866, %10
  %868 = icmp slt i32 %867, 1
  %869 = select i1 %868, ptr %834, ptr %836
  %870 = zext i1 %868 to i64
  %871 = add nsw i64 %831, %870
  %872 = xor i1 %868, true
  %873 = zext i1 %872 to i64
  %874 = add nsw i64 %830, %873
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %833, ptr noundef nonnull align 8 dereferenceable(16) %869, i64 16, i1 false)
  %875 = icmp slt i64 %871, %817
  %876 = icmp slt i64 %874, %819
  %877 = select i1 %875, i1 %876, i1 false
  br i1 %877, label %828, label %823, !llvm.loop !142

878:                                              ; preds = %881, %823
  %879 = phi i64 [ %826, %823 ], [ %884, %881 ]
  %880 = icmp slt i64 %825, %819
  br i1 %880, label %889, label %897

881:                                              ; preds = %823, %881
  %882 = phi i64 [ %884, %881 ], [ %826, %823 ]
  %883 = phi i64 [ %886, %881 ], [ %824, %823 ]
  %884 = add nsw i64 %882, 1
  %885 = getelementptr inbounds %struct.Sorted, ptr %805, i64 %882
  %886 = add nsw i64 %883, 1
  %887 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %883
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %885, ptr noundef nonnull align 8 dereferenceable(16) %887, i64 16, i1 false), !tbaa.struct !138
  %888 = icmp eq i64 %886, %813
  br i1 %888, label %878, label %881, !llvm.loop !143

889:                                              ; preds = %878, %889
  %890 = phi i64 [ %892, %889 ], [ %879, %878 ]
  %891 = phi i64 [ %894, %889 ], [ %825, %878 ]
  %892 = add nsw i64 %890, 1
  %893 = getelementptr inbounds %struct.Sorted, ptr %805, i64 %890
  %894 = add nsw i64 %891, 1
  %895 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %891
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %893, ptr noundef nonnull align 8 dereferenceable(16) %895, i64 16, i1 false), !tbaa.struct !138
  %896 = icmp eq i64 %894, %815
  br i1 %896, label %897, label %889, !llvm.loop !144

897:                                              ; preds = %889, %878
  %898 = add nsw i64 %812, %807
  %899 = icmp samesign ult i64 %898, %7
  %900 = add i64 %811, %807
  br i1 %899, label %810, label %808, !llvm.loop !145

901:                                              ; preds = %938, %908
  %902 = icmp samesign ult i64 %912, %7
  %903 = add nuw i64 %909, 8
  br i1 %902, label %908, label %904, !llvm.loop !135

904:                                              ; preds = %901
  %905 = icmp samesign ugt i64 %7, 8
  br i1 %905, label %906, label %1124

906:                                              ; preds = %904
  %907 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %7
  br label %943

908:                                              ; preds = %696, %901
  %909 = phi i64 [ %903, %901 ], [ 8, %696 ]
  %910 = phi i64 [ %912, %901 ], [ 0, %696 ]
  %911 = tail call i64 @llvm.umin.i64(i64 %7, i64 %909)
  %912 = add nuw nsw i64 %910, 8
  %913 = tail call i64 @llvm.umin.i64(i64 %912, i64 range(i64 2, -9223372036854775808) %7)
  %914 = or disjoint i64 %910, 1
  %915 = icmp samesign ult i64 %914, %913
  br i1 %915, label %916, label %901

916:                                              ; preds = %908, %938
  %917 = phi i64 [ %941, %938 ], [ %914, %908 ]
  %918 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %917
  %919 = load <2 x i64>, ptr %918, align 8, !tbaa !20
  %920 = icmp samesign ugt i64 %917, %910
  br i1 %920, label %921, label %938

921:                                              ; preds = %916
  %922 = load double, ptr %918, align 8, !tbaa !20
  br label %923

923:                                              ; preds = %921, %935
  %924 = phi i64 [ %917, %921 ], [ %936, %935 ]
  %925 = getelementptr %struct.Sorted, ptr %680, i64 %924
  %926 = getelementptr i8, ptr %925, i64 -16
  %927 = load double, ptr %926, align 8, !tbaa !136
  %928 = fcmp ogt double %927, %922
  %929 = zext i1 %928 to i32
  %930 = fcmp olt double %927, %922
  %931 = sext i1 %930 to i32
  %932 = add nsw i32 %931, %929
  %933 = mul nsw i32 %932, %10
  %934 = icmp sgt i32 %933, 0
  br i1 %934, label %935, label %938

935:                                              ; preds = %923
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %925, ptr noundef nonnull align 8 dereferenceable(16) %926, i64 16, i1 false), !tbaa.struct !138
  %936 = add nsw i64 %924, -1
  %937 = icmp sgt i64 %936, %910
  br i1 %937, label %923, label %938, !llvm.loop !139

938:                                              ; preds = %935, %923, %916
  %939 = phi i64 [ %917, %916 ], [ %924, %923 ], [ %936, %935 ]
  %940 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %939
  store <2 x i64> %919, ptr %940, align 8, !tbaa !20
  %941 = add nuw nsw i64 %917, 1
  %942 = icmp eq i64 %941, %911
  br i1 %942, label %901, label %916, !llvm.loop !140

943:                                              ; preds = %906, %948
  %944 = phi ptr [ %945, %948 ], [ %680, %906 ]
  %945 = phi ptr [ %944, %948 ], [ %907, %906 ]
  %946 = phi i64 [ %947, %948 ], [ 8, %906 ]
  %947 = shl i64 %946, 1
  br label %950

948:                                              ; preds = %1013
  %949 = icmp samesign ult i64 %947, %7
  br i1 %949, label %943, label %1124, !llvm.loop !141

950:                                              ; preds = %943, %1013
  %951 = phi i64 [ %946, %943 ], [ %1016, %1013 ]
  %952 = phi i64 [ 0, %943 ], [ %1014, %1013 ]
  %953 = tail call i64 @llvm.smin.i64(i64 %7, i64 %951)
  %954 = add i64 %946, %953
  %955 = tail call i64 @llvm.smin.i64(i64 %7, i64 %954)
  %956 = add nsw i64 %952, %946
  %957 = tail call i64 @llvm.smin.i64(i64 %956, i64 range(i64 2, -9223372036854775808) %7)
  %958 = add nsw i64 %957, %946
  %959 = tail call i64 @llvm.smin.i64(i64 %958, i64 range(i64 2, -9223372036854775808) %7)
  %960 = icmp slt i64 %952, %957
  %961 = icmp slt i64 %956, %959
  %962 = select i1 %960, i1 %961, i1 false
  br i1 %962, label %968, label %963

963:                                              ; preds = %968, %950
  %964 = phi i64 [ %952, %950 ], [ %987, %968 ]
  %965 = phi i64 [ %957, %950 ], [ %990, %968 ]
  %966 = phi i64 [ %952, %950 ], [ %972, %968 ]
  %967 = icmp slt i64 %964, %957
  br i1 %967, label %997, label %994

968:                                              ; preds = %950, %968
  %969 = phi i64 [ %972, %968 ], [ %952, %950 ]
  %970 = phi i64 [ %990, %968 ], [ %957, %950 ]
  %971 = phi i64 [ %987, %968 ], [ %952, %950 ]
  %972 = add nsw i64 %969, 1
  %973 = getelementptr inbounds %struct.Sorted, ptr %945, i64 %969
  %974 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %971
  %975 = load double, ptr %974, align 8, !tbaa !136
  %976 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %970
  %977 = load double, ptr %976, align 8, !tbaa !136
  %978 = fcmp ogt double %975, %977
  %979 = zext i1 %978 to i32
  %980 = fcmp olt double %975, %977
  %981 = sext i1 %980 to i32
  %982 = add nsw i32 %981, %979
  %983 = mul nsw i32 %982, %10
  %984 = icmp slt i32 %983, 1
  %985 = select i1 %984, ptr %974, ptr %976
  %986 = zext i1 %984 to i64
  %987 = add nsw i64 %971, %986
  %988 = xor i1 %984, true
  %989 = zext i1 %988 to i64
  %990 = add nsw i64 %970, %989
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %973, ptr noundef nonnull align 8 dereferenceable(16) %985, i64 16, i1 false)
  %991 = icmp slt i64 %987, %957
  %992 = icmp slt i64 %990, %959
  %993 = select i1 %991, i1 %992, i1 false
  br i1 %993, label %968, label %963, !llvm.loop !142

994:                                              ; preds = %997, %963
  %995 = phi i64 [ %966, %963 ], [ %1000, %997 ]
  %996 = icmp slt i64 %965, %959
  br i1 %996, label %1005, label %1013

997:                                              ; preds = %963, %997
  %998 = phi i64 [ %1000, %997 ], [ %966, %963 ]
  %999 = phi i64 [ %1002, %997 ], [ %964, %963 ]
  %1000 = add nsw i64 %998, 1
  %1001 = getelementptr inbounds %struct.Sorted, ptr %945, i64 %998
  %1002 = add nsw i64 %999, 1
  %1003 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %999
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1001, ptr noundef nonnull align 8 dereferenceable(16) %1003, i64 16, i1 false), !tbaa.struct !138
  %1004 = icmp eq i64 %1002, %953
  br i1 %1004, label %994, label %997, !llvm.loop !143

1005:                                             ; preds = %994, %1005
  %1006 = phi i64 [ %1008, %1005 ], [ %995, %994 ]
  %1007 = phi i64 [ %1010, %1005 ], [ %965, %994 ]
  %1008 = add nsw i64 %1006, 1
  %1009 = getelementptr inbounds %struct.Sorted, ptr %945, i64 %1006
  %1010 = add nsw i64 %1007, 1
  %1011 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %1007
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1009, ptr noundef nonnull align 8 dereferenceable(16) %1011, i64 16, i1 false), !tbaa.struct !138
  %1012 = icmp eq i64 %1010, %955
  br i1 %1012, label %1013, label %1005, !llvm.loop !144

1013:                                             ; preds = %1005, %994
  %1014 = add nsw i64 %952, %947
  %1015 = icmp samesign ult i64 %1014, %7
  %1016 = add i64 %951, %947
  br i1 %1015, label %950, label %948, !llvm.loop !145

1017:                                             ; preds = %696
  %1018 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %7
  br label %1024

1019:                                             ; preds = %1049, %1024
  %1020 = icmp samesign ult i64 %1028, %7
  %1021 = add nuw i64 %1025, 8
  br i1 %1020, label %1024, label %1022, !llvm.loop !135

1022:                                             ; preds = %1019
  %1023 = icmp samesign ugt i64 %7, 8
  br i1 %1023, label %1054, label %1124

1024:                                             ; preds = %1017, %1019
  %1025 = phi i64 [ 8, %1017 ], [ %1021, %1019 ]
  %1026 = phi i64 [ 0, %1017 ], [ %1028, %1019 ]
  %1027 = tail call i64 @llvm.umin.i64(i64 %7, i64 %1025)
  %1028 = add nuw nsw i64 %1026, 8
  %1029 = tail call i64 @llvm.umin.i64(i64 %1028, i64 range(i64 2, -9223372036854775808) %7)
  %1030 = or disjoint i64 %1026, 1
  %1031 = icmp samesign ult i64 %1030, %1029
  br i1 %1031, label %1032, label %1019

1032:                                             ; preds = %1024, %1049
  %1033 = phi i64 [ %1052, %1049 ], [ %1030, %1024 ]
  %1034 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %1033
  %1035 = load <2 x i64>, ptr %1034, align 8, !tbaa !20
  %1036 = load i64, ptr %1034, align 8, !tbaa !20
  %1037 = icmp samesign ugt i64 %1033, %1026
  br i1 %1037, label %1038, label %1049

1038:                                             ; preds = %1032, %1046
  %1039 = phi i64 [ %1047, %1046 ], [ %1033, %1032 ]
  %1040 = getelementptr %struct.Sorted, ptr %680, i64 %1039
  %1041 = getelementptr i8, ptr %1040, i64 -16
  %1042 = load i64, ptr %1041, align 8, !tbaa !136
  %1043 = tail call i32 @llvm.scmp.i32.i64(i64 %1042, i64 %1036)
  %1044 = mul nsw i32 %1043, %10
  %1045 = icmp sgt i32 %1044, 0
  br i1 %1045, label %1046, label %1049

1046:                                             ; preds = %1038
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1040, ptr noundef nonnull align 8 dereferenceable(16) %1041, i64 16, i1 false), !tbaa.struct !138
  %1047 = add nsw i64 %1039, -1
  %1048 = icmp sgt i64 %1047, %1026
  br i1 %1048, label %1038, label %1049, !llvm.loop !139

1049:                                             ; preds = %1046, %1038, %1032
  %1050 = phi i64 [ %1033, %1032 ], [ %1039, %1038 ], [ %1047, %1046 ]
  %1051 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %1050
  store <2 x i64> %1035, ptr %1051, align 8, !tbaa !20
  %1052 = add nuw nsw i64 %1033, 1
  %1053 = icmp eq i64 %1052, %1027
  br i1 %1053, label %1019, label %1032, !llvm.loop !140

1054:                                             ; preds = %1022, %1059
  %1055 = phi ptr [ %1056, %1059 ], [ %680, %1022 ]
  %1056 = phi ptr [ %1055, %1059 ], [ %1018, %1022 ]
  %1057 = phi i64 [ %1058, %1059 ], [ 8, %1022 ]
  %1058 = shl i64 %1057, 1
  br label %1061

1059:                                             ; preds = %1120
  %1060 = icmp samesign ult i64 %1058, %7
  br i1 %1060, label %1054, label %1124, !llvm.loop !141

1061:                                             ; preds = %1054, %1120
  %1062 = phi i64 [ %1057, %1054 ], [ %1123, %1120 ]
  %1063 = phi i64 [ 0, %1054 ], [ %1121, %1120 ]
  %1064 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1062)
  %1065 = add i64 %1057, %1064
  %1066 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1065)
  %1067 = add nsw i64 %1063, %1057
  %1068 = tail call i64 @llvm.smin.i64(i64 %1067, i64 range(i64 2, -9223372036854775808) %7)
  %1069 = add nsw i64 %1068, %1057
  %1070 = tail call i64 @llvm.smin.i64(i64 %1069, i64 range(i64 2, -9223372036854775808) %7)
  %1071 = icmp slt i64 %1063, %1068
  %1072 = icmp slt i64 %1067, %1070
  %1073 = select i1 %1071, i1 %1072, i1 false
  br i1 %1073, label %1079, label %1074

1074:                                             ; preds = %1079, %1061
  %1075 = phi i64 [ %1063, %1061 ], [ %1094, %1079 ]
  %1076 = phi i64 [ %1068, %1061 ], [ %1097, %1079 ]
  %1077 = phi i64 [ %1063, %1061 ], [ %1083, %1079 ]
  %1078 = icmp slt i64 %1075, %1068
  br i1 %1078, label %1104, label %1101

1079:                                             ; preds = %1061, %1079
  %1080 = phi i64 [ %1083, %1079 ], [ %1063, %1061 ]
  %1081 = phi i64 [ %1097, %1079 ], [ %1068, %1061 ]
  %1082 = phi i64 [ %1094, %1079 ], [ %1063, %1061 ]
  %1083 = add nsw i64 %1080, 1
  %1084 = getelementptr inbounds %struct.Sorted, ptr %1056, i64 %1080
  %1085 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1082
  %1086 = load i64, ptr %1085, align 8, !tbaa !136
  %1087 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1081
  %1088 = load i64, ptr %1087, align 8, !tbaa !136
  %1089 = tail call i32 @llvm.scmp.i32.i64(i64 %1086, i64 %1088)
  %1090 = mul nsw i32 %1089, %10
  %1091 = icmp slt i32 %1090, 1
  %1092 = select i1 %1091, ptr %1085, ptr %1087
  %1093 = zext i1 %1091 to i64
  %1094 = add nsw i64 %1082, %1093
  %1095 = xor i1 %1091, true
  %1096 = zext i1 %1095 to i64
  %1097 = add nsw i64 %1081, %1096
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1084, ptr noundef nonnull align 8 dereferenceable(16) %1092, i64 16, i1 false)
  %1098 = icmp slt i64 %1094, %1068
  %1099 = icmp slt i64 %1097, %1070
  %1100 = select i1 %1098, i1 %1099, i1 false
  br i1 %1100, label %1079, label %1074, !llvm.loop !142

1101:                                             ; preds = %1104, %1074
  %1102 = phi i64 [ %1077, %1074 ], [ %1107, %1104 ]
  %1103 = icmp slt i64 %1076, %1070
  br i1 %1103, label %1112, label %1120

1104:                                             ; preds = %1074, %1104
  %1105 = phi i64 [ %1107, %1104 ], [ %1077, %1074 ]
  %1106 = phi i64 [ %1109, %1104 ], [ %1075, %1074 ]
  %1107 = add nsw i64 %1105, 1
  %1108 = getelementptr inbounds %struct.Sorted, ptr %1056, i64 %1105
  %1109 = add nsw i64 %1106, 1
  %1110 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1106
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1108, ptr noundef nonnull align 8 dereferenceable(16) %1110, i64 16, i1 false), !tbaa.struct !138
  %1111 = icmp eq i64 %1109, %1064
  br i1 %1111, label %1101, label %1104, !llvm.loop !143

1112:                                             ; preds = %1101, %1112
  %1113 = phi i64 [ %1115, %1112 ], [ %1102, %1101 ]
  %1114 = phi i64 [ %1117, %1112 ], [ %1076, %1101 ]
  %1115 = add nsw i64 %1113, 1
  %1116 = getelementptr inbounds %struct.Sorted, ptr %1056, i64 %1113
  %1117 = add nsw i64 %1114, 1
  %1118 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1114
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1116, ptr noundef nonnull align 8 dereferenceable(16) %1118, i64 16, i1 false), !tbaa.struct !138
  %1119 = icmp eq i64 %1117, %1066
  br i1 %1119, label %1120, label %1112, !llvm.loop !144

1120:                                             ; preds = %1112, %1101
  %1121 = add nsw i64 %1063, %1058
  %1122 = icmp samesign ult i64 %1121, %7
  %1123 = add i64 %1062, %1058
  br i1 %1122, label %1061, label %1059, !llvm.loop !145

1124:                                             ; preds = %948, %808, %1059, %1022, %740, %904
  %1125 = phi ptr [ %1056, %1059 ], [ %805, %808 ], [ %680, %1022 ], [ %680, %740 ], [ %680, %904 ], [ %945, %948 ]
  %1126 = getelementptr inbounds nuw i8, ptr %12, i64 24
  %1127 = tail call i64 @llvm.smax.i64(i64 %7, i64 1)
  br label %1128

1128:                                             ; preds = %1124, %1152
  %1129 = phi i64 [ 0, %1124 ], [ %1153, %1152 ]
  %1130 = getelementptr inbounds nuw %struct.Sorted, ptr %1125, i64 %1129
  %1131 = getelementptr inbounds nuw i8, ptr %1130, i64 8
  %1132 = load i64, ptr %1131, align 8, !tbaa !146
  %1133 = load i64, ptr %1126, align 8, !tbaa !110
  %1134 = icmp ult i64 %1133, 2
  br i1 %1134, label %1135, label %1138

1135:                                             ; preds = %1128
  %1136 = load ptr, ptr %12, align 8, !tbaa !113
  %1137 = getelementptr inbounds nuw i64, ptr %1136, i64 %1129
  store i64 %1132, ptr %1137, align 8, !tbaa !20
  br label %1152

1138:                                             ; preds = %1128
  switch i64 %1133, label %1145 [
    i64 2, label %1139
    i64 3, label %1143
  ]

1139:                                             ; preds = %1138
  %1140 = trunc i64 %1132 to i32
  %1141 = load ptr, ptr %12, align 8, !tbaa !113
  %1142 = getelementptr inbounds nuw i32, ptr %1141, i64 %1129
  store i32 %1140, ptr %1142, align 4, !tbaa !6
  br label %1152

1143:                                             ; preds = %1138
  %1144 = trunc i64 %1132 to i8
  br label %1148

1145:                                             ; preds = %1138
  %1146 = inttoptr i64 %1132 to ptr
  %1147 = load i8, ptr %1146, align 1, !tbaa !19
  br label %1148

1148:                                             ; preds = %1145, %1143
  %1149 = phi i8 [ %1144, %1143 ], [ %1147, %1145 ]
  %1150 = load ptr, ptr %12, align 8, !tbaa !113
  %1151 = getelementptr inbounds nuw i8, ptr %1150, i64 %1129
  store i8 %1149, ptr %1151, align 1, !tbaa !19
  br label %1152

1152:                                             ; preds = %1135, %1139, %1148
  %1153 = add nuw nsw i64 %1129, 1
  %1154 = icmp eq i64 %1153, %1127
  br i1 %1154, label %1155, label %1128, !llvm.loop !147

1155:                                             ; preds = %1152, %674, %677, %573, %296, %458
  %1156 = phi ptr [ %289, %674 ], [ %289, %458 ], [ %289, %296 ], [ %289, %573 ], [ %289, %677 ], [ %680, %1152 ]
  tail call void @free(ptr noundef %1156) #45
  br label %1157

1157:                                             ; preds = %281, %1155, %214, %213, %3
  ret ptr %12
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #27

; Function Attrs: nounwind uwtable
define internal void @rt_heap_push(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #6 {
  tail call fastcc void @add_other(ptr noundef %0, i64 noundef %1, i64 noundef %2)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = add nsw i64 %6, -1
  %8 = icmp sgt i64 %6, 1
  br i1 %8, label %9, label %62

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %11

11:                                               ; preds = %9, %60
  %12 = phi i64 [ %7, %9 ], [ %14, %60 ]
  %13 = add nsw i64 %12, -1
  %14 = lshr i64 %13, 1
  %15 = load i64, ptr %10, align 8, !tbaa !110
  %16 = icmp ult i64 %15, 2
  br i1 %16, label %17, label %21

17:                                               ; preds = %11
  %18 = load ptr, ptr %0, align 8, !tbaa !113
  %19 = getelementptr inbounds nuw i64, ptr %18, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !20
  br label %36

21:                                               ; preds = %11
  %22 = icmp eq i64 %15, 2
  %23 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %22, label %24, label %28

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i32, ptr %23, i64 %14
  %26 = load i32, ptr %25, align 4, !tbaa !6
  %27 = sext i32 %26 to i64
  br label %36

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 %14
  %30 = load i8, ptr %29, align 1, !tbaa !19
  %31 = icmp eq i64 %15, 3
  %32 = zext i8 %30 to i64
  %33 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %32
  %34 = ptrtoint ptr %33 to i64
  %35 = select i1 %31, i64 %32, i64 %34
  br label %36

36:                                               ; preds = %17, %24, %28
  %37 = phi i64 [ %20, %17 ], [ %27, %24 ], [ %35, %28 ]
  %38 = tail call i64 %3(i64 noundef %1, i64 noundef %37) #45
  %39 = icmp sgt i64 %38, -1
  br i1 %39, label %62, label %40

40:                                               ; preds = %36
  %41 = load i64, ptr %10, align 8, !tbaa !110
  %42 = icmp ult i64 %41, 2
  br i1 %42, label %43, label %46

43:                                               ; preds = %40
  %44 = load ptr, ptr %0, align 8, !tbaa !113
  %45 = getelementptr inbounds nuw i64, ptr %44, i64 %12
  store i64 %37, ptr %45, align 8, !tbaa !20
  br label %60

46:                                               ; preds = %40
  switch i64 %41, label %53 [
    i64 2, label %47
    i64 3, label %51
  ]

47:                                               ; preds = %46
  %48 = trunc i64 %37 to i32
  %49 = load ptr, ptr %0, align 8, !tbaa !113
  %50 = getelementptr inbounds nuw i32, ptr %49, i64 %12
  store i32 %48, ptr %50, align 4, !tbaa !6
  br label %60

51:                                               ; preds = %46
  %52 = trunc i64 %37 to i8
  br label %56

53:                                               ; preds = %46
  %54 = inttoptr i64 %37 to ptr
  %55 = load i8, ptr %54, align 1, !tbaa !19
  br label %56

56:                                               ; preds = %53, %51
  %57 = phi i8 [ %52, %51 ], [ %55, %53 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !113
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %12
  store i8 %57, ptr %59, align 1, !tbaa !19
  br label %60

60:                                               ; preds = %56, %47, %43
  %61 = icmp eq i64 %14, 0
  br i1 %61, label %62, label %11, !llvm.loop !148

62:                                               ; preds = %60, %36, %4
  %63 = phi i64 [ %7, %4 ], [ %12, %36 ], [ 0, %60 ]
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %65 = load i64, ptr %64, align 8, !tbaa !110
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %62
  %68 = load ptr, ptr %0, align 8, !tbaa !113
  %69 = getelementptr inbounds i64, ptr %68, i64 %63
  store i64 %1, ptr %69, align 8, !tbaa !20
  br label %84

70:                                               ; preds = %62
  switch i64 %65, label %77 [
    i64 2, label %71
    i64 3, label %75
  ]

71:                                               ; preds = %70
  %72 = trunc i64 %1 to i32
  %73 = load ptr, ptr %0, align 8, !tbaa !113
  %74 = getelementptr inbounds i32, ptr %73, i64 %63
  store i32 %72, ptr %74, align 4, !tbaa !6
  br label %84

75:                                               ; preds = %70
  %76 = trunc i64 %1 to i8
  br label %80

77:                                               ; preds = %70
  %78 = inttoptr i64 %1 to ptr
  %79 = load i8, ptr %78, align 1, !tbaa !19
  br label %80

80:                                               ; preds = %77, %75
  %81 = phi i8 [ %76, %75 ], [ %79, %77 ]
  %82 = load ptr, ptr %0, align 8, !tbaa !113
  %83 = getelementptr inbounds i8, ptr %82, i64 %63
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_heap_pop(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #58
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !110
  %11 = icmp ult i64 %10, 2
  br i1 %11, label %40, label %12

12:                                               ; preds = %8
  %13 = icmp eq i64 %10, 2
  %14 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %13, label %15, label %22

15:                                               ; preds = %12
  %16 = load i32, ptr %14, align 4, !tbaa !6
  %17 = sext i32 %16 to i64
  %18 = add i64 %5, -1
  %19 = getelementptr inbounds i32, ptr %14, i64 %18
  %20 = load i32, ptr %19, align 4, !tbaa !6
  %21 = sext i32 %20 to i64
  br label %36

22:                                               ; preds = %12
  %23 = load i8, ptr %14, align 1, !tbaa !19
  %24 = icmp eq i64 %10, 3
  %25 = zext i8 %23 to i64
  %26 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %25
  %27 = ptrtoint ptr %26 to i64
  %28 = select i1 %24, i64 %25, i64 %27
  %29 = add i64 %5, -1
  %30 = getelementptr inbounds i8, ptr %14, i64 %29
  %31 = load i8, ptr %30, align 1, !tbaa !19
  %32 = zext i8 %31 to i64
  %33 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %32
  %34 = ptrtoint ptr %33 to i64
  %35 = select i1 %24, i64 %32, i64 %34
  br label %36

36:                                               ; preds = %15, %22
  %37 = phi i64 [ %29, %22 ], [ %18, %15 ]
  %38 = phi i64 [ %28, %22 ], [ %17, %15 ]
  %39 = phi i64 [ %35, %22 ], [ %21, %15 ]
  store i64 %37, ptr %4, align 8, !tbaa !115
  br label %48

40:                                               ; preds = %8
  %41 = load ptr, ptr %0, align 8, !tbaa !113
  %42 = load i64, ptr %41, align 8, !tbaa !20
  %43 = add i64 %5, -1
  %44 = getelementptr inbounds i64, ptr %41, i64 %43
  %45 = load i64, ptr %44, align 8, !tbaa !20
  store i64 %43, ptr %4, align 8, !tbaa !115
  %46 = icmp eq i64 %10, 1
  br i1 %46, label %47, label %48

47:                                               ; preds = %40
  store i64 0, ptr %44, align 8, !tbaa !20
  br label %48

48:                                               ; preds = %36, %47, %40
  %49 = phi i64 [ %39, %36 ], [ %45, %47 ], [ %45, %40 ]
  %50 = phi i64 [ %38, %36 ], [ %42, %47 ], [ %42, %40 ]
  %51 = phi i64 [ %37, %36 ], [ %43, %47 ], [ %43, %40 ]
  %52 = icmp eq i64 %51, 0
  br i1 %52, label %206, label %53

53:                                               ; preds = %48
  %54 = icmp sgt i64 %51, 1
  br i1 %54, label %57, label %185

55:                                               ; preds = %130
  %56 = icmp sgt i64 %105, 0
  br i1 %56, label %134, label %185

57:                                               ; preds = %53, %130
  %58 = phi i64 [ %132, %130 ], [ 1, %53 ]
  %59 = phi i64 [ %131, %130 ], [ 0, %53 ]
  %60 = phi i64 [ %105, %130 ], [ 0, %53 ]
  %61 = add nsw i64 %59, 2
  %62 = icmp slt i64 %61, %51
  %63 = load i64, ptr %9, align 8, !tbaa !110
  br i1 %62, label %64, label %103

64:                                               ; preds = %57
  %65 = icmp ult i64 %63, 2
  br i1 %65, label %69, label %66

66:                                               ; preds = %64
  %67 = icmp eq i64 %63, 2
  %68 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %67, label %75, label %82

69:                                               ; preds = %64
  %70 = load ptr, ptr %0, align 8, !tbaa !113
  %71 = getelementptr inbounds i64, ptr %70, i64 %61
  %72 = load i64, ptr %71, align 8, !tbaa !20
  %73 = getelementptr inbounds i64, ptr %70, i64 %58
  %74 = load i64, ptr %73, align 8, !tbaa !20
  br label %96

75:                                               ; preds = %66
  %76 = getelementptr inbounds i32, ptr %68, i64 %61
  %77 = load i32, ptr %76, align 4, !tbaa !6
  %78 = sext i32 %77 to i64
  %79 = getelementptr inbounds i32, ptr %68, i64 %58
  %80 = load i32, ptr %79, align 4, !tbaa !6
  %81 = sext i32 %80 to i64
  br label %96

82:                                               ; preds = %66
  %83 = getelementptr inbounds i8, ptr %68, i64 %61
  %84 = load i8, ptr %83, align 1, !tbaa !19
  %85 = icmp eq i64 %63, 3
  %86 = zext i8 %84 to i64
  %87 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %86
  %88 = ptrtoint ptr %87 to i64
  %89 = select i1 %85, i64 %86, i64 %88
  %90 = getelementptr inbounds i8, ptr %68, i64 %58
  %91 = load i8, ptr %90, align 1, !tbaa !19
  %92 = zext i8 %91 to i64
  %93 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %92
  %94 = ptrtoint ptr %93 to i64
  %95 = select i1 %85, i64 %92, i64 %94
  br label %96

96:                                               ; preds = %82, %75, %69
  %97 = phi i64 [ %72, %69 ], [ %78, %75 ], [ %89, %82 ]
  %98 = phi i64 [ %74, %69 ], [ %81, %75 ], [ %95, %82 ]
  %99 = tail call i64 %1(i64 noundef %97, i64 noundef %98) #45
  %100 = icmp slt i64 %99, 0
  %101 = select i1 %100, i64 %61, i64 %58
  %102 = load i64, ptr %9, align 8, !tbaa !110
  br label %103

103:                                              ; preds = %96, %57
  %104 = phi i64 [ %63, %57 ], [ %102, %96 ]
  %105 = phi i64 [ %58, %57 ], [ %101, %96 ]
  %106 = icmp ult i64 %104, 2
  br i1 %106, label %114, label %107

107:                                              ; preds = %103
  %108 = icmp eq i64 %104, 2
  %109 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %108, label %110, label %119

110:                                              ; preds = %107
  %111 = getelementptr inbounds i32, ptr %109, i64 %105
  %112 = load i32, ptr %111, align 4, !tbaa !6
  %113 = getelementptr inbounds i32, ptr %109, i64 %60
  store i32 %112, ptr %113, align 4, !tbaa !6
  br label %130

114:                                              ; preds = %103
  %115 = load ptr, ptr %0, align 8, !tbaa !113
  %116 = getelementptr inbounds i64, ptr %115, i64 %105
  %117 = load i64, ptr %116, align 8, !tbaa !20
  %118 = getelementptr inbounds i64, ptr %115, i64 %60
  store i64 %117, ptr %118, align 8, !tbaa !20
  br label %130

119:                                              ; preds = %107
  %120 = getelementptr inbounds i8, ptr %109, i64 %105
  %121 = load i8, ptr %120, align 1, !tbaa !19
  %122 = icmp eq i64 %104, 3
  br i1 %122, label %127, label %123

123:                                              ; preds = %119
  %124 = zext i8 %121 to i64
  %125 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %124
  %126 = load i8, ptr %125, align 1, !tbaa !19
  br label %127

127:                                              ; preds = %123, %119
  %128 = phi i8 [ %126, %123 ], [ %121, %119 ]
  %129 = getelementptr inbounds i8, ptr %109, i64 %60
  store i8 %128, ptr %129, align 1, !tbaa !19
  br label %130

130:                                              ; preds = %127, %114, %110
  %131 = shl nsw i64 %105, 1
  %132 = or disjoint i64 %131, 1
  %133 = icmp slt i64 %132, %51
  br i1 %133, label %57, label %55, !llvm.loop !149

134:                                              ; preds = %55, %183
  %135 = phi i64 [ %137, %183 ], [ %105, %55 ]
  %136 = add nsw i64 %135, -1
  %137 = lshr i64 %136, 1
  %138 = load i64, ptr %9, align 8, !tbaa !110
  %139 = icmp ult i64 %138, 2
  br i1 %139, label %140, label %144

140:                                              ; preds = %134
  %141 = load ptr, ptr %0, align 8, !tbaa !113
  %142 = getelementptr inbounds nuw i64, ptr %141, i64 %137
  %143 = load i64, ptr %142, align 8, !tbaa !20
  br label %159

144:                                              ; preds = %134
  %145 = icmp eq i64 %138, 2
  %146 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %145, label %147, label %151

147:                                              ; preds = %144
  %148 = getelementptr inbounds nuw i32, ptr %146, i64 %137
  %149 = load i32, ptr %148, align 4, !tbaa !6
  %150 = sext i32 %149 to i64
  br label %159

151:                                              ; preds = %144
  %152 = getelementptr inbounds nuw i8, ptr %146, i64 %137
  %153 = load i8, ptr %152, align 1, !tbaa !19
  %154 = icmp eq i64 %138, 3
  %155 = zext i8 %153 to i64
  %156 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %155
  %157 = ptrtoint ptr %156 to i64
  %158 = select i1 %154, i64 %155, i64 %157
  br label %159

159:                                              ; preds = %151, %147, %140
  %160 = phi i64 [ %143, %140 ], [ %150, %147 ], [ %158, %151 ]
  %161 = tail call i64 %1(i64 noundef %49, i64 noundef %160) #45
  %162 = icmp sgt i64 %161, -1
  br i1 %162, label %185, label %163

163:                                              ; preds = %159
  %164 = load i64, ptr %9, align 8, !tbaa !110
  %165 = icmp ult i64 %164, 2
  br i1 %165, label %166, label %169

166:                                              ; preds = %163
  %167 = load ptr, ptr %0, align 8, !tbaa !113
  %168 = getelementptr inbounds nuw i64, ptr %167, i64 %135
  store i64 %160, ptr %168, align 8, !tbaa !20
  br label %183

169:                                              ; preds = %163
  switch i64 %164, label %176 [
    i64 2, label %170
    i64 3, label %174
  ]

170:                                              ; preds = %169
  %171 = trunc i64 %160 to i32
  %172 = load ptr, ptr %0, align 8, !tbaa !113
  %173 = getelementptr inbounds nuw i32, ptr %172, i64 %135
  store i32 %171, ptr %173, align 4, !tbaa !6
  br label %183

174:                                              ; preds = %169
  %175 = trunc i64 %160 to i8
  br label %179

176:                                              ; preds = %169
  %177 = inttoptr i64 %160 to ptr
  %178 = load i8, ptr %177, align 1, !tbaa !19
  br label %179

179:                                              ; preds = %176, %174
  %180 = phi i8 [ %175, %174 ], [ %178, %176 ]
  %181 = load ptr, ptr %0, align 8, !tbaa !113
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 %135
  store i8 %180, ptr %182, align 1, !tbaa !19
  br label %183

183:                                              ; preds = %179, %170, %166
  %184 = icmp eq i64 %137, 0
  br i1 %184, label %185, label %134, !llvm.loop !150

185:                                              ; preds = %183, %159, %55, %53
  %186 = phi i64 [ %105, %55 ], [ 0, %53 ], [ %135, %159 ], [ 0, %183 ]
  %187 = load i64, ptr %9, align 8, !tbaa !110
  %188 = icmp ult i64 %187, 2
  br i1 %188, label %189, label %192

189:                                              ; preds = %185
  %190 = load ptr, ptr %0, align 8, !tbaa !113
  %191 = getelementptr inbounds i64, ptr %190, i64 %186
  store i64 %49, ptr %191, align 8, !tbaa !20
  br label %206

192:                                              ; preds = %185
  switch i64 %187, label %199 [
    i64 2, label %193
    i64 3, label %197
  ]

193:                                              ; preds = %192
  %194 = trunc i64 %49 to i32
  %195 = load ptr, ptr %0, align 8, !tbaa !113
  %196 = getelementptr inbounds i32, ptr %195, i64 %186
  store i32 %194, ptr %196, align 4, !tbaa !6
  br label %206

197:                                              ; preds = %192
  %198 = trunc i64 %49 to i8
  br label %202

199:                                              ; preds = %192
  %200 = inttoptr i64 %49 to ptr
  %201 = load i8, ptr %200, align 1, !tbaa !19
  br label %202

202:                                              ; preds = %199, %197
  %203 = phi i8 [ %198, %197 ], [ %201, %199 ]
  %204 = load ptr, ptr %0, align 8, !tbaa !113
  %205 = getelementptr inbounds i8, ptr %204, i64 %186
  store i8 %203, ptr %205, align 1, !tbaa !19
  br label %206

206:                                              ; preds = %202, %193, %189, %48
  ret i64 %50
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp sgt i64 %1, 0
  %6 = icmp ne i64 %4, 0
  %7 = select i1 %5, i1 %6, i1 false
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !110
  %11 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store i64 %10, ptr %12, align 8, !tbaa !110
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store i64 0, ptr %13, align 8, !tbaa !114
  br label %65

14:                                               ; preds = %2
  %15 = sdiv i64 576460752303423487, %4
  %16 = icmp sgt i64 %1, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #58
  unreachable

18:                                               ; preds = %14
  %19 = mul nsw i64 %4, %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = load i64, ptr %20, align 8, !tbaa !110
  %22 = icmp sgt i64 %19, 576460752303423487
  br i1 %22, label %23, label %24

23:                                               ; preds = %18
  tail call fastcc void @out_of_memory() #58
  unreachable

24:                                               ; preds = %18
  %25 = icmp ult i64 %21, 2
  %26 = icmp eq i64 %21, 2
  %27 = select i1 %26, i64 2, i64 0
  %28 = select i1 %25, i64 3, i64 %27
  %29 = shl i64 %19, %28
  %30 = icmp sgt i64 %19, 0
  %31 = icmp ult i64 %29, 65
  %32 = select i1 %30, i1 %31, i1 false
  br i1 %32, label %33, label %38

33:                                               ; preds = %24
  %34 = add nuw nsw i64 %29, 32
  %35 = tail call fastcc ptr @rt_alloc(i64 noundef %34, i1 noundef true)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store i64 %21, ptr %36, align 8, !tbaa !110
  %37 = getelementptr inbounds nuw i8, ptr %35, i64 32
  store ptr %37, ptr %35, align 8, !tbaa !113
  br label %43

38:                                               ; preds = %24
  %39 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 24
  store i64 %21, ptr %40, align 8, !tbaa !110
  %41 = icmp eq i64 %21, 1
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef %41)
  store ptr %42, ptr %39, align 8, !tbaa !113
  br label %43

43:                                               ; preds = %33, %38
  %44 = phi ptr [ %37, %33 ], [ %42, %38 ]
  %45 = phi ptr [ %35, %33 ], [ %39, %38 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %19, ptr %46, align 8, !tbaa !114
  %47 = load i64, ptr %20, align 8, !tbaa !110
  %48 = icmp ult i64 %47, 2
  %49 = icmp eq i64 %47, 2
  %50 = select i1 %49, i64 2, i64 0
  %51 = select i1 %48, i64 3, i64 %50
  %52 = shl i64 %4, %51
  %53 = mul i64 %52, %1
  %54 = load ptr, ptr %0, align 8, !tbaa !113
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr align 1 %54, i64 %52, i1 false)
  %55 = icmp ult i64 %52, %53
  br i1 %55, label %58, label %56

56:                                               ; preds = %58, %43
  %57 = getelementptr inbounds nuw i8, ptr %45, i64 8
  store i64 %19, ptr %57, align 8, !tbaa !115
  br label %65

58:                                               ; preds = %43, %58
  %59 = phi i64 [ %63, %58 ], [ %52, %43 ]
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %59
  %61 = sub nuw i64 %53, %59
  %62 = tail call i64 @llvm.umin.i64(i64 %59, i64 %61)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr align 1 %44, i64 %62, i1 false)
  %63 = shl i64 %59, 1
  %64 = icmp ult i64 %63, %53
  br i1 %64, label %58, label %56, !llvm.loop !151

65:                                               ; preds = %56, %8
  %66 = phi ptr [ %45, %56 ], [ %11, %8 ]
  ret ptr %66
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !115
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !110
  %6 = icmp sgt i64 %3, 576460752303423487
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #58
  unreachable

8:                                                ; preds = %1
  %9 = icmp ult i64 %5, 2
  %10 = icmp eq i64 %5, 2
  %11 = select i1 %10, i64 2, i64 0
  %12 = select i1 %9, i64 3, i64 %11
  %13 = shl i64 %3, %12
  %14 = icmp sgt i64 %3, 0
  %15 = icmp ult i64 %13, 65
  %16 = select i1 %14, i1 %15, i1 false
  br i1 %16, label %17, label %23

17:                                               ; preds = %8
  %18 = add nuw nsw i64 %13, 32
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %18, i1 noundef true)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 24
  store i64 %5, ptr %20, align 8, !tbaa !110
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 32
  store ptr %21, ptr %19, align 8, !tbaa !113
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16
  store i64 %3, ptr %22, align 8, !tbaa !114
  br label %33

23:                                               ; preds = %8
  %24 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %5, ptr %25, align 8, !tbaa !110
  %26 = icmp eq i64 %3, 0
  br i1 %26, label %27, label %29

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %28, align 8, !tbaa !114
  br label %36

29:                                               ; preds = %23
  %30 = icmp eq i64 %5, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef %30)
  store ptr %31, ptr %24, align 8, !tbaa !113
  %32 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %32, align 8, !tbaa !114
  br i1 %14, label %33, label %36

33:                                               ; preds = %17, %29
  %34 = phi ptr [ %19, %17 ], [ %24, %29 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 24
  br label %39

36:                                               ; preds = %85, %27, %29
  %37 = phi ptr [ %24, %27 ], [ %24, %29 ], [ %34, %85 ]
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 %3, ptr %38, align 8, !tbaa !115
  ret ptr %37

39:                                               ; preds = %33, %85
  %40 = phi i64 [ 0, %33 ], [ %86, %85 ]
  %41 = xor i64 %40, -1
  %42 = add nsw i64 %3, %41
  %43 = load i64, ptr %4, align 8, !tbaa !110
  %44 = icmp ult i64 %43, 2
  br i1 %44, label %45, label %49

45:                                               ; preds = %39
  %46 = load ptr, ptr %0, align 8, !tbaa !113
  %47 = getelementptr inbounds i64, ptr %46, i64 %42
  %48 = load i64, ptr %47, align 8, !tbaa !20
  br label %64

49:                                               ; preds = %39
  %50 = icmp eq i64 %43, 2
  %51 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %50, label %52, label %56

52:                                               ; preds = %49
  %53 = getelementptr inbounds i32, ptr %51, i64 %42
  %54 = load i32, ptr %53, align 4, !tbaa !6
  %55 = sext i32 %54 to i64
  br label %64

56:                                               ; preds = %49
  %57 = getelementptr inbounds i8, ptr %51, i64 %42
  %58 = load i8, ptr %57, align 1, !tbaa !19
  %59 = icmp eq i64 %43, 3
  %60 = zext i8 %58 to i64
  %61 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %60
  %62 = ptrtoint ptr %61 to i64
  %63 = select i1 %59, i64 %60, i64 %62
  br label %64

64:                                               ; preds = %45, %52, %56
  %65 = phi i64 [ %48, %45 ], [ %55, %52 ], [ %63, %56 ]
  %66 = load i64, ptr %35, align 8, !tbaa !110
  %67 = icmp ult i64 %66, 2
  br i1 %67, label %68, label %71

68:                                               ; preds = %64
  %69 = load ptr, ptr %34, align 8, !tbaa !113
  %70 = getelementptr inbounds nuw i64, ptr %69, i64 %40
  store i64 %65, ptr %70, align 8, !tbaa !20
  br label %85

71:                                               ; preds = %64
  switch i64 %66, label %78 [
    i64 2, label %72
    i64 3, label %76
  ]

72:                                               ; preds = %71
  %73 = trunc i64 %65 to i32
  %74 = load ptr, ptr %34, align 8, !tbaa !113
  %75 = getelementptr inbounds nuw i32, ptr %74, i64 %40
  store i32 %73, ptr %75, align 4, !tbaa !6
  br label %85

76:                                               ; preds = %71
  %77 = trunc i64 %65 to i8
  br label %81

78:                                               ; preds = %71
  %79 = inttoptr i64 %65 to ptr
  %80 = load i8, ptr %79, align 1, !tbaa !19
  br label %81

81:                                               ; preds = %78, %76
  %82 = phi i8 [ %77, %76 ], [ %80, %78 ]
  %83 = load ptr, ptr %34, align 8, !tbaa !113
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %40
  store i8 %82, ptr %84, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %68, %72, %81
  %86 = add nuw nsw i64 %40, 1
  %87 = icmp eq i64 %86, %3
  br i1 %87, label %36, label %39, !llvm.loop !152
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !110
  %9 = icmp ne i64 %8, 4
  %10 = icmp ne i64 %4, 0
  %11 = select i1 %9, i1 true, i1 %10
  br i1 %11, label %57, label %12

12:                                               ; preds = %2
  %13 = load ptr, ptr %0, align 8, !tbaa !113
  %14 = add i64 %6, 1
  %15 = tail call fastcc ptr @rt_alloc(i64 noundef %14, i1 noundef false)
  %16 = icmp ugt i64 %6, 32
  br i1 %16, label %17, label %18

17:                                               ; preds = %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr readonly align 1 %13, i64 %6, i1 false)
  br label %55

18:                                               ; preds = %12
  %19 = icmp samesign ugt i64 %6, 15
  br i1 %19, label %20, label %25

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %21 = getelementptr inbounds nuw i8, ptr %13, i64 %6
  %22 = getelementptr inbounds i8, ptr %21, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %22, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %15, ptr noundef nonnull readonly align 1 dereferenceable(16) %13, i64 16, i1 false)
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 %6
  %24 = getelementptr inbounds i8, ptr %23, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %24, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %55

25:                                               ; preds = %18
  %26 = icmp samesign ugt i64 %6, 7
  br i1 %26, label %27, label %34

27:                                               ; preds = %25
  %28 = load i64, ptr %13, align 1
  %29 = getelementptr inbounds nuw i8, ptr %13, i64 %6
  %30 = getelementptr inbounds i8, ptr %29, i64 -8
  %31 = load i64, ptr %30, align 1
  store i64 %28, ptr %15, align 1
  %32 = getelementptr inbounds nuw i8, ptr %15, i64 %6
  %33 = getelementptr inbounds i8, ptr %32, i64 -8
  store i64 %31, ptr %33, align 1
  br label %55

34:                                               ; preds = %25
  %35 = icmp samesign ugt i64 %6, 3
  br i1 %35, label %36, label %43

36:                                               ; preds = %34
  %37 = load i32, ptr %13, align 1
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %6
  %39 = getelementptr inbounds i8, ptr %38, i64 -4
  %40 = load i32, ptr %39, align 1
  store i32 %37, ptr %15, align 1
  %41 = getelementptr inbounds nuw i8, ptr %15, i64 %6
  %42 = getelementptr inbounds i8, ptr %41, i64 -4
  store i32 %40, ptr %42, align 1
  br label %55

43:                                               ; preds = %34
  %44 = icmp eq i64 %6, 0
  br i1 %44, label %55, label %45

45:                                               ; preds = %43
  %46 = lshr i64 %6, 1
  %47 = getelementptr inbounds nuw i8, ptr %13, i64 %46
  %48 = load i8, ptr %47, align 1, !tbaa !19
  %49 = add nsw i64 %6, -1
  %50 = getelementptr inbounds nuw i8, ptr %13, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = load i8, ptr %13, align 1, !tbaa !19
  store i8 %52, ptr %15, align 1, !tbaa !19
  %53 = getelementptr inbounds nuw i8, ptr %15, i64 %46
  store i8 %48, ptr %53, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %15, i64 %49
  store i8 %51, ptr %54, align 1, !tbaa !19
  br label %55

55:                                               ; preds = %17, %20, %27, %36, %43, %45
  %56 = getelementptr inbounds nuw i8, ptr %15, i64 %6
  store i8 0, ptr %56, align 1, !tbaa !19
  br label %395

57:                                               ; preds = %2
  %58 = icmp eq i64 %6, 1
  br i1 %58, label %59, label %80

59:                                               ; preds = %57
  %60 = icmp ult i64 %8, 2
  br i1 %60, label %61, label %64

61:                                               ; preds = %59
  %62 = load ptr, ptr %0, align 8, !tbaa !113
  %63 = load i64, ptr %62, align 8, !tbaa !20
  br label %77

64:                                               ; preds = %59
  %65 = icmp eq i64 %8, 2
  %66 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %65, label %67, label %70

67:                                               ; preds = %64
  %68 = load i32, ptr %66, align 4, !tbaa !6
  %69 = sext i32 %68 to i64
  br label %77

70:                                               ; preds = %64
  %71 = load i8, ptr %66, align 1, !tbaa !19
  %72 = icmp eq i64 %8, 3
  %73 = zext i8 %71 to i64
  %74 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %73
  %75 = ptrtoint ptr %74 to i64
  %76 = select i1 %72, i64 %73, i64 %75
  br label %77

77:                                               ; preds = %61, %67, %70
  %78 = phi i64 [ %63, %61 ], [ %69, %67 ], [ %76, %70 ]
  %79 = inttoptr i64 %78 to ptr
  br label %395

80:                                               ; preds = %57
  %81 = icmp sgt i64 %6, 0
  br i1 %81, label %84, label %82

82:                                               ; preds = %80
  %83 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef false)
  br label %202

84:                                               ; preds = %80
  %85 = add nsw i64 %6, -1
  %86 = mul i64 %85, %4
  %87 = add i64 %86, 1
  %88 = icmp ult i64 %8, 2
  %89 = icmp eq i64 %8, 2
  %90 = icmp eq i64 %8, 3
  %91 = load ptr, ptr %0, align 8, !tbaa !113
  br label %110

92:                                               ; preds = %197
  %93 = tail call fastcc ptr @rt_alloc(i64 noundef %199, i1 noundef false)
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %205

110:                                              ; preds = %84, %197
  %111 = phi i64 [ 0, %84 ], [ %200, %197 ]
  %112 = phi i64 [ %87, %84 ], [ %199, %197 ]
  br i1 %88, label %113, label %116

113:                                              ; preds = %110
  %114 = getelementptr inbounds nuw i64, ptr %91, i64 %111
  %115 = load i64, ptr %114, align 8, !tbaa !20
  br label %128

116:                                              ; preds = %110
  br i1 %89, label %117, label %121

117:                                              ; preds = %116
  %118 = getelementptr inbounds nuw i32, ptr %91, i64 %111
  %119 = load i32, ptr %118, align 4, !tbaa !6
  %120 = sext i32 %119 to i64
  br label %128

121:                                              ; preds = %116
  %122 = getelementptr inbounds nuw i8, ptr %91, i64 %111
  %123 = load i8, ptr %122, align 1, !tbaa !19
  %124 = zext i8 %123 to i64
  %125 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %124
  %126 = ptrtoint ptr %125 to i64
  %127 = select i1 %90, i64 %124, i64 %126
  br label %128

128:                                              ; preds = %113, %117, %121
  %129 = phi i64 [ %115, %113 ], [ %120, %117 ], [ %127, %121 ]
  %130 = inttoptr i64 %129 to ptr
  %131 = load i8, ptr %130, align 1, !tbaa !19
  %132 = icmp eq i8 %131, 0
  br i1 %132, label %197, label %133

133:                                              ; preds = %128
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %135 = load i8, ptr %134, align 1, !tbaa !19
  %136 = icmp eq i8 %135, 0
  br i1 %136, label %197, label %137

137:                                              ; preds = %133
  %138 = getelementptr inbounds nuw i8, ptr %130, i64 2
  %139 = load i8, ptr %138, align 1, !tbaa !19
  %140 = icmp eq i8 %139, 0
  br i1 %140, label %197, label %141

141:                                              ; preds = %137
  %142 = getelementptr inbounds nuw i8, ptr %130, i64 3
  %143 = load i8, ptr %142, align 1, !tbaa !19
  %144 = icmp eq i8 %143, 0
  br i1 %144, label %197, label %145

145:                                              ; preds = %141
  %146 = getelementptr inbounds nuw i8, ptr %130, i64 4
  %147 = load i8, ptr %146, align 1, !tbaa !19
  %148 = icmp eq i8 %147, 0
  br i1 %148, label %197, label %149

149:                                              ; preds = %145
  %150 = getelementptr inbounds nuw i8, ptr %130, i64 5
  %151 = load i8, ptr %150, align 1, !tbaa !19
  %152 = icmp eq i8 %151, 0
  br i1 %152, label %197, label %153

153:                                              ; preds = %149
  %154 = getelementptr inbounds nuw i8, ptr %130, i64 6
  %155 = load i8, ptr %154, align 1, !tbaa !19
  %156 = icmp eq i8 %155, 0
  br i1 %156, label %197, label %157

157:                                              ; preds = %153
  %158 = getelementptr inbounds nuw i8, ptr %130, i64 7
  %159 = load i8, ptr %158, align 1, !tbaa !19
  %160 = icmp eq i8 %159, 0
  br i1 %160, label %197, label %161

161:                                              ; preds = %157
  %162 = getelementptr inbounds nuw i8, ptr %130, i64 8
  %163 = load i8, ptr %162, align 1, !tbaa !19
  %164 = icmp eq i8 %163, 0
  br i1 %164, label %197, label %165

165:                                              ; preds = %161
  %166 = getelementptr inbounds nuw i8, ptr %130, i64 9
  %167 = load i8, ptr %166, align 1, !tbaa !19
  %168 = icmp eq i8 %167, 0
  br i1 %168, label %197, label %169

169:                                              ; preds = %165
  %170 = getelementptr inbounds nuw i8, ptr %130, i64 10
  %171 = load i8, ptr %170, align 1, !tbaa !19
  %172 = icmp eq i8 %171, 0
  br i1 %172, label %197, label %173

173:                                              ; preds = %169
  %174 = getelementptr inbounds nuw i8, ptr %130, i64 11
  %175 = load i8, ptr %174, align 1, !tbaa !19
  %176 = icmp eq i8 %175, 0
  br i1 %176, label %197, label %177

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i8, ptr %130, i64 12
  %179 = load i8, ptr %178, align 1, !tbaa !19
  %180 = icmp eq i8 %179, 0
  br i1 %180, label %197, label %181

181:                                              ; preds = %177
  %182 = getelementptr inbounds nuw i8, ptr %130, i64 13
  %183 = load i8, ptr %182, align 1, !tbaa !19
  %184 = icmp eq i8 %183, 0
  br i1 %184, label %197, label %185

185:                                              ; preds = %181
  %186 = getelementptr inbounds nuw i8, ptr %130, i64 14
  %187 = load i8, ptr %186, align 1, !tbaa !19
  %188 = icmp eq i8 %187, 0
  br i1 %188, label %197, label %189

189:                                              ; preds = %185
  %190 = getelementptr inbounds nuw i8, ptr %130, i64 15
  %191 = load i8, ptr %190, align 1, !tbaa !19
  %192 = icmp eq i8 %191, 0
  br i1 %192, label %197, label %193

193:                                              ; preds = %189
  %194 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %195 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %194) #62
  %196 = add i64 %195, 16
  br label %197

197:                                              ; preds = %128, %133, %137, %141, %145, %149, %153, %157, %161, %165, %169, %173, %177, %181, %185, %189, %193
  %198 = phi i64 [ %196, %193 ], [ 0, %128 ], [ 1, %133 ], [ 2, %137 ], [ 3, %141 ], [ 4, %145 ], [ 5, %149 ], [ 6, %153 ], [ 7, %157 ], [ 8, %161 ], [ 9, %165 ], [ 10, %169 ], [ 11, %173 ], [ 12, %177 ], [ 13, %181 ], [ 14, %185 ], [ 15, %189 ]
  %199 = add i64 %198, %112
  %200 = add nuw nsw i64 %111, 1
  %201 = icmp eq i64 %200, %6
  br i1 %201, label %92, label %110, !llvm.loop !153

202:                                              ; preds = %391, %82
  %203 = phi ptr [ %83, %82 ], [ %93, %391 ]
  %204 = phi ptr [ %83, %82 ], [ %392, %391 ]
  store i8 0, ptr %204, align 1, !tbaa !19
  br label %395

205:                                              ; preds = %92, %391
  %206 = phi i64 [ 0, %92 ], [ %393, %391 ]
  %207 = phi ptr [ %93, %92 ], [ %392, %391 ]
  %208 = icmp ne i64 %206, 0
  %209 = select i1 %208, i1 %10, i1 false
  br i1 %209, label %210, label %280

210:                                              ; preds = %205
  %211 = load i8, ptr %1, align 1, !tbaa !19
  %212 = icmp eq i8 %211, 0
  br i1 %212, label %277, label %213

213:                                              ; preds = %210
  store i8 %211, ptr %207, align 1, !tbaa !19
  %214 = load i8, ptr %94, align 1, !tbaa !19
  %215 = icmp eq i8 %214, 0
  br i1 %215, label %277, label %216

216:                                              ; preds = %213
  %217 = getelementptr inbounds nuw i8, ptr %207, i64 1
  store i8 %214, ptr %217, align 1, !tbaa !19
  %218 = load i8, ptr %95, align 1, !tbaa !19
  %219 = icmp eq i8 %218, 0
  br i1 %219, label %277, label %220

220:                                              ; preds = %216
  %221 = getelementptr inbounds nuw i8, ptr %207, i64 2
  store i8 %218, ptr %221, align 1, !tbaa !19
  %222 = load i8, ptr %96, align 1, !tbaa !19
  %223 = icmp eq i8 %222, 0
  br i1 %223, label %277, label %224

224:                                              ; preds = %220
  %225 = getelementptr inbounds nuw i8, ptr %207, i64 3
  store i8 %222, ptr %225, align 1, !tbaa !19
  %226 = load i8, ptr %97, align 1, !tbaa !19
  %227 = icmp eq i8 %226, 0
  br i1 %227, label %277, label %228

228:                                              ; preds = %224
  %229 = getelementptr inbounds nuw i8, ptr %207, i64 4
  store i8 %226, ptr %229, align 1, !tbaa !19
  %230 = load i8, ptr %98, align 1, !tbaa !19
  %231 = icmp eq i8 %230, 0
  br i1 %231, label %277, label %232

232:                                              ; preds = %228
  %233 = getelementptr inbounds nuw i8, ptr %207, i64 5
  store i8 %230, ptr %233, align 1, !tbaa !19
  %234 = load i8, ptr %99, align 1, !tbaa !19
  %235 = icmp eq i8 %234, 0
  br i1 %235, label %277, label %236

236:                                              ; preds = %232
  %237 = getelementptr inbounds nuw i8, ptr %207, i64 6
  store i8 %234, ptr %237, align 1, !tbaa !19
  %238 = load i8, ptr %100, align 1, !tbaa !19
  %239 = icmp eq i8 %238, 0
  br i1 %239, label %277, label %240

240:                                              ; preds = %236
  %241 = getelementptr inbounds nuw i8, ptr %207, i64 7
  store i8 %238, ptr %241, align 1, !tbaa !19
  %242 = load i8, ptr %101, align 1, !tbaa !19
  %243 = icmp eq i8 %242, 0
  br i1 %243, label %277, label %244

244:                                              ; preds = %240
  %245 = getelementptr inbounds nuw i8, ptr %207, i64 8
  store i8 %242, ptr %245, align 1, !tbaa !19
  %246 = load i8, ptr %102, align 1, !tbaa !19
  %247 = icmp eq i8 %246, 0
  br i1 %247, label %277, label %248

248:                                              ; preds = %244
  %249 = getelementptr inbounds nuw i8, ptr %207, i64 9
  store i8 %246, ptr %249, align 1, !tbaa !19
  %250 = load i8, ptr %103, align 1, !tbaa !19
  %251 = icmp eq i8 %250, 0
  br i1 %251, label %277, label %252

252:                                              ; preds = %248
  %253 = getelementptr inbounds nuw i8, ptr %207, i64 10
  store i8 %250, ptr %253, align 1, !tbaa !19
  %254 = load i8, ptr %104, align 1, !tbaa !19
  %255 = icmp eq i8 %254, 0
  br i1 %255, label %277, label %256

256:                                              ; preds = %252
  %257 = getelementptr inbounds nuw i8, ptr %207, i64 11
  store i8 %254, ptr %257, align 1, !tbaa !19
  %258 = load i8, ptr %105, align 1, !tbaa !19
  %259 = icmp eq i8 %258, 0
  br i1 %259, label %277, label %260

260:                                              ; preds = %256
  %261 = getelementptr inbounds nuw i8, ptr %207, i64 12
  store i8 %258, ptr %261, align 1, !tbaa !19
  %262 = load i8, ptr %106, align 1, !tbaa !19
  %263 = icmp eq i8 %262, 0
  br i1 %263, label %277, label %264

264:                                              ; preds = %260
  %265 = getelementptr inbounds nuw i8, ptr %207, i64 13
  store i8 %262, ptr %265, align 1, !tbaa !19
  %266 = load i8, ptr %107, align 1, !tbaa !19
  %267 = icmp eq i8 %266, 0
  br i1 %267, label %277, label %268

268:                                              ; preds = %264
  %269 = getelementptr inbounds nuw i8, ptr %207, i64 14
  store i8 %266, ptr %269, align 1, !tbaa !19
  %270 = load i8, ptr %108, align 1, !tbaa !19
  %271 = icmp eq i8 %270, 0
  br i1 %271, label %277, label %272

272:                                              ; preds = %268
  %273 = getelementptr inbounds nuw i8, ptr %207, i64 15
  store i8 %270, ptr %273, align 1, !tbaa !19
  %274 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %109) #62
  %275 = getelementptr inbounds nuw i8, ptr %207, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %275, ptr nonnull readonly align 1 %109, i64 %274, i1 false)
  %276 = getelementptr inbounds nuw i8, ptr %275, i64 %274
  br label %280

277:                                              ; preds = %268, %264, %260, %256, %252, %248, %244, %240, %236, %232, %228, %224, %220, %216, %213, %210
  %278 = phi i64 [ 0, %210 ], [ 1, %213 ], [ 2, %216 ], [ 3, %220 ], [ 4, %224 ], [ 5, %228 ], [ 6, %232 ], [ 7, %236 ], [ 8, %240 ], [ 9, %244 ], [ 10, %248 ], [ 11, %252 ], [ 12, %256 ], [ 13, %260 ], [ 14, %264 ], [ 15, %268 ]
  %279 = getelementptr inbounds nuw i8, ptr %207, i64 %278
  br label %280

280:                                              ; preds = %277, %272, %205
  %281 = phi ptr [ %207, %205 ], [ %276, %272 ], [ %279, %277 ]
  %282 = load i64, ptr %7, align 8, !tbaa !110
  %283 = icmp ult i64 %282, 2
  br i1 %283, label %284, label %288

284:                                              ; preds = %280
  %285 = load ptr, ptr %0, align 8, !tbaa !113
  %286 = getelementptr inbounds nuw i64, ptr %285, i64 %206
  %287 = load i64, ptr %286, align 8, !tbaa !20
  br label %303

288:                                              ; preds = %280
  %289 = icmp eq i64 %282, 2
  %290 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %289, label %291, label %295

291:                                              ; preds = %288
  %292 = getelementptr inbounds nuw i32, ptr %290, i64 %206
  %293 = load i32, ptr %292, align 4, !tbaa !6
  %294 = sext i32 %293 to i64
  br label %303

295:                                              ; preds = %288
  %296 = getelementptr inbounds nuw i8, ptr %290, i64 %206
  %297 = load i8, ptr %296, align 1, !tbaa !19
  %298 = icmp eq i64 %282, 3
  %299 = zext i8 %297 to i64
  %300 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %299
  %301 = ptrtoint ptr %300 to i64
  %302 = select i1 %298, i64 %299, i64 %301
  br label %303

303:                                              ; preds = %284, %291, %295
  %304 = phi i64 [ %287, %284 ], [ %294, %291 ], [ %302, %295 ]
  %305 = inttoptr i64 %304 to ptr
  %306 = load i8, ptr %305, align 1, !tbaa !19
  %307 = icmp eq i8 %306, 0
  br i1 %307, label %388, label %308

308:                                              ; preds = %303
  store i8 %306, ptr %281, align 1, !tbaa !19
  %309 = getelementptr inbounds nuw i8, ptr %305, i64 1
  %310 = load i8, ptr %309, align 1, !tbaa !19
  %311 = icmp eq i8 %310, 0
  br i1 %311, label %388, label %312

312:                                              ; preds = %308
  %313 = getelementptr inbounds nuw i8, ptr %281, i64 1
  store i8 %310, ptr %313, align 1, !tbaa !19
  %314 = getelementptr inbounds nuw i8, ptr %305, i64 2
  %315 = load i8, ptr %314, align 1, !tbaa !19
  %316 = icmp eq i8 %315, 0
  br i1 %316, label %388, label %317

317:                                              ; preds = %312
  %318 = getelementptr inbounds nuw i8, ptr %281, i64 2
  store i8 %315, ptr %318, align 1, !tbaa !19
  %319 = getelementptr inbounds nuw i8, ptr %305, i64 3
  %320 = load i8, ptr %319, align 1, !tbaa !19
  %321 = icmp eq i8 %320, 0
  br i1 %321, label %388, label %322

322:                                              ; preds = %317
  %323 = getelementptr inbounds nuw i8, ptr %281, i64 3
  store i8 %320, ptr %323, align 1, !tbaa !19
  %324 = getelementptr inbounds nuw i8, ptr %305, i64 4
  %325 = load i8, ptr %324, align 1, !tbaa !19
  %326 = icmp eq i8 %325, 0
  br i1 %326, label %388, label %327

327:                                              ; preds = %322
  %328 = getelementptr inbounds nuw i8, ptr %281, i64 4
  store i8 %325, ptr %328, align 1, !tbaa !19
  %329 = getelementptr inbounds nuw i8, ptr %305, i64 5
  %330 = load i8, ptr %329, align 1, !tbaa !19
  %331 = icmp eq i8 %330, 0
  br i1 %331, label %388, label %332

332:                                              ; preds = %327
  %333 = getelementptr inbounds nuw i8, ptr %281, i64 5
  store i8 %330, ptr %333, align 1, !tbaa !19
  %334 = getelementptr inbounds nuw i8, ptr %305, i64 6
  %335 = load i8, ptr %334, align 1, !tbaa !19
  %336 = icmp eq i8 %335, 0
  br i1 %336, label %388, label %337

337:                                              ; preds = %332
  %338 = getelementptr inbounds nuw i8, ptr %281, i64 6
  store i8 %335, ptr %338, align 1, !tbaa !19
  %339 = getelementptr inbounds nuw i8, ptr %305, i64 7
  %340 = load i8, ptr %339, align 1, !tbaa !19
  %341 = icmp eq i8 %340, 0
  br i1 %341, label %388, label %342

342:                                              ; preds = %337
  %343 = getelementptr inbounds nuw i8, ptr %281, i64 7
  store i8 %340, ptr %343, align 1, !tbaa !19
  %344 = getelementptr inbounds nuw i8, ptr %305, i64 8
  %345 = load i8, ptr %344, align 1, !tbaa !19
  %346 = icmp eq i8 %345, 0
  br i1 %346, label %388, label %347

347:                                              ; preds = %342
  %348 = getelementptr inbounds nuw i8, ptr %281, i64 8
  store i8 %345, ptr %348, align 1, !tbaa !19
  %349 = getelementptr inbounds nuw i8, ptr %305, i64 9
  %350 = load i8, ptr %349, align 1, !tbaa !19
  %351 = icmp eq i8 %350, 0
  br i1 %351, label %388, label %352

352:                                              ; preds = %347
  %353 = getelementptr inbounds nuw i8, ptr %281, i64 9
  store i8 %350, ptr %353, align 1, !tbaa !19
  %354 = getelementptr inbounds nuw i8, ptr %305, i64 10
  %355 = load i8, ptr %354, align 1, !tbaa !19
  %356 = icmp eq i8 %355, 0
  br i1 %356, label %388, label %357

357:                                              ; preds = %352
  %358 = getelementptr inbounds nuw i8, ptr %281, i64 10
  store i8 %355, ptr %358, align 1, !tbaa !19
  %359 = getelementptr inbounds nuw i8, ptr %305, i64 11
  %360 = load i8, ptr %359, align 1, !tbaa !19
  %361 = icmp eq i8 %360, 0
  br i1 %361, label %388, label %362

362:                                              ; preds = %357
  %363 = getelementptr inbounds nuw i8, ptr %281, i64 11
  store i8 %360, ptr %363, align 1, !tbaa !19
  %364 = getelementptr inbounds nuw i8, ptr %305, i64 12
  %365 = load i8, ptr %364, align 1, !tbaa !19
  %366 = icmp eq i8 %365, 0
  br i1 %366, label %388, label %367

367:                                              ; preds = %362
  %368 = getelementptr inbounds nuw i8, ptr %281, i64 12
  store i8 %365, ptr %368, align 1, !tbaa !19
  %369 = getelementptr inbounds nuw i8, ptr %305, i64 13
  %370 = load i8, ptr %369, align 1, !tbaa !19
  %371 = icmp eq i8 %370, 0
  br i1 %371, label %388, label %372

372:                                              ; preds = %367
  %373 = getelementptr inbounds nuw i8, ptr %281, i64 13
  store i8 %370, ptr %373, align 1, !tbaa !19
  %374 = getelementptr inbounds nuw i8, ptr %305, i64 14
  %375 = load i8, ptr %374, align 1, !tbaa !19
  %376 = icmp eq i8 %375, 0
  br i1 %376, label %388, label %377

377:                                              ; preds = %372
  %378 = getelementptr inbounds nuw i8, ptr %281, i64 14
  store i8 %375, ptr %378, align 1, !tbaa !19
  %379 = getelementptr inbounds nuw i8, ptr %305, i64 15
  %380 = load i8, ptr %379, align 1, !tbaa !19
  %381 = icmp eq i8 %380, 0
  br i1 %381, label %388, label %382

382:                                              ; preds = %377
  %383 = getelementptr inbounds nuw i8, ptr %281, i64 15
  store i8 %380, ptr %383, align 1, !tbaa !19
  %384 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %385 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %384) #62
  %386 = getelementptr inbounds nuw i8, ptr %281, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %386, ptr nonnull readonly align 1 %384, i64 %385, i1 false)
  %387 = getelementptr inbounds nuw i8, ptr %386, i64 %385
  br label %391

388:                                              ; preds = %377, %372, %367, %362, %357, %352, %347, %342, %337, %332, %327, %322, %317, %312, %308, %303
  %389 = phi i64 [ 0, %303 ], [ 1, %308 ], [ 2, %312 ], [ 3, %317 ], [ 4, %322 ], [ 5, %327 ], [ 6, %332 ], [ 7, %337 ], [ 8, %342 ], [ 9, %347 ], [ 10, %352 ], [ 11, %357 ], [ 12, %362 ], [ 13, %367 ], [ 14, %372 ], [ 15, %377 ]
  %390 = getelementptr inbounds nuw i8, ptr %281, i64 %389
  br label %391

391:                                              ; preds = %382, %388
  %392 = phi ptr [ %387, %382 ], [ %390, %388 ]
  %393 = add nuw nsw i64 %206, 1
  %394 = icmp eq i64 %393, %6
  br i1 %394, label %202, label %205, !llvm.loop !154

395:                                              ; preds = %202, %77, %55
  %396 = phi ptr [ %79, %77 ], [ %203, %202 ], [ %15, %55 ]
  ret ptr %396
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
  %7 = load i64, ptr %6, align 8, !tbaa !115
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %18, label %9

9:                                                ; preds = %5
  %10 = icmp sgt i64 %7, 1
  br i1 %10, label %11, label %19

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !110
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !113
  br label %45

18:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.18, i32 noundef %4) #58
  unreachable

19:                                               ; preds = %115, %9
  %20 = phi i64 [ 0, %9 ], [ %120, %115 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load i64, ptr %21, align 8, !tbaa !110
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %28

24:                                               ; preds = %19
  %25 = load ptr, ptr %0, align 8, !tbaa !113
  %26 = getelementptr inbounds nuw i64, ptr %25, i64 %20
  %27 = load i64, ptr %26, align 8, !tbaa !20
  br label %43

28:                                               ; preds = %19
  %29 = icmp eq i64 %22, 2
  %30 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %29, label %31, label %35

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw i32, ptr %30, i64 %20
  %33 = load i32, ptr %32, align 4, !tbaa !6
  %34 = sext i32 %33 to i64
  br label %43

35:                                               ; preds = %28
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 %20
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i64 %22, 3
  %39 = zext i8 %37 to i64
  %40 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %39
  %41 = ptrtoint ptr %40 to i64
  %42 = select i1 %38, i64 %39, i64 %41
  br label %43

43:                                               ; preds = %24, %31, %35
  %44 = phi i64 [ %27, %24 ], [ %34, %31 ], [ %42, %35 ]
  ret i64 %44

45:                                               ; preds = %11, %115
  %46 = phi i64 [ 1, %11 ], [ %121, %115 ]
  %47 = phi i64 [ 0, %11 ], [ %120, %115 ]
  br i1 %14, label %49, label %48

48:                                               ; preds = %45
  br i1 %15, label %54, label %61

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i64, ptr %17, i64 %46
  %51 = load i64, ptr %50, align 8, !tbaa !20
  %52 = getelementptr inbounds nuw i64, ptr %17, i64 %47
  %53 = load i64, ptr %52, align 8, !tbaa !20
  br label %74

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i32, ptr %17, i64 %46
  %56 = load i32, ptr %55, align 4, !tbaa !6
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds nuw i32, ptr %17, i64 %47
  %59 = load i32, ptr %58, align 4, !tbaa !6
  %60 = sext i32 %59 to i64
  br label %74

61:                                               ; preds = %48
  %62 = getelementptr inbounds nuw i8, ptr %17, i64 %46
  %63 = load i8, ptr %62, align 1, !tbaa !19
  %64 = zext i8 %63 to i64
  %65 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %64
  %66 = ptrtoint ptr %65 to i64
  %67 = select i1 %16, i64 %64, i64 %66
  %68 = getelementptr inbounds nuw i8, ptr %17, i64 %47
  %69 = load i8, ptr %68, align 1, !tbaa !19
  %70 = zext i8 %69 to i64
  %71 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %70
  %72 = ptrtoint ptr %71 to i64
  %73 = select i1 %16, i64 %70, i64 %72
  br label %74

74:                                               ; preds = %49, %54, %61
  %75 = phi i64 [ %51, %49 ], [ %57, %54 ], [ %67, %61 ]
  %76 = phi i64 [ %53, %49 ], [ %60, %54 ], [ %73, %61 ]
  switch i64 %2, label %113 [
    i64 2, label %77
    i64 1, label %105
  ]

77:                                               ; preds = %74
  %78 = inttoptr i64 %75 to ptr
  %79 = inttoptr i64 %76 to ptr
  %80 = icmp eq i64 %75, %76
  br i1 %80, label %115, label %81

81:                                               ; preds = %77
  %82 = load i8, ptr %78, align 1, !tbaa !19
  %83 = zext i8 %82 to i32
  %84 = load i8, ptr %79, align 1, !tbaa !19
  %85 = zext i8 %84 to i32
  %86 = sub nsw i32 %83, %85
  %87 = icmp ne i32 %86, 0
  %88 = icmp eq i8 %84, 0
  %89 = or i1 %88, %87
  br i1 %89, label %115, label %90

90:                                               ; preds = %81
  %91 = getelementptr inbounds nuw i8, ptr %78, i64 1
  %92 = load i8, ptr %91, align 1, !tbaa !19
  %93 = zext i8 %92 to i32
  %94 = getelementptr inbounds nuw i8, ptr %79, i64 1
  %95 = load i8, ptr %94, align 1, !tbaa !19
  %96 = zext i8 %95 to i32
  %97 = sub nsw i32 %93, %96
  %98 = icmp ne i32 %97, 0
  %99 = icmp eq i8 %95, 0
  %100 = or i1 %99, %98
  br i1 %100, label %115, label %101

101:                                              ; preds = %90
  %102 = getelementptr inbounds nuw i8, ptr %78, i64 2
  %103 = getelementptr inbounds nuw i8, ptr %79, i64 2
  %104 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %102, ptr noundef nonnull readonly %103)
  br label %115

105:                                              ; preds = %74
  %106 = bitcast i64 %75 to double
  %107 = bitcast i64 %76 to double
  %108 = fcmp ogt double %106, %107
  %109 = zext i1 %108 to i32
  %110 = fcmp olt double %106, %107
  %111 = sext i1 %110 to i32
  %112 = add nsw i32 %111, %109
  br label %115

113:                                              ; preds = %74
  %114 = tail call i32 @llvm.scmp.i32.i64(i64 %75, i64 %76)
  br label %115

115:                                              ; preds = %77, %81, %90, %101, %105, %113
  %116 = phi i32 [ %114, %113 ], [ %112, %105 ], [ 0, %77 ], [ %86, %81 ], [ %104, %101 ], [ %97, %90 ]
  %117 = sext i32 %116 to i64
  %118 = mul nsw i64 %3, %117
  %119 = icmp sgt i64 %118, 0
  %120 = select i1 %119, i64 %46, i64 %47
  %121 = add nuw nsw i64 %46, 1
  %122 = icmp eq i64 %121, %7
  br i1 %122, label %19, label %45, !llvm.loop !155
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.19, i32 noundef %2) #58
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #28 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !115
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %12

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load i64, ptr %6, align 8, !tbaa !110
  %8 = icmp ult i64 %7, 2
  %9 = icmp eq i64 %7, 2
  %10 = icmp eq i64 %7, 3
  %11 = load ptr, ptr %0, align 8, !tbaa !113
  br label %14

12:                                               ; preds = %32, %1
  %13 = phi i64 [ 0, %1 ], [ %36, %32 ]
  ret i64 %13

14:                                               ; preds = %5, %32
  %15 = phi i64 [ 0, %5 ], [ %37, %32 ]
  %16 = phi i64 [ 0, %5 ], [ %36, %32 ]
  br i1 %8, label %17, label %20

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i64, ptr %11, i64 %15
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %32

20:                                               ; preds = %14
  br i1 %9, label %21, label %25

21:                                               ; preds = %20
  %22 = getelementptr inbounds nuw i32, ptr %11, i64 %15
  %23 = load i32, ptr %22, align 4, !tbaa !6
  %24 = sext i32 %23 to i64
  br label %32

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %11, i64 %15
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = zext i8 %27 to i64
  %29 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %28
  %30 = ptrtoint ptr %29 to i64
  %31 = select i1 %10, i64 %28, i64 %30
  br label %32

32:                                               ; preds = %17, %21, %25
  %33 = phi i64 [ %19, %17 ], [ %24, %21 ], [ %31, %25 ]
  %34 = icmp ne i64 %33, 0
  %35 = zext i1 %34 to i64
  %36 = add nuw nsw i64 %16, %35
  %37 = add nuw nsw i64 %15, 1
  %38 = icmp eq i64 %37, %3
  br i1 %38, label %12, label %14, !llvm.loop !156
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.20, i32 noundef %4) #58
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
  tail call void @rt_fail(ptr noundef nonnull @.str.20, i32 noundef %4) #58
  unreachable

8:                                                ; preds = %5
  %9 = icmp sgt i64 %2, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = icmp sgt i64 %0, %1
  br i1 %11, label %29, label %14

12:                                               ; preds = %8
  %13 = icmp slt i64 %0, %1
  br i1 %13, label %29, label %14

14:                                               ; preds = %12, %10
  %15 = sub i64 %1, %0
  %16 = sub i64 %0, %1
  %17 = select i1 %9, i64 %15, i64 %16
  %18 = icmp eq i64 %3, 0
  br i1 %18, label %19, label %22

19:                                               ; preds = %14
  %20 = add i64 %17, -1
  %21 = icmp eq i64 %17, 0
  br i1 %21, label %29, label %22

22:                                               ; preds = %14, %19
  %23 = phi i64 [ %17, %14 ], [ %20, %19 ]
  %24 = tail call i64 @llvm.abs.i64(i64 %2, i1 false)
  %25 = udiv i64 %23, %24
  %26 = add nsw i64 %25, 1
  %27 = icmp ugt i64 %26, 576460752303423487
  br i1 %27, label %28, label %29

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #58
  unreachable

29:                                               ; preds = %19, %12, %10, %22
  %30 = phi i64 [ %26, %22 ], [ 0, %10 ], [ 0, %12 ], [ 0, %19 ]
  %31 = add i64 %0, 2147483648
  %32 = add i64 %1, 2147483648
  %33 = or i64 %32, %31
  %34 = icmp ult i64 %33, 4294967296
  %35 = select i1 %34, i64 2, i64 0
  %36 = select i1 %34, i64 2, i64 3
  %37 = shl nuw nsw i64 %30, %36
  %38 = icmp ne i64 %30, 0
  %39 = icmp samesign ult i64 %37, 65
  %40 = select i1 %38, i1 %39, i1 false
  br i1 %40, label %41, label %46

41:                                               ; preds = %29
  %42 = add nuw nsw i64 %37, 32
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef true)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 24
  store i64 %35, ptr %44, align 8, !tbaa !110
  %45 = getelementptr inbounds nuw i8, ptr %43, i64 32
  store ptr %45, ptr %43, align 8, !tbaa !113
  br label %54

46:                                               ; preds = %29
  %47 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store i64 %35, ptr %48, align 8, !tbaa !110
  %49 = icmp eq i64 %30, 0
  br i1 %49, label %52, label %50

50:                                               ; preds = %46
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef false)
  store ptr %51, ptr %47, align 8, !tbaa !113
  br label %54

52:                                               ; preds = %46
  %53 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store i64 %30, ptr %53, align 8, !tbaa !114
  br label %58

54:                                               ; preds = %41, %50
  %55 = phi ptr [ %43, %41 ], [ %47, %50 ]
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  store i64 %30, ptr %56, align 8, !tbaa !114
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 24
  br label %61

58:                                               ; preds = %84, %52
  %59 = phi ptr [ %47, %52 ], [ %55, %84 ]
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  store i64 %30, ptr %60, align 8, !tbaa !115
  ret ptr %59

61:                                               ; preds = %54, %84
  %62 = phi i64 [ 0, %54 ], [ %85, %84 ]
  %63 = mul nsw i64 %62, %2
  %64 = add nsw i64 %63, %0
  %65 = load i64, ptr %57, align 8, !tbaa !110
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %61
  %68 = load ptr, ptr %55, align 8, !tbaa !113
  %69 = getelementptr inbounds nuw i64, ptr %68, i64 %62
  store i64 %64, ptr %69, align 8, !tbaa !20
  br label %84

70:                                               ; preds = %61
  switch i64 %65, label %77 [
    i64 2, label %71
    i64 3, label %75
  ]

71:                                               ; preds = %70
  %72 = trunc i64 %64 to i32
  %73 = load ptr, ptr %55, align 8, !tbaa !113
  %74 = getelementptr inbounds nuw i32, ptr %73, i64 %62
  store i32 %72, ptr %74, align 4, !tbaa !6
  br label %84

75:                                               ; preds = %70
  %76 = trunc i64 %64 to i8
  br label %80

77:                                               ; preds = %70
  %78 = inttoptr i64 %64 to ptr
  %79 = load i8, ptr %78, align 1, !tbaa !19
  br label %80

80:                                               ; preds = %77, %75
  %81 = phi i8 [ %76, %75 ], [ %79, %77 ]
  %82 = load ptr, ptr %55, align 8, !tbaa !113
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 %62
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  %85 = add nuw nsw i64 %62, 1
  %86 = icmp eq i64 %85, %30
  br i1 %86, label %58, label %61, !llvm.loop !157
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = alloca %struct.Known, align 8
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %71, label %6

6:                                                ; preds = %1
  %7 = icmp ult i64 %4, 8
  br i1 %7, label %47, label %8

8:                                                ; preds = %6
  %9 = icmp ult i64 %4, 32
  br i1 %9, label %31, label %10

10:                                               ; preds = %8
  %11 = and i64 %4, 24
  %12 = and i64 %4, -32
  br label %13

13:                                               ; preds = %13, %10
  %14 = phi i64 [ 0, %10 ], [ %23, %13 ]
  %15 = phi <16 x i8> [ zeroinitializer, %10 ], [ %21, %13 ]
  %16 = phi <16 x i8> [ zeroinitializer, %10 ], [ %22, %13 ]
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load <16 x i8>, ptr %17, align 1, !tbaa !19
  %20 = load <16 x i8>, ptr %18, align 1, !tbaa !19
  %21 = or <16 x i8> %19, %15
  %22 = or <16 x i8> %20, %16
  %23 = add nuw i64 %14, 32
  %24 = icmp eq i64 %23, %12
  br i1 %24, label %25, label %13, !llvm.loop !158

25:                                               ; preds = %13
  %26 = or <16 x i8> %22, %21
  %27 = tail call i8 @llvm.vector.reduce.or.v16i8(<16 x i8> %26)
  %28 = icmp eq i64 %4, %12
  br i1 %28, label %50, label %29

29:                                               ; preds = %25
  %30 = icmp eq i64 %11, 0
  br i1 %30, label %47, label %31, !prof !88

31:                                               ; preds = %8, %29
  %32 = phi i64 [ %12, %29 ], [ 0, %8 ]
  %33 = phi i8 [ %27, %29 ], [ 0, %8 ]
  %34 = and i64 %4, -8
  %35 = insertelement <8 x i8> <i8 poison, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0>, i8 %33, i64 0
  br label %36

36:                                               ; preds = %36, %31
  %37 = phi i64 [ %32, %31 ], [ %42, %36 ]
  %38 = phi <8 x i8> [ %35, %31 ], [ %41, %36 ]
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 %37
  %40 = load <8 x i8>, ptr %39, align 1, !tbaa !19
  %41 = or <8 x i8> %40, %38
  %42 = add nuw i64 %37, 8
  %43 = icmp eq i64 %42, %34
  br i1 %43, label %44, label %36, !llvm.loop !159

44:                                               ; preds = %36
  %45 = tail call i8 @llvm.vector.reduce.or.v8i8(<8 x i8> %41)
  %46 = icmp eq i64 %4, %34
  br i1 %46, label %50, label %47

47:                                               ; preds = %6, %29, %44
  %48 = phi i8 [ 0, %6 ], [ %27, %29 ], [ %45, %44 ]
  %49 = phi i64 [ 0, %6 ], [ %12, %29 ], [ %34, %44 ]
  br label %53

50:                                               ; preds = %53, %44, %25
  %51 = phi i8 [ %45, %44 ], [ %27, %25 ], [ %58, %53 ]
  %52 = icmp sgt i8 %51, -1
  br i1 %52, label %61, label %85

53:                                               ; preds = %47, %53
  %54 = phi i8 [ %58, %53 ], [ %48, %47 ]
  %55 = phi i64 [ %59, %53 ], [ %49, %47 ]
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = or i8 %57, %54
  %59 = add nuw i64 %55, 1
  %60 = icmp eq i64 %59, %4
  br i1 %60, label %50, label %53, !llvm.loop !160

61:                                               ; preds = %50
  %62 = icmp sgt i64 %4, 576460752303423487
  br i1 %62, label %63, label %64

63:                                               ; preds = %61
  tail call fastcc void @out_of_memory() #58
  unreachable

64:                                               ; preds = %61
  %65 = icmp ult i64 %4, 65
  br i1 %65, label %66, label %74

66:                                               ; preds = %64
  %67 = add nuw nsw i64 %4, 32
  %68 = tail call fastcc ptr @rt_alloc(i64 noundef %67, i1 noundef true)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 24
  store i64 4, ptr %69, align 8, !tbaa !110
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 32
  store ptr %70, ptr %68, align 8, !tbaa !113
  br label %78

71:                                               ; preds = %1
  %72 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  store <2 x i64> <i64 0, i64 4>, ptr %73, align 8, !tbaa !118
  br label %82

74:                                               ; preds = %64
  %75 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 24
  store i64 4, ptr %76, align 8, !tbaa !110
  %77 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
  store ptr %77, ptr %75, align 8, !tbaa !113
  br label %78

78:                                               ; preds = %74, %66
  %79 = phi ptr [ %75, %74 ], [ %68, %66 ]
  %80 = phi ptr [ %77, %74 ], [ %70, %66 ]
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 16
  store i64 %4, ptr %81, align 8, !tbaa !114
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %80, ptr nonnull align 1 %0, i64 %4, i1 false)
  br label %82

82:                                               ; preds = %71, %78
  %83 = phi ptr [ %72, %71 ], [ %79, %78 ]
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store i64 %4, ptr %84, align 8, !tbaa !115
  br label %203

85:                                               ; preds = %50
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %86 = ptrtoint ptr %0 to i64
  %87 = lshr i64 %86, 4
  %88 = and i64 %87, 15
  %89 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %88
  %90 = load ptr, ptr %89, align 8, !tbaa !63, !noalias !161
  %91 = icmp eq ptr %90, %0
  br i1 %91, label %92, label %93

92:                                               ; preds = %85
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %89, i64 24, i1 false), !tbaa.struct !68
  br label %94

93:                                               ; preds = %85
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %3, ptr noundef nonnull %0)
  br label %94

94:                                               ; preds = %92, %93
  %95 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %96 = load i64, ptr %95, align 8, !tbaa !69
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %97 = icmp sgt i64 %96, 576460752303423487
  br i1 %97, label %98, label %99

98:                                               ; preds = %94
  tail call fastcc void @out_of_memory() #58
  unreachable

99:                                               ; preds = %94
  %100 = shl i64 %96, 3
  %101 = icmp sgt i64 %96, 0
  %102 = icmp ult i64 %100, 65
  %103 = and i1 %101, %102
  br i1 %103, label %104, label %109

104:                                              ; preds = %99
  %105 = add nuw nsw i64 %100, 32
  %106 = tail call fastcc ptr @rt_alloc(i64 noundef %105, i1 noundef true)
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 24
  store i64 1, ptr %107, align 8, !tbaa !110
  %108 = getelementptr inbounds nuw i8, ptr %106, i64 32
  store ptr %108, ptr %106, align 8, !tbaa !113
  br label %115

109:                                              ; preds = %99
  %110 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 24
  store i64 1, ptr %111, align 8, !tbaa !110
  %112 = icmp eq i64 %96, 0
  br i1 %112, label %115, label %113

113:                                              ; preds = %109
  %114 = tail call fastcc ptr @rt_alloc(i64 noundef %100, i1 noundef true)
  store ptr %114, ptr %110, align 8, !tbaa !113
  br label %115

115:                                              ; preds = %104, %109, %113
  %116 = phi ptr [ %110, %109 ], [ %110, %113 ], [ %106, %104 ]
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 16
  store i64 %96, ptr %117, align 8, !tbaa !114
  %118 = load i8, ptr %0, align 1, !tbaa !19
  %119 = icmp eq i8 %118, 0
  br i1 %119, label %203, label %120

120:                                              ; preds = %115
  %121 = getelementptr inbounds nuw i8, ptr %116, i64 8
  br label %122

122:                                              ; preds = %195, %120
  %123 = phi i8 [ %118, %120 ], [ %201, %195 ]
  %124 = phi ptr [ %0, %120 ], [ %200, %195 ]
  br label %125

125:                                              ; preds = %122, %125
  %126 = phi ptr [ %127, %125 ], [ %124, %122 ]
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 1
  %128 = load i8, ptr %127, align 1, !tbaa !19
  %129 = icmp slt i8 %128, -64
  br i1 %129, label %125, label %130, !llvm.loop !77

130:                                              ; preds = %125
  %131 = ptrtoint ptr %127 to i64
  %132 = ptrtoint ptr %124 to i64
  %133 = sub i64 %131, %132
  %134 = icmp sgt i8 %123, -1
  br i1 %134, label %135, label %138

135:                                              ; preds = %130
  %136 = zext nneg i8 %123 to i64
  %137 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %136
  br label %187

138:                                              ; preds = %130, %138
  %139 = phi ptr [ %140, %138 ], [ %124, %130 ]
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 1
  %141 = load i8, ptr %140, align 1, !tbaa !19
  %142 = icmp slt i8 %141, -64
  br i1 %142, label %138, label %143, !llvm.loop !77

143:                                              ; preds = %138
  %144 = ptrtoint ptr %140 to i64
  %145 = sub i64 %144, %132
  %146 = add i64 %145, 1
  %147 = tail call fastcc ptr @rt_alloc(i64 noundef %146, i1 noundef false)
  %148 = icmp ugt i64 %145, 32
  br i1 %148, label %149, label %150

149:                                              ; preds = %143
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %147, ptr noundef nonnull readonly align 1 dereferenceable(1) %124, i64 %145, i1 false)
  br label %185

150:                                              ; preds = %143
  %151 = icmp samesign ugt i64 %145, 15
  br i1 %151, label %152, label %157

152:                                              ; preds = %150
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %153 = getelementptr inbounds nuw i8, ptr %124, i64 %145
  %154 = getelementptr inbounds i8, ptr %153, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %154, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %147, ptr noundef nonnull readonly align 1 dereferenceable(16) %124, i64 16, i1 false)
  %155 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  %156 = getelementptr inbounds i8, ptr %155, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %156, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %185

157:                                              ; preds = %150
  %158 = icmp samesign ugt i64 %145, 7
  br i1 %158, label %159, label %166

159:                                              ; preds = %157
  %160 = load i64, ptr %124, align 1
  %161 = getelementptr inbounds nuw i8, ptr %124, i64 %145
  %162 = getelementptr inbounds i8, ptr %161, i64 -8
  %163 = load i64, ptr %162, align 1
  store i64 %160, ptr %147, align 1
  %164 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  %165 = getelementptr inbounds i8, ptr %164, i64 -8
  store i64 %163, ptr %165, align 1
  br label %185

166:                                              ; preds = %157
  %167 = icmp samesign ugt i64 %145, 3
  br i1 %167, label %168, label %175

168:                                              ; preds = %166
  %169 = load i32, ptr %124, align 1
  %170 = getelementptr inbounds nuw i8, ptr %124, i64 %145
  %171 = getelementptr inbounds i8, ptr %170, i64 -4
  %172 = load i32, ptr %171, align 1
  store i32 %169, ptr %147, align 1
  %173 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  %174 = getelementptr inbounds i8, ptr %173, i64 -4
  store i32 %172, ptr %174, align 1
  br label %185

175:                                              ; preds = %166
  %176 = lshr i64 %145, 1
  %177 = getelementptr inbounds nuw i8, ptr %124, i64 %176
  %178 = load i8, ptr %177, align 1, !tbaa !19
  %179 = add nsw i64 %145, -1
  %180 = getelementptr inbounds nuw i8, ptr %124, i64 %179
  %181 = load i8, ptr %180, align 1, !tbaa !19
  %182 = load i8, ptr %124, align 1, !tbaa !19
  store i8 %182, ptr %147, align 1, !tbaa !19
  %183 = getelementptr inbounds nuw i8, ptr %147, i64 %176
  store i8 %178, ptr %183, align 1, !tbaa !19
  %184 = getelementptr inbounds nuw i8, ptr %147, i64 %179
  store i8 %181, ptr %184, align 1, !tbaa !19
  br label %185

185:                                              ; preds = %175, %168, %159, %152, %149
  %186 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  store i8 0, ptr %186, align 1, !tbaa !19
  br label %187

187:                                              ; preds = %135, %185
  %188 = phi ptr [ %137, %135 ], [ %147, %185 ]
  %189 = ptrtoint ptr %188 to i64
  %190 = load i64, ptr %121, align 8, !tbaa !115
  %191 = load i64, ptr %117, align 8, !tbaa !114
  %192 = icmp eq i64 %190, %191
  br i1 %192, label %193, label %195

193:                                              ; preds = %187
  tail call fastcc void @grow(ptr noundef nonnull %116)
  %194 = load i64, ptr %121, align 8, !tbaa !115
  br label %195

195:                                              ; preds = %187, %193
  %196 = phi i64 [ %194, %193 ], [ %190, %187 ]
  %197 = load ptr, ptr %116, align 8, !tbaa !113
  %198 = add i64 %196, 1
  store i64 %198, ptr %121, align 8, !tbaa !115
  %199 = getelementptr inbounds nuw i64, ptr %197, i64 %196
  store i64 %189, ptr %199, align 8, !tbaa !20
  %200 = getelementptr inbounds nuw i8, ptr %124, i64 %133
  %201 = load i8, ptr %200, align 1, !tbaa !19
  %202 = icmp eq i8 %201, 0
  br i1 %202, label %203, label %122, !llvm.loop !164

203:                                              ; preds = %195, %115, %82
  %204 = phi ptr [ %83, %82 ], [ %116, %115 ], [ %116, %195 ]
  ret ptr %204
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %3 = icmp sgt i64 %2, 576460752303423487
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #58
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, -1
  %7 = icmp ult i64 %6, 64
  br i1 %7, label %8, label %13

8:                                                ; preds = %5
  %9 = add nuw nsw i64 %2, 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 3, ptr %11, align 8, !tbaa !110
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store ptr %12, ptr %10, align 8, !tbaa !113
  br label %21

13:                                               ; preds = %5
  %14 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 3, ptr %15, align 8, !tbaa !110
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 0, ptr %18, align 8, !tbaa !114
  br label %25

19:                                               ; preds = %13
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef false)
  store ptr %20, ptr %14, align 8, !tbaa !113
  br label %21

21:                                               ; preds = %19, %8
  %22 = phi ptr [ %14, %19 ], [ %10, %8 ]
  %23 = phi ptr [ %20, %19 ], [ %12, %8 ]
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store i64 %2, ptr %24, align 8, !tbaa !114
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull align 1 %0, i64 %2, i1 false)
  br label %25

25:                                               ; preds = %17, %21
  %26 = phi ptr [ %14, %17 ], [ %22, %21 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 %2, ptr %27, align 8, !tbaa !115
  ret ptr %26
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 1
  %5 = alloca [16 x i8], align 1
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.21, i32 noundef %2) #58
  unreachable

9:                                                ; preds = %3
  %10 = icmp eq i64 %6, 1
  br i1 %10, label %14, label %11

11:                                               ; preds = %9
  %12 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #62
  %13 = icmp eq ptr %12, null
  br i1 %13, label %43, label %29

14:                                               ; preds = %9
  %15 = load i8, ptr %0, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %43, label %17

17:                                               ; preds = %14
  %18 = load i8, ptr %1, align 1, !tbaa !19
  br label %19

19:                                               ; preds = %17, %19
  %20 = phi i8 [ %15, %17 ], [ %27, %19 ]
  %21 = phi i64 [ 1, %17 ], [ %25, %19 ]
  %22 = phi ptr [ %0, %17 ], [ %26, %19 ]
  %23 = icmp eq i8 %20, %18
  %24 = zext i1 %23 to i64
  %25 = add nuw nsw i64 %21, %24
  %26 = getelementptr inbounds nuw i8, ptr %22, i64 1
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = icmp eq i8 %27, 0
  br i1 %28, label %36, label %19, !llvm.loop !165

29:                                               ; preds = %11, %29
  %30 = phi ptr [ %34, %29 ], [ %12, %11 ]
  %31 = phi i64 [ %32, %29 ], [ 1, %11 ]
  %32 = add nuw nsw i64 %31, 1
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 %6
  %34 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %33, ptr noundef nonnull dereferenceable(1) %1) #62
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %29, !llvm.loop !166

36:                                               ; preds = %29, %19
  %37 = phi i64 [ %25, %19 ], [ %32, %29 ]
  %38 = icmp sgt i64 %37, 576460752303423487
  br i1 %38, label %39, label %40

39:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #58
  unreachable

40:                                               ; preds = %36
  %41 = shl i64 %37, 3
  %42 = icmp ult i64 %41, 65
  br i1 %42, label %43, label %50

43:                                               ; preds = %14, %11, %40
  %44 = phi i64 [ %41, %40 ], [ 8, %11 ], [ 8, %14 ]
  %45 = phi i64 [ %37, %40 ], [ 1, %11 ], [ 1, %14 ]
  %46 = add nuw nsw i64 %44, 32
  %47 = tail call fastcc ptr @rt_alloc(i64 noundef %46, i1 noundef true)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store i64 1, ptr %48, align 8, !tbaa !110
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 32
  store ptr %49, ptr %47, align 8, !tbaa !113
  br label %54

50:                                               ; preds = %40
  %51 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 24
  store i64 1, ptr %52, align 8, !tbaa !110
  %53 = tail call fastcc ptr @rt_alloc(i64 noundef %41, i1 noundef true)
  store ptr %53, ptr %51, align 8, !tbaa !113
  br label %54

54:                                               ; preds = %43, %50
  %55 = phi i64 [ %45, %43 ], [ %37, %50 ]
  %56 = phi ptr [ %47, %43 ], [ %51, %50 ]
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  store i64 %55, ptr %57, align 8, !tbaa !114
  %58 = add nsw i64 %55, -1
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %133, label %60

60:                                               ; preds = %54
  %61 = getelementptr inbounds nuw i8, ptr %56, i64 8
  br label %62

62:                                               ; preds = %60, %125
  %63 = phi i64 [ %58, %60 ], [ %131, %125 ]
  %64 = phi ptr [ %0, %60 ], [ %130, %125 ]
  br i1 %10, label %65, label %69

65:                                               ; preds = %62
  %66 = load i8, ptr %1, align 1, !tbaa !19
  %67 = zext i8 %66 to i32
  %68 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %64, i32 noundef %67) #62
  br label %71

69:                                               ; preds = %62
  %70 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %64, ptr noundef nonnull dereferenceable(1) %1) #62
  br label %71

71:                                               ; preds = %69, %65
  %72 = phi ptr [ %68, %65 ], [ %70, %69 ]
  %73 = ptrtoint ptr %72 to i64
  %74 = ptrtoint ptr %64 to i64
  %75 = sub i64 %73, %74
  %76 = add i64 %75, 1
  %77 = tail call fastcc ptr @rt_alloc(i64 noundef %76, i1 noundef false)
  %78 = icmp ugt i64 %75, 32
  br i1 %78, label %79, label %80

79:                                               ; preds = %71
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %77, ptr nonnull readonly align 1 %64, i64 %75, i1 false)
  br label %117

80:                                               ; preds = %71
  %81 = icmp samesign ugt i64 %75, 15
  br i1 %81, label %82, label %87

82:                                               ; preds = %80
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  %83 = getelementptr inbounds nuw i8, ptr %64, i64 %75
  %84 = getelementptr inbounds i8, ptr %83, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, ptr noundef nonnull readonly align 1 dereferenceable(16) %84, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %77, ptr noundef nonnull readonly align 1 dereferenceable(16) %64, i64 16, i1 false)
  %85 = getelementptr inbounds nuw i8, ptr %77, i64 %75
  %86 = getelementptr inbounds i8, ptr %85, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %86, ptr noundef nonnull align 1 dereferenceable(16) %5, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %117

87:                                               ; preds = %80
  %88 = icmp samesign ugt i64 %75, 7
  br i1 %88, label %89, label %96

89:                                               ; preds = %87
  %90 = load i64, ptr %64, align 1
  %91 = getelementptr inbounds nuw i8, ptr %64, i64 %75
  %92 = getelementptr inbounds i8, ptr %91, i64 -8
  %93 = load i64, ptr %92, align 1
  store i64 %90, ptr %77, align 1
  %94 = getelementptr inbounds nuw i8, ptr %77, i64 %75
  %95 = getelementptr inbounds i8, ptr %94, i64 -8
  store i64 %93, ptr %95, align 1
  br label %117

96:                                               ; preds = %87
  %97 = icmp samesign ugt i64 %75, 3
  br i1 %97, label %98, label %105

98:                                               ; preds = %96
  %99 = load i32, ptr %64, align 1
  %100 = getelementptr inbounds nuw i8, ptr %64, i64 %75
  %101 = getelementptr inbounds i8, ptr %100, i64 -4
  %102 = load i32, ptr %101, align 1
  store i32 %99, ptr %77, align 1
  %103 = getelementptr inbounds nuw i8, ptr %77, i64 %75
  %104 = getelementptr inbounds i8, ptr %103, i64 -4
  store i32 %102, ptr %104, align 1
  br label %117

105:                                              ; preds = %96
  %106 = icmp eq ptr %72, %64
  br i1 %106, label %117, label %107

107:                                              ; preds = %105
  %108 = lshr i64 %75, 1
  %109 = getelementptr inbounds nuw i8, ptr %64, i64 %108
  %110 = load i8, ptr %109, align 1, !tbaa !19
  %111 = add nsw i64 %75, -1
  %112 = getelementptr inbounds nuw i8, ptr %64, i64 %111
  %113 = load i8, ptr %112, align 1, !tbaa !19
  %114 = load i8, ptr %64, align 1, !tbaa !19
  store i8 %114, ptr %77, align 1, !tbaa !19
  %115 = getelementptr inbounds nuw i8, ptr %77, i64 %108
  store i8 %110, ptr %115, align 1, !tbaa !19
  %116 = getelementptr inbounds nuw i8, ptr %77, i64 %111
  store i8 %113, ptr %116, align 1, !tbaa !19
  br label %117

117:                                              ; preds = %79, %82, %89, %98, %105, %107
  %118 = getelementptr inbounds nuw i8, ptr %77, i64 %75
  store i8 0, ptr %118, align 1, !tbaa !19
  %119 = ptrtoint ptr %77 to i64
  %120 = load i64, ptr %61, align 8, !tbaa !115
  %121 = load i64, ptr %57, align 8, !tbaa !114
  %122 = icmp eq i64 %120, %121
  br i1 %122, label %123, label %125

123:                                              ; preds = %117
  tail call fastcc void @grow(ptr noundef nonnull %56)
  %124 = load i64, ptr %61, align 8, !tbaa !115
  br label %125

125:                                              ; preds = %117, %123
  %126 = phi i64 [ %124, %123 ], [ %120, %117 ]
  %127 = load ptr, ptr %56, align 8, !tbaa !113
  %128 = add i64 %126, 1
  store i64 %128, ptr %61, align 8, !tbaa !115
  %129 = getelementptr inbounds nuw i64, ptr %127, i64 %126
  store i64 %119, ptr %129, align 8, !tbaa !20
  %130 = getelementptr inbounds nuw i8, ptr %72, i64 %6
  %131 = add nsw i64 %63, -1
  %132 = icmp eq i64 %131, 0
  br i1 %132, label %133, label %62, !llvm.loop !167

133:                                              ; preds = %125, %54
  %134 = phi ptr [ %0, %54 ], [ %130, %125 ]
  %135 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %134) #62
  %136 = add i64 %135, 1
  %137 = tail call fastcc ptr @rt_alloc(i64 noundef %136, i1 noundef false)
  %138 = icmp ugt i64 %135, 32
  br i1 %138, label %139, label %140

139:                                              ; preds = %133
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %137, ptr nonnull readonly align 1 %134, i64 %135, i1 false)
  br label %177

140:                                              ; preds = %133
  %141 = icmp samesign ugt i64 %135, 15
  br i1 %141, label %142, label %147

142:                                              ; preds = %140
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %143 = getelementptr inbounds nuw i8, ptr %134, i64 %135
  %144 = getelementptr inbounds i8, ptr %143, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %144, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %137, ptr noundef nonnull readonly align 1 dereferenceable(16) %134, i64 16, i1 false)
  %145 = getelementptr inbounds nuw i8, ptr %137, i64 %135
  %146 = getelementptr inbounds i8, ptr %145, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %146, ptr noundef nonnull align 1 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %177

147:                                              ; preds = %140
  %148 = icmp samesign ugt i64 %135, 7
  br i1 %148, label %149, label %156

149:                                              ; preds = %147
  %150 = load i64, ptr %134, align 1
  %151 = getelementptr inbounds nuw i8, ptr %134, i64 %135
  %152 = getelementptr inbounds i8, ptr %151, i64 -8
  %153 = load i64, ptr %152, align 1
  store i64 %150, ptr %137, align 1
  %154 = getelementptr inbounds nuw i8, ptr %137, i64 %135
  %155 = getelementptr inbounds i8, ptr %154, i64 -8
  store i64 %153, ptr %155, align 1
  br label %177

156:                                              ; preds = %147
  %157 = icmp samesign ugt i64 %135, 3
  br i1 %157, label %158, label %165

158:                                              ; preds = %156
  %159 = load i32, ptr %134, align 1
  %160 = getelementptr inbounds nuw i8, ptr %134, i64 %135
  %161 = getelementptr inbounds i8, ptr %160, i64 -4
  %162 = load i32, ptr %161, align 1
  store i32 %159, ptr %137, align 1
  %163 = getelementptr inbounds nuw i8, ptr %137, i64 %135
  %164 = getelementptr inbounds i8, ptr %163, i64 -4
  store i32 %162, ptr %164, align 1
  br label %177

165:                                              ; preds = %156
  %166 = icmp eq i64 %135, 0
  br i1 %166, label %177, label %167

167:                                              ; preds = %165
  %168 = lshr i64 %135, 1
  %169 = getelementptr inbounds nuw i8, ptr %134, i64 %168
  %170 = load i8, ptr %169, align 1, !tbaa !19
  %171 = add nsw i64 %135, -1
  %172 = getelementptr inbounds nuw i8, ptr %134, i64 %171
  %173 = load i8, ptr %172, align 1, !tbaa !19
  %174 = load i8, ptr %134, align 1, !tbaa !19
  store i8 %174, ptr %137, align 1, !tbaa !19
  %175 = getelementptr inbounds nuw i8, ptr %137, i64 %168
  store i8 %170, ptr %175, align 1, !tbaa !19
  %176 = getelementptr inbounds nuw i8, ptr %137, i64 %171
  store i8 %173, ptr %176, align 1, !tbaa !19
  br label %177

177:                                              ; preds = %139, %142, %149, %158, %165, %167
  %178 = getelementptr inbounds nuw i8, ptr %137, i64 %135
  store i8 0, ptr %178, align 1, !tbaa !19
  %179 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %180 = load i64, ptr %179, align 8, !tbaa !115
  %181 = load i64, ptr %57, align 8, !tbaa !114
  %182 = icmp eq i64 %180, %181
  br i1 %182, label %183, label %185

183:                                              ; preds = %177
  tail call fastcc void @grow(ptr noundef nonnull %56)
  %184 = load i64, ptr %179, align 8, !tbaa !115
  br label %185

185:                                              ; preds = %177, %183
  %186 = phi i64 [ %184, %183 ], [ %180, %177 ]
  %187 = ptrtoint ptr %137 to i64
  %188 = load ptr, ptr %56, align 8, !tbaa !113
  %189 = add i64 %186, 1
  store i64 %189, ptr %179, align 8, !tbaa !115
  %190 = getelementptr inbounds nuw i64, ptr %188, i64 %186
  store i64 %187, ptr %190, align 8, !tbaa !20
  ret ptr %56
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %4, align 8, !tbaa !118
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %86, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %9

9:                                                ; preds = %15, %7
  %10 = phi i8 [ %5, %7 ], [ %16, %15 ]
  %11 = phi ptr [ %0, %7 ], [ %17, %15 ]
  switch i8 %10, label %18 [
    i8 32, label %12
    i8 13, label %12
    i8 12, label %12
    i8 11, label %12
    i8 10, label %12
    i8 9, label %12
  ]

12:                                               ; preds = %9, %9, %9, %9, %9, %9
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  br label %15

15:                                               ; preds = %12, %83
  %16 = phi i8 [ %14, %12 ], [ %84, %83 ]
  %17 = phi ptr [ %13, %12 ], [ %20, %83 ]
  br label %9, !llvm.loop !168

18:                                               ; preds = %9, %21
  %19 = phi i8 [ %23, %21 ], [ %10, %9 ]
  %20 = phi ptr [ %22, %21 ], [ %11, %9 ]
  switch i8 %19, label %21 [
    i8 0, label %24
    i8 32, label %24
    i8 13, label %24
    i8 12, label %24
    i8 11, label %24
    i8 10, label %24
    i8 9, label %24
  ]

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !19
  br label %18, !llvm.loop !169

24:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  %25 = icmp ugt ptr %20, %11
  br i1 %25, label %26, label %83

26:                                               ; preds = %24
  %27 = ptrtoint ptr %20 to i64
  %28 = ptrtoint ptr %11 to i64
  %29 = sub i64 %27, %28
  %30 = add i64 %29, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef false)
  %32 = icmp ugt i64 %29, 32
  br i1 %32, label %33, label %34

33:                                               ; preds = %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr nonnull readonly align 1 %11, i64 %29, i1 false)
  br label %69

34:                                               ; preds = %26
  %35 = icmp samesign ugt i64 %29, 15
  br i1 %35, label %36, label %41

36:                                               ; preds = %34
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %37 = getelementptr inbounds nuw i8, ptr %11, i64 %29
  %38 = getelementptr inbounds i8, ptr %37, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %38, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %31, ptr noundef nonnull readonly align 1 dereferenceable(16) %11, i64 16, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  %40 = getelementptr inbounds i8, ptr %39, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %40, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %69

41:                                               ; preds = %34
  %42 = icmp samesign ugt i64 %29, 7
  br i1 %42, label %43, label %50

43:                                               ; preds = %41
  %44 = load i64, ptr %11, align 1
  %45 = getelementptr inbounds nuw i8, ptr %11, i64 %29
  %46 = getelementptr inbounds i8, ptr %45, i64 -8
  %47 = load i64, ptr %46, align 1
  store i64 %44, ptr %31, align 1
  %48 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  %49 = getelementptr inbounds i8, ptr %48, i64 -8
  store i64 %47, ptr %49, align 1
  br label %69

50:                                               ; preds = %41
  %51 = icmp samesign ugt i64 %29, 3
  br i1 %51, label %52, label %59

52:                                               ; preds = %50
  %53 = load i32, ptr %11, align 1
  %54 = getelementptr inbounds nuw i8, ptr %11, i64 %29
  %55 = getelementptr inbounds i8, ptr %54, i64 -4
  %56 = load i32, ptr %55, align 1
  store i32 %53, ptr %31, align 1
  %57 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  %58 = getelementptr inbounds i8, ptr %57, i64 -4
  store i32 %56, ptr %58, align 1
  br label %69

59:                                               ; preds = %50
  %60 = lshr i64 %29, 1
  %61 = getelementptr inbounds nuw i8, ptr %11, i64 %60
  %62 = load i8, ptr %61, align 1, !tbaa !19
  %63 = add nsw i64 %29, -1
  %64 = getelementptr inbounds nuw i8, ptr %11, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = load i8, ptr %11, align 1, !tbaa !19
  store i8 %66, ptr %31, align 1, !tbaa !19
  %67 = getelementptr inbounds nuw i8, ptr %31, i64 %60
  store i8 %62, ptr %67, align 1, !tbaa !19
  %68 = getelementptr inbounds nuw i8, ptr %31, i64 %63
  store i8 %65, ptr %68, align 1, !tbaa !19
  br label %69

69:                                               ; preds = %33, %36, %43, %52, %59
  %70 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  store i8 0, ptr %70, align 1, !tbaa !19
  %71 = ptrtoint ptr %31 to i64
  %72 = load i64, ptr %8, align 8, !tbaa !115
  %73 = load i64, ptr %4, align 8, !tbaa !114
  %74 = icmp eq i64 %72, %73
  br i1 %74, label %75, label %77

75:                                               ; preds = %69
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %76 = load i64, ptr %8, align 8, !tbaa !115
  br label %77

77:                                               ; preds = %69, %75
  %78 = phi i64 [ %76, %75 ], [ %72, %69 ]
  %79 = load ptr, ptr %3, align 8, !tbaa !113
  %80 = add i64 %78, 1
  store i64 %80, ptr %8, align 8, !tbaa !115
  %81 = getelementptr inbounds nuw i64, ptr %79, i64 %78
  store i64 %71, ptr %81, align 8, !tbaa !20
  %82 = load i8, ptr %20, align 1, !tbaa !19
  br label %83

83:                                               ; preds = %77, %24
  %84 = phi i8 [ %82, %77 ], [ %19, %24 ]
  %85 = icmp eq i8 %84, 0
  br i1 %85, label %86, label %15

86:                                               ; preds = %83, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_next_line(ptr noundef captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = load ptr, ptr %0, align 8, !tbaa !15
  %4 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %3, i32 noundef 10) #62
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %10

6:                                                ; preds = %1
  %7 = ptrtoint ptr %4 to i64
  %8 = ptrtoint ptr %3 to i64
  %9 = sub i64 %7, %8
  br label %12

10:                                               ; preds = %1
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #62
  br label %12

12:                                               ; preds = %10, %6
  %13 = phi i64 [ %9, %6 ], [ %11, %10 ]
  %14 = getelementptr i8, ptr %3, i64 %13
  %15 = zext i1 %5 to i64
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %15
  store ptr %16, ptr %0, align 8, !tbaa !15
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %12
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef false)
  br label %67

20:                                               ; preds = %12
  %21 = getelementptr i8, ptr %14, i64 -1
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = icmp eq i8 %22, 13
  %24 = sext i1 %23 to i64
  %25 = add i64 %13, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %34, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %27, ptr noundef nonnull readonly align 1 dereferenceable(16) %3, i64 16, i1 false)
  %35 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  %36 = getelementptr inbounds i8, ptr %35, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %36, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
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
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = add nsw i64 %25, -1
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !19
  %64 = load i8, ptr %3, align 1, !tbaa !19
  store i8 %64, ptr %27, align 1, !tbaa !19
  %65 = getelementptr inbounds nuw i8, ptr %27, i64 %58
  store i8 %60, ptr %65, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %27, i64 %61
  store i8 %63, ptr %66, align 1, !tbaa !19
  br label %67

67:                                               ; preds = %18, %29, %32, %39, %48, %55, %57
  %68 = phi ptr [ %27, %29 ], [ %27, %32 ], [ %27, %39 ], [ %27, %48 ], [ %27, %55 ], [ %27, %57 ], [ %19, %18 ]
  %69 = phi i64 [ %25, %29 ], [ %25, %32 ], [ %25, %39 ], [ %25, %48 ], [ 0, %55 ], [ %25, %57 ], [ 0, %18 ]
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 %69
  store i8 0, ptr %70, align 1, !tbaa !19
  ret ptr %68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_has_more(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  %3 = icmp ne i8 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lines(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8, !tbaa !15
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %4, align 8, !tbaa !118
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %25, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %9

9:                                                ; preds = %7, %17
  %10 = call ptr @rt_next_line(ptr noundef nonnull %2)
  %11 = ptrtoint ptr %10 to i64
  %12 = load i64, ptr %8, align 8, !tbaa !115
  %13 = load i64, ptr %4, align 8, !tbaa !114
  %14 = icmp eq i64 %12, %13
  br i1 %14, label %15, label %17

15:                                               ; preds = %9
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %16 = load i64, ptr %8, align 8, !tbaa !115
  br label %17

17:                                               ; preds = %9, %15
  %18 = phi i64 [ %16, %15 ], [ %12, %9 ]
  %19 = load ptr, ptr %3, align 8, !tbaa !113
  %20 = add i64 %18, 1
  store i64 %20, ptr %8, align 8, !tbaa !115
  %21 = getelementptr inbounds nuw i64, ptr %19, i64 %18
  store i64 %11, ptr %21, align 8, !tbaa !20
  %22 = load ptr, ptr %2, align 8, !tbaa !15
  %23 = load i8, ptr %22, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %9, !llvm.loop !170

25:                                               ; preds = %17, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_wrap(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  %5 = icmp slt i64 %1, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.22, i32 noundef %2) #58
  unreachable

7:                                                ; preds = %3
  %8 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %9 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %10, align 8, !tbaa !118
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !115
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %104, label %14

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %9, i64 8
  br label %20

18:                                               ; preds = %85
  %19 = icmp eq ptr %87, null
  br i1 %19, label %104, label %91

20:                                               ; preds = %14, %85
  %21 = phi ptr [ null, %14 ], [ %87, %85 ]
  %22 = phi i64 [ 0, %14 ], [ %86, %85 ]
  %23 = phi i64 [ 0, %14 ], [ %88, %85 ]
  %24 = load i64, ptr %15, align 8, !tbaa !110
  %25 = icmp ult i64 %24, 2
  br i1 %25, label %26, label %30

26:                                               ; preds = %20
  %27 = load ptr, ptr %8, align 8, !tbaa !113
  %28 = getelementptr inbounds nuw i64, ptr %27, i64 %23
  %29 = load i64, ptr %28, align 8, !tbaa !20
  br label %45

30:                                               ; preds = %20
  %31 = icmp eq i64 %24, 2
  %32 = load ptr, ptr %8, align 8, !tbaa !113
  br i1 %31, label %33, label %37

33:                                               ; preds = %30
  %34 = getelementptr inbounds nuw i32, ptr %32, i64 %23
  %35 = load i32, ptr %34, align 4, !tbaa !6
  %36 = sext i32 %35 to i64
  br label %45

37:                                               ; preds = %30
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 %23
  %39 = load i8, ptr %38, align 1, !tbaa !19
  %40 = icmp eq i64 %24, 3
  %41 = zext i8 %39 to i64
  %42 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %41
  %43 = ptrtoint ptr %42 to i64
  %44 = select i1 %40, i64 %41, i64 %43
  br label %45

45:                                               ; preds = %26, %33, %37
  %46 = phi i64 [ %29, %26 ], [ %36, %33 ], [ %44, %37 ]
  %47 = inttoptr i64 %46 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %48 = lshr i64 %46, 4
  %49 = and i64 %48, 15
  %50 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !63, !noalias !171
  %52 = icmp eq ptr %51, %47
  br i1 %52, label %53, label %54

53:                                               ; preds = %45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %50, i64 24, i1 false), !tbaa.struct !68
  br label %55

54:                                               ; preds = %45
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %47)
  br label %55

55:                                               ; preds = %53, %54
  %56 = load i64, ptr %16, align 8, !tbaa !69
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %57 = icmp eq ptr %21, null
  br i1 %57, label %85, label %58

58:                                               ; preds = %55
  %59 = add i64 %22, 1
  %60 = add i64 %59, %56
  %61 = icmp sgt i64 %60, %1
  br i1 %61, label %73, label %62

62:                                               ; preds = %58
  %63 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %21) #62
  %64 = add i64 %63, 2
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %64, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %65, ptr nonnull readonly align 1 %21, i64 %63, i1 false)
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  store i16 32, ptr %66, align 1
  %67 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %65) #62
  %68 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %47) #62
  %69 = add i64 %68, 1
  %70 = add i64 %69, %67
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %65, i64 %67, i1 false)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %67
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %72, ptr nonnull readonly align 1 %47, i64 %69, i1 false)
  br label %85

73:                                               ; preds = %58
  %74 = ptrtoint ptr %21 to i64
  %75 = load i64, ptr %17, align 8, !tbaa !115
  %76 = load i64, ptr %10, align 8, !tbaa !114
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %73
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %79 = load i64, ptr %17, align 8, !tbaa !115
  br label %80

80:                                               ; preds = %73, %78
  %81 = phi i64 [ %79, %78 ], [ %75, %73 ]
  %82 = load ptr, ptr %9, align 8, !tbaa !113
  %83 = add i64 %81, 1
  store i64 %83, ptr %17, align 8, !tbaa !115
  %84 = getelementptr inbounds nuw i64, ptr %82, i64 %81
  store i64 %74, ptr %84, align 8, !tbaa !20
  br label %85

85:                                               ; preds = %80, %55, %62
  %86 = phi i64 [ %60, %62 ], [ %56, %55 ], [ %56, %80 ]
  %87 = phi ptr [ %71, %62 ], [ %47, %55 ], [ %47, %80 ]
  %88 = add nuw nsw i64 %23, 1
  %89 = load i64, ptr %11, align 8, !tbaa !115
  %90 = icmp ult i64 %88, %89
  br i1 %90, label %20, label %18, !llvm.loop !174

91:                                               ; preds = %18
  %92 = ptrtoint ptr %87 to i64
  %93 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %94 = load i64, ptr %93, align 8, !tbaa !115
  %95 = load i64, ptr %10, align 8, !tbaa !114
  %96 = icmp eq i64 %94, %95
  br i1 %96, label %97, label %99

97:                                               ; preds = %91
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %98 = load i64, ptr %93, align 8, !tbaa !115
  br label %99

99:                                               ; preds = %91, %97
  %100 = phi i64 [ %98, %97 ], [ %94, %91 ]
  %101 = load ptr, ptr %9, align 8, !tbaa !113
  %102 = add i64 %100, 1
  store i64 %102, ptr %93, align 8, !tbaa !115
  %103 = getelementptr inbounds nuw i64, ptr %101, i64 %100
  store i64 %92, ptr %103, align 8, !tbaa !20
  br label %104

104:                                              ; preds = %7, %99, %18
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %4, align 8, !tbaa !118
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %126, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %9

9:                                                ; preds = %26, %7
  %10 = phi i8 [ %5, %7 ], [ %27, %26 ]
  %11 = phi ptr [ %0, %7 ], [ %28, %26 ]
  %12 = and i8 %10, -33
  %13 = add i8 %12, -65
  %14 = icmp ult i8 %13, 26
  br i1 %14, label %29, label %15

15:                                               ; preds = %9
  %16 = add i8 %10, -48
  %17 = icmp ult i8 %16, 10
  %18 = icmp eq i8 %10, 95
  %19 = or i1 %18, %17
  %20 = icmp slt i8 %10, 0
  %21 = or i1 %20, %19
  br i1 %21, label %29, label %22

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = icmp eq i8 %24, 0
  br i1 %25, label %29, label %26

26:                                               ; preds = %22, %123
  %27 = phi i8 [ %24, %22 ], [ %124, %123 ]
  %28 = phi ptr [ %23, %22 ], [ %34, %123 ]
  br label %9, !llvm.loop !175

29:                                               ; preds = %9, %22, %15
  %30 = phi i8 [ %10, %9 ], [ 0, %22 ], [ %10, %15 ]
  %31 = phi ptr [ %11, %9 ], [ %23, %22 ], [ %11, %15 ]
  br label %32

32:                                               ; preds = %62, %29
  %33 = phi i8 [ %30, %29 ], [ %64, %62 ]
  %34 = phi ptr [ %31, %29 ], [ %63, %62 ]
  %35 = and i8 %33, -33
  %36 = add i8 %35, -65
  %37 = icmp ult i8 %36, 26
  br i1 %37, label %62, label %38

38:                                               ; preds = %32
  %39 = add i8 %33, -48
  %40 = icmp ult i8 %39, 10
  %41 = icmp eq i8 %33, 95
  %42 = or i1 %41, %40
  %43 = icmp slt i8 %33, 0
  %44 = or i1 %43, %42
  br i1 %44, label %62, label %45

45:                                               ; preds = %38
  %46 = icmp eq i8 %33, 39
  %47 = icmp ugt ptr %34, %31
  %48 = and i1 %47, %46
  br i1 %48, label %49, label %65

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = and i8 %51, -33
  %53 = add i8 %52, -65
  %54 = icmp ult i8 %53, 26
  br i1 %54, label %62, label %55

55:                                               ; preds = %49
  %56 = add i8 %51, -48
  %57 = icmp ult i8 %56, 10
  %58 = icmp eq i8 %51, 95
  %59 = or i1 %58, %57
  %60 = icmp slt i8 %51, 0
  %61 = or i1 %60, %59
  br i1 %61, label %62, label %66

62:                                               ; preds = %49, %32, %38, %55
  %63 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %64 = load i8, ptr %63, align 1, !tbaa !19
  br label %32, !llvm.loop !176

65:                                               ; preds = %45
  br i1 %47, label %66, label %123

66:                                               ; preds = %55, %65
  %67 = ptrtoint ptr %34 to i64
  %68 = ptrtoint ptr %31 to i64
  %69 = sub i64 %67, %68
  %70 = add i64 %69, 1
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef false)
  %72 = icmp ugt i64 %69, 32
  br i1 %72, label %73, label %74

73:                                               ; preds = %66
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %31, i64 %69, i1 false)
  br label %109

74:                                               ; preds = %66
  %75 = icmp samesign ugt i64 %69, 15
  br i1 %75, label %76, label %81

76:                                               ; preds = %74
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %77 = getelementptr inbounds nuw i8, ptr %31, i64 %69
  %78 = getelementptr inbounds i8, ptr %77, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %78, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %71, ptr noundef nonnull readonly align 1 dereferenceable(16) %31, i64 16, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  %80 = getelementptr inbounds i8, ptr %79, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %80, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %109

81:                                               ; preds = %74
  %82 = icmp samesign ugt i64 %69, 7
  br i1 %82, label %83, label %90

83:                                               ; preds = %81
  %84 = load i64, ptr %31, align 1
  %85 = getelementptr inbounds nuw i8, ptr %31, i64 %69
  %86 = getelementptr inbounds i8, ptr %85, i64 -8
  %87 = load i64, ptr %86, align 1
  store i64 %84, ptr %71, align 1
  %88 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  %89 = getelementptr inbounds i8, ptr %88, i64 -8
  store i64 %87, ptr %89, align 1
  br label %109

90:                                               ; preds = %81
  %91 = icmp samesign ugt i64 %69, 3
  br i1 %91, label %92, label %99

92:                                               ; preds = %90
  %93 = load i32, ptr %31, align 1
  %94 = getelementptr inbounds nuw i8, ptr %31, i64 %69
  %95 = getelementptr inbounds i8, ptr %94, i64 -4
  %96 = load i32, ptr %95, align 1
  store i32 %93, ptr %71, align 1
  %97 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  %98 = getelementptr inbounds i8, ptr %97, i64 -4
  store i32 %96, ptr %98, align 1
  br label %109

99:                                               ; preds = %90
  %100 = lshr i64 %69, 1
  %101 = getelementptr inbounds nuw i8, ptr %31, i64 %100
  %102 = load i8, ptr %101, align 1, !tbaa !19
  %103 = add nsw i64 %69, -1
  %104 = getelementptr inbounds nuw i8, ptr %31, i64 %103
  %105 = load i8, ptr %104, align 1, !tbaa !19
  %106 = load i8, ptr %31, align 1, !tbaa !19
  store i8 %106, ptr %71, align 1, !tbaa !19
  %107 = getelementptr inbounds nuw i8, ptr %71, i64 %100
  store i8 %102, ptr %107, align 1, !tbaa !19
  %108 = getelementptr inbounds nuw i8, ptr %71, i64 %103
  store i8 %105, ptr %108, align 1, !tbaa !19
  br label %109

109:                                              ; preds = %73, %76, %83, %92, %99
  %110 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  store i8 0, ptr %110, align 1, !tbaa !19
  %111 = ptrtoint ptr %71 to i64
  %112 = load i64, ptr %8, align 8, !tbaa !115
  %113 = load i64, ptr %4, align 8, !tbaa !114
  %114 = icmp eq i64 %112, %113
  br i1 %114, label %115, label %117

115:                                              ; preds = %109
  tail call fastcc void @grow(ptr noundef nonnull %3)
  %116 = load i64, ptr %8, align 8, !tbaa !115
  br label %117

117:                                              ; preds = %109, %115
  %118 = phi i64 [ %116, %115 ], [ %112, %109 ]
  %119 = load ptr, ptr %3, align 8, !tbaa !113
  %120 = add i64 %118, 1
  store i64 %120, ptr %8, align 8, !tbaa !115
  %121 = getelementptr inbounds nuw i64, ptr %119, i64 %118
  store i64 %111, ptr %121, align 8, !tbaa !20
  %122 = load i8, ptr %34, align 1, !tbaa !19
  br label %123

123:                                              ; preds = %117, %65
  %124 = phi i8 [ %122, %117 ], [ %33, %65 ]
  %125 = icmp eq i8 %124, 0
  br i1 %125, label %126, label %26

126:                                              ; preds = %123, %1
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %0, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !177
  %7 = icmp ne i64 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 29
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !181
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_filled(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr %0, align 8, !tbaa !24
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7, !prof !182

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
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  br i1 %3, label %5, label %8

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 %1, ptr %6, align 8, !tbaa !110
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %7, align 8, !tbaa !114
  br label %15

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %10 = trunc i64 %1 to i8
  %11 = and i8 %10, 1
  store i8 %11, ptr %9, align 4, !tbaa !177
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 29
  %13 = lshr i8 %10, 1
  %14 = and i8 %13, 1
  store i8 %14, ptr %12, align 1, !tbaa !181
  br label %15

15:                                               ; preds = %8, %5
  store ptr %4, ptr %0, align 8, !tbaa !24
  ret ptr %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal nonnull ptr @rt_seen(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = load ptr, ptr %0, align 8, !tbaa !24
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %12, !prof !182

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
  %5 = load i8, ptr %4, align 4, !tbaa !177, !range !43, !noundef !72
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !19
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
  %19 = load i8, ptr %18, align 1, !tbaa !19
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !183

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %35

31:                                               ; preds = %23
  %32 = load ptr, ptr %0, align 8, !tbaa !184
  %33 = getelementptr inbounds nuw %struct.Entry, ptr %32, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  br label %191

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %37 = load i32, ptr %36, align 4, !tbaa !185
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i32, ptr %38, align 8, !tbaa !186
  %40 = icmp eq i32 %37, %39
  br i1 %40, label %41, label %145

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load i32, ptr %42, align 8, !tbaa !187
  %44 = zext i32 %43 to i64
  %45 = shl nuw nsw i64 %44, 1
  br label %46

46:                                               ; preds = %46, %41
  %47 = phi i64 [ 4, %41 ], [ %49, %46 ]
  %48 = icmp samesign ult i64 %47, %45
  %49 = shl nuw nsw i64 %47, 1
  br i1 %48, label %46, label %50, !llvm.loop !188

50:                                               ; preds = %46
  %51 = icmp samesign ugt i64 %47, 536870912
  br i1 %51, label %52, label %53

52:                                               ; preds = %50
  tail call fastcc void @out_of_memory() #58
  unreachable

53:                                               ; preds = %50
  %54 = load ptr, ptr %0, align 8, !tbaa !184
  %55 = shl nuw nsw i64 %47, 4
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %57 = load i8, ptr %56, align 1, !tbaa !181, !range !43, !noundef !72
  %58 = trunc nuw i8 %57 to i1
  %59 = tail call fastcc ptr @rt_alloc(i64 noundef %55, i1 noundef %58)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !189
  %62 = icmp samesign ult i64 %47, 9
  %63 = select i1 %62, i64 1, i64 3
  %64 = shl nuw nsw i64 %47, 2
  %65 = mul nuw nsw i64 %64, %63
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef false)
  %67 = icmp samesign ugt i64 %47, 8
  br i1 %67, label %68, label %71

68:                                               ; preds = %53
  %69 = getelementptr inbounds nuw i32, ptr %66, i64 %47
  %70 = shl nuw nsw i64 %47, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %69, i8 0, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %68, %53
  %72 = load i32, ptr %36, align 4, !tbaa !185
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %81

74:                                               ; preds = %71
  store ptr %59, ptr %0, align 8, !tbaa !184
  store ptr %66, ptr %60, align 8, !tbaa !189
  %75 = trunc nuw nsw i64 %47 to i32
  store i32 %75, ptr %38, align 8, !tbaa !186
  br label %143

76:                                               ; preds = %96
  store ptr %59, ptr %0, align 8, !tbaa !184
  store ptr %66, ptr %60, align 8, !tbaa !189
  %77 = trunc nuw nsw i64 %47 to i32
  store i32 %77, ptr %38, align 8, !tbaa !186
  store i32 %98, ptr %36, align 4, !tbaa !185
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
  %86 = load i32, ptr %85, align 4, !tbaa !6
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %96, label %88

88:                                               ; preds = %81
  %89 = zext i32 %84 to i64
  %90 = getelementptr inbounds nuw %struct.Entry, ptr %59, i64 %89
  %91 = getelementptr inbounds nuw %struct.Entry, ptr %54, i64 %83
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %90, ptr noundef nonnull align 8 dereferenceable(16) %91, i64 16, i1 false), !tbaa.struct !138
  %92 = load i32, ptr %85, align 4, !tbaa !6
  %93 = add i32 %84, 1
  %94 = getelementptr inbounds nuw i32, ptr %66, i64 %89
  store i32 %92, ptr %94, align 4, !tbaa !6
  %95 = load i32, ptr %36, align 4, !tbaa !185
  br label %96

96:                                               ; preds = %88, %81
  %97 = phi i32 [ %95, %88 ], [ %82, %81 ]
  %98 = phi i32 [ %93, %88 ], [ %84, %81 ]
  %99 = add nuw nsw i64 %83, 1
  %100 = zext i32 %97 to i64
  %101 = icmp samesign ult i64 %99, %100
  br i1 %101, label %81, label %76, !llvm.loop !190

102:                                              ; preds = %140
  %103 = load i32, ptr %38, align 8, !tbaa !186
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
  %116 = load i32, ptr %115, align 4, !tbaa !6
  %117 = getelementptr inbounds nuw %struct.Entry, ptr %59, i64 %106
  %118 = load i64, ptr %117, align 8, !tbaa !191
  %119 = load i8, ptr %4, align 4, !tbaa !177, !range !43, !noundef !72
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
  %130 = load i32, ptr %129, align 4, !tbaa !6
  %131 = icmp eq i32 %130, 0
  %132 = add i32 %126, %124
  br i1 %131, label %133, label %125, !llvm.loop !193

133:                                              ; preds = %125
  %134 = getelementptr inbounds nuw i32, ptr %112, i64 %128
  %135 = sub i32 0, %113
  %136 = and i32 %116, %135
  %137 = add nuw nsw i64 %106, 1
  %138 = trunc nuw i64 %137 to i32
  %139 = or i32 %136, %138
  store i32 %139, ptr %134, align 4, !tbaa !6
  br label %140

140:                                              ; preds = %133, %108
  %141 = phi i64 [ %109, %108 ], [ %137, %133 ]
  %142 = icmp eq i64 %141, %80
  br i1 %142, label %143, label %102, !llvm.loop !194

143:                                              ; preds = %140, %74, %76
  tail call fastcc void @give_back(ptr noundef %54)
  tail call fastcc void @give_back(ptr noundef %61)
  %144 = load i32, ptr %36, align 4, !tbaa !185
  br label %145

145:                                              ; preds = %143, %35
  %146 = phi i32 [ %144, %143 ], [ %37, %35 ]
  %147 = load ptr, ptr %0, align 8, !tbaa !184
  %148 = zext i32 %146 to i64
  %149 = getelementptr inbounds nuw %struct.Entry, ptr %147, i64 %148
  store i64 %1, ptr %149, align 8, !tbaa !20
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 8
  store i64 0, ptr %150, align 8, !tbaa !20
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %152 = load ptr, ptr %151, align 8, !tbaa !189
  %153 = getelementptr inbounds nuw i32, ptr %152, i64 %148
  store i32 %28, ptr %153, align 4, !tbaa !6
  %154 = load i32, ptr %36, align 4, !tbaa !185
  %155 = add i32 %154, 1
  store i32 %155, ptr %36, align 4, !tbaa !185
  %156 = load i32, ptr %38, align 8, !tbaa !186
  %157 = icmp ult i32 %156, 9
  br i1 %157, label %187, label %158

158:                                              ; preds = %145
  %159 = zext i32 %156 to i64
  %160 = getelementptr inbounds nuw i32, ptr %152, i64 %159
  %161 = shl i32 %156, 1
  %162 = add i32 %161, -1
  %163 = zext i32 %154 to i64
  %164 = getelementptr inbounds nuw i32, ptr %152, i64 %163
  %165 = load i32, ptr %164, align 4, !tbaa !6
  %166 = getelementptr inbounds nuw %struct.Entry, ptr %147, i64 %163
  %167 = load i64, ptr %166, align 8, !tbaa !191
  %168 = load i8, ptr %4, align 4, !tbaa !177, !range !43, !noundef !72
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
  %179 = load i32, ptr %178, align 4, !tbaa !6
  %180 = icmp eq i32 %179, 0
  %181 = add i32 %175, %173
  br i1 %180, label %182, label %174, !llvm.loop !193

182:                                              ; preds = %174
  %183 = getelementptr inbounds nuw i32, ptr %160, i64 %177
  %184 = sub i32 0, %161
  %185 = and i32 %165, %184
  %186 = or i32 %185, %155
  store i32 %186, ptr %183, align 4, !tbaa !6
  br label %187

187:                                              ; preds = %145, %182
  %188 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %189 = load i32, ptr %188, align 8, !tbaa !187
  %190 = add i32 %189, 1
  store i32 %190, ptr %188, align 8, !tbaa !187
  br label %191

191:                                              ; preds = %187, %31
  %192 = phi ptr [ %34, %31 ], [ %150, %187 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %192
}

; Function Attrs: inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2, ptr noundef nonnull writeonly captures(none) %3) unnamed_addr #29 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i32, ptr %5, align 8, !tbaa !187
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %142, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i32, ptr %9, align 8, !tbaa !186
  %11 = icmp ult i32 %10, 9
  br i1 %11, label %12, label %66

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %14 = load i32, ptr %13, align 4, !tbaa !185
  %15 = zext i32 %14 to i64
  %16 = icmp eq i32 %14, 0
  br i1 %16, label %142, label %17

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load ptr, ptr %18, align 8, !tbaa !189
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %21 = inttoptr i64 %1 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 2
  br label %24

24:                                               ; preds = %17, %63
  %25 = phi i64 [ 0, %17 ], [ %64, %63 ]
  %26 = getelementptr inbounds nuw i32, ptr %19, i64 %25
  %27 = load i32, ptr %26, align 4, !tbaa !6
  %28 = icmp eq i32 %27, %2
  br i1 %28, label %29, label %63

29:                                               ; preds = %24
  %30 = load ptr, ptr %0, align 8, !tbaa !184
  %31 = getelementptr inbounds nuw %struct.Entry, ptr %30, i64 %25
  %32 = load i64, ptr %31, align 8, !tbaa !191
  %33 = icmp eq i64 %32, %1
  br i1 %33, label %142, label %34

34:                                               ; preds = %29
  %35 = load i8, ptr %20, align 4, !tbaa !177, !range !43, !noundef !72
  %36 = trunc nuw i8 %35 to i1
  br i1 %36, label %37, label %63

37:                                               ; preds = %34
  %38 = inttoptr i64 %32 to ptr
  %39 = load i8, ptr %38, align 1, !tbaa !19
  %40 = zext i8 %39 to i32
  %41 = load i8, ptr %21, align 1, !tbaa !19
  %42 = zext i8 %41 to i32
  %43 = sub nsw i32 %40, %42
  %44 = icmp ne i32 %43, 0
  %45 = icmp eq i8 %41, 0
  %46 = or i1 %45, %44
  br i1 %46, label %60, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %38, i64 1
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = zext i8 %49 to i32
  %51 = load i8, ptr %22, align 1, !tbaa !19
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
  br i1 %65, label %142, label %24, !llvm.loop !195

66:                                               ; preds = %8
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %68 = load ptr, ptr %67, align 8, !tbaa !189
  %69 = zext i32 %10 to i64
  %70 = getelementptr inbounds nuw i32, ptr %68, i64 %69
  %71 = shl i32 %10, 1
  %72 = add i32 %71, -1
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %74 = load i8, ptr %73, align 4, !tbaa !177, !range !43, !noundef !72
  %75 = trunc nuw i8 %74 to i1
  %76 = lshr i32 %2, 1
  %77 = trunc i64 %1 to i32
  %78 = select i1 %75, i32 %76, i32 %77
  %79 = select i1 %75, i32 1, i32 %2
  %80 = and i32 %78, %72
  %81 = zext i32 %80 to i64
  %82 = getelementptr inbounds nuw i32, ptr %70, i64 %81
  %83 = load i32, ptr %82, align 4, !tbaa !6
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
  %103 = load ptr, ptr %0, align 8, !tbaa !184
  %104 = getelementptr inbounds nuw %struct.Entry, ptr %103, i64 %102
  %105 = load i64, ptr %104, align 8, !tbaa !191
  %106 = icmp eq i64 %105, %1
  br i1 %106, label %134, label %107

107:                                              ; preds = %100
  br i1 %75, label %108, label %135

108:                                              ; preds = %107
  %109 = inttoptr i64 %105 to ptr
  %110 = load i8, ptr %109, align 1, !tbaa !19
  %111 = zext i8 %110 to i32
  %112 = load i8, ptr %87, align 1, !tbaa !19
  %113 = zext i8 %112 to i32
  %114 = sub nsw i32 %111, %113
  %115 = icmp ne i32 %114, 0
  %116 = icmp eq i8 %112, 0
  %117 = or i1 %116, %115
  br i1 %117, label %131, label %118

118:                                              ; preds = %108
  %119 = getelementptr inbounds nuw i8, ptr %109, i64 1
  %120 = load i8, ptr %119, align 1, !tbaa !19
  %121 = zext i8 %120 to i32
  %122 = load i8, ptr %88, align 1, !tbaa !19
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
  store i32 %92, ptr %3, align 4, !tbaa !6
  br label %142

135:                                              ; preds = %107, %90, %97, %131
  %136 = add i32 %93, %79
  %137 = and i32 %136, %72
  %138 = zext i32 %137 to i64
  %139 = getelementptr inbounds nuw i32, ptr %70, i64 %138
  %140 = load i32, ptr %139, align 4, !tbaa !6
  %141 = icmp eq i32 %140, 0
  br i1 %141, label %142, label %90

142:                                              ; preds = %135, %63, %60, %29, %66, %12, %134, %4
  %143 = phi i64 [ -1, %4 ], [ -1, %12 ], [ %102, %134 ], [ %25, %29 ], [ -1, %66 ], [ %25, %60 ], [ -1, %63 ], [ -1, %135 ]
  ret i64 %143
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_list(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %5 = load i64, ptr %4, align 8, !tbaa !20
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %13

7:                                                ; preds = %3
  %8 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %2, ptr %9, align 8, !tbaa !110
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 0, ptr %10, align 8, !tbaa !114
  %11 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %12 = ptrtoint ptr %8 to i64
  store i64 %12, ptr %11, align 8, !tbaa !20
  br label %13

13:                                               ; preds = %7, %3
  %14 = phi i64 [ %5, %3 ], [ %12, %7 ]
  %15 = inttoptr i64 %14 to ptr
  ret ptr %15
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_map(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %6 = load i64, ptr %5, align 8, !tbaa !20
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %4
  %9 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %10 = icmp ne i64 %2, 0
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 28
  %12 = zext i1 %10 to i8
  store i8 %12, ptr %11, align 4, !tbaa !177
  %13 = icmp ne i64 %3, 0
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 29
  %15 = zext i1 %13 to i8
  store i8 %15, ptr %14, align 1, !tbaa !181
  %16 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %17 = ptrtoint ptr %9 to i64
  store i64 %17, ptr %16, align 8, !tbaa !20
  br label %18

18:                                               ; preds = %8, %4
  %19 = phi i64 [ %6, %4 ], [ %17, %8 ]
  %20 = inttoptr i64 %19 to ptr
  ret ptr %20
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #30 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %82, label %4

4:                                                ; preds = %2
  %5 = load i8, ptr %1, align 1, !tbaa !19
  switch i8 %5, label %82 [
    i8 91, label %6
    i8 123, label %44
  ]

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  switch i8 %8, label %82 [
    i8 91, label %9
    i8 123, label %9
  ]

9:                                                ; preds = %6, %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !115
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %82, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %15

15:                                               ; preds = %13, %38
  %16 = phi i64 [ 0, %13 ], [ %41, %38 ]
  %17 = load i64, ptr %14, align 8, !tbaa !110
  %18 = icmp ult i64 %17, 2
  br i1 %18, label %19, label %23

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8, !tbaa !113
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %16
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %38

23:                                               ; preds = %15
  %24 = icmp eq i64 %17, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %24, label %26, label %30

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i32, ptr %25, i64 %16
  %28 = load i32, ptr %27, align 4, !tbaa !6
  %29 = sext i32 %28 to i64
  br label %38

30:                                               ; preds = %23
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 %16
  %32 = load i8, ptr %31, align 1, !tbaa !19
  %33 = icmp eq i64 %17, 3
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
  %42 = load i64, ptr %10, align 8, !tbaa !115
  %43 = icmp ult i64 %41, %42
  br i1 %43, label %15, label %82, !llvm.loop !196

44:                                               ; preds = %4
  %45 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.24, i64 noundef 6) #62
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %53

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i32, ptr %48, align 8, !tbaa !187
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %53

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 28
  store i8 1, ptr %52, align 4, !tbaa !177
  br label %53

53:                                               ; preds = %51, %47, %44
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #62
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 2
  %56 = load i8, ptr %55, align 1, !tbaa !19
  switch i8 %56, label %82 [
    i8 91, label %57
    i8 123, label %57
  ]

57:                                               ; preds = %53, %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %59 = load i32, ptr %58, align 4, !tbaa !185
  %60 = icmp eq i32 %59, 0
  br i1 %60, label %82, label %61

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %63

63:                                               ; preds = %61, %77
  %64 = phi i32 [ %59, %61 ], [ %78, %77 ]
  %65 = phi i64 [ 0, %61 ], [ %79, %77 ]
  %66 = load ptr, ptr %62, align 8, !tbaa !189
  %67 = getelementptr inbounds nuw i32, ptr %66, i64 %65
  %68 = load i32, ptr %67, align 4, !tbaa !6
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %77, label %70

70:                                               ; preds = %63
  %71 = load ptr, ptr %0, align 8, !tbaa !184
  %72 = getelementptr inbounds nuw %struct.Entry, ptr %71, i64 %65
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !197
  %75 = inttoptr i64 %74 to ptr
  tail call void @rt_text_keys(ptr noundef %75, ptr noundef nonnull %55)
  %76 = load i32, ptr %58, align 4, !tbaa !185
  br label %77

77:                                               ; preds = %63, %70
  %78 = phi i32 [ %64, %63 ], [ %76, %70 ]
  %79 = add nuw nsw i64 %65, 1
  %80 = zext i32 %78 to i64
  %81 = icmp samesign ult i64 %79, %80
  br i1 %81, label %63, label %82, !llvm.loop !198

82:                                               ; preds = %77, %38, %57, %9, %53, %4, %6, %2
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !20
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -1, 4294967295) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #31 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !177, !range !43, !noundef !72
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !19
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
  %19 = load i8, ptr %18, align 1, !tbaa !19
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !183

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %29
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_map_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !177, !range !43, !noundef !72
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %8, label %22

8:                                                ; preds = %3
  %9 = inttoptr i64 %1 to ptr
  %10 = load i8, ptr %9, align 1, !tbaa !19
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
  %20 = load i8, ptr %19, align 1, !tbaa !19
  %21 = icmp eq i8 %20, 0
  br i1 %21, label %24, label %12, !llvm.loop !183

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
  tail call void @rt_fail(ptr noundef %42, i32 noundef %2) #58
  unreachable

43:                                               ; preds = %24
  %44 = load ptr, ptr %0, align 8, !tbaa !184
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %30
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !197
  ret i64 %47
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #31 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !177, !range !43, !noundef !72
  %7 = trunc nuw i8 %6 to i1
  br i1 %7, label %8, label %22

8:                                                ; preds = %3
  %9 = inttoptr i64 %1 to ptr
  %10 = load i8, ptr %9, align 1, !tbaa !19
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
  %20 = load i8, ptr %19, align 1, !tbaa !19
  %21 = icmp eq i8 %20, 0
  br i1 %21, label %24, label %12, !llvm.loop !183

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %37, label %32

32:                                               ; preds = %24
  %33 = load ptr, ptr %0, align 8, !tbaa !184
  %34 = getelementptr inbounds nuw %struct.Entry, ptr %33, i64 %30
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !197
  br label %37

37:                                               ; preds = %24, %32
  %38 = phi i64 [ %36, %32 ], [ %2, %24 ]
  ret i64 %38
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !177, !range !43, !noundef !72
  %6 = trunc nuw i8 %5 to i1
  br i1 %6, label %7, label %21

7:                                                ; preds = %2
  %8 = inttoptr i64 %1 to ptr
  %9 = load i8, ptr %8, align 1, !tbaa !19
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
  %19 = load i8, ptr %18, align 1, !tbaa !19
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %23, label %11, !llvm.loop !183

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
  %33 = load i32, ptr %32, align 8, !tbaa !186
  %34 = icmp ugt i32 %33, 8
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %36 = load ptr, ptr %35, align 8, !tbaa !189
  br i1 %34, label %37, label %43

37:                                               ; preds = %31
  %38 = zext i32 %33 to i64
  %39 = getelementptr inbounds nuw i32, ptr %36, i64 %38
  %40 = load i32, ptr %3, align 4, !tbaa !6
  %41 = zext i32 %40 to i64
  %42 = getelementptr inbounds nuw i32, ptr %39, i64 %41
  store i32 -2147483648, ptr %42, align 4, !tbaa !6
  br label %43

43:                                               ; preds = %31, %37
  %44 = load ptr, ptr %0, align 8, !tbaa !184
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %29
  %46 = getelementptr inbounds nuw i32, ptr %36, i64 %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %45, i8 0, i64 16, i1 false)
  store i32 0, ptr %46, align 4, !tbaa !6
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %48 = load i32, ptr %47, align 8, !tbaa !187
  %49 = add i32 %48, -1
  store i32 %49, ptr %47, align 8, !tbaa !187
  br label %50

50:                                               ; preds = %23, %43
  %51 = phi i64 [ 1, %43 ], [ 0, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %51
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i8, ptr %2, align 4, !tbaa !177, !range !43, !noundef !72
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %5 = load i8, ptr %4, align 1, !tbaa !181, !range !43, !noundef !72
  %6 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28
  store i8 %3, ptr %7, align 4, !tbaa !177
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 29
  store i8 %5, ptr %8, align 1, !tbaa !181
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %10 = load i32, ptr %9, align 4, !tbaa !185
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
  %18 = load ptr, ptr %13, align 8, !tbaa !189
  %19 = getelementptr inbounds nuw i32, ptr %18, i64 %17
  %20 = load i32, ptr %19, align 4, !tbaa !6
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %30, label %22

22:                                               ; preds = %15
  %23 = load ptr, ptr %0, align 8, !tbaa !184
  %24 = getelementptr inbounds nuw %struct.Entry, ptr %23, i64 %17
  %25 = load i64, ptr %24, align 8, !tbaa !191
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load i64, ptr %26, align 8, !tbaa !197
  %28 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %25)
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i32, ptr %9, align 4, !tbaa !185
  br label %30

30:                                               ; preds = %15, %22
  %31 = phi i32 [ %16, %15 ], [ %29, %22 ]
  %32 = add nuw nsw i64 %17, 1
  %33 = zext i32 %31 to i64
  %34 = icmp samesign ult i64 %32, %33
  br i1 %34, label %15, label %14, !llvm.loop !199
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 4294967296) i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !187
  %4 = zext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #28 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %4 = load i32, ptr %3, align 4, !tbaa !185
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %18

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !189
  br label %10

10:                                               ; preds = %7, %15
  %11 = phi i64 [ %1, %7 ], [ %16, %15 ]
  %12 = getelementptr inbounds i32, ptr %9, i64 %11
  %13 = load i32, ptr %12, align 4, !tbaa !6
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %10
  %16 = add i64 %11, 1
  %17 = icmp eq i64 %16, %5
  br i1 %17, label %18, label %10, !llvm.loop !200

18:                                               ; preds = %10, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %11, %10 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = load ptr, ptr %0, align 8, !tbaa !184
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !191
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = load ptr, ptr %0, align 8, !tbaa !184
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !197
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !187
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !177, !range !43, !noundef !72
  %7 = trunc nuw i8 %6 to i1
  %8 = select i1 %7, i64 1, i64 2
  %9 = select i1 %7, i64 3, i64 2
  %10 = shl nuw nsw i64 %4, %9
  %11 = icmp ne i32 %3, 0
  %12 = icmp samesign ult i64 %10, 65
  %13 = select i1 %11, i1 %12, i1 false
  br i1 %13, label %14, label %19

14:                                               ; preds = %1
  %15 = add nuw nsw i64 %10, 32
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %8, ptr %17, align 8, !tbaa !110
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !113
  br label %25

19:                                               ; preds = %1
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %8, ptr %21, align 8, !tbaa !110
  %22 = icmp eq i32 %3, 0
  br i1 %22, label %25, label %23

23:                                               ; preds = %19
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef %7)
  store ptr %24, ptr %20, align 8, !tbaa !113
  br label %25

25:                                               ; preds = %14, %19, %23
  %26 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store i64 %4, ptr %27, align 8, !tbaa !114
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %29 = load i32, ptr %28, align 4, !tbaa !185
  %30 = icmp eq i32 %29, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 24
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 8
  br label %36

35:                                               ; preds = %67, %25
  ret ptr %26

36:                                               ; preds = %31, %67
  %37 = phi i64 [ 0, %31 ], [ %68, %67 ]
  %38 = load ptr, ptr %32, align 8, !tbaa !189
  %39 = getelementptr inbounds nuw i32, ptr %38, i64 %37
  %40 = load i32, ptr %39, align 4, !tbaa !6
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %67, label %42

42:                                               ; preds = %36
  %43 = load ptr, ptr %0, align 8, !tbaa !184
  %44 = getelementptr inbounds nuw %struct.Entry, ptr %43, i64 %37
  %45 = load i64, ptr %44, align 8, !tbaa !191
  %46 = load i64, ptr %33, align 8, !tbaa !110
  %47 = icmp ne i64 %46, 2
  %48 = add i64 %45, 2147483648
  %49 = icmp ult i64 %48, 4294967296
  %50 = select i1 %47, i1 true, i1 %49
  br i1 %50, label %53, label %51

51:                                               ; preds = %42
  tail call fastcc void @widen(ptr noundef nonnull %26, i64 noundef %45)
  %52 = load i64, ptr %33, align 8, !tbaa !110
  br label %53

53:                                               ; preds = %51, %42
  %54 = phi i64 [ %52, %51 ], [ %46, %42 ]
  %55 = icmp eq i64 %54, 2
  br i1 %55, label %56, label %62

56:                                               ; preds = %53
  %57 = trunc i64 %45 to i32
  %58 = load ptr, ptr %26, align 8, !tbaa !113
  %59 = load i64, ptr %34, align 8, !tbaa !115
  %60 = add i64 %59, 1
  store i64 %60, ptr %34, align 8, !tbaa !115
  %61 = getelementptr inbounds nuw i32, ptr %58, i64 %59
  store i32 %57, ptr %61, align 4, !tbaa !6
  br label %67

62:                                               ; preds = %53
  %63 = load ptr, ptr %26, align 8, !tbaa !113
  %64 = load i64, ptr %34, align 8, !tbaa !115
  %65 = add i64 %64, 1
  store i64 %65, ptr %34, align 8, !tbaa !115
  %66 = getelementptr inbounds nuw i64, ptr %63, i64 %64
  store i64 %45, ptr %66, align 8, !tbaa !20
  br label %67

67:                                               ; preds = %56, %62, %36
  %68 = add nuw nsw i64 %37, 1
  %69 = load i32, ptr %28, align 4, !tbaa !185
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %36, label %35, !llvm.loop !201
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !187
  %5 = zext i32 %4 to i64
  %6 = icmp ult i64 %1, 2
  %7 = icmp eq i64 %1, 2
  %8 = select i1 %7, i64 2, i64 0
  %9 = select i1 %6, i64 3, i64 %8
  %10 = shl nuw nsw i64 %5, %9
  %11 = icmp ne i32 %4, 0
  %12 = icmp samesign ult i64 %10, 65
  %13 = select i1 %11, i1 %12, i1 false
  br i1 %13, label %14, label %19

14:                                               ; preds = %2
  %15 = add nuw nsw i64 %10, 32
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %1, ptr %17, align 8, !tbaa !110
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !113
  br label %26

19:                                               ; preds = %2
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !110
  %22 = icmp eq i32 %4, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef %24)
  store ptr %25, ptr %20, align 8, !tbaa !113
  br label %26

26:                                               ; preds = %14, %19, %23
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %5, ptr %28, align 8, !tbaa !114
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %30 = load i32, ptr %29, align 4, !tbaa !185
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %51, label %32

32:                                               ; preds = %26
  %33 = zext i32 %30 to i64
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %35 = getelementptr inbounds nuw i8, ptr %27, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 8
  br label %37

37:                                               ; preds = %32, %102
  %38 = phi i64 [ %33, %32 ], [ %107, %102 ]
  %39 = phi i64 [ 0, %32 ], [ %105, %102 ]
  %40 = load ptr, ptr %34, align 8, !tbaa !189
  br label %41

41:                                               ; preds = %46, %37
  %42 = phi i64 [ %39, %37 ], [ %47, %46 ]
  %43 = getelementptr inbounds i32, ptr %40, i64 %42
  %44 = load i32, ptr %43, align 4, !tbaa !6
  %45 = icmp eq i32 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %41
  %47 = add i64 %42, 1
  %48 = icmp eq i64 %47, %38
  br i1 %48, label %51, label %41, !llvm.loop !200

49:                                               ; preds = %41
  %50 = icmp sgt i64 %42, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %102, %46, %26
  ret ptr %27

52:                                               ; preds = %49
  %53 = load ptr, ptr %0, align 8, !tbaa !184
  %54 = getelementptr inbounds nuw %struct.Entry, ptr %53, i64 %42
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %56 = load i64, ptr %55, align 8, !tbaa !197
  %57 = load i64, ptr %35, align 8, !tbaa !110
  %58 = icmp ult i64 %57, 2
  br i1 %58, label %74, label %59

59:                                               ; preds = %52
  switch i64 %57, label %62 [
    i64 2, label %70
    i64 3, label %60
  ]

60:                                               ; preds = %59
  %61 = icmp ult i64 %56, 256
  br i1 %61, label %74, label %73

62:                                               ; preds = %59
  %63 = inttoptr i64 %56 to ptr
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %73, label %66

66:                                               ; preds = %62
  %67 = getelementptr inbounds nuw i8, ptr %63, i64 1
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %74, label %73

70:                                               ; preds = %59
  %71 = add i64 %56, 2147483648
  %72 = icmp ult i64 %71, 4294967296
  br i1 %72, label %74, label %73

73:                                               ; preds = %70, %66, %62, %60
  tail call fastcc void @widen(ptr noundef nonnull %27, i64 noundef %56)
  br label %74

74:                                               ; preds = %73, %70, %66, %60, %52
  %75 = load i64, ptr %36, align 8, !tbaa !115
  %76 = load i64, ptr %28, align 8, !tbaa !114
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %27)
  %79 = load i64, ptr %36, align 8, !tbaa !115
  br label %80

80:                                               ; preds = %78, %74
  %81 = phi i64 [ %79, %78 ], [ %75, %74 ]
  %82 = load i64, ptr %35, align 8, !tbaa !110
  %83 = icmp ult i64 %82, 2
  br i1 %83, label %84, label %87

84:                                               ; preds = %80
  %85 = load ptr, ptr %27, align 8, !tbaa !113
  %86 = getelementptr inbounds i64, ptr %85, i64 %81
  store i64 %56, ptr %86, align 8, !tbaa !20
  br label %102

87:                                               ; preds = %80
  switch i64 %82, label %94 [
    i64 2, label %88
    i64 3, label %92
  ]

88:                                               ; preds = %87
  %89 = trunc i64 %56 to i32
  %90 = load ptr, ptr %27, align 8, !tbaa !113
  %91 = getelementptr inbounds i32, ptr %90, i64 %81
  store i32 %89, ptr %91, align 4, !tbaa !6
  br label %102

92:                                               ; preds = %87
  %93 = trunc i64 %56 to i8
  br label %97

94:                                               ; preds = %87
  %95 = inttoptr i64 %56 to ptr
  %96 = load i8, ptr %95, align 1, !tbaa !19
  br label %97

97:                                               ; preds = %94, %92
  %98 = phi i8 [ %93, %92 ], [ %96, %94 ]
  %99 = load ptr, ptr %27, align 8, !tbaa !113
  %100 = getelementptr inbounds i8, ptr %99, i64 %81
  store i8 %98, ptr %100, align 1, !tbaa !19
  %101 = load i64, ptr %36, align 8, !tbaa !115
  br label %102

102:                                              ; preds = %84, %88, %97
  %103 = phi i64 [ %81, %84 ], [ %81, %88 ], [ %101, %97 ]
  %104 = add i64 %103, 1
  store i64 %104, ptr %36, align 8, !tbaa !115
  %105 = add nuw nsw i64 %42, 1
  %106 = load i32, ptr %29, align 4, !tbaa !185
  %107 = zext i32 %106 to i64
  %108 = icmp samesign ult i64 %105, %107
  br i1 %108, label %37, label %51, !llvm.loop !202
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %1, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !177
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 29
  store i8 %6, ptr %7, align 1, !tbaa !181
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !115
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %14

13:                                               ; preds = %37, %2
  ret ptr %3

14:                                               ; preds = %11, %37
  %15 = phi i64 [ 0, %11 ], [ %42, %37 ]
  %16 = load i64, ptr %12, align 8, !tbaa !110
  %17 = icmp ult i64 %16, 2
  br i1 %17, label %18, label %22

18:                                               ; preds = %14
  %19 = load ptr, ptr %0, align 8, !tbaa !113
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %15
  %21 = load i64, ptr %20, align 8, !tbaa !20
  br label %37

22:                                               ; preds = %14
  %23 = icmp eq i64 %16, 2
  %24 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %23, label %25, label %29

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i32, ptr %24, i64 %15
  %27 = load i32, ptr %26, align 4, !tbaa !6
  %28 = sext i32 %27 to i64
  br label %37

29:                                               ; preds = %22
  %30 = getelementptr inbounds nuw i8, ptr %24, i64 %15
  %31 = load i8, ptr %30, align 1, !tbaa !19
  %32 = icmp eq i64 %16, 3
  %33 = zext i8 %31 to i64
  %34 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %33
  %35 = ptrtoint ptr %34 to i64
  %36 = select i1 %32, i64 %33, i64 %35
  br label %37

37:                                               ; preds = %18, %25, %29
  %38 = phi i64 [ %21, %18 ], [ %28, %25 ], [ %36, %29 ]
  %39 = tail call ptr @rt_map_place(ptr noundef %3, i64 noundef %38)
  %40 = load i64, ptr %39, align 8, !tbaa !20
  %41 = add nsw i64 %40, 1
  store i64 %41, ptr %39, align 8, !tbaa !20
  %42 = add nuw nsw i64 %15, 1
  %43 = load i64, ptr %8, align 8, !tbaa !115
  %44 = icmp ult i64 %42, %43
  br i1 %44, label %14, label %13, !llvm.loop !203
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_flat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 %1, ptr %4, align 8, !tbaa !110
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %5, align 8, !tbaa !114
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !115
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %12

11:                                               ; preds = %35, %2
  ret ptr %3

12:                                               ; preds = %9, %35
  %13 = phi i64 [ 0, %9 ], [ %38, %35 ]
  %14 = load i64, ptr %10, align 8, !tbaa !110
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !113
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %21, label %23, label %27

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i32, ptr %22, i64 %13
  %25 = load i32, ptr %24, align 4, !tbaa !6
  %26 = sext i32 %25 to i64
  br label %35

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 %13
  %29 = load i8, ptr %28, align 1, !tbaa !19
  %30 = icmp eq i64 %14, 3
  %31 = zext i8 %29 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %30, i64 %31, i64 %33
  br label %35

35:                                               ; preds = %16, %23, %27
  %36 = phi i64 [ %19, %16 ], [ %26, %23 ], [ %34, %27 ]
  %37 = inttoptr i64 %36 to ptr
  tail call void @rt_list_add_all(ptr noundef %3, ptr noundef %37)
  %38 = add nuw nsw i64 %13, 1
  %39 = load i64, ptr %6, align 8, !tbaa !115
  %40 = icmp ult i64 %38, %39
  br i1 %40, label %12, label %11, !llvm.loop !204
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_chunks(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.27, i32 noundef %2) #58
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %8, align 8, !tbaa !118
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !115
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %15

14:                                               ; preds = %28, %6
  ret ptr %7

15:                                               ; preds = %12, %28
  %16 = phi i64 [ 0, %12 ], [ %20, %28 ]
  %17 = sub nsw i64 %10, %16
  %18 = icmp slt i64 %1, %17
  %19 = add nuw nsw i64 %16, %1
  %20 = select i1 %18, i64 %19, i64 %10
  %21 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef %16, i64 noundef %20)
  %22 = ptrtoint ptr %21 to i64
  %23 = load i64, ptr %13, align 8, !tbaa !115
  %24 = load i64, ptr %8, align 8, !tbaa !114
  %25 = icmp eq i64 %23, %24
  br i1 %25, label %26, label %28

26:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %7)
  %27 = load i64, ptr %13, align 8, !tbaa !115
  br label %28

28:                                               ; preds = %15, %26
  %29 = phi i64 [ %27, %26 ], [ %23, %15 ]
  %30 = load ptr, ptr %7, align 8, !tbaa !113
  %31 = add i64 %29, 1
  store i64 %31, ptr %13, align 8, !tbaa !115
  %32 = getelementptr inbounds nuw i64, ptr %30, i64 %29
  store i64 %22, ptr %32, align 8, !tbaa !20
  %33 = icmp slt i64 %20, %10
  br i1 %33, label %15, label %14, !llvm.loop !205
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_by(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = icmp ne i64 %2, 0
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %8 = zext i1 %6 to i8
  store i8 %8, ptr %7, align 4, !tbaa !177
  %9 = icmp ne i64 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 29
  %11 = zext i1 %9 to i8
  store i8 %11, ptr %10, align 1, !tbaa !181
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !115
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %18, label %15

15:                                               ; preds = %4
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %19

18:                                               ; preds = %65, %4
  ret ptr %5

19:                                               ; preds = %15, %65
  %20 = phi i64 [ 0, %15 ], [ %68, %65 ]
  %21 = load i64, ptr %16, align 8, !tbaa !110
  %22 = icmp ult i64 %21, 2
  br i1 %22, label %23, label %27

23:                                               ; preds = %19
  %24 = load ptr, ptr %1, align 8, !tbaa !113
  %25 = getelementptr inbounds nuw i64, ptr %24, i64 %20
  %26 = load i64, ptr %25, align 8, !tbaa !20
  br label %42

27:                                               ; preds = %19
  %28 = icmp eq i64 %21, 2
  %29 = load ptr, ptr %1, align 8, !tbaa !113
  br i1 %28, label %30, label %34

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i32, ptr %29, i64 %20
  %32 = load i32, ptr %31, align 4, !tbaa !6
  %33 = sext i32 %32 to i64
  br label %42

34:                                               ; preds = %27
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 %20
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = icmp eq i64 %21, 3
  %38 = zext i8 %36 to i64
  %39 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %38
  %40 = ptrtoint ptr %39 to i64
  %41 = select i1 %37, i64 %38, i64 %40
  br label %42

42:                                               ; preds = %23, %30, %34
  %43 = phi i64 [ %26, %23 ], [ %33, %30 ], [ %41, %34 ]
  %44 = load i64, ptr %17, align 8, !tbaa !110
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %42
  %47 = load ptr, ptr %0, align 8, !tbaa !113
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %20
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %42
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %51, label %53, label %57

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i32, ptr %52, i64 %20
  %55 = load i32, ptr %54, align 4, !tbaa !6
  %56 = sext i32 %55 to i64
  br label %65

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr %52, i64 %20
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = icmp eq i64 %44, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %65

65:                                               ; preds = %46, %53, %57
  %66 = phi i64 [ %49, %46 ], [ %56, %53 ], [ %64, %57 ]
  %67 = tail call ptr @rt_map_place(ptr noundef %5, i64 noundef %43)
  store i64 %66, ptr %67, align 8, !tbaa !20
  %68 = add nuw nsw i64 %20, 1
  %69 = load i64, ptr %12, align 8, !tbaa !115
  %70 = icmp ult i64 %68, %69
  br i1 %70, label %19, label %18, !llvm.loop !206
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = icmp ne i64 %2, 0
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %7 = zext i1 %5 to i8
  store i8 %7, ptr %6, align 4, !tbaa !177
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 29
  store i8 1, ptr %8, align 1, !tbaa !181
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !115
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %16

15:                                               ; preds = %124, %3
  ret ptr %4

16:                                               ; preds = %12, %124
  %17 = phi i64 [ 0, %12 ], [ %127, %124 ]
  %18 = load i64, ptr %13, align 8, !tbaa !110
  %19 = icmp ult i64 %18, 2
  br i1 %19, label %20, label %24

20:                                               ; preds = %16
  %21 = load ptr, ptr %1, align 8, !tbaa !113
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !20
  br label %39

24:                                               ; preds = %16
  %25 = icmp eq i64 %18, 2
  %26 = load ptr, ptr %1, align 8, !tbaa !113
  br i1 %25, label %27, label %31

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i32, ptr %26, i64 %17
  %29 = load i32, ptr %28, align 4, !tbaa !6
  %30 = sext i32 %29 to i64
  br label %39

31:                                               ; preds = %24
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 %17
  %33 = load i8, ptr %32, align 1, !tbaa !19
  %34 = icmp eq i64 %18, 3
  %35 = zext i8 %33 to i64
  %36 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %35
  %37 = ptrtoint ptr %36 to i64
  %38 = select i1 %34, i64 %35, i64 %37
  br label %39

39:                                               ; preds = %20, %27, %31
  %40 = phi i64 [ %23, %20 ], [ %30, %27 ], [ %38, %31 ]
  %41 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %40)
  %42 = load i64, ptr %41, align 8, !tbaa !20
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %44, label %50

44:                                               ; preds = %39
  %45 = load i64, ptr %14, align 8, !tbaa !110
  %46 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 24
  store i64 %45, ptr %47, align 8, !tbaa !110
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store i64 0, ptr %48, align 8, !tbaa !114
  %49 = ptrtoint ptr %46 to i64
  store i64 %49, ptr %41, align 8, !tbaa !20
  br label %50

50:                                               ; preds = %44, %39
  %51 = phi i64 [ %49, %44 ], [ %42, %39 ]
  %52 = inttoptr i64 %51 to ptr
  %53 = load i64, ptr %14, align 8, !tbaa !110
  %54 = icmp ult i64 %53, 2
  br i1 %54, label %55, label %59

55:                                               ; preds = %50
  %56 = load ptr, ptr %0, align 8, !tbaa !113
  %57 = getelementptr inbounds nuw i64, ptr %56, i64 %17
  %58 = load i64, ptr %57, align 8, !tbaa !20
  br label %74

59:                                               ; preds = %50
  %60 = icmp eq i64 %53, 2
  %61 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %60, label %62, label %66

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i32, ptr %61, i64 %17
  %64 = load i32, ptr %63, align 4, !tbaa !6
  %65 = sext i32 %64 to i64
  br label %74

66:                                               ; preds = %59
  %67 = getelementptr inbounds nuw i8, ptr %61, i64 %17
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i64 %53, 3
  %70 = zext i8 %68 to i64
  %71 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %70
  %72 = ptrtoint ptr %71 to i64
  %73 = select i1 %69, i64 %70, i64 %72
  br label %74

74:                                               ; preds = %55, %62, %66
  %75 = phi i64 [ %58, %55 ], [ %65, %62 ], [ %73, %66 ]
  %76 = getelementptr inbounds nuw i8, ptr %52, i64 24
  %77 = load i64, ptr %76, align 8, !tbaa !110
  %78 = icmp ult i64 %77, 2
  br i1 %78, label %94, label %79

79:                                               ; preds = %74
  switch i64 %77, label %82 [
    i64 2, label %90
    i64 3, label %80
  ]

80:                                               ; preds = %79
  %81 = icmp ult i64 %75, 256
  br i1 %81, label %94, label %93

82:                                               ; preds = %79
  %83 = inttoptr i64 %75 to ptr
  %84 = load i8, ptr %83, align 1, !tbaa !19
  %85 = icmp eq i8 %84, 0
  br i1 %85, label %93, label %86

86:                                               ; preds = %82
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 1
  %88 = load i8, ptr %87, align 1, !tbaa !19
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
  %96 = load i64, ptr %95, align 8, !tbaa !115
  %97 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %98 = load i64, ptr %97, align 8, !tbaa !114
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %94
  tail call fastcc void @grow(ptr noundef nonnull %52)
  %101 = load i64, ptr %95, align 8, !tbaa !115
  br label %102

102:                                              ; preds = %100, %94
  %103 = phi i64 [ %101, %100 ], [ %96, %94 ]
  %104 = load i64, ptr %76, align 8, !tbaa !110
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %52, align 8, !tbaa !113
  %108 = getelementptr inbounds i64, ptr %107, i64 %103
  store i64 %75, ptr %108, align 8, !tbaa !20
  br label %124

109:                                              ; preds = %102
  switch i64 %104, label %116 [
    i64 2, label %110
    i64 3, label %114
  ]

110:                                              ; preds = %109
  %111 = trunc i64 %75 to i32
  %112 = load ptr, ptr %52, align 8, !tbaa !113
  %113 = getelementptr inbounds i32, ptr %112, i64 %103
  store i32 %111, ptr %113, align 4, !tbaa !6
  br label %124

114:                                              ; preds = %109
  %115 = trunc i64 %75 to i8
  br label %119

116:                                              ; preds = %109
  %117 = inttoptr i64 %75 to ptr
  %118 = load i8, ptr %117, align 1, !tbaa !19
  br label %119

119:                                              ; preds = %116, %114
  %120 = phi i8 [ %115, %114 ], [ %118, %116 ]
  %121 = load ptr, ptr %52, align 8, !tbaa !113
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %95, align 8, !tbaa !115
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %95, align 8, !tbaa !115
  %127 = add nuw nsw i64 %17, 1
  %128 = load i64, ptr %9, align 8, !tbaa !115
  %129 = icmp ult i64 %127, %128
  br i1 %129, label %16, label %15, !llvm.loop !207
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %4 = load i8, ptr %3, align 4, !tbaa !177, !range !43, !noundef !72
  %5 = trunc nuw i8 %4 to i1
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !110
  %9 = icmp eq i64 %8, 1
  br label %10

10:                                               ; preds = %6, %2
  %11 = phi i1 [ true, %2 ], [ %9, %6 ]
  %12 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 28
  store i8 %4, ptr %13, align 4, !tbaa !177
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 29
  %15 = zext i1 %11 to i8
  store i8 %15, ptr %14, align 1, !tbaa !181
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %17 = load i32, ptr %16, align 4, !tbaa !185
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %38, label %19

19:                                               ; preds = %10
  %20 = zext i32 %17 to i64
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 24
  br label %23

23:                                               ; preds = %19, %65
  %24 = phi i64 [ %20, %19 ], [ %70, %65 ]
  %25 = phi i64 [ 0, %19 ], [ %68, %65 ]
  %26 = phi i64 [ 0, %19 ], [ %43, %65 ]
  %27 = load ptr, ptr %21, align 8, !tbaa !189
  br label %28

28:                                               ; preds = %33, %23
  %29 = phi i64 [ %25, %23 ], [ %34, %33 ]
  %30 = getelementptr inbounds i32, ptr %27, i64 %29
  %31 = load i32, ptr %30, align 4, !tbaa !6
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %28
  %34 = add i64 %29, 1
  %35 = icmp eq i64 %34, %24
  br i1 %35, label %38, label %28, !llvm.loop !200

36:                                               ; preds = %28
  %37 = icmp sgt i64 %29, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %65, %33, %10
  ret ptr %12

39:                                               ; preds = %36
  %40 = load ptr, ptr %0, align 8, !tbaa !184
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %29
  %42 = load i64, ptr %41, align 8, !tbaa !191
  %43 = add nuw nsw i64 %26, 1
  %44 = load i64, ptr %22, align 8, !tbaa !110
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %39
  %47 = load ptr, ptr %1, align 8, !tbaa !113
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %26
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %39
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %1, align 8, !tbaa !113
  br i1 %51, label %53, label %57

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i32, ptr %52, i64 %26
  %55 = load i32, ptr %54, align 4, !tbaa !6
  %56 = sext i32 %55 to i64
  br label %65

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr %52, i64 %26
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = icmp eq i64 %44, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %65

65:                                               ; preds = %46, %53, %57
  %66 = phi i64 [ %49, %46 ], [ %56, %53 ], [ %64, %57 ]
  %67 = tail call ptr @rt_map_place(ptr noundef %12, i64 noundef %42)
  store i64 %66, ptr %67, align 8, !tbaa !20
  %68 = add nuw nsw i64 %29, 1
  %69 = load i32, ptr %16, align 4, !tbaa !185
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %23, label %38, !llvm.loop !208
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
  %16 = load i8, ptr %15, align 4, !tbaa !177, !range !43, !noundef !72
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %18 = load i8, ptr %17, align 1, !tbaa !181, !range !43, !noundef !72
  %19 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 28
  store i8 %16, ptr %20, align 4, !tbaa !177
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 29
  store i8 %18, ptr %21, align 1, !tbaa !181
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !115
  %24 = icmp ne i64 %23, 0
  %25 = icmp sgt i64 %3, 0
  %26 = and i1 %25, %24
  br i1 %26, label %27, label %29

27:                                               ; preds = %10
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 24
  br label %30

29:                                               ; preds = %74, %10
  ret ptr %19

30:                                               ; preds = %27, %74
  %31 = phi i64 [ 0, %27 ], [ %85, %74 ]
  %32 = load i64, ptr %28, align 8, !tbaa !110
  %33 = icmp ult i64 %32, 2
  br i1 %33, label %37, label %34

34:                                               ; preds = %30
  %35 = icmp eq i64 %32, 2
  %36 = load ptr, ptr %14, align 8, !tbaa !113
  br i1 %35, label %41, label %45

37:                                               ; preds = %30
  %38 = load ptr, ptr %14, align 8, !tbaa !113
  %39 = getelementptr inbounds nuw i64, ptr %38, i64 %31
  %40 = load i64, ptr %39, align 8, !tbaa !20
  br label %53

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i32, ptr %36, i64 %31
  %43 = load i32, ptr %42, align 4, !tbaa !6
  %44 = sext i32 %43 to i64
  br label %53

45:                                               ; preds = %34
  %46 = getelementptr inbounds nuw i8, ptr %36, i64 %31
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = icmp eq i64 %32, 3
  %49 = zext i8 %47 to i64
  %50 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %49
  %51 = ptrtoint ptr %50 to i64
  %52 = select i1 %48, i64 %49, i64 %51
  br label %53

53:                                               ; preds = %37, %41, %45
  %54 = phi i64 [ %40, %37 ], [ %44, %41 ], [ %52, %45 ]
  %55 = load ptr, ptr %0, align 8, !tbaa !184
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %56 = load i8, ptr %15, align 4, !tbaa !177, !range !43, !noundef !72
  %57 = trunc nuw i8 %56 to i1
  br i1 %57, label %58, label %72

58:                                               ; preds = %53
  %59 = inttoptr i64 %54 to ptr
  %60 = load i8, ptr %59, align 1, !tbaa !19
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
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = icmp eq i8 %70, 0
  br i1 %71, label %74, label %62, !llvm.loop !183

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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %81 = getelementptr inbounds %struct.Entry, ptr %55, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8, !tbaa !197
  %84 = tail call ptr @rt_map_place(ptr noundef %19, i64 noundef %54)
  store i64 %83, ptr %84, align 8, !tbaa !20
  %85 = add nuw nsw i64 %31, 1
  %86 = load i64, ptr %22, align 8, !tbaa !115
  %87 = icmp ult i64 %85, %86
  %88 = icmp slt i64 %85, %3
  %89 = and i1 %88, %87
  br i1 %89, label %30, label %29, !llvm.loop !209
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #62
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %5, align 8, !tbaa !118
  %6 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %6, ptr noundef nonnull %1)
  %7 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.10)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %4, label %617 [
    i8 64, label %5
    i8 91, label %304
    i8 123, label %399
    i8 116, label %551
    i8 102, label %586
    i8 98, label %602
  ]

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %7

7:                                                ; preds = %7, %5
  %8 = phi i64 [ 0, %5 ], [ %21, %7 ]
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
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
  br i1 %20, label %7, label %22, !llvm.loop !210

22:                                               ; preds = %7
  %23 = icmp eq i64 %1, 0
  br i1 %23, label %24, label %37

24:                                               ; preds = %22
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !115
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %28 = load i64, ptr %27, align 8, !tbaa !114
  %29 = icmp eq i64 %26, %28
  br i1 %29, label %30, label %32

30:                                               ; preds = %24
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %31 = load i64, ptr %25, align 8, !tbaa !115
  br label %32

32:                                               ; preds = %24, %30
  %33 = phi i64 [ %31, %30 ], [ %26, %24 ]
  %34 = load ptr, ptr %0, align 8, !tbaa !113
  %35 = add i64 %33, 1
  store i64 %35, ptr %25, align 8, !tbaa !115
  %36 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  store i64 ptrtoint (ptr @.str.79 to i64), ptr %36, align 8, !tbaa !20
  br label %632

37:                                               ; preds = %22
  %38 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %39 = icmp eq ptr %38, null
  br i1 %39, label %56, label %40

40:                                               ; preds = %37
  %41 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %38, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %42 = icmp eq ptr %41, null
  br i1 %42, label %56, label %43

43:                                               ; preds = %40, %53
  %44 = phi ptr [ %54, %53 ], [ %41, %40 ]
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 2
  %46 = tail call i32 @strncmp(ptr noundef nonnull %45, ptr noundef nonnull %6, i64 noundef %8) #62
  %47 = icmp eq i32 %46, 0
  br i1 %47, label %48, label %53

48:                                               ; preds = %43
  %49 = getelementptr i8, ptr %44, i64 %8
  %50 = getelementptr i8, ptr %49, i64 2
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = icmp eq i8 %51, 9
  br i1 %52, label %56, label %53

53:                                               ; preds = %48, %43
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %45, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %55 = icmp eq ptr %54, null
  br i1 %55, label %56, label %43

56:                                               ; preds = %48, %53, %40, %37
  %57 = phi ptr [ null, %37 ], [ null, %40 ], [ null, %53 ], [ %44, %48 ]
  %58 = icmp ugt i64 %8, 2
  br i1 %58, label %59, label %66

59:                                               ; preds = %56
  %60 = load i8, ptr %6, align 1, !tbaa !19
  %61 = icmp eq i8 %60, 95
  br i1 %61, label %62, label %66

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 2
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 95
  br label %66

66:                                               ; preds = %62, %59, %56
  %67 = phi i1 [ false, %59 ], [ false, %56 ], [ %65, %62 ]
  %68 = inttoptr i64 %1 to ptr
  %69 = icmp eq ptr %57, null
  br i1 %69, label %102, label %70

70:                                               ; preds = %66
  %71 = getelementptr i8, ptr %57, i64 %8
  %72 = getelementptr i8, ptr %71, i64 3
  %73 = load i8, ptr %72, align 1, !tbaa !19
  %74 = icmp eq i8 %73, 35
  %75 = getelementptr inbounds nuw i8, ptr %57, i64 3
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 %8
  br i1 %74, label %77, label %102

77:                                               ; preds = %70
  %78 = getelementptr inbounds nuw i8, ptr %68, i64 8
  %79 = load i64, ptr %68, align 8, !tbaa !20
  %80 = tail call fastcc ptr @case_line(ptr noundef nonnull %6, i64 noundef %8, i64 noundef %79)
  %81 = tail call i64 @strcspn(ptr noundef %80, ptr noundef nonnull @.str.81) #62
  %82 = add i64 %81, 1
  %83 = tail call fastcc ptr @rt_alloc(i64 noundef %82, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %83, ptr readonly align 1 %80, i64 %81, i1 false)
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %81
  store i8 0, ptr %84, align 1, !tbaa !19
  %85 = ptrtoint ptr %83 to i64
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %87 = load i64, ptr %86, align 8, !tbaa !115
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %89 = load i64, ptr %88, align 8, !tbaa !114
  %90 = icmp eq i64 %87, %89
  br i1 %90, label %91, label %93

91:                                               ; preds = %77
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %92 = load i64, ptr %86, align 8, !tbaa !115
  br label %93

93:                                               ; preds = %77, %91
  %94 = phi i64 [ %92, %91 ], [ %87, %77 ]
  %95 = load ptr, ptr %0, align 8, !tbaa !113
  %96 = add i64 %94, 1
  store i64 %96, ptr %86, align 8, !tbaa !115
  %97 = getelementptr inbounds nuw i64, ptr %95, i64 %94
  store i64 %85, ptr %97, align 8, !tbaa !20
  %98 = getelementptr inbounds nuw i8, ptr %80, i64 %81
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 1
  %100 = load i8, ptr %98, align 1, !tbaa !19
  %101 = icmp eq i8 %100, 9
  br i1 %101, label %120, label %632

102:                                              ; preds = %66, %70
  %103 = phi ptr [ %76, %70 ], [ null, %66 ]
  br i1 %67, label %120, label %104

104:                                              ; preds = %102
  %105 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %105, ptr nonnull readonly align 1 %6, i64 %8, i1 false)
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 %8
  store i8 0, ptr %106, align 1, !tbaa !19
  %107 = ptrtoint ptr %105 to i64
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %109 = load i64, ptr %108, align 8, !tbaa !115
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %111 = load i64, ptr %110, align 8, !tbaa !114
  %112 = icmp eq i64 %109, %111
  br i1 %112, label %113, label %115

113:                                              ; preds = %104
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %114 = load i64, ptr %108, align 8, !tbaa !115
  br label %115

115:                                              ; preds = %104, %113
  %116 = phi i64 [ %114, %113 ], [ %109, %104 ]
  %117 = load ptr, ptr %0, align 8, !tbaa !113
  %118 = add i64 %116, 1
  store i64 %118, ptr %108, align 8, !tbaa !115
  %119 = getelementptr inbounds nuw i64, ptr %117, i64 %116
  store i64 %107, ptr %119, align 8, !tbaa !20
  br label %120

120:                                              ; preds = %115, %102, %93
  %121 = phi ptr [ %78, %93 ], [ %68, %102 ], [ %68, %115 ]
  %122 = phi ptr [ %99, %93 ], [ %103, %102 ], [ %103, %115 ]
  %123 = load i32, ptr @model_depth, align 4, !tbaa !6
  %124 = icmp sgt i32 %123, 0
  br i1 %124, label %125, label %179

125:                                              ; preds = %120
  %126 = zext nneg i32 %123 to i64
  %127 = icmp ult i32 %123, 4
  br i1 %127, label %176, label %128

128:                                              ; preds = %125
  %129 = icmp ult i32 %123, 32
  br i1 %129, label %156, label %130

130:                                              ; preds = %128
  %131 = and i64 %126, 28
  %132 = and i64 %126, 2147483616
  %133 = insertelement <16 x i64> poison, i64 %1, i64 0
  %134 = shufflevector <16 x i64> %133, <16 x i64> poison, <16 x i32> zeroinitializer
  br label %135

135:                                              ; preds = %135, %130
  %136 = phi i64 [ 0, %130 ], [ %147, %135 ]
  %137 = phi <16 x i1> [ zeroinitializer, %130 ], [ %145, %135 ]
  %138 = phi <16 x i1> [ zeroinitializer, %130 ], [ %146, %135 ]
  %139 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %136
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 128
  %141 = load <16 x i64>, ptr %139, align 8, !tbaa !20
  %142 = load <16 x i64>, ptr %140, align 8, !tbaa !20
  %143 = icmp eq <16 x i64> %141, %134
  %144 = icmp eq <16 x i64> %142, %134
  %145 = or <16 x i1> %137, %143
  %146 = or <16 x i1> %138, %144
  %147 = add nuw i64 %136, 32
  %148 = icmp eq i64 %147, %132
  br i1 %148, label %149, label %135, !llvm.loop !211

149:                                              ; preds = %135
  %150 = or <16 x i1> %146, %145
  %151 = bitcast <16 x i1> %150 to i16
  %152 = icmp ne i16 %151, 0
  %153 = icmp eq i64 %132, %126
  br i1 %153, label %179, label %154

154:                                              ; preds = %149
  %155 = icmp eq i64 %131, 0
  br i1 %155, label %176, label %156, !prof !212

156:                                              ; preds = %128, %154
  %157 = phi i64 [ %132, %154 ], [ 0, %128 ]
  %158 = phi i1 [ %152, %154 ], [ false, %128 ]
  %159 = and i64 %126, 2147483644
  %160 = insertelement <4 x i1> <i1 poison, i1 false, i1 false, i1 false>, i1 %158, i64 0
  %161 = insertelement <4 x i64> poison, i64 %1, i64 0
  %162 = shufflevector <4 x i64> %161, <4 x i64> poison, <4 x i32> zeroinitializer
  br label %163

163:                                              ; preds = %163, %156
  %164 = phi i64 [ %157, %156 ], [ %170, %163 ]
  %165 = phi <4 x i1> [ %160, %156 ], [ %169, %163 ]
  %166 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %164
  %167 = load <4 x i64>, ptr %166, align 8, !tbaa !20
  %168 = icmp eq <4 x i64> %167, %162
  %169 = or <4 x i1> %165, %168
  %170 = add nuw i64 %164, 4
  %171 = icmp eq i64 %170, %159
  br i1 %171, label %172, label %163, !llvm.loop !213

172:                                              ; preds = %163
  %173 = bitcast <4 x i1> %169 to i4
  %174 = icmp ne i4 %173, 0
  %175 = icmp eq i64 %159, %126
  br i1 %175, label %179, label %176

176:                                              ; preds = %125, %154, %172
  %177 = phi i64 [ 0, %125 ], [ %132, %154 ], [ %159, %172 ]
  %178 = phi i1 [ false, %125 ], [ %152, %154 ], [ %174, %172 ]
  br label %184

179:                                              ; preds = %184, %149, %172, %120
  %180 = phi i1 [ false, %120 ], [ %174, %172 ], [ %152, %149 ], [ %190, %184 ]
  %181 = select i1 %69, i1 true, i1 %180
  %182 = icmp sgt i32 %123, 8
  %183 = or i1 %181, %182
  br i1 %183, label %193, label %206

184:                                              ; preds = %176, %184
  %185 = phi i64 [ %191, %184 ], [ %177, %176 ]
  %186 = phi i1 [ %190, %184 ], [ %178, %176 ]
  %187 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %185
  %188 = load i64, ptr %187, align 8, !tbaa !20
  %189 = icmp eq i64 %188, %1
  %190 = or i1 %186, %189
  %191 = add nuw nsw i64 %185, 1
  %192 = icmp eq i64 %191, %126
  br i1 %192, label %179, label %184, !llvm.loop !214

193:                                              ; preds = %179
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %195 = load i64, ptr %194, align 8, !tbaa !115
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %197 = load i64, ptr %196, align 8, !tbaa !114
  %198 = icmp eq i64 %195, %197
  br i1 %198, label %199, label %201

199:                                              ; preds = %193
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %200 = load i64, ptr %194, align 8, !tbaa !115
  br label %201

201:                                              ; preds = %193, %199
  %202 = phi i64 [ %200, %199 ], [ %195, %193 ]
  %203 = load ptr, ptr %0, align 8, !tbaa !113
  %204 = add i64 %202, 1
  store i64 %204, ptr %194, align 8, !tbaa !115
  %205 = getelementptr inbounds nuw i64, ptr %203, i64 %202
  store i64 ptrtoint (ptr @.str.82 to i64), ptr %205, align 8, !tbaa !20
  br label %632

206:                                              ; preds = %179
  %207 = add nsw i32 %123, 1
  store i32 %207, ptr @model_depth, align 4, !tbaa !6
  %208 = sext i32 %123 to i64
  %209 = getelementptr inbounds i64, ptr @model_stack, i64 %208
  store i64 %1, ptr %209, align 8, !tbaa !20
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %211 = load i64, ptr %210, align 8, !tbaa !115
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %213 = load i64, ptr %212, align 8, !tbaa !114
  %214 = icmp eq i64 %211, %213
  br i1 %214, label %215, label %217

215:                                              ; preds = %206
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %216 = load i64, ptr %210, align 8, !tbaa !115
  br label %217

217:                                              ; preds = %206, %215
  %218 = phi i64 [ %216, %215 ], [ %211, %206 ]
  %219 = load ptr, ptr %0, align 8, !tbaa !113
  %220 = add i64 %218, 1
  store i64 %220, ptr %210, align 8, !tbaa !115
  %221 = getelementptr inbounds nuw i64, ptr %219, i64 %218
  store i64 ptrtoint (ptr @.str.83 to i64), ptr %221, align 8, !tbaa !20
  br label %222

222:                                              ; preds = %297, %217
  %223 = phi ptr [ %122, %217 ], [ %302, %297 ]
  %224 = phi i64 [ 0, %217 ], [ %303, %297 ]
  %225 = load i8, ptr %223, align 1, !tbaa !19
  switch i8 %225, label %239 [
    i8 0, label %226
    i8 10, label %226
  ]

226:                                              ; preds = %222, %222
  %227 = load i64, ptr %210, align 8, !tbaa !115
  %228 = load i64, ptr %212, align 8, !tbaa !114
  %229 = icmp eq i64 %227, %228
  br i1 %229, label %230, label %232

230:                                              ; preds = %226
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %231 = load i64, ptr %210, align 8, !tbaa !115
  br label %232

232:                                              ; preds = %226, %230
  %233 = phi i64 [ %231, %230 ], [ %227, %226 ]
  %234 = load ptr, ptr %0, align 8, !tbaa !113
  %235 = add i64 %233, 1
  store i64 %235, ptr %210, align 8, !tbaa !115
  %236 = getelementptr inbounds nuw i64, ptr %234, i64 %233
  store i64 ptrtoint (ptr @.str.84 to i64), ptr %236, align 8, !tbaa !20
  %237 = load i32, ptr @model_depth, align 4, !tbaa !6
  %238 = add nsw i32 %237, -1
  store i32 %238, ptr @model_depth, align 4, !tbaa !6
  br label %632

239:                                              ; preds = %222
  %240 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %223, i32 noundef 9) #62
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 1
  br label %242

242:                                              ; preds = %245, %239
  %243 = phi ptr [ %241, %239 ], [ %246, %245 ]
  %244 = load i8, ptr %243, align 1, !tbaa !19
  switch i8 %244, label %245 [
    i8 0, label %247
    i8 9, label %247
    i8 10, label %247
  ]

245:                                              ; preds = %242
  %246 = getelementptr inbounds nuw i8, ptr %243, i64 1
  br label %242, !llvm.loop !215

247:                                              ; preds = %242, %242, %242
  %248 = icmp eq i64 %224, 0
  br i1 %248, label %260, label %249

249:                                              ; preds = %247
  %250 = load i64, ptr %210, align 8, !tbaa !115
  %251 = load i64, ptr %212, align 8, !tbaa !114
  %252 = icmp eq i64 %250, %251
  br i1 %252, label %253, label %255

253:                                              ; preds = %249
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %254 = load i64, ptr %210, align 8, !tbaa !115
  br label %255

255:                                              ; preds = %249, %253
  %256 = phi i64 [ %254, %253 ], [ %250, %249 ]
  %257 = load ptr, ptr %0, align 8, !tbaa !113
  %258 = add i64 %256, 1
  store i64 %258, ptr %210, align 8, !tbaa !115
  %259 = getelementptr inbounds nuw i64, ptr %257, i64 %256
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %259, align 8, !tbaa !20
  br label %260

260:                                              ; preds = %255, %247
  %261 = ptrtoint ptr %240 to i64
  %262 = ptrtoint ptr %223 to i64
  %263 = sub i64 %261, %262
  %264 = add i64 %263, 1
  %265 = tail call fastcc ptr @rt_alloc(i64 noundef %264, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %265, ptr nonnull readonly align 1 %223, i64 %263, i1 false)
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 %263
  store i8 0, ptr %266, align 1, !tbaa !19
  %267 = ptrtoint ptr %265 to i64
  %268 = load i64, ptr %210, align 8, !tbaa !115
  %269 = load i64, ptr %212, align 8, !tbaa !114
  %270 = icmp eq i64 %268, %269
  br i1 %270, label %271, label %274

271:                                              ; preds = %260
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %272 = load i64, ptr %210, align 8, !tbaa !115
  %273 = load i64, ptr %212, align 8, !tbaa !114
  br label %274

274:                                              ; preds = %260, %271
  %275 = phi i64 [ %273, %271 ], [ %269, %260 ]
  %276 = phi i64 [ %272, %271 ], [ %268, %260 ]
  %277 = load ptr, ptr %0, align 8, !tbaa !113
  %278 = add i64 %276, 1
  store i64 %278, ptr %210, align 8, !tbaa !115
  %279 = getelementptr inbounds nuw i64, ptr %277, i64 %276
  store i64 %267, ptr %279, align 8, !tbaa !20
  %280 = icmp eq i64 %278, %275
  br i1 %280, label %281, label %284

281:                                              ; preds = %274
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %282 = load i64, ptr %210, align 8, !tbaa !115
  %283 = load ptr, ptr %0, align 8, !tbaa !113
  br label %284

284:                                              ; preds = %274, %281
  %285 = phi ptr [ %283, %281 ], [ %277, %274 ]
  %286 = phi i64 [ %282, %281 ], [ %278, %274 ]
  %287 = add i64 %286, 1
  store i64 %287, ptr %210, align 8, !tbaa !115
  %288 = getelementptr inbounds nuw i64, ptr %285, i64 %286
  store i64 ptrtoint (ptr @.str.75 to i64), ptr %288, align 8, !tbaa !20
  %289 = load i8, ptr %241, align 1, !tbaa !19
  %290 = icmp eq i8 %289, 98
  %291 = getelementptr inbounds nuw i64, ptr %121, i64 %224
  br i1 %290, label %292, label %295

292:                                              ; preds = %284
  %293 = load i8, ptr %291, align 1, !tbaa !19
  %294 = zext i8 %293 to i64
  br label %297

295:                                              ; preds = %284
  %296 = load i64, ptr %291, align 8, !tbaa !20
  br label %297

297:                                              ; preds = %295, %292
  %298 = phi i64 [ %294, %292 ], [ %296, %295 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %298, ptr noundef nonnull %241)
  %299 = load i8, ptr %243, align 1, !tbaa !19
  %300 = icmp eq i8 %299, 9
  %301 = zext i1 %300 to i64
  %302 = getelementptr inbounds nuw i8, ptr %243, i64 %301
  %303 = add nuw nsw i64 %224, 1
  br label %222, !llvm.loop !216

304:                                              ; preds = %3
  %305 = icmp eq i64 %1, 0
  %306 = inttoptr i64 %1 to ptr
  %307 = select i1 %305, ptr getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), ptr %306
  %308 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %309 = load i64, ptr %308, align 8, !tbaa !115
  %310 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %311 = load i64, ptr %310, align 8, !tbaa !114
  %312 = icmp eq i64 %309, %311
  br i1 %312, label %313, label %315

313:                                              ; preds = %304
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %314 = load i64, ptr %308, align 8, !tbaa !115
  br label %315

315:                                              ; preds = %304, %313
  %316 = phi i64 [ %314, %313 ], [ %309, %304 ]
  %317 = load ptr, ptr %0, align 8, !tbaa !113
  %318 = add i64 %316, 1
  store i64 %318, ptr %308, align 8, !tbaa !115
  %319 = getelementptr inbounds nuw i64, ptr %317, i64 %316
  store i64 ptrtoint (ptr @.str.71 to i64), ptr %319, align 8, !tbaa !20
  %320 = getelementptr inbounds nuw i8, ptr %307, i64 8
  %321 = load i64, ptr %320, align 8, !tbaa !115
  %322 = icmp eq i64 %321, 0
  br i1 %322, label %350, label %323

323:                                              ; preds = %315
  %324 = getelementptr inbounds nuw i8, ptr %307, i64 24
  %325 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %326 = load i64, ptr %324, align 8, !tbaa !110
  %327 = icmp ult i64 %326, 2
  br i1 %327, label %341, label %328

328:                                              ; preds = %323
  %329 = icmp eq i64 %326, 2
  %330 = load ptr, ptr %307, align 8, !tbaa !113
  br i1 %329, label %338, label %331

331:                                              ; preds = %328
  %332 = load i8, ptr %330, align 1, !tbaa !19
  %333 = icmp eq i64 %326, 3
  %334 = zext i8 %332 to i64
  %335 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %334
  %336 = ptrtoint ptr %335 to i64
  %337 = select i1 %333, i64 %334, i64 %336
  br label %344

338:                                              ; preds = %328
  %339 = load i32, ptr %330, align 4, !tbaa !6
  %340 = sext i32 %339 to i64
  br label %344

341:                                              ; preds = %323
  %342 = load ptr, ptr %307, align 8, !tbaa !113
  %343 = load i64, ptr %342, align 8, !tbaa !20
  br label %344

344:                                              ; preds = %341, %338, %331
  %345 = phi i64 [ %343, %341 ], [ %340, %338 ], [ %337, %331 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %345, ptr noundef nonnull %325)
  %346 = load i64, ptr %320, align 8, !tbaa !115
  %347 = icmp ugt i64 %346, 1
  br i1 %347, label %361, label %348

348:                                              ; preds = %394, %344
  %349 = load i64, ptr %308, align 8, !tbaa !115
  br label %350

350:                                              ; preds = %348, %315
  %351 = phi i64 [ %349, %348 ], [ %318, %315 ]
  %352 = load i64, ptr %310, align 8, !tbaa !114
  %353 = icmp eq i64 %351, %352
  br i1 %353, label %354, label %356

354:                                              ; preds = %350
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %355 = load i64, ptr %308, align 8, !tbaa !115
  br label %356

356:                                              ; preds = %350, %354
  %357 = phi i64 [ %355, %354 ], [ %351, %350 ]
  %358 = load ptr, ptr %0, align 8, !tbaa !113
  %359 = add i64 %357, 1
  store i64 %359, ptr %308, align 8, !tbaa !115
  %360 = getelementptr inbounds nuw i64, ptr %358, i64 %357
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %360, align 8, !tbaa !20
  br label %632

361:                                              ; preds = %344, %394
  %362 = phi i64 [ %396, %394 ], [ 1, %344 ]
  %363 = load i64, ptr %308, align 8, !tbaa !115
  %364 = load i64, ptr %310, align 8, !tbaa !114
  %365 = icmp eq i64 %363, %364
  br i1 %365, label %366, label %368

366:                                              ; preds = %361
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %367 = load i64, ptr %308, align 8, !tbaa !115
  br label %368

368:                                              ; preds = %366, %361
  %369 = phi i64 [ %367, %366 ], [ %363, %361 ]
  %370 = load ptr, ptr %0, align 8, !tbaa !113
  %371 = add i64 %369, 1
  store i64 %371, ptr %308, align 8, !tbaa !115
  %372 = getelementptr inbounds nuw i64, ptr %370, i64 %369
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %372, align 8, !tbaa !20
  %373 = load i64, ptr %324, align 8, !tbaa !110
  %374 = icmp ult i64 %373, 2
  br i1 %374, label %375, label %379

375:                                              ; preds = %368
  %376 = load ptr, ptr %307, align 8, !tbaa !113
  %377 = getelementptr inbounds nuw i64, ptr %376, i64 %362
  %378 = load i64, ptr %377, align 8, !tbaa !20
  br label %394

379:                                              ; preds = %368
  %380 = icmp eq i64 %373, 2
  %381 = load ptr, ptr %307, align 8, !tbaa !113
  br i1 %380, label %382, label %386

382:                                              ; preds = %379
  %383 = getelementptr inbounds nuw i32, ptr %381, i64 %362
  %384 = load i32, ptr %383, align 4, !tbaa !6
  %385 = sext i32 %384 to i64
  br label %394

386:                                              ; preds = %379
  %387 = getelementptr inbounds nuw i8, ptr %381, i64 %362
  %388 = load i8, ptr %387, align 1, !tbaa !19
  %389 = icmp eq i64 %373, 3
  %390 = zext i8 %388 to i64
  %391 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %390
  %392 = ptrtoint ptr %391 to i64
  %393 = select i1 %389, i64 %390, i64 %392
  br label %394

394:                                              ; preds = %375, %382, %386
  %395 = phi i64 [ %378, %375 ], [ %385, %382 ], [ %393, %386 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %395, ptr noundef nonnull %325)
  %396 = add nuw nsw i64 %362, 1
  %397 = load i64, ptr %320, align 8, !tbaa !115
  %398 = icmp ult i64 %396, %397
  br i1 %398, label %361, label %348, !llvm.loop !217

399:                                              ; preds = %3
  %400 = icmp eq i64 %1, 0
  br i1 %400, label %403, label %401

401:                                              ; preds = %399
  %402 = inttoptr i64 %1 to ptr
  br label %409

403:                                              ; preds = %399
  %404 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %405 = load i8, ptr %404, align 1, !tbaa !19
  %406 = icmp eq i8 %405, 116
  %407 = zext i1 %406 to i64
  %408 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %407
  br label %409

409:                                              ; preds = %403, %401
  %410 = phi ptr [ %402, %401 ], [ %408, %403 ]
  %411 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %412 = load i64, ptr %411, align 8, !tbaa !115
  %413 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %414 = load i64, ptr %413, align 8, !tbaa !114
  %415 = icmp eq i64 %412, %414
  br i1 %415, label %416, label %418

416:                                              ; preds = %409
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %417 = load i64, ptr %411, align 8, !tbaa !115
  br label %418

418:                                              ; preds = %409, %416
  %419 = phi i64 [ %417, %416 ], [ %412, %409 ]
  %420 = load ptr, ptr %0, align 8, !tbaa !113
  %421 = add i64 %419, 1
  store i64 %421, ptr %411, align 8, !tbaa !115
  %422 = getelementptr inbounds nuw i64, ptr %420, i64 %419
  store i64 ptrtoint (ptr @.str.74 to i64), ptr %422, align 8, !tbaa !20
  %423 = getelementptr inbounds nuw i8, ptr %410, i64 20
  %424 = load i32, ptr %423, align 4, !tbaa !185
  %425 = icmp eq i32 %424, 0
  br i1 %425, label %445, label %426

426:                                              ; preds = %418
  %427 = zext i32 %424 to i64
  %428 = getelementptr inbounds nuw i8, ptr %410, i64 8
  %429 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %430

430:                                              ; preds = %426, %545
  %431 = phi i64 [ %427, %426 ], [ %549, %545 ]
  %432 = phi i64 [ 0, %426 ], [ %547, %545 ]
  %433 = phi i1 [ true, %426 ], [ false, %545 ]
  %434 = load ptr, ptr %428, align 8, !tbaa !189
  br label %435

435:                                              ; preds = %440, %430
  %436 = phi i64 [ %432, %430 ], [ %441, %440 ]
  %437 = getelementptr inbounds i32, ptr %434, i64 %436
  %438 = load i32, ptr %437, align 4, !tbaa !6
  %439 = icmp eq i32 %438, 0
  br i1 %439, label %440, label %443

440:                                              ; preds = %435
  %441 = add i64 %436, 1
  %442 = icmp eq i64 %441, %431
  br i1 %442, label %445, label %435, !llvm.loop !200

443:                                              ; preds = %435
  %444 = icmp sgt i64 %436, -1
  br i1 %444, label %456, label %445

445:                                              ; preds = %443, %545, %440, %418
  %446 = load i64, ptr %411, align 8, !tbaa !115
  %447 = load i64, ptr %413, align 8, !tbaa !114
  %448 = icmp eq i64 %446, %447
  br i1 %448, label %449, label %451

449:                                              ; preds = %445
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %450 = load i64, ptr %411, align 8, !tbaa !115
  br label %451

451:                                              ; preds = %445, %449
  %452 = phi i64 [ %450, %449 ], [ %446, %445 ]
  %453 = load ptr, ptr %0, align 8, !tbaa !113
  %454 = add i64 %452, 1
  store i64 %454, ptr %411, align 8, !tbaa !115
  %455 = getelementptr inbounds nuw i64, ptr %453, i64 %452
  store i64 ptrtoint (ptr @.str.76 to i64), ptr %455, align 8, !tbaa !20
  br label %632

456:                                              ; preds = %443
  br i1 %433, label %468, label %457

457:                                              ; preds = %456
  %458 = load i64, ptr %411, align 8, !tbaa !115
  %459 = load i64, ptr %413, align 8, !tbaa !114
  %460 = icmp eq i64 %458, %459
  br i1 %460, label %461, label %463

461:                                              ; preds = %457
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %462 = load i64, ptr %411, align 8, !tbaa !115
  br label %463

463:                                              ; preds = %457, %461
  %464 = phi i64 [ %462, %461 ], [ %458, %457 ]
  %465 = load ptr, ptr %0, align 8, !tbaa !113
  %466 = add i64 %464, 1
  store i64 %466, ptr %411, align 8, !tbaa !115
  %467 = getelementptr inbounds nuw i64, ptr %465, i64 %464
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %467, align 8, !tbaa !20
  br label %468

468:                                              ; preds = %463, %456
  %469 = load ptr, ptr %410, align 8, !tbaa !184
  %470 = getelementptr inbounds nuw %struct.Entry, ptr %469, i64 %436
  %471 = load i64, ptr %470, align 8, !tbaa !191
  %472 = load i8, ptr %429, align 1, !tbaa !19
  %473 = icmp eq i8 %472, 116
  br i1 %473, label %474, label %508

474:                                              ; preds = %468
  %475 = inttoptr i64 %471 to ptr
  %476 = load i8, ptr %475, align 1, !tbaa !19
  %477 = icmp ne i8 %476, 0
  %478 = add i8 %476, -58
  %479 = icmp ult i8 %478, -10
  %480 = and i1 %477, %479
  br i1 %480, label %481, label %508

481:                                              ; preds = %474, %485
  %482 = phi ptr [ %496, %485 ], [ %475, %474 ]
  %483 = load i8, ptr %482, align 1, !tbaa !19
  %484 = icmp eq i8 %483, 0
  br i1 %484, label %497, label %485

485:                                              ; preds = %481
  %486 = icmp eq i8 %483, 95
  %487 = and i8 %483, -33
  %488 = add i8 %487, -65
  %489 = icmp ult i8 %488, 26
  %490 = or i1 %486, %489
  %491 = add i8 %483, -48
  %492 = icmp ult i8 %491, 10
  %493 = or i1 %492, %490
  %494 = icmp slt i8 %483, 0
  %495 = or i1 %494, %493
  %496 = getelementptr inbounds nuw i8, ptr %482, i64 1
  br i1 %495, label %481, label %508, !llvm.loop !219

497:                                              ; preds = %481
  %498 = load i64, ptr %411, align 8, !tbaa !115
  %499 = load i64, ptr %413, align 8, !tbaa !114
  %500 = icmp eq i64 %498, %499
  br i1 %500, label %501, label %503

501:                                              ; preds = %497
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %502 = load i64, ptr %411, align 8, !tbaa !115
  br label %503

503:                                              ; preds = %497, %501
  %504 = phi i64 [ %502, %501 ], [ %498, %497 ]
  %505 = load ptr, ptr %0, align 8, !tbaa !113
  %506 = add i64 %504, 1
  store i64 %506, ptr %411, align 8, !tbaa !115
  %507 = getelementptr inbounds nuw i64, ptr %505, i64 %504
  store i64 %471, ptr %507, align 8, !tbaa !20
  br label %510

508:                                              ; preds = %485, %474, %468
  tail call fastcc void @show(ptr noundef %0, i64 noundef %471, ptr noundef nonnull %429)
  %509 = load i64, ptr %411, align 8, !tbaa !115
  br label %510

510:                                              ; preds = %508, %503
  %511 = phi i64 [ %509, %508 ], [ %506, %503 ]
  %512 = load i64, ptr %413, align 8, !tbaa !114
  %513 = icmp eq i64 %511, %512
  br i1 %513, label %514, label %516

514:                                              ; preds = %510
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %515 = load i64, ptr %411, align 8, !tbaa !115
  br label %516

516:                                              ; preds = %510, %514
  %517 = phi i64 [ %515, %514 ], [ %511, %510 ]
  %518 = load ptr, ptr %0, align 8, !tbaa !113
  %519 = add i64 %517, 1
  store i64 %519, ptr %411, align 8, !tbaa !115
  %520 = getelementptr inbounds nuw i64, ptr %518, i64 %517
  store i64 ptrtoint (ptr @.str.75 to i64), ptr %520, align 8, !tbaa !20
  %521 = load ptr, ptr %410, align 8, !tbaa !184
  %522 = getelementptr inbounds nuw %struct.Entry, ptr %521, i64 %436
  %523 = getelementptr inbounds nuw i8, ptr %522, i64 8
  %524 = load i64, ptr %523, align 8, !tbaa !197
  %525 = load i8, ptr %429, align 1, !tbaa !19
  br label %526

526:                                              ; preds = %544, %516
  %527 = phi i8 [ %525, %516 ], [ %539, %544 ]
  %528 = phi ptr [ %429, %516 ], [ %538, %544 ]
  %529 = phi i32 [ 0, %516 ], [ %537, %544 ]
  switch i8 %527, label %532 [
    i8 91, label %530
    i8 123, label %530
  ]

530:                                              ; preds = %526, %526
  %531 = add nsw i32 %529, 1
  br label %532

532:                                              ; preds = %530, %526
  %533 = phi i32 [ %531, %530 ], [ %529, %526 ]
  switch i8 %527, label %536 [
    i8 93, label %534
    i8 125, label %534
  ]

534:                                              ; preds = %532, %532
  %535 = add nsw i32 %533, -1
  br label %536

536:                                              ; preds = %534, %532
  %537 = phi i32 [ %535, %534 ], [ %533, %532 ]
  %538 = getelementptr inbounds nuw i8, ptr %528, i64 1
  %539 = load i8, ptr %538, align 1, !tbaa !19
  %540 = icmp eq i8 %539, 0
  br i1 %540, label %545, label %541

541:                                              ; preds = %536
  %542 = icmp eq i32 %537, 0
  br i1 %542, label %543, label %544

543:                                              ; preds = %541
  switch i8 %539, label %544 [
    i8 58, label %545
    i8 93, label %545
    i8 125, label %545
  ]

544:                                              ; preds = %543, %541
  br label %526

545:                                              ; preds = %536, %543, %543, %543
  %546 = getelementptr inbounds nuw i8, ptr %528, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %524, ptr noundef nonnull %546)
  %547 = add nuw nsw i64 %436, 1
  %548 = load i32, ptr %423, align 4, !tbaa !185
  %549 = zext i32 %548 to i64
  %550 = icmp slt i64 %547, %549
  br i1 %550, label %430, label %445, !llvm.loop !220

551:                                              ; preds = %3
  %552 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %553 = load i64, ptr %552, align 8, !tbaa !115
  %554 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %555 = load i64, ptr %554, align 8, !tbaa !114
  %556 = icmp eq i64 %553, %555
  br i1 %556, label %557, label %560

557:                                              ; preds = %551
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %558 = load i64, ptr %552, align 8, !tbaa !115
  %559 = load i64, ptr %554, align 8, !tbaa !114
  br label %560

560:                                              ; preds = %551, %557
  %561 = phi i64 [ %559, %557 ], [ %555, %551 ]
  %562 = phi i64 [ %558, %557 ], [ %553, %551 ]
  %563 = load ptr, ptr %0, align 8, !tbaa !113
  %564 = add i64 %562, 1
  store i64 %564, ptr %552, align 8, !tbaa !115
  %565 = getelementptr inbounds nuw i64, ptr %563, i64 %562
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %565, align 8, !tbaa !20
  %566 = icmp eq i64 %564, %561
  br i1 %566, label %567, label %571

567:                                              ; preds = %560
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %568 = load i64, ptr %552, align 8, !tbaa !115
  %569 = load ptr, ptr %0, align 8, !tbaa !113
  %570 = load i64, ptr %554, align 8, !tbaa !114
  br label %571

571:                                              ; preds = %560, %567
  %572 = phi i64 [ %570, %567 ], [ %561, %560 ]
  %573 = phi ptr [ %569, %567 ], [ %563, %560 ]
  %574 = phi i64 [ %568, %567 ], [ %564, %560 ]
  %575 = add i64 %574, 1
  store i64 %575, ptr %552, align 8, !tbaa !115
  %576 = getelementptr inbounds nuw i64, ptr %573, i64 %574
  store i64 %1, ptr %576, align 8, !tbaa !20
  %577 = icmp eq i64 %575, %572
  br i1 %577, label %578, label %581

578:                                              ; preds = %571
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %579 = load i64, ptr %552, align 8, !tbaa !115
  %580 = load ptr, ptr %0, align 8, !tbaa !113
  br label %581

581:                                              ; preds = %571, %578
  %582 = phi ptr [ %580, %578 ], [ %573, %571 ]
  %583 = phi i64 [ %579, %578 ], [ %575, %571 ]
  %584 = add i64 %583, 1
  store i64 %584, ptr %552, align 8, !tbaa !115
  %585 = getelementptr inbounds nuw i64, ptr %582, i64 %583
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %585, align 8, !tbaa !20
  br label %632

586:                                              ; preds = %3
  %587 = bitcast i64 %1 to double
  %588 = tail call ptr @rt_dec_text(double noundef %587)
  %589 = ptrtoint ptr %588 to i64
  %590 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %591 = load i64, ptr %590, align 8, !tbaa !115
  %592 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %593 = load i64, ptr %592, align 8, !tbaa !114
  %594 = icmp eq i64 %591, %593
  br i1 %594, label %595, label %597

595:                                              ; preds = %586
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %596 = load i64, ptr %590, align 8, !tbaa !115
  br label %597

597:                                              ; preds = %586, %595
  %598 = phi i64 [ %596, %595 ], [ %591, %586 ]
  %599 = load ptr, ptr %0, align 8, !tbaa !113
  %600 = add i64 %598, 1
  store i64 %600, ptr %590, align 8, !tbaa !115
  %601 = getelementptr inbounds nuw i64, ptr %599, i64 %598
  store i64 %589, ptr %601, align 8, !tbaa !20
  br label %632

602:                                              ; preds = %3
  %603 = icmp eq i64 %1, 0
  %604 = select i1 %603, i64 ptrtoint (ptr @.str.78 to i64), i64 ptrtoint (ptr @.str.77 to i64)
  %605 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %606 = load i64, ptr %605, align 8, !tbaa !115
  %607 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %608 = load i64, ptr %607, align 8, !tbaa !114
  %609 = icmp eq i64 %606, %608
  br i1 %609, label %610, label %612

610:                                              ; preds = %602
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %611 = load i64, ptr %605, align 8, !tbaa !115
  br label %612

612:                                              ; preds = %602, %610
  %613 = phi i64 [ %611, %610 ], [ %606, %602 ]
  %614 = load ptr, ptr %0, align 8, !tbaa !113
  %615 = add i64 %613, 1
  store i64 %615, ptr %605, align 8, !tbaa !115
  %616 = getelementptr inbounds nuw i64, ptr %614, i64 %613
  store i64 %604, ptr %616, align 8, !tbaa !20
  br label %632

617:                                              ; preds = %3
  %618 = tail call ptr @rt_int_text(i64 noundef %1)
  %619 = ptrtoint ptr %618 to i64
  %620 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %621 = load i64, ptr %620, align 8, !tbaa !115
  %622 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %623 = load i64, ptr %622, align 8, !tbaa !114
  %624 = icmp eq i64 %621, %623
  br i1 %624, label %625, label %627

625:                                              ; preds = %617
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %626 = load i64, ptr %620, align 8, !tbaa !115
  br label %627

627:                                              ; preds = %617, %625
  %628 = phi i64 [ %626, %625 ], [ %621, %617 ]
  %629 = load ptr, ptr %0, align 8, !tbaa !113
  %630 = add i64 %628, 1
  store i64 %630, ptr %620, align 8, !tbaa !115
  %631 = getelementptr inbounds nuw i64, ptr %629, i64 %628
  store i64 %619, ptr %631, align 8, !tbaa !20
  br label %632

632:                                              ; preds = %232, %201, %93, %32, %356, %581, %612, %627, %597, %451
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #62
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !6
  %7 = call fastcc i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nounwind uwtable
define internal fastcc i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull captures(none) %3) unnamed_addr #6 {
  %5 = alloca %struct.Pair, align 8
  %6 = alloca %struct.Pair, align 8
  %7 = alloca %struct.Pair, align 8
  %8 = alloca i32, align 4
  %9 = alloca %struct.Pair, align 8
  %10 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %10, label %46 [
    i8 116, label %11
    i8 102, label %42
    i8 91, label %48
    i8 123, label %48
    i8 64, label %75
  ]

11:                                               ; preds = %4
  %12 = icmp eq i64 %0, %1
  br i1 %12, label %381, label %13

13:                                               ; preds = %11
  %14 = inttoptr i64 %0 to ptr
  %15 = inttoptr i64 %1 to ptr
  %16 = load i8, ptr %14, align 1, !tbaa !19
  %17 = zext i8 %16 to i32
  %18 = load i8, ptr %15, align 1, !tbaa !19
  %19 = zext i8 %18 to i32
  %20 = sub nsw i32 %17, %19
  %21 = icmp ne i32 %20, 0
  %22 = icmp eq i8 %18, 0
  %23 = or i1 %22, %21
  br i1 %23, label %39, label %24

24:                                               ; preds = %13
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %26 = load i8, ptr %25, align 1, !tbaa !19
  %27 = zext i8 %26 to i32
  %28 = getelementptr inbounds nuw i8, ptr %15, i64 1
  %29 = load i8, ptr %28, align 1, !tbaa !19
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
  br label %381

42:                                               ; preds = %4
  %43 = bitcast i64 %0 to double
  %44 = bitcast i64 %1 to double
  %45 = fcmp oeq double %43, %44
  br label %381

46:                                               ; preds = %4
  %47 = icmp eq i64 %0, %1
  br label %381

48:                                               ; preds = %4, %4
  %49 = icmp eq i64 %0, 0
  br i1 %49, label %50, label %61

50:                                               ; preds = %48
  %51 = icmp eq i8 %10, 91
  br i1 %51, label %58, label %52

52:                                               ; preds = %50
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = icmp eq i8 %54, 116
  %56 = zext i1 %55 to i64
  %57 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %56
  br label %58

58:                                               ; preds = %50, %52
  %59 = phi ptr [ %57, %52 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), %50 ]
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
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 116
  %70 = zext i1 %69 to i64
  %71 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %70
  br label %72

72:                                               ; preds = %64, %66
  %73 = phi ptr [ %71, %66 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), %64 ]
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
  br label %381

83:                                               ; preds = %75
  %84 = load i64, ptr %3, align 8, !tbaa !221
  %85 = icmp eq i64 %77, %84
  br i1 %85, label %86, label %90

86:                                               ; preds = %83
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %88 = load i64, ptr %87, align 8, !tbaa !223
  %89 = icmp eq i64 %76, %88
  br i1 %89, label %381, label %90

90:                                               ; preds = %86, %83
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %92 = load i32, ptr %91, align 8, !tbaa !224
  %93 = add nsw i32 %92, 1
  store i32 %93, ptr %91, align 8, !tbaa !224
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %95 = load i32, ptr %94, align 4, !tbaa !225
  %96 = icmp eq i32 %93, %95
  br i1 %96, label %97, label %100

97:                                               ; preds = %90
  %98 = shl nsw i32 %93, 1
  store i64 %77, ptr %3, align 8, !tbaa !20
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 %76, ptr %99, align 8, !tbaa !20
  store i32 %98, ptr %94, align 4, !tbaa !6
  br label %100

100:                                              ; preds = %97, %90
  %101 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %101, label %221 [
    i8 64, label %102
    i8 91, label %154
  ]

102:                                              ; preds = %100
  %103 = getelementptr inbounds nuw i8, ptr %2, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !226
  %104 = tail call fastcc ptr @fields_of(ptr noundef nonnull %103, i64 noundef -1)
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 24
  %106 = load i64, ptr %105, align 8, !tbaa !20
  %107 = inttoptr i64 %77 to ptr
  %108 = inttoptr i64 %76 to ptr
  %109 = icmp eq i64 %106, -2
  br i1 %109, label %110, label %120

110:                                              ; preds = %102
  %111 = load i64, ptr %107, align 8, !tbaa !20
  %112 = load i64, ptr %108, align 8, !tbaa !20
  %113 = icmp eq i64 %111, %112
  br i1 %113, label %114, label %152

114:                                              ; preds = %110
  %115 = tail call fastcc ptr @fields_of(ptr noundef nonnull %103, i64 noundef %111)
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !20
  %118 = getelementptr inbounds nuw i8, ptr %107, i64 8
  %119 = getelementptr inbounds nuw i8, ptr %108, i64 8
  br label %120

120:                                              ; preds = %114, %102
  %121 = phi i64 [ %117, %114 ], [ %106, %102 ]
  %122 = phi ptr [ %115, %114 ], [ %104, %102 ]
  %123 = phi ptr [ %118, %114 ], [ %107, %102 ]
  %124 = phi ptr [ %119, %114 ], [ %108, %102 ]
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %126 = load ptr, ptr %125, align 8, !tbaa !227
  %127 = icmp slt i64 %121, 0
  br i1 %127, label %152, label %128

128:                                              ; preds = %120
  %129 = icmp eq i64 %121, 0
  br i1 %129, label %152, label %130

130:                                              ; preds = %128, %149
  %131 = phi i64 [ %150, %149 ], [ 0, %128 ]
  %132 = getelementptr inbounds nuw ptr, ptr %126, i64 %131
  %133 = load ptr, ptr %132, align 8, !tbaa !15
  %134 = load i8, ptr %133, align 1, !tbaa !19
  %135 = getelementptr inbounds nuw i64, ptr %123, i64 %131
  %136 = getelementptr inbounds nuw i64, ptr %124, i64 %131
  switch i8 %134, label %145 [
    i8 98, label %137
    i8 105, label %141
  ]

137:                                              ; preds = %130
  %138 = load i8, ptr %135, align 1, !tbaa !19
  %139 = load i8, ptr %136, align 1, !tbaa !19
  %140 = icmp eq i8 %138, %139
  br i1 %140, label %149, label %152

141:                                              ; preds = %130
  %142 = load i64, ptr %135, align 8, !tbaa !20
  %143 = load i64, ptr %136, align 8, !tbaa !20
  %144 = icmp eq i64 %142, %143
  br i1 %144, label %149, label %152

145:                                              ; preds = %130
  %146 = load i64, ptr %135, align 8, !tbaa !20
  %147 = load i64, ptr %136, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !226
  %148 = call fastcc i1 @same(i64 noundef %146, i64 noundef %147, ptr noundef nonnull %133, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br i1 %148, label %149, label %152

149:                                              ; preds = %145, %141, %137
  %150 = add nuw nsw i64 %131, 1
  %151 = icmp eq i64 %150, %121
  br i1 %151, label %152, label %130, !llvm.loop !229

152:                                              ; preds = %145, %141, %137, %149, %128, %110, %120
  %153 = phi i1 [ false, %120 ], [ false, %110 ], [ true, %128 ], [ false, %137 ], [ false, %141 ], [ false, %145 ], [ true, %149 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %381

154:                                              ; preds = %100
  %155 = inttoptr i64 %77 to ptr
  %156 = inttoptr i64 %76 to ptr
  %157 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %158 = load i64, ptr %157, align 8, !tbaa !115
  %159 = getelementptr inbounds nuw i8, ptr %156, i64 8
  %160 = load i64, ptr %159, align 8, !tbaa !115
  %161 = icmp eq i64 %158, %160
  br i1 %161, label %162, label %381

162:                                              ; preds = %154
  %163 = icmp eq i64 %158, 0
  br i1 %163, label %381, label %164

164:                                              ; preds = %162
  %165 = getelementptr inbounds nuw i8, ptr %155, i64 24
  %166 = getelementptr inbounds nuw i8, ptr %156, i64 24
  %167 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %172

168:                                              ; preds = %218
  %169 = add nuw nsw i64 %173, 1
  %170 = load i64, ptr %157, align 8, !tbaa !115
  %171 = icmp ult i64 %169, %170
  br i1 %171, label %172, label %381, !llvm.loop !230

172:                                              ; preds = %164, %168
  %173 = phi i64 [ 0, %164 ], [ %169, %168 ]
  %174 = load i64, ptr %165, align 8, !tbaa !110
  %175 = icmp ult i64 %174, 2
  br i1 %175, label %176, label %180

176:                                              ; preds = %172
  %177 = load ptr, ptr %155, align 8, !tbaa !113
  %178 = getelementptr inbounds nuw i64, ptr %177, i64 %173
  %179 = load i64, ptr %178, align 8, !tbaa !20
  br label %195

180:                                              ; preds = %172
  %181 = icmp eq i64 %174, 2
  %182 = load ptr, ptr %155, align 8, !tbaa !113
  br i1 %181, label %183, label %187

183:                                              ; preds = %180
  %184 = getelementptr inbounds nuw i32, ptr %182, i64 %173
  %185 = load i32, ptr %184, align 4, !tbaa !6
  %186 = sext i32 %185 to i64
  br label %195

187:                                              ; preds = %180
  %188 = getelementptr inbounds nuw i8, ptr %182, i64 %173
  %189 = load i8, ptr %188, align 1, !tbaa !19
  %190 = icmp eq i64 %174, 3
  %191 = zext i8 %189 to i64
  %192 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %191
  %193 = ptrtoint ptr %192 to i64
  %194 = select i1 %190, i64 %191, i64 %193
  br label %195

195:                                              ; preds = %176, %183, %187
  %196 = phi i64 [ %179, %176 ], [ %186, %183 ], [ %194, %187 ]
  %197 = load i64, ptr %166, align 8, !tbaa !110
  %198 = icmp ult i64 %197, 2
  br i1 %198, label %199, label %203

199:                                              ; preds = %195
  %200 = load ptr, ptr %156, align 8, !tbaa !113
  %201 = getelementptr inbounds nuw i64, ptr %200, i64 %173
  %202 = load i64, ptr %201, align 8, !tbaa !20
  br label %218

203:                                              ; preds = %195
  %204 = icmp eq i64 %197, 2
  %205 = load ptr, ptr %156, align 8, !tbaa !113
  br i1 %204, label %206, label %210

206:                                              ; preds = %203
  %207 = getelementptr inbounds nuw i32, ptr %205, i64 %173
  %208 = load i32, ptr %207, align 4, !tbaa !6
  %209 = sext i32 %208 to i64
  br label %218

210:                                              ; preds = %203
  %211 = getelementptr inbounds nuw i8, ptr %205, i64 %173
  %212 = load i8, ptr %211, align 1, !tbaa !19
  %213 = icmp eq i64 %197, 3
  %214 = zext i8 %212 to i64
  %215 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %214
  %216 = ptrtoint ptr %215 to i64
  %217 = select i1 %213, i64 %214, i64 %216
  br label %218

218:                                              ; preds = %199, %206, %210
  %219 = phi i64 [ %202, %199 ], [ %209, %206 ], [ %217, %210 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !226
  %220 = call fastcc i1 @same(i64 noundef %196, i64 noundef %219, ptr noundef nonnull %167, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br i1 %220, label %168, label %381

221:                                              ; preds = %100
  %222 = inttoptr i64 %77 to ptr
  %223 = inttoptr i64 %76 to ptr
  %224 = getelementptr inbounds nuw i8, ptr %222, i64 16
  %225 = load i32, ptr %224, align 8, !tbaa !187
  %226 = getelementptr inbounds nuw i8, ptr %223, i64 16
  %227 = load i32, ptr %226, align 8, !tbaa !187
  %228 = icmp eq i32 %225, %227
  br i1 %228, label %229, label %381

229:                                              ; preds = %221
  %230 = getelementptr inbounds nuw i8, ptr %222, i64 20
  %231 = load i32, ptr %230, align 4, !tbaa !185
  %232 = icmp eq i32 %231, 0
  br i1 %232, label %381, label %233

233:                                              ; preds = %229
  %234 = zext i32 %231 to i64
  %235 = getelementptr inbounds nuw i8, ptr %222, i64 8
  %236 = getelementptr inbounds nuw i8, ptr %223, i64 20
  %237 = getelementptr inbounds nuw i8, ptr %223, i64 8
  %238 = getelementptr inbounds nuw i8, ptr %222, i64 28
  %239 = getelementptr inbounds nuw i8, ptr %223, i64 28
  %240 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %241

241:                                              ; preds = %233, %375
  %242 = phi i64 [ %234, %233 ], [ %378, %375 ]
  %243 = phi i64 [ 0, %233 ], [ %376, %375 ]
  %244 = load ptr, ptr %235, align 8, !tbaa !189
  br label %245

245:                                              ; preds = %250, %241
  %246 = phi i64 [ %243, %241 ], [ %251, %250 ]
  %247 = getelementptr inbounds i32, ptr %244, i64 %246
  %248 = load i32, ptr %247, align 4, !tbaa !6
  %249 = icmp eq i32 %248, 0
  br i1 %249, label %250, label %253

250:                                              ; preds = %245
  %251 = add i64 %246, 1
  %252 = icmp eq i64 %251, %242
  br i1 %252, label %381, label %245, !llvm.loop !200

253:                                              ; preds = %245
  %254 = icmp slt i64 %246, 0
  br i1 %254, label %381, label %255

255:                                              ; preds = %253
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  %256 = load ptr, ptr %222, align 8, !tbaa !184
  %257 = getelementptr inbounds nuw %struct.Entry, ptr %256, i64 %246
  %258 = load i64, ptr %257, align 8, !tbaa !191
  %259 = load i32, ptr %236, align 4, !tbaa !185
  %260 = zext i32 %259 to i64
  %261 = icmp samesign ult i64 %246, %260
  br i1 %261, label %265, label %262

262:                                              ; preds = %255
  %263 = load i8, ptr %238, align 4, !tbaa !177, !range !43
  %264 = load i8, ptr %239, align 4, !tbaa !177, !range !43
  br label %310

265:                                              ; preds = %255
  %266 = load ptr, ptr %237, align 8, !tbaa !189
  %267 = getelementptr inbounds nuw i32, ptr %266, i64 %246
  %268 = load i32, ptr %267, align 4, !tbaa !6
  %269 = icmp eq i32 %268, %248
  %270 = load i8, ptr %238, align 4, !tbaa !177, !range !43
  %271 = load i8, ptr %239, align 4, !tbaa !177, !range !43
  %272 = icmp eq i8 %270, %271
  %273 = select i1 %269, i1 %272, i1 false
  br i1 %273, label %274, label %310

274:                                              ; preds = %265
  %275 = load ptr, ptr %223, align 8, !tbaa !184
  %276 = getelementptr inbounds nuw %struct.Entry, ptr %275, i64 %246
  %277 = load i64, ptr %276, align 8, !tbaa !191
  %278 = icmp eq i64 %277, %258
  br i1 %278, label %344, label %279

279:                                              ; preds = %274
  %280 = trunc nuw i8 %270 to i1
  br i1 %280, label %281, label %338

281:                                              ; preds = %279
  %282 = inttoptr i64 %277 to ptr
  %283 = inttoptr i64 %258 to ptr
  %284 = load i8, ptr %282, align 1, !tbaa !19
  %285 = zext i8 %284 to i32
  %286 = load i8, ptr %283, align 1, !tbaa !19
  %287 = zext i8 %286 to i32
  %288 = sub nsw i32 %285, %287
  %289 = icmp ne i32 %288, 0
  %290 = icmp eq i8 %286, 0
  %291 = or i1 %290, %289
  br i1 %291, label %307, label %292

292:                                              ; preds = %281
  %293 = getelementptr inbounds nuw i8, ptr %282, i64 1
  %294 = load i8, ptr %293, align 1, !tbaa !19
  %295 = zext i8 %294 to i32
  %296 = getelementptr inbounds nuw i8, ptr %283, i64 1
  %297 = load i8, ptr %296, align 1, !tbaa !19
  %298 = zext i8 %297 to i32
  %299 = sub nsw i32 %295, %298
  %300 = icmp ne i32 %299, 0
  %301 = icmp eq i8 %297, 0
  %302 = or i1 %301, %300
  br i1 %302, label %307, label %303

303:                                              ; preds = %292
  %304 = getelementptr inbounds nuw i8, ptr %282, i64 2
  %305 = getelementptr inbounds nuw i8, ptr %283, i64 2
  %306 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %304, ptr noundef nonnull readonly %305)
  br label %307

307:                                              ; preds = %281, %292, %303
  %308 = phi i32 [ %299, %292 ], [ %288, %281 ], [ %306, %303 ]
  %309 = icmp eq i32 %308, 0
  br i1 %309, label %344, label %338

310:                                              ; preds = %262, %265
  %311 = phi i8 [ %264, %262 ], [ %271, %265 ]
  %312 = phi i8 [ %263, %262 ], [ %270, %265 ]
  %313 = icmp eq i8 %312, %311
  br i1 %313, label %338, label %314

314:                                              ; preds = %310
  %315 = trunc nuw i8 %311 to i1
  br i1 %315, label %316, label %330

316:                                              ; preds = %314
  %317 = inttoptr i64 %258 to ptr
  %318 = load i8, ptr %317, align 1, !tbaa !19
  %319 = icmp eq i8 %318, 0
  br i1 %319, label %332, label %320

320:                                              ; preds = %316, %320
  %321 = phi i8 [ %328, %320 ], [ %318, %316 ]
  %322 = phi ptr [ %327, %320 ], [ %317, %316 ]
  %323 = phi i64 [ %326, %320 ], [ -3750763034362895579, %316 ]
  %324 = zext i8 %321 to i64
  %325 = xor i64 %323, %324
  %326 = mul i64 %325, 1099511628211
  %327 = getelementptr inbounds nuw i8, ptr %322, i64 1
  %328 = load i8, ptr %327, align 1, !tbaa !19
  %329 = icmp eq i8 %328, 0
  br i1 %329, label %332, label %320, !llvm.loop !183

330:                                              ; preds = %314
  %331 = xor i64 %258, -3750763034362895579
  br label %332

332:                                              ; preds = %320, %316, %330
  %333 = phi i64 [ %331, %330 ], [ -3750763034362895579, %316 ], [ %326, %320 ]
  %334 = mul i64 %333, -7046029254386353131
  %335 = lshr i64 %334, 32
  %336 = trunc nuw i64 %335 to i32
  %337 = or i32 %336, 1
  br label %338

338:                                              ; preds = %307, %279, %310, %332
  %339 = phi i32 [ %337, %332 ], [ %248, %310 ], [ %248, %279 ], [ %248, %307 ]
  %340 = call fastcc i64 @find_entry(ptr noundef nonnull %223, i64 noundef %258, i32 noundef %339, ptr noundef %8)
  %341 = icmp slt i64 %340, 0
  br i1 %341, label %380, label %342

342:                                              ; preds = %338
  %343 = load ptr, ptr %223, align 8, !tbaa !184
  br label %344

344:                                              ; preds = %342, %274, %307
  %345 = phi ptr [ %343, %342 ], [ %275, %307 ], [ %275, %274 ]
  %346 = phi i64 [ %340, %342 ], [ %246, %307 ], [ %246, %274 ]
  %347 = getelementptr inbounds nuw i8, ptr %257, i64 8
  %348 = load i64, ptr %347, align 8, !tbaa !197
  %349 = getelementptr inbounds nuw %struct.Entry, ptr %345, i64 %346
  %350 = getelementptr inbounds nuw i8, ptr %349, i64 8
  %351 = load i64, ptr %350, align 8, !tbaa !197
  %352 = load i8, ptr %240, align 1, !tbaa !19
  br label %353

353:                                              ; preds = %371, %344
  %354 = phi i8 [ %352, %344 ], [ %366, %371 ]
  %355 = phi ptr [ %240, %344 ], [ %365, %371 ]
  %356 = phi i32 [ 0, %344 ], [ %364, %371 ]
  switch i8 %354, label %359 [
    i8 91, label %357
    i8 123, label %357
  ]

357:                                              ; preds = %353, %353
  %358 = add nsw i32 %356, 1
  br label %359

359:                                              ; preds = %357, %353
  %360 = phi i32 [ %358, %357 ], [ %356, %353 ]
  switch i8 %354, label %363 [
    i8 93, label %361
    i8 125, label %361
  ]

361:                                              ; preds = %359, %359
  %362 = add nsw i32 %360, -1
  br label %363

363:                                              ; preds = %361, %359
  %364 = phi i32 [ %362, %361 ], [ %360, %359 ]
  %365 = getelementptr inbounds nuw i8, ptr %355, i64 1
  %366 = load i8, ptr %365, align 1, !tbaa !19
  %367 = icmp eq i8 %366, 0
  br i1 %367, label %372, label %368

368:                                              ; preds = %363
  %369 = icmp eq i32 %364, 0
  br i1 %369, label %370, label %371

370:                                              ; preds = %368
  switch i8 %366, label %371 [
    i8 58, label %372
    i8 93, label %372
    i8 125, label %372
  ]

371:                                              ; preds = %370, %368
  br label %353

372:                                              ; preds = %363, %370, %370, %370
  %373 = getelementptr inbounds nuw i8, ptr %355, i64 3
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !226
  %374 = call fastcc i1 @same(i64 noundef %348, i64 noundef %351, ptr noundef nonnull %373, ptr dead_on_return noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  br i1 %374, label %375, label %380

375:                                              ; preds = %372
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  %376 = add nuw nsw i64 %246, 1
  %377 = load i32, ptr %230, align 4, !tbaa !185
  %378 = zext i32 %377 to i64
  %379 = icmp slt i64 %376, %378
  br i1 %379, label %241, label %381

380:                                              ; preds = %338, %372
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  br label %381, !llvm.loop !231

381:                                              ; preds = %218, %168, %253, %375, %250, %162, %229, %380, %221, %154, %86, %11, %39, %152, %81, %46, %42
  %382 = phi i1 [ %82, %81 ], [ %45, %42 ], [ %47, %46 ], [ %41, %39 ], [ %153, %152 ], [ true, %86 ], [ false, %221 ], [ true, %11 ], [ true, %229 ], [ false, %154 ], [ true, %162 ], [ false, %380 ], [ true, %253 ], [ true, %250 ], [ true, %375 ], [ %220, %168 ], [ %220, %218 ]
  ret i1 %382
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #62
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !115
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %42, label %9

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %12

12:                                               ; preds = %9, %38
  %13 = phi i64 [ 0, %9 ], [ %39, %38 ]
  %14 = load i64, ptr %10, align 8, !tbaa !110
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !113
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %21, label %23, label %27

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i32, ptr %22, i64 %13
  %25 = load i32, ptr %24, align 4, !tbaa !6
  %26 = sext i32 %25 to i64
  br label %35

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 %13
  %29 = load i8, ptr %28, align 1, !tbaa !19
  %30 = icmp eq i64 %14, 3
  %31 = zext i8 %29 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %30, i64 %31, i64 %33
  br label %35

35:                                               ; preds = %16, %23, %27
  %36 = phi i64 [ %19, %16 ], [ %26, %23 ], [ %34, %27 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %11, align 4, !tbaa !6
  %37 = call fastcc i1 @same(i64 noundef %36, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br i1 %37, label %42, label %38

38:                                               ; preds = %35
  %39 = add nuw nsw i64 %13, 1
  %40 = load i64, ptr %6, align 8, !tbaa !115
  %41 = icmp ult i64 %39, %40
  br i1 %41, label %12, label %42, !llvm.loop !232

42:                                               ; preds = %35, %38, %3
  %43 = phi i64 [ -1, %3 ], [ -1, %38 ], [ %13, %35 ]
  ret i64 %43
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp sgt i64 %4, 576460752303423487
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #58
  unreachable

7:                                                ; preds = %2
  %8 = shl i64 %4, 3
  %9 = icmp sgt i64 %4, 0
  %10 = icmp ult i64 %8, 65
  %11 = and i1 %9, %10
  br i1 %11, label %12, label %17

12:                                               ; preds = %7
  %13 = add nuw nsw i64 %8, 32
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !110
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store ptr %16, ptr %14, align 8, !tbaa !113
  br label %23

17:                                               ; preds = %7
  %18 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 24
  store i64 1, ptr %19, align 8, !tbaa !110
  %20 = icmp eq i64 %4, 0
  br i1 %20, label %23, label %21

21:                                               ; preds = %17
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef true)
  store ptr %22, ptr %18, align 8, !tbaa !113
  br label %23

23:                                               ; preds = %12, %17, %21
  %24 = phi ptr [ %18, %17 ], [ %18, %21 ], [ %14, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %4, ptr %25, align 8, !tbaa !114
  %26 = load i64, ptr %3, align 8, !tbaa !115
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %31

30:                                               ; preds = %54, %23
  ret ptr %24

31:                                               ; preds = %28, %54
  %32 = phi i64 [ 0, %28 ], [ %56, %54 ]
  %33 = load i64, ptr %29, align 8, !tbaa !110
  %34 = icmp ult i64 %33, 2
  br i1 %34, label %35, label %39

35:                                               ; preds = %31
  %36 = load ptr, ptr %0, align 8, !tbaa !113
  %37 = getelementptr inbounds nuw i64, ptr %36, i64 %32
  %38 = load i64, ptr %37, align 8, !tbaa !20
  br label %54

39:                                               ; preds = %31
  %40 = icmp eq i64 %33, 2
  %41 = load ptr, ptr %0, align 8, !tbaa !113
  br i1 %40, label %42, label %46

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i32, ptr %41, i64 %32
  %44 = load i32, ptr %43, align 4, !tbaa !6
  %45 = sext i32 %44 to i64
  br label %54

46:                                               ; preds = %39
  %47 = getelementptr inbounds nuw i8, ptr %41, i64 %32
  %48 = load i8, ptr %47, align 1, !tbaa !19
  %49 = icmp eq i64 %33, 3
  %50 = zext i8 %48 to i64
  %51 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = select i1 %49, i64 %50, i64 %52
  br label %54

54:                                               ; preds = %35, %42, %46
  %55 = phi i64 [ %38, %35 ], [ %45, %42 ], [ %53, %46 ]
  tail call fastcc void @show(ptr noundef %24, i64 noundef %55, ptr noundef %1)
  %56 = add nuw nsw i64 %32, 1
  %57 = load i64, ptr %3, align 8, !tbaa !115
  %58 = icmp ult i64 %56, %57
  br i1 %58, label %31, label %30, !llvm.loop !233
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fputs(ptr noundef %0, ptr noundef %2)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #9 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %4 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %6

6:                                                ; preds = %6, %1
  %7 = phi i64 [ 0, %1 ], [ %15, %6 ]
  %8 = phi i64 [ %4, %1 ], [ %10, %6 ]
  %9 = freeze i64 %8
  %10 = udiv i64 %9, 10
  %11 = mul i64 %10, 10
  %12 = sub i64 %9, %11
  %13 = trunc nuw nsw i64 %12 to i8
  %14 = or disjoint i8 %13, 48
  %15 = add i64 %7, 1
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 %7
  store i8 %14, ptr %16, align 1, !tbaa !19
  %17 = icmp ult i64 %8, 10
  br i1 %17, label %18, label %6, !llvm.loop !48

18:                                               ; preds = %6
  %19 = icmp slt i64 %0, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %18
  store i8 45, ptr %3, align 4, !tbaa !19
  br label %21

21:                                               ; preds = %20, %18
  %22 = phi ptr [ %5, %20 ], [ %3, %18 ]
  %23 = phi i64 [ 1, %20 ], [ 0, %18 ]
  %24 = icmp eq i64 %15, 0
  br i1 %24, label %59, label %25

25:                                               ; preds = %21
  %26 = icmp ult i64 %15, 32
  br i1 %26, label %47, label %27

27:                                               ; preds = %25
  %28 = and i64 %15, -32
  %29 = or disjoint i64 %23, %28
  %30 = and i64 %15, 31
  br label %31

31:                                               ; preds = %31, %27
  %32 = phi i64 [ 0, %27 ], [ %43, %31 ]
  %33 = sub i64 %7, %32
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 %33
  %35 = getelementptr inbounds i8, ptr %34, i64 -15
  %36 = getelementptr inbounds i8, ptr %34, i64 -31
  %37 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %38 = load <16 x i8>, ptr %36, align 1, !tbaa !19
  %39 = shufflevector <16 x i8> %37, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %40 = shufflevector <16 x i8> %38, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %41 = getelementptr inbounds nuw i8, ptr %22, i64 %32
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  store <16 x i8> %39, ptr %41, align 1, !tbaa !19
  store <16 x i8> %40, ptr %42, align 1, !tbaa !19
  %43 = add nuw i64 %32, 32
  %44 = icmp eq i64 %43, %28
  br i1 %44, label %45, label %31, !llvm.loop !234

45:                                               ; preds = %31
  %46 = icmp eq i64 %15, %28
  br i1 %46, label %59, label %47

47:                                               ; preds = %25, %45
  %48 = phi i64 [ %23, %25 ], [ %29, %45 ]
  %49 = phi i64 [ %15, %25 ], [ %30, %45 ]
  br label %50

50:                                               ; preds = %47, %50
  %51 = phi i64 [ %56, %50 ], [ %48, %47 ]
  %52 = phi i64 [ %53, %50 ], [ %49, %47 ]
  %53 = add i64 %52, -1
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = add i64 %51, 1
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 %51
  store i8 %55, ptr %57, align 1, !tbaa !19
  %58 = icmp eq i64 %53, 0
  br i1 %58, label %59, label %50, !llvm.loop !235

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %23, %21 ], [ %29, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 %60
  store i8 0, ptr %61, align 1, !tbaa !19
  %62 = load ptr, ptr @stdout, align 8, !tbaa !17
  %63 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %62)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_format(ptr noundef readonly captures(none) %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef readonly %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef readonly %0, double noundef %1)
  %8 = load ptr, ptr @stdout, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %6, ptr noundef %8)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #9 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @stdout, align 8, !tbaa !17
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #32 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.28, i32 noundef 0) #58
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #59
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #33 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #58
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @stderr, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8) #60
  %10 = load ptr, ptr @stderr, align 8, !tbaa !17
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #61
  unreachable
}

; Function Attrs: cold nofree nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #34 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @stderr, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4) #60
  %6 = load ptr, ptr @stderr, align 8, !tbaa !17
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = tail call noalias dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #64
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fputs(ptr noundef %0, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = icmp eq ptr %4, null
  br i1 %9, label %28, label %10

10:                                               ; preds = %2, %23
  %11 = phi i64 [ %24, %23 ], [ 64, %2 ]
  %12 = phi ptr [ %25, %23 ], [ %4, %2 ]
  %13 = phi i64 [ %17, %23 ], [ 0, %2 ]
  %14 = load ptr, ptr @stdin, align 8, !tbaa !17
  %15 = tail call i32 @getc(ptr noundef %14)
  switch i32 %15, label %16 [
    i32 -1, label %29
    i32 10, label %29
  ]

16:                                               ; preds = %10
  %17 = add i64 %13, 1
  %18 = icmp eq i64 %17, %11
  br i1 %18, label %19, label %23

19:                                               ; preds = %16
  %20 = shl i64 %11, 1
  %21 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef %20) #65
  %22 = icmp eq ptr %21, null
  br i1 %22, label %28, label %23

23:                                               ; preds = %19, %16
  %24 = phi i64 [ %20, %19 ], [ %11, %16 ]
  %25 = phi ptr [ %21, %19 ], [ %12, %16 ]
  %26 = trunc i32 %15 to i8
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 %13
  store i8 %26, ptr %27, align 1, !tbaa !19
  br label %10, !llvm.loop !236

28:                                               ; preds = %19, %2
  tail call fastcc void @out_of_memory() #58
  unreachable

29:                                               ; preds = %10, %10
  %30 = icmp eq i32 %15, -1
  %31 = icmp eq i64 %13, 0
  %32 = and i1 %30, %31
  br i1 %32, label %33, label %34

33:                                               ; preds = %29
  tail call void @rt_fail(ptr noundef nonnull @.str.29, i32 noundef %1) #58
  unreachable

34:                                               ; preds = %29
  br i1 %31, label %35, label %37

35:                                               ; preds = %34
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef false)
  br label %85

37:                                               ; preds = %34
  %38 = getelementptr i8, ptr %12, i64 %13
  %39 = getelementptr i8, ptr %38, i64 -1
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = icmp eq i8 %40, 13
  %42 = sext i1 %41 to i64
  %43 = add i64 %13, %42
  %44 = add i64 %43, 1
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef false)
  %46 = icmp ugt i64 %43, 32
  br i1 %46, label %47, label %48

47:                                               ; preds = %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %45, ptr nonnull readonly align 1 %12, i64 %43, i1 false)
  br label %85

48:                                               ; preds = %37
  %49 = icmp samesign ugt i64 %43, 15
  br i1 %49, label %50, label %55

50:                                               ; preds = %48
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %51 = getelementptr inbounds nuw i8, ptr %12, i64 %43
  %52 = getelementptr inbounds i8, ptr %51, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %52, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %45, ptr noundef nonnull readonly align 1 dereferenceable(16) %12, i64 16, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 %43
  %54 = getelementptr inbounds i8, ptr %53, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %54, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %85

55:                                               ; preds = %48
  %56 = icmp samesign ugt i64 %43, 7
  br i1 %56, label %57, label %64

57:                                               ; preds = %55
  %58 = load i64, ptr %12, align 1
  %59 = getelementptr inbounds nuw i8, ptr %12, i64 %43
  %60 = getelementptr inbounds i8, ptr %59, i64 -8
  %61 = load i64, ptr %60, align 1
  store i64 %58, ptr %45, align 1
  %62 = getelementptr inbounds nuw i8, ptr %45, i64 %43
  %63 = getelementptr inbounds i8, ptr %62, i64 -8
  store i64 %61, ptr %63, align 1
  br label %85

64:                                               ; preds = %55
  %65 = icmp samesign ugt i64 %43, 3
  br i1 %65, label %66, label %73

66:                                               ; preds = %64
  %67 = load i32, ptr %12, align 1
  %68 = getelementptr inbounds nuw i8, ptr %12, i64 %43
  %69 = getelementptr inbounds i8, ptr %68, i64 -4
  %70 = load i32, ptr %69, align 1
  store i32 %67, ptr %45, align 1
  %71 = getelementptr inbounds nuw i8, ptr %45, i64 %43
  %72 = getelementptr inbounds i8, ptr %71, i64 -4
  store i32 %70, ptr %72, align 1
  br label %85

73:                                               ; preds = %64
  %74 = icmp eq i64 %43, 0
  br i1 %74, label %85, label %75

75:                                               ; preds = %73
  %76 = lshr i64 %43, 1
  %77 = getelementptr inbounds nuw i8, ptr %12, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !19
  %79 = add nsw i64 %43, -1
  %80 = getelementptr inbounds nuw i8, ptr %12, i64 %79
  %81 = load i8, ptr %80, align 1, !tbaa !19
  %82 = load i8, ptr %12, align 1, !tbaa !19
  store i8 %82, ptr %45, align 1, !tbaa !19
  %83 = getelementptr inbounds nuw i8, ptr %45, i64 %76
  store i8 %78, ptr %83, align 1, !tbaa !19
  %84 = getelementptr inbounds nuw i8, ptr %45, i64 %79
  store i8 %81, ptr %84, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %35, %47, %50, %57, %66, %73, %75
  %86 = phi ptr [ %45, %47 ], [ %45, %50 ], [ %45, %57 ], [ %45, %66 ], [ %45, %73 ], [ %45, %75 ], [ %36, %35 ]
  %87 = phi i64 [ %43, %47 ], [ %43, %50 ], [ %43, %57 ], [ %43, %66 ], [ 0, %73 ], [ %43, %75 ], [ 0, %35 ]
  %88 = getelementptr inbounds nuw i8, ptr %86, i64 %87
  store i8 0, ptr %88, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %12) #45
  ret ptr %86
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #35

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %18, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %6 = tail call ptr @__errno_location() #63
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10) #45
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %18, label %10

10:                                               ; preds = %4
  %11 = load i32, ptr %6, align 4, !tbaa !6
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %10
  %14 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.14) #62
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %4, %10, %13
  %19 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.30)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %4

20:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = call i32 @stat(ptr noundef %0, ptr noundef nonnull %2) #45
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %7 = load i32, ptr %6, align 8, !tbaa !237
  %8 = and i32 %7, 61440
  %9 = icmp eq i32 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.31)
  %12 = icmp ne ptr %11, null
  br i1 %12, label %13, label %15

13:                                               ; preds = %10
  %14 = tail call i32 @fclose(ptr noundef nonnull %11)
  br label %15

15:                                               ; preds = %13, %10
  %16 = zext i1 %12 to i64
  br label %17

17:                                               ; preds = %1, %5, %15
  %18 = phi i64 [ %16, %15 ], [ 0, %5 ], [ 0, %1 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret i64 %18
}

; Function Attrs: nofree nounwind
declare noundef i32 @stat(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.31)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #58
  unreachable

8:                                                ; preds = %2
  %9 = tail call i32 @fseek(ptr noundef nonnull %4, i64 noundef 0, i32 noundef 2)
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %39

11:                                               ; preds = %8
  %12 = tail call i64 @ftell(ptr noundef nonnull %4)
  %13 = icmp sgt i64 %12, 0
  br i1 %13, label %14, label %39

14:                                               ; preds = %11
  tail call void @rewind(ptr noundef nonnull %4)
  %15 = add nuw i64 %12, 1
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef false)
  %17 = tail call i64 @fread(ptr noundef %16, i64 noundef 1, i64 noundef %12, ptr noundef nonnull %4)
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 %17
  store i8 0, ptr %18, align 1, !tbaa !19
  %19 = icmp eq i64 %17, %12
  br i1 %19, label %20, label %39

20:                                               ; preds = %14
  %21 = tail call i32 @fgetc(ptr noundef nonnull %4)
  %22 = icmp eq i32 %21, -1
  br i1 %22, label %23, label %39

23:                                               ; preds = %20
  %24 = tail call i32 @fclose(ptr noundef nonnull %4)
  %25 = icmp samesign ugt i64 %12, 2
  br i1 %25, label %26, label %33

26:                                               ; preds = %23
  %27 = tail call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %16, ptr noundef nonnull dereferenceable(3) @.str.33, i64 3)
  %28 = icmp eq i32 %27, 0
  br i1 %28, label %29, label %33

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 3
  %31 = add nsw i64 %12, -3
  %32 = add nsw i64 %12, -2
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %16, ptr nonnull align 1 %30, i64 %32, i1 false)
  br label %33

33:                                               ; preds = %29, %26, %23
  %34 = phi i64 [ %31, %29 ], [ %12, %26 ], [ %12, %23 ]
  %35 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %16) #62
  %36 = icmp eq i64 %35, %34
  br i1 %36, label %116, label %37

37:                                               ; preds = %33
  %38 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.34)
  tail call void @rt_fail(ptr noundef %38, i32 noundef %1) #58
  unreachable

39:                                               ; preds = %8, %20, %14, %11
  tail call void @rewind(ptr noundef nonnull %4)
  %40 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #64
  %41 = icmp eq ptr %40, null
  br i1 %41, label %60, label %42

42:                                               ; preds = %39, %56
  %43 = phi i64 [ %58, %56 ], [ 4096, %39 ]
  %44 = phi ptr [ %57, %56 ], [ %40, %39 ]
  %45 = phi i64 [ %51, %56 ], [ 0, %39 ]
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 %45
  %47 = sub i64 %43, %45
  %48 = tail call i64 @fread(ptr noundef nonnull %46, i64 noundef 1, i64 noundef %47, ptr noundef nonnull %4)
  %49 = icmp eq i64 %48, 0
  br i1 %49, label %61, label %50

50:                                               ; preds = %42
  %51 = add i64 %48, %45
  %52 = icmp eq i64 %51, %43
  br i1 %52, label %53, label %56

53:                                               ; preds = %50
  %54 = shl i64 %43, 1
  %55 = tail call ptr @realloc(ptr noundef nonnull %44, i64 noundef %54) #65
  br label %56

56:                                               ; preds = %53, %50
  %57 = phi ptr [ %55, %53 ], [ %44, %50 ]
  %58 = phi i64 [ %54, %53 ], [ %43, %50 ]
  %59 = icmp eq ptr %57, null
  br i1 %59, label %60, label %42, !llvm.loop !240

60:                                               ; preds = %56, %39
  tail call fastcc void @out_of_memory() #58
  unreachable

61:                                               ; preds = %42
  %62 = tail call i32 @fclose(ptr noundef nonnull %4)
  %63 = icmp ugt i64 %45, 2
  br i1 %63, label %64, label %68

64:                                               ; preds = %61
  %65 = tail call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %44, ptr noundef nonnull dereferenceable(3) @.str.33, i64 3)
  %66 = icmp eq i32 %65, 0
  %67 = select i1 %66, i64 3, i64 0
  br label %68

68:                                               ; preds = %64, %61
  %69 = phi i64 [ 0, %61 ], [ %67, %64 ]
  %70 = getelementptr inbounds nuw i8, ptr %44, i64 %69
  %71 = sub i64 %45, %69
  %72 = add i64 %71, 1
  %73 = tail call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef false)
  %74 = icmp ugt i64 %71, 32
  br i1 %74, label %75, label %76

75:                                               ; preds = %68
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 1 %70, i64 %71, i1 false)
  br label %110

76:                                               ; preds = %68
  %77 = icmp samesign ugt i64 %71, 15
  br i1 %77, label %78, label %82

78:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %79 = getelementptr inbounds i8, ptr %46, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %79, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %73, ptr noundef nonnull readonly align 1 dereferenceable(16) %70, i64 16, i1 false)
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  %81 = getelementptr inbounds i8, ptr %80, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %81, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %110

82:                                               ; preds = %76
  %83 = icmp samesign ugt i64 %71, 7
  br i1 %83, label %84, label %90

84:                                               ; preds = %82
  %85 = load i64, ptr %70, align 1
  %86 = getelementptr inbounds i8, ptr %46, i64 -8
  %87 = load i64, ptr %86, align 1
  store i64 %85, ptr %73, align 1
  %88 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  %89 = getelementptr inbounds i8, ptr %88, i64 -8
  store i64 %87, ptr %89, align 1
  br label %110

90:                                               ; preds = %82
  %91 = icmp samesign ugt i64 %71, 3
  br i1 %91, label %92, label %98

92:                                               ; preds = %90
  %93 = load i32, ptr %70, align 1
  %94 = getelementptr inbounds i8, ptr %46, i64 -4
  %95 = load i32, ptr %94, align 1
  store i32 %93, ptr %73, align 1
  %96 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  %97 = getelementptr inbounds i8, ptr %96, i64 -4
  store i32 %95, ptr %97, align 1
  br label %110

98:                                               ; preds = %90
  %99 = icmp eq i64 %45, %69
  br i1 %99, label %110, label %100

100:                                              ; preds = %98
  %101 = lshr i64 %71, 1
  %102 = getelementptr inbounds nuw i8, ptr %70, i64 %101
  %103 = load i8, ptr %102, align 1, !tbaa !19
  %104 = add nsw i64 %71, -1
  %105 = getelementptr inbounds nuw i8, ptr %70, i64 %104
  %106 = load i8, ptr %105, align 1, !tbaa !19
  %107 = load i8, ptr %70, align 1, !tbaa !19
  store i8 %107, ptr %73, align 1, !tbaa !19
  %108 = getelementptr inbounds nuw i8, ptr %73, i64 %101
  store i8 %103, ptr %108, align 1, !tbaa !19
  %109 = getelementptr inbounds nuw i8, ptr %73, i64 %104
  store i8 %106, ptr %109, align 1, !tbaa !19
  br label %110

110:                                              ; preds = %75, %78, %84, %92, %98, %100
  %111 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  store i8 0, ptr %111, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %44) #45
  %112 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %73) #62
  %113 = icmp eq i64 %112, %71
  br i1 %113, label %116, label %114

114:                                              ; preds = %110
  %115 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.34)
  tail call void @rt_fail(ptr noundef %115, i32 noundef %1) #58
  unreachable

116:                                              ; preds = %33, %110
  %117 = phi ptr [ %73, %110 ], [ %16, %33 ]
  ret ptr %117
}

; Function Attrs: nofree nounwind
declare noundef i32 @fseek(ptr noundef captures(none), i64 noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i64 @ftell(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare void @rewind(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @fgetc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_or(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = call i32 @stat(ptr noundef readonly %0, ptr noundef nonnull %4) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %9 = load i32, ptr %8, align 8, !tbaa !237
  %10 = and i32 %9, 61440
  %11 = icmp eq i32 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.31)
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %20

17:                                               ; preds = %12
  %18 = tail call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %19 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %6, align 8, !tbaa !118
  %7 = load i8, ptr %4, align 1, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %157, label %9

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8
  br label %11

11:                                               ; preds = %9, %153
  %12 = phi ptr [ null, %9 ], [ %154, %153 ]
  %13 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %15, align 8, !tbaa !118
  %16 = call fastcc ptr @csv_cell(ptr noundef %3)
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !115
  %19 = load i64, ptr %15, align 8, !tbaa !114
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %24

21:                                               ; preds = %11, %42
  %22 = phi ptr [ %38, %42 ], [ %16, %11 ]
  tail call fastcc void @grow(ptr noundef nonnull %13)
  %23 = load i64, ptr %17, align 8, !tbaa !115
  br label %24

24:                                               ; preds = %11, %21
  %25 = phi i64 [ %23, %21 ], [ %18, %11 ]
  %26 = phi ptr [ %22, %21 ], [ %16, %11 ]
  br label %27

27:                                               ; preds = %24, %36
  %28 = phi i64 [ %39, %36 ], [ %25, %24 ]
  %29 = phi ptr [ %38, %36 ], [ %26, %24 ]
  %30 = ptrtoint ptr %29 to i64
  %31 = load ptr, ptr %13, align 8, !tbaa !113
  %32 = add i64 %28, 1
  store i64 %32, ptr %17, align 8, !tbaa !115
  %33 = getelementptr inbounds nuw i64, ptr %31, i64 %28
  store i64 %30, ptr %33, align 8, !tbaa !20
  %34 = load ptr, ptr %3, align 8, !tbaa !15
  %35 = load i8, ptr %34, align 1, !tbaa !19
  switch i8 %35, label %43 [
    i8 44, label %36
    i8 0, label %45
  ]

36:                                               ; preds = %27
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 1
  store ptr %37, ptr %3, align 8, !tbaa !15
  %38 = call fastcc ptr @csv_cell(ptr noundef %3)
  %39 = load i64, ptr %17, align 8, !tbaa !115
  %40 = load i64, ptr %15, align 8, !tbaa !114
  %41 = icmp eq i64 %39, %40
  br i1 %41, label %42, label %27, !llvm.loop !241

42:                                               ; preds = %36
  br label %21, !llvm.loop !241

43:                                               ; preds = %27
  %44 = getelementptr inbounds nuw i8, ptr %34, i64 1
  store ptr %44, ptr %3, align 8, !tbaa !15
  br label %45

45:                                               ; preds = %27, %43
  %46 = phi ptr [ %44, %43 ], [ %34, %27 ]
  %47 = icmp eq i64 %28, 0
  br i1 %47, label %48, label %70

48:                                               ; preds = %45
  %49 = load i64, ptr %14, align 8, !tbaa !110
  %50 = icmp ult i64 %49, 2
  br i1 %50, label %51, label %53

51:                                               ; preds = %48
  %52 = load i64, ptr %31, align 8, !tbaa !20
  br label %65

53:                                               ; preds = %48
  %54 = icmp eq i64 %49, 2
  br i1 %54, label %55, label %58

55:                                               ; preds = %53
  %56 = load i32, ptr %31, align 4, !tbaa !6
  %57 = sext i32 %56 to i64
  br label %65

58:                                               ; preds = %53
  %59 = load i8, ptr %31, align 1, !tbaa !19
  %60 = icmp eq i64 %49, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %65

65:                                               ; preds = %51, %55, %58
  %66 = phi i64 [ %52, %51 ], [ %57, %55 ], [ %64, %58 ]
  %67 = inttoptr i64 %66 to ptr
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %153, label %70, !llvm.loop !242

70:                                               ; preds = %65, %45
  %71 = icmp eq ptr %12, null
  br i1 %71, label %153, label %72, !llvm.loop !242

72:                                               ; preds = %70
  %73 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !115
  %75 = icmp ugt i64 %32, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %72
  %77 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.35)
  tail call void @rt_fail(ptr noundef %77, i32 noundef %1) #58
  unreachable

78:                                               ; preds = %72
  %79 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 28
  store i8 1, ptr %80, align 4, !tbaa !177
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 29
  store i8 1, ptr %81, align 1, !tbaa !181
  %82 = load i64, ptr %73, align 8, !tbaa !115
  %83 = icmp eq i64 %82, 0
  br i1 %83, label %86, label %84

84:                                               ; preds = %78
  %85 = getelementptr inbounds nuw i8, ptr %12, i64 24
  br label %98

86:                                               ; preds = %147, %78
  %87 = ptrtoint ptr %79 to i64
  %88 = load i64, ptr %10, align 8, !tbaa !115
  %89 = load i64, ptr %6, align 8, !tbaa !114
  %90 = icmp eq i64 %88, %89
  br i1 %90, label %91, label %93

91:                                               ; preds = %86
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %92 = load i64, ptr %10, align 8, !tbaa !115
  br label %93

93:                                               ; preds = %86, %91
  %94 = phi i64 [ %92, %91 ], [ %88, %86 ]
  %95 = load ptr, ptr %5, align 8, !tbaa !113
  %96 = add i64 %94, 1
  store i64 %96, ptr %10, align 8, !tbaa !115
  %97 = getelementptr inbounds nuw i64, ptr %95, i64 %94
  store i64 %87, ptr %97, align 8, !tbaa !20
  br label %153

98:                                               ; preds = %84, %147
  %99 = phi i64 [ 0, %84 ], [ %150, %147 ]
  %100 = load i64, ptr %85, align 8, !tbaa !110
  %101 = icmp ult i64 %100, 2
  br i1 %101, label %102, label %106

102:                                              ; preds = %98
  %103 = load ptr, ptr %12, align 8, !tbaa !113
  %104 = getelementptr inbounds nuw i64, ptr %103, i64 %99
  %105 = load i64, ptr %104, align 8, !tbaa !20
  br label %121

106:                                              ; preds = %98
  %107 = icmp eq i64 %100, 2
  %108 = load ptr, ptr %12, align 8, !tbaa !113
  br i1 %107, label %109, label %113

109:                                              ; preds = %106
  %110 = getelementptr inbounds nuw i32, ptr %108, i64 %99
  %111 = load i32, ptr %110, align 4, !tbaa !6
  %112 = sext i32 %111 to i64
  br label %121

113:                                              ; preds = %106
  %114 = getelementptr inbounds nuw i8, ptr %108, i64 %99
  %115 = load i8, ptr %114, align 1, !tbaa !19
  %116 = icmp eq i64 %100, 3
  %117 = zext i8 %115 to i64
  %118 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %117
  %119 = ptrtoint ptr %118 to i64
  %120 = select i1 %116, i64 %117, i64 %119
  br label %121

121:                                              ; preds = %102, %109, %113
  %122 = phi i64 [ %105, %102 ], [ %112, %109 ], [ %120, %113 ]
  %123 = load i64, ptr %17, align 8, !tbaa !115
  %124 = icmp ult i64 %99, %123
  br i1 %124, label %125, label %147

125:                                              ; preds = %121
  %126 = load i64, ptr %14, align 8, !tbaa !110
  %127 = icmp ult i64 %126, 2
  br i1 %127, label %128, label %132

128:                                              ; preds = %125
  %129 = load ptr, ptr %13, align 8, !tbaa !113
  %130 = getelementptr inbounds nuw i64, ptr %129, i64 %99
  %131 = load i64, ptr %130, align 8, !tbaa !20
  br label %147

132:                                              ; preds = %125
  %133 = icmp eq i64 %126, 2
  %134 = load ptr, ptr %13, align 8, !tbaa !113
  br i1 %133, label %135, label %139

135:                                              ; preds = %132
  %136 = getelementptr inbounds nuw i32, ptr %134, i64 %99
  %137 = load i32, ptr %136, align 4, !tbaa !6
  %138 = sext i32 %137 to i64
  br label %147

139:                                              ; preds = %132
  %140 = getelementptr inbounds nuw i8, ptr %134, i64 %99
  %141 = load i8, ptr %140, align 1, !tbaa !19
  %142 = icmp eq i64 %126, 3
  %143 = zext i8 %141 to i64
  %144 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %143
  %145 = ptrtoint ptr %144 to i64
  %146 = select i1 %142, i64 %143, i64 %145
  br label %147

147:                                              ; preds = %139, %135, %128, %121
  %148 = phi i64 [ ptrtoint (ptr @.str.10 to i64), %121 ], [ %131, %128 ], [ %138, %135 ], [ %146, %139 ]
  %149 = tail call ptr @rt_map_place(ptr noundef %79, i64 noundef %122)
  store i64 %148, ptr %149, align 8, !tbaa !20
  %150 = add nuw nsw i64 %99, 1
  %151 = load i64, ptr %73, align 8, !tbaa !115
  %152 = icmp ult i64 %150, %151
  br i1 %152, label %98, label %86, !llvm.loop !243

153:                                              ; preds = %70, %65, %93
  %154 = phi ptr [ %12, %93 ], [ %12, %65 ], [ %13, %70 ]
  %155 = load i8, ptr %46, align 1, !tbaa !19
  %156 = icmp eq i8 %155, 0
  br i1 %156, label %157, label %11

157:                                              ; preds = %153, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = load ptr, ptr %0, align 8, !tbaa !15
  %4 = load i8, ptr %3, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 34
  br i1 %5, label %68, label %6

6:                                                ; preds = %1
  %7 = tail call i64 @strcspn(ptr noundef nonnull %3, ptr noundef nonnull @.str.85) #62
  %8 = getelementptr i8, ptr %3, i64 %7
  store ptr %8, ptr %0, align 8, !tbaa !15
  %9 = icmp eq i64 %7, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef false)
  br label %64

12:                                               ; preds = %6
  %13 = load i8, ptr %8, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 44
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = getelementptr i8, ptr %8, i64 -1
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 13
  %19 = sext i1 %18 to i64
  %20 = add i64 %7, %19
  br label %21

21:                                               ; preds = %15, %12
  %22 = phi i64 [ %7, %12 ], [ %20, %15 ]
  %23 = add i64 %22, 1
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %31, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %24, ptr noundef nonnull readonly align 1 dereferenceable(16) %3, i64 16, i1 false)
  %32 = getelementptr inbounds nuw i8, ptr %24, i64 %22
  %33 = getelementptr inbounds i8, ptr %32, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %33, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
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
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = add nsw i64 %22, -1
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = load i8, ptr %3, align 1, !tbaa !19
  store i8 %61, ptr %24, align 1, !tbaa !19
  %62 = getelementptr inbounds nuw i8, ptr %24, i64 %55
  store i8 %57, ptr %62, align 1, !tbaa !19
  %63 = getelementptr inbounds nuw i8, ptr %24, i64 %58
  store i8 %60, ptr %63, align 1, !tbaa !19
  br label %64

64:                                               ; preds = %10, %26, %29, %36, %45, %52, %54
  %65 = phi ptr [ %24, %26 ], [ %24, %29 ], [ %24, %36 ], [ %24, %45 ], [ %24, %52 ], [ %24, %54 ], [ %11, %10 ]
  %66 = phi i64 [ %22, %26 ], [ %22, %29 ], [ %22, %36 ], [ %22, %45 ], [ 0, %52 ], [ %22, %54 ], [ 0, %10 ]
  %67 = getelementptr inbounds nuw i8, ptr %65, i64 %66
  store i8 0, ptr %67, align 1, !tbaa !19
  br label %98

68:                                               ; preds = %1
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %70

70:                                               ; preds = %78, %68
  %71 = phi i64 [ 1, %68 ], [ %81, %78 ]
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 %71
  %73 = load i8, ptr %72, align 1, !tbaa !19
  switch i8 %73, label %78 [
    i8 0, label %82
    i8 34, label %74
  ]

74:                                               ; preds = %70
  %75 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %76 = load i8, ptr %75, align 1, !tbaa !19
  %77 = icmp eq i8 %76, 34
  br i1 %77, label %78, label %82

78:                                               ; preds = %70, %74
  %79 = icmp eq i8 %73, 34
  %80 = select i1 %79, i64 2, i64 1
  %81 = add nuw nsw i64 %71, %80
  br label %70, !llvm.loop !244

82:                                               ; preds = %70, %74
  %83 = tail call fastcc ptr @rt_alloc(i64 noundef %71, i1 noundef false)
  %84 = icmp samesign ugt i64 %71, 1
  br i1 %84, label %85, label %94

85:                                               ; preds = %82, %85
  %86 = phi ptr [ %89, %85 ], [ %83, %82 ]
  %87 = phi ptr [ %92, %85 ], [ %69, %82 ]
  %88 = load i8, ptr %87, align 1, !tbaa !19
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 1
  store i8 %88, ptr %86, align 1, !tbaa !19
  %90 = icmp eq i8 %88, 34
  %91 = select i1 %90, i64 2, i64 1
  %92 = getelementptr inbounds nuw i8, ptr %87, i64 %91
  %93 = icmp ult ptr %92, %72
  br i1 %93, label %85, label %94, !llvm.loop !245

94:                                               ; preds = %85, %82
  %95 = phi ptr [ %83, %82 ], [ %89, %85 ]
  store i8 0, ptr %95, align 1, !tbaa !19
  %96 = tail call i64 @strcspn(ptr noundef nonnull %72, ptr noundef nonnull @.str.85) #62
  %97 = getelementptr inbounds nuw i8, ptr %72, i64 %96
  store ptr %97, ptr %0, align 8, !tbaa !15
  br label %98

98:                                               ; preds = %94, %64
  %99 = phi ptr [ %65, %64 ], [ %83, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull readonly @.str.36)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #62
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef readonly %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #58
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_append(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull readonly @.str.37)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #62
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef readonly %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #58
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.31)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 3, ptr %9, align 8, !tbaa !110
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef 4096, i1 noundef false)
  store ptr %10, ptr %8, align 8, !tbaa !113
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 4096, ptr %11, align 8, !tbaa !114
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !115
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 %13
  %15 = sub i64 4096, %13
  %16 = tail call i64 @fread(ptr noundef %14, i64 noundef 1, i64 noundef %15, ptr noundef nonnull %3)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %35, label %18

18:                                               ; preds = %7, %27
  %19 = phi i64 [ %33, %27 ], [ %16, %7 ]
  %20 = load i64, ptr %12, align 8, !tbaa !115
  %21 = add i64 %20, %19
  store i64 %21, ptr %12, align 8, !tbaa !115
  %22 = load i64, ptr %11, align 8, !tbaa !114
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %24, label %27

24:                                               ; preds = %18
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %25 = load i64, ptr %12, align 8, !tbaa !115
  %26 = load i64, ptr %11, align 8, !tbaa !114
  br label %27

27:                                               ; preds = %24, %18
  %28 = phi i64 [ %26, %24 ], [ %22, %18 ]
  %29 = phi i64 [ %25, %24 ], [ %21, %18 ]
  %30 = load ptr, ptr %8, align 8, !tbaa !113
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %29
  %32 = sub i64 %28, %29
  %33 = tail call i64 @fread(ptr noundef %31, i64 noundef 1, i64 noundef %32, ptr noundef nonnull %3)
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %35, label %18, !llvm.loop !246

35:                                               ; preds = %27, %7
  %36 = tail call i32 @fclose(ptr noundef nonnull %3)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !115
  %6 = tail call i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = tail call noalias ptr @malloc(i64 noundef %6) #64
  %8 = icmp eq ptr %7, null
  br i1 %8, label %18, label %9

9:                                                ; preds = %3
  %10 = icmp eq i64 %5, 0
  br i1 %10, label %19, label %11

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !110
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !113
  br label %23

18:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #58
  unreachable

19:                                               ; preds = %48, %9
  %20 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.36)
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %54

22:                                               ; preds = %19
  tail call void @free(ptr noundef nonnull %7) #45
  br label %62

23:                                               ; preds = %11, %48
  %24 = phi i64 [ 0, %11 ], [ %52, %48 ]
  br i1 %14, label %25, label %28

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i64, ptr %17, i64 %24
  %27 = load i64, ptr %26, align 8, !tbaa !20
  br label %39

28:                                               ; preds = %23
  br i1 %15, label %29, label %33

29:                                               ; preds = %28
  %30 = getelementptr inbounds nuw i32, ptr %17, i64 %24
  %31 = load i32, ptr %30, align 4, !tbaa !6
  %32 = sext i32 %31 to i64
  br label %39

33:                                               ; preds = %28
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 %24
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = zext i8 %35 to i64
  %37 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %36
  %38 = ptrtoint ptr %37 to i64
  br i1 %16, label %48, label %39

39:                                               ; preds = %33, %25, %29
  %40 = phi i64 [ %27, %25 ], [ %32, %29 ], [ %38, %33 ]
  %41 = icmp ugt i64 %40, 255
  br i1 %41, label %42, label %48

42:                                               ; preds = %39
  tail call void @free(ptr noundef nonnull %7) #45
  %43 = tail call ptr @rt_int_text(i64 noundef %40)
  %44 = tail call ptr @rt_join(ptr noundef nonnull @.str.38, ptr noundef %43)
  %45 = tail call ptr @rt_int_text(i64 noundef %24)
  %46 = tail call ptr @rt_join(ptr noundef nonnull @.str.39, ptr noundef %45)
  %47 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %46)
  tail call void @rt_fail(ptr noundef %47, i32 noundef %2) #58
  unreachable

48:                                               ; preds = %33, %39
  %49 = phi i64 [ %40, %39 ], [ %36, %33 ]
  %50 = trunc nuw i64 %49 to i8
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 %24
  store i8 %50, ptr %51, align 1, !tbaa !19
  %52 = add nuw i64 %24, 1
  %53 = icmp eq i64 %52, %5
  br i1 %53, label %19, label %23, !llvm.loop !247

54:                                               ; preds = %19
  %55 = load i64, ptr %4, align 8, !tbaa !115
  %56 = tail call i64 @fwrite(ptr noundef nonnull %7, i64 noundef 1, i64 noundef %55, ptr noundef nonnull %20)
  %57 = load i64, ptr %4, align 8, !tbaa !115
  %58 = icmp eq i64 %56, %57
  %59 = tail call i32 @fclose(ptr noundef nonnull %20)
  %60 = icmp eq i32 %59, 0
  %61 = select i1 %60, i1 %58, i1 false
  tail call void @free(ptr noundef nonnull %7) #45
  br i1 %61, label %64, label %62

62:                                               ; preds = %22, %54
  %63 = tail call ptr @rt_join(ptr noundef nonnull @.str.40, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %63, i32 noundef %2) #58
  unreachable

64:                                               ; preds = %54
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0) #45
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1) #45
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i32 noundef 511) #45
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call ptr @__errno_location() #63
  %6 = load i32, ptr %5, align 4, !tbaa !6
  %7 = icmp eq i32 %6, 17
  %8 = zext i1 %7 to i64
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i64 [ 1, %1 ], [ %8, %4 ]
  ret i64 %10
}

; Function Attrs: nofree nounwind
declare noundef i32 @mkdir(ptr noundef readonly captures(none), i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_start_arguments(i32 noundef %0, ptr noundef %1) local_unnamed_addr #4 {
  store i32 %0, ptr @argument_count, align 4, !tbaa !6
  store ptr %1, ptr @argument_values, align 8, !tbaa !227
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %union.pthread_attr_t, align 8
  %5 = alloca i64, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #45
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #45
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #45
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #45
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #58
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @read(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #45
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !248

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @close(i32 noundef %20) #45
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @close(i32 noundef %22) #45
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @pipe(ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #32 {
  tail call fastcc void @find_stack()
  tail call void %0() #45
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i64 @fwrite(ptr nonnull @.str.88, i64 8, i64 1, ptr %2)
  %4 = load ptr, ptr @test_name, align 8, !tbaa !15
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fputs(ptr noundef %4, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputc(i32 10, ptr %7)
  %9 = load ptr, ptr @stdout, align 8, !tbaa !17
  %10 = tail call i32 @fflush(ptr noundef %9)
  %11 = load i64, ptr @passed, align 8, !tbaa !20
  %12 = add nsw i64 %11, 1
  store i64 %12, ptr @passed, align 8, !tbaa !20
  %13 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %14 = tail call i64 @write(i32 noundef %13, ptr noundef nonnull @.str.10, i64 noundef 1) #45
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #61
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @pause() #45
  br label %17
}

; Function Attrs: nofree
declare noundef i64 @read(i32 noundef, ptr noundef captures(none), i64 noundef) local_unnamed_addr #38

declare i32 @close(i32 noundef) local_unnamed_addr #39

; Function Attrs: nofree nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #9 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.41, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %union.pthread_attr_t, align 8
  %6 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  store ptr %2, ptr %4, align 8, !tbaa !249
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !251
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !252
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store <2 x i32> <i32 1, i32 0>, ptr %12, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #45
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #45
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #45
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !251
  %19 = load ptr, ptr %10, align 8, !tbaa !252
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #45
  br label %25

21:                                               ; preds = %3
  %22 = load i64, ptr %6, align 8, !tbaa !20
  %23 = call i32 @pthread_join(i64 noundef %22, ptr noundef null) #45
  %24 = load i32, ptr %12, align 8, !tbaa !253
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !249
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !251
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !252
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #45
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !253
  ret ptr null
}

declare i32 @pthread_join(i64 noundef, ptr noundef) local_unnamed_addr #39

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = alloca [16 x i8], align 1
  %2 = load i32, ptr @argument_count, align 4, !tbaa !6
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 3
  %5 = icmp sgt i32 %2, 0
  %6 = icmp ult i64 %4, 65
  %7 = select i1 %5, i1 %6, i1 false
  br i1 %7, label %8, label %13

8:                                                ; preds = %0
  %9 = add nuw nsw i64 %4, 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 1, ptr %11, align 8, !tbaa !110
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store ptr %12, ptr %10, align 8, !tbaa !113
  br label %19

13:                                               ; preds = %0
  %14 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !110
  %16 = icmp eq i32 %2, 0
  br i1 %16, label %19, label %17

17:                                               ; preds = %13
  %18 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef true)
  store ptr %18, ptr %14, align 8, !tbaa !113
  br label %19

19:                                               ; preds = %8, %13, %17
  %20 = phi ptr [ %14, %13 ], [ %14, %17 ], [ %10, %8 ]
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %3, ptr %21, align 8, !tbaa !114
  %22 = load i32, ptr @argument_count, align 4, !tbaa !6
  %23 = icmp sgt i32 %22, 0
  br i1 %23, label %24, label %26

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 8
  br label %27

26:                                               ; preds = %82, %19
  ret ptr %20

27:                                               ; preds = %24, %82
  %28 = phi i64 [ 0, %24 ], [ %87, %82 ]
  %29 = load ptr, ptr @argument_values, align 8, !tbaa !227
  %30 = getelementptr inbounds nuw ptr, ptr %29, i64 %28
  %31 = load ptr, ptr %30, align 8, !tbaa !15
  %32 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %31) #62
  %33 = add i64 %32, 1
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %1, ptr noundef nonnull readonly align 1 dereferenceable(16) %41, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %34, ptr noundef nonnull readonly align 1 dereferenceable(16) %31, i64 16, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  %43 = getelementptr inbounds i8, ptr %42, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %43, ptr noundef nonnull align 1 dereferenceable(16) %1, i64 16, i1 false)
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
  %67 = load i8, ptr %66, align 1, !tbaa !19
  %68 = add nsw i64 %32, -1
  %69 = getelementptr inbounds nuw i8, ptr %31, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = load i8, ptr %31, align 1, !tbaa !19
  store i8 %71, ptr %34, align 1, !tbaa !19
  %72 = getelementptr inbounds nuw i8, ptr %34, i64 %65
  store i8 %67, ptr %72, align 1, !tbaa !19
  %73 = getelementptr inbounds nuw i8, ptr %34, i64 %68
  store i8 %70, ptr %73, align 1, !tbaa !19
  br label %74

74:                                               ; preds = %36, %39, %46, %55, %62, %64
  %75 = getelementptr inbounds nuw i8, ptr %34, i64 %32
  store i8 0, ptr %75, align 1, !tbaa !19
  %76 = ptrtoint ptr %34 to i64
  %77 = load i64, ptr %25, align 8, !tbaa !115
  %78 = load i64, ptr %21, align 8, !tbaa !114
  %79 = icmp eq i64 %77, %78
  br i1 %79, label %80, label %82

80:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %20)
  %81 = load i64, ptr %25, align 8, !tbaa !115
  br label %82

82:                                               ; preds = %74, %80
  %83 = phi i64 [ %81, %80 ], [ %77, %74 ]
  %84 = load ptr, ptr %20, align 8, !tbaa !113
  %85 = add i64 %83, 1
  store i64 %85, ptr %25, align 8, !tbaa !115
  %86 = getelementptr inbounds nuw i64, ptr %84, i64 %83
  store i64 %76, ptr %86, align 8, !tbaa !20
  %87 = add nuw nsw i64 %28, 1
  %88 = load i32, ptr @argument_count, align 4, !tbaa !6
  %89 = sext i32 %88 to i64
  %90 = icmp slt i64 %87, %89
  br i1 %90, label %27, label %26, !llvm.loop !254
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 256) i64 @rt_run_program(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc i64 @run_program(ptr noundef %0, ptr noundef null, ptr noundef null)
  ret i64 %2
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i64 -1, 256) i64 @run_program(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca i32, align 4
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !115
  %9 = shl i64 %8, 3
  %10 = add i64 %9, 8
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef true)
  %12 = load i64, ptr %7, align 8, !tbaa !115
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %21, label %14

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !110
  %17 = icmp ult i64 %16, 2
  %18 = icmp eq i64 %16, 2
  %19 = icmp eq i64 %16, 3
  %20 = load ptr, ptr %0, align 8, !tbaa !113
  br label %24

21:                                               ; preds = %41, %3
  %22 = tail call i32 @fork() #45
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %47, label %66

24:                                               ; preds = %14, %41
  %25 = phi i64 [ 0, %14 ], [ %45, %41 ]
  br i1 %17, label %26, label %29

26:                                               ; preds = %24
  %27 = getelementptr inbounds nuw i64, ptr %20, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !20
  br label %41

29:                                               ; preds = %24
  br i1 %18, label %30, label %34

30:                                               ; preds = %29
  %31 = getelementptr inbounds nuw i32, ptr %20, i64 %25
  %32 = load i32, ptr %31, align 4, !tbaa !6
  %33 = sext i32 %32 to i64
  br label %41

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %20, i64 %25
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = zext i8 %36 to i64
  %38 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %37
  %39 = ptrtoint ptr %38 to i64
  %40 = select i1 %19, i64 %37, i64 %39
  br label %41

41:                                               ; preds = %26, %30, %34
  %42 = phi i64 [ %28, %26 ], [ %33, %30 ], [ %40, %34 ]
  %43 = inttoptr i64 %42 to ptr
  %44 = getelementptr inbounds nuw ptr, ptr %11, i64 %25
  store ptr %43, ptr %44, align 8, !tbaa !15
  %45 = add nuw nsw i64 %25, 1
  %46 = icmp eq i64 %45, %12
  br i1 %46, label %21, label %24, !llvm.loop !255

47:                                               ; preds = %21
  %48 = icmp eq ptr %2, null
  br i1 %48, label %63, label %49

49:                                               ; preds = %47
  %50 = load i8, ptr %1, align 1, !tbaa !19
  %51 = icmp eq i8 %50, 0
  %52 = select i1 %51, ptr @.str.89, ptr %1
  %53 = load ptr, ptr @stdin, align 8, !tbaa !17
  %54 = tail call ptr @freopen(ptr noundef nonnull %52, ptr noundef nonnull @.str.31, ptr noundef %53) #45
  %55 = icmp eq ptr %54, null
  br i1 %55, label %60, label %56

56:                                               ; preds = %49
  %57 = load ptr, ptr @stdout, align 8, !tbaa !17
  %58 = tail call ptr @freopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.36, ptr noundef %57) #45
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %61

60:                                               ; preds = %56, %49
  tail call void @_exit(i32 noundef 127) #59
  unreachable

61:                                               ; preds = %56
  %62 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #45
  br label %63

63:                                               ; preds = %47, %61
  %64 = load ptr, ptr %11, align 8, !tbaa !15
  %65 = tail call i32 @execvp(ptr noundef %64, ptr noundef nonnull %11) #45
  tail call void @_exit(i32 noundef 127) #59
  unreachable

66:                                               ; preds = %21
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %67 = icmp slt i32 %22, 0
  br i1 %67, label %81, label %68

68:                                               ; preds = %66
  %69 = call i32 @waitpid(i32 noundef %22, ptr noundef nonnull %4, i32 noundef 0) #45
  %70 = icmp slt i32 %69, 0
  br i1 %70, label %81, label %71

71:                                               ; preds = %68
  %72 = load i32, ptr %4, align 4, !tbaa !6
  %73 = and i32 %72, 127
  %74 = icmp eq i32 %73, 0
  br i1 %74, label %75, label %81

75:                                               ; preds = %71
  %76 = lshr i32 %72, 8
  %77 = and i32 %76, 255
  %78 = icmp eq i32 %77, 127
  %79 = select i1 %78, i32 -1, i32 %77
  %80 = sext i32 %79 to i64
  br label %81

81:                                               ; preds = %66, %68, %71, %75
  %82 = phi i64 [ %80, %75 ], [ -1, %71 ], [ -1, %68 ], [ -1, %66 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i64 %82
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 256) i64 @rt_run_with_files(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc i64 @run_program(ptr noundef %0, ptr noundef %1, ptr noundef %2)
  ret i64 %4
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_random_bits() local_unnamed_addr #6 {
  %1 = alloca %struct.timespec, align 8
  %2 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !20
  %3 = icmp eq i64 %2, 0
  br i1 %3, label %4, label %13

4:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #45
  %6 = load i64, ptr %1, align 8, !tbaa !256
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !257
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  br label %13

13:                                               ; preds = %4, %0
  %14 = phi i64 [ %12, %4 ], [ %2, %0 ]
  %15 = add i64 %14, -7046029254386353131
  store i64 %15, ptr @rt_random_bits.state, align 8, !tbaa !20
  %16 = lshr i64 %15, 30
  %17 = xor i64 %16, %15
  %18 = mul i64 %17, -4658895280553007687
  %19 = lshr i64 %18, 27
  %20 = xor i64 %19, %18
  %21 = mul i64 %20, -7723592293110705685
  %22 = lshr i64 %21, 31
  %23 = xor i64 %22, %21
  ret i64 %23
}

; Function Attrs: nounwind
declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #37

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.42, i32 noundef %2) #58
  unreachable

8:                                                ; preds = %3
  %9 = sub i64 %1, %0
  %10 = add i64 %9, 1
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %12, label %35

12:                                               ; preds = %8
  %13 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !20
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %24

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #45
  %17 = load i64, ptr %5, align 8, !tbaa !256
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !257
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %24

24:                                               ; preds = %12, %15
  %25 = phi i64 [ %23, %15 ], [ %13, %12 ]
  %26 = add i64 %25, -7046029254386353131
  store i64 %26, ptr @rt_random_bits.state, align 8, !tbaa !20
  %27 = lshr i64 %26, 30
  %28 = xor i64 %27, %26
  %29 = mul i64 %28, -4658895280553007687
  %30 = lshr i64 %29, 27
  %31 = xor i64 %30, %29
  %32 = mul i64 %31, -7723592293110705685
  %33 = lshr i64 %32, 31
  %34 = xor i64 %33, %32
  br label %66

35:                                               ; preds = %8
  %36 = urem i64 -1, %10
  %37 = xor i64 %36, -1
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %39 = ptrtoint ptr %4 to i64
  %40 = load i64, ptr @rt_random_bits.state, align 8, !tbaa !20
  br label %41

41:                                               ; preds = %51, %35
  %42 = phi i64 [ %53, %51 ], [ %40, %35 ]
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %44, label %51

44:                                               ; preds = %41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #45
  %46 = load i64, ptr %4, align 8, !tbaa !256
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !257
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %51

51:                                               ; preds = %41, %44
  %52 = phi i64 [ %50, %44 ], [ %42, %41 ]
  %53 = add i64 %52, -7046029254386353131
  store i64 %53, ptr @rt_random_bits.state, align 8, !tbaa !20
  %54 = lshr i64 %53, 30
  %55 = xor i64 %54, %53
  %56 = mul i64 %55, -4658895280553007687
  %57 = lshr i64 %56, 27
  %58 = xor i64 %57, %56
  %59 = mul i64 %58, -7723592293110705685
  %60 = lshr i64 %59, 31
  %61 = xor i64 %60, %59
  %62 = icmp ult i64 %61, %37
  br i1 %62, label %63, label %41, !llvm.loop !258

63:                                               ; preds = %51
  %64 = urem i64 %61, %10
  %65 = add i64 %64, %0
  br label %66

66:                                               ; preds = %63, %24
  %67 = phi i64 [ %34, %24 ], [ %65, %63 ]
  ret i64 %67
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_local_now() local_unnamed_addr #6 {
  %1 = alloca %struct.timespec, align 8
  %2 = alloca %struct.tm, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #45
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #45
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %6 = load i32, ptr %5, align 4, !tbaa !259
  %7 = add nsw i32 %6, 1900
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %10 = load i32, ptr %9, align 8, !tbaa !261
  %11 = add nsw i32 %10, 1
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %14 = load i32, ptr %13, align 4, !tbaa !262
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i32, ptr %16, align 8, !tbaa !263
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %20 = load i32, ptr %19, align 4, !tbaa !264
  %21 = sext i32 %20 to i64
  %22 = load i32, ptr %2, align 8, !tbaa !265
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !257
  %26 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef true)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  store ptr %27, ptr %26, align 8, !tbaa !113
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store <2 x i64> <i64 7, i64 0>, ptr %28, align 8, !tbaa !118
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !115
  %31 = icmp eq i64 %30, 7
  br i1 %31, label %32, label %36

32:                                               ; preds = %0
  call fastcc void @grow(ptr noundef nonnull %26)
  %33 = load i64, ptr %29, align 8, !tbaa !115
  %34 = load ptr, ptr %26, align 8, !tbaa !113
  %35 = load i64, ptr %28, align 8, !tbaa !114
  br label %36

36:                                               ; preds = %0, %32
  %37 = phi i64 [ %35, %32 ], [ 7, %0 ]
  %38 = phi ptr [ %34, %32 ], [ %27, %0 ]
  %39 = phi i64 [ %33, %32 ], [ %30, %0 ]
  %40 = add i64 %39, 1
  store i64 %40, ptr %29, align 8, !tbaa !115
  %41 = getelementptr inbounds nuw i64, ptr %38, i64 %39
  store i64 %8, ptr %41, align 8, !tbaa !20
  %42 = icmp eq i64 %40, %37
  br i1 %42, label %43, label %47

43:                                               ; preds = %36
  call fastcc void @grow(ptr noundef nonnull %26)
  %44 = load i64, ptr %29, align 8, !tbaa !115
  %45 = load ptr, ptr %26, align 8, !tbaa !113
  %46 = load i64, ptr %28, align 8, !tbaa !114
  br label %47

47:                                               ; preds = %43, %36
  %48 = phi i64 [ %46, %43 ], [ %37, %36 ]
  %49 = phi ptr [ %45, %43 ], [ %38, %36 ]
  %50 = phi i64 [ %44, %43 ], [ %40, %36 ]
  %51 = add i64 %50, 1
  store i64 %51, ptr %29, align 8, !tbaa !115
  %52 = getelementptr inbounds nuw i64, ptr %49, i64 %50
  store i64 %12, ptr %52, align 8, !tbaa !20
  %53 = icmp eq i64 %51, %48
  br i1 %53, label %54, label %58

54:                                               ; preds = %47
  call fastcc void @grow(ptr noundef nonnull %26)
  %55 = load i64, ptr %29, align 8, !tbaa !115
  %56 = load ptr, ptr %26, align 8, !tbaa !113
  %57 = load i64, ptr %28, align 8, !tbaa !114
  br label %58

58:                                               ; preds = %54, %47
  %59 = phi i64 [ %57, %54 ], [ %48, %47 ]
  %60 = phi ptr [ %56, %54 ], [ %49, %47 ]
  %61 = phi i64 [ %55, %54 ], [ %51, %47 ]
  %62 = add i64 %61, 1
  store i64 %62, ptr %29, align 8, !tbaa !115
  %63 = getelementptr inbounds nuw i64, ptr %60, i64 %61
  store i64 %15, ptr %63, align 8, !tbaa !20
  %64 = icmp eq i64 %62, %59
  br i1 %64, label %65, label %69

65:                                               ; preds = %58
  call fastcc void @grow(ptr noundef nonnull %26)
  %66 = load i64, ptr %29, align 8, !tbaa !115
  %67 = load ptr, ptr %26, align 8, !tbaa !113
  %68 = load i64, ptr %28, align 8, !tbaa !114
  br label %69

69:                                               ; preds = %65, %58
  %70 = phi i64 [ %68, %65 ], [ %59, %58 ]
  %71 = phi ptr [ %67, %65 ], [ %60, %58 ]
  %72 = phi i64 [ %66, %65 ], [ %62, %58 ]
  %73 = add i64 %72, 1
  store i64 %73, ptr %29, align 8, !tbaa !115
  %74 = getelementptr inbounds nuw i64, ptr %71, i64 %72
  store i64 %18, ptr %74, align 8, !tbaa !20
  %75 = icmp eq i64 %73, %70
  br i1 %75, label %76, label %80

76:                                               ; preds = %69
  call fastcc void @grow(ptr noundef nonnull %26)
  %77 = load i64, ptr %29, align 8, !tbaa !115
  %78 = load ptr, ptr %26, align 8, !tbaa !113
  %79 = load i64, ptr %28, align 8, !tbaa !114
  br label %80

80:                                               ; preds = %76, %69
  %81 = phi i64 [ %79, %76 ], [ %70, %69 ]
  %82 = phi ptr [ %78, %76 ], [ %71, %69 ]
  %83 = phi i64 [ %77, %76 ], [ %73, %69 ]
  %84 = add i64 %83, 1
  store i64 %84, ptr %29, align 8, !tbaa !115
  %85 = getelementptr inbounds nuw i64, ptr %82, i64 %83
  store i64 %21, ptr %85, align 8, !tbaa !20
  %86 = icmp eq i64 %84, %81
  br i1 %86, label %87, label %91

87:                                               ; preds = %80
  call fastcc void @grow(ptr noundef nonnull %26)
  %88 = load i64, ptr %29, align 8, !tbaa !115
  %89 = load ptr, ptr %26, align 8, !tbaa !113
  %90 = load i64, ptr %28, align 8, !tbaa !114
  br label %91

91:                                               ; preds = %87, %80
  %92 = phi i64 [ %90, %87 ], [ %81, %80 ]
  %93 = phi ptr [ %89, %87 ], [ %82, %80 ]
  %94 = phi i64 [ %88, %87 ], [ %84, %80 ]
  %95 = add i64 %94, 1
  store i64 %95, ptr %29, align 8, !tbaa !115
  %96 = getelementptr inbounds nuw i64, ptr %93, i64 %94
  store i64 %23, ptr %96, align 8, !tbaa !20
  %97 = icmp eq i64 %95, %92
  br i1 %97, label %98, label %101

98:                                               ; preds = %91
  call fastcc void @grow(ptr noundef nonnull %26)
  %99 = load i64, ptr %29, align 8, !tbaa !115
  %100 = load ptr, ptr %26, align 8, !tbaa !113
  br label %101

101:                                              ; preds = %98, %91
  %102 = phi ptr [ %100, %98 ], [ %93, %91 ]
  %103 = phi i64 [ %99, %98 ], [ %95, %91 ]
  %104 = sdiv i64 %25, 1000000
  %105 = add i64 %103, 1
  store i64 %105, ptr %29, align 8, !tbaa !115
  %106 = getelementptr inbounds nuw i64, ptr %102, i64 %103
  store i64 %104, ptr %106, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret ptr %26
}

; Function Attrs: nounwind
declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #45
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [16 x i8], align 1
  %5 = alloca [4 x i8], align 4
  %6 = alloca %struct.tm, align 8
  %7 = alloca i64, align 8
  %8 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.43) #62
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %152, label %10

10:                                               ; preds = %3
  %11 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %11, label %56 [
    i8 0, label %74
    i8 47, label %149
  ]

12:                                               ; preds = %59
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %13

13:                                               ; preds = %12, %67
  %14 = load i8, ptr %0, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 47
  br i1 %15, label %149, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.47) #62
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %149

19:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i32 0, ptr %5, align 4
  %20 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %21 = add i64 %20, 1
  %22 = add i64 %20, 25
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %23, ptr noundef nonnull readonly align 1 dereferenceable(24) @.str.45, i64 24, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull readonly align 1 %0, i64 %21, i1 false)
  %25 = tail call noalias ptr @fopen(ptr noundef nonnull %23, ptr noundef nonnull @.str.31)
  %26 = icmp eq ptr %25, null
  br i1 %26, label %34, label %27

27:                                               ; preds = %19
  %28 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %25)
  %29 = icmp eq i64 %28, 4
  %30 = load i32, ptr %5, align 4
  %31 = icmp eq i32 %30, 1718180436
  %32 = select i1 %29, i1 %31, i1 false
  %33 = tail call i32 @fclose(ptr noundef nonnull %25)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br i1 %32, label %74, label %35, !llvm.loop !266

34:                                               ; preds = %19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %35

35:                                               ; preds = %34, %27
  %36 = load i8, ptr %0, align 1, !tbaa !19
  %37 = icmp eq i8 %36, 47
  br i1 %37, label %149, label %38

38:                                               ; preds = %35
  %39 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.47) #62
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %149

41:                                               ; preds = %38
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i32 0, ptr %5, align 4
  %42 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %43 = add i64 %42, 1
  %44 = add i64 %42, 15
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %45, ptr noundef nonnull readonly align 1 dereferenceable(14) @.str.46, i64 14, i1 false)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 14
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %46, ptr nonnull readonly align 1 %0, i64 %43, i1 false)
  %47 = tail call noalias ptr @fopen(ptr noundef nonnull %45, ptr noundef nonnull @.str.31)
  %48 = icmp eq ptr %47, null
  br i1 %48, label %148, label %49

49:                                               ; preds = %41
  %50 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %47)
  %51 = icmp eq i64 %50, 4
  %52 = load i32, ptr %5, align 4
  %53 = icmp eq i32 %52, 1718180436
  %54 = select i1 %51, i1 %53, i1 false
  %55 = tail call i32 @fclose(ptr noundef nonnull %47)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br i1 %54, label %74, label %149

56:                                               ; preds = %10
  %57 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.47) #62
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %149

59:                                               ; preds = %56
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i32 0, ptr %5, align 4
  %60 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %61 = add i64 %60, 1
  %62 = add i64 %60, 21
  %63 = tail call fastcc ptr @rt_alloc(i64 noundef %62, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(20) %63, ptr noundef nonnull readonly align 1 dereferenceable(20) @.str.44, i64 20, i1 false)
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %64, ptr nonnull readonly align 1 %0, i64 %61, i1 false)
  %65 = tail call noalias ptr @fopen(ptr noundef nonnull %63, ptr noundef nonnull @.str.31)
  %66 = icmp eq ptr %65, null
  br i1 %66, label %12, label %67

67:                                               ; preds = %59
  %68 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %65)
  %69 = icmp eq i64 %68, 4
  %70 = load i32, ptr %5, align 4
  %71 = icmp eq i32 %70, 1718180436
  %72 = select i1 %69, i1 %71, i1 false
  %73 = tail call i32 @fclose(ptr noundef nonnull %65)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br i1 %72, label %74, label %13, !llvm.loop !266

74:                                               ; preds = %67, %27, %10, %49
  %75 = tail call ptr @getenv(ptr noundef nonnull @.str.49) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  store i64 %1, ptr %7, align 8, !tbaa !20
  %76 = icmp eq ptr %75, null
  br i1 %76, label %122, label %77

77:                                               ; preds = %74
  %78 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %75) #62
  %79 = add i64 %78, 1
  %80 = tail call fastcc ptr @rt_alloc(i64 noundef %79, i1 noundef false)
  %81 = icmp ugt i64 %78, 32
  br i1 %81, label %82, label %83

82:                                               ; preds = %77
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %80, ptr nonnull readonly align 1 %75, i64 %78, i1 false)
  br label %120

83:                                               ; preds = %77
  %84 = icmp samesign ugt i64 %78, 15
  br i1 %84, label %85, label %90

85:                                               ; preds = %83
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %86 = getelementptr inbounds nuw i8, ptr %75, i64 %78
  %87 = getelementptr inbounds i8, ptr %86, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %4, ptr noundef nonnull readonly align 1 dereferenceable(16) %87, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %80, ptr noundef nonnull readonly align 1 dereferenceable(16) %75, i64 16, i1 false)
  %88 = getelementptr inbounds nuw i8, ptr %80, i64 %78
  %89 = getelementptr inbounds i8, ptr %88, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %89, ptr noundef nonnull align 1 dereferenceable(16) %4, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %120

90:                                               ; preds = %83
  %91 = icmp samesign ugt i64 %78, 7
  br i1 %91, label %92, label %99

92:                                               ; preds = %90
  %93 = load i64, ptr %75, align 1
  %94 = getelementptr inbounds nuw i8, ptr %75, i64 %78
  %95 = getelementptr inbounds i8, ptr %94, i64 -8
  %96 = load i64, ptr %95, align 1
  store i64 %93, ptr %80, align 1
  %97 = getelementptr inbounds nuw i8, ptr %80, i64 %78
  %98 = getelementptr inbounds i8, ptr %97, i64 -8
  store i64 %96, ptr %98, align 1
  br label %120

99:                                               ; preds = %90
  %100 = icmp samesign ugt i64 %78, 3
  br i1 %100, label %101, label %108

101:                                              ; preds = %99
  %102 = load i32, ptr %75, align 1
  %103 = getelementptr inbounds nuw i8, ptr %75, i64 %78
  %104 = getelementptr inbounds i8, ptr %103, i64 -4
  %105 = load i32, ptr %104, align 1
  store i32 %102, ptr %80, align 1
  %106 = getelementptr inbounds nuw i8, ptr %80, i64 %78
  %107 = getelementptr inbounds i8, ptr %106, i64 -4
  store i32 %105, ptr %107, align 1
  br label %120

108:                                              ; preds = %99
  %109 = icmp eq i64 %78, 0
  br i1 %109, label %120, label %110

110:                                              ; preds = %108
  %111 = lshr i64 %78, 1
  %112 = getelementptr inbounds nuw i8, ptr %75, i64 %111
  %113 = load i8, ptr %112, align 1, !tbaa !19
  %114 = add nsw i64 %78, -1
  %115 = getelementptr inbounds nuw i8, ptr %75, i64 %114
  %116 = load i8, ptr %115, align 1, !tbaa !19
  %117 = load i8, ptr %75, align 1, !tbaa !19
  store i8 %117, ptr %80, align 1, !tbaa !19
  %118 = getelementptr inbounds nuw i8, ptr %80, i64 %111
  store i8 %113, ptr %118, align 1, !tbaa !19
  %119 = getelementptr inbounds nuw i8, ptr %80, i64 %114
  store i8 %116, ptr %119, align 1, !tbaa !19
  br label %120

120:                                              ; preds = %82, %85, %92, %101, %108, %110
  %121 = getelementptr inbounds nuw i8, ptr %80, i64 %78
  store i8 0, ptr %121, align 1, !tbaa !19
  br label %122

122:                                              ; preds = %120, %74
  %123 = phi ptr [ %80, %120 ], [ null, %74 ]
  %124 = load i8, ptr %0, align 1, !tbaa !19
  %125 = icmp eq i8 %124, 0
  br i1 %125, label %133, label %126

126:                                              ; preds = %122
  %127 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #62
  %128 = add i64 %127, 1
  %129 = add i64 %127, 2
  %130 = tail call fastcc ptr @rt_alloc(i64 noundef %129, i1 noundef false)
  store i8 58, ptr %130, align 1
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %131, ptr nonnull readonly align 1 %0, i64 %128, i1 false)
  %132 = tail call i32 @setenv(ptr noundef nonnull @.str.49, ptr noundef nonnull %130, i32 noundef 1) #45
  br label %133

133:                                              ; preds = %126, %122
  tail call void @tzset() #45
  %134 = call ptr @localtime_r(ptr noundef nonnull %7, ptr noundef nonnull %6) #45
  %135 = icmp eq ptr %134, null
  %136 = load i8, ptr %0, align 1, !tbaa !19
  %137 = icmp eq i8 %136, 0
  br i1 %137, label %145, label %138

138:                                              ; preds = %133
  %139 = icmp eq ptr %123, null
  br i1 %139, label %142, label %140

140:                                              ; preds = %138
  %141 = call i32 @setenv(ptr noundef nonnull @.str.49, ptr noundef nonnull %123, i32 noundef 1) #45
  br label %144

142:                                              ; preds = %138
  %143 = call i32 @unsetenv(ptr noundef nonnull @.str.49) #45
  br label %144

144:                                              ; preds = %142, %140
  call void @tzset() #45
  br label %145

145:                                              ; preds = %144, %133
  %146 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %147 = load i64, ptr %146, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br i1 %135, label %149, label %152

148:                                              ; preds = %41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %149

149:                                              ; preds = %148, %56, %13, %16, %35, %38, %10, %145, %49
  %150 = call ptr @rt_join(ptr noundef nonnull @.str.51, ptr noundef nonnull %0)
  %151 = call ptr @rt_join(ptr noundef %150, ptr noundef nonnull @.str.52)
  call void @rt_fail(ptr noundef %151, i32 noundef %2) #58
  unreachable

152:                                              ; preds = %145, %3
  %153 = phi i64 [ 0, %3 ], [ %147, %145 ]
  ret i64 %153
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #40

; Function Attrs: nounwind
declare i32 @setenv(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare void @tzset() local_unnamed_addr #37

; Function Attrs: nofree nounwind
declare noundef i32 @unsetenv(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.53, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #45, !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sqrt(double noundef) local_unnamed_addr #41

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.54, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #58
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #42 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #45, !tbaa !6
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #41

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #42 {
  %2 = tail call double @exp(double noundef %0) #45, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @exp(double noundef) local_unnamed_addr #41

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #42 {
  %2 = tail call double @sin(double noundef %0) #45, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sin(double noundef) local_unnamed_addr #41

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #42 {
  %2 = tail call double @cos(double noundef %0) #45, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #41

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #42 {
  %2 = tail call double @tan(double noundef %0) #45, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @tan(double noundef) local_unnamed_addr #41

; Function Attrs: nofree nounwind uwtable
define internal double @rt_round_to(double noundef %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = alloca [400 x i8], align 1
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
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #45, !tbaa !6
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.55, i32 noundef %22, double noundef %0)
  %24 = call double @strtod(ptr noundef nonnull captures(none) %3, ptr noundef null) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.90)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #58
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.90)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #58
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.90)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #58
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal ptr @rt_environment(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca [16 x i8], align 1
  %3 = tail call ptr @getenv(ptr noundef %0) #45
  %4 = icmp eq ptr %3, null
  br i1 %4, label %50, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %3) #62
  %7 = add i64 %6, 1
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef false)
  %9 = icmp ugt i64 %6, 32
  br i1 %9, label %10, label %11

10:                                               ; preds = %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr nonnull readonly align 1 %3, i64 %6, i1 false)
  br label %48

11:                                               ; preds = %5
  %12 = icmp samesign ugt i64 %6, 15
  br i1 %12, label %13, label %18

13:                                               ; preds = %11
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 %6
  %15 = getelementptr inbounds i8, ptr %14, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %2, ptr noundef nonnull readonly align 1 dereferenceable(16) %15, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %8, ptr noundef nonnull readonly align 1 dereferenceable(16) %3, i64 16, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  %17 = getelementptr inbounds i8, ptr %16, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %17, ptr noundef nonnull align 1 dereferenceable(16) %2, i64 16, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %48

18:                                               ; preds = %11
  %19 = icmp samesign ugt i64 %6, 7
  br i1 %19, label %20, label %27

20:                                               ; preds = %18
  %21 = load i64, ptr %3, align 1
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 %6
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
  %30 = load i32, ptr %3, align 1
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 %6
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
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = add nsw i64 %6, -1
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 %42
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = load i8, ptr %3, align 1, !tbaa !19
  store i8 %45, ptr %8, align 1, !tbaa !19
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 %39
  store i8 %41, ptr %46, align 1, !tbaa !19
  %47 = getelementptr inbounds nuw i8, ptr %8, i64 %42
  store i8 %44, ptr %47, align 1, !tbaa !19
  br label %48

48:                                               ; preds = %10, %13, %20, %29, %36, %38
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 %6
  store i8 0, ptr %49, align 1, !tbaa !19
  br label %50

50:                                               ; preds = %1, %48
  %51 = phi ptr [ %8, %48 ], [ @.str.10, %1 ]
  ret ptr %51
}

; Function Attrs: nounwind uwtable
define internal void @rt_wait(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca %struct.timespec, align 8
  %4 = fcmp oge double %0, 0.000000e+00
  %5 = fcmp olt double %0, 1.000000e+09
  %6 = and i1 %4, %5
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = tail call ptr @rt_dec_text(double noundef %0)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.56, ptr noundef %8)
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #58
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !256
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !257
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @nanosleep(ptr noundef nonnull %3, ptr noundef nonnull %3) #45
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = tail call ptr @__errno_location() #63
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !267

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

declare i32 @nanosleep(ptr noundef, ptr noundef) local_unnamed_addr #39

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !268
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
  %17 = load i64, ptr %4, align 8, !tbaa !270
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !270
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !270
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !271

26:                                               ; preds = %23, %1
  call fastcc void @sha_end(ptr noundef %2, ptr noundef %3)
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %43, %28 ]
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %31 = load i8, ptr %30, align 1, !tbaa !19
  %32 = lshr i8 %31, 4
  %33 = zext nneg i8 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !19
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !19
  %43 = add nuw nsw i64 %29, 1
  %44 = icmp eq i64 %43, 32
  br i1 %44, label %45, label %28, !llvm.loop !272

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %46, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #43 {
  %3 = alloca [72 x i8], align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !268
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(71) %7, i8 0, i64 71, i1 false)
  store i8 -128, ptr %3, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %9 = load i64, ptr %8, align 8, !tbaa !270
  %10 = icmp ult i64 %9, 56
  %11 = select i1 %10, i64 56, i64 120
  %12 = sub i64 %11, %9
  %13 = getelementptr i8, ptr %3, i64 %12
  %14 = lshr i64 %6, 56
  %15 = trunc nuw i64 %14 to i8
  store i8 %15, ptr %13, align 1, !tbaa !19
  %16 = lshr i64 %6, 48
  %17 = trunc i64 %16 to i8
  %18 = getelementptr i8, ptr %13, i64 1
  store i8 %17, ptr %18, align 1, !tbaa !19
  %19 = lshr i64 %6, 40
  %20 = trunc i64 %19 to i8
  %21 = getelementptr i8, ptr %13, i64 2
  store i8 %20, ptr %21, align 1, !tbaa !19
  %22 = lshr i64 %6, 32
  %23 = trunc i64 %22 to i8
  %24 = getelementptr i8, ptr %13, i64 3
  store i8 %23, ptr %24, align 1, !tbaa !19
  %25 = lshr i64 %6, 24
  %26 = trunc i64 %25 to i8
  %27 = getelementptr i8, ptr %13, i64 4
  store i8 %26, ptr %27, align 1, !tbaa !19
  %28 = lshr i64 %6, 16
  %29 = trunc i64 %28 to i8
  %30 = getelementptr i8, ptr %13, i64 5
  store i8 %29, ptr %30, align 1, !tbaa !19
  %31 = lshr i64 %6, 8
  %32 = trunc i64 %31 to i8
  %33 = getelementptr i8, ptr %13, i64 6
  store i8 %32, ptr %33, align 1, !tbaa !19
  %34 = trunc i64 %6 to i8
  %35 = getelementptr i8, ptr %13, i64 7
  store i8 %34, ptr %35, align 1, !tbaa !19
  %36 = add i64 %12, 8
  %37 = add i64 %36, %5
  store i64 %37, ptr %4, align 8, !tbaa !268
  %38 = icmp eq i64 %36, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %55, %2
  br label %59

40:                                               ; preds = %2
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %42

42:                                               ; preds = %55, %40
  %43 = phi i64 [ %9, %40 ], [ %56, %55 ]
  %44 = phi ptr [ %3, %40 ], [ %51, %55 ]
  %45 = phi i64 [ %36, %40 ], [ %52, %55 ]
  %46 = sub i64 64, %43
  %47 = tail call i64 @llvm.umin.i64(i64 %46, i64 %45)
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %43
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %48, ptr align 1 %44, i64 %47, i1 false)
  %49 = load i64, ptr %8, align 8, !tbaa !270
  %50 = add i64 %49, %47
  store i64 %50, ptr %8, align 8, !tbaa !270
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 %47
  %52 = sub i64 %45, %47
  %53 = icmp eq i64 %50, 64
  br i1 %53, label %54, label %55

54:                                               ; preds = %42
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %41)
  store i64 0, ptr %8, align 8, !tbaa !270
  br label %55

55:                                               ; preds = %54, %42
  %56 = phi i64 [ 0, %54 ], [ %50, %42 ]
  %57 = icmp eq i64 %52, 0
  br i1 %57, label %39, label %42, !llvm.loop !271

58:                                               ; preds = %59
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void

59:                                               ; preds = %39, %59
  %60 = phi i64 [ %72, %59 ], [ 0, %39 ]
  %61 = lshr i64 %60, 2
  %62 = and i64 %61, 1073741823
  %63 = getelementptr inbounds nuw i32, ptr %0, i64 %62
  %64 = load i32, ptr %63, align 4, !tbaa !6
  %65 = trunc i64 %60 to i32
  %66 = shl i32 %65, 3
  %67 = and i32 %66, 24
  %68 = xor i32 %67, 24
  %69 = lshr i32 %64, %68
  %70 = trunc i32 %69 to i8
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 %60
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = add nuw nsw i64 %60, 1
  %73 = icmp eq i64 %72, 32
  br i1 %73, label %58, label %59, !llvm.loop !273
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !268
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !268
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !270
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = tail call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %18, i64 %21, i1 false)
  %23 = load i64, ptr %13, align 8, !tbaa !270
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !270
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !270
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !271

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !268
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !268
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !270
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = tail call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %45, ptr align 1 %41, i64 %44, i1 false)
  %46 = load i64, ptr %36, align 8, !tbaa !270
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !270
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !270
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !271

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %72, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !19
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = add nuw nsw i64 %58, 1
  %73 = icmp eq i64 %72, 32
  br i1 %73, label %74, label %57, !llvm.loop !272

74:                                               ; preds = %57
  %75 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %75, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.92, ptr noundef nonnull @.str.31)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.93, i32 noundef %0) #58
  unreachable

10:                                               ; preds = %5
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef false)
  br label %12

12:                                               ; preds = %49, %10
  %13 = phi ptr [ %11, %10 ], [ %54, %49 ]
  %14 = phi i64 [ 0, %10 ], [ %55, %49 ]
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = zext i8 %16 to i32
  %18 = shl nuw nsw i32 %17, 16
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 1
  %20 = load i8, ptr %19, align 1, !tbaa !19
  %21 = zext i8 %20 to i32
  %22 = shl nuw nsw i32 %21, 8
  %23 = or disjoint i32 %22, %18
  %24 = icmp samesign ult i64 %14, 30
  br i1 %24, label %25, label %30

25:                                               ; preds = %12
  %26 = getelementptr inbounds nuw i8, ptr %15, i64 2
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = zext i8 %27 to i32
  %29 = or disjoint i32 %23, %28
  br label %30

30:                                               ; preds = %25, %12
  %31 = phi i32 [ %29, %25 ], [ %23, %12 ]
  %32 = lshr i32 %31, 18
  %33 = zext nneg i32 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.94, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 1
  store i8 %35, ptr %13, align 1, !tbaa !19
  %37 = lshr i32 %31, 12
  %38 = and i32 %37, 63
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.94, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 2
  store i8 %41, ptr %36, align 1, !tbaa !19
  %43 = lshr i32 %31, 6
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.94, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 %47, ptr %42, align 1, !tbaa !19
  br i1 %24, label %49, label %56

49:                                               ; preds = %30
  %50 = and i32 %31, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.94, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %13, i64 4
  store i8 %53, ptr %48, align 1, !tbaa !19
  %55 = add nuw nsw i64 %14, 3
  br label %12

56:                                               ; preds = %30
  store i8 0, ptr %48, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 1
  %4 = alloca [32 x i8], align 1
  %5 = alloca [23 x i8], align 1
  %6 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %7 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.92, ptr noundef nonnull @.str.31)
  %8 = icmp eq ptr %7, null
  br i1 %8, label %31, label %9

9:                                                ; preds = %2
  %10 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 22, ptr noundef nonnull %7)
  %11 = icmp eq i64 %10, 22
  %12 = tail call i32 @fclose(ptr noundef nonnull %7)
  br i1 %11, label %13, label %31

13:                                               ; preds = %9, %13
  %14 = phi i64 [ %29, %13 ], [ 0, %9 ]
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 %14
  %16 = load <2 x i8>, ptr %15, align 1, !tbaa !19
  %17 = urem <2 x i8> %16, splat (i8 62)
  %18 = extractelement <2 x i8> %17, i64 0
  %19 = zext nneg i8 %18 to i64
  %20 = getelementptr inbounds nuw i8, ptr @.str.57, i64 %19
  %21 = extractelement <2 x i8> %17, i64 1
  %22 = zext nneg i8 %21 to i64
  %23 = getelementptr inbounds nuw i8, ptr @.str.57, i64 %22
  %24 = load i8, ptr %20, align 1, !tbaa !19
  %25 = load i8, ptr %23, align 1, !tbaa !19
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 %14
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 %14
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 1
  store i8 %24, ptr %26, align 1, !tbaa !19
  store i8 %25, ptr %28, align 1, !tbaa !19
  %29 = add nuw i64 %14, 2
  %30 = icmp eq i64 %29, 22
  br i1 %30, label %32, label %13, !llvm.loop !274

31:                                               ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.93, i32 noundef %1) #58
  unreachable

32:                                               ; preds = %13
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %33, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %34 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.58, i32 noundef 600000, ptr noundef nonnull %5)
  %35 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef false)
  br label %36

36:                                               ; preds = %73, %32
  %37 = phi ptr [ %35, %32 ], [ %78, %73 ]
  %38 = phi i64 [ 0, %32 ], [ %79, %73 ]
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 %38
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = zext i8 %40 to i32
  %42 = shl nuw nsw i32 %41, 16
  %43 = getelementptr inbounds nuw i8, ptr %39, i64 1
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = zext i8 %44 to i32
  %46 = shl nuw nsw i32 %45, 8
  %47 = or disjoint i32 %46, %42
  %48 = icmp samesign ult i64 %38, 30
  br i1 %48, label %49, label %54

49:                                               ; preds = %36
  %50 = getelementptr inbounds nuw i8, ptr %39, i64 2
  %51 = load i8, ptr %50, align 1, !tbaa !19
  %52 = zext i8 %51 to i32
  %53 = or disjoint i32 %47, %52
  br label %54

54:                                               ; preds = %49, %36
  %55 = phi i32 [ %53, %49 ], [ %47, %36 ]
  %56 = lshr i32 %55, 18
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %59, ptr %37, align 1, !tbaa !19
  %61 = lshr i32 %55, 12
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %37, i64 2
  store i8 %65, ptr %60, align 1, !tbaa !19
  %67 = lshr i32 %55, 6
  %68 = and i32 %67, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = getelementptr inbounds nuw i8, ptr %37, i64 3
  store i8 %71, ptr %66, align 1, !tbaa !19
  br i1 %48, label %73, label %80

73:                                               ; preds = %54
  %74 = and i32 %55, 63
  %75 = zext nneg i32 %74 to i64
  %76 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 %77, ptr %72, align 1, !tbaa !19
  %79 = add nuw nsw i64 %38, 3
  br label %36

80:                                               ; preds = %54
  store i8 61, ptr %72, align 1, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 0, ptr %81, align 1, !tbaa !19
  %82 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #62
  %83 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %35) #62
  %84 = add i64 %83, 1
  %85 = add i64 %84, %82
  %86 = call fastcc ptr @rt_alloc(i64 noundef %85, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %86, ptr nonnull readonly align 1 %6, i64 %82, i1 false)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 %82
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %87, ptr nonnull readonly align 1 %35, i64 %84, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %86
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull captures(none) %3) unnamed_addr #44 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 4
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 4
  %11 = alloca [8 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #62
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !275
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #62
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !268
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !268
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !270
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !270
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = tail call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %30, ptr align 1 %26, i64 %29, i1 false)
  %31 = load i64, ptr %18, align 8, !tbaa !270
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !270
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !270
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !271

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !268
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !268
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.96, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = tail call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %54, ptr align 1 %50, i64 %53, i1 false)
  %55 = load i64, ptr %46, align 8, !tbaa !270
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !270
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !270
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !271

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !275
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !268
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !268
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !270
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = tail call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %77, ptr align 1 %73, i64 %76, i1 false)
  %78 = load i64, ptr %68, align 8, !tbaa !270
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !270
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !270
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !271

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %88 = getelementptr inbounds nuw i8, ptr %10, i64 33
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(29) %88, i8 0, i64 29, i1 false)
  %89 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i8 -128, ptr %89, align 4, !tbaa !19
  %90 = getelementptr inbounds nuw i8, ptr %10, i64 62
  store i8 3, ptr %90, align 2, !tbaa !19
  %91 = getelementptr inbounds nuw i8, ptr %10, i64 63
  store i8 0, ptr %91, align 1, !tbaa !19
  %92 = icmp samesign ugt i64 %2, 1
  br i1 %92, label %93, label %129

93:                                               ; preds = %87
  %94 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %96 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %98 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %99 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %100 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %101 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %102 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %103 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %104 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %105 = getelementptr inbounds nuw i8, ptr %11, i64 28
  %106 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %107 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %108 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %109 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %111 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %112 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %114 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %115 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %116 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %117 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %118 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %119 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %121 = getelementptr inbounds nuw i8, ptr %8, i64 20
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %123 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %124 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %125 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %126 = getelementptr inbounds nuw i8, ptr %11, i64 28
  %127 = getelementptr inbounds nuw i8, ptr %8, i64 28
  %128 = getelementptr inbounds nuw i8, ptr %3, i64 28
  br label %130

129:                                              ; preds = %130, %87
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret void

130:                                              ; preds = %93, %130
  %131 = phi i64 [ %228, %130 ], [ 1, %93 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %10, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %5, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %132 = load i32, ptr %11, align 4, !tbaa !6
  %133 = insertelement <4 x i32> poison, i32 %132, i64 0
  %134 = shufflevector <4 x i32> %133, <4 x i32> poison, <4 x i32> zeroinitializer
  %135 = load i32, ptr %94, align 4, !tbaa !6
  %136 = insertelement <4 x i32> poison, i32 %135, i64 0
  %137 = shufflevector <4 x i32> %136, <4 x i32> poison, <4 x i32> zeroinitializer
  %138 = lshr <4 x i32> %134, <i32 24, i32 16, i32 8, i32 0>
  %139 = lshr <4 x i32> %137, <i32 24, i32 16, i32 8, i32 0>
  %140 = trunc <4 x i32> %138 to <4 x i8>
  %141 = trunc <4 x i32> %139 to <4 x i8>
  store <4 x i8> %140, ptr %10, align 4, !tbaa !19
  store <4 x i8> %141, ptr %95, align 4, !tbaa !19
  %142 = load i32, ptr %96, align 4, !tbaa !6
  %143 = insertelement <4 x i32> poison, i32 %142, i64 0
  %144 = shufflevector <4 x i32> %143, <4 x i32> poison, <4 x i32> zeroinitializer
  %145 = load i32, ptr %97, align 4, !tbaa !6
  %146 = insertelement <4 x i32> poison, i32 %145, i64 0
  %147 = shufflevector <4 x i32> %146, <4 x i32> poison, <4 x i32> zeroinitializer
  %148 = lshr <4 x i32> %144, <i32 24, i32 16, i32 8, i32 0>
  %149 = lshr <4 x i32> %147, <i32 24, i32 16, i32 8, i32 0>
  %150 = trunc <4 x i32> %148 to <4 x i8>
  %151 = trunc <4 x i32> %149 to <4 x i8>
  store <4 x i8> %150, ptr %98, align 4, !tbaa !19
  store <4 x i8> %151, ptr %99, align 4, !tbaa !19
  %152 = load i32, ptr %100, align 4, !tbaa !6
  %153 = insertelement <4 x i32> poison, i32 %152, i64 0
  %154 = shufflevector <4 x i32> %153, <4 x i32> poison, <4 x i32> zeroinitializer
  %155 = load i32, ptr %101, align 4, !tbaa !6
  %156 = insertelement <4 x i32> poison, i32 %155, i64 0
  %157 = shufflevector <4 x i32> %156, <4 x i32> poison, <4 x i32> zeroinitializer
  %158 = lshr <4 x i32> %154, <i32 24, i32 16, i32 8, i32 0>
  %159 = lshr <4 x i32> %157, <i32 24, i32 16, i32 8, i32 0>
  %160 = trunc <4 x i32> %158 to <4 x i8>
  %161 = trunc <4 x i32> %159 to <4 x i8>
  store <4 x i8> %160, ptr %102, align 4, !tbaa !19
  store <4 x i8> %161, ptr %103, align 4, !tbaa !19
  %162 = load i32, ptr %104, align 4, !tbaa !6
  %163 = insertelement <4 x i32> poison, i32 %162, i64 0
  %164 = shufflevector <4 x i32> %163, <4 x i32> poison, <4 x i32> zeroinitializer
  %165 = load i32, ptr %105, align 4, !tbaa !6
  %166 = insertelement <4 x i32> poison, i32 %165, i64 0
  %167 = shufflevector <4 x i32> %166, <4 x i32> poison, <4 x i32> zeroinitializer
  %168 = lshr <4 x i32> %164, <i32 24, i32 16, i32 8, i32 0>
  %169 = lshr <4 x i32> %167, <i32 24, i32 16, i32 8, i32 0>
  %170 = trunc <4 x i32> %168 to <4 x i8>
  %171 = trunc <4 x i32> %169 to <4 x i8>
  store <4 x i8> %170, ptr %106, align 4, !tbaa !19
  store <4 x i8> %171, ptr %107, align 4, !tbaa !19
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %6, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %172 = load i32, ptr %11, align 4, !tbaa !6
  %173 = insertelement <4 x i32> poison, i32 %172, i64 0
  %174 = shufflevector <4 x i32> %173, <4 x i32> poison, <4 x i32> zeroinitializer
  %175 = lshr <4 x i32> %174, <i32 24, i32 16, i32 8, i32 0>
  %176 = trunc <4 x i32> %175 to <4 x i8>
  store <4 x i8> %176, ptr %8, align 4, !tbaa !19
  %177 = load <4 x i8>, ptr %3, align 1, !tbaa !19
  %178 = xor <4 x i8> %177, %176
  store <4 x i8> %178, ptr %3, align 1, !tbaa !19
  %179 = load i32, ptr %108, align 4, !tbaa !6
  %180 = insertelement <4 x i32> poison, i32 %179, i64 0
  %181 = shufflevector <4 x i32> %180, <4 x i32> poison, <4 x i32> zeroinitializer
  %182 = lshr <4 x i32> %181, <i32 24, i32 16, i32 8, i32 0>
  %183 = trunc <4 x i32> %182 to <4 x i8>
  store <4 x i8> %183, ptr %109, align 4, !tbaa !19
  %184 = load <4 x i8>, ptr %110, align 1, !tbaa !19
  %185 = xor <4 x i8> %184, %183
  store <4 x i8> %185, ptr %110, align 1, !tbaa !19
  %186 = load i32, ptr %111, align 4, !tbaa !6
  %187 = insertelement <4 x i32> poison, i32 %186, i64 0
  %188 = shufflevector <4 x i32> %187, <4 x i32> poison, <4 x i32> zeroinitializer
  %189 = lshr <4 x i32> %188, <i32 24, i32 16, i32 8, i32 0>
  %190 = trunc <4 x i32> %189 to <4 x i8>
  store <4 x i8> %190, ptr %112, align 4, !tbaa !19
  %191 = load <4 x i8>, ptr %113, align 1, !tbaa !19
  %192 = xor <4 x i8> %191, %190
  store <4 x i8> %192, ptr %113, align 1, !tbaa !19
  %193 = load i32, ptr %114, align 4, !tbaa !6
  %194 = insertelement <4 x i32> poison, i32 %193, i64 0
  %195 = shufflevector <4 x i32> %194, <4 x i32> poison, <4 x i32> zeroinitializer
  %196 = lshr <4 x i32> %195, <i32 24, i32 16, i32 8, i32 0>
  %197 = trunc <4 x i32> %196 to <4 x i8>
  store <4 x i8> %197, ptr %115, align 4, !tbaa !19
  %198 = load <4 x i8>, ptr %116, align 1, !tbaa !19
  %199 = xor <4 x i8> %198, %197
  store <4 x i8> %199, ptr %116, align 1, !tbaa !19
  %200 = load i32, ptr %117, align 4, !tbaa !6
  %201 = insertelement <4 x i32> poison, i32 %200, i64 0
  %202 = shufflevector <4 x i32> %201, <4 x i32> poison, <4 x i32> zeroinitializer
  %203 = lshr <4 x i32> %202, <i32 24, i32 16, i32 8, i32 0>
  %204 = trunc <4 x i32> %203 to <4 x i8>
  store <4 x i8> %204, ptr %118, align 4, !tbaa !19
  %205 = load <4 x i8>, ptr %119, align 1, !tbaa !19
  %206 = xor <4 x i8> %205, %204
  store <4 x i8> %206, ptr %119, align 1, !tbaa !19
  %207 = load i32, ptr %120, align 4, !tbaa !6
  %208 = insertelement <4 x i32> poison, i32 %207, i64 0
  %209 = shufflevector <4 x i32> %208, <4 x i32> poison, <4 x i32> zeroinitializer
  %210 = lshr <4 x i32> %209, <i32 24, i32 16, i32 8, i32 0>
  %211 = trunc <4 x i32> %210 to <4 x i8>
  store <4 x i8> %211, ptr %121, align 4, !tbaa !19
  %212 = load <4 x i8>, ptr %122, align 1, !tbaa !19
  %213 = xor <4 x i8> %212, %211
  store <4 x i8> %213, ptr %122, align 1, !tbaa !19
  %214 = load i32, ptr %123, align 4, !tbaa !6
  %215 = insertelement <4 x i32> poison, i32 %214, i64 0
  %216 = shufflevector <4 x i32> %215, <4 x i32> poison, <4 x i32> zeroinitializer
  %217 = lshr <4 x i32> %216, <i32 24, i32 16, i32 8, i32 0>
  %218 = trunc <4 x i32> %217 to <4 x i8>
  store <4 x i8> %218, ptr %124, align 4, !tbaa !19
  %219 = load <4 x i8>, ptr %125, align 1, !tbaa !19
  %220 = xor <4 x i8> %219, %218
  store <4 x i8> %220, ptr %125, align 1, !tbaa !19
  %221 = load i32, ptr %126, align 4, !tbaa !6
  %222 = insertelement <4 x i32> poison, i32 %221, i64 0
  %223 = shufflevector <4 x i32> %222, <4 x i32> poison, <4 x i32> zeroinitializer
  %224 = lshr <4 x i32> %223, <i32 24, i32 16, i32 8, i32 0>
  %225 = trunc <4 x i32> %224 to <4 x i8>
  store <4 x i8> %225, ptr %127, align 4, !tbaa !19
  %226 = load <4 x i8>, ptr %128, align 1, !tbaa !19
  %227 = xor <4 x i8> %226, %225
  store <4 x i8> %227, ptr %128, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  %228 = add nuw nsw i64 %131, 1
  %229 = icmp eq i64 %228, %2
  br i1 %229, label %129, label %130, !llvm.loop !276
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca [16 x i8], align 1
  %4 = alloca ptr, align 8
  %5 = alloca [32 x i8], align 1
  %6 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.59, i64 noundef 14) #62
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %143

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %10 = call i64 @strtoll(ptr noundef nonnull %9, ptr noundef nonnull %4, i32 noundef 10) #45
  %11 = load ptr, ptr %4, align 8, !tbaa !15
  %12 = icmp eq ptr %11, %9
  br i1 %12, label %141, label %13

13:                                               ; preds = %8
  %14 = load i8, ptr %11, align 1, !tbaa !19
  %15 = icmp ne i8 %14, 36
  %16 = add i64 %10, -100000001
  %17 = icmp ult i64 %16, -100000000
  %18 = select i1 %15, i1 true, i1 %17
  br i1 %18, label %141, label %19

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %20, i32 noundef 36) #62
  %22 = icmp eq ptr %21, null
  br i1 %22, label %141, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %24 = ptrtoint ptr %21 to i64
  %25 = ptrtoint ptr %20 to i64
  %26 = sub i64 %24, %25
  %27 = add i64 %26, 1
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef %27, i1 noundef false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %3, ptr noundef nonnull readonly align 1 dereferenceable(16) %35, i64 16, i1 false)
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %28, ptr noundef nonnull readonly align 1 dereferenceable(16) %20, i64 16, i1 false)
  %36 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  %37 = getelementptr inbounds i8, ptr %36, i64 -16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %37, ptr noundef nonnull align 1 dereferenceable(16) %3, i64 16, i1 false)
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
  %61 = load i8, ptr %60, align 1, !tbaa !19
  %62 = getelementptr i8, ptr %11, i64 %26
  %63 = load i8, ptr %62, align 1, !tbaa !19
  %64 = load i8, ptr %20, align 1, !tbaa !19
  store i8 %64, ptr %28, align 1, !tbaa !19
  %65 = getelementptr inbounds nuw i8, ptr %28, i64 %59
  store i8 %61, ptr %65, align 1, !tbaa !19
  %66 = getelementptr i8, ptr %28, i64 %26
  %67 = getelementptr i8, ptr %66, i64 -1
  store i8 %63, ptr %67, align 1, !tbaa !19
  br label %68

68:                                               ; preds = %30, %33, %40, %49, %56, %58
  %69 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  store i8 0, ptr %69, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %28, i64 noundef %10, ptr noundef %5)
  %70 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef false)
  br label %71

71:                                               ; preds = %108, %68
  %72 = phi ptr [ %70, %68 ], [ %113, %108 ]
  %73 = phi i64 [ 0, %68 ], [ %114, %108 ]
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 %73
  %75 = load i8, ptr %74, align 1, !tbaa !19
  %76 = zext i8 %75 to i32
  %77 = shl nuw nsw i32 %76, 16
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 1
  %79 = load i8, ptr %78, align 1, !tbaa !19
  %80 = zext i8 %79 to i32
  %81 = shl nuw nsw i32 %80, 8
  %82 = or disjoint i32 %81, %77
  %83 = icmp samesign ult i64 %73, 30
  br i1 %83, label %84, label %89

84:                                               ; preds = %71
  %85 = getelementptr inbounds nuw i8, ptr %74, i64 2
  %86 = load i8, ptr %85, align 1, !tbaa !19
  %87 = zext i8 %86 to i32
  %88 = or disjoint i32 %82, %87
  br label %89

89:                                               ; preds = %84, %71
  %90 = phi i32 [ %88, %84 ], [ %82, %71 ]
  %91 = lshr i32 %90, 18
  %92 = zext nneg i32 %91 to i64
  %93 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %92
  %94 = load i8, ptr %93, align 1, !tbaa !19
  %95 = getelementptr inbounds nuw i8, ptr %72, i64 1
  store i8 %94, ptr %72, align 1, !tbaa !19
  %96 = lshr i32 %90, 12
  %97 = and i32 %96, 63
  %98 = zext nneg i32 %97 to i64
  %99 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %98
  %100 = load i8, ptr %99, align 1, !tbaa !19
  %101 = getelementptr inbounds nuw i8, ptr %72, i64 2
  store i8 %100, ptr %95, align 1, !tbaa !19
  %102 = lshr i32 %90, 6
  %103 = and i32 %102, 63
  %104 = zext nneg i32 %103 to i64
  %105 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %104
  %106 = load i8, ptr %105, align 1, !tbaa !19
  %107 = getelementptr inbounds nuw i8, ptr %72, i64 3
  store i8 %106, ptr %101, align 1, !tbaa !19
  br i1 %83, label %108, label %115

108:                                              ; preds = %89
  %109 = and i32 %90, 63
  %110 = zext nneg i32 %109 to i64
  %111 = getelementptr inbounds nuw i8, ptr @.str.95, i64 %110
  %112 = load i8, ptr %111, align 1, !tbaa !19
  %113 = getelementptr inbounds nuw i8, ptr %72, i64 4
  store i8 %112, ptr %107, align 1, !tbaa !19
  %114 = add nuw nsw i64 %73, 3
  br label %71

115:                                              ; preds = %89
  store i8 61, ptr %107, align 1, !tbaa !19
  %116 = getelementptr inbounds nuw i8, ptr %72, i64 4
  store i8 0, ptr %116, align 1, !tbaa !19
  %117 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %118 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %117) #62
  %119 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %70) #62
  %120 = icmp eq i64 %118, %119
  br i1 %120, label %121, label %139

121:                                              ; preds = %115
  %122 = load i8, ptr %70, align 1, !tbaa !19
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
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = xor i8 %132, %128
  %134 = or i8 %133, %130
  %135 = add i64 %129, 1
  %136 = getelementptr inbounds nuw i8, ptr %70, i64 %135
  %137 = load i8, ptr %136, align 1, !tbaa !19
  %138 = icmp eq i8 %137, 0
  br i1 %138, label %124, label %127, !llvm.loop !277

139:                                              ; preds = %121, %124, %115
  %140 = phi i64 [ 0, %115 ], [ 1, %121 ], [ %126, %124 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %141

141:                                              ; preds = %139, %19, %8, %13
  %142 = phi i64 [ 0, %8 ], [ 0, %13 ], [ %140, %139 ], [ 0, %19 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %143

143:                                              ; preds = %2, %141
  %144 = phi i64 [ %142, %141 ], [ 0, %2 ]
  ret i64 %144
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #22

; Function Attrs: nounwind
declare i32 @pthread_getattr_np(i64 noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i64 @pthread_self() local_unnamed_addr #21

; Function Attrs: nounwind
declare i32 @pthread_attr_getstack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @pthread_attr_destroy(ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @sigaltstack(ptr noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind uwtable
define internal void @broken_access(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2) #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %8, label %13

8:                                                ; preds = %3
  %9 = load ptr, ptr @stack_low, align 8, !tbaa !15
  %10 = getelementptr inbounds i8, ptr %9, i64 -1048576
  %11 = icmp ugt ptr %5, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call fastcc void @stack_full() #58
  unreachable

13:                                               ; preds = %8, %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #45
  ret void
}

; Function Attrs: nounwind
declare i32 @sigemptyset(ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @sigaction(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !15
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.63, i32 noundef 0) #58
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @stderr, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.64, ptr noundef %7) #60
  %9 = load ptr, ptr @stderr, align 8, !tbaa !17
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.63, ptr noundef %9) #60
  %11 = load ptr, ptr @stderr, align 8, !tbaa !17
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11) #60
  tail call void @_Exit(i32 noundef 1) #61
  unreachable
}

; Function Attrs: nounwind
declare ptr @signal(i32 noundef, ptr noundef) local_unnamed_addr #37

; Function Attrs: nounwind
declare ptr @mmap(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #37

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @next_cell(ptr noundef captures(none) %0, i64 noundef range(i64 0, 65536) %1, i1 noundef %2) unnamed_addr #0 {
  %4 = alloca i8, align 1
  %5 = zext i1 %2 to i8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load ptr, ptr %6, align 8, !tbaa !278
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %14

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = add nuw nsw i64 %1, 4294967295
  %13 = load ptr, ptr %10, align 8, !tbaa !279
  br label %16

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !tbaa !280
  store ptr %15, ptr %6, align 8, !tbaa !278
  br label %103

16:                                               ; preds = %9, %101
  %17 = phi ptr [ %13, %9 ], [ %102, %101 ]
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
  %27 = load i64, ptr %26, align 8, !tbaa !282
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %29 = load i64, ptr %28, align 8, !tbaa !283
  %30 = icmp ult i64 %27, %29
  br i1 %30, label %31, label %76

31:                                               ; preds = %19, %40
  %32 = phi i64 [ %42, %40 ], [ %27, %19 ]
  %33 = lshr i64 %32, 6
  %34 = getelementptr inbounds nuw i64, ptr %25, i64 %33
  %35 = load i64, ptr %34, align 8, !tbaa !20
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
  %54 = load i64, ptr %53, align 8, !tbaa !20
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
  store i64 %67, ptr %49, align 8, !tbaa !282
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
  br label %103

76:                                               ; preds = %40, %19, %44, %16
  %77 = load ptr, ptr %11, align 8, !tbaa !284
  %78 = icmp eq ptr %77, null
  br i1 %78, label %81, label %79

79:                                               ; preds = %76
  %80 = load ptr, ptr %77, align 8, !tbaa !285
  store ptr %80, ptr %11, align 8, !tbaa !284
  br label %101

81:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %82 = call fastcc ptr @take_units(i64 noundef 1, ptr noundef %4)
  %83 = udiv i64 %12, %1
  %84 = udiv i64 65536, %1
  store ptr null, ptr %82, align 8, !tbaa !32
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 %83, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  store i64 %1, ptr %86, align 8, !tbaa !20
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 24
  store i64 %84, ptr %87, align 8, !tbaa !20
  %88 = getelementptr inbounds nuw i8, ptr %82, i64 32
  store <2 x i64> <i64 1, i64 0>, ptr %88, align 8, !tbaa !20
  %89 = getelementptr inbounds nuw i8, ptr %82, i64 48
  store i8 %5, ptr %89, align 8, !tbaa !39
  %90 = getelementptr inbounds nuw i8, ptr %82, i64 49
  %91 = getelementptr inbounds nuw i8, ptr %82, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %90, i8 0, i64 7, i1 false)
  %92 = load ptr, ptr @marks, align 8, !tbaa !30
  %93 = load ptr, ptr @blocks, align 8, !tbaa !32
  %94 = ptrtoint ptr %82 to i64
  %95 = ptrtoint ptr %93 to i64
  %96 = sub i64 %94, %95
  %97 = getelementptr inbounds i64, ptr %92, i64 %96
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %97, i8 0, i64 512, i1 false)
  %98 = load ptr, ptr @heap, align 8, !tbaa !15
  %99 = shl i64 %96, 10
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 %99
  store ptr %100, ptr %91, align 8, !tbaa !41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %101

101:                                              ; preds = %81, %79
  %102 = phi ptr [ %82, %81 ], [ %77, %79 ]
  store ptr %102, ptr %10, align 8, !tbaa !279
  br label %16

103:                                              ; preds = %66, %14
  %104 = phi ptr [ %7, %14 ], [ %71, %66 ]
  ret ptr %104
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #45

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #46

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = alloca [8 x %struct.anon.9], align 8
  %3 = load ptr, ptr @marks, align 8, !tbaa !30
  %4 = load i64, ptr @top, align 8, !tbaa !20
  %5 = shl i64 %4, 9
  tail call void @llvm.memset.p0.i64(ptr align 8 %3, i8 0, i64 %5, i1 false)
  %6 = load i64, ptr @root_count, align 8, !tbaa !20
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %1
  %9 = load ptr, ptr @pending, align 8
  %10 = load i64, ptr @pending_size, align 8
  %11 = load i64, ptr @pending_count, align 8
  %12 = load ptr, ptr @heap, align 8, !tbaa !15
  %13 = ptrtoint ptr %12 to i64
  %14 = shl i64 %4, 16
  %15 = load ptr, ptr @table, align 8
  %16 = load ptr, ptr @blocks, align 8
  %17 = ptrtoint ptr %16 to i64
  br label %22

18:                                               ; preds = %91, %1
  %19 = load ptr, ptr @stack_base, align 8, !tbaa !15
  tail call fastcc void @mark_range(ptr noundef %0, ptr noundef %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %2, i8 0, i64 128, i1 false)
  %20 = load i64, ptr @pending_count, align 8, !tbaa !20
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %97, label %236

22:                                               ; preds = %8, %91
  %23 = phi i64 [ 0, %8 ], [ %95, %91 ]
  %24 = phi i64 [ %11, %8 ], [ %94, %91 ]
  %25 = phi i64 [ %10, %8 ], [ %93, %91 ]
  %26 = phi ptr [ %9, %8 ], [ %92, %91 ]
  %27 = getelementptr inbounds nuw ptr, ptr @roots, i64 %23
  %28 = load ptr, ptr %27, align 8, !tbaa !22
  %29 = load ptr, ptr %28, align 8, !tbaa !24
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
  %46 = load i64, ptr %45, align 8, !tbaa !286
  %47 = mul i64 %46, %44
  %48 = lshr i64 %47, 32
  %49 = getelementptr inbounds nuw i8, ptr %36, i64 24
  %50 = load i64, ptr %49, align 8, !tbaa !283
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
  %60 = load i64, ptr %57, align 8, !tbaa !20
  %61 = and i64 %60, %59
  %62 = icmp eq i64 %61, 0
  br i1 %62, label %63, label %91

63:                                               ; preds = %52
  %64 = or i64 %60, %59
  store i64 %64, ptr %57, align 8, !tbaa !20
  %65 = getelementptr inbounds nuw i8, ptr %36, i64 48
  %66 = load i8, ptr %65, align 8, !tbaa !287, !range !43, !noundef !72
  %67 = trunc nuw i8 %66 to i1
  br i1 %67, label %68, label %91

68:                                               ; preds = %63
  %69 = icmp eq i64 %24, %25
  br i1 %69, label %70, label %80

70:                                               ; preds = %68
  %71 = icmp eq i64 %24, 0
  %72 = shl i64 %24, 1
  %73 = select i1 %71, i64 4096, i64 %72
  store i64 %73, ptr @pending_size, align 8, !tbaa !20
  %74 = shl i64 %73, 4
  %75 = tail call ptr @realloc(ptr noundef %26, i64 noundef %74) #65
  store ptr %75, ptr @pending, align 8, !tbaa !24
  %76 = icmp eq ptr %75, null
  br i1 %76, label %79, label %77

77:                                               ; preds = %70
  %78 = load ptr, ptr %39, align 8, !tbaa !41
  br label %80

79:                                               ; preds = %70
  tail call fastcc void @out_of_memory() #58
  unreachable

80:                                               ; preds = %77, %68
  %81 = phi ptr [ %75, %77 ], [ %26, %68 ]
  %82 = phi i64 [ %73, %77 ], [ %25, %68 ]
  %83 = phi ptr [ %78, %77 ], [ %40, %68 ]
  %84 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !288
  %86 = mul i64 %85, %48
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 %86
  %88 = getelementptr inbounds nuw %struct.anon.10, ptr %81, i64 %24
  store ptr %87, ptr %88, align 8, !tbaa !289
  %89 = add i64 %24, 1
  store i64 %89, ptr @pending_count, align 8, !tbaa !20
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 8
  store i64 %85, ptr %90, align 8, !tbaa !291
  br label %91

91:                                               ; preds = %22, %33, %38, %42, %52, %63, %80
  %92 = phi ptr [ %26, %22 ], [ %26, %33 ], [ %26, %38 ], [ %26, %42 ], [ %26, %52 ], [ %26, %63 ], [ %81, %80 ]
  %93 = phi i64 [ %25, %22 ], [ %25, %33 ], [ %25, %38 ], [ %25, %42 ], [ %25, %52 ], [ %25, %63 ], [ %82, %80 ]
  %94 = phi i64 [ %24, %22 ], [ %24, %33 ], [ %24, %38 ], [ %24, %42 ], [ %24, %52 ], [ %24, %63 ], [ %89, %80 ]
  %95 = add nuw i64 %23, 1
  %96 = icmp eq i64 %95, %6
  br i1 %96, label %18, label %22, !llvm.loop !292

97:                                               ; preds = %261, %18
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(2400) @runs, i8 0, i64 2400, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(384) @known, i8 0, i64 384, i1 false)
  %98 = load i64, ptr @top, align 8, !tbaa !20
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
  br i1 %111, label %112, label %214, !llvm.loop !293

112:                                              ; preds = %102
  %113 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %114 = load i64, ptr %113, align 8, !tbaa !283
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
  %141 = load <2 x i64>, ptr %139, align 8, !tbaa !20
  %142 = load <2 x i64>, ptr %140, align 8, !tbaa !20
  %143 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %141)
  %144 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %142)
  %145 = add <2 x i64> %143, %135
  %146 = add <2 x i64> %144, %136
  %147 = add nuw i64 %134, 4
  %148 = icmp eq i64 %147, %131
  br i1 %148, label %149, label %133, !llvm.loop !294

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
  %164 = load i64, ptr %163, align 8, !tbaa !20
  %165 = tail call range(i64 0, 65) i64 @llvm.ctpop.i64(i64 %164)
  %166 = add i64 %165, %161
  %167 = add nuw i64 %160, 64
  %168 = icmp ult i64 %167, %114
  br i1 %168, label %159, label %156, !llvm.loop !295

169:                                              ; preds = %116, %156
  %170 = phi i64 [ %119, %116 ], [ %124, %156 ]
  %171 = ashr exact i64 %170, 6
  %172 = getelementptr inbounds nuw i8, ptr %108, i64 32
  %173 = load i64, ptr %172, align 8, !tbaa !296
  %174 = getelementptr inbounds nuw ptr, ptr %103, i64 %171
  %175 = shl i64 %173, 3
  tail call void @llvm.memset.p0.i64(ptr align 8 %174, i8 0, i64 %175, i1 false)
  %176 = icmp ugt i64 %173, 1
  br i1 %176, label %177, label %186

177:                                              ; preds = %169
  %178 = load ptr, ptr @heap, align 8, !tbaa !15
  %179 = shl i64 %170, 10
  %180 = getelementptr inbounds nuw i8, ptr %178, i64 %179
  %181 = shl i64 %173, 16
  %182 = tail call ptr @mmap(ptr noundef %180, i64 noundef %181, i32 noundef 0, i32 noundef 16434, i32 noundef -1, i64 noundef 0) #45
  %183 = load ptr, ptr @usable, align 8, !tbaa !15
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 %171
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %184, i8 0, i64 range(i64 2, 0) %173, i1 false)
  %185 = load ptr, ptr @table, align 8, !tbaa !34
  br label %186

186:                                              ; preds = %177, %169
  %187 = phi ptr [ %185, %177 ], [ %103, %169 ]
  %188 = load i64, ptr @first_free, align 8, !tbaa !20
  %189 = icmp ult i64 %171, %188
  br i1 %189, label %190, label %214, !llvm.loop !293

190:                                              ; preds = %186
  store i64 %171, ptr @first_free, align 8, !tbaa !20
  br label %214, !llvm.loop !293

191:                                              ; preds = %156
  %192 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %193 = load i64, ptr %192, align 8, !tbaa !288
  %194 = mul i64 %193, %157
  %195 = add i64 %194, %105
  %196 = getelementptr inbounds nuw i8, ptr %108, i64 40
  store i64 0, ptr %196, align 8, !tbaa !282
  %197 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %198 = load i64, ptr %197, align 8, !tbaa !286
  %199 = icmp ne i64 %198, 0
  %200 = icmp ult i64 %157, %114
  %201 = and i1 %200, %199
  br i1 %201, label %202, label %214

202:                                              ; preds = %191
  %203 = lshr i64 %193, 3
  %204 = getelementptr inbounds nuw i8, ptr @class_of, i64 %203
  %205 = load i8, ptr %204, align 1, !tbaa !19
  %206 = zext i8 %205 to i64
  %207 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %206
  %208 = getelementptr inbounds nuw i8, ptr %108, i64 48
  %209 = load i8, ptr %208, align 8, !tbaa !287, !range !43, !noundef !72
  %210 = zext nneg i8 %209 to i64
  %211 = getelementptr inbounds nuw %struct.Run, ptr %207, i64 %210
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 24
  %213 = load ptr, ptr %212, align 8, !tbaa !284
  store ptr %213, ptr %108, align 8, !tbaa !285
  store ptr %108, ptr %212, align 8, !tbaa !284
  br label %214

214:                                              ; preds = %202, %191, %190, %186, %102
  %215 = phi ptr [ %103, %102 ], [ %103, %191 ], [ %103, %202 ], [ %187, %190 ], [ %187, %186 ]
  %216 = phi i64 [ %105, %102 ], [ %195, %191 ], [ %195, %202 ], [ %105, %190 ], [ %105, %186 ]
  %217 = icmp eq i64 %106, 0
  br i1 %217, label %218, label %102

218:                                              ; preds = %214
  %219 = load i64, ptr @top, align 8, !tbaa !20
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
  store i64 %232, ptr @top, align 8, !tbaa !20
  %233 = icmp eq i64 %232, 0
  br i1 %233, label %234, label %225, !llvm.loop !297

234:                                              ; preds = %225, %231, %97, %218
  %235 = phi i64 [ 2097152, %97 ], [ %221, %218 ], [ %221, %231 ], [ %221, %225 ]
  store i64 0, ptr @allocated, align 8, !tbaa !20
  store i64 %235, ptr @next_collection, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret void

236:                                              ; preds = %18, %261
  %237 = phi i64 [ %262, %261 ], [ %20, %18 ]
  %238 = phi i64 [ %263, %261 ], [ 0, %18 ]
  %239 = phi i64 [ %265, %261 ], [ 0, %18 ]
  %240 = getelementptr inbounds nuw %struct.anon.9, ptr %2, i64 %239
  %241 = load ptr, ptr %240, align 8, !tbaa !289
  %242 = getelementptr inbounds nuw i8, ptr %240, i64 8
  %243 = load i64, ptr %242, align 8, !tbaa !291
  store ptr null, ptr %240, align 8, !tbaa !289
  %244 = icmp eq i64 %237, 0
  br i1 %244, label %253, label %245

245:                                              ; preds = %236
  %246 = load ptr, ptr @pending, align 8, !tbaa !24
  %247 = add i64 %237, -1
  store i64 %247, ptr @pending_count, align 8, !tbaa !20
  %248 = getelementptr inbounds nuw %struct.anon.10, ptr %246, i64 %247
  %249 = load ptr, ptr %248, align 8, !tbaa !289
  store ptr %249, ptr %240, align 8, !tbaa !289
  %250 = getelementptr inbounds nuw i8, ptr %248, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !291
  store i64 %251, ptr %242, align 8, !tbaa !291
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
  %260 = load i64, ptr @pending_count, align 8, !tbaa !20
  br label %261

261:                                              ; preds = %253, %257
  %262 = phi i64 [ %260, %257 ], [ %254, %253 ]
  %263 = phi i64 [ %258, %257 ], [ %255, %253 ]
  %264 = add nuw nsw i64 %239, 1
  %265 = and i64 %264, 7
  %266 = icmp ne i64 %262, 0
  %267 = icmp ne i64 %263, 0
  %268 = select i1 %266, i1 true, i1 %267
  br i1 %268, label %236, label %97, !llvm.loop !298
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
  %13 = load ptr, ptr @heap, align 8, !tbaa !15
  %14 = ptrtoint ptr %13 to i64
  %15 = load i64, ptr @top, align 8, !tbaa !20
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
  %27 = load i64, ptr %23, align 8, !tbaa !20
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
  %43 = load i64, ptr %42, align 8, !tbaa !286
  %44 = mul i64 %43, %41
  %45 = lshr i64 %44, 32
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %47 = load i64, ptr %46, align 8, !tbaa !283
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
  %57 = load i64, ptr %54, align 8, !tbaa !20
  %58 = and i64 %57, %56
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %60, label %88

60:                                               ; preds = %49
  %61 = or i64 %57, %56
  store i64 %61, ptr %54, align 8, !tbaa !20
  %62 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %63 = load i8, ptr %62, align 8, !tbaa !287, !range !43, !noundef !72
  %64 = trunc nuw i8 %63 to i1
  br i1 %64, label %65, label %88

65:                                               ; preds = %60
  %66 = icmp eq i64 %24, %25
  br i1 %66, label %67, label %77

67:                                               ; preds = %65
  %68 = icmp eq i64 %24, 0
  %69 = shl i64 %24, 1
  %70 = select i1 %68, i64 4096, i64 %69
  store i64 %70, ptr @pending_size, align 8, !tbaa !20
  %71 = shl i64 %70, 4
  %72 = tail call ptr @realloc(ptr noundef %26, i64 noundef %71) #65
  store ptr %72, ptr @pending, align 8, !tbaa !24
  %73 = icmp eq ptr %72, null
  br i1 %73, label %76, label %74

74:                                               ; preds = %67
  %75 = load ptr, ptr %36, align 8, !tbaa !41
  br label %77

76:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #58
  unreachable

77:                                               ; preds = %74, %65
  %78 = phi ptr [ %72, %74 ], [ %26, %65 ]
  %79 = phi i64 [ %70, %74 ], [ %25, %65 ]
  %80 = phi ptr [ %75, %74 ], [ %37, %65 ]
  %81 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %82 = load i64, ptr %81, align 8, !tbaa !288
  %83 = mul i64 %82, %45
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 %83
  %85 = getelementptr inbounds nuw %struct.anon.10, ptr %78, i64 %24
  store ptr %84, ptr %85, align 8, !tbaa !289
  %86 = add i64 %24, 1
  store i64 %86, ptr @pending_count, align 8, !tbaa !20
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 8
  store i64 %82, ptr %87, align 8, !tbaa !291
  br label %88

88:                                               ; preds = %21, %30, %35, %40, %49, %60, %77
  %89 = phi ptr [ %26, %21 ], [ %26, %30 ], [ %26, %35 ], [ %26, %40 ], [ %26, %49 ], [ %26, %60 ], [ %78, %77 ]
  %90 = phi i64 [ %25, %21 ], [ %25, %30 ], [ %25, %35 ], [ %25, %40 ], [ %25, %49 ], [ %25, %60 ], [ %79, %77 ]
  %91 = phi i64 [ %24, %21 ], [ %24, %30 ], [ %24, %35 ], [ %24, %40 ], [ %24, %49 ], [ %24, %60 ], [ %86, %77 ]
  %92 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %93 = icmp ugt ptr %92, %1
  br i1 %93, label %94, label %21, !llvm.loop !299

94:                                               ; preds = %88, %2
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @llvm.prefetch.p0(ptr readonly captures(none), i32 immarg, i32 immarg, i32 immarg) #47

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #11

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @take_units(i64 noundef range(i64 0, 281474976710656) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #6 {
  %3 = load i64, ptr @top, align 8, !tbaa !20
  %4 = load i64, ptr @first_free, align 8, !tbaa !20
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
  store i64 %14, ptr @first_free, align 8, !tbaa !20
  %15 = icmp eq i64 %14, %3
  br i1 %15, label %23, label %8, !llvm.loop !300

16:                                               ; preds = %8, %2
  %17 = phi i64 [ %4, %2 ], [ %9, %8 ]
  %18 = icmp ne i64 %0, 0
  %19 = icmp ult i64 %17, %3
  %20 = and i1 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %16
  %22 = load ptr, ptr @table, align 8
  br label %32

23:                                               ; preds = %13, %52, %49, %16
  %24 = phi i64 [ %17, %16 ], [ %3, %49 ], [ %54, %52 ], [ %3, %13 ]
  %25 = tail call i64 @llvm.umin.i64(i64 %24, i64 %3)
  store i8 1, ptr %1, align 1, !tbaa !39
  %26 = icmp eq i64 %0, 0
  br i1 %26, label %63, label %27

27:                                               ; preds = %23
  %28 = load i64, ptr @ready, align 8, !tbaa !20
  %29 = load ptr, ptr @usable, align 8
  %30 = tail call i64 @llvm.usub.sat.i64(i64 %28, i64 %25)
  %31 = getelementptr i8, ptr %29, i64 %25
  br label %59

32:                                               ; preds = %21, %52
  %33 = phi i64 [ %17, %21 ], [ %54, %52 ]
  %34 = phi i64 [ 0, %21 ], [ %55, %52 ]
  %35 = add i64 %33, %34
  %36 = icmp ult i64 %35, %3
  br i1 %36, label %37, label %52

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw ptr, ptr %22, i64 %35
  %39 = load ptr, ptr %38, align 8, !tbaa !32
  %40 = icmp eq ptr %39, null
  br i1 %40, label %52, label %41

41:                                               ; preds = %37
  %42 = add nuw i64 %35, 1
  %43 = icmp ult i64 %42, %3
  br i1 %43, label %44, label %52

44:                                               ; preds = %41, %49
  %45 = phi i64 [ %50, %49 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw ptr, ptr %22, i64 %45
  %47 = load ptr, ptr %46, align 8, !tbaa !32
  %48 = icmp eq ptr %47, null
  br i1 %48, label %52, label %49

49:                                               ; preds = %44
  %50 = add nuw i64 %45, 1
  %51 = icmp ult i64 %50, %3
  br i1 %51, label %44, label %23, !llvm.loop !301

52:                                               ; preds = %44, %41, %32, %37
  %53 = phi i64 [ %34, %32 ], [ %34, %37 ], [ -1, %41 ], [ -1, %44 ]
  %54 = phi i64 [ %33, %32 ], [ %33, %37 ], [ %42, %41 ], [ %45, %44 ]
  %55 = add i64 %53, 1
  %56 = icmp ult i64 %55, %0
  %57 = icmp ult i64 %54, %3
  %58 = and i1 %56, %57
  br i1 %58, label %32, label %23, !llvm.loop !302

59:                                               ; preds = %27, %66
  %60 = phi i1 [ true, %27 ], [ %70, %66 ]
  %61 = phi i64 [ 0, %27 ], [ %72, %66 ]
  %62 = icmp eq i64 %61, %30
  br i1 %62, label %63, label %66

63:                                               ; preds = %59, %66, %23
  %64 = load ptr, ptr @blocks, align 8, !tbaa !32
  %65 = getelementptr inbounds nuw %struct.Block, ptr %64, i64 %25
  tail call fastcc void @own(ptr noundef %65, i64 noundef %25, i64 noundef %0)
  ret ptr %65

66:                                               ; preds = %59
  %67 = getelementptr i8, ptr %31, i64 %61
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  %70 = and i1 %69, %60
  %71 = zext i1 %70 to i8
  store i8 %71, ptr %1, align 1, !tbaa !39
  %72 = add nuw nsw i64 %61, 1
  %73 = icmp eq i64 %72, %0
  br i1 %73, label %63, label %59, !llvm.loop !303
}

; Function Attrs: nounwind uwtable
define internal fastcc void @own(ptr noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #6 {
  %4 = add i64 %2, %1
  %5 = load i64, ptr @heap_units, align 8, !tbaa !20
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr @ready, align 8, !tbaa !20
  %9 = icmp ugt i64 %4, %8
  br i1 %9, label %15, label %11

10:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #58
  unreachable

11:                                               ; preds = %44, %7
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %96, label %13

13:                                               ; preds = %11
  %14 = load ptr, ptr @usable, align 8, !tbaa !15
  br label %48

15:                                               ; preds = %7, %44
  %16 = phi i64 [ %46, %44 ], [ %8, %7 ]
  %17 = load ptr, ptr @table, align 8, !tbaa !34
  %18 = getelementptr inbounds nuw ptr, ptr %17, i64 %16
  %19 = tail call i32 @mprotect(ptr noundef %18, i64 noundef 65536, i32 noundef 3) #45
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %22, label %21

21:                                               ; preds = %15
  tail call fastcc void @out_of_memory() #58
  unreachable

22:                                               ; preds = %15
  %23 = load ptr, ptr @usable, align 8, !tbaa !15
  %24 = load i64, ptr @ready, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %24
  %26 = tail call i32 @mprotect(ptr noundef %25, i64 noundef 8192, i32 noundef 3) #45
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %29, label %28

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #58
  unreachable

29:                                               ; preds = %22
  %30 = load ptr, ptr @blocks, align 8, !tbaa !32
  %31 = load i64, ptr @ready, align 8, !tbaa !20
  %32 = getelementptr inbounds nuw %struct.Block, ptr %30, i64 %31
  %33 = tail call i32 @mprotect(ptr noundef %32, i64 noundef 524288, i32 noundef 3) #45
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %36, label %35

35:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #58
  unreachable

36:                                               ; preds = %29
  %37 = load ptr, ptr @marks, align 8, !tbaa !30
  %38 = load i64, ptr @ready, align 8, !tbaa !20
  %39 = shl i64 %38, 9
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 %39
  %41 = tail call i32 @mprotect(ptr noundef %40, i64 noundef 4194304, i32 noundef 3) #45
  %42 = icmp eq i32 %41, 0
  br i1 %42, label %44, label %43

43:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #58
  unreachable

44:                                               ; preds = %36
  %45 = load i64, ptr @ready, align 8, !tbaa !20
  %46 = add i64 %45, 8192
  store i64 %46, ptr @ready, align 8, !tbaa !20
  %47 = icmp ugt i64 %4, %46
  br i1 %47, label %15, label %11, !llvm.loop !304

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
  br i1 %65, label %66, label %60, !llvm.loop !305

66:                                               ; preds = %60
  %67 = icmp eq i64 %2, %57
  br i1 %67, label %96, label %68

68:                                               ; preds = %52, %66
  %69 = phi i64 [ 0, %52 ], [ %57, %66 ]
  br label %99

70:                                               ; preds = %48, %75
  %71 = phi i64 [ %50, %48 ], [ %76, %75 ]
  %72 = getelementptr i8, ptr %51, i64 %71
  %73 = load i8, ptr %72, align 1, !tbaa !19
  %74 = icmp eq i8 %73, 0
  br i1 %74, label %75, label %78

75:                                               ; preds = %70
  %76 = add nuw i64 %71, 1
  store i8 1, ptr %72, align 1, !tbaa !19
  %77 = icmp ult i64 %76, %2
  br i1 %77, label %70, label %78, !llvm.loop !306

78:                                               ; preds = %75, %70
  %79 = phi i64 [ %76, %75 ], [ %71, %70 ]
  %80 = icmp ugt i64 %79, %50
  br i1 %80, label %81, label %92

81:                                               ; preds = %78
  %82 = load ptr, ptr @heap, align 8, !tbaa !15
  %83 = add i64 %50, %1
  %84 = shl i64 %83, 16
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 %84
  %86 = sub nuw i64 %79, %50
  %87 = shl i64 %86, 16
  %88 = tail call i32 @mprotect(ptr noundef %85, i64 noundef %87, i32 noundef 3) #45
  %89 = icmp eq i32 %88, 0
  %90 = load ptr, ptr @usable, align 8, !tbaa !15
  br i1 %89, label %92, label %91

91:                                               ; preds = %81
  tail call fastcc void @out_of_memory() #58
  unreachable

92:                                               ; preds = %81, %78
  %93 = phi ptr [ %90, %81 ], [ %49, %78 ]
  %94 = add i64 %79, 1
  %95 = icmp ult i64 %94, %2
  br i1 %95, label %48, label %52, !llvm.loop !307

96:                                               ; preds = %99, %66, %11
  %97 = load i64, ptr @top, align 8, !tbaa !20
  %98 = icmp ugt i64 %4, %97
  br i1 %98, label %104, label %105

99:                                               ; preds = %68, %99
  %100 = phi i64 [ %102, %99 ], [ %69, %68 ]
  %101 = getelementptr ptr, ptr %54, i64 %100
  store ptr %0, ptr %101, align 8, !tbaa !32
  %102 = add nuw i64 %100, 1
  %103 = icmp eq i64 %102, %2
  br i1 %103, label %96, label %99, !llvm.loop !308

104:                                              ; preds = %96
  store i64 %4, ptr @top, align 8, !tbaa !20
  br label %105

105:                                              ; preds = %104, %96
  ret void
}

; Function Attrs: nounwind
declare i32 @mprotect(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #37

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #48

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #49

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr dead_on_return noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #49

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i32 @compare_rest(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #50 {
  %3 = load i8, ptr %0, align 1, !tbaa !19
  %4 = zext i8 %3 to i32
  %5 = load i8, ptr %1, align 1, !tbaa !19
  %6 = zext i8 %5 to i32
  %7 = sub nsw i32 %4, %6
  %8 = icmp eq i8 %3, %5
  %9 = icmp ne i8 %5, 0
  %10 = and i1 %8, %9
  br i1 %10, label %11, label %180

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = zext i8 %13 to i32
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = zext i8 %16 to i32
  %18 = sub nsw i32 %14, %17
  %19 = icmp eq i8 %13, %16
  %20 = icmp ne i8 %16, 0
  %21 = and i1 %19, %20
  br i1 %21, label %22, label %180

22:                                               ; preds = %11
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 2
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = zext i8 %24 to i32
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = zext i8 %27 to i32
  %29 = sub nsw i32 %25, %28
  %30 = icmp eq i8 %24, %27
  %31 = icmp ne i8 %27, 0
  %32 = and i1 %30, %31
  br i1 %32, label %33, label %180

33:                                               ; preds = %22
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = zext i8 %35 to i32
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %38 = load i8, ptr %37, align 1, !tbaa !19
  %39 = zext i8 %38 to i32
  %40 = sub nsw i32 %36, %39
  %41 = icmp eq i8 %35, %38
  %42 = icmp ne i8 %38, 0
  %43 = and i1 %41, %42
  br i1 %43, label %44, label %180

44:                                               ; preds = %33
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %46 = load i8, ptr %45, align 1, !tbaa !19
  %47 = zext i8 %46 to i32
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = zext i8 %49 to i32
  %51 = sub nsw i32 %47, %50
  %52 = icmp eq i8 %46, %49
  %53 = icmp ne i8 %49, 0
  %54 = and i1 %52, %53
  br i1 %54, label %55, label %180

55:                                               ; preds = %44
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 5
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = zext i8 %57 to i32
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = zext i8 %60 to i32
  %62 = sub nsw i32 %58, %61
  %63 = icmp eq i8 %57, %60
  %64 = icmp ne i8 %60, 0
  %65 = and i1 %63, %64
  br i1 %65, label %66, label %180

66:                                               ; preds = %55
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 6
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = zext i8 %68 to i32
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = zext i8 %71 to i32
  %73 = sub nsw i32 %69, %72
  %74 = icmp eq i8 %68, %71
  %75 = icmp ne i8 %71, 0
  %76 = and i1 %74, %75
  br i1 %76, label %77, label %180

77:                                               ; preds = %66
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 7
  %79 = load i8, ptr %78, align 1, !tbaa !19
  %80 = zext i8 %79 to i32
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %82 = load i8, ptr %81, align 1, !tbaa !19
  %83 = zext i8 %82 to i32
  %84 = sub nsw i32 %80, %83
  %85 = icmp eq i8 %79, %82
  %86 = icmp ne i8 %82, 0
  %87 = and i1 %85, %86
  br i1 %87, label %88, label %180

88:                                               ; preds = %77
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %90 = load i8, ptr %89, align 1, !tbaa !19
  %91 = zext i8 %90 to i32
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %93 = load i8, ptr %92, align 1, !tbaa !19
  %94 = zext i8 %93 to i32
  %95 = sub nsw i32 %91, %94
  %96 = icmp eq i8 %90, %93
  %97 = icmp ne i8 %93, 0
  %98 = and i1 %96, %97
  br i1 %98, label %99, label %180

99:                                               ; preds = %88
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 9
  %101 = load i8, ptr %100, align 1, !tbaa !19
  %102 = zext i8 %101 to i32
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %104 = load i8, ptr %103, align 1, !tbaa !19
  %105 = zext i8 %104 to i32
  %106 = sub nsw i32 %102, %105
  %107 = icmp eq i8 %101, %104
  %108 = icmp ne i8 %104, 0
  %109 = and i1 %107, %108
  br i1 %109, label %110, label %180

110:                                              ; preds = %99
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 10
  %112 = load i8, ptr %111, align 1, !tbaa !19
  %113 = zext i8 %112 to i32
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %115 = load i8, ptr %114, align 1, !tbaa !19
  %116 = zext i8 %115 to i32
  %117 = sub nsw i32 %113, %116
  %118 = icmp eq i8 %112, %115
  %119 = icmp ne i8 %115, 0
  %120 = and i1 %118, %119
  br i1 %120, label %121, label %180

121:                                              ; preds = %110
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 11
  %123 = load i8, ptr %122, align 1, !tbaa !19
  %124 = zext i8 %123 to i32
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %126 = load i8, ptr %125, align 1, !tbaa !19
  %127 = zext i8 %126 to i32
  %128 = sub nsw i32 %124, %127
  %129 = icmp eq i8 %123, %126
  %130 = icmp ne i8 %126, 0
  %131 = and i1 %129, %130
  br i1 %131, label %132, label %180

132:                                              ; preds = %121
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %134 = load i8, ptr %133, align 1, !tbaa !19
  %135 = zext i8 %134 to i32
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %137 = load i8, ptr %136, align 1, !tbaa !19
  %138 = zext i8 %137 to i32
  %139 = sub nsw i32 %135, %138
  %140 = icmp eq i8 %134, %137
  %141 = icmp ne i8 %137, 0
  %142 = and i1 %140, %141
  br i1 %142, label %143, label %180

143:                                              ; preds = %132
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 13
  %145 = load i8, ptr %144, align 1, !tbaa !19
  %146 = zext i8 %145 to i32
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %148 = load i8, ptr %147, align 1, !tbaa !19
  %149 = zext i8 %148 to i32
  %150 = sub nsw i32 %146, %149
  %151 = icmp eq i8 %145, %148
  %152 = icmp ne i8 %148, 0
  %153 = and i1 %151, %152
  br i1 %153, label %154, label %180

154:                                              ; preds = %143
  %155 = getelementptr inbounds nuw i8, ptr %0, i64 14
  %156 = load i8, ptr %155, align 1, !tbaa !19
  %157 = zext i8 %156 to i32
  %158 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %159 = load i8, ptr %158, align 1, !tbaa !19
  %160 = zext i8 %159 to i32
  %161 = sub nsw i32 %157, %160
  %162 = icmp eq i8 %156, %159
  %163 = icmp ne i8 %159, 0
  %164 = and i1 %162, %163
  br i1 %164, label %165, label %180

165:                                              ; preds = %154
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 15
  %167 = load i8, ptr %166, align 1, !tbaa !19
  %168 = zext i8 %167 to i32
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %170 = load i8, ptr %169, align 1, !tbaa !19
  %171 = zext i8 %170 to i32
  %172 = sub nsw i32 %168, %171
  %173 = icmp eq i8 %167, %170
  %174 = icmp ne i8 %170, 0
  %175 = and i1 %173, %174
  br i1 %175, label %176, label %180

176:                                              ; preds = %165
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %179 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %177, ptr noundef nonnull dereferenceable(1) %178) #62
  br label %180

180:                                              ; preds = %2, %11, %22, %33, %44, %55, %66, %77, %88, %99, %110, %121, %132, %143, %154, %165, %176
  %181 = phi i32 [ %179, %176 ], [ %7, %2 ], [ %18, %11 ], [ %29, %22 ], [ %40, %33 ], [ %51, %44 ], [ %62, %55 ], [ %73, %66 ], [ %84, %77 ], [ %95, %88 ], [ %106, %99 ], [ %117, %110 ], [ %128, %121 ], [ %139, %132 ], [ %150, %143 ], [ %161, %154 ], [ %172, %165 ]
  ret i32 %181
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @count_letters(ptr dead_on_unwind noalias nonnull writable sret(%struct.Known) align 8 captures(none) %0, ptr noundef %1) unnamed_addr #51 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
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
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %15, label %5, !llvm.loop !309

15:                                               ; preds = %5, %2
  %16 = phi i64 [ 0, %2 ], [ %11, %5 ]
  %17 = phi ptr [ %1, %2 ], [ %12, %5 ]
  store ptr %1, ptr %0, align 8, !tbaa !63
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %16, ptr %18, align 8, !tbaa !69
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %20 = ptrtoint ptr %17 to i64
  %21 = ptrtoint ptr %1 to i64
  %22 = sub i64 %20, %21
  %23 = icmp eq i64 %16, %22
  %24 = zext i1 %23 to i8
  store i8 %24, ptr %19, align 8, !tbaa !71
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 17
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %25, i8 0, i64 7, i1 false)
  %26 = icmp samesign ugt i64 %16, 16
  br i1 %26, label %27, label %31

27:                                               ; preds = %15
  %28 = lshr i64 %21, 4
  %29 = and i64 %28, 15
  %30 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %30, ptr noundef nonnull align 8 dereferenceable(24) %0, i64 24, i1 false), !tbaa.struct !68
  br label %31

31:                                               ; preds = %27, %15
  ret void
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.69, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #58
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @give_back(ptr noundef %0) unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %55, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr @table, align 8, !tbaa !34
  %5 = load ptr, ptr @heap, align 8, !tbaa !15
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = lshr i64 %8, 16
  %10 = getelementptr inbounds nuw ptr, ptr %4, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !32
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !286
  %14 = icmp eq i64 %13, 0
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %16 = load i64, ptr %15, align 8, !tbaa !288
  br i1 %14, label %17, label %41

17:                                               ; preds = %3
  %18 = load i64, ptr @allocated, align 8, !tbaa !20
  %19 = tail call i64 @llvm.usub.sat.i64(i64 %18, i64 %16)
  store i64 %19, ptr @allocated, align 8, !tbaa !20
  %20 = load ptr, ptr @blocks, align 8, !tbaa !32
  %21 = ptrtoint ptr %11 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = ashr exact i64 %23, 6
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %26 = load i64, ptr %25, align 8, !tbaa !296
  %27 = getelementptr inbounds nuw ptr, ptr %4, i64 %24
  %28 = shl i64 %26, 3
  tail call void @llvm.memset.p0.i64(ptr align 8 %27, i8 0, i64 %28, i1 false)
  %29 = icmp ugt i64 %26, 1
  br i1 %29, label %30, label %37

30:                                               ; preds = %17
  %31 = shl i64 %23, 10
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 %31
  %33 = shl i64 %26, 16
  %34 = tail call ptr @mmap(ptr noundef %32, i64 noundef %33, i32 noundef 0, i32 noundef 16434, i32 noundef -1, i64 noundef 0) #45
  %35 = load ptr, ptr @usable, align 8, !tbaa !15
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %36, i8 0, i64 range(i64 2, 0) %26, i1 false)
  br label %37

37:                                               ; preds = %30, %17
  %38 = load i64, ptr @first_free, align 8, !tbaa !20
  %39 = icmp ult i64 %24, %38
  br i1 %39, label %40, label %55

40:                                               ; preds = %37
  store i64 %24, ptr @first_free, align 8, !tbaa !20
  br label %55

41:                                               ; preds = %3
  %42 = lshr i64 %16, 3
  %43 = getelementptr inbounds nuw i8, ptr @class_of, i64 %42
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = zext i8 %44 to i64
  %46 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %45
  %47 = getelementptr inbounds nuw i8, ptr %11, i64 48
  %48 = load i8, ptr %47, align 8, !tbaa !287, !range !43, !noundef !72
  %49 = zext nneg i8 %48 to i64
  %50 = getelementptr inbounds nuw %struct.Run, ptr %46, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load ptr, ptr %51, align 8, !tbaa !278
  store ptr %52, ptr %0, align 8, !tbaa !280
  store ptr %0, ptr %51, align 8, !tbaa !278
  %53 = load i64, ptr @allocated, align 8, !tbaa !20
  %54 = tail call i64 @llvm.usub.sat.i64(i64 %53, i64 %16)
  store i64 %54, ptr @allocated, align 8, !tbaa !20
  br label %55

55:                                               ; preds = %40, %37, %41, %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @enlarge(ptr noundef nonnull %0, i64 noundef %1, i64 noundef %2, i1 noundef %3) unnamed_addr #0 {
  %5 = icmp ugt i64 %2, 8256
  br i1 %5, label %6, label %89

6:                                                ; preds = %4
  %7 = load ptr, ptr @table, align 8, !tbaa !34
  %8 = load ptr, ptr @heap, align 8, !tbaa !15
  %9 = ptrtoint ptr %0 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = sub i64 %9, %10
  %12 = lshr i64 %11, 16
  %13 = getelementptr inbounds nuw ptr, ptr %7, i64 %12
  %14 = load ptr, ptr %13, align 8, !tbaa !32
  %15 = add i64 %2, 1
  %16 = add i64 %2, 67584
  %17 = lshr i64 %16, 16
  %18 = load ptr, ptr @blocks, align 8, !tbaa !32
  %19 = ptrtoint ptr %14 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = ashr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !286
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %26, label %89

26:                                               ; preds = %6
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !296
  %29 = add i64 %28, %22
  %30 = sub i64 %17, %28
  %31 = icmp eq i64 %17, %28
  br i1 %31, label %54, label %32

32:                                               ; preds = %26
  %33 = load i64, ptr @top, align 8, !tbaa !20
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
  br i1 %41, label %42, label %89

42:                                               ; preds = %38, %34
  %43 = add nuw i64 %35, 1
  %44 = icmp eq i64 %43, %30
  br i1 %44, label %45, label %34, !llvm.loop !310

45:                                               ; preds = %42
  %46 = load i64, ptr @ready, align 8, !tbaa !20
  %47 = load ptr, ptr @usable, align 8
  %48 = tail call i64 @llvm.usub.sat.i64(i64 %46, i64 %29)
  %49 = getelementptr i8, ptr %47, i64 %29
  br label %50

50:                                               ; preds = %45, %63
  %51 = phi i1 [ true, %45 ], [ %67, %63 ]
  %52 = phi i64 [ 0, %45 ], [ %68, %63 ]
  %53 = icmp eq i64 %52, %48
  br i1 %53, label %54, label %63

54:                                               ; preds = %50, %63, %26
  %55 = phi i1 [ true, %26 ], [ %67, %63 ], [ %51, %50 ]
  tail call fastcc void @own(ptr noundef %14, i64 noundef %29, i64 noundef %30)
  %56 = load ptr, ptr @heap, align 8, !tbaa !15
  %57 = load i64, ptr %27, align 8, !tbaa !296
  %58 = add i64 %57, %22
  %59 = shl i64 %58, 16
  %60 = getelementptr inbounds nuw i8, ptr %56, i64 %59
  %61 = xor i1 %3, true
  %62 = select i1 %61, i1 true, i1 %55
  br i1 %62, label %72, label %70

63:                                               ; preds = %50
  %64 = getelementptr i8, ptr %49, i64 %52
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = icmp eq i8 %65, 0
  %67 = and i1 %51, %66
  %68 = add nuw i64 %52, 1
  %69 = icmp eq i64 %68, %30
  br i1 %69, label %54, label %50, !llvm.loop !311

70:                                               ; preds = %54
  %71 = shl i64 %30, 16
  tail call void @llvm.memset.p0.i64(ptr align 1 %60, i8 0, i64 %71, i1 false)
  br label %72

72:                                               ; preds = %70, %54
  br i1 %3, label %73, label %83

73:                                               ; preds = %72
  %74 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %75 = load ptr, ptr %74, align 8, !tbaa !41
  %76 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %77 = load i64, ptr %76, align 8, !tbaa !288
  %78 = getelementptr inbounds nuw i8, ptr %75, i64 %77
  %79 = ptrtoint ptr %60 to i64
  %80 = ptrtoint ptr %75 to i64
  %81 = add i64 %77, %80
  %82 = sub i64 %79, %81
  tail call void @llvm.memset.p0.i64(ptr align 1 %78, i8 0, i64 %82, i1 false)
  br label %83

83:                                               ; preds = %72, %73
  %84 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !288
  %86 = sub i64 %15, %85
  %87 = load i64, ptr @allocated, align 8, !tbaa !20
  %88 = add i64 %86, %87
  store i64 %88, ptr @allocated, align 8, !tbaa !20
  store i64 %17, ptr %27, align 8, !tbaa !296
  store i64 %15, ptr %84, align 8, !tbaa !288
  br label %93

89:                                               ; preds = %38, %6, %4
  %90 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef %3)
  %91 = icmp eq i64 %1, 0
  br i1 %91, label %93, label %92

92:                                               ; preds = %89
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %90, ptr nonnull align 1 %0, i64 %1, i1 false)
  br label %93

93:                                               ; preds = %83, %89, %92
  %94 = phi ptr [ %0, %83 ], [ %90, %92 ], [ %90, %89 ]
  ret ptr %94
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc ptr @case_line(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #26 {
  %4 = alloca [20 x i8], align 1
  %5 = alloca [32 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %6 = tail call i64 @llvm.abs.i64(i64 %2, i1 false)
  br label %7

7:                                                ; preds = %7, %3
  %8 = phi i64 [ 0, %3 ], [ %16, %7 ]
  %9 = phi i64 [ %6, %3 ], [ %11, %7 ]
  %10 = freeze i64 %9
  %11 = udiv i64 %10, 10
  %12 = mul i64 %11, 10
  %13 = sub i64 %10, %12
  %14 = trunc nuw nsw i64 %13 to i8
  %15 = or disjoint i8 %14, 48
  %16 = add i64 %8, 1
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 %8
  store i8 %15, ptr %17, align 1, !tbaa !19
  %18 = icmp ult i64 %9, 10
  br i1 %18, label %19, label %7, !llvm.loop !48

19:                                               ; preds = %7
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %21 = icmp slt i64 %2, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %19
  store i8 45, ptr %20, align 1, !tbaa !19
  br label %23

23:                                               ; preds = %22, %19
  %24 = phi i64 [ 1, %22 ], [ 0, %19 ]
  %25 = icmp eq i64 %16, 0
  br i1 %25, label %61, label %26

26:                                               ; preds = %23
  %27 = icmp ult i64 %16, 32
  br i1 %27, label %49, label %28

28:                                               ; preds = %26
  %29 = and i64 %16, -32
  %30 = or disjoint i64 %24, %29
  %31 = and i64 %16, 31
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 %24
  br label %33

33:                                               ; preds = %33, %28
  %34 = phi i64 [ 0, %28 ], [ %45, %33 ]
  %35 = sub i64 %8, %34
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 %35
  %37 = getelementptr inbounds i8, ptr %36, i64 -15
  %38 = getelementptr inbounds i8, ptr %36, i64 -31
  %39 = load <16 x i8>, ptr %37, align 1, !tbaa !19
  %40 = load <16 x i8>, ptr %38, align 1, !tbaa !19
  %41 = shufflevector <16 x i8> %39, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %42 = shufflevector <16 x i8> %40, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %43 = getelementptr inbounds nuw i8, ptr %32, i64 %34
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  store <16 x i8> %41, ptr %43, align 1, !tbaa !19
  store <16 x i8> %42, ptr %44, align 1, !tbaa !19
  %45 = add nuw i64 %34, 32
  %46 = icmp eq i64 %45, %29
  br i1 %46, label %47, label %33, !llvm.loop !312

47:                                               ; preds = %33
  %48 = icmp eq i64 %16, %29
  br i1 %48, label %61, label %49

49:                                               ; preds = %26, %47
  %50 = phi i64 [ %24, %26 ], [ %30, %47 ]
  %51 = phi i64 [ %16, %26 ], [ %31, %47 ]
  br label %52

52:                                               ; preds = %49, %52
  %53 = phi i64 [ %58, %52 ], [ %50, %49 ]
  %54 = phi i64 [ %55, %52 ], [ %51, %49 ]
  %55 = add i64 %54, -1
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = add i64 %53, 1
  %59 = getelementptr inbounds nuw i8, ptr %20, i64 %53
  store i8 %57, ptr %59, align 1, !tbaa !19
  %60 = icmp eq i64 %55, 0
  br i1 %60, label %61, label %52, !llvm.loop !313

61:                                               ; preds = %52, %47, %23
  %62 = phi i64 [ %24, %23 ], [ %30, %47 ], [ %58, %52 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  store i8 35, ptr %5, align 4, !tbaa !19
  %63 = add i64 %62, 2
  %64 = getelementptr i8, ptr %5, i64 %62
  %65 = getelementptr i8, ptr %64, i64 1
  store i8 9, ptr %65, align 1, !tbaa !19
  %66 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %67 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %66, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %68 = icmp eq ptr %67, null
  br i1 %68, label %83, label %69

69:                                               ; preds = %61, %80
  %70 = phi ptr [ %81, %80 ], [ %67, %61 ]
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 2
  %72 = tail call i32 @strncmp(ptr noundef nonnull %71, ptr noundef %0, i64 noundef %1) #62
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %80

74:                                               ; preds = %69
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 %1
  %76 = call i32 @strncmp(ptr noundef nonnull %75, ptr noundef nonnull %5, i64 noundef %63) #62
  %77 = icmp eq i32 %76, 0
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  %79 = getelementptr inbounds nuw i8, ptr %75, i64 %63
  br label %83

80:                                               ; preds = %69, %74
  %81 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %71, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %82 = icmp eq ptr %81, null
  br i1 %82, label %83, label %69, !llvm.loop !314

83:                                               ; preds = %80, %61, %78
  %84 = phi ptr [ %79, %78 ], [ null, %61 ], [ null, %80 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %84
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
  %11 = load ptr, ptr %10, align 8, !tbaa !315
  %12 = icmp eq ptr %11, %0
  br i1 %12, label %13, label %22

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %15 = load ptr, ptr %14, align 8, !tbaa !317
  %16 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %17 = icmp eq ptr %15, %16
  br i1 %17, label %18, label %22

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %20 = load i64, ptr %19, align 8, !tbaa !318
  %21 = icmp eq i64 %20, %1
  br i1 %21, label %197, label %22

22:                                               ; preds = %18, %13, %2
  br label %23

23:                                               ; preds = %22, %23
  %24 = phi i64 [ %37, %23 ], [ 0, %22 ]
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 %24
  %26 = load i8, ptr %25, align 1, !tbaa !19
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
  br i1 %36, label %23, label %38, !llvm.loop !319

38:                                               ; preds = %23
  %39 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %40 = icmp eq ptr %39, null
  br i1 %40, label %57, label %41

41:                                               ; preds = %38
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %43 = icmp eq ptr %42, null
  br i1 %43, label %57, label %44

44:                                               ; preds = %41, %54
  %45 = phi ptr [ %55, %54 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 2
  %47 = tail call i32 @strncmp(ptr noundef nonnull %46, ptr noundef %0, i64 noundef %24) #62
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %54

49:                                               ; preds = %44
  %50 = getelementptr i8, ptr %45, i64 %24
  %51 = getelementptr i8, ptr %50, i64 2
  %52 = load i8, ptr %51, align 1, !tbaa !19
  %53 = icmp eq i8 %52, 9
  br i1 %53, label %60, label %54

54:                                               ; preds = %49, %44
  %55 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) @.str.80) #62
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %44

57:                                               ; preds = %54, %41, %38
  %58 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !320
  tail call void @free(ptr noundef %59) #45
  br label %68

60:                                               ; preds = %49
  %61 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !320
  tail call void @free(ptr noundef %62) #45
  %63 = icmp slt i64 %1, 0
  br i1 %63, label %64, label %79

64:                                               ; preds = %60
  %65 = getelementptr i8, ptr %50, i64 3
  %66 = load i8, ptr %65, align 1, !tbaa !19
  %67 = icmp eq i8 %66, 35
  br i1 %67, label %68, label %74

68:                                               ; preds = %64, %57
  %69 = phi ptr [ %58, %57 ], [ %61, %64 ]
  %70 = phi i64 [ -1, %57 ], [ -2, %64 ]
  store ptr %0, ptr %10, align 8, !tbaa !15
  %71 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %71, align 8, !tbaa !15
  store ptr null, ptr %69, align 8, !tbaa !227
  %72 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %70, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 %1, ptr %73, align 8, !tbaa !20
  br label %197

74:                                               ; preds = %64
  store ptr %0, ptr %10, align 8, !tbaa !15
  %75 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %75, align 8, !tbaa !15
  %76 = getelementptr inbounds nuw i8, ptr %10, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %61, i8 0, i64 16, i1 false)
  store i64 %1, ptr %76, align 8, !tbaa !20
  %77 = getelementptr inbounds nuw i8, ptr %45, i64 3
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 %24
  br label %89

79:                                               ; preds = %60
  store ptr %0, ptr %10, align 8, !tbaa !15
  %80 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %39, ptr %80, align 8, !tbaa !15
  %81 = getelementptr inbounds nuw i8, ptr %10, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %61, i8 0, i64 16, i1 false)
  store i64 %1, ptr %81, align 8, !tbaa !20
  %82 = tail call fastcc ptr @case_line(ptr noundef %0, i64 noundef %24, i64 noundef %1)
  %83 = tail call i64 @strcspn(ptr noundef %82, ptr noundef nonnull @.str.81) #62
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !19
  %86 = icmp eq i8 %85, 9
  %87 = zext i1 %86 to i64
  %88 = getelementptr inbounds nuw i8, ptr %84, i64 %87
  br label %89

89:                                               ; preds = %74, %79
  %90 = phi ptr [ %78, %74 ], [ %88, %79 ]
  %91 = ptrtoint ptr %90 to i64
  %92 = getelementptr i8, ptr %10, i64 24
  %93 = tail call i64 @strcspn(ptr noundef nonnull %90, ptr noundef nonnull @.str.6) #62
  %94 = getelementptr inbounds nuw i8, ptr %90, i64 %93
  %95 = icmp eq i64 %93, 0
  br i1 %95, label %164, label %96

96:                                               ; preds = %89
  %97 = add i64 %93, %91
  %98 = add i64 %91, 1
  %99 = tail call i64 @llvm.umax.i64(i64 %97, i64 %98)
  %100 = sub i64 %99, %91
  %101 = icmp ult i64 %100, 4
  br i1 %101, label %161, label %102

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
  br i1 %113, label %161, label %114

114:                                              ; preds = %102
  %115 = icmp ult i64 %100, 32
  br i1 %115, label %142, label %116

116:                                              ; preds = %114
  %117 = and i64 %100, 28
  %118 = and i64 %100, -32
  br label %119

119:                                              ; preds = %119, %116
  %120 = phi i64 [ 0, %116 ], [ %133, %119 ]
  %121 = phi <16 x i64> [ zeroinitializer, %116 ], [ %131, %119 ]
  %122 = phi <16 x i64> [ zeroinitializer, %116 ], [ %132, %119 ]
  %123 = getelementptr i8, ptr %90, i64 %120
  %124 = getelementptr i8, ptr %123, i64 16
  %125 = load <16 x i8>, ptr %123, align 1, !tbaa !19, !alias.scope !321
  %126 = load <16 x i8>, ptr %124, align 1, !tbaa !19, !alias.scope !321
  %127 = icmp eq <16 x i8> %125, splat (i8 9)
  %128 = icmp eq <16 x i8> %126, splat (i8 9)
  %129 = zext <16 x i1> %127 to <16 x i64>
  %130 = zext <16 x i1> %128 to <16 x i64>
  %131 = add <16 x i64> %121, %129
  %132 = add <16 x i64> %122, %130
  %133 = add nuw i64 %120, 32
  %134 = icmp eq i64 %133, %118
  br i1 %134, label %135, label %119, !llvm.loop !324

135:                                              ; preds = %119
  %136 = add <16 x i64> %132, %131
  %137 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %136)
  store i64 %137, ptr %92, align 8, !tbaa !325, !alias.scope !326, !noalias !321
  %138 = icmp eq i64 %100, %118
  br i1 %138, label %164, label %139

139:                                              ; preds = %135
  %140 = getelementptr i8, ptr %90, i64 %118
  %141 = icmp eq i64 %117, 0
  br i1 %141, label %161, label %142, !prof !212

142:                                              ; preds = %114, %139
  %143 = phi i64 [ %118, %139 ], [ 0, %114 ]
  %144 = phi i64 [ %137, %139 ], [ 0, %114 ]
  %145 = and i64 %100, -4
  %146 = getelementptr i8, ptr %90, i64 %145
  %147 = insertelement <4 x i64> <i64 poison, i64 0, i64 0, i64 0>, i64 %144, i64 0
  br label %148

148:                                              ; preds = %148, %142
  %149 = phi i64 [ %143, %142 ], [ %156, %148 ]
  %150 = phi <4 x i64> [ %147, %142 ], [ %155, %148 ]
  %151 = getelementptr i8, ptr %90, i64 %149
  %152 = load <4 x i8>, ptr %151, align 1, !tbaa !19, !alias.scope !321
  %153 = icmp eq <4 x i8> %152, splat (i8 9)
  %154 = zext <4 x i1> %153 to <4 x i64>
  %155 = add <4 x i64> %150, %154
  %156 = add nuw i64 %149, 4
  %157 = icmp eq i64 %156, %145
  br i1 %157, label %158, label %148, !llvm.loop !328

158:                                              ; preds = %148
  %159 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %155)
  store i64 %159, ptr %92, align 8, !tbaa !325, !alias.scope !326, !noalias !321
  %160 = icmp eq i64 %100, %145
  br i1 %160, label %164, label %161

161:                                              ; preds = %102, %96, %139, %158
  %162 = phi i64 [ 0, %96 ], [ 0, %102 ], [ %137, %139 ], [ %159, %158 ]
  %163 = phi ptr [ %90, %96 ], [ %90, %102 ], [ %140, %139 ], [ %146, %158 ]
  br label %176

164:                                              ; preds = %176, %135, %158, %89
  %165 = phi i64 [ 0, %89 ], [ %159, %158 ], [ %137, %135 ], [ %182, %176 ]
  %166 = add nsw i64 %165, 1
  %167 = sdiv i64 %166, 2
  store i64 %167, ptr %92, align 8, !tbaa !325
  %168 = shl i64 %167, 3
  %169 = add i64 %168, 8
  %170 = tail call noalias ptr @malloc(i64 noundef %169) #64
  store ptr %170, ptr %61, align 8, !tbaa !320
  %171 = icmp eq ptr %170, null
  br i1 %171, label %185, label %172

172:                                              ; preds = %164
  %173 = icmp sgt i64 %165, 0
  br i1 %173, label %174, label %197

174:                                              ; preds = %172
  %175 = tail call i64 @llvm.smax.i64(i64 %167, i64 1)
  br label %186

176:                                              ; preds = %161, %176
  %177 = phi i64 [ %182, %176 ], [ %162, %161 ]
  %178 = phi ptr [ %183, %176 ], [ %163, %161 ]
  %179 = load i8, ptr %178, align 1, !tbaa !19
  %180 = icmp eq i8 %179, 9
  %181 = zext i1 %180 to i64
  %182 = add nuw nsw i64 %177, %181
  store i64 %182, ptr %92, align 8, !tbaa !325
  %183 = getelementptr inbounds nuw i8, ptr %178, i64 1
  %184 = icmp ult ptr %183, %94
  br i1 %184, label %176, label %164, !llvm.loop !329

185:                                              ; preds = %164
  tail call fastcc void @out_of_memory() #58
  unreachable

186:                                              ; preds = %174, %186
  %187 = phi i64 [ %195, %186 ], [ 0, %174 ]
  %188 = phi ptr [ %194, %186 ], [ %90, %174 ]
  %189 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %188, i32 noundef 9) #62
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 1
  %191 = getelementptr inbounds nuw ptr, ptr %170, i64 %187
  store ptr %190, ptr %191, align 8, !tbaa !15
  %192 = tail call i64 @strcspn(ptr noundef nonnull %190, ptr noundef nonnull @.str.81) #62
  %193 = getelementptr inbounds nuw i8, ptr %190, i64 %192
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 1
  %195 = add nuw nsw i64 %187, 1
  %196 = icmp eq i64 %195, %175
  br i1 %196, label %197, label %186, !llvm.loop !330

197:                                              ; preds = %186, %172, %68, %18
  ret ptr %10
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #32 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @write(i32 noundef %1, ptr noundef nonnull @.str.10, i64 noundef 1) #45
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #61
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @pause() #45
  br label %5
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #38

declare i32 @pause() local_unnamed_addr #39

; Function Attrs: nofree nounwind
declare i32 @fork() local_unnamed_addr #8

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #39

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #52

; Function Attrs: nounwind
declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #37

; Function Attrs: nofree nounwind
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #8

declare i32 @waitpid(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #39

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #43 {
  %3 = alloca [64 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = load <64 x i8>, ptr %1, align 1, !tbaa !19
  %5 = shufflevector <64 x i8> %4, <64 x i8> poison, <16 x i32> <i32 0, i32 4, i32 8, i32 12, i32 16, i32 20, i32 24, i32 28, i32 32, i32 36, i32 40, i32 44, i32 48, i32 52, i32 56, i32 60>
  %6 = shufflevector <64 x i8> %4, <64 x i8> poison, <16 x i32> <i32 1, i32 5, i32 9, i32 13, i32 17, i32 21, i32 25, i32 29, i32 33, i32 37, i32 41, i32 45, i32 49, i32 53, i32 57, i32 61>
  %7 = shufflevector <64 x i8> %4, <64 x i8> poison, <16 x i32> <i32 2, i32 6, i32 10, i32 14, i32 18, i32 22, i32 26, i32 30, i32 34, i32 38, i32 42, i32 46, i32 50, i32 54, i32 58, i32 62>
  %8 = shufflevector <64 x i8> %4, <64 x i8> poison, <16 x i32> <i32 3, i32 7, i32 11, i32 15, i32 19, i32 23, i32 27, i32 31, i32 35, i32 39, i32 43, i32 47, i32 51, i32 55, i32 59, i32 63>
  %9 = zext <16 x i8> %5 to <16 x i32>
  %10 = shl nuw <16 x i32> %9, splat (i32 24)
  %11 = zext <16 x i8> %6 to <16 x i32>
  %12 = shl nuw nsw <16 x i32> %11, splat (i32 16)
  %13 = or disjoint <16 x i32> %12, %10
  %14 = zext <16 x i8> %7 to <16 x i32>
  %15 = shl nuw nsw <16 x i32> %14, splat (i32 8)
  %16 = or disjoint <16 x i32> %13, %15
  %17 = zext <16 x i8> %8 to <16 x i32>
  %18 = or disjoint <16 x i32> %16, %17
  store <16 x i32> %18, ptr %3, align 4, !tbaa !6
  br label %35

19:                                               ; preds = %35
  %20 = load i32, ptr %0, align 4, !tbaa !6
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %24 = load i32, ptr %23, align 4, !tbaa !6
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %26 = load i32, ptr %25, align 4, !tbaa !6
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %28 = load i32, ptr %27, align 4, !tbaa !6
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %30 = load i32, ptr %29, align 4, !tbaa !6
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %32 = load i32, ptr %31, align 4, !tbaa !6
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %34 = load i32, ptr %33, align 4, !tbaa !6
  br label %70

35:                                               ; preds = %2, %35
  %36 = phi i64 [ %59, %35 ], [ 16, %2 ]
  %37 = getelementptr i32, ptr %3, i64 %36
  %38 = getelementptr i8, ptr %37, i64 -60
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = tail call i32 @llvm.fshl.i32(i32 %39, i32 %39, i32 25)
  %41 = tail call i32 @llvm.fshl.i32(i32 %39, i32 %39, i32 14)
  %42 = xor i32 %40, %41
  %43 = lshr i32 %39, 3
  %44 = xor i32 %42, %43
  %45 = getelementptr i8, ptr %37, i64 -8
  %46 = load i32, ptr %45, align 4, !tbaa !6
  %47 = tail call i32 @llvm.fshl.i32(i32 %46, i32 %46, i32 15)
  %48 = tail call i32 @llvm.fshl.i32(i32 %46, i32 %46, i32 13)
  %49 = xor i32 %47, %48
  %50 = lshr i32 %46, 10
  %51 = xor i32 %49, %50
  %52 = getelementptr i8, ptr %37, i64 -64
  %53 = load i32, ptr %52, align 4, !tbaa !6
  %54 = add i32 %44, %53
  %55 = getelementptr i8, ptr %37, i64 -28
  %56 = load i32, ptr %55, align 4, !tbaa !6
  %57 = add i32 %54, %56
  %58 = add i32 %57, %51
  store i32 %58, ptr %37, align 4, !tbaa !6
  %59 = add nuw nsw i64 %36, 1
  %60 = icmp eq i64 %59, 64
  br i1 %60, label %19, label %35, !llvm.loop !331

61:                                               ; preds = %70
  %62 = add i32 %108, %20
  store i32 %62, ptr %0, align 4, !tbaa !6
  %63 = add i32 %79, %22
  store i32 %63, ptr %21, align 4, !tbaa !6
  %64 = add i32 %78, %24
  store i32 %64, ptr %23, align 4, !tbaa !6
  %65 = add i32 %77, %26
  store i32 %65, ptr %25, align 4, !tbaa !6
  %66 = add i32 %107, %28
  store i32 %66, ptr %27, align 4, !tbaa !6
  %67 = add i32 %75, %30
  store i32 %67, ptr %29, align 4, !tbaa !6
  %68 = add i32 %74, %32
  store i32 %68, ptr %31, align 4, !tbaa !6
  %69 = add i32 %73, %34
  store i32 %69, ptr %33, align 4, !tbaa !6
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void

70:                                               ; preds = %19, %70
  %71 = phi i64 [ 0, %19 ], [ %109, %70 ]
  %72 = phi i32 [ %34, %19 ], [ %73, %70 ]
  %73 = phi i32 [ %32, %19 ], [ %74, %70 ]
  %74 = phi i32 [ %30, %19 ], [ %75, %70 ]
  %75 = phi i32 [ %28, %19 ], [ %107, %70 ]
  %76 = phi i32 [ %26, %19 ], [ %77, %70 ]
  %77 = phi i32 [ %24, %19 ], [ %78, %70 ]
  %78 = phi i32 [ %22, %19 ], [ %79, %70 ]
  %79 = phi i32 [ %20, %19 ], [ %108, %70 ]
  %80 = tail call i32 @llvm.fshl.i32(i32 %75, i32 %75, i32 26)
  %81 = tail call i32 @llvm.fshl.i32(i32 %75, i32 %75, i32 21)
  %82 = xor i32 %80, %81
  %83 = tail call i32 @llvm.fshl.i32(i32 %75, i32 %75, i32 7)
  %84 = xor i32 %82, %83
  %85 = add i32 %72, %84
  %86 = and i32 %74, %75
  %87 = xor i32 %75, -1
  %88 = and i32 %73, %87
  %89 = or i32 %88, %86
  %90 = add i32 %85, %89
  %91 = getelementptr inbounds nuw i32, ptr @SHA_ROUNDS, i64 %71
  %92 = load i32, ptr %91, align 4, !tbaa !6
  %93 = add i32 %90, %92
  %94 = getelementptr inbounds nuw i32, ptr %3, i64 %71
  %95 = load i32, ptr %94, align 4, !tbaa !6
  %96 = add i32 %93, %95
  %97 = tail call i32 @llvm.fshl.i32(i32 %79, i32 %79, i32 30)
  %98 = tail call i32 @llvm.fshl.i32(i32 %79, i32 %79, i32 19)
  %99 = xor i32 %97, %98
  %100 = tail call i32 @llvm.fshl.i32(i32 %79, i32 %79, i32 10)
  %101 = xor i32 %99, %100
  %102 = xor i32 %77, %78
  %103 = and i32 %102, %79
  %104 = and i32 %77, %78
  %105 = xor i32 %103, %104
  %106 = add i32 %105, %101
  %107 = add i32 %96, %76
  %108 = add i32 %106, %96
  %109 = add nuw nsw i64 %71, 1
  %110 = icmp eq i64 %109, 64
  br i1 %110, label %61, label %70, !llvm.loop !332
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #43 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !268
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
  %19 = load i64, ptr %9, align 8, !tbaa !270
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !270
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !270
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !271

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %30

29:                                               ; preds = %4
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 16 %5, ptr align 1 %2, i64 %3, i1 false)
  br label %30

30:                                               ; preds = %29, %28
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %32 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %33 = load <16 x i8>, ptr %31, align 16, !tbaa !19
  %34 = xor <16 x i8> %32, splat (i8 54)
  %35 = xor <16 x i8> %33, splat (i8 54)
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %38 = load <16 x i8>, ptr %36, align 16, !tbaa !19
  %39 = load <16 x i8>, ptr %37, align 16, !tbaa !19
  %40 = xor <16 x i8> %38, splat (i8 54)
  %41 = xor <16 x i8> %39, splat (i8 54)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 0, ptr %42, align 8
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %34, ptr %43, align 8
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %35, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %40, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %41, ptr %46, align 8
  store <2 x i64> splat (i64 64), ptr %42, align 8, !tbaa !20
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %43)
  store i64 0, ptr %42, align 8, !tbaa !270
  %47 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %48 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %49 = load <16 x i8>, ptr %47, align 16, !tbaa !19
  %50 = xor <16 x i8> %48, splat (i8 92)
  %51 = xor <16 x i8> %49, splat (i8 92)
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %54 = load <16 x i8>, ptr %52, align 16, !tbaa !19
  %55 = load <16 x i8>, ptr %53, align 16, !tbaa !19
  %56 = xor <16 x i8> %54, splat (i8 92)
  %57 = xor <16 x i8> %55, splat (i8 92)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store i64 0, ptr %58, align 8
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %50, ptr %59, align 8
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %51, ptr %60, align 8
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %56, ptr %61, align 8
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %57, ptr %62, align 8
  store <2 x i64> splat (i64 64), ptr %58, align 8, !tbaa !20
  tail call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %59)
  store i64 0, ptr %58, align 8, !tbaa !270
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #53

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #54

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #55

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #54

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #54

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v16i8(<16 x i8>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v8i8(<8 x i8>) #55

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.ctpop.v2i64(<2 x i64>) #54

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #55

attributes #0 = { noinline nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind returns_twice "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold noinline noreturn nounwind optsize uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { noreturn nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree noreturn nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { cold nofree noinline noreturn nounwind optsize uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #16 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nosync nounwind willreturn memory(none) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { cold noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { cold nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { nofree "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { nofree nounwind memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { nounwind }
attributes #46 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #47 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) }
attributes #48 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #49 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #50 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #51 = { nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #52 = { noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #53 = { nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #54 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #55 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #56 = { nofree nounwind }
attributes #57 = { nounwind returns_twice }
attributes #58 = { cold noreturn }
attributes #59 = { noreturn nounwind }
attributes #60 = { cold }
attributes #61 = { cold noreturn nounwind }
attributes #62 = { nounwind willreturn memory(read) }
attributes #63 = { nounwind willreturn memory(none) }
attributes #64 = { nounwind allocsize(0) }
attributes #65 = { nounwind allocsize(1) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}
!llvm.errno.tbaa = !{!6}

!0 = !{i32 7, !"Dwarf Version", i32 4}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 4}
!5 = !{!"clang version 22.1.8"}
!6 = !{!7, !7, i64 0}
!7 = !{!"int", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
!10 = !{!11, !11, i64 0}
!11 = !{!"p1 _ZTS3Try", !12, i64 0}
!12 = !{!"any pointer", !8, i64 0}
!13 = !{!14, !11, i64 0}
!14 = !{!"Try", !11, i64 0, !8, i64 8}
!15 = !{!16, !16, i64 0}
!16 = !{!"p1 omnipotent char", !12, i64 0}
!17 = !{!18, !18, i64 0}
!18 = !{!"p1 _ZTS8_IO_FILE", !12, i64 0}
!19 = !{!8, !8, i64 0}
!20 = !{!21, !21, i64 0}
!21 = !{!"long", !8, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"any p2 pointer", !12, i64 0}
!24 = !{!12, !12, i64 0}
!25 = !{!26, !12, i64 0}
!26 = !{!"", !12, i64 0, !7, i64 8, !21, i64 16}
!27 = !{!26, !21, i64 16}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!31, !31, i64 0}
!31 = !{!"p1 long", !12, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"p1 _ZTS5Block", !12, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"p2 _ZTS5Block", !23, i64 0}
!36 = !{!37, !37, i64 0}
!37 = !{!"short", !8, i64 0}
!38 = distinct !{!38, !29}
!39 = !{!40, !40, i64 0}
!40 = !{!"_Bool", !8, i64 0}
!41 = !{!42, !16, i64 56}
!42 = !{!"Block", !33, i64 0, !21, i64 8, !21, i64 16, !21, i64 24, !21, i64 32, !21, i64 40, !40, i64 48, !16, i64 56}
!43 = !{i8 0, i8 2}
!44 = !{!45, !16, i64 0}
!45 = !{!"Run", !16, i64 0, !16, i64 8, !33, i64 16, !33, i64 24, !46, i64 32}
!46 = !{!"p1 _ZTS4Cell", !12, i64 0}
!47 = !{!45, !16, i64 8}
!48 = distinct !{!48, !29}
!49 = distinct !{!49, !29, !50, !51}
!50 = !{!"llvm.loop.isvectorized", i32 1}
!51 = !{!"llvm.loop.unroll.runtime.disable"}
!52 = distinct !{!52, !29, !51, !50}
!53 = distinct !{!53, !29, !50, !51}
!54 = distinct !{!54, !29, !51, !50}
!55 = distinct !{!55, !29}
!56 = !{i64 0, i64 8, !24, i64 8, i64 8, !24, i64 16, i64 8, !24, i64 24, i64 4, !6, i64 28, i64 4, !6}
!57 = distinct !{!57, !29}
!58 = distinct !{!58, !29}
!59 = distinct !{!59, !29, !50, !51}
!60 = distinct !{!60, !29, !51, !50}
!61 = distinct !{!61, !29}
!62 = distinct !{!62, !29}
!63 = !{!64, !16, i64 0}
!64 = !{!"Known", !16, i64 0, !21, i64 8, !40, i64 16}
!65 = !{!66}
!66 = distinct !{!66, !67, !"about: argument 0"}
!67 = distinct !{!67, !"about"}
!68 = !{i64 0, i64 8, !15, i64 8, i64 8, !20, i64 16, i64 1, !39}
!69 = !{!64, !21, i64 8}
!70 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!71 = !{!64, !40, i64 16}
!72 = !{}
!73 = !{!74}
!74 = distinct !{!74, !75, !"about: argument 0"}
!75 = distinct !{!75, !"about"}
!76 = distinct !{!76, !29}
!77 = distinct !{!77, !29}
!78 = !{!79}
!79 = distinct !{!79, !80, !"about: argument 0"}
!80 = distinct !{!80, !"about"}
!81 = distinct !{!81, !29}
!82 = distinct !{!82, !29}
!83 = distinct !{!83, !29}
!84 = !{!85}
!85 = distinct !{!85, !86, !"about: argument 0"}
!86 = distinct !{!86, !"about"}
!87 = distinct !{!87, !29, !50, !51}
!88 = !{!"branch_weights", i32 8, i32 24}
!89 = distinct !{!89, !29, !50, !51}
!90 = distinct !{!90, !29, !51, !50}
!91 = !{!92}
!92 = distinct !{!92, !93, !"about: argument 0"}
!93 = distinct !{!93, !"about"}
!94 = distinct !{!94, !29, !50, !51}
!95 = distinct !{!95, !29, !50, !51}
!96 = distinct !{!96, !29, !51, !50}
!97 = distinct !{!97, !29}
!98 = distinct !{!98, !29}
!99 = distinct !{!99, !29}
!100 = distinct !{!100, !29}
!101 = distinct !{!101, !29}
!102 = distinct !{!102, !29}
!103 = distinct !{!103, !29}
!104 = distinct !{!104, !29}
!105 = distinct !{!105, !29}
!106 = distinct !{!106, !29}
!107 = distinct !{!107, !29}
!108 = !{!109, !109, i64 0}
!109 = !{!"double", !8, i64 0}
!110 = !{!111, !112, i64 24}
!111 = !{!"List", !12, i64 0, !112, i64 8, !112, i64 16, !112, i64 24}
!112 = !{!"long long", !8, i64 0}
!113 = !{!111, !12, i64 0}
!114 = !{!111, !112, i64 16}
!115 = !{!111, !112, i64 8}
!116 = !{!"branch_weights", i32 1, i32 4000, i32 1}
!117 = !{!"branch_weights", i32 4000000, i32 4001}
!118 = !{!112, !112, i64 0}
!119 = distinct !{!119, !29}
!120 = distinct !{!120, !29}
!121 = distinct !{!121, !29}
!122 = distinct !{!122, !29}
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
!133 = distinct !{!133, !29}
!134 = distinct !{!134, !29}
!135 = distinct !{!135, !29}
!136 = !{!137, !21, i64 0}
!137 = !{!"Sorted", !21, i64 0, !21, i64 8}
!138 = !{i64 0, i64 8, !20, i64 8, i64 8, !20}
!139 = distinct !{!139, !29}
!140 = distinct !{!140, !29}
!141 = distinct !{!141, !29}
!142 = distinct !{!142, !29}
!143 = distinct !{!143, !29}
!144 = distinct !{!144, !29}
!145 = distinct !{!145, !29}
!146 = !{!137, !21, i64 8}
!147 = distinct !{!147, !29}
!148 = distinct !{!148, !29}
!149 = distinct !{!149, !29}
!150 = distinct !{!150, !29}
!151 = distinct !{!151, !29}
!152 = distinct !{!152, !29}
!153 = distinct !{!153, !29}
!154 = distinct !{!154, !29}
!155 = distinct !{!155, !29}
!156 = distinct !{!156, !29}
!157 = distinct !{!157, !29}
!158 = distinct !{!158, !29, !50, !51}
!159 = distinct !{!159, !29, !50, !51}
!160 = distinct !{!160, !29, !51, !50}
!161 = !{!162}
!162 = distinct !{!162, !163, !"about: argument 0"}
!163 = distinct !{!163, !"about"}
!164 = distinct !{!164, !29}
!165 = distinct !{!165, !29}
!166 = distinct !{!166, !29}
!167 = distinct !{!167, !29}
!168 = distinct !{!168, !29}
!169 = distinct !{!169, !29}
!170 = distinct !{!170, !29}
!171 = !{!172}
!172 = distinct !{!172, !173, !"about: argument 0"}
!173 = distinct !{!173, !"about"}
!174 = distinct !{!174, !29}
!175 = distinct !{!175, !29}
!176 = distinct !{!176, !29}
!177 = !{!178, !40, i64 28}
!178 = !{!"Map", !179, i64 0, !180, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !40, i64 28, !40, i64 29}
!179 = !{!"p1 _ZTS5Entry", !12, i64 0}
!180 = !{!"p1 int", !12, i64 0}
!181 = !{!178, !40, i64 29}
!182 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!183 = distinct !{!183, !29}
!184 = !{!178, !179, i64 0}
!185 = !{!178, !7, i64 20}
!186 = !{!178, !7, i64 24}
!187 = !{!178, !7, i64 16}
!188 = distinct !{!188, !29}
!189 = !{!178, !180, i64 8}
!190 = distinct !{!190, !29}
!191 = !{!192, !21, i64 0}
!192 = !{!"Entry", !21, i64 0, !21, i64 8}
!193 = distinct !{!193, !29}
!194 = distinct !{!194, !29}
!195 = distinct !{!195, !29}
!196 = distinct !{!196, !29}
!197 = !{!192, !21, i64 8}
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
!210 = distinct !{!210, !29}
!211 = distinct !{!211, !29, !50, !51}
!212 = !{!"branch_weights", i32 4, i32 28}
!213 = distinct !{!213, !29, !50, !51}
!214 = distinct !{!214, !29, !51, !50}
!215 = distinct !{!215, !29}
!216 = distinct !{!216, !29}
!217 = distinct !{!217, !29, !218}
!218 = !{!"llvm.loop.peeled.count", i32 1}
!219 = distinct !{!219, !29}
!220 = distinct !{!220, !29}
!221 = !{!222, !21, i64 0}
!222 = !{!"Pair", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20}
!223 = !{!222, !21, i64 8}
!224 = !{!222, !7, i64 16}
!225 = !{!222, !7, i64 20}
!226 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 4, !6, i64 20, i64 4, !6}
!227 = !{!228, !228, i64 0}
!228 = !{!"p2 omnipotent char", !23, i64 0}
!229 = distinct !{!229, !29}
!230 = distinct !{!230, !29}
!231 = distinct !{!231, !29}
!232 = distinct !{!232, !29}
!233 = distinct !{!233, !29}
!234 = distinct !{!234, !29, !50, !51}
!235 = distinct !{!235, !29, !51, !50}
!236 = distinct !{!236, !29}
!237 = !{!238, !7, i64 16}
!238 = !{!"stat", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !21, i64 32, !21, i64 40, !21, i64 48, !7, i64 56, !7, i64 60, !21, i64 64, !239, i64 72, !239, i64 88, !239, i64 104, !8, i64 120}
!239 = !{!"timespec", !21, i64 0, !21, i64 8}
!240 = distinct !{!240, !29}
!241 = distinct !{!241, !29}
!242 = distinct !{!242, !29}
!243 = distinct !{!243, !29}
!244 = distinct !{!244, !29}
!245 = distinct !{!245, !29}
!246 = distinct !{!246, !29}
!247 = distinct !{!247, !29}
!248 = distinct !{!248, !29}
!249 = !{!250, !12, i64 0}
!250 = !{!"Launch", !12, i64 0, !7, i64 8, !228, i64 16, !7, i64 24}
!251 = !{!250, !7, i64 8}
!252 = !{!250, !228, i64 16}
!253 = !{!250, !7, i64 24}
!254 = distinct !{!254, !29}
!255 = distinct !{!255, !29}
!256 = !{!239, !21, i64 0}
!257 = !{!239, !21, i64 8}
!258 = distinct !{!258, !29}
!259 = !{!260, !7, i64 20}
!260 = !{!"tm", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !7, i64 32, !21, i64 40, !16, i64 48}
!261 = !{!260, !7, i64 16}
!262 = !{!260, !7, i64 12}
!263 = !{!260, !7, i64 8}
!264 = !{!260, !7, i64 4}
!265 = !{!260, !7, i64 0}
!266 = distinct !{!266, !29}
!267 = distinct !{!267, !29}
!268 = !{!269, !21, i64 104}
!269 = !{!"Sha", !8, i64 0, !8, i64 32, !21, i64 96, !21, i64 104}
!270 = !{!269, !21, i64 96}
!271 = distinct !{!271, !29}
!272 = distinct !{!272, !29}
!273 = distinct !{!273, !29}
!274 = distinct !{!274, !29, !50, !51}
!275 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !20, i64 104, i64 8, !20}
!276 = distinct !{!276, !29}
!277 = distinct !{!277, !29}
!278 = !{!45, !46, i64 32}
!279 = !{!45, !33, i64 16}
!280 = !{!281, !46, i64 0}
!281 = !{!"Cell", !46, i64 0}
!282 = !{!42, !21, i64 40}
!283 = !{!42, !21, i64 24}
!284 = !{!45, !33, i64 24}
!285 = !{!42, !33, i64 0}
!286 = !{!42, !21, i64 8}
!287 = !{!42, !40, i64 48}
!288 = !{!42, !21, i64 16}
!289 = !{!290, !16, i64 0}
!290 = !{!"", !16, i64 0, !21, i64 8}
!291 = !{!290, !21, i64 8}
!292 = distinct !{!292, !29}
!293 = distinct !{!293, !29}
!294 = distinct !{!294, !29, !50, !51}
!295 = distinct !{!295, !29, !51, !50}
!296 = !{!42, !21, i64 32}
!297 = distinct !{!297, !29}
!298 = distinct !{!298, !29}
!299 = distinct !{!299, !29}
!300 = distinct !{!300, !29}
!301 = distinct !{!301, !29}
!302 = distinct !{!302, !29}
!303 = distinct !{!303, !29}
!304 = distinct !{!304, !29}
!305 = distinct !{!305, !29, !50, !51}
!306 = distinct !{!306, !29}
!307 = distinct !{!307, !29}
!308 = distinct !{!308, !29, !51, !50}
!309 = distinct !{!309, !29}
!310 = distinct !{!310, !29}
!311 = distinct !{!311, !29}
!312 = distinct !{!312, !29, !50, !51}
!313 = distinct !{!313, !29, !51, !50}
!314 = distinct !{!314, !29}
!315 = !{!316, !16, i64 0}
!316 = !{!"Fields", !16, i64 0, !16, i64 8, !228, i64 16, !21, i64 24, !21, i64 32}
!317 = !{!316, !16, i64 8}
!318 = !{!316, !21, i64 32}
!319 = distinct !{!319, !29}
!320 = !{!316, !228, i64 16}
!321 = !{!322}
!322 = distinct !{!322, !323}
!323 = distinct !{!323, !"LVerDomain"}
!324 = distinct !{!324, !29, !50, !51}
!325 = !{!316, !21, i64 24}
!326 = !{!327}
!327 = distinct !{!327, !323}
!328 = distinct !{!328, !29, !50, !51}
!329 = distinct !{!329, !29, !50}
!330 = distinct !{!330, !29}
!331 = distinct !{!331, !29}
!332 = distinct !{!332, !29}

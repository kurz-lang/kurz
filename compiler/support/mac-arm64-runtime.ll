; translated from runtime.c 503632674
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx13.0.0-unknown"

%struct.List = type { ptr, i64, i64, i64 }
%struct.sigaction = type { %union.__sigaction_u, i32, i32 }
%union.__sigaction_u = type { ptr }
%struct.Run = type { ptr, ptr, ptr, ptr, ptr }
%struct.Known = type { ptr, i64, i8 }
%struct.Fields = type { ptr, ptr, ptr, i64 }
%struct.Try = type { ptr, [48 x i32] }
%struct.__darwin_sigaltstack = type { ptr, i64, i32 }
%struct.Block = type { ptr, i64, i64, i64, i64, i64, i8, ptr }
%struct.Sorted = type { i64, i64 }
%struct.Map = type { ptr, ptr, i32, i32, i32, i8, i8 }
%struct.Entry = type { i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct.stat = type { i32, i16, i16, i64, i32, i32, i32, %struct.timespec, %struct.timespec, %struct.timespec, %struct.timespec, i64, i64, i32, i32, i32, i32, [2 x i64] }
%struct.timespec = type { i64, i64 }
%struct._opaque_pthread_attr_t = type { i64, [56 x i8] }
%struct.Launch = type { ptr, i32, ptr, i32 }
%struct.tm = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i64, ptr }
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
@__stdoutp = external local_unnamed_addr global ptr, align 8
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@__stderrp = external local_unnamed_addr global ptr, align 8
@.str.5 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.6 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.7 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.8 = private unnamed_addr constant [33 x i8] c"cannot shift by a number below 0\00", align 1
@.str.9 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 8
@.str.10 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@single = internal constant [128 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] c"\01\00", [2 x i8] c"\02\00", [2 x i8] c"\03\00", [2 x i8] c"\04\00", [2 x i8] c"\05\00", [2 x i8] c"\06\00", [2 x i8] c"\07\00", [2 x i8] c"\08\00", [2 x i8] c"\09\00", [2 x i8] c"\0A\00", [2 x i8] c"\0B\00", [2 x i8] c"\0C\00", [2 x i8] c"\0D\00", [2 x i8] c"\0E\00", [2 x i8] c"\0F\00", [2 x i8] c"\10\00", [2 x i8] c"\11\00", [2 x i8] c"\12\00", [2 x i8] c"\13\00", [2 x i8] c"\14\00", [2 x i8] c"\15\00", [2 x i8] c"\16\00", [2 x i8] c"\17\00", [2 x i8] c"\18\00", [2 x i8] c"\19\00", [2 x i8] c"\1A\00", [2 x i8] c"\1B\00", [2 x i8] c"\1C\00", [2 x i8] c"\1D\00", [2 x i8] c"\1E\00", [2 x i8] c"\1F\00", [2 x i8] c" \00", [2 x i8] c"!\00", [2 x i8] c"\22\00", [2 x i8] c"#\00", [2 x i8] c"$\00", [2 x i8] c"%\00", [2 x i8] c"&\00", [2 x i8] c"'\00", [2 x i8] c"(\00", [2 x i8] c")\00", [2 x i8] c"*\00", [2 x i8] c"+\00", [2 x i8] c",\00", [2 x i8] c"-\00", [2 x i8] c".\00", [2 x i8] c"/\00", [2 x i8] c"0\00", [2 x i8] c"1\00", [2 x i8] c"2\00", [2 x i8] c"3\00", [2 x i8] c"4\00", [2 x i8] c"5\00", [2 x i8] c"6\00", [2 x i8] c"7\00", [2 x i8] c"8\00", [2 x i8] c"9\00", [2 x i8] c":\00", [2 x i8] c";\00", [2 x i8] c"<\00", [2 x i8] c"=\00", [2 x i8] c">\00", [2 x i8] c"?\00", [2 x i8] c"@\00", [2 x i8] c"A\00", [2 x i8] c"B\00", [2 x i8] c"C\00", [2 x i8] c"D\00", [2 x i8] c"E\00", [2 x i8] c"F\00", [2 x i8] c"G\00", [2 x i8] c"H\00", [2 x i8] c"I\00", [2 x i8] c"J\00", [2 x i8] c"K\00", [2 x i8] c"L\00", [2 x i8] c"M\00", [2 x i8] c"N\00", [2 x i8] c"O\00", [2 x i8] c"P\00", [2 x i8] c"Q\00", [2 x i8] c"R\00", [2 x i8] c"S\00", [2 x i8] c"T\00", [2 x i8] c"U\00", [2 x i8] c"V\00", [2 x i8] c"W\00", [2 x i8] c"X\00", [2 x i8] c"Y\00", [2 x i8] c"Z\00", [2 x i8] c"[\00", [2 x i8] c"\\\00", [2 x i8] c"]\00", [2 x i8] c"^\00", [2 x i8] c"_\00", [2 x i8] c"`\00", [2 x i8] c"a\00", [2 x i8] c"b\00", [2 x i8] c"c\00", [2 x i8] c"d\00", [2 x i8] c"e\00", [2 x i8] c"f\00", [2 x i8] c"g\00", [2 x i8] c"h\00", [2 x i8] c"i\00", [2 x i8] c"j\00", [2 x i8] c"k\00", [2 x i8] c"l\00", [2 x i8] c"m\00", [2 x i8] c"n\00", [2 x i8] c"o\00", [2 x i8] c"p\00", [2 x i8] c"q\00", [2 x i8] c"r\00", [2 x i8] c"s\00", [2 x i8] c"t\00", [2 x i8] c"u\00", [2 x i8] c"v\00", [2 x i8] c"w\00", [2 x i8] c"x\00", [2 x i8] c"y\00", [2 x i8] c"z\00", [2 x i8] c"{\00", [2 x i8] c"|\00", [2 x i8] c"}\00", [2 x i8] c"~\00", [2 x i8] c"\7F\00"], align 1
@.str.11 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.12 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@.str.13 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.14 = private unnamed_addr constant [47 x i8] c"this list is empty, so it has no smallest item\00", align 1
@.str.15 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.16 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.17 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@.str.18 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.19 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.20 = private unnamed_addr constant [2 x i8] c" \00", align 1
@empty_lists = internal constant [4 x %struct.List] [%struct.List zeroinitializer, %struct.List { ptr null, i64 0, i64 0, i64 1 }, %struct.List { ptr null, i64 0, i64 0, i64 2 }, %struct.List { ptr null, i64 0, i64 0, i64 3 }], align 8
@.str.21 = private unnamed_addr constant [7 x i8] c"{text:\00", align 1
@.str.22 = private unnamed_addr constant [17 x i8] c"there is no key \00", align 1
@.str.23 = private unnamed_addr constant [70 x i8] c" in this map; .get(key, other) gives another value when it is missing\00", align 1
@.str.24 = private unnamed_addr constant [34 x i8] c"chunks needs a size of at least 1\00", align 1
@model_shapes = internal unnamed_addr global ptr null, align 8
@.str.25 = private unnamed_addr constant [28 x i8] c"the program ended with exit\00", align 1
@.str.26 = private unnamed_addr constant [43 x i8] c"the input ended before an answer was given\00", align 1
@.str.27 = private unnamed_addr constant [28 x i8] c"Please enter a whole number\00", align 1
@.str.28 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.29 = private unnamed_addr constant [13 x i8] c"cannot read \00", align 1
@.str.30 = private unnamed_addr constant [4 x i8] c"\EF\BB\BF\00", align 1
@.str.31 = private unnamed_addr constant [20 x i8] c" is not a text file\00", align 1
@.str.32 = private unnamed_addr constant [51 x i8] c" has a row with more values than there are columns\00", align 1
@.str.33 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.34 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.str.35 = private unnamed_addr constant [39 x i8] c"a byte is a number from 0 to 255, not \00", align 1
@.str.36 = private unnamed_addr constant [14 x i8] c" at position \00", align 1
@.str.37 = private unnamed_addr constant [14 x i8] c"cannot write \00", align 1
@argument_count = internal unnamed_addr global i32 0, align 4
@argument_values = internal unnamed_addr global ptr null, align 8
@stack_base = internal unnamed_addr global ptr null, align 8
@test_pipe = internal global [2 x i32] zeroinitializer, align 4
@.str.38 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.39 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.40 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@.str.41 = private unnamed_addr constant [21 x i8] c"/usr/share/zoneinfo/\00", align 1
@.str.42 = private unnamed_addr constant [25 x i8] c"/usr/share/lib/zoneinfo/\00", align 1
@.str.43 = private unnamed_addr constant [15 x i8] c"/etc/zoneinfo/\00", align 1
@.str.44 = private unnamed_addr constant [3 x i8] c"..\00", align 1
@.str.46 = private unnamed_addr constant [3 x i8] c"TZ\00", align 1
@.str.48 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.49 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.50 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.51 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.52 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.53 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.54 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.55 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.56 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@.str.57 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.58 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.59 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [30 x i16] [i16 16, i16 24, i16 32, i16 40, i16 48, i16 56, i16 64, i16 72, i16 80, i16 96, i16 112, i16 128, i16 144, i16 168, i16 200, i16 240, i16 272, i16 336, i16 400, i16 528, i16 656, i16 784, i16 936, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 2
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 1
@__const.watch_stack.action = private unnamed_addr constant %struct.sigaction { %union.__sigaction_u zeroinitializer, i32 0, i32 65 }, align 8
@stack_low = internal unnamed_addr global ptr null, align 8
@.str.60 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.61 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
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
@known = internal unnamed_addr global [16 x %struct.Known] zeroinitializer, align 8
@first_free = internal unnamed_addr global i64 0, align 8
@ready = internal unnamed_addr global i64 0, align 8
@.str.62 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@.str.63 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.64 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.65 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.66 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@empty_maps = internal constant [4 x { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] }] [{ ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } zeroinitializer, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 0, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 0, i8 1, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 1, [2 x i8] zeroinitializer }], align 8
@.str.68 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.69 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.70 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.71 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.72 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.73 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.74 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.75 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.76 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.77 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 8
@.str.78 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.79 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.80 = private unnamed_addr constant [2 x i8] c")\00", align 1
@fields_of.found_before = internal unnamed_addr global [64 x %struct.Fields] zeroinitializer, align 8
@.str.81 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@.str.82 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.83 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.84 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.85 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.86 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@__stdinp = external local_unnamed_addr global ptr, align 8
@.str.87 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 4
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 4
@.str.88 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.89 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.90 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.91 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.92 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.93 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #53
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #41
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %11
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: returns_twice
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
define internal void @rt_fail_status(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #5 {
  %4 = add i64 %0, -600
  %5 = icmp ult i64 %4, -200
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #54
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !15
  %8 = load ptr, ptr @trying, align 8, !tbaa !10
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  tail call void @_longjmp(ptr noundef nonnull %9, i32 noundef 1) #55
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr @test_name, align 8, !tbaa !15
  %12 = icmp eq ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %10
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #54
  unreachable

14:                                               ; preds = %10
  %15 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %18 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.4, ptr noundef %17) #41
  %19 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %20 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %19) #41
  %21 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %22 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %21) #41
  %23 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %24 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %23) #41
  %25 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %26 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %25) #41
  call void @_Exit(i32 noundef 1) #56
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #54
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #41
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %8, ptr noundef nonnull align 1 %1, i64 noundef %5, i1 noundef false) #41
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_missing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.3)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #54
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #41
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: noreturn
declare void @_longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.83, ptr noundef %4) #41
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %7) #41
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @memcmp(ptr nonnull dereferenceable(4) %3, ptr nonnull dereferenceable(4) @.str.84, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.69, ptr @.str.20
  %14 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %15 = call i32 @"\01_fputs"(ptr noundef nonnull %13, ptr noundef %14) #41
  %16 = call i32 @memcmp(ptr nonnull dereferenceable(4) %3, ptr nonnull dereferenceable(4) @.str.84, i64 4)
  %17 = icmp eq i32 %16, 0
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %21 = call i32 @"\01_fputs"(ptr noundef nonnull %19, ptr noundef %20) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %22

22:                                               ; preds = %10, %2
  %23 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %24 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %23) #41
  %25 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %26 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %25) #41
  %27 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %28 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %27) #41
  %29 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %30 = call i32 @fflush(ptr noundef %29)
  %31 = load i64, ptr @failed, align 8, !tbaa !20
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr @failed, align 8, !tbaa !20
  call fastcc void @end_test()
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @fflush(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_place(ptr noundef nonnull %0, i32 noundef %1) unnamed_addr #9 {
  %3 = load ptr, ptr @file_names, align 8, !tbaa !15
  %4 = icmp eq ptr %3, null
  br i1 %4, label %32, label %5

5:                                                ; preds = %2
  %6 = load i8, ptr %3, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %24, label %8

8:                                                ; preds = %5, %17
  %9 = phi i32 [ %19, %17 ], [ 0, %5 ]
  %10 = phi ptr [ %11, %17 ], [ @.str.10, %5 ]
  %11 = phi ptr [ %21, %17 ], [ %3, %5 ]
  %12 = phi i32 [ %15, %17 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #41
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.57)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #41
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !19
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
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.58, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.59, i32 noundef %1)
  br label %34

34:                                               ; preds = %32, %29
  ret void
}

declare i32 @"\01_fputs"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree noreturn
declare void @_Exit(i32 noundef) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define internal void @rt_start() local_unnamed_addr #6 {
  tail call fastcc void @find_stack()
  %1 = load i64, ptr @root_count, align 8, !tbaa !22
  %2 = icmp eq i64 %1, 4096
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  tail call fastcc void @out_of_memory() #54
  unreachable

4:                                                ; preds = %0
  %5 = add i64 %1, 1
  store i64 %5, ptr @root_count, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw ptr, ptr @roots, i64 %1
  store ptr @problem, ptr %6, align 8, !tbaa !24
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @find_stack() unnamed_addr #6 {
  %1 = alloca %struct.__darwin_sigaltstack, align 8
  %2 = alloca %struct.sigaction, align 8
  %3 = tail call ptr @pthread_self() #41
  %4 = tail call ptr @pthread_get_stackaddr_np(ptr noundef %3) #41
  store ptr %4, ptr @stack_base, align 8, !tbaa !15
  %5 = tail call ptr @pthread_self() #41
  %6 = tail call i64 @pthread_get_stacksize_np(ptr noundef %5) #41
  %7 = sub i64 0, %6
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %9 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #57
  store ptr %9, ptr %1, align 8, !tbaa !26
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i64 65536, ptr %10, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store <2 x i32> zeroinitializer, ptr %11, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) @__const.watch_stack.action, i64 16, i1 false)
  store ptr %8, ptr @stack_low, align 8, !tbaa !15
  %12 = icmp eq ptr %9, null
  br i1 %12, label %20, label %13

13:                                               ; preds = %0
  %14 = call i32 @"\01_sigaltstack"(ptr noundef nonnull %1, ptr noundef null) #41
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %20

16:                                               ; preds = %13
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 0, ptr %17, align 8, !tbaa !29
  %18 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #41
  %19 = call i32 @sigaction(i32 noundef 10, ptr noundef nonnull %2, ptr noundef null) #41
  br label %20

20:                                               ; preds = %0, %13, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  br label %50

21:                                               ; preds = %50
  %22 = load ptr, ptr @heap, align 8, !tbaa !15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %49

24:                                               ; preds = %21
  store i64 16777216, ptr @heap_units, align 8, !tbaa !22
  br label %26

25:                                               ; preds = %34
  call fastcc void @out_of_memory() #54
  unreachable

26:                                               ; preds = %34, %24
  %27 = phi i64 [ 16777216, %24 ], [ %36, %34 ]
  %28 = mul nuw nsw i64 %27, 66121
  %29 = add nuw nsw i64 %28, 65536
  %30 = call ptr @"\01_mmap"(ptr noundef null, i64 noundef range(i64 541728768, 1109326364673) %29, i32 noundef 0, i32 noundef 4162, i32 noundef -1, i64 noundef 0) #41
  %31 = ptrtoint ptr %30 to i64
  %32 = add i64 %31, -1
  %33 = icmp ult i64 %32, -2
  br i1 %33, label %38, label %34

34:                                               ; preds = %26
  %35 = load i64, ptr @heap_units, align 8, !tbaa !22
  %36 = lshr i64 %35, 1
  store i64 %36, ptr @heap_units, align 8, !tbaa !22
  %37 = icmp ult i64 %35, 16384
  br i1 %37, label %25, label %26, !llvm.loop !31

38:                                               ; preds = %26
  %39 = add i64 %31, 65535
  %40 = and i64 %39, -65536
  %41 = inttoptr i64 %40 to ptr
  store ptr %41, ptr @heap, align 8, !tbaa !15
  %42 = load i64, ptr @heap_units, align 8, !tbaa !22
  %43 = shl nuw nsw i64 %42, 16
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 %43
  store ptr %44, ptr @marks, align 8, !tbaa !33
  %45 = shl nuw nsw i64 %42, 9
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 %45
  store ptr %46, ptr @blocks, align 8, !tbaa !35
  %47 = getelementptr inbounds nuw %struct.Block, ptr %46, i64 %42
  store ptr %47, ptr @table, align 8, !tbaa !37
  %48 = getelementptr inbounds nuw ptr, ptr %47, i64 %42
  store ptr %48, ptr @usable, align 8, !tbaa !15
  br label %49

49:                                               ; preds = %21, %38
  ret void

50:                                               ; preds = %20, %50
  %51 = phi i64 [ 0, %20 ], [ %59, %50 ]
  %52 = phi i64 [ 0, %20 ], [ %62, %50 ]
  %53 = shl nuw nsw i64 %52, 3
  %54 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %51
  %55 = load i16, ptr %54, align 2, !tbaa !39
  %56 = zext i16 %55 to i64
  %57 = icmp samesign ugt i64 %53, %56
  %58 = zext i1 %57 to i64
  %59 = add i64 %51, %58
  %60 = trunc i64 %59 to i8
  %61 = getelementptr inbounds nuw i8, ptr @class_of, i64 %52
  store i8 %60, ptr %61, align 1, !tbaa !19
  %62 = add nuw nsw i64 %52, 1
  %63 = icmp eq i64 %62, 1033
  br i1 %63, label %21, label %50, !llvm.loop !41
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #54
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !22
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_end() local_unnamed_addr #9 {
  %1 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_add(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.sadd.with.overflow.i64(i64, i64) #12

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_sub(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.ssub.with.overflow.i64(i64, i64) #12

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_mul(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #12

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_left(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
  unreachable

17:                                               ; preds = %11, %6
  ret i64 %9
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_right(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #54
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: noinline nounwind uwtable
define internal ptr @rt_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = shl i64 %0, 3
  %4 = icmp ne i64 %1, 0
  %5 = tail call fastcc ptr @exact_object(i64 noundef %3, i1 noundef zeroext %4)
  ret ptr %5
}

; Function Attrs: inlinehint nounwind uwtable
define internal fastcc ptr @exact_object(i64 noundef %0, i1 noundef zeroext %1) unnamed_addr #13 {
  %3 = alloca i8, align 1
  %4 = load i64, ptr @allocated, align 8, !tbaa !22
  %5 = load i64, ptr @next_collection, align 8, !tbaa !22
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %8

8:                                                ; preds = %7, %2
  %9 = icmp ugt i64 %0, 8256
  br i1 %9, label %10, label %45

10:                                               ; preds = %8
  %11 = load i64, ptr @allocated, align 8, !tbaa !22
  %12 = add i64 %11, %0
  store i64 %12, ptr @allocated, align 8, !tbaa !22
  %13 = zext i1 %1 to i8
  %14 = add i64 %0, 67583
  %15 = lshr i64 %14, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %16 = call fastcc ptr @take_units(i64 noundef %15, ptr noundef %3)
  %17 = load ptr, ptr @blocks, align 8, !tbaa !35
  %18 = ptrtoint ptr %16 to i64
  %19 = ptrtoint ptr %17 to i64
  %20 = sub i64 %18, %19
  %21 = lshr exact i64 %20, 6
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %16, i8 0, i64 16, i1 false)
  store i64 %0, ptr %22, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 1, ptr %23, align 8, !tbaa !22
  %24 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store i64 %15, ptr %24, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 40
  store i64 0, ptr %25, align 8, !tbaa !22
  %26 = getelementptr inbounds nuw i8, ptr %16, i64 48
  store i8 %13, ptr %26, align 8, !tbaa !42
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 49
  %28 = getelementptr inbounds nuw i8, ptr %16, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %27, i8 0, i64 7, i1 false)
  %29 = load ptr, ptr @marks, align 8, !tbaa !33
  %30 = getelementptr inbounds i64, ptr %29, i64 %20
  store i64 0, ptr %30, align 8, !tbaa !20
  %31 = load ptr, ptr @heap, align 8, !tbaa !15
  %32 = shl i64 %20, 10
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 %32
  %34 = mul i64 %21, 320
  %35 = and i64 %34, 1984
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 %35
  store ptr %36, ptr %28, align 8, !tbaa !44
  %37 = xor i1 %1, true
  %38 = load i8, ptr %3, align 1, !range !46
  %39 = trunc nuw i8 %38 to i1
  %40 = select i1 %37, i1 true, i1 %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %36, i8 noundef 0, i64 noundef range(i64 8257, 0) %0, i1 noundef false) #41
  %42 = load ptr, ptr %28, align 8, !tbaa !44
  br label %43

43:                                               ; preds = %10, %41
  %44 = phi ptr [ %42, %41 ], [ %36, %10 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %70

45:                                               ; preds = %8
  %46 = add nuw nsw i64 %0, 7
  %47 = lshr i64 %46, 3
  %48 = getelementptr inbounds nuw i8, ptr @class_of, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = zext i8 %49 to i64
  %51 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %50
  %52 = load i16, ptr %51, align 2, !tbaa !39
  %53 = zext i16 %52 to i64
  %54 = load i64, ptr @allocated, align 8, !tbaa !22
  %55 = add i64 %54, %53
  store i64 %55, ptr @allocated, align 8, !tbaa !22
  %56 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %50
  %57 = zext i1 %1 to i64
  %58 = getelementptr inbounds nuw %struct.Run, ptr %56, i64 %57
  %59 = load ptr, ptr %58, align 8, !tbaa !47
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !50
  %62 = icmp ult ptr %59, %61
  br i1 %62, label %63, label %65

63:                                               ; preds = %45
  %64 = getelementptr inbounds nuw i8, ptr %59, i64 %53
  store ptr %64, ptr %58, align 8, !tbaa !47
  br label %67

65:                                               ; preds = %45
  %66 = tail call fastcc ptr @next_cell(ptr noundef nonnull %58, i64 noundef %53, i1 noundef zeroext %1)
  br label %67

67:                                               ; preds = %65, %63
  %68 = phi ptr [ %59, %63 ], [ %66, %65 ]
  br i1 %1, label %69, label %70

69:                                               ; preds = %67
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %68, i8 noundef 0, i64 noundef %53, i1 noundef false) #41
  br label %70

70:                                               ; preds = %67, %69, %43
  %71 = phi ptr [ %44, %43 ], [ %68, %69 ], [ %68, %67 ]
  ret ptr %71
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #5 {
  %1 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %4 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.62, ptr noundef %3) #41
  tail call void @_Exit(i32 noundef 1) #56
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @rt_alloc(i64 noundef %0, i1 noundef zeroext %1) unnamed_addr #0 {
  %3 = add i64 %0, 1
  %4 = tail call fastcc ptr @exact_object(i64 noundef %3, i1 noundef zeroext %1)
  ret ptr %4
}

; Function Attrs: nocallback nofree nounwind memory(argmem: readwrite)
declare ptr @__memcpy_chk(ptr noalias noundef writeonly, ptr noalias noundef readonly captures(none), i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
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
  br i1 %17, label %18, label %6, !llvm.loop !51

18:                                               ; preds = %6
  %19 = icmp slt i64 %0, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %18
  store i8 45, ptr %3, align 1, !tbaa !19
  br label %21

21:                                               ; preds = %20, %18
  %22 = phi ptr [ %5, %20 ], [ %3, %18 ]
  %23 = phi i64 [ 1, %20 ], [ 0, %18 ]
  %24 = icmp eq i64 %15, 0
  br i1 %24, label %67, label %25

25:                                               ; preds = %21
  %26 = icmp ult i64 %15, 64
  br i1 %26, label %55, label %27

27:                                               ; preds = %25
  %28 = and i64 %15, -64
  %29 = or disjoint i64 %23, %28
  %30 = and i64 %15, 63
  br label %31

31:                                               ; preds = %31, %27
  %32 = phi i64 [ 0, %27 ], [ %51, %31 ]
  %33 = sub i64 %7, %32
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 %33
  %35 = getelementptr inbounds i8, ptr %34, i64 -15
  %36 = getelementptr inbounds i8, ptr %34, i64 -31
  %37 = getelementptr inbounds i8, ptr %34, i64 -47
  %38 = getelementptr inbounds i8, ptr %34, i64 -63
  %39 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %40 = load <16 x i8>, ptr %36, align 1, !tbaa !19
  %41 = load <16 x i8>, ptr %37, align 1, !tbaa !19
  %42 = load <16 x i8>, ptr %38, align 1, !tbaa !19
  %43 = shufflevector <16 x i8> %39, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %44 = shufflevector <16 x i8> %40, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %45 = shufflevector <16 x i8> %41, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %46 = shufflevector <16 x i8> %42, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %47 = getelementptr inbounds nuw i8, ptr %22, i64 %32
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 48
  store <16 x i8> %43, ptr %47, align 1, !tbaa !19
  store <16 x i8> %44, ptr %48, align 1, !tbaa !19
  store <16 x i8> %45, ptr %49, align 1, !tbaa !19
  store <16 x i8> %46, ptr %50, align 1, !tbaa !19
  %51 = add nuw i64 %32, 64
  %52 = icmp eq i64 %51, %28
  br i1 %52, label %53, label %31, !llvm.loop !52

53:                                               ; preds = %31
  %54 = icmp eq i64 %15, %28
  br i1 %54, label %67, label %55

55:                                               ; preds = %25, %53
  %56 = phi i64 [ %23, %25 ], [ %29, %53 ]
  %57 = phi i64 [ %15, %25 ], [ %30, %53 ]
  br label %58

58:                                               ; preds = %55, %58
  %59 = phi i64 [ %64, %58 ], [ %56, %55 ]
  %60 = phi i64 [ %61, %58 ], [ %57, %55 ]
  %61 = add i64 %60, -1
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !19
  %64 = add i64 %59, 1
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 %59
  store i8 %63, ptr %65, align 1, !tbaa !19
  %66 = icmp eq i64 %61, 0
  br i1 %66, label %67, label %58, !llvm.loop !55

67:                                               ; preds = %58, %53, %21
  %68 = phi i64 [ %23, %21 ], [ %29, %53 ], [ %64, %58 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %69 = add i64 %68, 1
  %70 = tail call fastcc ptr @rt_alloc(i64 noundef %69, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %70, ptr noundef nonnull readonly align 1 %3, i64 noundef %68, i1 noundef false) #41
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 %68
  store i8 0, ptr %71, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %70
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #41
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %5, ptr noundef nonnull readonly align 1 %2, i64 noundef %3, i1 noundef false) #41
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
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
  br i1 %14, label %19, label %110

15:                                               ; preds = %140, %2
  %16 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 15, double noundef %1)
  %17 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #41
  %18 = fcmp oeq double %17, %1
  br i1 %18, label %155, label %148

19:                                               ; preds = %140, %134, %128, %122, %116, %110, %10
  %20 = phi i64 [ 1, %10 ], [ 10, %110 ], [ 100, %116 ], [ 1000, %122 ], [ 10000, %128 ], [ 100000, %134 ], [ 1000000, %140 ]
  %21 = phi i64 [ %12, %10 ], [ %112, %110 ], [ %118, %116 ], [ %124, %122 ], [ %130, %128 ], [ %136, %134 ], [ %142, %140 ]
  br i1 %4, label %22, label %24

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1
  store i8 45, ptr %0, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %22, %19
  %25 = phi ptr [ %23, %22 ], [ %0, %19 ]
  %26 = freeze i64 %21
  %27 = sdiv i64 %26, %20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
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
  br i1 %40, label %41, label %29, !llvm.loop !51

41:                                               ; preds = %29
  %42 = icmp slt i64 %27, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %41
  store i8 45, ptr %25, align 1, !tbaa !19
  br label %44

44:                                               ; preds = %43, %41
  %45 = phi i64 [ 1, %43 ], [ 0, %41 ]
  %46 = icmp eq i64 %38, 0
  br i1 %46, label %90, label %47

47:                                               ; preds = %44
  %48 = icmp ult i64 %38, 64
  br i1 %48, label %78, label %49

49:                                               ; preds = %47
  %50 = and i64 %38, -64
  %51 = or disjoint i64 %45, %50
  %52 = and i64 %38, 63
  %53 = getelementptr inbounds nuw i8, ptr %25, i64 %45
  br label %54

54:                                               ; preds = %54, %49
  %55 = phi i64 [ 0, %49 ], [ %74, %54 ]
  %56 = sub i64 %30, %55
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 %56
  %58 = getelementptr inbounds i8, ptr %57, i64 -15
  %59 = getelementptr inbounds i8, ptr %57, i64 -31
  %60 = getelementptr inbounds i8, ptr %57, i64 -47
  %61 = getelementptr inbounds i8, ptr %57, i64 -63
  %62 = load <16 x i8>, ptr %58, align 1, !tbaa !19
  %63 = load <16 x i8>, ptr %59, align 1, !tbaa !19
  %64 = load <16 x i8>, ptr %60, align 1, !tbaa !19
  %65 = load <16 x i8>, ptr %61, align 1, !tbaa !19
  %66 = shufflevector <16 x i8> %62, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %67 = shufflevector <16 x i8> %63, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %68 = shufflevector <16 x i8> %64, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %69 = shufflevector <16 x i8> %65, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %70 = getelementptr inbounds nuw i8, ptr %53, i64 %55
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %70, i64 32
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 48
  store <16 x i8> %66, ptr %70, align 1, !tbaa !19
  store <16 x i8> %67, ptr %71, align 1, !tbaa !19
  store <16 x i8> %68, ptr %72, align 1, !tbaa !19
  store <16 x i8> %69, ptr %73, align 1, !tbaa !19
  %74 = add nuw i64 %55, 64
  %75 = icmp eq i64 %74, %50
  br i1 %75, label %76, label %54, !llvm.loop !56

76:                                               ; preds = %54
  %77 = icmp eq i64 %38, %50
  br i1 %77, label %90, label %78

78:                                               ; preds = %47, %76
  %79 = phi i64 [ %45, %47 ], [ %51, %76 ]
  %80 = phi i64 [ %38, %47 ], [ %52, %76 ]
  br label %81

81:                                               ; preds = %78, %81
  %82 = phi i64 [ %87, %81 ], [ %79, %78 ]
  %83 = phi i64 [ %84, %81 ], [ %80, %78 ]
  %84 = add i64 %83, -1
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 %84
  %86 = load i8, ptr %85, align 1, !tbaa !19
  %87 = add i64 %82, 1
  %88 = getelementptr inbounds nuw i8, ptr %25, i64 %82
  store i8 %86, ptr %88, align 1, !tbaa !19
  %89 = icmp eq i64 %84, 0
  br i1 %89, label %90, label %81, !llvm.loop !57

90:                                               ; preds = %81, %76, %44
  %91 = phi i64 [ %45, %44 ], [ %51, %76 ], [ %87, %81 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  %92 = getelementptr inbounds nuw i8, ptr %25, i64 %91
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 1
  store i8 46, ptr %92, align 1, !tbaa !19
  %94 = mul i64 %27, %20
  %95 = sub i64 %26, %94
  br i1 %14, label %96, label %98

96:                                               ; preds = %90
  %97 = getelementptr inbounds nuw i8, ptr %92, i64 2
  store i8 48, ptr %93, align 1, !tbaa !19
  br label %146

98:                                               ; preds = %90, %98
  %99 = phi i64 [ %101, %98 ], [ %20, %90 ]
  %100 = phi ptr [ %107, %98 ], [ %93, %90 ]
  %101 = sdiv i64 %99, 10
  %102 = sdiv i64 %95, %101
  %103 = trunc i64 %102 to i32
  %104 = srem i32 %103, 10
  %105 = trunc nsw i32 %104 to i8
  %106 = add nsw i8 %105, 48
  %107 = getelementptr inbounds nuw i8, ptr %100, i64 1
  store i8 %106, ptr %100, align 1, !tbaa !19
  %108 = add nsw i64 %101, 9
  %109 = icmp ult i64 %108, 19
  br i1 %109, label %146, label %98, !llvm.loop !58

110:                                              ; preds = %10
  %111 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+01, double 5.000000e-01)
  %112 = fptosi double %111 to i64
  %113 = sitofp i64 %112 to double
  %114 = fdiv double %113, 1.000000e+01
  %115 = fcmp une double %114, %6
  br i1 %115, label %116, label %19

116:                                              ; preds = %110
  %117 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+02, double 5.000000e-01)
  %118 = fptosi double %117 to i64
  %119 = sitofp i64 %118 to double
  %120 = fdiv double %119, 1.000000e+02
  %121 = fcmp une double %120, %6
  br i1 %121, label %122, label %19

122:                                              ; preds = %116
  %123 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+03, double 5.000000e-01)
  %124 = fptosi double %123 to i64
  %125 = sitofp i64 %124 to double
  %126 = fdiv double %125, 1.000000e+03
  %127 = fcmp une double %126, %6
  br i1 %127, label %128, label %19

128:                                              ; preds = %122
  %129 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+04, double 5.000000e-01)
  %130 = fptosi double %129 to i64
  %131 = sitofp i64 %130 to double
  %132 = fdiv double %131, 1.000000e+04
  %133 = fcmp une double %132, %6
  br i1 %133, label %134, label %19

134:                                              ; preds = %128
  %135 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+05, double 5.000000e-01)
  %136 = fptosi double %135 to i64
  %137 = sitofp i64 %136 to double
  %138 = fdiv double %137, 1.000000e+05
  %139 = fcmp une double %138, %6
  br i1 %139, label %140, label %19

140:                                              ; preds = %134
  %141 = tail call double @llvm.fmuladd.f64(double %6, double 1.000000e+06, double 5.000000e-01)
  %142 = fptosi double %141 to i64
  %143 = sitofp i64 %142 to double
  %144 = fdiv double %143, 1.000000e+06
  %145 = fcmp une double %144, %6
  br i1 %145, label %15, label %19

146:                                              ; preds = %98, %96
  %147 = phi ptr [ %97, %96 ], [ %107, %98 ]
  store i8 0, ptr %147, align 1, !tbaa !19
  br label %164

148:                                              ; preds = %15
  %149 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 16, double noundef %1)
  %150 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #41
  %151 = fcmp oeq double %150, %1
  br i1 %151, label %155, label %152

152:                                              ; preds = %148
  %153 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 17, double noundef %1)
  %154 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #41
  br label %155

155:                                              ; preds = %152, %148, %15
  %156 = tail call double @llvm.fabs.f64(double %1)
  %157 = fcmp ueq double %156, 0x7FF0000000000000
  br i1 %157, label %164, label %158

158:                                              ; preds = %155
  %159 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.64) #41
  %160 = icmp eq ptr %159, null
  br i1 %160, label %161, label %164

161:                                              ; preds = %158
  %162 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %163 = getelementptr inbounds i8, ptr %0, i64 %162
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %163, ptr noundef nonnull align 1 dereferenceable(3) @.str.65, i64 3, i1 false)
  br label %164

164:                                              ; preds = %146, %155, %158, %161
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

; Function Attrs: nofree nounwind uwtable
define internal i32 @write_text(ptr noundef %0, i64 noundef range(i64 -2147483647, 2147483648) %1, ptr noundef %2, ...) unnamed_addr #9 {
  %4 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8, !tbaa !15
  %6 = call i32 @vsnprintf(ptr %0, i64 %1, ptr %2, ptr %5)
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i32 %6
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_pad(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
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
  br i1 %18, label %6, label %9, !llvm.loop !59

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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %28 = add i64 %27, %20
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  %31 = select i1 %21, i8 48, i8 32
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %30, i8 noundef %31, i64 noundef %26, i1 noundef false) #41
  %32 = getelementptr inbounds i8, ptr %30, i64 %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %32, ptr noundef nonnull align 1 %0, i64 noundef %27, i1 noundef false) #41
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
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %38, i8 noundef 32, i64 noundef %39, i1 noundef false) #41
  %40 = getelementptr inbounds nuw i8, ptr %30, i64 %28
  store i8 0, ptr %40, align 1, !tbaa !19
  br label %41

41:                                               ; preds = %6, %37
  %42 = phi ptr [ %30, %37 ], [ %0, %6 ]
  ret ptr %42
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [20 x i8], align 1
  %5 = alloca [512 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %6 = icmp sgt i64 %0, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  store i8 0, ptr %5, align 1, !tbaa !19
  br label %116

8:                                                ; preds = %21
  %9 = icmp ult i64 %23, 513
  br i1 %9, label %28, label %26

10:                                               ; preds = %3, %21
  %11 = phi i64 [ %23, %21 ], [ 1, %3 ]
  %12 = phi i64 [ %24, %21 ], [ 0, %3 ]
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 116
  br i1 %15, label %16, label %21

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i64, ptr %2, i64 %12
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #41
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !60

26:                                               ; preds = %8
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %8, %26
  %29 = phi ptr [ %27, %26 ], [ %5, %8 ]
  br label %32

30:                                               ; preds = %111
  store i8 0, ptr %113, align 1, !tbaa !19
  %31 = icmp eq ptr %29, %5
  br i1 %31, label %116, label %124

32:                                               ; preds = %28, %111
  %33 = phi i64 [ %114, %111 ], [ 0, %28 ]
  %34 = phi ptr [ %113, %111 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 %33
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = getelementptr inbounds nuw i64, ptr %2, i64 %33
  switch i8 %36, label %107 [
    i8 105, label %38
    i8 102, label %104
  ]

38:                                               ; preds = %32
  %39 = load i64, ptr %37, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %40 = call i64 @llvm.abs.i64(i64 %39, i1 false)
  br label %41

41:                                               ; preds = %41, %38
  %42 = phi i64 [ 0, %38 ], [ %50, %41 ]
  %43 = phi i64 [ %40, %38 ], [ %45, %41 ]
  %44 = freeze i64 %43
  %45 = udiv i64 %44, 10
  %46 = mul i64 %45, 10
  %47 = sub i64 %44, %46
  %48 = trunc nuw nsw i64 %47 to i8
  %49 = or disjoint i8 %48, 48
  %50 = add i64 %42, 1
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 %42
  store i8 %49, ptr %51, align 1, !tbaa !19
  %52 = icmp ult i64 %43, 10
  br i1 %52, label %53, label %41, !llvm.loop !51

53:                                               ; preds = %41
  %54 = icmp slt i64 %39, 0
  br i1 %54, label %55, label %56

55:                                               ; preds = %53
  store i8 45, ptr %34, align 1, !tbaa !19
  br label %56

56:                                               ; preds = %55, %53
  %57 = phi i64 [ 1, %55 ], [ 0, %53 ]
  %58 = icmp eq i64 %50, 0
  br i1 %58, label %102, label %59

59:                                               ; preds = %56
  %60 = icmp ult i64 %50, 64
  br i1 %60, label %90, label %61

61:                                               ; preds = %59
  %62 = and i64 %50, -64
  %63 = or disjoint i64 %57, %62
  %64 = and i64 %50, 63
  %65 = getelementptr inbounds nuw i8, ptr %34, i64 %57
  br label %66

66:                                               ; preds = %66, %61
  %67 = phi i64 [ 0, %61 ], [ %86, %66 ]
  %68 = sub i64 %42, %67
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 %68
  %70 = getelementptr inbounds i8, ptr %69, i64 -15
  %71 = getelementptr inbounds i8, ptr %69, i64 -31
  %72 = getelementptr inbounds i8, ptr %69, i64 -47
  %73 = getelementptr inbounds i8, ptr %69, i64 -63
  %74 = load <16 x i8>, ptr %70, align 1, !tbaa !19
  %75 = load <16 x i8>, ptr %71, align 1, !tbaa !19
  %76 = load <16 x i8>, ptr %72, align 1, !tbaa !19
  %77 = load <16 x i8>, ptr %73, align 1, !tbaa !19
  %78 = shufflevector <16 x i8> %74, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %79 = shufflevector <16 x i8> %75, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %80 = shufflevector <16 x i8> %76, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %81 = shufflevector <16 x i8> %77, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %82 = getelementptr inbounds nuw i8, ptr %65, i64 %67
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 16
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 32
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 48
  store <16 x i8> %78, ptr %82, align 1, !tbaa !19
  store <16 x i8> %79, ptr %83, align 1, !tbaa !19
  store <16 x i8> %80, ptr %84, align 1, !tbaa !19
  store <16 x i8> %81, ptr %85, align 1, !tbaa !19
  %86 = add nuw i64 %67, 64
  %87 = icmp eq i64 %86, %62
  br i1 %87, label %88, label %66, !llvm.loop !61

88:                                               ; preds = %66
  %89 = icmp eq i64 %50, %62
  br i1 %89, label %102, label %90

90:                                               ; preds = %59, %88
  %91 = phi i64 [ %57, %59 ], [ %63, %88 ]
  %92 = phi i64 [ %50, %59 ], [ %64, %88 ]
  br label %93

93:                                               ; preds = %90, %93
  %94 = phi i64 [ %99, %93 ], [ %91, %90 ]
  %95 = phi i64 [ %96, %93 ], [ %92, %90 ]
  %96 = add i64 %95, -1
  %97 = getelementptr inbounds nuw i8, ptr %4, i64 %96
  %98 = load i8, ptr %97, align 1, !tbaa !19
  %99 = add i64 %94, 1
  %100 = getelementptr inbounds nuw i8, ptr %34, i64 %94
  store i8 %98, ptr %100, align 1, !tbaa !19
  %101 = icmp eq i64 %96, 0
  br i1 %101, label %102, label %93, !llvm.loop !62

102:                                              ; preds = %93, %88, %56
  %103 = phi i64 [ %57, %56 ], [ %63, %88 ], [ %99, %93 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %111

104:                                              ; preds = %32
  %105 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %105)
  %106 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #41
  br label %111

107:                                              ; preds = %32
  %108 = load i64, ptr %37, align 8, !tbaa !20
  %109 = inttoptr i64 %108 to ptr
  %110 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %109) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %34, ptr noundef nonnull align 1 %109, i64 noundef %110, i1 noundef false) #41
  br label %111

111:                                              ; preds = %102, %107, %104
  %112 = phi i64 [ %103, %102 ], [ %110, %107 ], [ %106, %104 ]
  %113 = getelementptr inbounds nuw i8, ptr %34, i64 %112
  %114 = add nuw nsw i64 %33, 1
  %115 = icmp eq i64 %114, %0
  br i1 %115, label %30, label %32, !llvm.loop !63

116:                                              ; preds = %7, %30
  %117 = phi ptr [ %5, %7 ], [ %113, %30 ]
  %118 = ptrtoint ptr %117 to i64
  %119 = ptrtoint ptr %5 to i64
  %120 = sub i64 %118, %119
  %121 = add i64 %120, 1
  %122 = call fastcc ptr @rt_alloc(i64 noundef %121, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %122, ptr noundef nonnull readonly align 1 %5, i64 noundef %120, i1 noundef false) #41
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 %120
  store i8 0, ptr %123, align 1, !tbaa !19
  br label %124

124:                                              ; preds = %30, %116
  %125 = phi ptr [ %122, %116 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret ptr %125
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %23

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #54
  unreachable

11:                                               ; preds = %7
  %12 = mul i64 %3, %1
  %13 = add i64 %12, 1
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext false)
  br label %17

15:                                               ; preds = %17
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %12
  store i8 0, ptr %16, align 1, !tbaa !19
  br label %23

17:                                               ; preds = %11, %17
  %18 = phi i64 [ %21, %17 ], [ 0, %11 ]
  %19 = mul i64 %18, %3
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 %19
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %20, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #41
  %21 = add nuw nsw i64 %18, 1
  %22 = icmp eq i64 %21, %1
  br i1 %22, label %15, label %17, !llvm.loop !64

23:                                               ; preds = %2, %15
  %24 = phi ptr [ %14, %15 ], [ @.str.10, %2 ]
  ret ptr %24
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #17 {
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
define internal i64 @rt_text_length(ptr noundef %0) local_unnamed_addr #18 {
  %2 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %3 = ptrtoint ptr %0 to i64
  %4 = lshr i64 %3, 4
  %5 = and i64 %4, 15
  %6 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %5
  %7 = load ptr, ptr %6, align 8, !tbaa !65, !noalias !67
  %8 = icmp eq ptr %7, %0
  br i1 %8, label %9, label %10

9:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !70
  br label %11

10:                                               ; preds = %1
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %2, ptr noundef %0)
  br label %11

11:                                               ; preds = %9, %10
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !71
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret i64 %13
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = ptrtoint ptr %0 to i64
  %6 = lshr i64 %5, 4
  %7 = and i64 %6, 15
  %8 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %7
  %9 = load ptr, ptr %8, align 8, !tbaa !65, !noalias !72
  %10 = icmp eq ptr %9, %0
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %8, i64 24, i1 false), !tbaa.struct !70
  br label %13

12:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %0)
  br label %13

13:                                               ; preds = %11, %12
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !71
  %16 = icmp slt i64 %1, 0
  %17 = select i1 %16, i64 %15, i64 0
  %18 = add nsw i64 %17, %1
  %19 = icmp ult i64 %18, %15
  br i1 %19, label %21, label %20

20:                                               ; preds = %13
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %15, i32 noundef %2) #54
  unreachable

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %23 = load i8, ptr %22, align 8, !tbaa !75, !range !46, !noundef !76
  %24 = trunc nuw i8 %23 to i1
  br i1 %24, label %25, label %27

25:                                               ; preds = %21
  %26 = getelementptr inbounds i8, ptr %0, i64 %18
  br label %44

27:                                               ; preds = %21
  %28 = icmp sgt i64 %18, 0
  br i1 %28, label %29, label %44

29:                                               ; preds = %27
  %30 = load i8, ptr %0, align 1, !tbaa !19
  br label %33

31:                                               ; preds = %39
  %32 = icmp samesign ugt i64 %35, 1
  br i1 %32, label %33, label %47, !llvm.loop !77

33:                                               ; preds = %31, %29
  %34 = phi i8 [ %42, %31 ], [ %30, %29 ]
  %35 = phi i64 [ %37, %31 ], [ %18, %29 ]
  %36 = phi ptr [ %41, %31 ], [ %0, %29 ]
  %37 = add nsw i64 %35, -1
  %38 = icmp eq i8 %34, 0
  br i1 %38, label %44, label %39

39:                                               ; preds = %33, %39
  %40 = phi ptr [ %41, %39 ], [ %36, %33 ]
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 1
  %42 = load i8, ptr %41, align 1, !tbaa !19
  %43 = icmp slt i8 %42, -64
  br i1 %43, label %39, label %31, !llvm.loop !78

44:                                               ; preds = %33, %25, %27
  %45 = phi ptr [ %26, %25 ], [ %0, %27 ], [ %36, %33 ]
  %46 = load i8, ptr %45, align 1, !tbaa !19
  br label %47

47:                                               ; preds = %31, %44
  %48 = phi i8 [ %46, %44 ], [ %42, %31 ]
  %49 = phi ptr [ %45, %44 ], [ %41, %31 ]
  %50 = icmp sgt i8 %48, -1
  br i1 %50, label %51, label %54

51:                                               ; preds = %47
  %52 = zext nneg i8 %48 to i64
  %53 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %52
  br label %66

54:                                               ; preds = %47, %54
  %55 = phi ptr [ %56, %54 ], [ %49, %47 ]
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 1
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = icmp slt i8 %57, -64
  br i1 %58, label %54, label %59, !llvm.loop !78

59:                                               ; preds = %54
  %60 = ptrtoint ptr %56 to i64
  %61 = ptrtoint ptr %49 to i64
  %62 = sub i64 %60, %61
  %63 = add i64 %62, 1
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef %63, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %64, ptr noundef nonnull readonly align 1 dereferenceable(1) %49, i64 noundef %62, i1 noundef false) #41
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 %62
  store i8 0, ptr %65, align 1, !tbaa !19
  br label %66

66:                                               ; preds = %51, %59
  %67 = phi ptr [ %53, %51 ], [ %64, %59 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret ptr %67
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = ptrtoint ptr %0 to i64
  %6 = lshr i64 %5, 4
  %7 = and i64 %6, 15
  %8 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %7
  %9 = load ptr, ptr %8, align 8, !tbaa !65, !noalias !79
  %10 = icmp eq ptr %9, %0
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %8, i64 24, i1 false), !tbaa.struct !70
  br label %13

12:                                               ; preds = %3
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %0)
  br label %13

13:                                               ; preds = %11, %12
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !71
  %16 = icmp slt i64 %1, 0
  %17 = select i1 %16, i64 %15, i64 0
  %18 = add nsw i64 %17, %1
  %19 = icmp slt i64 %18, 0
  %20 = tail call i64 @llvm.smin.i64(i64 %18, i64 %15)
  %21 = select i1 %19, i64 0, i64 %20
  %22 = icmp slt i64 %2, 0
  %23 = select i1 %22, i64 %15, i64 0
  %24 = add nsw i64 %23, %2
  %25 = icmp slt i64 %24, 0
  %26 = tail call i64 @llvm.smin.i64(i64 %24, i64 %15)
  %27 = select i1 %25, i64 0, i64 %26
  %28 = icmp sgt i64 %27, %21
  br i1 %28, label %29, label %86

29:                                               ; preds = %13
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %31 = load i8, ptr %30, align 8, !tbaa !75, !range !46, !noundef !76
  %32 = trunc nuw i8 %31 to i1
  br i1 %32, label %33, label %45

33:                                               ; preds = %29
  %34 = sub nsw i64 %27, %21
  %35 = icmp eq i64 %34, 1
  %36 = getelementptr inbounds i8, ptr %0, i64 %21
  br i1 %35, label %37, label %41

37:                                               ; preds = %33
  %38 = load i8, ptr %36, align 1, !tbaa !19
  %39 = sext i8 %38 to i64
  %40 = getelementptr inbounds [2 x i8], ptr @single, i64 %39
  br label %86

41:                                               ; preds = %33
  %42 = add i64 %34, 1
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef readonly align 1 %36, i64 noundef %34, i1 noundef false) #41
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %34
  store i8 0, ptr %44, align 1, !tbaa !19
  br label %86

45:                                               ; preds = %29
  %46 = icmp sgt i64 %21, 0
  %47 = load i8, ptr %0, align 1, !tbaa !19
  br i1 %46, label %50, label %61

48:                                               ; preds = %56
  %49 = icmp samesign ugt i64 %52, 1
  br i1 %49, label %50, label %61, !llvm.loop !77

50:                                               ; preds = %45, %48
  %51 = phi i8 [ %59, %48 ], [ %47, %45 ]
  %52 = phi i64 [ %54, %48 ], [ %20, %45 ]
  %53 = phi ptr [ %58, %48 ], [ %0, %45 ]
  %54 = add nsw i64 %52, -1
  %55 = icmp eq i8 %51, 0
  br i1 %55, label %61, label %56

56:                                               ; preds = %50, %56
  %57 = phi ptr [ %58, %56 ], [ %53, %50 ]
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = icmp slt i8 %59, -64
  br i1 %60, label %56, label %48, !llvm.loop !78

61:                                               ; preds = %48, %50, %45
  %62 = phi i8 [ %47, %45 ], [ 0, %50 ], [ %59, %48 ]
  %63 = phi ptr [ %0, %45 ], [ %53, %50 ], [ %58, %48 ]
  %64 = sub nsw i64 %27, %21
  br label %67

65:                                               ; preds = %73
  %66 = icmp samesign ugt i64 %69, 1
  br i1 %66, label %67, label %78, !llvm.loop !77

67:                                               ; preds = %65, %61
  %68 = phi i8 [ %76, %65 ], [ %62, %61 ]
  %69 = phi i64 [ %71, %65 ], [ %64, %61 ]
  %70 = phi ptr [ %75, %65 ], [ %63, %61 ]
  %71 = add nsw i64 %69, -1
  %72 = icmp eq i8 %68, 0
  br i1 %72, label %78, label %73

73:                                               ; preds = %67, %73
  %74 = phi ptr [ %75, %73 ], [ %70, %67 ]
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 1
  %76 = load i8, ptr %75, align 1, !tbaa !19
  %77 = icmp slt i8 %76, -64
  br i1 %77, label %73, label %65, !llvm.loop !78

78:                                               ; preds = %65, %67
  %79 = phi ptr [ %70, %67 ], [ %75, %65 ]
  %80 = ptrtoint ptr %79 to i64
  %81 = ptrtoint ptr %63 to i64
  %82 = sub i64 %80, %81
  %83 = add i64 %82, 1
  %84 = tail call fastcc ptr @rt_alloc(i64 noundef %83, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %84, ptr noundef nonnull readonly align 1 %63, i64 noundef %82, i1 noundef false) #41
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 %82
  store i8 0, ptr %85, align 1, !tbaa !19
  br label %86

86:                                               ; preds = %37, %41, %13, %78
  %87 = phi ptr [ %84, %78 ], [ @.str.10, %13 ], [ %40, %37 ], [ %43, %41 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret ptr %87
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
  %4 = sext i8 %3 to i32
  %5 = icmp eq i8 %3, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #41
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #41
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp ne ptr %15, null
  %17 = zext i1 %16 to i64
  ret i64 %17
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #41
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #41
  %11 = icmp eq i32 %10, 0
  %12 = zext i1 %11 to i64
  br label %13

13:                                               ; preds = %6, %2
  %14 = phi i64 [ 0, %2 ], [ %12, %6 ]
  ret i64 %14
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_before(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
  %4 = sext i8 %3 to i32
  %5 = icmp eq i8 %3, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #41
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #41
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp eq ptr %15, null
  br i1 %16, label %24, label %17

17:                                               ; preds = %14
  %18 = ptrtoint ptr %15 to i64
  %19 = ptrtoint ptr %0 to i64
  %20 = sub i64 %18, %19
  %21 = add i64 %20, 1
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %22, ptr noundef nonnull readonly align 1 %0, i64 noundef %20, i1 noundef false) #41
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %20
  store i8 0, ptr %23, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %14, %17
  %25 = phi ptr [ %22, %17 ], [ %0, %14 ]
  ret ptr %25
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_after(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
  %4 = sext i8 %3 to i32
  %5 = icmp eq i8 %3, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %6
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #41
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #41
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp eq ptr %15, null
  br i1 %16, label %24, label %17

17:                                               ; preds = %14
  %18 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 %18
  %20 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #41
  %21 = add i64 %20, 1
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %22, ptr noundef nonnull readonly align 1 %19, i64 noundef %20, i1 noundef false) #41
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %20
  store i8 0, ptr %23, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %14, %17
  %25 = phi ptr [ %22, %17 ], [ @.str.10, %14 ]
  ret ptr %25
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #19 {
  %3 = ptrtoint ptr %0 to i64
  %4 = alloca %struct.Known, align 8
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %6 = ptrtoint ptr %5 to i64
  %7 = icmp eq ptr %5, null
  br i1 %7, label %86, label %8

8:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %9 = lshr i64 %3, 4
  %10 = and i64 %9, 15
  %11 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %10
  %12 = load ptr, ptr %11, align 8, !tbaa !65, !noalias !82
  %13 = icmp eq ptr %12, %0
  br i1 %13, label %14, label %15

14:                                               ; preds = %8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %11, i64 24, i1 false), !tbaa.struct !70
  br label %16

15:                                               ; preds = %8
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef nonnull %0)
  br label %16

16:                                               ; preds = %14, %15
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %18 = load i8, ptr %17, align 8, !tbaa !75, !range !46, !noundef !76
  %19 = trunc nuw i8 %18 to i1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  br i1 %45, label %46, label %30, !llvm.loop !85

46:                                               ; preds = %30
  %47 = add <16 x i64> %43, %42
  %48 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %47)
  %49 = icmp eq i64 %23, %29
  br i1 %49, label %86, label %50

50:                                               ; preds = %46
  %51 = getelementptr i8, ptr %0, i64 %29
  %52 = icmp eq i64 %28, 0
  br i1 %52, label %72, label %53, !prof !86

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
  br i1 %68, label %69, label %59, !llvm.loop !87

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
  br i1 %85, label %86, label %77, !llvm.loop !88

86:                                               ; preds = %77, %46, %69, %20, %2, %75
  %87 = phi i64 [ %76, %75 ], [ -1, %2 ], [ 0, %20 ], [ %70, %69 ], [ %48, %46 ], [ %83, %77 ]
  ret i64 %87
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #41
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %62, label %7

7:                                                ; preds = %3
  %8 = load i8, ptr %1, align 1, !tbaa !19
  %9 = sext i8 %8 to i32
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
  %19 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %14, i32 noundef %9) #41
  br label %22

20:                                               ; preds = %15, %12
  %21 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %14, ptr noundef nonnull readonly dereferenceable(1) %1) #41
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
  br label %12, !llvm.loop !89

30:                                               ; preds = %25
  %31 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %32 = sub i64 %5, %4
  %33 = mul i64 %32, %13
  %34 = add i64 %33, 1
  %35 = add i64 %34, %31
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef zeroext false)
  br label %37

37:                                               ; preds = %55, %30
  %38 = phi ptr [ %0, %30 ], [ %61, %55 ]
  %39 = phi ptr [ %36, %30 ], [ %60, %55 ]
  %40 = load i8, ptr %1, align 1, !tbaa !19
  %41 = sext i8 %40 to i32
  %42 = icmp eq i8 %40, 0
  br i1 %42, label %48, label %43

43:                                               ; preds = %37
  %44 = load i8, ptr %11, align 1, !tbaa !19
  %45 = icmp eq i8 %44, 0
  br i1 %45, label %46, label %48

46:                                               ; preds = %43
  %47 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %38, i32 noundef %41) #41
  br label %50

48:                                               ; preds = %43, %37
  %49 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %38, ptr noundef nonnull readonly dereferenceable(1) %1) #41
  br label %50

50:                                               ; preds = %46, %48
  %51 = phi ptr [ %47, %46 ], [ %49, %48 ]
  %52 = icmp eq ptr %51, null
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) %38)
  br label %62

55:                                               ; preds = %50
  %56 = ptrtoint ptr %51 to i64
  %57 = ptrtoint ptr %38 to i64
  %58 = sub i64 %56, %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %39, ptr noundef nonnull align 1 %38, i64 noundef %58, i1 noundef false) #41
  %59 = getelementptr inbounds i8, ptr %39, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %59, ptr noundef nonnull align 1 %2, i64 noundef %5, i1 noundef false) #41
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 %5
  %61 = getelementptr inbounds nuw i8, ptr %51, i64 %4
  br label %37, !llvm.loop !90

62:                                               ; preds = %25, %3, %53
  %63 = phi ptr [ %36, %53 ], [ %0, %3 ], [ %0, %25 ]
  ret ptr %63
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %6, %5 ]
  %4 = load i8, ptr %3, align 1, !tbaa !19
  switch i8 %4, label %7 [
    i8 32, label %5
    i8 13, label %5
    i8 12, label %5
    i8 11, label %5
    i8 10, label %5
    i8 9, label %5
  ]

5:                                                ; preds = %2, %2, %2, %2, %2, %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 1
  br label %2, !llvm.loop !91

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #41
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %18, label %10

10:                                               ; preds = %7, %15
  %11 = phi i64 [ %16, %15 ], [ %8, %7 ]
  %12 = getelementptr i8, ptr %3, i64 %11
  %13 = getelementptr i8, ptr %12, i64 -1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  switch i8 %14, label %18 [
    i8 32, label %15
    i8 13, label %15
    i8 12, label %15
    i8 11, label %15
    i8 10, label %15
    i8 9, label %15
  ]

15:                                               ; preds = %10, %10, %10, %10, %10, %10
  %16 = add i64 %11, -1
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %18, label %10, !llvm.loop !92

18:                                               ; preds = %15, %10, %7
  %19 = phi i64 [ 0, %7 ], [ %11, %10 ], [ 0, %15 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %3, i64 noundef %19, i1 noundef false) #41
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #41
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  %6 = load i8, ptr %4, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %19, label %8

8:                                                ; preds = %1, %15
  %9 = phi i8 [ %17, %15 ], [ %6, %1 ]
  %10 = phi ptr [ %16, %15 ], [ %4, %1 ]
  %11 = add i8 %9, -91
  %12 = icmp ult i8 %11, -26
  br i1 %12, label %15, label %13

13:                                               ; preds = %8
  %14 = or disjoint i8 %9, 32
  store i8 %14, ptr %10, align 1, !tbaa !19
  br label %15

15:                                               ; preds = %13, %8
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %19, label %8, !llvm.loop !93

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #41
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  %6 = load i8, ptr %4, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %19, label %8

8:                                                ; preds = %1, %15
  %9 = phi i8 [ %17, %15 ], [ %6, %1 ]
  %10 = phi ptr [ %16, %15 ], [ %4, %1 ]
  %11 = add i8 %9, -123
  %12 = icmp ult i8 %11, -26
  br i1 %12, label %15, label %13

13:                                               ; preds = %8
  %14 = add nsw i8 %9, -32
  store i8 %14, ptr %10, align 1, !tbaa !19
  br label %15

15:                                               ; preds = %13, %8
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %19, label %8, !llvm.loop !93

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #41
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  %6 = load i8, ptr %4, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %25, %1
  ret ptr %4

9:                                                ; preds = %1, %25
  %10 = phi i8 [ %34, %25 ], [ %6, %1 ]
  %11 = phi i1 [ %32, %25 ], [ false, %1 ]
  %12 = phi ptr [ %33, %25 ], [ %4, %1 ]
  %13 = icmp ugt i8 %10, 96
  %14 = and i8 %10, -33
  %15 = add i8 %14, -65
  %16 = icmp ult i8 %15, 26
  %17 = icmp ult i8 %10, 91
  %18 = select i1 %11, i1 %17, i1 %13
  %19 = and i1 %18, %16
  br i1 %19, label %20, label %25

20:                                               ; preds = %9
  %21 = xor i1 %11, true
  %22 = and i1 %13, %21
  %23 = select i1 %22, i8 -32, i8 32
  %24 = add i8 %23, %10
  store i8 %24, ptr %12, align 1, !tbaa !19
  br label %25

25:                                               ; preds = %9, %20
  %26 = icmp slt i8 %10, 0
  %27 = or i1 %26, %16
  %28 = add nsw i8 %10, -48
  %29 = icmp ult i8 %28, 10
  %30 = select i1 %27, i1 true, i1 %29
  %31 = icmp eq i8 %10, 39
  %32 = or i1 %31, %30
  %33 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %34 = load i8, ptr %33, align 1, !tbaa !19
  %35 = icmp eq i8 %34, 0
  br i1 %35, label %8, label %9, !llvm.loop !94
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = tail call ptr @__error() #41
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10)
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = tail call ptr @__error() #41
  %10 = load i32, ptr %9, align 4, !tbaa !6
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %8
  %13 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.11) #41
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %12, %8, %2
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.12)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %1) #54
  unreachable

20:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %5
}

declare ptr @__error() local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = call double @"\01_strtod"(ptr noundef %0, ptr noundef nonnull %3) #41
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.11) #41
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.13)
  call void @rt_fail(ptr noundef %14, i32 noundef %1) #54
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret double %4
}

declare double @"\01_strtod"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #54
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
  tail call fastcc void @out_of_memory() #54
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
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %1, ptr %17, align 8, !tbaa !95
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !97
  br label %26

19:                                               ; preds = %5
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !95
  %22 = icmp eq i64 %0, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %24)
  store ptr %25, ptr %20, align 8, !tbaa !97
  br label %26

26:                                               ; preds = %19, %23, %14
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %0, ptr %28, align 8, !tbaa !98
  ret ptr %27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !99
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !97
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !20
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_int(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = load ptr, ptr %0, align 8, !tbaa !97
  switch i64 %4, label %14 [
    i64 2, label %6
    i64 3, label %10
  ], !prof !100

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
define internal range(i64 0, 256) i64 @rt_item_bool(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !97
  %4 = getelementptr inbounds i8, ptr %3, i64 %1
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = zext i8 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_text(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 4
  %6 = load ptr, ptr %0, align 8, !tbaa !97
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
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #54
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !97
  %13 = getelementptr inbounds i64, ptr %12, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_int(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #54
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = load ptr, ptr %0, align 8, !tbaa !97
  switch i64 %13, label %23 [
    i64 2, label %15
    i64 3, label %19
  ], !prof !100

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
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #54
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !97
  %13 = getelementptr inbounds i8, ptr %12, i64 %8
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = zext i8 %14 to i64
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_text(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #54
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = icmp eq i64 %13, 4
  %15 = load ptr, ptr %0, align 8, !tbaa !97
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
  %6 = load i64, ptr %5, align 8, !tbaa !99
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #54
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !97
  %14 = getelementptr inbounds i64, ptr %13, i64 %9
  store i64 %2, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_int(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !99
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #54
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !95
  %15 = icmp eq i64 %14, 2
  %16 = add i64 %2, 2147483648
  %17 = icmp ult i64 %16, 4294967296
  %18 = and i1 %17, %15
  br i1 %18, label %19, label %23, !prof !101

19:                                               ; preds = %12
  %20 = trunc nsw i64 %2 to i32
  %21 = load ptr, ptr %0, align 8, !tbaa !97
  %22 = getelementptr inbounds i32, ptr %21, i64 %9
  store i32 %20, ptr %22, align 4, !tbaa !6
  br label %29

23:                                               ; preds = %12
  %24 = icmp eq i64 %14, 0
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = load ptr, ptr %0, align 8, !tbaa !97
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
  %5 = load i64, ptr %4, align 8, !tbaa !95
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
  %13 = icmp sgt i8 %12, 0
  br i1 %13, label %14, label %21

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
  %22 = load i64, ptr %4, align 8, !tbaa !95
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %27

24:                                               ; preds = %3, %21
  %25 = load ptr, ptr %0, align 8, !tbaa !97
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
  %31 = load ptr, ptr %0, align 8, !tbaa !97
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
  %40 = load ptr, ptr %0, align 8, !tbaa !97
  %41 = getelementptr inbounds i8, ptr %40, i64 %1
  store i8 %39, ptr %41, align 1, !tbaa !19
  br label %42

42:                                               ; preds = %24, %29, %38
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !99
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #54
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !97
  %14 = trunc i64 %2 to i8
  %15 = getelementptr inbounds i8, ptr %13, i64 %9
  store i8 %14, ptr %15, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_text(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !99
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #54
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !95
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
  %22 = icmp sgt i8 %21, 0
  br i1 %22, label %23, label %30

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
  %31 = load i64, ptr %13, align 8, !tbaa !95
  %32 = icmp ult i64 %31, 2
  br i1 %32, label %33, label %36

33:                                               ; preds = %12, %30
  %34 = load ptr, ptr %0, align 8, !tbaa !97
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
  %40 = load ptr, ptr %0, align 8, !tbaa !97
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
  %49 = load ptr, ptr %0, align 8, !tbaa !97
  %50 = getelementptr inbounds i8, ptr %49, i64 %9
  store i8 %48, ptr %50, align 1, !tbaa !19
  br label %51

51:                                               ; preds = %33, %38, %47
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @widen(ptr noundef captures(address) %0, i64 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 4
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = select i1 %7, i64 2, i64 0
  %9 = select i1 %5, i64 1, i64 %8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i64, ptr %10, align 8, !tbaa !98
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %12, i64 4, i64 %11
  tail call fastcc void @move_items(ptr noundef %0, i64 noundef %13, i64 noundef %9)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !98
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %3, align 8, !tbaa !99
  br label %10

10:                                               ; preds = %8, %2
  %11 = phi i64 [ %9, %8 ], [ %4, %2 ]
  %12 = load ptr, ptr %0, align 8, !tbaa !97
  %13 = add i64 %11, 1
  store i64 %13, ptr %3, align 8, !tbaa !99
  %14 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(address) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !98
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
  %15 = load i64, ptr %14, align 8, !tbaa !95
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %13, i64 noundef %15)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_int(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 2
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = and i1 %7, %5
  br i1 %8, label %9, label %20, !prof !102

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !99
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !98
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %32, !prof !101

15:                                               ; preds = %9
  %16 = trunc nsw i64 %1 to i32
  %17 = load ptr, ptr %0, align 8, !tbaa !97
  %18 = add nuw i64 %11, 1
  store i64 %18, ptr %10, align 8, !tbaa !99
  %19 = getelementptr inbounds nuw i32, ptr %17, i64 %11
  store i32 %16, ptr %19, align 4, !tbaa !6
  br label %33

20:                                               ; preds = %2
  %21 = icmp eq i64 %4, 0
  br i1 %21, label %22, label %32

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !99
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %26 = load i64, ptr %25, align 8, !tbaa !98
  %27 = icmp ult i64 %24, %26
  br i1 %27, label %28, label %32

28:                                               ; preds = %22
  %29 = load ptr, ptr %0, align 8, !tbaa !97
  %30 = add nuw i64 %24, 1
  store i64 %30, ptr %23, align 8, !tbaa !99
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
  %5 = load i64, ptr %4, align 8, !tbaa !95
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %7, label %18

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !99
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %11, label %36

11:                                               ; preds = %7
  %12 = load ptr, ptr %0, align 8, !tbaa !97
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  tail call fastcc void @give_back(ptr noundef %12)
  br label %16

16:                                               ; preds = %15, %11
  store ptr null, ptr %0, align 8, !tbaa !97
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %17, align 8, !tbaa !98
  store i64 %2, ptr %4, align 8, !tbaa !95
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
  %27 = icmp sgt i8 %26, 0
  br i1 %27, label %28, label %35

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
  %38 = load i64, ptr %37, align 8, !tbaa !99
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %40 = load i64, ptr %39, align 8, !tbaa !98
  %41 = icmp eq i64 %38, %40
  br i1 %41, label %42, label %44

42:                                               ; preds = %36
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %43 = load i64, ptr %37, align 8, !tbaa !99
  br label %44

44:                                               ; preds = %42, %36
  %45 = phi i64 [ %43, %42 ], [ %38, %36 ]
  %46 = load i64, ptr %4, align 8, !tbaa !95
  %47 = icmp ult i64 %46, 2
  br i1 %47, label %48, label %51

48:                                               ; preds = %44
  %49 = load ptr, ptr %0, align 8, !tbaa !97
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
  %54 = load ptr, ptr %0, align 8, !tbaa !97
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
  %63 = load ptr, ptr %0, align 8, !tbaa !97
  %64 = getelementptr inbounds i8, ptr %63, i64 %45
  store i8 %62, ptr %64, align 1, !tbaa !19
  %65 = load i64, ptr %37, align 8, !tbaa !99
  br label %66

66:                                               ; preds = %48, %52, %61
  %67 = phi i64 [ %45, %48 ], [ %45, %52 ], [ %65, %61 ]
  %68 = add i64 %67, 1
  store i64 %68, ptr %37, align 8, !tbaa !99
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_bool(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !99
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !97
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !97
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store <2 x i64> <i64 0, i64 3>, ptr %16, align 8, !tbaa !22
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !99
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !98
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !99
  br label %25

25:                                               ; preds = %23, %17
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = trunc i64 %1 to i8
  %28 = load ptr, ptr %0, align 8, !tbaa !97
  %29 = add i64 %26, 1
  store i64 %29, ptr %18, align 8, !tbaa !99
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  store i8 %27, ptr %30, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_decimal(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !99
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !97
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !97
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %16, i8 0, i64 16, i1 false)
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !99
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !98
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !99
  br label %25

25:                                               ; preds = %17, %23
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = load ptr, ptr %0, align 8, !tbaa !97
  %28 = add i64 %26, 1
  store i64 %28, ptr %18, align 8, !tbaa !99
  %29 = getelementptr inbounds nuw i64, ptr %27, i64 %26
  store i64 %1, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_text(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !95
  %5 = icmp eq i64 %4, 4
  br i1 %5, label %6, label %47

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp sgt i8 %8, 0
  br i1 %9, label %10, label %14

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
  %17 = load i64, ptr %16, align 8, !tbaa !99
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load i64, ptr %18, align 8, !tbaa !98
  %20 = icmp eq i64 %17, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %22 = load i64, ptr %16, align 8, !tbaa !99
  br label %23

23:                                               ; preds = %21, %15
  %24 = phi i64 [ %22, %21 ], [ %17, %15 ]
  %25 = load i64, ptr %3, align 8, !tbaa !95
  %26 = icmp ult i64 %25, 2
  br i1 %26, label %27, label %30

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8, !tbaa !97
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
  %33 = load ptr, ptr %0, align 8, !tbaa !97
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
  %41 = load ptr, ptr %0, align 8, !tbaa !97
  %42 = getelementptr inbounds i8, ptr %41, i64 %24
  store i8 %40, ptr %42, align 1, !tbaa !19
  %43 = load i64, ptr %16, align 8, !tbaa !99
  br label %44

44:                                               ; preds = %27, %31, %39
  %45 = phi i64 [ %24, %27 ], [ %24, %31 ], [ %43, %39 ]
  %46 = add i64 %45, 1
  store i64 %46, ptr %16, align 8, !tbaa !99
  br label %60

47:                                               ; preds = %2
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %49 = load i64, ptr %48, align 8, !tbaa !99
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %51 = load i64, ptr %50, align 8, !tbaa !98
  %52 = icmp eq i64 %49, %51
  br i1 %52, label %53, label %55

53:                                               ; preds = %47
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %54 = load i64, ptr %48, align 8, !tbaa !99
  br label %55

55:                                               ; preds = %47, %53
  %56 = phi i64 [ %54, %53 ], [ %49, %47 ]
  %57 = load ptr, ptr %0, align 8, !tbaa !97
  %58 = add i64 %56, 1
  store i64 %58, ptr %48, align 8, !tbaa !99
  %59 = getelementptr inbounds nuw i64, ptr %57, i64 %56
  store i64 %1, ptr %59, align 8, !tbaa !20
  br label %60

60:                                               ; preds = %55, %44
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !99
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %129, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !95
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !95
  %13 = icmp eq i64 %12, 1
  %14 = icmp eq i64 %4, 0
  %15 = select i1 %13, i1 %14, i1 false
  br i1 %15, label %16, label %24

16:                                               ; preds = %8
  %17 = load ptr, ptr %0, align 8, !tbaa !97
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %19 = icmp eq ptr %17, %18
  br i1 %19, label %21, label %20

20:                                               ; preds = %16
  tail call fastcc void @give_back(ptr noundef %17)
  br label %21

21:                                               ; preds = %20, %16
  store ptr null, ptr %0, align 8, !tbaa !97
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %22, align 8, !tbaa !98
  store i64 %10, ptr %11, align 8, !tbaa !95
  %23 = load i64, ptr %9, align 8, !tbaa !95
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
  %35 = load i64, ptr %34, align 8, !tbaa !98
  %36 = icmp sgt i64 %33, %35
  br i1 %36, label %37, label %41

37:                                               ; preds = %32
  %38 = shl nsw i64 %35, 1
  %39 = tail call i64 @llvm.smax.i64(i64 %33, i64 %38)
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %39, i64 noundef %25)
  %40 = load i64, ptr %11, align 8, !tbaa !95
  br label %41

41:                                               ; preds = %37, %32
  %42 = phi i64 [ %40, %37 ], [ %25, %32 ]
  %43 = icmp ult i64 %42, 2
  %44 = icmp eq i64 %42, 2
  %45 = load ptr, ptr %0, align 8, !tbaa !97
  %46 = select i1 %44, i64 2, i64 0
  %47 = select i1 %43, i64 3, i64 %46
  %48 = shl i64 %4, %47
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 %48
  %50 = load ptr, ptr %1, align 8, !tbaa !97
  %51 = shl i64 %6, %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %49, ptr noundef align 1 %50, i64 noundef %51, i1 noundef false) #41
  %52 = load i64, ptr %3, align 8, !tbaa !99
  %53 = add i64 %52, %6
  store i64 %53, ptr %3, align 8, !tbaa !99
  br label %129

54:                                               ; preds = %30, %124
  %55 = phi i64 [ 0, %30 ], [ %127, %124 ]
  %56 = load i64, ptr %9, align 8, !tbaa !95
  %57 = icmp ult i64 %56, 2
  br i1 %57, label %58, label %62

58:                                               ; preds = %54
  %59 = load ptr, ptr %1, align 8, !tbaa !97
  %60 = getelementptr inbounds nuw i64, ptr %59, i64 %55
  %61 = load i64, ptr %60, align 8, !tbaa !20
  br label %77

62:                                               ; preds = %54
  %63 = icmp eq i64 %56, 2
  %64 = load ptr, ptr %1, align 8, !tbaa !97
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
  %79 = load i64, ptr %11, align 8, !tbaa !95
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
  %87 = icmp sgt i8 %86, 0
  br i1 %87, label %88, label %95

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
  %97 = load i64, ptr %3, align 8, !tbaa !99
  %98 = load i64, ptr %31, align 8, !tbaa !98
  %99 = icmp eq i64 %97, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %96
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %101 = load i64, ptr %3, align 8, !tbaa !99
  br label %102

102:                                              ; preds = %100, %96
  %103 = phi i64 [ %101, %100 ], [ %97, %96 ]
  %104 = load i64, ptr %11, align 8, !tbaa !95
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %0, align 8, !tbaa !97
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
  %112 = load ptr, ptr %0, align 8, !tbaa !97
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
  %121 = load ptr, ptr %0, align 8, !tbaa !97
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %3, align 8, !tbaa !99
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %3, align 8, !tbaa !99
  %127 = add nuw nsw i64 %55, 1
  %128 = icmp eq i64 %127, %6
  br i1 %128, label %129, label %54, !llvm.loop !103

129:                                              ; preds = %124, %28, %2, %41
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @move_items(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #6 {
  %4 = icmp sgt i64 %1, 576460752303423487
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call fastcc void @out_of_memory() #54
  unreachable

6:                                                ; preds = %3
  %7 = load ptr, ptr %0, align 8, !tbaa !97
  %8 = icmp ult i64 %2, 2
  %9 = icmp eq i64 %2, 2
  %10 = select i1 %9, i64 2, i64 0
  %11 = select i1 %8, i64 3, i64 %10
  %12 = shl i64 %1, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !99
  %15 = icmp eq ptr %7, null
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = icmp eq ptr %7, %16
  %18 = select i1 %15, i1 true, i1 %17
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !95
  %21 = icmp eq i64 %2, %20
  br i1 %21, label %22, label %32

22:                                               ; preds = %6
  %23 = shl i64 %14, %11
  %24 = icmp eq i64 %2, 1
  br i1 %18, label %28, label %25

25:                                               ; preds = %22
  %26 = tail call fastcc ptr @enlarge(ptr noundef %7, i64 noundef %23, i64 noundef %12, i1 noundef zeroext %24)
  store ptr %26, ptr %0, align 8, !tbaa !97
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %27, align 8, !tbaa !98
  br label %87

28:                                               ; preds = %22
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %24)
  store ptr %29, ptr %0, align 8, !tbaa !97
  %30 = icmp eq i64 %23, 0
  br i1 %30, label %81, label %31

31:                                               ; preds = %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %29, ptr noundef align 1 %7, i64 noundef %23, i1 noundef false) #41
  br label %81

32:                                               ; preds = %6
  %33 = icmp eq i64 %2, 1
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %33)
  store ptr %34, ptr %0, align 8, !tbaa !97
  store i64 %2, ptr %19, align 8, !tbaa !95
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
  %59 = load i64, ptr %19, align 8, !tbaa !95
  %60 = icmp ult i64 %59, 2
  br i1 %60, label %61, label %64

61:                                               ; preds = %57
  %62 = load ptr, ptr %0, align 8, !tbaa !97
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
  %67 = load ptr, ptr %0, align 8, !tbaa !97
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
  %76 = load ptr, ptr %0, align 8, !tbaa !97
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 %41
  store i8 %75, ptr %77, align 1, !tbaa !19
  br label %78

78:                                               ; preds = %61, %65, %74
  %79 = add nuw nsw i64 %41, 1
  %80 = icmp eq i64 %79, %14
  br i1 %80, label %83, label %40, !llvm.loop !104

81:                                               ; preds = %28, %31
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %82, align 8, !tbaa !98
  br label %91

83:                                               ; preds = %78, %32
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %84, align 8, !tbaa !98
  br i1 %18, label %91, label %85

85:                                               ; preds = %83
  %86 = load ptr, ptr %0, align 8, !tbaa !97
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
  %6 = load i64, ptr %5, align 8, !tbaa !95
  %7 = icmp eq i64 %6, 1
  br i1 %7, label %8, label %19

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !99
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load ptr, ptr %0, align 8, !tbaa !97
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  tail call fastcc void @give_back(ptr noundef %13)
  br label %17

17:                                               ; preds = %16, %12
  store ptr null, ptr %0, align 8, !tbaa !97
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %18, align 8, !tbaa !98
  store i64 %3, ptr %5, align 8, !tbaa !95
  br label %19

19:                                               ; preds = %4, %8, %17
  %20 = phi i64 [ %6, %4 ], [ 1, %8 ], [ %3, %17 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = load i64, ptr %21, align 8, !tbaa !99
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
  %36 = icmp sgt i8 %35, 0
  br i1 %36, label %37, label %44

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
  %45 = load i64, ptr %21, align 8, !tbaa !99
  br label %46

46:                                               ; preds = %44, %41, %37, %31, %19
  %47 = phi i64 [ %45, %44 ], [ %22, %41 ], [ %22, %37 ], [ %22, %31 ], [ %22, %19 ]
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i64, ptr %48, align 8, !tbaa !98
  %50 = icmp eq i64 %47, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %46
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %52 = load i64, ptr %21, align 8, !tbaa !99
  br label %53

53:                                               ; preds = %51, %46
  %54 = phi i64 [ %52, %51 ], [ %47, %46 ]
  %55 = load i64, ptr %5, align 8, !tbaa !95
  %56 = icmp ult i64 %55, 2
  br i1 %56, label %57, label %60

57:                                               ; preds = %53
  %58 = load ptr, ptr %0, align 8, !tbaa !97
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
  %63 = load ptr, ptr %0, align 8, !tbaa !97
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
  %72 = load ptr, ptr %0, align 8, !tbaa !97
  %73 = getelementptr inbounds i8, ptr %72, i64 %54
  store i8 %71, ptr %73, align 1, !tbaa !19
  %74 = load i64, ptr %21, align 8, !tbaa !99
  %75 = load i64, ptr %5, align 8, !tbaa !95
  %76 = load ptr, ptr %0, align 8, !tbaa !97
  br label %77

77:                                               ; preds = %57, %61, %70
  %78 = phi ptr [ %58, %57 ], [ %63, %61 ], [ %76, %70 ]
  %79 = phi i64 [ %55, %57 ], [ 2, %61 ], [ %75, %70 ]
  %80 = phi i64 [ %54, %57 ], [ %54, %61 ], [ %74, %70 ]
  %81 = add i64 %80, 1
  store i64 %81, ptr %21, align 8, !tbaa !99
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
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %90, ptr noundef align 1 %89, i64 noundef %92, i1 noundef false) #41
  %93 = load i64, ptr %5, align 8, !tbaa !95
  %94 = icmp ult i64 %93, 2
  br i1 %94, label %95, label %98

95:                                               ; preds = %77
  %96 = load ptr, ptr %0, align 8, !tbaa !97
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
  %101 = load ptr, ptr %0, align 8, !tbaa !97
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
  %110 = load ptr, ptr %0, align 8, !tbaa !97
  %111 = getelementptr inbounds i8, ptr %110, i64 %28
  store i8 %109, ptr %111, align 1, !tbaa !19
  br label %112

112:                                              ; preds = %95, %99, %108
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #54
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = icmp ult i64 %13, 2
  br i1 %14, label %15, label %19

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8, !tbaa !97
  %17 = getelementptr inbounds i64, ptr %16, i64 %8
  %18 = load i64, ptr %17, align 8, !tbaa !20
  br label %34

19:                                               ; preds = %11
  %20 = icmp eq i64 %13, 2
  %21 = load ptr, ptr %0, align 8, !tbaa !97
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
  store i64 %37, ptr %4, align 8, !tbaa !99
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
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef align 1 %44, ptr noundef nonnull align 1 %45, i64 noundef %47, i1 noundef false) #41
  %48 = load i64, ptr %12, align 8, !tbaa !95
  %49 = icmp eq i64 %48, 1
  br i1 %49, label %50, label %54

50:                                               ; preds = %34
  %51 = load ptr, ptr %0, align 8, !tbaa !97
  %52 = load i64, ptr %4, align 8, !tbaa !99
  %53 = getelementptr inbounds nuw i64, ptr %51, i64 %52
  store i64 0, ptr %53, align 8, !tbaa !20
  br label %54

54:                                               ; preds = %50, %34
  ret i64 %36
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !99
  %9 = load ptr, ptr %0, align 8, !tbaa !97
  %10 = getelementptr inbounds i64, ptr %9, i64 %8
  %11 = load i64, ptr %10, align 8, !tbaa !20
  store i64 0, ptr %10, align 8, !tbaa !20
  ret i64 %11
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_int(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !99
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !95
  %11 = load ptr, ptr %0, align 8, !tbaa !97
  switch i64 %10, label %20 [
    i64 2, label %12
    i64 3, label %16
  ], !prof !100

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
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !99
  %9 = load ptr, ptr %0, align 8, !tbaa !97
  %10 = getelementptr inbounds i8, ptr %9, i64 %8
  %11 = load i8, ptr %10, align 1, !tbaa !19
  %12 = zext i8 %11 to i64
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_text(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !99
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !95
  %11 = icmp eq i64 %10, 4
  %12 = load ptr, ptr %0, align 8, !tbaa !97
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
  %5 = load i64, ptr %4, align 8, !tbaa !99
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
  %22 = load i64, ptr %21, align 8, !tbaa !95
  %23 = icmp sgt i64 %20, 576460752303423487
  br i1 %23, label %24, label %25

24:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #54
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
  store i64 %22, ptr %36, align 8, !tbaa !95
  br i1 %18, label %39, label %37

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 0, ptr %38, align 8, !tbaa !98
  br label %61

39:                                               ; preds = %34
  %40 = icmp eq i64 %22, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef zeroext %40)
  store ptr %41, ptr %35, align 8, !tbaa !97
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 %19, ptr %42, align 8, !tbaa !98
  br label %49

43:                                               ; preds = %25
  %44 = add nuw nsw i64 %30, 32
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef zeroext true)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  store i64 %22, ptr %46, align 8, !tbaa !95
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 32
  store ptr %47, ptr %45, align 8, !tbaa !97
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %20, ptr %48, align 8, !tbaa !98
  br i1 %18, label %49, label %61

49:                                               ; preds = %39, %43
  %50 = phi ptr [ %35, %39 ], [ %45, %43 ]
  %51 = load i64, ptr %21, align 8, !tbaa !95
  %52 = icmp ult i64 %51, 2
  %53 = icmp eq i64 %51, 2
  %54 = load ptr, ptr %50, align 8, !tbaa !97
  %55 = load ptr, ptr %0, align 8, !tbaa !97
  %56 = select i1 %53, i64 2, i64 0
  %57 = select i1 %52, i64 3, i64 %56
  %58 = shl i64 %11, %57
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 %58
  %60 = shl i64 %19, %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %54, ptr noundef align 1 %59, i64 noundef %60, i1 noundef false) #41
  br label %61

61:                                               ; preds = %37, %49, %43
  %62 = phi ptr [ %50, %49 ], [ %45, %43 ], [ %35, %37 ]
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store i64 %20, ptr %63, align 8, !tbaa !99
  ret ptr %62
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %77

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !95
  %10 = icmp ult i64 %9, 2
  %11 = icmp eq i64 %9, 2
  %12 = icmp eq i64 %9, 3
  %13 = bitcast i64 %1 to double
  %14 = inttoptr i64 %1 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %17 = load ptr, ptr %0, align 8, !tbaa !97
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
  br i1 %76, label %77, label %18, !llvm.loop !105

77:                                               ; preds = %74, %71, %37, %3
  %78 = phi i64 [ -1, %3 ], [ %19, %37 ], [ %19, %71 ], [ -1, %74 ]
  ret i64 %78
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [256 x i64], align 8
  %5 = alloca [4 x [256 x i64]], align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !99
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
  %18 = load i64, ptr %17, align 8, !tbaa !95
  %19 = icmp ugt i64 %18, 2
  br i1 %19, label %191, label %20

20:                                               ; preds = %16
  %21 = icmp eq i64 %18, 2
  %22 = icmp samesign ugt i64 %7, 256
  %23 = and i1 %22, %21
  br i1 %23, label %24, label %285

24:                                               ; preds = %20
  %25 = load ptr, ptr %12, align 8, !tbaa !97
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(8192) %5, i8 0, i64 8192, i1 false)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 2048
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 4096
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 6144
  br label %41

29:                                               ; preds = %41
  %30 = shl i64 %7, 2
  %31 = tail call ptr @malloc(i64 noundef %30) #57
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
  tail call fastcc void @out_of_memory() #54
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
  br i1 %69, label %29, label %41, !llvm.loop !106

70:                                               ; preds = %33, %70
  %71 = phi i64 [ %76, %70 ], [ 0, %33 ]
  %72 = phi i64 [ %75, %70 ], [ 0, %33 ]
  %73 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %74 = load i64, ptr %73, align 8, !tbaa !20
  store i64 %72, ptr %73, align 8, !tbaa !20
  %75 = add nsw i64 %74, %72
  %76 = add nuw nsw i64 %71, 1
  %77 = icmp eq i64 %76, 256
  br i1 %77, label %78, label %70, !llvm.loop !107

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
  br i1 %89, label %90, label %78, !llvm.loop !108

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
  br i1 %106, label %107, label %99, !llvm.loop !107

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
  br i1 %119, label %120, label %107, !llvm.loop !108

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
  br i1 %139, label %140, label %132, !llvm.loop !107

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
  br i1 %152, label %153, label %140, !llvm.loop !108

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
  br i1 %172, label %173, label %165, !llvm.loop !107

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
  br i1 %185, label %186, label %173, !llvm.loop !108

186:                                              ; preds = %173, %155
  %187 = phi ptr [ %157, %155 ], [ %158, %173 ]
  %188 = icmp eq ptr %187, %25
  br i1 %188, label %190, label %189

189:                                              ; preds = %186
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %25, ptr noundef nonnull align 1 %187, i64 noundef %30, i1 noundef false) #41
  br label %190

190:                                              ; preds = %186, %189
  tail call void @free(ptr noundef nonnull %31)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  br label %213

191:                                              ; preds = %16
  %192 = load ptr, ptr %12, align 8, !tbaa !97
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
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
  br i1 %202, label %203, label %193, !llvm.loop !109

203:                                              ; preds = %193, %203
  %204 = phi i64 [ %209, %203 ], [ 0, %193 ]
  %205 = phi ptr [ %210, %203 ], [ %192, %193 ]
  %206 = getelementptr inbounds nuw i64, ptr %4, i64 %204
  %207 = load i64, ptr %206, align 8, !tbaa !20
  %208 = trunc i64 %204 to i8
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %205, i8 noundef %208, i64 noundef %207, i1 noundef false) #41
  %209 = add nuw nsw i64 %204, 1
  %210 = getelementptr inbounds i8, ptr %205, i64 %207
  %211 = icmp eq i64 %209, 256
  br i1 %211, label %212, label %203, !llvm.loop !110

212:                                              ; preds = %203
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %213

213:                                              ; preds = %212, %190
  br i1 %9, label %1157, label %214

214:                                              ; preds = %213
  %215 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %216 = load i64, ptr %215, align 8, !tbaa !99
  %217 = icmp sgt i64 %216, 1
  br i1 %217, label %218, label %1157

218:                                              ; preds = %214
  %219 = add nsw i64 %216, -1
  %220 = getelementptr inbounds nuw i8, ptr %12, i64 24
  br label %221

221:                                              ; preds = %281, %218
  %222 = phi i64 [ %219, %218 ], [ %283, %281 ]
  %223 = phi i64 [ 0, %218 ], [ %282, %281 ]
  %224 = load i64, ptr %220, align 8, !tbaa !95
  %225 = icmp ult i64 %224, 2
  br i1 %225, label %234, label %226

226:                                              ; preds = %221
  %227 = icmp eq i64 %224, 2
  %228 = load ptr, ptr %12, align 8, !tbaa !97
  br i1 %227, label %229, label %240

229:                                              ; preds = %226
  %230 = getelementptr inbounds nuw i32, ptr %228, i64 %223
  %231 = load i32, ptr %230, align 4, !tbaa !6
  %232 = getelementptr inbounds i32, ptr %228, i64 %222
  %233 = load i32, ptr %232, align 4, !tbaa !6
  store i32 %233, ptr %230, align 4, !tbaa !6
  br label %268

234:                                              ; preds = %221
  %235 = load ptr, ptr %12, align 8, !tbaa !97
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
  %256 = load i64, ptr %220, align 8, !tbaa !95
  %257 = icmp ult i64 %256, 2
  br i1 %257, label %258, label %264

258:                                              ; preds = %254
  %259 = load ptr, ptr %12, align 8, !tbaa !97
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
  %266 = load ptr, ptr %12, align 8, !tbaa !97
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
  %279 = load ptr, ptr %12, align 8, !tbaa !97
  %280 = getelementptr inbounds i8, ptr %279, i64 %222
  store i8 %278, ptr %280, align 1, !tbaa !19
  br label %281

281:                                              ; preds = %277, %268, %260
  %282 = add nuw nsw i64 %223, 1
  %283 = add nsw i64 %222, -1
  %284 = icmp slt i64 %282, %283
  br i1 %284, label %221, label %1157, !llvm.loop !111

285:                                              ; preds = %20
  br i1 %21, label %678, label %286

286:                                              ; preds = %285
  %287 = load ptr, ptr %12, align 8, !tbaa !97
  %288 = shl i64 %7, 3
  %289 = tail call ptr @malloc(i64 noundef %288) #57
  %290 = icmp eq ptr %289, null
  br i1 %290, label %291, label %292

291:                                              ; preds = %286
  tail call fastcc void @out_of_memory() #54
  unreachable

292:                                              ; preds = %286
  switch i64 %11, label %575 [
    i64 2, label %298
    i64 1, label %460
  ]

293:                                              ; preds = %351, %298
  %294 = icmp samesign ult i64 %302, %7
  %295 = add nuw i64 %299, 8
  br i1 %294, label %298, label %296, !llvm.loop !112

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
  br i1 %350, label %315, label %351, !llvm.loop !113

351:                                              ; preds = %348, %344, %306
  %352 = phi i64 [ %307, %306 ], [ %316, %344 ], [ %349, %348 ]
  %353 = getelementptr inbounds nuw i64, ptr %287, i64 %352
  store i64 %309, ptr %353, align 8, !tbaa !20
  %354 = add nuw nsw i64 %307, 1
  %355 = icmp eq i64 %354, %301
  br i1 %355, label %293, label %306, !llvm.loop !114

356:                                              ; preds = %296, %361
  %357 = phi ptr [ %358, %361 ], [ %287, %296 ]
  %358 = phi ptr [ %357, %361 ], [ %289, %296 ]
  %359 = phi i64 [ %360, %361 ], [ 8, %296 ]
  %360 = shl i64 %359, 1
  br label %363

361:                                              ; preds = %451
  %362 = icmp samesign ult i64 %360, %7
  br i1 %362, label %356, label %674, !llvm.loop !115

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
  br i1 %440, label %390, label %376, !llvm.loop !116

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
  br i1 %453, label %363, label %361, !llvm.loop !117

455:                                              ; preds = %491, %460
  %456 = icmp samesign ult i64 %464, %7
  %457 = add nuw i64 %461, 8
  br i1 %456, label %460, label %458, !llvm.loop !112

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
  br i1 %490, label %475, label %491, !llvm.loop !113

491:                                              ; preds = %488, %475, %468
  %492 = phi i64 [ %469, %468 ], [ %476, %475 ], [ %489, %488 ]
  %493 = getelementptr inbounds nuw i64, ptr %287, i64 %492
  store i64 %471, ptr %493, align 8, !tbaa !20
  %494 = add nuw nsw i64 %469, 1
  %495 = icmp eq i64 %494, %463
  br i1 %495, label %455, label %468, !llvm.loop !114

496:                                              ; preds = %458, %501
  %497 = phi ptr [ %498, %501 ], [ %287, %458 ]
  %498 = phi ptr [ %497, %501 ], [ %289, %458 ]
  %499 = phi i64 [ %500, %501 ], [ 8, %458 ]
  %500 = shl i64 %499, 1
  br label %503

501:                                              ; preds = %566
  %502 = icmp samesign ult i64 %500, %7
  br i1 %502, label %496, label %674, !llvm.loop !115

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
  br i1 %555, label %530, label %516, !llvm.loop !116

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
  br i1 %568, label %503, label %501, !llvm.loop !117

570:                                              ; preds = %599, %575
  %571 = icmp samesign ult i64 %579, %7
  %572 = add nuw i64 %576, 8
  br i1 %571, label %575, label %573, !llvm.loop !112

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
  br i1 %598, label %588, label %599, !llvm.loop !113

599:                                              ; preds = %596, %588, %583
  %600 = phi i64 [ %584, %583 ], [ %589, %588 ], [ %597, %596 ]
  %601 = getelementptr inbounds nuw i64, ptr %287, i64 %600
  store i64 %586, ptr %601, align 8, !tbaa !20
  %602 = add nuw nsw i64 %584, 1
  %603 = icmp eq i64 %602, %578
  br i1 %603, label %570, label %583, !llvm.loop !114

604:                                              ; preds = %573, %609
  %605 = phi ptr [ %606, %609 ], [ %287, %573 ]
  %606 = phi ptr [ %605, %609 ], [ %289, %573 ]
  %607 = phi i64 [ %608, %609 ], [ 8, %573 ]
  %608 = shl i64 %607, 1
  br label %611

609:                                              ; preds = %670
  %610 = icmp samesign ult i64 %608, %7
  br i1 %610, label %604, label %674, !llvm.loop !115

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
  br i1 %659, label %638, label %624, !llvm.loop !116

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
  br i1 %672, label %611, label %609, !llvm.loop !117

674:                                              ; preds = %501, %361, %609
  %675 = phi ptr [ %606, %609 ], [ %358, %361 ], [ %498, %501 ]
  %676 = icmp eq ptr %675, %287
  br i1 %676, label %1155, label %677

677:                                              ; preds = %674
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %287, ptr noundef align 1 %675, i64 noundef %288, i1 noundef false) #41
  br label %1155

678:                                              ; preds = %14, %285
  %679 = shl i64 %7, 5
  %680 = tail call ptr @malloc(i64 noundef %679) #57
  %681 = icmp eq ptr %680, null
  br i1 %681, label %695, label %682

682:                                              ; preds = %678
  %683 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %684 = load i64, ptr %683, align 8, !tbaa !95
  %685 = icmp ult i64 %684, 2
  %686 = icmp eq i64 %684, 2
  %687 = icmp eq i64 %684, 3
  %688 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %689 = load i64, ptr %688, align 8, !tbaa !95
  %690 = icmp ult i64 %689, 2
  %691 = icmp eq i64 %689, 2
  %692 = icmp eq i64 %689, 3
  %693 = load ptr, ptr %1, align 8, !tbaa !97
  %694 = load ptr, ptr %0, align 8, !tbaa !97
  br label %697

695:                                              ; preds = %678
  tail call fastcc void @out_of_memory() #54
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
  br i1 %736, label %696, label %697, !llvm.loop !118

737:                                              ; preds = %798, %744
  %738 = icmp samesign ult i64 %748, %7
  %739 = add nuw i64 %745, 8
  br i1 %738, label %744, label %740, !llvm.loop !119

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
  %766 = load i64, ptr %765, align 8, !tbaa !120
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %764, ptr noundef nonnull align 8 dereferenceable(16) %765, i64 16, i1 false), !tbaa.struct !122
  %796 = add nsw i64 %763, -1
  %797 = icmp sgt i64 %796, %746
  br i1 %797, label %762, label %798, !llvm.loop !123

798:                                              ; preds = %795, %791, %752
  %799 = phi i64 [ %753, %752 ], [ %763, %791 ], [ %796, %795 ]
  %800 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %799
  store <2 x i64> %755, ptr %800, align 8, !tbaa !20
  %801 = add nuw nsw i64 %753, 1
  %802 = icmp eq i64 %801, %747
  br i1 %802, label %737, label %752, !llvm.loop !124

803:                                              ; preds = %742, %808
  %804 = phi ptr [ %805, %808 ], [ %680, %742 ]
  %805 = phi ptr [ %804, %808 ], [ %743, %742 ]
  %806 = phi i64 [ %807, %808 ], [ 8, %742 ]
  %807 = shl i64 %806, 1
  br label %810

808:                                              ; preds = %897
  %809 = icmp samesign ult i64 %807, %7
  br i1 %809, label %803, label %1124, !llvm.loop !125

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
  %835 = load i64, ptr %834, align 8, !tbaa !120
  %836 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %830
  %837 = load i64, ptr %836, align 8, !tbaa !120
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
  br i1 %877, label %828, label %823, !llvm.loop !126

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %885, ptr noundef nonnull align 8 dereferenceable(16) %887, i64 16, i1 false), !tbaa.struct !122
  %888 = icmp eq i64 %886, %813
  br i1 %888, label %878, label %881, !llvm.loop !127

889:                                              ; preds = %878, %889
  %890 = phi i64 [ %892, %889 ], [ %879, %878 ]
  %891 = phi i64 [ %894, %889 ], [ %825, %878 ]
  %892 = add nsw i64 %890, 1
  %893 = getelementptr inbounds %struct.Sorted, ptr %805, i64 %890
  %894 = add nsw i64 %891, 1
  %895 = getelementptr inbounds %struct.Sorted, ptr %804, i64 %891
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %893, ptr noundef nonnull align 8 dereferenceable(16) %895, i64 16, i1 false), !tbaa.struct !122
  %896 = icmp eq i64 %894, %815
  br i1 %896, label %897, label %889, !llvm.loop !128

897:                                              ; preds = %889, %878
  %898 = add nsw i64 %812, %807
  %899 = icmp samesign ult i64 %898, %7
  %900 = add i64 %811, %807
  br i1 %899, label %810, label %808, !llvm.loop !129

901:                                              ; preds = %938, %908
  %902 = icmp samesign ult i64 %912, %7
  %903 = add nuw i64 %909, 8
  br i1 %902, label %908, label %904, !llvm.loop !119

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
  %927 = load double, ptr %926, align 8, !tbaa !120
  %928 = fcmp ogt double %927, %922
  %929 = zext i1 %928 to i32
  %930 = fcmp olt double %927, %922
  %931 = sext i1 %930 to i32
  %932 = add nsw i32 %931, %929
  %933 = mul nsw i32 %932, %10
  %934 = icmp sgt i32 %933, 0
  br i1 %934, label %935, label %938

935:                                              ; preds = %923
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %925, ptr noundef nonnull align 8 dereferenceable(16) %926, i64 16, i1 false), !tbaa.struct !122
  %936 = add nsw i64 %924, -1
  %937 = icmp sgt i64 %936, %910
  br i1 %937, label %923, label %938, !llvm.loop !123

938:                                              ; preds = %935, %923, %916
  %939 = phi i64 [ %917, %916 ], [ %924, %923 ], [ %936, %935 ]
  %940 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %939
  store <2 x i64> %919, ptr %940, align 8, !tbaa !20
  %941 = add nuw nsw i64 %917, 1
  %942 = icmp eq i64 %941, %911
  br i1 %942, label %901, label %916, !llvm.loop !124

943:                                              ; preds = %906, %948
  %944 = phi ptr [ %945, %948 ], [ %680, %906 ]
  %945 = phi ptr [ %944, %948 ], [ %907, %906 ]
  %946 = phi i64 [ %947, %948 ], [ 8, %906 ]
  %947 = shl i64 %946, 1
  br label %950

948:                                              ; preds = %1013
  %949 = icmp samesign ult i64 %947, %7
  br i1 %949, label %943, label %1124, !llvm.loop !125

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
  %975 = load double, ptr %974, align 8, !tbaa !120
  %976 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %970
  %977 = load double, ptr %976, align 8, !tbaa !120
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
  br i1 %993, label %968, label %963, !llvm.loop !126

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1001, ptr noundef nonnull align 8 dereferenceable(16) %1003, i64 16, i1 false), !tbaa.struct !122
  %1004 = icmp eq i64 %1002, %953
  br i1 %1004, label %994, label %997, !llvm.loop !127

1005:                                             ; preds = %994, %1005
  %1006 = phi i64 [ %1008, %1005 ], [ %995, %994 ]
  %1007 = phi i64 [ %1010, %1005 ], [ %965, %994 ]
  %1008 = add nsw i64 %1006, 1
  %1009 = getelementptr inbounds %struct.Sorted, ptr %945, i64 %1006
  %1010 = add nsw i64 %1007, 1
  %1011 = getelementptr inbounds %struct.Sorted, ptr %944, i64 %1007
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1009, ptr noundef nonnull align 8 dereferenceable(16) %1011, i64 16, i1 false), !tbaa.struct !122
  %1012 = icmp eq i64 %1010, %955
  br i1 %1012, label %1013, label %1005, !llvm.loop !128

1013:                                             ; preds = %1005, %994
  %1014 = add nsw i64 %952, %947
  %1015 = icmp samesign ult i64 %1014, %7
  %1016 = add i64 %951, %947
  br i1 %1015, label %950, label %948, !llvm.loop !129

1017:                                             ; preds = %696
  %1018 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %7
  br label %1024

1019:                                             ; preds = %1049, %1024
  %1020 = icmp samesign ult i64 %1028, %7
  %1021 = add nuw i64 %1025, 8
  br i1 %1020, label %1024, label %1022, !llvm.loop !119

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
  %1042 = load i64, ptr %1041, align 8, !tbaa !120
  %1043 = tail call i32 @llvm.scmp.i32.i64(i64 %1042, i64 %1036)
  %1044 = mul nsw i32 %1043, %10
  %1045 = icmp sgt i32 %1044, 0
  br i1 %1045, label %1046, label %1049

1046:                                             ; preds = %1038
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1040, ptr noundef nonnull align 8 dereferenceable(16) %1041, i64 16, i1 false), !tbaa.struct !122
  %1047 = add nsw i64 %1039, -1
  %1048 = icmp sgt i64 %1047, %1026
  br i1 %1048, label %1038, label %1049, !llvm.loop !123

1049:                                             ; preds = %1046, %1038, %1032
  %1050 = phi i64 [ %1033, %1032 ], [ %1039, %1038 ], [ %1047, %1046 ]
  %1051 = getelementptr inbounds nuw %struct.Sorted, ptr %680, i64 %1050
  store <2 x i64> %1035, ptr %1051, align 8, !tbaa !20
  %1052 = add nuw nsw i64 %1033, 1
  %1053 = icmp eq i64 %1052, %1027
  br i1 %1053, label %1019, label %1032, !llvm.loop !124

1054:                                             ; preds = %1022, %1059
  %1055 = phi ptr [ %1056, %1059 ], [ %680, %1022 ]
  %1056 = phi ptr [ %1055, %1059 ], [ %1018, %1022 ]
  %1057 = phi i64 [ %1058, %1059 ], [ 8, %1022 ]
  %1058 = shl i64 %1057, 1
  br label %1061

1059:                                             ; preds = %1120
  %1060 = icmp samesign ult i64 %1058, %7
  br i1 %1060, label %1054, label %1124, !llvm.loop !125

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
  %1086 = load i64, ptr %1085, align 8, !tbaa !120
  %1087 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1081
  %1088 = load i64, ptr %1087, align 8, !tbaa !120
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
  br i1 %1100, label %1079, label %1074, !llvm.loop !126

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1108, ptr noundef nonnull align 8 dereferenceable(16) %1110, i64 16, i1 false), !tbaa.struct !122
  %1111 = icmp eq i64 %1109, %1064
  br i1 %1111, label %1101, label %1104, !llvm.loop !127

1112:                                             ; preds = %1101, %1112
  %1113 = phi i64 [ %1115, %1112 ], [ %1102, %1101 ]
  %1114 = phi i64 [ %1117, %1112 ], [ %1076, %1101 ]
  %1115 = add nsw i64 %1113, 1
  %1116 = getelementptr inbounds %struct.Sorted, ptr %1056, i64 %1113
  %1117 = add nsw i64 %1114, 1
  %1118 = getelementptr inbounds %struct.Sorted, ptr %1055, i64 %1114
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1116, ptr noundef nonnull align 8 dereferenceable(16) %1118, i64 16, i1 false), !tbaa.struct !122
  %1119 = icmp eq i64 %1117, %1066
  br i1 %1119, label %1120, label %1112, !llvm.loop !128

1120:                                             ; preds = %1112, %1101
  %1121 = add nsw i64 %1063, %1058
  %1122 = icmp samesign ult i64 %1121, %7
  %1123 = add i64 %1062, %1058
  br i1 %1122, label %1061, label %1059, !llvm.loop !129

1124:                                             ; preds = %948, %808, %1059, %1022, %740, %904
  %1125 = phi ptr [ %1056, %1059 ], [ %805, %808 ], [ %680, %1022 ], [ %680, %740 ], [ %680, %904 ], [ %945, %948 ]
  %1126 = getelementptr inbounds nuw i8, ptr %12, i64 24
  %1127 = tail call i64 @llvm.smax.i64(i64 %7, i64 1)
  br label %1128

1128:                                             ; preds = %1124, %1152
  %1129 = phi i64 [ 0, %1124 ], [ %1153, %1152 ]
  %1130 = getelementptr inbounds nuw %struct.Sorted, ptr %1125, i64 %1129
  %1131 = getelementptr inbounds nuw i8, ptr %1130, i64 8
  %1132 = load i64, ptr %1131, align 8, !tbaa !130
  %1133 = load i64, ptr %1126, align 8, !tbaa !95
  %1134 = icmp ult i64 %1133, 2
  br i1 %1134, label %1135, label %1138

1135:                                             ; preds = %1128
  %1136 = load ptr, ptr %12, align 8, !tbaa !97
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
  %1141 = load ptr, ptr %12, align 8, !tbaa !97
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
  %1150 = load ptr, ptr %12, align 8, !tbaa !97
  %1151 = getelementptr inbounds nuw i8, ptr %1150, i64 %1129
  store i8 %1149, ptr %1151, align 1, !tbaa !19
  br label %1152

1152:                                             ; preds = %1135, %1139, %1148
  %1153 = add nuw nsw i64 %1129, 1
  %1154 = icmp eq i64 %1153, %1127
  br i1 %1154, label %1155, label %1128, !llvm.loop !131

1155:                                             ; preds = %1152, %674, %677, %573, %296, %458
  %1156 = phi ptr [ %289, %674 ], [ %289, %458 ], [ %289, %296 ], [ %289, %573 ], [ %289, %677 ], [ %680, %1152 ]
  tail call void @free(ptr noundef %1156)
  br label %1157

1157:                                             ; preds = %281, %1155, %214, %213, %3
  ret ptr %12
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #25

; Function Attrs: nounwind uwtable
define internal void @rt_heap_push(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #6 {
  tail call fastcc void @add_other(ptr noundef %0, i64 noundef %1, i64 noundef %2)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !99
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
  %15 = load i64, ptr %10, align 8, !tbaa !95
  %16 = icmp ult i64 %15, 2
  br i1 %16, label %17, label %21

17:                                               ; preds = %11
  %18 = load ptr, ptr %0, align 8, !tbaa !97
  %19 = getelementptr inbounds nuw i64, ptr %18, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !20
  br label %36

21:                                               ; preds = %11
  %22 = icmp eq i64 %15, 2
  %23 = load ptr, ptr %0, align 8, !tbaa !97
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
  %38 = tail call i64 %3(i64 noundef %1, i64 noundef %37) #41
  %39 = icmp sgt i64 %38, -1
  br i1 %39, label %62, label %40

40:                                               ; preds = %36
  %41 = load i64, ptr %10, align 8, !tbaa !95
  %42 = icmp ult i64 %41, 2
  br i1 %42, label %43, label %46

43:                                               ; preds = %40
  %44 = load ptr, ptr %0, align 8, !tbaa !97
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
  %49 = load ptr, ptr %0, align 8, !tbaa !97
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
  %58 = load ptr, ptr %0, align 8, !tbaa !97
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %12
  store i8 %57, ptr %59, align 1, !tbaa !19
  br label %60

60:                                               ; preds = %56, %47, %43
  %61 = icmp eq i64 %14, 0
  br i1 %61, label %62, label %11, !llvm.loop !132

62:                                               ; preds = %60, %36, %4
  %63 = phi i64 [ %7, %4 ], [ %12, %36 ], [ 0, %60 ]
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %65 = load i64, ptr %64, align 8, !tbaa !95
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %62
  %68 = load ptr, ptr %0, align 8, !tbaa !97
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
  %73 = load ptr, ptr %0, align 8, !tbaa !97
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
  %82 = load ptr, ptr %0, align 8, !tbaa !97
  %83 = getelementptr inbounds i8, ptr %82, i64 %63
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_heap_pop(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #54
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !95
  %11 = icmp ult i64 %10, 2
  br i1 %11, label %15, label %12

12:                                               ; preds = %8
  %13 = icmp eq i64 %10, 2
  %14 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %13, label %21, label %28

15:                                               ; preds = %8
  %16 = load ptr, ptr %0, align 8, !tbaa !97
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = add nsw i64 %5, -1
  %19 = getelementptr inbounds i64, ptr %16, i64 %18
  %20 = load i64, ptr %19, align 8, !tbaa !20
  br label %43

21:                                               ; preds = %12
  %22 = load i32, ptr %14, align 4, !tbaa !6
  %23 = sext i32 %22 to i64
  %24 = add nsw i64 %5, -1
  %25 = getelementptr inbounds i32, ptr %14, i64 %24
  %26 = load i32, ptr %25, align 4, !tbaa !6
  %27 = sext i32 %26 to i64
  br label %43

28:                                               ; preds = %12
  %29 = load i8, ptr %14, align 1, !tbaa !19
  %30 = icmp eq i64 %10, 3
  %31 = zext i8 %29 to i64
  %32 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %31
  %33 = ptrtoint ptr %32 to i64
  %34 = select i1 %30, i64 %31, i64 %33
  %35 = add nsw i64 %5, -1
  %36 = getelementptr inbounds i8, ptr %14, i64 %35
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i64 %10, 3
  %39 = zext i8 %37 to i64
  %40 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %39
  %41 = ptrtoint ptr %40 to i64
  %42 = select i1 %38, i64 %39, i64 %41
  br label %43

43:                                               ; preds = %28, %21, %15
  %44 = phi i64 [ %17, %15 ], [ %23, %21 ], [ %34, %28 ]
  %45 = phi i64 [ %18, %15 ], [ %24, %21 ], [ %35, %28 ]
  %46 = phi i64 [ %20, %15 ], [ %27, %21 ], [ %42, %28 ]
  store i64 %45, ptr %4, align 8, !tbaa !99
  %47 = load i64, ptr %9, align 8, !tbaa !95
  %48 = icmp eq i64 %47, 1
  br i1 %48, label %49, label %53

49:                                               ; preds = %43
  %50 = load ptr, ptr %0, align 8, !tbaa !97
  %51 = load i64, ptr %4, align 8, !tbaa !99
  %52 = getelementptr inbounds nuw i64, ptr %50, i64 %51
  store i64 0, ptr %52, align 8, !tbaa !20
  br label %55

53:                                               ; preds = %43
  %54 = load i64, ptr %4, align 8, !tbaa !99
  br label %55

55:                                               ; preds = %53, %49
  %56 = phi i64 [ %54, %53 ], [ %51, %49 ]
  %57 = icmp eq i64 %56, 0
  br i1 %57, label %186, label %58

58:                                               ; preds = %55
  %59 = icmp sgt i64 %56, 1
  br i1 %59, label %60, label %165

60:                                               ; preds = %58, %159
  %61 = phi i64 [ %161, %159 ], [ 1, %58 ]
  %62 = phi i64 [ %160, %159 ], [ 0, %58 ]
  %63 = phi i64 [ %108, %159 ], [ 0, %58 ]
  %64 = add nsw i64 %62, 2
  %65 = icmp slt i64 %64, %56
  %66 = load i64, ptr %9, align 8, !tbaa !95
  br i1 %65, label %67, label %106

67:                                               ; preds = %60
  %68 = icmp ult i64 %66, 2
  br i1 %68, label %72, label %69

69:                                               ; preds = %67
  %70 = icmp eq i64 %66, 2
  %71 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %70, label %78, label %85

72:                                               ; preds = %67
  %73 = load ptr, ptr %0, align 8, !tbaa !97
  %74 = getelementptr inbounds i64, ptr %73, i64 %64
  %75 = load i64, ptr %74, align 8, !tbaa !20
  %76 = getelementptr inbounds i64, ptr %73, i64 %61
  %77 = load i64, ptr %76, align 8, !tbaa !20
  br label %99

78:                                               ; preds = %69
  %79 = getelementptr inbounds i32, ptr %71, i64 %64
  %80 = load i32, ptr %79, align 4, !tbaa !6
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds i32, ptr %71, i64 %61
  %83 = load i32, ptr %82, align 4, !tbaa !6
  %84 = sext i32 %83 to i64
  br label %99

85:                                               ; preds = %69
  %86 = getelementptr inbounds i8, ptr %71, i64 %64
  %87 = load i8, ptr %86, align 1, !tbaa !19
  %88 = icmp eq i64 %66, 3
  %89 = zext i8 %87 to i64
  %90 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %89
  %91 = ptrtoint ptr %90 to i64
  %92 = select i1 %88, i64 %89, i64 %91
  %93 = getelementptr inbounds i8, ptr %71, i64 %61
  %94 = load i8, ptr %93, align 1, !tbaa !19
  %95 = zext i8 %94 to i64
  %96 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %95
  %97 = ptrtoint ptr %96 to i64
  %98 = select i1 %88, i64 %95, i64 %97
  br label %99

99:                                               ; preds = %72, %78, %85
  %100 = phi i64 [ %75, %72 ], [ %81, %78 ], [ %92, %85 ]
  %101 = phi i64 [ %77, %72 ], [ %84, %78 ], [ %98, %85 ]
  %102 = tail call i64 %1(i64 noundef %100, i64 noundef %101) #41
  %103 = icmp slt i64 %102, 0
  %104 = select i1 %103, i64 %64, i64 %61
  %105 = load i64, ptr %9, align 8, !tbaa !95
  br label %106

106:                                              ; preds = %99, %60
  %107 = phi i64 [ %66, %60 ], [ %105, %99 ]
  %108 = phi i64 [ %61, %60 ], [ %104, %99 ]
  %109 = icmp ult i64 %107, 2
  br i1 %109, label %110, label %114

110:                                              ; preds = %106
  %111 = load ptr, ptr %0, align 8, !tbaa !97
  %112 = getelementptr inbounds i64, ptr %111, i64 %108
  %113 = load i64, ptr %112, align 8, !tbaa !20
  br label %129

114:                                              ; preds = %106
  %115 = icmp eq i64 %107, 2
  %116 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %115, label %117, label %121

117:                                              ; preds = %114
  %118 = getelementptr inbounds i32, ptr %116, i64 %108
  %119 = load i32, ptr %118, align 4, !tbaa !6
  %120 = sext i32 %119 to i64
  br label %129

121:                                              ; preds = %114
  %122 = getelementptr inbounds i8, ptr %116, i64 %108
  %123 = load i8, ptr %122, align 1, !tbaa !19
  %124 = icmp eq i64 %107, 3
  %125 = zext i8 %123 to i64
  %126 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %125
  %127 = ptrtoint ptr %126 to i64
  %128 = select i1 %124, i64 %125, i64 %127
  br label %129

129:                                              ; preds = %110, %117, %121
  %130 = phi i64 [ %113, %110 ], [ %120, %117 ], [ %128, %121 ]
  %131 = tail call i64 %1(i64 noundef %130, i64 noundef %46) #41
  %132 = icmp sgt i64 %131, -1
  %133 = load i64, ptr %9, align 8, !tbaa !95
  br i1 %132, label %165, label %134

134:                                              ; preds = %129
  %135 = icmp ult i64 %133, 2
  br i1 %135, label %143, label %136

136:                                              ; preds = %134
  %137 = icmp eq i64 %133, 2
  %138 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %137, label %139, label %148

139:                                              ; preds = %136
  %140 = getelementptr inbounds i32, ptr %138, i64 %108
  %141 = load i32, ptr %140, align 4, !tbaa !6
  %142 = getelementptr inbounds i32, ptr %138, i64 %63
  store i32 %141, ptr %142, align 4, !tbaa !6
  br label %159

143:                                              ; preds = %134
  %144 = load ptr, ptr %0, align 8, !tbaa !97
  %145 = getelementptr inbounds i64, ptr %144, i64 %108
  %146 = load i64, ptr %145, align 8, !tbaa !20
  %147 = getelementptr inbounds i64, ptr %144, i64 %63
  store i64 %146, ptr %147, align 8, !tbaa !20
  br label %159

148:                                              ; preds = %136
  %149 = getelementptr inbounds i8, ptr %138, i64 %108
  %150 = load i8, ptr %149, align 1, !tbaa !19
  %151 = icmp eq i64 %133, 3
  br i1 %151, label %156, label %152

152:                                              ; preds = %148
  %153 = zext i8 %150 to i64
  %154 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %153
  %155 = load i8, ptr %154, align 1, !tbaa !19
  br label %156

156:                                              ; preds = %148, %152
  %157 = phi i8 [ %155, %152 ], [ %150, %148 ]
  %158 = getelementptr inbounds i8, ptr %138, i64 %63
  store i8 %157, ptr %158, align 1, !tbaa !19
  br label %159

159:                                              ; preds = %143, %139, %156
  %160 = shl nsw i64 %108, 1
  %161 = or disjoint i64 %160, 1
  %162 = icmp slt i64 %161, %56
  br i1 %162, label %60, label %163, !llvm.loop !133

163:                                              ; preds = %159
  %164 = load i64, ptr %9, align 8, !tbaa !95
  br label %165, !llvm.loop !133

165:                                              ; preds = %129, %163, %58
  %166 = phi i64 [ %47, %58 ], [ %164, %163 ], [ %133, %129 ]
  %167 = phi i64 [ 0, %58 ], [ %108, %163 ], [ %63, %129 ]
  %168 = icmp ult i64 %166, 2
  br i1 %168, label %169, label %172

169:                                              ; preds = %165
  %170 = load ptr, ptr %0, align 8, !tbaa !97
  %171 = getelementptr inbounds i64, ptr %170, i64 %167
  store i64 %46, ptr %171, align 8, !tbaa !20
  br label %186

172:                                              ; preds = %165
  switch i64 %166, label %179 [
    i64 2, label %173
    i64 3, label %177
  ]

173:                                              ; preds = %172
  %174 = trunc i64 %46 to i32
  %175 = load ptr, ptr %0, align 8, !tbaa !97
  %176 = getelementptr inbounds i32, ptr %175, i64 %167
  store i32 %174, ptr %176, align 4, !tbaa !6
  br label %186

177:                                              ; preds = %172
  %178 = trunc i64 %46 to i8
  br label %182

179:                                              ; preds = %172
  %180 = inttoptr i64 %46 to ptr
  %181 = load i8, ptr %180, align 1, !tbaa !19
  br label %182

182:                                              ; preds = %179, %177
  %183 = phi i8 [ %178, %177 ], [ %181, %179 ]
  %184 = load ptr, ptr %0, align 8, !tbaa !97
  %185 = getelementptr inbounds i8, ptr %184, i64 %167
  store i8 %183, ptr %185, align 1, !tbaa !19
  br label %186

186:                                              ; preds = %182, %173, %169, %55
  ret i64 %44
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp sgt i64 %1, 0
  %6 = icmp ne i64 %4, 0
  %7 = select i1 %5, i1 %6, i1 false
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !95
  %11 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store i64 %10, ptr %12, align 8, !tbaa !95
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store i64 0, ptr %13, align 8, !tbaa !98
  br label %65

14:                                               ; preds = %2
  %15 = sdiv i64 576460752303423487, %4
  %16 = icmp sgt i64 %1, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #54
  unreachable

18:                                               ; preds = %14
  %19 = mul nsw i64 %4, %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = load i64, ptr %20, align 8, !tbaa !95
  %22 = icmp sgt i64 %19, 576460752303423487
  br i1 %22, label %23, label %24

23:                                               ; preds = %18
  tail call fastcc void @out_of_memory() #54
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
  %35 = tail call fastcc ptr @rt_alloc(i64 noundef %34, i1 noundef zeroext true)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store i64 %21, ptr %36, align 8, !tbaa !95
  %37 = getelementptr inbounds nuw i8, ptr %35, i64 32
  store ptr %37, ptr %35, align 8, !tbaa !97
  br label %43

38:                                               ; preds = %24
  %39 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 24
  store i64 %21, ptr %40, align 8, !tbaa !95
  %41 = icmp eq i64 %21, 1
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext %41)
  store ptr %42, ptr %39, align 8, !tbaa !97
  br label %43

43:                                               ; preds = %33, %38
  %44 = phi ptr [ %37, %33 ], [ %42, %38 ]
  %45 = phi ptr [ %35, %33 ], [ %39, %38 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %19, ptr %46, align 8, !tbaa !98
  %47 = load i64, ptr %20, align 8, !tbaa !95
  %48 = icmp ult i64 %47, 2
  %49 = icmp eq i64 %47, 2
  %50 = select i1 %49, i64 2, i64 0
  %51 = select i1 %48, i64 3, i64 %50
  %52 = shl i64 %4, %51
  %53 = mul i64 %52, %1
  %54 = load ptr, ptr %0, align 8, !tbaa !97
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %44, ptr noundef align 1 %54, i64 noundef %52, i1 noundef false) #41
  %55 = icmp ult i64 %52, %53
  br i1 %55, label %58, label %56

56:                                               ; preds = %58, %43
  %57 = getelementptr inbounds nuw i8, ptr %45, i64 8
  store i64 %19, ptr %57, align 8, !tbaa !99
  br label %65

58:                                               ; preds = %43, %58
  %59 = phi i64 [ %63, %58 ], [ %52, %43 ]
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %59
  %61 = sub nuw i64 %53, %59
  %62 = tail call i64 @llvm.umin.i64(i64 %59, i64 %61)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %60, ptr noundef align 1 %44, i64 noundef %62, i1 noundef false) #41
  %63 = shl i64 %59, 1
  %64 = icmp ult i64 %63, %53
  br i1 %64, label %58, label %56, !llvm.loop !134

65:                                               ; preds = %56, %8
  %66 = phi ptr [ %45, %56 ], [ %11, %8 ]
  ret ptr %66
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !99
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !95
  %6 = icmp sgt i64 %3, 576460752303423487
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #54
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
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %18, i1 noundef zeroext true)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 24
  store i64 %5, ptr %20, align 8, !tbaa !95
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 32
  store ptr %21, ptr %19, align 8, !tbaa !97
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16
  store i64 %3, ptr %22, align 8, !tbaa !98
  br label %33

23:                                               ; preds = %8
  %24 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %5, ptr %25, align 8, !tbaa !95
  %26 = icmp eq i64 %3, 0
  br i1 %26, label %27, label %29

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %28, align 8, !tbaa !98
  br label %36

29:                                               ; preds = %23
  %30 = icmp eq i64 %5, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext %30)
  store ptr %31, ptr %24, align 8, !tbaa !97
  %32 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %32, align 8, !tbaa !98
  br i1 %14, label %33, label %36

33:                                               ; preds = %17, %29
  %34 = phi ptr [ %19, %17 ], [ %24, %29 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 24
  br label %39

36:                                               ; preds = %85, %27, %29
  %37 = phi ptr [ %24, %27 ], [ %24, %29 ], [ %34, %85 ]
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 %3, ptr %38, align 8, !tbaa !99
  ret ptr %37

39:                                               ; preds = %33, %85
  %40 = phi i64 [ 0, %33 ], [ %86, %85 ]
  %41 = xor i64 %40, -1
  %42 = add nsw i64 %3, %41
  %43 = load i64, ptr %4, align 8, !tbaa !95
  %44 = icmp ult i64 %43, 2
  br i1 %44, label %45, label %49

45:                                               ; preds = %39
  %46 = load ptr, ptr %0, align 8, !tbaa !97
  %47 = getelementptr inbounds i64, ptr %46, i64 %42
  %48 = load i64, ptr %47, align 8, !tbaa !20
  br label %64

49:                                               ; preds = %39
  %50 = icmp eq i64 %43, 2
  %51 = load ptr, ptr %0, align 8, !tbaa !97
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
  %66 = load i64, ptr %35, align 8, !tbaa !95
  %67 = icmp ult i64 %66, 2
  br i1 %67, label %68, label %71

68:                                               ; preds = %64
  %69 = load ptr, ptr %34, align 8, !tbaa !97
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
  %74 = load ptr, ptr %34, align 8, !tbaa !97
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
  %83 = load ptr, ptr %34, align 8, !tbaa !97
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %40
  store i8 %82, ptr %84, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %68, %72, %81
  %86 = add nuw nsw i64 %40, 1
  %87 = icmp eq i64 %86, %3
  br i1 %87, label %36, label %39, !llvm.loop !135
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load i64, ptr %6, align 8, !tbaa !95
  %8 = icmp ne i64 %7, 4
  %9 = icmp ne i64 %3, 0
  %10 = select i1 %8, i1 true, i1 %9
  br i1 %10, label %16, label %11

11:                                               ; preds = %2
  %12 = load ptr, ptr %0, align 8, !tbaa !97
  %13 = add i64 %5, 1
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %14, ptr noundef readonly align 1 %12, i64 noundef %5, i1 noundef false) #41
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 %5
  store i8 0, ptr %15, align 1, !tbaa !19
  br label %204

16:                                               ; preds = %2
  %17 = icmp eq i64 %5, 1
  br i1 %17, label %18, label %39

18:                                               ; preds = %16
  %19 = icmp ult i64 %7, 2
  br i1 %19, label %20, label %23

20:                                               ; preds = %18
  %21 = load ptr, ptr %0, align 8, !tbaa !97
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %36

23:                                               ; preds = %18
  %24 = icmp eq i64 %7, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %24, label %26, label %29

26:                                               ; preds = %23
  %27 = load i32, ptr %25, align 4, !tbaa !6
  %28 = sext i32 %27 to i64
  br label %36

29:                                               ; preds = %23
  %30 = load i8, ptr %25, align 1, !tbaa !19
  %31 = icmp eq i64 %7, 3
  %32 = zext i8 %30 to i64
  %33 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %32
  %34 = ptrtoint ptr %33 to i64
  %35 = select i1 %31, i64 %32, i64 %34
  br label %36

36:                                               ; preds = %20, %26, %29
  %37 = phi i64 [ %22, %20 ], [ %28, %26 ], [ %35, %29 ]
  %38 = inttoptr i64 %37 to ptr
  br label %204

39:                                               ; preds = %16
  %40 = icmp sgt i64 %5, 0
  br i1 %40, label %43, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %167

43:                                               ; preds = %39
  %44 = add nsw i64 %5, -1
  %45 = mul i64 %44, %3
  %46 = add i64 %45, 1
  %47 = icmp ult i64 %7, 2
  %48 = icmp eq i64 %7, 2
  %49 = icmp eq i64 %7, 3
  %50 = load ptr, ptr %0, align 8, !tbaa !97
  br label %75

51:                                               ; preds = %162
  %52 = tail call fastcc ptr @rt_alloc(i64 noundef %164, i1 noundef zeroext false)
  %53 = load i64, ptr %6, align 8, !tbaa !95
  %54 = icmp ult i64 %53, 2
  br i1 %54, label %68, label %55

55:                                               ; preds = %51
  %56 = icmp eq i64 %53, 2
  %57 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %56, label %65, label %58

58:                                               ; preds = %55
  %59 = load i8, ptr %57, align 1, !tbaa !19
  %60 = icmp eq i64 %53, 3
  %61 = zext i8 %59 to i64
  %62 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %61
  %63 = ptrtoint ptr %62 to i64
  %64 = select i1 %60, i64 %61, i64 %63
  br label %71

65:                                               ; preds = %55
  %66 = load i32, ptr %57, align 4, !tbaa !6
  %67 = sext i32 %66 to i64
  br label %71

68:                                               ; preds = %51
  %69 = load ptr, ptr %0, align 8, !tbaa !97
  %70 = load i64, ptr %69, align 8, !tbaa !20
  br label %71

71:                                               ; preds = %58, %65, %68
  %72 = phi i64 [ %70, %68 ], [ %67, %65 ], [ %64, %58 ]
  %73 = inttoptr i64 %72 to ptr
  %74 = tail call fastcc ptr @put_short(ptr noundef %52, ptr noundef %73)
  br label %170

75:                                               ; preds = %43, %162
  %76 = phi i64 [ 0, %43 ], [ %165, %162 ]
  %77 = phi i64 [ %46, %43 ], [ %164, %162 ]
  br i1 %47, label %78, label %81

78:                                               ; preds = %75
  %79 = getelementptr inbounds nuw i64, ptr %50, i64 %76
  %80 = load i64, ptr %79, align 8, !tbaa !20
  br label %93

81:                                               ; preds = %75
  br i1 %48, label %82, label %86

82:                                               ; preds = %81
  %83 = getelementptr inbounds nuw i32, ptr %50, i64 %76
  %84 = load i32, ptr %83, align 4, !tbaa !6
  %85 = sext i32 %84 to i64
  br label %93

86:                                               ; preds = %81
  %87 = getelementptr inbounds nuw i8, ptr %50, i64 %76
  %88 = load i8, ptr %87, align 1, !tbaa !19
  %89 = zext i8 %88 to i64
  %90 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %89
  %91 = ptrtoint ptr %90 to i64
  %92 = select i1 %49, i64 %89, i64 %91
  br label %93

93:                                               ; preds = %78, %82, %86
  %94 = phi i64 [ %80, %78 ], [ %85, %82 ], [ %92, %86 ]
  %95 = inttoptr i64 %94 to ptr
  %96 = load i8, ptr %95, align 1, !tbaa !19
  %97 = icmp eq i8 %96, 0
  br i1 %97, label %162, label %98

98:                                               ; preds = %93
  %99 = getelementptr inbounds nuw i8, ptr %95, i64 1
  %100 = load i8, ptr %99, align 1, !tbaa !19
  %101 = icmp eq i8 %100, 0
  br i1 %101, label %162, label %102

102:                                              ; preds = %98
  %103 = getelementptr inbounds nuw i8, ptr %95, i64 2
  %104 = load i8, ptr %103, align 1, !tbaa !19
  %105 = icmp eq i8 %104, 0
  br i1 %105, label %162, label %106

106:                                              ; preds = %102
  %107 = getelementptr inbounds nuw i8, ptr %95, i64 3
  %108 = load i8, ptr %107, align 1, !tbaa !19
  %109 = icmp eq i8 %108, 0
  br i1 %109, label %162, label %110

110:                                              ; preds = %106
  %111 = getelementptr inbounds nuw i8, ptr %95, i64 4
  %112 = load i8, ptr %111, align 1, !tbaa !19
  %113 = icmp eq i8 %112, 0
  br i1 %113, label %162, label %114

114:                                              ; preds = %110
  %115 = getelementptr inbounds nuw i8, ptr %95, i64 5
  %116 = load i8, ptr %115, align 1, !tbaa !19
  %117 = icmp eq i8 %116, 0
  br i1 %117, label %162, label %118

118:                                              ; preds = %114
  %119 = getelementptr inbounds nuw i8, ptr %95, i64 6
  %120 = load i8, ptr %119, align 1, !tbaa !19
  %121 = icmp eq i8 %120, 0
  br i1 %121, label %162, label %122

122:                                              ; preds = %118
  %123 = getelementptr inbounds nuw i8, ptr %95, i64 7
  %124 = load i8, ptr %123, align 1, !tbaa !19
  %125 = icmp eq i8 %124, 0
  br i1 %125, label %162, label %126

126:                                              ; preds = %122
  %127 = getelementptr inbounds nuw i8, ptr %95, i64 8
  %128 = load i8, ptr %127, align 1, !tbaa !19
  %129 = icmp eq i8 %128, 0
  br i1 %129, label %162, label %130

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %95, i64 9
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = icmp eq i8 %132, 0
  br i1 %133, label %162, label %134

134:                                              ; preds = %130
  %135 = getelementptr inbounds nuw i8, ptr %95, i64 10
  %136 = load i8, ptr %135, align 1, !tbaa !19
  %137 = icmp eq i8 %136, 0
  br i1 %137, label %162, label %138

138:                                              ; preds = %134
  %139 = getelementptr inbounds nuw i8, ptr %95, i64 11
  %140 = load i8, ptr %139, align 1, !tbaa !19
  %141 = icmp eq i8 %140, 0
  br i1 %141, label %162, label %142

142:                                              ; preds = %138
  %143 = getelementptr inbounds nuw i8, ptr %95, i64 12
  %144 = load i8, ptr %143, align 1, !tbaa !19
  %145 = icmp eq i8 %144, 0
  br i1 %145, label %162, label %146

146:                                              ; preds = %142
  %147 = getelementptr inbounds nuw i8, ptr %95, i64 13
  %148 = load i8, ptr %147, align 1, !tbaa !19
  %149 = icmp eq i8 %148, 0
  br i1 %149, label %162, label %150

150:                                              ; preds = %146
  %151 = getelementptr inbounds nuw i8, ptr %95, i64 14
  %152 = load i8, ptr %151, align 1, !tbaa !19
  %153 = icmp eq i8 %152, 0
  br i1 %153, label %162, label %154

154:                                              ; preds = %150
  %155 = getelementptr inbounds nuw i8, ptr %95, i64 15
  %156 = load i8, ptr %155, align 1, !tbaa !19
  %157 = icmp eq i8 %156, 0
  br i1 %157, label %162, label %158

158:                                              ; preds = %154
  %159 = getelementptr inbounds nuw i8, ptr %95, i64 16
  %160 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %159) #41
  %161 = add i64 %160, 16
  br label %162

162:                                              ; preds = %93, %98, %102, %106, %110, %114, %118, %122, %126, %130, %134, %138, %142, %146, %150, %154, %158
  %163 = phi i64 [ %161, %158 ], [ 0, %93 ], [ 1, %98 ], [ 2, %102 ], [ 3, %106 ], [ 4, %110 ], [ 5, %114 ], [ 6, %118 ], [ 7, %122 ], [ 8, %126 ], [ 9, %130 ], [ 10, %134 ], [ 11, %138 ], [ 12, %142 ], [ 13, %146 ], [ 14, %150 ], [ 15, %154 ]
  %164 = add i64 %163, %77
  %165 = add nuw nsw i64 %76, 1
  %166 = icmp eq i64 %165, %5
  br i1 %166, label %51, label %75, !llvm.loop !136

167:                                              ; preds = %198, %41
  %168 = phi ptr [ %42, %41 ], [ %52, %198 ]
  %169 = phi ptr [ %42, %41 ], [ %201, %198 ]
  store i8 0, ptr %169, align 1, !tbaa !19
  br label %204

170:                                              ; preds = %71, %198
  %171 = phi i64 [ %202, %198 ], [ 1, %71 ]
  %172 = phi ptr [ %201, %198 ], [ %74, %71 ]
  br i1 %9, label %173, label %175

173:                                              ; preds = %170
  %174 = tail call fastcc ptr @put_short(ptr noundef %172, ptr noundef nonnull %1)
  br label %175

175:                                              ; preds = %173, %170
  %176 = phi ptr [ %174, %173 ], [ %172, %170 ]
  %177 = load i64, ptr %6, align 8, !tbaa !95
  %178 = icmp ult i64 %177, 2
  br i1 %178, label %179, label %183

179:                                              ; preds = %175
  %180 = load ptr, ptr %0, align 8, !tbaa !97
  %181 = getelementptr inbounds nuw i64, ptr %180, i64 %171
  %182 = load i64, ptr %181, align 8, !tbaa !20
  br label %198

183:                                              ; preds = %175
  %184 = icmp eq i64 %177, 2
  %185 = load ptr, ptr %0, align 8, !tbaa !97
  br i1 %184, label %186, label %190

186:                                              ; preds = %183
  %187 = getelementptr inbounds nuw i32, ptr %185, i64 %171
  %188 = load i32, ptr %187, align 4, !tbaa !6
  %189 = sext i32 %188 to i64
  br label %198

190:                                              ; preds = %183
  %191 = getelementptr inbounds nuw i8, ptr %185, i64 %171
  %192 = load i8, ptr %191, align 1, !tbaa !19
  %193 = icmp eq i64 %177, 3
  %194 = zext i8 %192 to i64
  %195 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %194
  %196 = ptrtoint ptr %195 to i64
  %197 = select i1 %193, i64 %194, i64 %196
  br label %198

198:                                              ; preds = %179, %186, %190
  %199 = phi i64 [ %182, %179 ], [ %189, %186 ], [ %197, %190 ]
  %200 = inttoptr i64 %199 to ptr
  %201 = tail call fastcc ptr @put_short(ptr noundef %176, ptr noundef %200)
  %202 = add nuw nsw i64 %171, 1
  %203 = icmp eq i64 %202, %5
  br i1 %203, label %167, label %170, !llvm.loop !137

204:                                              ; preds = %167, %36, %11
  %205 = phi ptr [ %38, %36 ], [ %168, %167 ], [ %14, %11 ]
  ret ptr %205
}

; Function Attrs: inlinehint nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc ptr @put_short(ptr noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #26 {
  %3 = load i8, ptr %1, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %85, label %5

5:                                                ; preds = %2
  store i8 %3, ptr %0, align 1, !tbaa !19
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %7 = load i8, ptr %6, align 1, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %85, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 1
  store i8 %7, ptr %10, align 1, !tbaa !19
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %85, label %14

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2
  store i8 %12, ptr %15, align 1, !tbaa !19
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %85, label %19

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3
  store i8 %17, ptr %20, align 1, !tbaa !19
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %85, label %24

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i8 %22, ptr %25, align 1, !tbaa !19
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = icmp eq i8 %27, 0
  br i1 %28, label %85, label %29

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 5
  store i8 %27, ptr %30, align 1, !tbaa !19
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %32 = load i8, ptr %31, align 1, !tbaa !19
  %33 = icmp eq i8 %32, 0
  br i1 %33, label %85, label %34

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 6
  store i8 %32, ptr %35, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 0
  br i1 %38, label %85, label %39

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 7
  store i8 %37, ptr %40, align 1, !tbaa !19
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %42 = load i8, ptr %41, align 1, !tbaa !19
  %43 = icmp eq i8 %42, 0
  br i1 %43, label %85, label %44

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i8 %42, ptr %45, align 1, !tbaa !19
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = icmp eq i8 %47, 0
  br i1 %48, label %85, label %49

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 9
  store i8 %47, ptr %50, align 1, !tbaa !19
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %52 = load i8, ptr %51, align 1, !tbaa !19
  %53 = icmp eq i8 %52, 0
  br i1 %53, label %85, label %54

54:                                               ; preds = %49
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 10
  store i8 %52, ptr %55, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = icmp eq i8 %57, 0
  br i1 %58, label %85, label %59

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 11
  store i8 %57, ptr %60, align 1, !tbaa !19
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %62 = load i8, ptr %61, align 1, !tbaa !19
  %63 = icmp eq i8 %62, 0
  br i1 %63, label %85, label %64

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i8 %62, ptr %65, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %67 = load i8, ptr %66, align 1, !tbaa !19
  %68 = icmp eq i8 %67, 0
  br i1 %68, label %85, label %69

69:                                               ; preds = %64
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 13
  store i8 %67, ptr %70, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %72 = load i8, ptr %71, align 1, !tbaa !19
  %73 = icmp eq i8 %72, 0
  br i1 %73, label %85, label %74

74:                                               ; preds = %69
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 14
  store i8 %72, ptr %75, align 1, !tbaa !19
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = icmp eq i8 %77, 0
  br i1 %78, label %85, label %79

79:                                               ; preds = %74
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 15
  store i8 %77, ptr %80, align 1, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %82 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %81) #41
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %83, ptr noundef nonnull align 1 %81, i64 noundef %82, i1 noundef false) #41
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %82
  br label %88

85:                                               ; preds = %74, %69, %64, %59, %54, %49, %44, %39, %34, %29, %24, %19, %14, %9, %5, %2
  %86 = phi i64 [ 0, %2 ], [ 1, %5 ], [ 2, %9 ], [ 3, %14 ], [ 4, %19 ], [ 5, %24 ], [ 6, %29 ], [ 7, %34 ], [ 8, %39 ], [ 9, %44 ], [ 10, %49 ], [ 11, %54 ], [ 12, %59 ], [ 13, %64 ], [ 14, %69 ], [ 15, %74 ]
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 %86
  br label %88

88:                                               ; preds = %85, %79
  %89 = phi ptr [ %84, %79 ], [ %87, %85 ]
  ret ptr %89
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
  %7 = load i64, ptr %6, align 8, !tbaa !99
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %18, label %9

9:                                                ; preds = %5
  %10 = icmp sgt i64 %7, 1
  br i1 %10, label %11, label %19

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !97
  br label %45

18:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #54
  unreachable

19:                                               ; preds = %115, %9
  %20 = phi i64 [ 0, %9 ], [ %120, %115 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load i64, ptr %21, align 8, !tbaa !95
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %28

24:                                               ; preds = %19
  %25 = load ptr, ptr %0, align 8, !tbaa !97
  %26 = getelementptr inbounds nuw i64, ptr %25, i64 %20
  %27 = load i64, ptr %26, align 8, !tbaa !20
  br label %43

28:                                               ; preds = %19
  %29 = icmp eq i64 %22, 2
  %30 = load ptr, ptr %0, align 8, !tbaa !97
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
  br i1 %122, label %19, label %45, !llvm.loop !139
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #27 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !99
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %12

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load i64, ptr %6, align 8, !tbaa !95
  %8 = icmp ult i64 %7, 2
  %9 = icmp eq i64 %7, 2
  %10 = icmp eq i64 %7, 3
  %11 = load ptr, ptr %0, align 8, !tbaa !97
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
  br i1 %38, label %12, label %14, !llvm.loop !140
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %4) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %4) #54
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
  tail call fastcc void @out_of_memory() #54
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
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef zeroext true)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 24
  store i64 %35, ptr %44, align 8, !tbaa !95
  %45 = getelementptr inbounds nuw i8, ptr %43, i64 32
  store ptr %45, ptr %43, align 8, !tbaa !97
  br label %54

46:                                               ; preds = %29
  %47 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store i64 %35, ptr %48, align 8, !tbaa !95
  %49 = icmp eq i64 %30, 0
  br i1 %49, label %52, label %50

50:                                               ; preds = %46
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext false)
  store ptr %51, ptr %47, align 8, !tbaa !97
  br label %54

52:                                               ; preds = %46
  %53 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store i64 %30, ptr %53, align 8, !tbaa !98
  br label %58

54:                                               ; preds = %41, %50
  %55 = phi ptr [ %43, %41 ], [ %47, %50 ]
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  store i64 %30, ptr %56, align 8, !tbaa !98
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 24
  br label %61

58:                                               ; preds = %84, %52
  %59 = phi ptr [ %47, %52 ], [ %55, %84 ]
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  store i64 %30, ptr %60, align 8, !tbaa !99
  ret ptr %59

61:                                               ; preds = %54, %84
  %62 = phi i64 [ 0, %54 ], [ %85, %84 ]
  %63 = mul nsw i64 %62, %2
  %64 = add nsw i64 %63, %0
  %65 = load i64, ptr %57, align 8, !tbaa !95
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %61
  %68 = load ptr, ptr %55, align 8, !tbaa !97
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
  %73 = load ptr, ptr %55, align 8, !tbaa !97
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
  %82 = load ptr, ptr %55, align 8, !tbaa !97
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 %62
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  %85 = add nuw nsw i64 %62, 1
  %86 = icmp eq i64 %85, %30
  br i1 %86, label %58, label %61, !llvm.loop !141
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Known, align 8
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = icmp eq i64 %3, 0
  br i1 %4, label %80, label %5

5:                                                ; preds = %1
  %6 = icmp ult i64 %3, 8
  br i1 %6, label %56, label %7

7:                                                ; preds = %5
  %8 = icmp ult i64 %3, 64
  br i1 %8, label %40, label %9

9:                                                ; preds = %7
  %10 = and i64 %3, 56
  %11 = and i64 %3, -64
  br label %12

12:                                               ; preds = %12, %9
  %13 = phi i64 [ 0, %9 ], [ %30, %12 ]
  %14 = phi <16 x i8> [ zeroinitializer, %9 ], [ %26, %12 ]
  %15 = phi <16 x i8> [ zeroinitializer, %9 ], [ %27, %12 ]
  %16 = phi <16 x i8> [ zeroinitializer, %9 ], [ %28, %12 ]
  %17 = phi <16 x i8> [ zeroinitializer, %9 ], [ %29, %12 ]
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 %13
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 48
  %22 = load <16 x i8>, ptr %18, align 1, !tbaa !19
  %23 = load <16 x i8>, ptr %19, align 1, !tbaa !19
  %24 = load <16 x i8>, ptr %20, align 1, !tbaa !19
  %25 = load <16 x i8>, ptr %21, align 1, !tbaa !19
  %26 = or <16 x i8> %22, %14
  %27 = or <16 x i8> %23, %15
  %28 = or <16 x i8> %24, %16
  %29 = or <16 x i8> %25, %17
  %30 = add nuw i64 %13, 64
  %31 = icmp eq i64 %30, %11
  br i1 %31, label %32, label %12, !llvm.loop !142

32:                                               ; preds = %12
  %33 = or <16 x i8> %27, %26
  %34 = or <16 x i8> %28, %33
  %35 = or <16 x i8> %29, %34
  %36 = tail call i8 @llvm.vector.reduce.or.v16i8(<16 x i8> %35)
  %37 = icmp eq i64 %3, %11
  br i1 %37, label %59, label %38

38:                                               ; preds = %32
  %39 = icmp eq i64 %10, 0
  br i1 %39, label %56, label %40, !prof !143

40:                                               ; preds = %7, %38
  %41 = phi i64 [ %11, %38 ], [ 0, %7 ]
  %42 = phi i8 [ %36, %38 ], [ 0, %7 ]
  %43 = and i64 %3, -8
  %44 = insertelement <8 x i8> <i8 poison, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0>, i8 %42, i64 0
  br label %45

45:                                               ; preds = %45, %40
  %46 = phi i64 [ %41, %40 ], [ %51, %45 ]
  %47 = phi <8 x i8> [ %44, %40 ], [ %50, %45 ]
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 %46
  %49 = load <8 x i8>, ptr %48, align 1, !tbaa !19
  %50 = or <8 x i8> %49, %47
  %51 = add nuw i64 %46, 8
  %52 = icmp eq i64 %51, %43
  br i1 %52, label %53, label %45, !llvm.loop !144

53:                                               ; preds = %45
  %54 = tail call i8 @llvm.vector.reduce.or.v8i8(<8 x i8> %50)
  %55 = icmp eq i64 %3, %43
  br i1 %55, label %59, label %56

56:                                               ; preds = %5, %38, %53
  %57 = phi i8 [ 0, %5 ], [ %36, %38 ], [ %54, %53 ]
  %58 = phi i64 [ 0, %5 ], [ %11, %38 ], [ %43, %53 ]
  br label %62

59:                                               ; preds = %62, %53, %32
  %60 = phi i8 [ %54, %53 ], [ %36, %32 ], [ %67, %62 ]
  %61 = icmp sgt i8 %60, -1
  br i1 %61, label %70, label %94

62:                                               ; preds = %56, %62
  %63 = phi i8 [ %67, %62 ], [ %57, %56 ]
  %64 = phi i64 [ %68, %62 ], [ %58, %56 ]
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 %64
  %66 = load i8, ptr %65, align 1, !tbaa !19
  %67 = or i8 %66, %63
  %68 = add nuw i64 %64, 1
  %69 = icmp eq i64 %68, %3
  br i1 %69, label %59, label %62, !llvm.loop !145

70:                                               ; preds = %59
  %71 = icmp sgt i64 %3, 576460752303423487
  br i1 %71, label %72, label %73

72:                                               ; preds = %70
  tail call fastcc void @out_of_memory() #54
  unreachable

73:                                               ; preds = %70
  %74 = icmp ult i64 %3, 65
  br i1 %74, label %75, label %83

75:                                               ; preds = %73
  %76 = add nuw nsw i64 %3, 32
  %77 = tail call fastcc ptr @rt_alloc(i64 noundef %76, i1 noundef zeroext true)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 24
  store i64 4, ptr %78, align 8, !tbaa !95
  %79 = getelementptr inbounds nuw i8, ptr %77, i64 32
  store ptr %79, ptr %77, align 8, !tbaa !97
  br label %87

80:                                               ; preds = %1
  %81 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  store <2 x i64> <i64 0, i64 4>, ptr %82, align 8, !tbaa !22
  br label %91

83:                                               ; preds = %73
  %84 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 24
  store i64 4, ptr %85, align 8, !tbaa !95
  %86 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  store ptr %86, ptr %84, align 8, !tbaa !97
  br label %87

87:                                               ; preds = %83, %75
  %88 = phi ptr [ %84, %83 ], [ %77, %75 ]
  %89 = phi ptr [ %86, %83 ], [ %79, %75 ]
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 16
  store i64 %3, ptr %90, align 8, !tbaa !98
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %89, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #41
  br label %91

91:                                               ; preds = %80, %87
  %92 = phi ptr [ %81, %80 ], [ %88, %87 ]
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 8
  store i64 %3, ptr %93, align 8, !tbaa !99
  br label %174

94:                                               ; preds = %59
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %95 = ptrtoint ptr %0 to i64
  %96 = lshr i64 %95, 4
  %97 = and i64 %96, 15
  %98 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %97
  %99 = load ptr, ptr %98, align 8, !tbaa !65, !noalias !146
  %100 = icmp eq ptr %99, %0
  br i1 %100, label %101, label %102

101:                                              ; preds = %94
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %98, i64 24, i1 false), !tbaa.struct !70
  br label %103

102:                                              ; preds = %94
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %2, ptr noundef nonnull %0)
  br label %103

103:                                              ; preds = %101, %102
  %104 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %105 = load i64, ptr %104, align 8, !tbaa !71
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %106 = icmp sgt i64 %105, 576460752303423487
  br i1 %106, label %107, label %108

107:                                              ; preds = %103
  tail call fastcc void @out_of_memory() #54
  unreachable

108:                                              ; preds = %103
  %109 = shl i64 %105, 3
  %110 = icmp sgt i64 %105, 0
  %111 = icmp ult i64 %109, 65
  %112 = and i1 %110, %111
  br i1 %112, label %113, label %118

113:                                              ; preds = %108
  %114 = add nuw nsw i64 %109, 32
  %115 = tail call fastcc ptr @rt_alloc(i64 noundef %114, i1 noundef zeroext true)
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 24
  store i64 1, ptr %116, align 8, !tbaa !95
  %117 = getelementptr inbounds nuw i8, ptr %115, i64 32
  store ptr %117, ptr %115, align 8, !tbaa !97
  br label %124

118:                                              ; preds = %108
  %119 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 24
  store i64 1, ptr %120, align 8, !tbaa !95
  %121 = icmp eq i64 %105, 0
  br i1 %121, label %124, label %122

122:                                              ; preds = %118
  %123 = tail call fastcc ptr @rt_alloc(i64 noundef %109, i1 noundef zeroext true)
  store ptr %123, ptr %119, align 8, !tbaa !97
  br label %124

124:                                              ; preds = %113, %118, %122
  %125 = phi ptr [ %119, %118 ], [ %119, %122 ], [ %115, %113 ]
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 16
  store i64 %105, ptr %126, align 8, !tbaa !98
  %127 = load i8, ptr %0, align 1, !tbaa !19
  %128 = icmp eq i8 %127, 0
  br i1 %128, label %174, label %129

129:                                              ; preds = %124
  %130 = getelementptr inbounds nuw i8, ptr %125, i64 8
  br label %131

131:                                              ; preds = %166, %129
  %132 = phi i8 [ %127, %129 ], [ %172, %166 ]
  %133 = phi ptr [ %0, %129 ], [ %171, %166 ]
  br label %134

134:                                              ; preds = %131, %134
  %135 = phi ptr [ %136, %134 ], [ %133, %131 ]
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 1
  %137 = load i8, ptr %136, align 1, !tbaa !19
  %138 = icmp slt i8 %137, -64
  br i1 %138, label %134, label %139, !llvm.loop !78

139:                                              ; preds = %134
  %140 = ptrtoint ptr %136 to i64
  %141 = ptrtoint ptr %133 to i64
  %142 = sub i64 %140, %141
  %143 = icmp sgt i8 %132, -1
  br i1 %143, label %144, label %147

144:                                              ; preds = %139
  %145 = zext nneg i8 %132 to i64
  %146 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %145
  br label %158

147:                                              ; preds = %139, %147
  %148 = phi ptr [ %149, %147 ], [ %133, %139 ]
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 1
  %150 = load i8, ptr %149, align 1, !tbaa !19
  %151 = icmp slt i8 %150, -64
  br i1 %151, label %147, label %152, !llvm.loop !78

152:                                              ; preds = %147
  %153 = ptrtoint ptr %149 to i64
  %154 = sub i64 %153, %141
  %155 = add i64 %154, 1
  %156 = tail call fastcc ptr @rt_alloc(i64 noundef %155, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %156, ptr noundef nonnull readonly align 1 dereferenceable(1) %133, i64 noundef %154, i1 noundef false) #41
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 %154
  store i8 0, ptr %157, align 1, !tbaa !19
  br label %158

158:                                              ; preds = %144, %152
  %159 = phi ptr [ %146, %144 ], [ %156, %152 ]
  %160 = ptrtoint ptr %159 to i64
  %161 = load i64, ptr %130, align 8, !tbaa !99
  %162 = load i64, ptr %126, align 8, !tbaa !98
  %163 = icmp eq i64 %161, %162
  br i1 %163, label %164, label %166

164:                                              ; preds = %158
  tail call fastcc void @grow(ptr noundef nonnull %125)
  %165 = load i64, ptr %130, align 8, !tbaa !99
  br label %166

166:                                              ; preds = %158, %164
  %167 = phi i64 [ %165, %164 ], [ %161, %158 ]
  %168 = load ptr, ptr %125, align 8, !tbaa !97
  %169 = add i64 %167, 1
  store i64 %169, ptr %130, align 8, !tbaa !99
  %170 = getelementptr inbounds nuw i64, ptr %168, i64 %167
  store i64 %160, ptr %170, align 8, !tbaa !20
  %171 = getelementptr inbounds nuw i8, ptr %133, i64 %142
  %172 = load i8, ptr %171, align 1, !tbaa !19
  %173 = icmp eq i8 %172, 0
  br i1 %173, label %174, label %131, !llvm.loop !149

174:                                              ; preds = %166, %124, %91
  %175 = phi ptr [ %92, %91 ], [ %125, %124 ], [ %125, %166 ]
  ret ptr %175
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %3 = icmp sgt i64 %2, 576460752303423487
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #54
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, -1
  %7 = icmp ult i64 %6, 64
  br i1 %7, label %8, label %13

8:                                                ; preds = %5
  %9 = add nuw nsw i64 %2, 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 3, ptr %11, align 8, !tbaa !95
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store ptr %12, ptr %10, align 8, !tbaa !97
  br label %21

13:                                               ; preds = %5
  %14 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 3, ptr %15, align 8, !tbaa !95
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 0, ptr %18, align 8, !tbaa !98
  br label %25

19:                                               ; preds = %13
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef zeroext false)
  store ptr %20, ptr %14, align 8, !tbaa !97
  br label %21

21:                                               ; preds = %19, %8
  %22 = phi ptr [ %14, %19 ], [ %10, %8 ]
  %23 = phi ptr [ %20, %19 ], [ %12, %8 ]
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store i64 %2, ptr %24, align 8, !tbaa !98
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %23, ptr noundef nonnull align 1 %0, i64 noundef %2, i1 noundef false) #41
  br label %25

25:                                               ; preds = %17, %21
  %26 = phi ptr [ %14, %17 ], [ %22, %21 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 %2, ptr %27, align 8, !tbaa !99
  ret ptr %26
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.18, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %11 = icmp eq ptr %10, null
  br i1 %11, label %41, label %27

12:                                               ; preds = %7
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %41, label %15

15:                                               ; preds = %12
  %16 = load i8, ptr %1, align 1, !tbaa !19
  br label %17

17:                                               ; preds = %15, %17
  %18 = phi i8 [ %13, %15 ], [ %25, %17 ]
  %19 = phi i64 [ 1, %15 ], [ %23, %17 ]
  %20 = phi ptr [ %0, %15 ], [ %24, %17 ]
  %21 = icmp eq i8 %18, %16
  %22 = zext i1 %21 to i64
  %23 = add nuw nsw i64 %19, %22
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %25 = load i8, ptr %24, align 1, !tbaa !19
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %34, label %17, !llvm.loop !150

27:                                               ; preds = %9, %27
  %28 = phi ptr [ %32, %27 ], [ %10, %9 ]
  %29 = phi i64 [ %30, %27 ], [ 1, %9 ]
  %30 = add nuw nsw i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %4
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #41
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %27, !llvm.loop !151

34:                                               ; preds = %27, %17
  %35 = phi i64 [ %23, %17 ], [ %30, %27 ]
  %36 = icmp sgt i64 %35, 576460752303423487
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call fastcc void @out_of_memory() #54
  unreachable

38:                                               ; preds = %34
  %39 = shl i64 %35, 3
  %40 = icmp ult i64 %39, 65
  br i1 %40, label %41, label %48

41:                                               ; preds = %12, %9, %38
  %42 = phi i64 [ %39, %38 ], [ 8, %9 ], [ 8, %12 ]
  %43 = phi i64 [ %35, %38 ], [ 1, %9 ], [ 1, %12 ]
  %44 = add nuw nsw i64 %42, 32
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef zeroext true)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  store i64 1, ptr %46, align 8, !tbaa !95
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 32
  store ptr %47, ptr %45, align 8, !tbaa !97
  br label %52

48:                                               ; preds = %38
  %49 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 24
  store i64 1, ptr %50, align 8, !tbaa !95
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef zeroext true)
  store ptr %51, ptr %49, align 8, !tbaa !97
  br label %52

52:                                               ; preds = %41, %48
  %53 = phi i64 [ %43, %41 ], [ %35, %48 ]
  %54 = phi ptr [ %45, %41 ], [ %49, %48 ]
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 16
  store i64 %53, ptr %55, align 8, !tbaa !98
  %56 = add nsw i64 %53, -1
  %57 = icmp eq i64 %56, 0
  br i1 %57, label %91, label %58

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 8
  br label %60

60:                                               ; preds = %58, %83
  %61 = phi i64 [ %56, %58 ], [ %89, %83 ]
  %62 = phi ptr [ %0, %58 ], [ %88, %83 ]
  br i1 %8, label %63, label %67

63:                                               ; preds = %60
  %64 = load i8, ptr %1, align 1, !tbaa !19
  %65 = sext i8 %64 to i32
  %66 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %62, i32 noundef %65) #41
  br label %69

67:                                               ; preds = %60
  %68 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %62, ptr noundef nonnull dereferenceable(1) %1) #41
  br label %69

69:                                               ; preds = %67, %63
  %70 = phi ptr [ %66, %63 ], [ %68, %67 ]
  %71 = ptrtoint ptr %70 to i64
  %72 = ptrtoint ptr %62 to i64
  %73 = sub i64 %71, %72
  %74 = add i64 %73, 1
  %75 = tail call fastcc ptr @rt_alloc(i64 noundef %74, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %75, ptr noundef nonnull readonly align 1 %62, i64 noundef %73, i1 noundef false) #41
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 %73
  store i8 0, ptr %76, align 1, !tbaa !19
  %77 = ptrtoint ptr %75 to i64
  %78 = load i64, ptr %59, align 8, !tbaa !99
  %79 = load i64, ptr %55, align 8, !tbaa !98
  %80 = icmp eq i64 %78, %79
  br i1 %80, label %81, label %83

81:                                               ; preds = %69
  tail call fastcc void @grow(ptr noundef nonnull %54)
  %82 = load i64, ptr %59, align 8, !tbaa !99
  br label %83

83:                                               ; preds = %69, %81
  %84 = phi i64 [ %82, %81 ], [ %78, %69 ]
  %85 = load ptr, ptr %54, align 8, !tbaa !97
  %86 = add i64 %84, 1
  store i64 %86, ptr %59, align 8, !tbaa !99
  %87 = getelementptr inbounds nuw i64, ptr %85, i64 %84
  store i64 %77, ptr %87, align 8, !tbaa !20
  %88 = getelementptr inbounds nuw i8, ptr %70, i64 %4
  %89 = add nsw i64 %61, -1
  %90 = icmp eq i64 %89, 0
  br i1 %90, label %91, label %60, !llvm.loop !152

91:                                               ; preds = %83, %52
  %92 = phi ptr [ %0, %52 ], [ %88, %83 ]
  %93 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %92) #41
  %94 = add i64 %93, 1
  %95 = tail call fastcc ptr @rt_alloc(i64 noundef %94, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %95, ptr noundef nonnull readonly align 1 %92, i64 noundef %93, i1 noundef false) #41
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 %93
  store i8 0, ptr %96, align 1, !tbaa !19
  %97 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !99
  %99 = load i64, ptr %55, align 8, !tbaa !98
  %100 = icmp eq i64 %98, %99
  br i1 %100, label %101, label %103

101:                                              ; preds = %91
  tail call fastcc void @grow(ptr noundef nonnull %54)
  %102 = load i64, ptr %97, align 8, !tbaa !99
  br label %103

103:                                              ; preds = %91, %101
  %104 = phi i64 [ %102, %101 ], [ %98, %91 ]
  %105 = ptrtoint ptr %95 to i64
  %106 = load ptr, ptr %54, align 8, !tbaa !97
  %107 = add i64 %104, 1
  store i64 %107, ptr %97, align 8, !tbaa !99
  %108 = getelementptr inbounds nuw i64, ptr %106, i64 %104
  store i64 %105, ptr %108, align 8, !tbaa !20
  ret ptr %54
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %3, align 8, !tbaa !22
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %47, label %6

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %8

8:                                                ; preds = %14, %6
  %9 = phi i8 [ %4, %6 ], [ %15, %14 ]
  %10 = phi ptr [ %0, %6 ], [ %16, %14 ]
  switch i8 %9, label %17 [
    i8 32, label %11
    i8 13, label %11
    i8 12, label %11
    i8 11, label %11
    i8 10, label %11
    i8 9, label %11
  ]

11:                                               ; preds = %8, %8, %8, %8, %8, %8
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %13 = load i8, ptr %12, align 1, !tbaa !19
  br label %14

14:                                               ; preds = %11, %44
  %15 = phi i8 [ %13, %11 ], [ %45, %44 ]
  %16 = phi ptr [ %12, %11 ], [ %19, %44 ]
  br label %8, !llvm.loop !153

17:                                               ; preds = %8, %20
  %18 = phi i8 [ %22, %20 ], [ %9, %8 ]
  %19 = phi ptr [ %21, %20 ], [ %10, %8 ]
  switch i8 %18, label %20 [
    i8 0, label %23
    i8 32, label %23
    i8 13, label %23
    i8 12, label %23
    i8 11, label %23
    i8 10, label %23
    i8 9, label %23
  ]

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !19
  br label %17, !llvm.loop !154

23:                                               ; preds = %17, %17, %17, %17, %17, %17, %17
  %24 = icmp ugt ptr %19, %10
  br i1 %24, label %25, label %44

25:                                               ; preds = %23
  %26 = ptrtoint ptr %19 to i64
  %27 = ptrtoint ptr %10 to i64
  %28 = sub i64 %26, %27
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %30, ptr noundef nonnull readonly align 1 %10, i64 noundef %28, i1 noundef false) #41
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %28
  store i8 0, ptr %31, align 1, !tbaa !19
  %32 = ptrtoint ptr %30 to i64
  %33 = load i64, ptr %7, align 8, !tbaa !99
  %34 = load i64, ptr %3, align 8, !tbaa !98
  %35 = icmp eq i64 %33, %34
  br i1 %35, label %36, label %38

36:                                               ; preds = %25
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %37 = load i64, ptr %7, align 8, !tbaa !99
  br label %38

38:                                               ; preds = %25, %36
  %39 = phi i64 [ %37, %36 ], [ %33, %25 ]
  %40 = load ptr, ptr %2, align 8, !tbaa !97
  %41 = add i64 %39, 1
  store i64 %41, ptr %7, align 8, !tbaa !99
  %42 = getelementptr inbounds nuw i64, ptr %40, i64 %39
  store i64 %32, ptr %42, align 8, !tbaa !20
  %43 = load i8, ptr %19, align 1, !tbaa !19
  br label %44

44:                                               ; preds = %38, %23
  %45 = phi i8 [ %43, %38 ], [ %18, %23 ]
  %46 = icmp eq i8 %45, 0
  br i1 %46, label %47, label %14

47:                                               ; preds = %44, %1
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lines(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %3, align 8, !tbaa !22
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %42, label %6

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %8

8:                                                ; preds = %6, %30
  %9 = phi ptr [ %0, %6 ], [ %39, %30 ]
  %10 = tail call i64 @strcspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.6)
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %19, label %12

12:                                               ; preds = %8
  %13 = getelementptr i8, ptr %9, i64 %10
  %14 = getelementptr i8, ptr %13, i64 -1
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 13
  %17 = sext i1 %16 to i64
  %18 = add i64 %10, %17
  br label %19

19:                                               ; preds = %12, %8
  %20 = phi i64 [ 0, %8 ], [ %18, %12 ]
  %21 = add i64 %20, 1
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %22, ptr noundef nonnull readonly align 1 %9, i64 noundef %20, i1 noundef false) #41
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %20
  store i8 0, ptr %23, align 1, !tbaa !19
  %24 = ptrtoint ptr %22 to i64
  %25 = load i64, ptr %7, align 8, !tbaa !99
  %26 = load i64, ptr %3, align 8, !tbaa !98
  %27 = icmp eq i64 %25, %26
  br i1 %27, label %28, label %30

28:                                               ; preds = %19
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %29 = load i64, ptr %7, align 8, !tbaa !99
  br label %30

30:                                               ; preds = %19, %28
  %31 = phi i64 [ %29, %28 ], [ %25, %19 ]
  %32 = load ptr, ptr %2, align 8, !tbaa !97
  %33 = add i64 %31, 1
  store i64 %33, ptr %7, align 8, !tbaa !99
  %34 = getelementptr inbounds nuw i64, ptr %32, i64 %31
  store i64 %24, ptr %34, align 8, !tbaa !20
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = icmp eq i8 %36, 10
  %38 = zext i1 %37 to i64
  %39 = getelementptr i8, ptr %35, i64 %38
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = icmp eq i8 %40, 0
  br i1 %41, label %42, label %8, !llvm.loop !155

42:                                               ; preds = %30, %1
  ret ptr %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_wrap(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  %5 = icmp slt i64 %1, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.19, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %9 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %10, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !99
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
  %24 = load i64, ptr %15, align 8, !tbaa !95
  %25 = icmp ult i64 %24, 2
  br i1 %25, label %26, label %30

26:                                               ; preds = %20
  %27 = load ptr, ptr %8, align 8, !tbaa !97
  %28 = getelementptr inbounds nuw i64, ptr %27, i64 %23
  %29 = load i64, ptr %28, align 8, !tbaa !20
  br label %45

30:                                               ; preds = %20
  %31 = icmp eq i64 %24, 2
  %32 = load ptr, ptr %8, align 8, !tbaa !97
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %48 = lshr i64 %46, 4
  %49 = and i64 %48, 15
  %50 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !65, !noalias !156
  %52 = icmp eq ptr %51, %47
  br i1 %52, label %53, label %54

53:                                               ; preds = %45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %50, i64 24, i1 false), !tbaa.struct !70
  br label %55

54:                                               ; preds = %45
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %47)
  br label %55

55:                                               ; preds = %53, %54
  %56 = load i64, ptr %16, align 8, !tbaa !71
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  %57 = icmp eq ptr %21, null
  br i1 %57, label %85, label %58

58:                                               ; preds = %55
  %59 = add i64 %22, 1
  %60 = add i64 %59, %56
  %61 = icmp sgt i64 %60, %1
  br i1 %61, label %73, label %62

62:                                               ; preds = %58
  %63 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %21) #41
  %64 = add i64 %63, 2
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %64, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %65, ptr noundef nonnull readonly align 1 %21, i64 noundef %63, i1 noundef false) #41
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 %63
  store i16 32, ptr %66, align 1
  %67 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %65) #41
  %68 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %47) #41
  %69 = add i64 %68, 1
  %70 = add i64 %69, %67
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %65, i64 noundef %67, i1 noundef false) #41
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %67
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %72, ptr noundef nonnull readonly align 1 %47, i64 noundef %69, i1 noundef false) #41
  br label %85

73:                                               ; preds = %58
  %74 = ptrtoint ptr %21 to i64
  %75 = load i64, ptr %17, align 8, !tbaa !99
  %76 = load i64, ptr %10, align 8, !tbaa !98
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %73
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %79 = load i64, ptr %17, align 8, !tbaa !99
  br label %80

80:                                               ; preds = %73, %78
  %81 = phi i64 [ %79, %78 ], [ %75, %73 ]
  %82 = load ptr, ptr %9, align 8, !tbaa !97
  %83 = add i64 %81, 1
  store i64 %83, ptr %17, align 8, !tbaa !99
  %84 = getelementptr inbounds nuw i64, ptr %82, i64 %81
  store i64 %74, ptr %84, align 8, !tbaa !20
  br label %85

85:                                               ; preds = %80, %55, %62
  %86 = phi i64 [ %60, %62 ], [ %56, %55 ], [ %56, %80 ]
  %87 = phi ptr [ %71, %62 ], [ %47, %55 ], [ %47, %80 ]
  %88 = add nuw nsw i64 %23, 1
  %89 = load i64, ptr %11, align 8, !tbaa !99
  %90 = icmp ult i64 %88, %89
  br i1 %90, label %20, label %18, !llvm.loop !159

91:                                               ; preds = %18
  %92 = ptrtoint ptr %87 to i64
  %93 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %94 = load i64, ptr %93, align 8, !tbaa !99
  %95 = load i64, ptr %10, align 8, !tbaa !98
  %96 = icmp eq i64 %94, %95
  br i1 %96, label %97, label %99

97:                                               ; preds = %91
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %98 = load i64, ptr %93, align 8, !tbaa !99
  br label %99

99:                                               ; preds = %91, %97
  %100 = phi i64 [ %98, %97 ], [ %94, %91 ]
  %101 = load ptr, ptr %9, align 8, !tbaa !97
  %102 = add i64 %100, 1
  store i64 %102, ptr %93, align 8, !tbaa !99
  %103 = getelementptr inbounds nuw i64, ptr %101, i64 %100
  store i64 %92, ptr %103, align 8, !tbaa !20
  br label %104

104:                                              ; preds = %7, %99, %18
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %3, align 8, !tbaa !22
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %87, label %6

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %8

8:                                                ; preds = %25, %6
  %9 = phi i8 [ %4, %6 ], [ %26, %25 ]
  %10 = phi ptr [ %0, %6 ], [ %27, %25 ]
  %11 = and i8 %9, -33
  %12 = add i8 %11, -65
  %13 = icmp ult i8 %12, 26
  br i1 %13, label %28, label %14

14:                                               ; preds = %8
  %15 = add i8 %9, -48
  %16 = icmp ult i8 %15, 10
  %17 = icmp eq i8 %9, 95
  %18 = or i1 %17, %16
  %19 = icmp slt i8 %9, 0
  %20 = or i1 %19, %18
  br i1 %20, label %28, label %21

21:                                               ; preds = %14
  %22 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %28, label %25

25:                                               ; preds = %21, %84
  %26 = phi i8 [ %23, %21 ], [ %85, %84 ]
  %27 = phi ptr [ %22, %21 ], [ %33, %84 ]
  br label %8, !llvm.loop !160

28:                                               ; preds = %8, %21, %14
  %29 = phi i8 [ %9, %8 ], [ 0, %21 ], [ %9, %14 ]
  %30 = phi ptr [ %10, %8 ], [ %22, %21 ], [ %10, %14 ]
  br label %31

31:                                               ; preds = %61, %28
  %32 = phi i8 [ %29, %28 ], [ %63, %61 ]
  %33 = phi ptr [ %30, %28 ], [ %62, %61 ]
  %34 = and i8 %32, -33
  %35 = add i8 %34, -65
  %36 = icmp ult i8 %35, 26
  br i1 %36, label %61, label %37

37:                                               ; preds = %31
  %38 = add i8 %32, -48
  %39 = icmp ult i8 %38, 10
  %40 = icmp eq i8 %32, 95
  %41 = or i1 %40, %39
  %42 = icmp slt i8 %32, 0
  %43 = or i1 %42, %41
  br i1 %43, label %61, label %44

44:                                               ; preds = %37
  %45 = icmp eq i8 %32, 39
  %46 = icmp ugt ptr %33, %30
  %47 = and i1 %46, %45
  br i1 %47, label %48, label %64

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %50 = load i8, ptr %49, align 1, !tbaa !19
  %51 = and i8 %50, -33
  %52 = add i8 %51, -65
  %53 = icmp ult i8 %52, 26
  br i1 %53, label %61, label %54

54:                                               ; preds = %48
  %55 = add i8 %50, -48
  %56 = icmp ult i8 %55, 10
  %57 = icmp eq i8 %50, 95
  %58 = or i1 %57, %56
  %59 = icmp slt i8 %50, 0
  %60 = or i1 %59, %58
  br i1 %60, label %61, label %65

61:                                               ; preds = %48, %31, %37, %54
  %62 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %63 = load i8, ptr %62, align 1, !tbaa !19
  br label %31, !llvm.loop !161

64:                                               ; preds = %44
  br i1 %46, label %65, label %84

65:                                               ; preds = %54, %64
  %66 = ptrtoint ptr %33 to i64
  %67 = ptrtoint ptr %30 to i64
  %68 = sub i64 %66, %67
  %69 = add i64 %68, 1
  %70 = tail call fastcc ptr @rt_alloc(i64 noundef %69, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %70, ptr noundef nonnull readonly align 1 %30, i64 noundef %68, i1 noundef false) #41
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 %68
  store i8 0, ptr %71, align 1, !tbaa !19
  %72 = ptrtoint ptr %70 to i64
  %73 = load i64, ptr %7, align 8, !tbaa !99
  %74 = load i64, ptr %3, align 8, !tbaa !98
  %75 = icmp eq i64 %73, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %65
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %77 = load i64, ptr %7, align 8, !tbaa !99
  br label %78

78:                                               ; preds = %65, %76
  %79 = phi i64 [ %77, %76 ], [ %73, %65 ]
  %80 = load ptr, ptr %2, align 8, !tbaa !97
  %81 = add i64 %79, 1
  store i64 %81, ptr %7, align 8, !tbaa !99
  %82 = getelementptr inbounds nuw i64, ptr %80, i64 %79
  store i64 %72, ptr %82, align 8, !tbaa !20
  %83 = load i8, ptr %33, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %78, %64
  %85 = phi i8 [ %83, %78 ], [ %32, %64 ]
  %86 = icmp eq i8 %85, 0
  br i1 %86, label %87, label %25

87:                                               ; preds = %84, %1
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %0, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !162
  %7 = icmp ne i64 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 29
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !166
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_filled(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr %0, align 8, !tbaa !167
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7, !prof !168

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
  store i64 %1, ptr %6, align 8, !tbaa !95
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %7, align 8, !tbaa !98
  br label %15

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %10 = trunc i64 %1 to i8
  %11 = and i8 %10, 1
  store i8 %11, ptr %9, align 4, !tbaa !162
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 29
  %13 = lshr i8 %10, 1
  %14 = and i8 %13, 1
  store i8 %14, ptr %12, align 1, !tbaa !166
  br label %15

15:                                               ; preds = %8, %5
  store ptr %4, ptr %0, align 8, !tbaa !167
  ret ptr %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal nonnull ptr @rt_seen(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = load ptr, ptr %0, align 8, !tbaa !167
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %12, !prof !168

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
  %5 = load i8, ptr %4, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !169

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %35

31:                                               ; preds = %23
  %32 = load ptr, ptr %0, align 8, !tbaa !170
  %33 = getelementptr inbounds nuw %struct.Entry, ptr %32, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  br label %177

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %37 = load i32, ptr %36, align 4, !tbaa !171
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i32, ptr %38, align 8, !tbaa !172
  %40 = icmp eq i32 %37, %39
  br i1 %40, label %41, label %138

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load i32, ptr %42, align 8, !tbaa !173
  %44 = zext i32 %43 to i64
  %45 = shl nuw nsw i64 %44, 1
  br label %46

46:                                               ; preds = %46, %41
  %47 = phi i64 [ 4, %41 ], [ %49, %46 ]
  %48 = icmp samesign ult i64 %47, %45
  %49 = shl nuw nsw i64 %47, 1
  br i1 %48, label %46, label %50, !llvm.loop !174

50:                                               ; preds = %46
  %51 = icmp samesign ugt i64 %47, 536870912
  br i1 %51, label %52, label %53

52:                                               ; preds = %50
  tail call fastcc void @out_of_memory() #54
  unreachable

53:                                               ; preds = %50
  %54 = load ptr, ptr %0, align 8, !tbaa !170
  %55 = shl nuw nsw i64 %47, 4
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %57 = load i8, ptr %56, align 1, !tbaa !166, !range !46, !noundef !76
  %58 = trunc nuw i8 %57 to i1
  %59 = tail call fastcc ptr @rt_alloc(i64 noundef %55, i1 noundef zeroext %58)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !175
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
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %69, i8 noundef 0, i64 noundef %70, i1 noundef false) #41
  br label %71

71:                                               ; preds = %68, %53
  %72 = load i32, ptr %36, align 4, !tbaa !171
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %81

74:                                               ; preds = %71
  store ptr %59, ptr %0, align 8, !tbaa !170
  store ptr %66, ptr %60, align 8, !tbaa !175
  %75 = trunc nuw nsw i64 %47 to i32
  store i32 %75, ptr %38, align 8, !tbaa !172
  br label %136

76:                                               ; preds = %96
  store ptr %59, ptr %0, align 8, !tbaa !170
  store ptr %66, ptr %60, align 8, !tbaa !175
  %77 = trunc nuw nsw i64 %47 to i32
  store i32 %77, ptr %38, align 8, !tbaa !172
  store i32 %98, ptr %36, align 4, !tbaa !171
  %78 = icmp eq i32 %98, 0
  br i1 %78, label %136, label %79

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %90, ptr noundef nonnull align 8 dereferenceable(16) %91, i64 16, i1 false), !tbaa.struct !122
  %92 = load i32, ptr %85, align 4, !tbaa !6
  %93 = add i32 %84, 1
  %94 = getelementptr inbounds nuw i32, ptr %66, i64 %89
  store i32 %92, ptr %94, align 4, !tbaa !6
  %95 = load i32, ptr %36, align 4, !tbaa !171
  br label %96

96:                                               ; preds = %88, %81
  %97 = phi i32 [ %95, %88 ], [ %82, %81 ]
  %98 = phi i32 [ %93, %88 ], [ %84, %81 ]
  %99 = add nuw nsw i64 %83, 1
  %100 = zext i32 %97 to i64
  %101 = icmp samesign ult i64 %99, %100
  br i1 %101, label %81, label %76, !llvm.loop !176

102:                                              ; preds = %133
  %103 = load i32, ptr %38, align 8, !tbaa !172
  br label %104

104:                                              ; preds = %102, %79
  %105 = phi i32 [ %103, %102 ], [ %77, %79 ]
  %106 = phi i64 [ %134, %102 ], [ 0, %79 ]
  %107 = icmp ult i32 %105, 9
  br i1 %107, label %108, label %110

108:                                              ; preds = %104
  %109 = add nuw nsw i64 %106, 1
  br label %133

110:                                              ; preds = %104
  %111 = zext i32 %105 to i64
  %112 = getelementptr inbounds nuw i32, ptr %66, i64 %111
  %113 = shl i32 %105, 1
  %114 = add i32 %113, -1
  %115 = getelementptr inbounds nuw i32, ptr %66, i64 %106
  %116 = load i32, ptr %115, align 4, !tbaa !6
  %117 = lshr i32 %116, 1
  br label %118

118:                                              ; preds = %118, %110
  %119 = phi i32 [ %117, %110 ], [ %125, %118 ]
  %120 = and i32 %119, %114
  %121 = zext i32 %120 to i64
  %122 = getelementptr inbounds nuw i32, ptr %112, i64 %121
  %123 = load i32, ptr %122, align 4, !tbaa !6
  %124 = icmp eq i32 %123, 0
  %125 = add i32 %119, 1
  br i1 %124, label %126, label %118, !llvm.loop !177

126:                                              ; preds = %118
  %127 = getelementptr inbounds nuw i32, ptr %112, i64 %121
  %128 = sub i32 0, %113
  %129 = and i32 %116, %128
  %130 = add nuw nsw i64 %106, 1
  %131 = trunc nuw i64 %130 to i32
  %132 = or i32 %129, %131
  store i32 %132, ptr %127, align 4, !tbaa !6
  br label %133

133:                                              ; preds = %126, %108
  %134 = phi i64 [ %109, %108 ], [ %130, %126 ]
  %135 = icmp eq i64 %134, %80
  br i1 %135, label %136, label %102, !llvm.loop !178

136:                                              ; preds = %133, %74, %76
  tail call fastcc void @give_back(ptr noundef %54)
  tail call fastcc void @give_back(ptr noundef %61)
  %137 = load i32, ptr %36, align 4, !tbaa !171
  br label %138

138:                                              ; preds = %136, %35
  %139 = phi i32 [ %137, %136 ], [ %37, %35 ]
  %140 = load ptr, ptr %0, align 8, !tbaa !170
  %141 = zext i32 %139 to i64
  %142 = getelementptr inbounds nuw %struct.Entry, ptr %140, i64 %141
  store i64 %1, ptr %142, align 8, !tbaa !20
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 8
  store i64 0, ptr %143, align 8, !tbaa !20
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %145 = load ptr, ptr %144, align 8, !tbaa !175
  %146 = getelementptr inbounds nuw i32, ptr %145, i64 %141
  store i32 %28, ptr %146, align 4, !tbaa !6
  %147 = load i32, ptr %36, align 4, !tbaa !171
  %148 = add i32 %147, 1
  store i32 %148, ptr %36, align 4, !tbaa !171
  %149 = load i32, ptr %38, align 8, !tbaa !172
  %150 = icmp ult i32 %149, 9
  br i1 %150, label %173, label %151

151:                                              ; preds = %138
  %152 = zext i32 %149 to i64
  %153 = getelementptr inbounds nuw i32, ptr %145, i64 %152
  %154 = shl i32 %149, 1
  %155 = add i32 %154, -1
  %156 = zext i32 %147 to i64
  %157 = getelementptr inbounds nuw i32, ptr %145, i64 %156
  %158 = load i32, ptr %157, align 4, !tbaa !6
  %159 = lshr i32 %158, 1
  br label %160

160:                                              ; preds = %160, %151
  %161 = phi i32 [ %159, %151 ], [ %167, %160 ]
  %162 = and i32 %161, %155
  %163 = zext i32 %162 to i64
  %164 = getelementptr inbounds nuw i32, ptr %153, i64 %163
  %165 = load i32, ptr %164, align 4, !tbaa !6
  %166 = icmp eq i32 %165, 0
  %167 = add i32 %161, 1
  br i1 %166, label %168, label %160, !llvm.loop !177

168:                                              ; preds = %160
  %169 = getelementptr inbounds nuw i32, ptr %153, i64 %163
  %170 = sub i32 0, %154
  %171 = and i32 %158, %170
  %172 = or i32 %171, %148
  store i32 %172, ptr %169, align 4, !tbaa !6
  br label %173

173:                                              ; preds = %138, %168
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %175 = load i32, ptr %174, align 8, !tbaa !173
  %176 = add i32 %175, 1
  store i32 %176, ptr %174, align 8, !tbaa !173
  br label %177

177:                                              ; preds = %173, %31
  %178 = phi ptr [ %34, %31 ], [ %143, %173 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %178
}

; Function Attrs: inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2, ptr noundef nonnull writeonly captures(none) %3) unnamed_addr #28 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i32, ptr %5, align 8, !tbaa !173
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %139, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i32, ptr %9, align 8, !tbaa !172
  %11 = icmp ult i32 %10, 9
  br i1 %11, label %12, label %66

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %14 = load i32, ptr %13, align 4, !tbaa !171
  %15 = zext i32 %14 to i64
  %16 = icmp eq i32 %14, 0
  br i1 %16, label %139, label %17

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load ptr, ptr %18, align 8, !tbaa !175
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
  %30 = load ptr, ptr %0, align 8, !tbaa !170
  %31 = getelementptr inbounds nuw %struct.Entry, ptr %30, i64 %25
  %32 = load i64, ptr %31, align 8, !tbaa !179
  %33 = icmp eq i64 %32, %1
  br i1 %33, label %139, label %34

34:                                               ; preds = %29
  %35 = load i8, ptr %20, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %62, label %139, label %63

63:                                               ; preds = %34, %24, %60
  %64 = add nuw nsw i64 %25, 1
  %65 = icmp eq i64 %64, %15
  br i1 %65, label %139, label %24, !llvm.loop !181

66:                                               ; preds = %8
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %68 = load ptr, ptr %67, align 8, !tbaa !175
  %69 = zext i32 %10 to i64
  %70 = getelementptr inbounds nuw i32, ptr %68, i64 %69
  %71 = shl i32 %10, 1
  %72 = add i32 %71, -1
  %73 = lshr i32 %2, 1
  %74 = and i32 %73, %72
  %75 = zext nneg i32 %74 to i64
  %76 = getelementptr inbounds nuw i32, ptr %70, i64 %75
  %77 = load i32, ptr %76, align 4, !tbaa !6
  %78 = icmp eq i32 %77, 0
  br i1 %78, label %139, label %79

79:                                               ; preds = %66
  %80 = sub i32 0, %71
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %82 = inttoptr i64 %1 to ptr
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 1
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 2
  br label %85

85:                                               ; preds = %79, %132
  %86 = phi i32 [ %77, %79 ], [ %137, %132 ]
  %87 = phi i32 [ %74, %79 ], [ %134, %132 ]
  %88 = phi i32 [ %73, %79 ], [ %133, %132 ]
  %89 = xor i32 %86, %2
  %90 = and i32 %89, %80
  %91 = icmp eq i32 %90, 0
  br i1 %91, label %92, label %132

92:                                               ; preds = %85
  %93 = and i32 %86, %72
  %94 = icmp eq i32 %93, 0
  br i1 %94, label %132, label %95

95:                                               ; preds = %92
  %96 = add i32 %93, -1
  %97 = zext i32 %96 to i64
  %98 = load ptr, ptr %0, align 8, !tbaa !170
  %99 = getelementptr inbounds nuw %struct.Entry, ptr %98, i64 %97
  %100 = load i64, ptr %99, align 8, !tbaa !179
  %101 = icmp eq i64 %100, %1
  br i1 %101, label %131, label %102

102:                                              ; preds = %95
  %103 = load i8, ptr %81, align 4, !tbaa !162, !range !46, !noundef !76
  %104 = trunc nuw i8 %103 to i1
  br i1 %104, label %105, label %132

105:                                              ; preds = %102
  %106 = inttoptr i64 %100 to ptr
  %107 = load i8, ptr %106, align 1, !tbaa !19
  %108 = zext i8 %107 to i32
  %109 = load i8, ptr %82, align 1, !tbaa !19
  %110 = zext i8 %109 to i32
  %111 = sub nsw i32 %108, %110
  %112 = icmp ne i32 %111, 0
  %113 = icmp eq i8 %109, 0
  %114 = or i1 %113, %112
  br i1 %114, label %128, label %115

115:                                              ; preds = %105
  %116 = getelementptr inbounds nuw i8, ptr %106, i64 1
  %117 = load i8, ptr %116, align 1, !tbaa !19
  %118 = zext i8 %117 to i32
  %119 = load i8, ptr %83, align 1, !tbaa !19
  %120 = zext i8 %119 to i32
  %121 = sub nsw i32 %118, %120
  %122 = icmp ne i32 %121, 0
  %123 = icmp eq i8 %119, 0
  %124 = or i1 %123, %122
  br i1 %124, label %128, label %125

125:                                              ; preds = %115
  %126 = getelementptr inbounds nuw i8, ptr %106, i64 2
  %127 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %126, ptr noundef nonnull readonly %84)
  br label %128

128:                                              ; preds = %105, %115, %125
  %129 = phi i32 [ %121, %115 ], [ %111, %105 ], [ %127, %125 ]
  %130 = icmp eq i32 %129, 0
  br i1 %130, label %131, label %132

131:                                              ; preds = %95, %128
  store i32 %87, ptr %3, align 4, !tbaa !6
  br label %139

132:                                              ; preds = %102, %85, %92, %128
  %133 = add i32 %88, 1
  %134 = and i32 %133, %72
  %135 = zext i32 %134 to i64
  %136 = getelementptr inbounds nuw i32, ptr %70, i64 %135
  %137 = load i32, ptr %136, align 4, !tbaa !6
  %138 = icmp eq i32 %137, 0
  br i1 %138, label %139, label %85

139:                                              ; preds = %132, %63, %60, %29, %66, %12, %131, %4
  %140 = phi i64 [ -1, %4 ], [ -1, %12 ], [ %97, %131 ], [ %25, %29 ], [ -1, %66 ], [ %25, %60 ], [ -1, %63 ], [ -1, %132 ]
  ret i64 %140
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
  store i64 %2, ptr %9, align 8, !tbaa !95
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 0, ptr %10, align 8, !tbaa !98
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
  store i8 %12, ptr %11, align 4, !tbaa !162
  %13 = icmp ne i64 %3, 0
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 29
  %15 = zext i1 %13 to i8
  store i8 %15, ptr %14, align 1, !tbaa !166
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
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #29 {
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
  %11 = load i64, ptr %10, align 8, !tbaa !99
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %82, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %15

15:                                               ; preds = %13, %38
  %16 = phi i64 [ 0, %13 ], [ %41, %38 ]
  %17 = load i64, ptr %14, align 8, !tbaa !95
  %18 = icmp ult i64 %17, 2
  br i1 %18, label %19, label %23

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8, !tbaa !97
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %16
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %38

23:                                               ; preds = %15
  %24 = icmp eq i64 %17, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !97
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
  %42 = load i64, ptr %10, align 8, !tbaa !99
  %43 = icmp ult i64 %41, %42
  br i1 %43, label %15, label %82, !llvm.loop !182

44:                                               ; preds = %4
  %45 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.21, i64 noundef 6) #41
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %53

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i32, ptr %48, align 8, !tbaa !173
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %53

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 28
  store i8 1, ptr %52, align 4, !tbaa !162
  br label %53

53:                                               ; preds = %51, %47, %44
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #41
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 2
  %56 = load i8, ptr %55, align 1, !tbaa !19
  switch i8 %56, label %82 [
    i8 91, label %57
    i8 123, label %57
  ]

57:                                               ; preds = %53, %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %59 = load i32, ptr %58, align 4, !tbaa !171
  %60 = icmp eq i32 %59, 0
  br i1 %60, label %82, label %61

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %63

63:                                               ; preds = %61, %77
  %64 = phi i32 [ %59, %61 ], [ %78, %77 ]
  %65 = phi i64 [ 0, %61 ], [ %79, %77 ]
  %66 = load ptr, ptr %62, align 8, !tbaa !175
  %67 = getelementptr inbounds nuw i32, ptr %66, i64 %65
  %68 = load i32, ptr %67, align 4, !tbaa !6
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %77, label %70

70:                                               ; preds = %63
  %71 = load ptr, ptr %0, align 8, !tbaa !170
  %72 = getelementptr inbounds nuw %struct.Entry, ptr %71, i64 %65
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !183
  %75 = inttoptr i64 %74 to ptr
  tail call void @rt_text_keys(ptr noundef %75, ptr noundef nonnull %55)
  %76 = load i32, ptr %58, align 4, !tbaa !171
  br label %77

77:                                               ; preds = %63, %70
  %78 = phi i32 [ %64, %63 ], [ %76, %70 ]
  %79 = add nuw nsw i64 %65, 1
  %80 = zext i32 %78 to i64
  %81 = icmp samesign ult i64 %79, %80
  br i1 %81, label %63, label %82, !llvm.loop !184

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
define internal range(i64 -1, 4294967295) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #30 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !169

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %29
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_map_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %21, label %24, label %12, !llvm.loop !169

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  %41 = tail call ptr @rt_join(ptr noundef nonnull @.str.22, ptr noundef %40)
  %42 = tail call ptr @rt_join(ptr noundef %41, ptr noundef nonnull @.str.23)
  tail call void @rt_fail(ptr noundef %42, i32 noundef %2) #54
  unreachable

43:                                               ; preds = %24
  %44 = load ptr, ptr %0, align 8, !tbaa !170
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %30
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !183
  ret i64 %47
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #30 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %21, label %24, label %12, !llvm.loop !169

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %37, label %32

32:                                               ; preds = %24
  %33 = load ptr, ptr %0, align 8, !tbaa !170
  %34 = getelementptr inbounds nuw %struct.Entry, ptr %33, i64 %30
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !183
  br label %37

37:                                               ; preds = %24, %32
  %38 = phi i64 [ %36, %32 ], [ %2, %24 ]
  ret i64 %38
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !169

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
  %33 = load i32, ptr %32, align 8, !tbaa !172
  %34 = icmp ugt i32 %33, 8
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %36 = load ptr, ptr %35, align 8, !tbaa !175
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
  %44 = load ptr, ptr %0, align 8, !tbaa !170
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %29
  %46 = getelementptr inbounds nuw i32, ptr %36, i64 %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %45, i8 0, i64 16, i1 false)
  store i32 0, ptr %46, align 4, !tbaa !6
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %48 = load i32, ptr %47, align 8, !tbaa !173
  %49 = add i32 %48, -1
  store i32 %49, ptr %47, align 8, !tbaa !173
  br label %50

50:                                               ; preds = %23, %43
  %51 = phi i64 [ 1, %43 ], [ 0, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %51
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i8, ptr %2, align 4, !tbaa !162, !range !46, !noundef !76
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %5 = load i8, ptr %4, align 1, !tbaa !166, !range !46, !noundef !76
  %6 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28
  store i8 %3, ptr %7, align 4, !tbaa !162
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 29
  store i8 %5, ptr %8, align 1, !tbaa !166
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %10 = load i32, ptr %9, align 4, !tbaa !171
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
  %18 = load ptr, ptr %13, align 8, !tbaa !175
  %19 = getelementptr inbounds nuw i32, ptr %18, i64 %17
  %20 = load i32, ptr %19, align 4, !tbaa !6
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %30, label %22

22:                                               ; preds = %15
  %23 = load ptr, ptr %0, align 8, !tbaa !170
  %24 = getelementptr inbounds nuw %struct.Entry, ptr %23, i64 %17
  %25 = load i64, ptr %24, align 8, !tbaa !179
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load i64, ptr %26, align 8, !tbaa !183
  %28 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %25)
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i32, ptr %9, align 4, !tbaa !171
  br label %30

30:                                               ; preds = %15, %22
  %31 = phi i32 [ %16, %15 ], [ %29, %22 ]
  %32 = add nuw nsw i64 %17, 1
  %33 = zext i32 %31 to i64
  %34 = icmp samesign ult i64 %32, %33
  br i1 %34, label %15, label %14, !llvm.loop !185
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 4294967296) i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !173
  %4 = zext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #27 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %4 = load i32, ptr %3, align 4, !tbaa !171
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %18

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !175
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
  br i1 %17, label %18, label %10, !llvm.loop !186

18:                                               ; preds = %10, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %11, %10 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !170
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !179
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = load ptr, ptr %0, align 8, !tbaa !170
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !183
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !173
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !162, !range !46, !noundef !76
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
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %8, ptr %17, align 8, !tbaa !95
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !97
  br label %25

19:                                               ; preds = %1
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %8, ptr %21, align 8, !tbaa !95
  %22 = icmp eq i32 %3, 0
  br i1 %22, label %25, label %23

23:                                               ; preds = %19
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %7)
  store ptr %24, ptr %20, align 8, !tbaa !97
  br label %25

25:                                               ; preds = %14, %19, %23
  %26 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store i64 %4, ptr %27, align 8, !tbaa !98
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %29 = load i32, ptr %28, align 4, !tbaa !171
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
  %38 = load ptr, ptr %32, align 8, !tbaa !175
  %39 = getelementptr inbounds nuw i32, ptr %38, i64 %37
  %40 = load i32, ptr %39, align 4, !tbaa !6
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %67, label %42

42:                                               ; preds = %36
  %43 = load ptr, ptr %0, align 8, !tbaa !170
  %44 = getelementptr inbounds nuw %struct.Entry, ptr %43, i64 %37
  %45 = load i64, ptr %44, align 8, !tbaa !179
  %46 = load i64, ptr %33, align 8, !tbaa !95
  %47 = icmp ne i64 %46, 2
  %48 = add i64 %45, 2147483648
  %49 = icmp ult i64 %48, 4294967296
  %50 = select i1 %47, i1 true, i1 %49
  br i1 %50, label %53, label %51

51:                                               ; preds = %42
  tail call fastcc void @widen(ptr noundef nonnull %26, i64 noundef %45)
  %52 = load i64, ptr %33, align 8, !tbaa !95
  br label %53

53:                                               ; preds = %51, %42
  %54 = phi i64 [ %52, %51 ], [ %46, %42 ]
  %55 = icmp eq i64 %54, 2
  br i1 %55, label %56, label %62

56:                                               ; preds = %53
  %57 = trunc i64 %45 to i32
  %58 = load ptr, ptr %26, align 8, !tbaa !97
  %59 = load i64, ptr %34, align 8, !tbaa !99
  %60 = add i64 %59, 1
  store i64 %60, ptr %34, align 8, !tbaa !99
  %61 = getelementptr inbounds nuw i32, ptr %58, i64 %59
  store i32 %57, ptr %61, align 4, !tbaa !6
  br label %67

62:                                               ; preds = %53
  %63 = load ptr, ptr %26, align 8, !tbaa !97
  %64 = load i64, ptr %34, align 8, !tbaa !99
  %65 = add i64 %64, 1
  store i64 %65, ptr %34, align 8, !tbaa !99
  %66 = getelementptr inbounds nuw i64, ptr %63, i64 %64
  store i64 %45, ptr %66, align 8, !tbaa !20
  br label %67

67:                                               ; preds = %56, %62, %36
  %68 = add nuw nsw i64 %37, 1
  %69 = load i32, ptr %28, align 4, !tbaa !171
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %36, label %35, !llvm.loop !187
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !173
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
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 %1, ptr %17, align 8, !tbaa !95
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !97
  br label %26

19:                                               ; preds = %2
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !95
  %22 = icmp eq i32 %4, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %24)
  store ptr %25, ptr %20, align 8, !tbaa !97
  br label %26

26:                                               ; preds = %14, %19, %23
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %5, ptr %28, align 8, !tbaa !98
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %30 = load i32, ptr %29, align 4, !tbaa !171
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
  %40 = load ptr, ptr %34, align 8, !tbaa !175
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
  br i1 %48, label %51, label %41, !llvm.loop !186

49:                                               ; preds = %41
  %50 = icmp sgt i64 %42, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %102, %46, %26
  ret ptr %27

52:                                               ; preds = %49
  %53 = load ptr, ptr %0, align 8, !tbaa !170
  %54 = getelementptr inbounds nuw %struct.Entry, ptr %53, i64 %42
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %56 = load i64, ptr %55, align 8, !tbaa !183
  %57 = load i64, ptr %35, align 8, !tbaa !95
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
  %65 = icmp sgt i8 %64, 0
  br i1 %65, label %66, label %73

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
  %75 = load i64, ptr %36, align 8, !tbaa !99
  %76 = load i64, ptr %28, align 8, !tbaa !98
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %27)
  %79 = load i64, ptr %36, align 8, !tbaa !99
  br label %80

80:                                               ; preds = %78, %74
  %81 = phi i64 [ %79, %78 ], [ %75, %74 ]
  %82 = load i64, ptr %35, align 8, !tbaa !95
  %83 = icmp ult i64 %82, 2
  br i1 %83, label %84, label %87

84:                                               ; preds = %80
  %85 = load ptr, ptr %27, align 8, !tbaa !97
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
  %90 = load ptr, ptr %27, align 8, !tbaa !97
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
  %99 = load ptr, ptr %27, align 8, !tbaa !97
  %100 = getelementptr inbounds i8, ptr %99, i64 %81
  store i8 %98, ptr %100, align 1, !tbaa !19
  %101 = load i64, ptr %36, align 8, !tbaa !99
  br label %102

102:                                              ; preds = %84, %88, %97
  %103 = phi i64 [ %81, %84 ], [ %81, %88 ], [ %101, %97 ]
  %104 = add i64 %103, 1
  store i64 %104, ptr %36, align 8, !tbaa !99
  %105 = add nuw nsw i64 %42, 1
  %106 = load i32, ptr %29, align 4, !tbaa !171
  %107 = zext i32 %106 to i64
  %108 = icmp samesign ult i64 %105, %107
  br i1 %108, label %37, label %51, !llvm.loop !188
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %1, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !162
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 29
  store i8 %6, ptr %7, align 1, !tbaa !166
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !99
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %14

13:                                               ; preds = %37, %2
  ret ptr %3

14:                                               ; preds = %11, %37
  %15 = phi i64 [ 0, %11 ], [ %42, %37 ]
  %16 = load i64, ptr %12, align 8, !tbaa !95
  %17 = icmp ult i64 %16, 2
  br i1 %17, label %18, label %22

18:                                               ; preds = %14
  %19 = load ptr, ptr %0, align 8, !tbaa !97
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %15
  %21 = load i64, ptr %20, align 8, !tbaa !20
  br label %37

22:                                               ; preds = %14
  %23 = icmp eq i64 %16, 2
  %24 = load ptr, ptr %0, align 8, !tbaa !97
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
  %43 = load i64, ptr %8, align 8, !tbaa !99
  %44 = icmp ult i64 %42, %43
  br i1 %44, label %14, label %13, !llvm.loop !189
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_flat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 %1, ptr %4, align 8, !tbaa !95
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %5, align 8, !tbaa !98
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !99
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %12

11:                                               ; preds = %35, %2
  ret ptr %3

12:                                               ; preds = %9, %35
  %13 = phi i64 [ 0, %9 ], [ %38, %35 ]
  %14 = load i64, ptr %10, align 8, !tbaa !95
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !97
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !97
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
  %39 = load i64, ptr %6, align 8, !tbaa !99
  %40 = icmp ult i64 %38, %39
  br i1 %40, label %12, label %11, !llvm.loop !190
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_chunks(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.24, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %8, align 8, !tbaa !22
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !99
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
  %23 = load i64, ptr %13, align 8, !tbaa !99
  %24 = load i64, ptr %8, align 8, !tbaa !98
  %25 = icmp eq i64 %23, %24
  br i1 %25, label %26, label %28

26:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %7)
  %27 = load i64, ptr %13, align 8, !tbaa !99
  br label %28

28:                                               ; preds = %15, %26
  %29 = phi i64 [ %27, %26 ], [ %23, %15 ]
  %30 = load ptr, ptr %7, align 8, !tbaa !97
  %31 = add i64 %29, 1
  store i64 %31, ptr %13, align 8, !tbaa !99
  %32 = getelementptr inbounds nuw i64, ptr %30, i64 %29
  store i64 %22, ptr %32, align 8, !tbaa !20
  %33 = icmp slt i64 %20, %10
  br i1 %33, label %15, label %14, !llvm.loop !191
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_by(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = icmp ne i64 %2, 0
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %8 = zext i1 %6 to i8
  store i8 %8, ptr %7, align 4, !tbaa !162
  %9 = icmp ne i64 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 29
  %11 = zext i1 %9 to i8
  store i8 %11, ptr %10, align 1, !tbaa !166
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !99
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
  %21 = load i64, ptr %16, align 8, !tbaa !95
  %22 = icmp ult i64 %21, 2
  br i1 %22, label %23, label %27

23:                                               ; preds = %19
  %24 = load ptr, ptr %1, align 8, !tbaa !97
  %25 = getelementptr inbounds nuw i64, ptr %24, i64 %20
  %26 = load i64, ptr %25, align 8, !tbaa !20
  br label %42

27:                                               ; preds = %19
  %28 = icmp eq i64 %21, 2
  %29 = load ptr, ptr %1, align 8, !tbaa !97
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
  %44 = load i64, ptr %17, align 8, !tbaa !95
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %42
  %47 = load ptr, ptr %0, align 8, !tbaa !97
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %20
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %42
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %0, align 8, !tbaa !97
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
  %69 = load i64, ptr %12, align 8, !tbaa !99
  %70 = icmp ult i64 %68, %69
  br i1 %70, label %19, label %18, !llvm.loop !192
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = icmp ne i64 %2, 0
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %7 = zext i1 %5 to i8
  store i8 %7, ptr %6, align 4, !tbaa !162
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 29
  store i8 1, ptr %8, align 1, !tbaa !166
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !99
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
  %18 = load i64, ptr %13, align 8, !tbaa !95
  %19 = icmp ult i64 %18, 2
  br i1 %19, label %20, label %24

20:                                               ; preds = %16
  %21 = load ptr, ptr %1, align 8, !tbaa !97
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !20
  br label %39

24:                                               ; preds = %16
  %25 = icmp eq i64 %18, 2
  %26 = load ptr, ptr %1, align 8, !tbaa !97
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
  %45 = load i64, ptr %14, align 8, !tbaa !95
  %46 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 24
  store i64 %45, ptr %47, align 8, !tbaa !95
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store i64 0, ptr %48, align 8, !tbaa !98
  %49 = ptrtoint ptr %46 to i64
  store i64 %49, ptr %41, align 8, !tbaa !20
  br label %50

50:                                               ; preds = %44, %39
  %51 = phi i64 [ %49, %44 ], [ %42, %39 ]
  %52 = inttoptr i64 %51 to ptr
  %53 = load i64, ptr %14, align 8, !tbaa !95
  %54 = icmp ult i64 %53, 2
  br i1 %54, label %55, label %59

55:                                               ; preds = %50
  %56 = load ptr, ptr %0, align 8, !tbaa !97
  %57 = getelementptr inbounds nuw i64, ptr %56, i64 %17
  %58 = load i64, ptr %57, align 8, !tbaa !20
  br label %74

59:                                               ; preds = %50
  %60 = icmp eq i64 %53, 2
  %61 = load ptr, ptr %0, align 8, !tbaa !97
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
  %77 = load i64, ptr %76, align 8, !tbaa !95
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
  %85 = icmp sgt i8 %84, 0
  br i1 %85, label %86, label %93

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
  %96 = load i64, ptr %95, align 8, !tbaa !99
  %97 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %98 = load i64, ptr %97, align 8, !tbaa !98
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %94
  tail call fastcc void @grow(ptr noundef nonnull %52)
  %101 = load i64, ptr %95, align 8, !tbaa !99
  br label %102

102:                                              ; preds = %100, %94
  %103 = phi i64 [ %101, %100 ], [ %96, %94 ]
  %104 = load i64, ptr %76, align 8, !tbaa !95
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %52, align 8, !tbaa !97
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
  %112 = load ptr, ptr %52, align 8, !tbaa !97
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
  %121 = load ptr, ptr %52, align 8, !tbaa !97
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %95, align 8, !tbaa !99
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %95, align 8, !tbaa !99
  %127 = add nuw nsw i64 %17, 1
  %128 = load i64, ptr %9, align 8, !tbaa !99
  %129 = icmp ult i64 %127, %128
  br i1 %129, label %16, label %15, !llvm.loop !193
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %4 = load i8, ptr %3, align 4, !tbaa !162, !range !46, !noundef !76
  %5 = trunc nuw i8 %4 to i1
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !95
  %9 = icmp eq i64 %8, 1
  br label %10

10:                                               ; preds = %6, %2
  %11 = phi i1 [ true, %2 ], [ %9, %6 ]
  %12 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 28
  store i8 %4, ptr %13, align 4, !tbaa !162
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 29
  %15 = zext i1 %11 to i8
  store i8 %15, ptr %14, align 1, !tbaa !166
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %17 = load i32, ptr %16, align 4, !tbaa !171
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
  %27 = load ptr, ptr %21, align 8, !tbaa !175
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
  br i1 %35, label %38, label %28, !llvm.loop !186

36:                                               ; preds = %28
  %37 = icmp sgt i64 %29, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %65, %33, %10
  ret ptr %12

39:                                               ; preds = %36
  %40 = load ptr, ptr %0, align 8, !tbaa !170
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %29
  %42 = load i64, ptr %41, align 8, !tbaa !179
  %43 = add nuw nsw i64 %26, 1
  %44 = load i64, ptr %22, align 8, !tbaa !95
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %39
  %47 = load ptr, ptr %1, align 8, !tbaa !97
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %26
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %39
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %1, align 8, !tbaa !97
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
  %69 = load i32, ptr %16, align 4, !tbaa !171
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %23, label %38, !llvm.loop !194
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
  %16 = load i8, ptr %15, align 4, !tbaa !162, !range !46, !noundef !76
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %18 = load i8, ptr %17, align 1, !tbaa !166, !range !46, !noundef !76
  %19 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 28
  store i8 %16, ptr %20, align 4, !tbaa !162
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 29
  store i8 %18, ptr %21, align 1, !tbaa !166
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !99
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
  %32 = load i64, ptr %28, align 8, !tbaa !95
  %33 = icmp ult i64 %32, 2
  br i1 %33, label %37, label %34

34:                                               ; preds = %30
  %35 = icmp eq i64 %32, 2
  %36 = load ptr, ptr %14, align 8, !tbaa !97
  br i1 %35, label %41, label %45

37:                                               ; preds = %30
  %38 = load ptr, ptr %14, align 8, !tbaa !97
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
  %55 = load ptr, ptr %0, align 8, !tbaa !170
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %56 = load i8, ptr %15, align 4, !tbaa !162, !range !46, !noundef !76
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
  br i1 %71, label %74, label %62, !llvm.loop !169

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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  %81 = getelementptr inbounds %struct.Entry, ptr %55, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8, !tbaa !183
  %84 = tail call ptr @rt_map_place(ptr noundef %19, i64 noundef %54)
  store i64 %83, ptr %84, align 8, !tbaa !20
  %85 = add nuw nsw i64 %31, 1
  %86 = load i64, ptr %22, align 8, !tbaa !99
  %87 = icmp ult i64 %85, %86
  %88 = icmp slt i64 %85, %3
  %89 = and i1 %88, %87
  br i1 %89, label %30, label %29, !llvm.loop !195
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #41
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %5, align 8, !tbaa !22
  %6 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %6, ptr noundef nonnull %1)
  %7 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.10)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca [20 x i8], align 1
  %5 = alloca [32 x i8], align 1
  %6 = alloca [40 x i8], align 1
  %7 = load i8, ptr %2, align 1, !tbaa !19
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 1
  switch i8 %7, label %588 [
    i8 64, label %9
    i8 91, label %272
    i8 123, label %367
    i8 116, label %519
    i8 102, label %554
    i8 98, label %573
  ]

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %25, %11 ]
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 95
  %16 = and i8 %14, -33
  %17 = add i8 %16, -65
  %18 = icmp ult i8 %17, 26
  %19 = or i1 %15, %18
  %20 = add i8 %14, -48
  %21 = icmp ult i8 %20, 10
  %22 = or i1 %21, %19
  %23 = icmp slt i8 %14, 0
  %24 = or i1 %23, %22
  %25 = add i64 %12, 1
  br i1 %24, label %11, label %26, !llvm.loop !196

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !99
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %32 = load i64, ptr %31, align 8, !tbaa !98
  %33 = icmp eq i64 %30, %32
  br i1 %33, label %34, label %36

34:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %35 = load i64, ptr %29, align 8, !tbaa !99
  br label %36

36:                                               ; preds = %28, %34
  %37 = phi i64 [ %35, %34 ], [ %30, %28 ]
  %38 = load ptr, ptr %0, align 8, !tbaa !97
  %39 = add i64 %37, 1
  store i64 %39, ptr %29, align 8, !tbaa !99
  %40 = getelementptr inbounds nuw i64, ptr %38, i64 %37
  store i64 ptrtoint (ptr @.str.76 to i64), ptr %40, align 8, !tbaa !20
  br label %669

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.77) #41
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #41
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.77) #41
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %47

60:                                               ; preds = %52, %57, %44, %41
  %61 = phi ptr [ null, %41 ], [ null, %44 ], [ null, %57 ], [ %48, %52 ]
  %62 = icmp ugt i64 %12, 2
  br i1 %62, label %63, label %70

63:                                               ; preds = %60
  %64 = load i8, ptr %10, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 95
  br i1 %65, label %66, label %70

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 2
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 95
  br i1 %69, label %86, label %70

70:                                               ; preds = %66, %63, %60
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %25, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %10, i64 noundef %12, i1 noundef false) #41
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %12
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %75 = load i64, ptr %74, align 8, !tbaa !99
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %77 = load i64, ptr %76, align 8, !tbaa !98
  %78 = icmp eq i64 %75, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %80 = load i64, ptr %74, align 8, !tbaa !99
  br label %81

81:                                               ; preds = %70, %79
  %82 = phi i64 [ %80, %79 ], [ %75, %70 ]
  %83 = load ptr, ptr %0, align 8, !tbaa !97
  %84 = add i64 %82, 1
  store i64 %84, ptr %74, align 8, !tbaa !99
  %85 = getelementptr inbounds nuw i64, ptr %83, i64 %82
  store i64 %73, ptr %85, align 8, !tbaa !20
  br label %86

86:                                               ; preds = %81, %66
  %87 = load i32, ptr @model_depth, align 4, !tbaa !6
  %88 = icmp sgt i32 %87, 0
  br i1 %88, label %89, label %143

89:                                               ; preds = %86
  %90 = zext nneg i32 %87 to i64
  %91 = icmp ult i32 %87, 4
  br i1 %91, label %140, label %92

92:                                               ; preds = %89
  %93 = icmp ult i32 %87, 32
  br i1 %93, label %120, label %94

94:                                               ; preds = %92
  %95 = and i64 %90, 28
  %96 = and i64 %90, 2147483616
  %97 = insertelement <16 x i64> poison, i64 %1, i64 0
  %98 = shufflevector <16 x i64> %97, <16 x i64> poison, <16 x i32> zeroinitializer
  br label %99

99:                                               ; preds = %99, %94
  %100 = phi i64 [ 0, %94 ], [ %111, %99 ]
  %101 = phi <16 x i1> [ zeroinitializer, %94 ], [ %109, %99 ]
  %102 = phi <16 x i1> [ zeroinitializer, %94 ], [ %110, %99 ]
  %103 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %100
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 128
  %105 = load <16 x i64>, ptr %103, align 8, !tbaa !20
  %106 = load <16 x i64>, ptr %104, align 8, !tbaa !20
  %107 = icmp eq <16 x i64> %105, %98
  %108 = icmp eq <16 x i64> %106, %98
  %109 = or <16 x i1> %101, %107
  %110 = or <16 x i1> %102, %108
  %111 = add nuw i64 %100, 32
  %112 = icmp eq i64 %111, %96
  br i1 %112, label %113, label %99, !llvm.loop !197

113:                                              ; preds = %99
  %114 = or <16 x i1> %110, %109
  %115 = bitcast <16 x i1> %114 to i16
  %116 = icmp ne i16 %115, 0
  %117 = icmp eq i64 %96, %90
  br i1 %117, label %143, label %118

118:                                              ; preds = %113
  %119 = icmp eq i64 %95, 0
  br i1 %119, label %140, label %120, !prof !198

120:                                              ; preds = %92, %118
  %121 = phi i64 [ %96, %118 ], [ 0, %92 ]
  %122 = phi i1 [ %116, %118 ], [ false, %92 ]
  %123 = and i64 %90, 2147483644
  %124 = insertelement <4 x i1> <i1 poison, i1 false, i1 false, i1 false>, i1 %122, i64 0
  %125 = insertelement <4 x i64> poison, i64 %1, i64 0
  %126 = shufflevector <4 x i64> %125, <4 x i64> poison, <4 x i32> zeroinitializer
  br label %127

127:                                              ; preds = %127, %120
  %128 = phi i64 [ %121, %120 ], [ %134, %127 ]
  %129 = phi <4 x i1> [ %124, %120 ], [ %133, %127 ]
  %130 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %128
  %131 = load <4 x i64>, ptr %130, align 8, !tbaa !20
  %132 = icmp eq <4 x i64> %131, %126
  %133 = or <4 x i1> %129, %132
  %134 = add nuw i64 %128, 4
  %135 = icmp eq i64 %134, %123
  br i1 %135, label %136, label %127, !llvm.loop !199

136:                                              ; preds = %127
  %137 = bitcast <4 x i1> %133 to i4
  %138 = icmp ne i4 %137, 0
  %139 = icmp eq i64 %123, %90
  br i1 %139, label %143, label %140

140:                                              ; preds = %89, %118, %136
  %141 = phi i64 [ 0, %89 ], [ %96, %118 ], [ %123, %136 ]
  %142 = phi i1 [ false, %89 ], [ %116, %118 ], [ %138, %136 ]
  br label %149

143:                                              ; preds = %149, %113, %136, %86
  %144 = phi i1 [ false, %86 ], [ %138, %136 ], [ %116, %113 ], [ %155, %149 ]
  %145 = icmp eq ptr %61, null
  %146 = select i1 %145, i1 true, i1 %144
  %147 = icmp sgt i32 %87, 8
  %148 = or i1 %146, %147
  br i1 %148, label %158, label %171

149:                                              ; preds = %140, %149
  %150 = phi i64 [ %156, %149 ], [ %141, %140 ]
  %151 = phi i1 [ %155, %149 ], [ %142, %140 ]
  %152 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %150
  %153 = load i64, ptr %152, align 8, !tbaa !20
  %154 = icmp eq i64 %153, %1
  %155 = or i1 %151, %154
  %156 = add nuw nsw i64 %150, 1
  %157 = icmp eq i64 %156, %90
  br i1 %157, label %143, label %149, !llvm.loop !200

158:                                              ; preds = %143
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %160 = load i64, ptr %159, align 8, !tbaa !99
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !98
  %163 = icmp eq i64 %160, %162
  br i1 %163, label %164, label %166

164:                                              ; preds = %158
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %165 = load i64, ptr %159, align 8, !tbaa !99
  br label %166

166:                                              ; preds = %158, %164
  %167 = phi i64 [ %165, %164 ], [ %160, %158 ]
  %168 = load ptr, ptr %0, align 8, !tbaa !97
  %169 = add i64 %167, 1
  store i64 %169, ptr %159, align 8, !tbaa !99
  %170 = getelementptr inbounds nuw i64, ptr %168, i64 %167
  store i64 ptrtoint (ptr @.str.78 to i64), ptr %170, align 8, !tbaa !20
  br label %669

171:                                              ; preds = %143
  %172 = add nsw i32 %87, 1
  store i32 %172, ptr @model_depth, align 4, !tbaa !6
  %173 = sext i32 %87 to i64
  %174 = getelementptr inbounds i64, ptr @model_stack, i64 %173
  store i64 %1, ptr %174, align 8, !tbaa !20
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %176 = load i64, ptr %175, align 8, !tbaa !99
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %178 = load i64, ptr %177, align 8, !tbaa !98
  %179 = icmp eq i64 %176, %178
  br i1 %179, label %180, label %182

180:                                              ; preds = %171
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %181 = load i64, ptr %175, align 8, !tbaa !99
  br label %182

182:                                              ; preds = %171, %180
  %183 = phi i64 [ %181, %180 ], [ %176, %171 ]
  %184 = load ptr, ptr %0, align 8, !tbaa !97
  %185 = add i64 %183, 1
  store i64 %185, ptr %175, align 8, !tbaa !99
  %186 = getelementptr inbounds nuw i64, ptr %184, i64 %183
  store i64 ptrtoint (ptr @.str.79 to i64), ptr %186, align 8, !tbaa !20
  %187 = getelementptr inbounds nuw i8, ptr %61, i64 3
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 %12
  %189 = inttoptr i64 %1 to ptr
  br label %190

190:                                              ; preds = %265, %182
  %191 = phi ptr [ %188, %182 ], [ %270, %265 ]
  %192 = phi i64 [ 0, %182 ], [ %271, %265 ]
  %193 = load i8, ptr %191, align 1, !tbaa !19
  switch i8 %193, label %207 [
    i8 0, label %194
    i8 10, label %194
  ]

194:                                              ; preds = %190, %190
  %195 = load i64, ptr %175, align 8, !tbaa !99
  %196 = load i64, ptr %177, align 8, !tbaa !98
  %197 = icmp eq i64 %195, %196
  br i1 %197, label %198, label %200

198:                                              ; preds = %194
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %199 = load i64, ptr %175, align 8, !tbaa !99
  br label %200

200:                                              ; preds = %194, %198
  %201 = phi i64 [ %199, %198 ], [ %195, %194 ]
  %202 = load ptr, ptr %0, align 8, !tbaa !97
  %203 = add i64 %201, 1
  store i64 %203, ptr %175, align 8, !tbaa !99
  %204 = getelementptr inbounds nuw i64, ptr %202, i64 %201
  store i64 ptrtoint (ptr @.str.80 to i64), ptr %204, align 8, !tbaa !20
  %205 = load i32, ptr @model_depth, align 4, !tbaa !6
  %206 = add nsw i32 %205, -1
  store i32 %206, ptr @model_depth, align 4, !tbaa !6
  br label %669

207:                                              ; preds = %190
  %208 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %191, i32 noundef 9) #41
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 1
  br label %210

210:                                              ; preds = %213, %207
  %211 = phi ptr [ %209, %207 ], [ %214, %213 ]
  %212 = load i8, ptr %211, align 1, !tbaa !19
  switch i8 %212, label %213 [
    i8 0, label %215
    i8 9, label %215
    i8 10, label %215
  ]

213:                                              ; preds = %210
  %214 = getelementptr inbounds nuw i8, ptr %211, i64 1
  br label %210, !llvm.loop !201

215:                                              ; preds = %210, %210, %210
  %216 = icmp eq i64 %192, 0
  br i1 %216, label %228, label %217

217:                                              ; preds = %215
  %218 = load i64, ptr %175, align 8, !tbaa !99
  %219 = load i64, ptr %177, align 8, !tbaa !98
  %220 = icmp eq i64 %218, %219
  br i1 %220, label %221, label %223

221:                                              ; preds = %217
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %222 = load i64, ptr %175, align 8, !tbaa !99
  br label %223

223:                                              ; preds = %217, %221
  %224 = phi i64 [ %222, %221 ], [ %218, %217 ]
  %225 = load ptr, ptr %0, align 8, !tbaa !97
  %226 = add i64 %224, 1
  store i64 %226, ptr %175, align 8, !tbaa !99
  %227 = getelementptr inbounds nuw i64, ptr %225, i64 %224
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %227, align 8, !tbaa !20
  br label %228

228:                                              ; preds = %223, %215
  %229 = ptrtoint ptr %208 to i64
  %230 = ptrtoint ptr %191 to i64
  %231 = sub i64 %229, %230
  %232 = add i64 %231, 1
  %233 = tail call fastcc ptr @rt_alloc(i64 noundef %232, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %233, ptr noundef nonnull readonly align 1 %191, i64 noundef %231, i1 noundef false) #41
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 %231
  store i8 0, ptr %234, align 1, !tbaa !19
  %235 = ptrtoint ptr %233 to i64
  %236 = load i64, ptr %175, align 8, !tbaa !99
  %237 = load i64, ptr %177, align 8, !tbaa !98
  %238 = icmp eq i64 %236, %237
  br i1 %238, label %239, label %242

239:                                              ; preds = %228
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %240 = load i64, ptr %175, align 8, !tbaa !99
  %241 = load i64, ptr %177, align 8, !tbaa !98
  br label %242

242:                                              ; preds = %228, %239
  %243 = phi i64 [ %241, %239 ], [ %237, %228 ]
  %244 = phi i64 [ %240, %239 ], [ %236, %228 ]
  %245 = load ptr, ptr %0, align 8, !tbaa !97
  %246 = add i64 %244, 1
  store i64 %246, ptr %175, align 8, !tbaa !99
  %247 = getelementptr inbounds nuw i64, ptr %245, i64 %244
  store i64 %235, ptr %247, align 8, !tbaa !20
  %248 = icmp eq i64 %246, %243
  br i1 %248, label %249, label %252

249:                                              ; preds = %242
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %250 = load i64, ptr %175, align 8, !tbaa !99
  %251 = load ptr, ptr %0, align 8, !tbaa !97
  br label %252

252:                                              ; preds = %242, %249
  %253 = phi ptr [ %251, %249 ], [ %245, %242 ]
  %254 = phi i64 [ %250, %249 ], [ %246, %242 ]
  %255 = add i64 %254, 1
  store i64 %255, ptr %175, align 8, !tbaa !99
  %256 = getelementptr inbounds nuw i64, ptr %253, i64 %254
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %256, align 8, !tbaa !20
  %257 = load i8, ptr %209, align 1, !tbaa !19
  %258 = icmp eq i8 %257, 98
  %259 = getelementptr inbounds nuw i64, ptr %189, i64 %192
  br i1 %258, label %260, label %263

260:                                              ; preds = %252
  %261 = load i8, ptr %259, align 1, !tbaa !19
  %262 = zext i8 %261 to i64
  br label %265

263:                                              ; preds = %252
  %264 = load i64, ptr %259, align 8, !tbaa !20
  br label %265

265:                                              ; preds = %263, %260
  %266 = phi i64 [ %262, %260 ], [ %264, %263 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %266, ptr noundef nonnull %209)
  %267 = load i8, ptr %211, align 1, !tbaa !19
  %268 = icmp eq i8 %267, 9
  %269 = zext i1 %268 to i64
  %270 = getelementptr inbounds nuw i8, ptr %211, i64 %269
  %271 = add nuw nsw i64 %192, 1
  br label %190, !llvm.loop !202

272:                                              ; preds = %3
  %273 = icmp eq i64 %1, 0
  %274 = inttoptr i64 %1 to ptr
  %275 = select i1 %273, ptr getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), ptr %274
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %277 = load i64, ptr %276, align 8, !tbaa !99
  %278 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %279 = load i64, ptr %278, align 8, !tbaa !98
  %280 = icmp eq i64 %277, %279
  br i1 %280, label %281, label %283

281:                                              ; preds = %272
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %282 = load i64, ptr %276, align 8, !tbaa !99
  br label %283

283:                                              ; preds = %272, %281
  %284 = phi i64 [ %282, %281 ], [ %277, %272 ]
  %285 = load ptr, ptr %0, align 8, !tbaa !97
  %286 = add i64 %284, 1
  store i64 %286, ptr %276, align 8, !tbaa !99
  %287 = getelementptr inbounds nuw i64, ptr %285, i64 %284
  store i64 ptrtoint (ptr @.str.68 to i64), ptr %287, align 8, !tbaa !20
  %288 = getelementptr inbounds nuw i8, ptr %275, i64 8
  %289 = load i64, ptr %288, align 8, !tbaa !99
  %290 = icmp eq i64 %289, 0
  br i1 %290, label %318, label %291

291:                                              ; preds = %283
  %292 = getelementptr inbounds nuw i8, ptr %275, i64 24
  %293 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %294 = load i64, ptr %292, align 8, !tbaa !95
  %295 = icmp ult i64 %294, 2
  br i1 %295, label %309, label %296

296:                                              ; preds = %291
  %297 = icmp eq i64 %294, 2
  %298 = load ptr, ptr %275, align 8, !tbaa !97
  br i1 %297, label %306, label %299

299:                                              ; preds = %296
  %300 = load i8, ptr %298, align 1, !tbaa !19
  %301 = icmp eq i64 %294, 3
  %302 = zext i8 %300 to i64
  %303 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %302
  %304 = ptrtoint ptr %303 to i64
  %305 = select i1 %301, i64 %302, i64 %304
  br label %312

306:                                              ; preds = %296
  %307 = load i32, ptr %298, align 4, !tbaa !6
  %308 = sext i32 %307 to i64
  br label %312

309:                                              ; preds = %291
  %310 = load ptr, ptr %275, align 8, !tbaa !97
  %311 = load i64, ptr %310, align 8, !tbaa !20
  br label %312

312:                                              ; preds = %309, %306, %299
  %313 = phi i64 [ %311, %309 ], [ %308, %306 ], [ %305, %299 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %313, ptr noundef nonnull %293)
  %314 = load i64, ptr %288, align 8, !tbaa !99
  %315 = icmp ugt i64 %314, 1
  br i1 %315, label %329, label %316

316:                                              ; preds = %362, %312
  %317 = load i64, ptr %276, align 8, !tbaa !99
  br label %318

318:                                              ; preds = %316, %283
  %319 = phi i64 [ %317, %316 ], [ %286, %283 ]
  %320 = load i64, ptr %278, align 8, !tbaa !98
  %321 = icmp eq i64 %319, %320
  br i1 %321, label %322, label %324

322:                                              ; preds = %318
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %323 = load i64, ptr %276, align 8, !tbaa !99
  br label %324

324:                                              ; preds = %318, %322
  %325 = phi i64 [ %323, %322 ], [ %319, %318 ]
  %326 = load ptr, ptr %0, align 8, !tbaa !97
  %327 = add i64 %325, 1
  store i64 %327, ptr %276, align 8, !tbaa !99
  %328 = getelementptr inbounds nuw i64, ptr %326, i64 %325
  store i64 ptrtoint (ptr @.str.70 to i64), ptr %328, align 8, !tbaa !20
  br label %669

329:                                              ; preds = %312, %362
  %330 = phi i64 [ %364, %362 ], [ 1, %312 ]
  %331 = load i64, ptr %276, align 8, !tbaa !99
  %332 = load i64, ptr %278, align 8, !tbaa !98
  %333 = icmp eq i64 %331, %332
  br i1 %333, label %334, label %336

334:                                              ; preds = %329
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %335 = load i64, ptr %276, align 8, !tbaa !99
  br label %336

336:                                              ; preds = %334, %329
  %337 = phi i64 [ %335, %334 ], [ %331, %329 ]
  %338 = load ptr, ptr %0, align 8, !tbaa !97
  %339 = add i64 %337, 1
  store i64 %339, ptr %276, align 8, !tbaa !99
  %340 = getelementptr inbounds nuw i64, ptr %338, i64 %337
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %340, align 8, !tbaa !20
  %341 = load i64, ptr %292, align 8, !tbaa !95
  %342 = icmp ult i64 %341, 2
  br i1 %342, label %343, label %347

343:                                              ; preds = %336
  %344 = load ptr, ptr %275, align 8, !tbaa !97
  %345 = getelementptr inbounds nuw i64, ptr %344, i64 %330
  %346 = load i64, ptr %345, align 8, !tbaa !20
  br label %362

347:                                              ; preds = %336
  %348 = icmp eq i64 %341, 2
  %349 = load ptr, ptr %275, align 8, !tbaa !97
  br i1 %348, label %350, label %354

350:                                              ; preds = %347
  %351 = getelementptr inbounds nuw i32, ptr %349, i64 %330
  %352 = load i32, ptr %351, align 4, !tbaa !6
  %353 = sext i32 %352 to i64
  br label %362

354:                                              ; preds = %347
  %355 = getelementptr inbounds nuw i8, ptr %349, i64 %330
  %356 = load i8, ptr %355, align 1, !tbaa !19
  %357 = icmp eq i64 %341, 3
  %358 = zext i8 %356 to i64
  %359 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %358
  %360 = ptrtoint ptr %359 to i64
  %361 = select i1 %357, i64 %358, i64 %360
  br label %362

362:                                              ; preds = %343, %350, %354
  %363 = phi i64 [ %346, %343 ], [ %353, %350 ], [ %361, %354 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %363, ptr noundef nonnull %293)
  %364 = add nuw nsw i64 %330, 1
  %365 = load i64, ptr %288, align 8, !tbaa !99
  %366 = icmp ult i64 %364, %365
  br i1 %366, label %329, label %316, !llvm.loop !203

367:                                              ; preds = %3
  %368 = icmp eq i64 %1, 0
  br i1 %368, label %371, label %369

369:                                              ; preds = %367
  %370 = inttoptr i64 %1 to ptr
  br label %377

371:                                              ; preds = %367
  %372 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %373 = load i8, ptr %372, align 1, !tbaa !19
  %374 = icmp eq i8 %373, 116
  %375 = zext i1 %374 to i64
  %376 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %375
  br label %377

377:                                              ; preds = %371, %369
  %378 = phi ptr [ %370, %369 ], [ %376, %371 ]
  %379 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %380 = load i64, ptr %379, align 8, !tbaa !99
  %381 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %382 = load i64, ptr %381, align 8, !tbaa !98
  %383 = icmp eq i64 %380, %382
  br i1 %383, label %384, label %386

384:                                              ; preds = %377
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %385 = load i64, ptr %379, align 8, !tbaa !99
  br label %386

386:                                              ; preds = %377, %384
  %387 = phi i64 [ %385, %384 ], [ %380, %377 ]
  %388 = load ptr, ptr %0, align 8, !tbaa !97
  %389 = add i64 %387, 1
  store i64 %389, ptr %379, align 8, !tbaa !99
  %390 = getelementptr inbounds nuw i64, ptr %388, i64 %387
  store i64 ptrtoint (ptr @.str.71 to i64), ptr %390, align 8, !tbaa !20
  %391 = getelementptr inbounds nuw i8, ptr %378, i64 20
  %392 = load i32, ptr %391, align 4, !tbaa !171
  %393 = icmp eq i32 %392, 0
  br i1 %393, label %413, label %394

394:                                              ; preds = %386
  %395 = zext i32 %392 to i64
  %396 = getelementptr inbounds nuw i8, ptr %378, i64 8
  %397 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %398

398:                                              ; preds = %394, %513
  %399 = phi i64 [ %395, %394 ], [ %517, %513 ]
  %400 = phi i64 [ 0, %394 ], [ %515, %513 ]
  %401 = phi i1 [ true, %394 ], [ false, %513 ]
  %402 = load ptr, ptr %396, align 8, !tbaa !175
  br label %403

403:                                              ; preds = %408, %398
  %404 = phi i64 [ %400, %398 ], [ %409, %408 ]
  %405 = getelementptr inbounds i32, ptr %402, i64 %404
  %406 = load i32, ptr %405, align 4, !tbaa !6
  %407 = icmp eq i32 %406, 0
  br i1 %407, label %408, label %411

408:                                              ; preds = %403
  %409 = add i64 %404, 1
  %410 = icmp eq i64 %409, %399
  br i1 %410, label %413, label %403, !llvm.loop !186

411:                                              ; preds = %403
  %412 = icmp sgt i64 %404, -1
  br i1 %412, label %424, label %413

413:                                              ; preds = %411, %513, %408, %386
  %414 = load i64, ptr %379, align 8, !tbaa !99
  %415 = load i64, ptr %381, align 8, !tbaa !98
  %416 = icmp eq i64 %414, %415
  br i1 %416, label %417, label %419

417:                                              ; preds = %413
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %418 = load i64, ptr %379, align 8, !tbaa !99
  br label %419

419:                                              ; preds = %413, %417
  %420 = phi i64 [ %418, %417 ], [ %414, %413 ]
  %421 = load ptr, ptr %0, align 8, !tbaa !97
  %422 = add i64 %420, 1
  store i64 %422, ptr %379, align 8, !tbaa !99
  %423 = getelementptr inbounds nuw i64, ptr %421, i64 %420
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %423, align 8, !tbaa !20
  br label %669

424:                                              ; preds = %411
  br i1 %401, label %436, label %425

425:                                              ; preds = %424
  %426 = load i64, ptr %379, align 8, !tbaa !99
  %427 = load i64, ptr %381, align 8, !tbaa !98
  %428 = icmp eq i64 %426, %427
  br i1 %428, label %429, label %431

429:                                              ; preds = %425
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %430 = load i64, ptr %379, align 8, !tbaa !99
  br label %431

431:                                              ; preds = %425, %429
  %432 = phi i64 [ %430, %429 ], [ %426, %425 ]
  %433 = load ptr, ptr %0, align 8, !tbaa !97
  %434 = add i64 %432, 1
  store i64 %434, ptr %379, align 8, !tbaa !99
  %435 = getelementptr inbounds nuw i64, ptr %433, i64 %432
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %435, align 8, !tbaa !20
  br label %436

436:                                              ; preds = %431, %424
  %437 = load ptr, ptr %378, align 8, !tbaa !170
  %438 = getelementptr inbounds nuw %struct.Entry, ptr %437, i64 %404
  %439 = load i64, ptr %438, align 8, !tbaa !179
  %440 = load i8, ptr %397, align 1, !tbaa !19
  %441 = icmp eq i8 %440, 116
  br i1 %441, label %442, label %476

442:                                              ; preds = %436
  %443 = inttoptr i64 %439 to ptr
  %444 = load i8, ptr %443, align 1, !tbaa !19
  %445 = icmp ne i8 %444, 0
  %446 = add i8 %444, -58
  %447 = icmp ult i8 %446, -10
  %448 = and i1 %445, %447
  br i1 %448, label %449, label %476

449:                                              ; preds = %442, %453
  %450 = phi ptr [ %464, %453 ], [ %443, %442 ]
  %451 = load i8, ptr %450, align 1, !tbaa !19
  %452 = icmp eq i8 %451, 0
  br i1 %452, label %465, label %453

453:                                              ; preds = %449
  %454 = icmp eq i8 %451, 95
  %455 = and i8 %451, -33
  %456 = add i8 %455, -65
  %457 = icmp ult i8 %456, 26
  %458 = or i1 %454, %457
  %459 = add i8 %451, -48
  %460 = icmp ult i8 %459, 10
  %461 = or i1 %460, %458
  %462 = icmp slt i8 %451, 0
  %463 = or i1 %462, %461
  %464 = getelementptr inbounds nuw i8, ptr %450, i64 1
  br i1 %463, label %449, label %476, !llvm.loop !204

465:                                              ; preds = %449
  %466 = load i64, ptr %379, align 8, !tbaa !99
  %467 = load i64, ptr %381, align 8, !tbaa !98
  %468 = icmp eq i64 %466, %467
  br i1 %468, label %469, label %471

469:                                              ; preds = %465
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %470 = load i64, ptr %379, align 8, !tbaa !99
  br label %471

471:                                              ; preds = %465, %469
  %472 = phi i64 [ %470, %469 ], [ %466, %465 ]
  %473 = load ptr, ptr %0, align 8, !tbaa !97
  %474 = add i64 %472, 1
  store i64 %474, ptr %379, align 8, !tbaa !99
  %475 = getelementptr inbounds nuw i64, ptr %473, i64 %472
  store i64 %439, ptr %475, align 8, !tbaa !20
  br label %478

476:                                              ; preds = %453, %442, %436
  tail call fastcc void @show(ptr noundef %0, i64 noundef %439, ptr noundef nonnull %397)
  %477 = load i64, ptr %379, align 8, !tbaa !99
  br label %478

478:                                              ; preds = %476, %471
  %479 = phi i64 [ %477, %476 ], [ %474, %471 ]
  %480 = load i64, ptr %381, align 8, !tbaa !98
  %481 = icmp eq i64 %479, %480
  br i1 %481, label %482, label %484

482:                                              ; preds = %478
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %483 = load i64, ptr %379, align 8, !tbaa !99
  br label %484

484:                                              ; preds = %478, %482
  %485 = phi i64 [ %483, %482 ], [ %479, %478 ]
  %486 = load ptr, ptr %0, align 8, !tbaa !97
  %487 = add i64 %485, 1
  store i64 %487, ptr %379, align 8, !tbaa !99
  %488 = getelementptr inbounds nuw i64, ptr %486, i64 %485
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %488, align 8, !tbaa !20
  %489 = load ptr, ptr %378, align 8, !tbaa !170
  %490 = getelementptr inbounds nuw %struct.Entry, ptr %489, i64 %404
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 8
  %492 = load i64, ptr %491, align 8, !tbaa !183
  %493 = load i8, ptr %397, align 1, !tbaa !19
  br label %494

494:                                              ; preds = %512, %484
  %495 = phi i8 [ %493, %484 ], [ %507, %512 ]
  %496 = phi ptr [ %397, %484 ], [ %506, %512 ]
  %497 = phi i32 [ 0, %484 ], [ %505, %512 ]
  switch i8 %495, label %500 [
    i8 91, label %498
    i8 123, label %498
  ]

498:                                              ; preds = %494, %494
  %499 = add nsw i32 %497, 1
  br label %500

500:                                              ; preds = %498, %494
  %501 = phi i32 [ %499, %498 ], [ %497, %494 ]
  switch i8 %495, label %504 [
    i8 93, label %502
    i8 125, label %502
  ]

502:                                              ; preds = %500, %500
  %503 = add nsw i32 %501, -1
  br label %504

504:                                              ; preds = %502, %500
  %505 = phi i32 [ %503, %502 ], [ %501, %500 ]
  %506 = getelementptr inbounds nuw i8, ptr %496, i64 1
  %507 = load i8, ptr %506, align 1, !tbaa !19
  %508 = icmp eq i8 %507, 0
  br i1 %508, label %513, label %509

509:                                              ; preds = %504
  %510 = icmp eq i32 %505, 0
  br i1 %510, label %511, label %512

511:                                              ; preds = %509
  switch i8 %507, label %512 [
    i8 58, label %513
    i8 93, label %513
    i8 125, label %513
  ]

512:                                              ; preds = %511, %509
  br label %494

513:                                              ; preds = %504, %511, %511, %511
  %514 = getelementptr inbounds nuw i8, ptr %496, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %492, ptr noundef nonnull %514)
  %515 = add nuw nsw i64 %404, 1
  %516 = load i32, ptr %391, align 4, !tbaa !171
  %517 = zext i32 %516 to i64
  %518 = icmp slt i64 %515, %517
  br i1 %518, label %398, label %413, !llvm.loop !205

519:                                              ; preds = %3
  %520 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %521 = load i64, ptr %520, align 8, !tbaa !99
  %522 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %523 = load i64, ptr %522, align 8, !tbaa !98
  %524 = icmp eq i64 %521, %523
  br i1 %524, label %525, label %528

525:                                              ; preds = %519
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %526 = load i64, ptr %520, align 8, !tbaa !99
  %527 = load i64, ptr %522, align 8, !tbaa !98
  br label %528

528:                                              ; preds = %519, %525
  %529 = phi i64 [ %527, %525 ], [ %523, %519 ]
  %530 = phi i64 [ %526, %525 ], [ %521, %519 ]
  %531 = load ptr, ptr %0, align 8, !tbaa !97
  %532 = add i64 %530, 1
  store i64 %532, ptr %520, align 8, !tbaa !99
  %533 = getelementptr inbounds nuw i64, ptr %531, i64 %530
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %533, align 8, !tbaa !20
  %534 = icmp eq i64 %532, %529
  br i1 %534, label %535, label %539

535:                                              ; preds = %528
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %536 = load i64, ptr %520, align 8, !tbaa !99
  %537 = load ptr, ptr %0, align 8, !tbaa !97
  %538 = load i64, ptr %522, align 8, !tbaa !98
  br label %539

539:                                              ; preds = %528, %535
  %540 = phi i64 [ %538, %535 ], [ %529, %528 ]
  %541 = phi ptr [ %537, %535 ], [ %531, %528 ]
  %542 = phi i64 [ %536, %535 ], [ %532, %528 ]
  %543 = add i64 %542, 1
  store i64 %543, ptr %520, align 8, !tbaa !99
  %544 = getelementptr inbounds nuw i64, ptr %541, i64 %542
  store i64 %1, ptr %544, align 8, !tbaa !20
  %545 = icmp eq i64 %543, %540
  br i1 %545, label %546, label %549

546:                                              ; preds = %539
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %547 = load i64, ptr %520, align 8, !tbaa !99
  %548 = load ptr, ptr %0, align 8, !tbaa !97
  br label %549

549:                                              ; preds = %539, %546
  %550 = phi ptr [ %548, %546 ], [ %541, %539 ]
  %551 = phi i64 [ %547, %546 ], [ %543, %539 ]
  %552 = add i64 %551, 1
  store i64 %552, ptr %520, align 8, !tbaa !99
  %553 = getelementptr inbounds nuw i64, ptr %550, i64 %551
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %553, align 8, !tbaa !20
  br label %669

554:                                              ; preds = %3
  %555 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %555)
  %556 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #41
  %557 = add i64 %556, 1
  %558 = call fastcc ptr @rt_alloc(i64 noundef %557, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %558, ptr noundef nonnull readonly align 1 %6, i64 noundef %556, i1 noundef false) #41
  %559 = getelementptr inbounds nuw i8, ptr %558, i64 %556
  store i8 0, ptr %559, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  %560 = ptrtoint ptr %558 to i64
  %561 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %562 = load i64, ptr %561, align 8, !tbaa !99
  %563 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %564 = load i64, ptr %563, align 8, !tbaa !98
  %565 = icmp eq i64 %562, %564
  br i1 %565, label %566, label %568

566:                                              ; preds = %554
  call fastcc void @grow(ptr noundef nonnull %0)
  %567 = load i64, ptr %561, align 8, !tbaa !99
  br label %568

568:                                              ; preds = %554, %566
  %569 = phi i64 [ %567, %566 ], [ %562, %554 ]
  %570 = load ptr, ptr %0, align 8, !tbaa !97
  %571 = add i64 %569, 1
  store i64 %571, ptr %561, align 8, !tbaa !99
  %572 = getelementptr inbounds nuw i64, ptr %570, i64 %569
  store i64 %560, ptr %572, align 8, !tbaa !20
  br label %669

573:                                              ; preds = %3
  %574 = icmp eq i64 %1, 0
  %575 = select i1 %574, i64 ptrtoint (ptr @.str.75 to i64), i64 ptrtoint (ptr @.str.74 to i64)
  %576 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %577 = load i64, ptr %576, align 8, !tbaa !99
  %578 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %579 = load i64, ptr %578, align 8, !tbaa !98
  %580 = icmp eq i64 %577, %579
  br i1 %580, label %581, label %583

581:                                              ; preds = %573
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %582 = load i64, ptr %576, align 8, !tbaa !99
  br label %583

583:                                              ; preds = %573, %581
  %584 = phi i64 [ %582, %581 ], [ %577, %573 ]
  %585 = load ptr, ptr %0, align 8, !tbaa !97
  %586 = add i64 %584, 1
  store i64 %586, ptr %576, align 8, !tbaa !99
  %587 = getelementptr inbounds nuw i64, ptr %585, i64 %584
  store i64 %575, ptr %587, align 8, !tbaa !20
  br label %669

588:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %589 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %590

590:                                              ; preds = %590, %588
  %591 = phi i64 [ 0, %588 ], [ %599, %590 ]
  %592 = phi i64 [ %589, %588 ], [ %594, %590 ]
  %593 = freeze i64 %592
  %594 = udiv i64 %593, 10
  %595 = mul i64 %594, 10
  %596 = sub i64 %593, %595
  %597 = trunc nuw nsw i64 %596 to i8
  %598 = or disjoint i8 %597, 48
  %599 = add i64 %591, 1
  %600 = getelementptr inbounds nuw i8, ptr %4, i64 %591
  store i8 %598, ptr %600, align 1, !tbaa !19
  %601 = icmp ult i64 %592, 10
  br i1 %601, label %602, label %590, !llvm.loop !51

602:                                              ; preds = %590
  %603 = icmp slt i64 %1, 0
  br i1 %603, label %604, label %605

604:                                              ; preds = %602
  store i8 45, ptr %5, align 1, !tbaa !19
  br label %605

605:                                              ; preds = %604, %602
  %606 = phi ptr [ %8, %604 ], [ %5, %602 ]
  %607 = phi i64 [ 1, %604 ], [ 0, %602 ]
  %608 = icmp eq i64 %599, 0
  br i1 %608, label %651, label %609

609:                                              ; preds = %605
  %610 = icmp ult i64 %599, 64
  br i1 %610, label %639, label %611

611:                                              ; preds = %609
  %612 = and i64 %599, -64
  %613 = or disjoint i64 %607, %612
  %614 = and i64 %599, 63
  br label %615

615:                                              ; preds = %615, %611
  %616 = phi i64 [ 0, %611 ], [ %635, %615 ]
  %617 = sub i64 %591, %616
  %618 = getelementptr inbounds nuw i8, ptr %4, i64 %617
  %619 = getelementptr inbounds i8, ptr %618, i64 -15
  %620 = getelementptr inbounds i8, ptr %618, i64 -31
  %621 = getelementptr inbounds i8, ptr %618, i64 -47
  %622 = getelementptr inbounds i8, ptr %618, i64 -63
  %623 = load <16 x i8>, ptr %619, align 1, !tbaa !19
  %624 = load <16 x i8>, ptr %620, align 1, !tbaa !19
  %625 = load <16 x i8>, ptr %621, align 1, !tbaa !19
  %626 = load <16 x i8>, ptr %622, align 1, !tbaa !19
  %627 = shufflevector <16 x i8> %623, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %628 = shufflevector <16 x i8> %624, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %629 = shufflevector <16 x i8> %625, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %630 = shufflevector <16 x i8> %626, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %631 = getelementptr inbounds nuw i8, ptr %606, i64 %616
  %632 = getelementptr inbounds nuw i8, ptr %631, i64 16
  %633 = getelementptr inbounds nuw i8, ptr %631, i64 32
  %634 = getelementptr inbounds nuw i8, ptr %631, i64 48
  store <16 x i8> %627, ptr %631, align 1, !tbaa !19
  store <16 x i8> %628, ptr %632, align 1, !tbaa !19
  store <16 x i8> %629, ptr %633, align 1, !tbaa !19
  store <16 x i8> %630, ptr %634, align 1, !tbaa !19
  %635 = add nuw i64 %616, 64
  %636 = icmp eq i64 %635, %612
  br i1 %636, label %637, label %615, !llvm.loop !206

637:                                              ; preds = %615
  %638 = icmp eq i64 %599, %612
  br i1 %638, label %651, label %639

639:                                              ; preds = %609, %637
  %640 = phi i64 [ %607, %609 ], [ %613, %637 ]
  %641 = phi i64 [ %599, %609 ], [ %614, %637 ]
  br label %642

642:                                              ; preds = %639, %642
  %643 = phi i64 [ %648, %642 ], [ %640, %639 ]
  %644 = phi i64 [ %645, %642 ], [ %641, %639 ]
  %645 = add i64 %644, -1
  %646 = getelementptr inbounds nuw i8, ptr %4, i64 %645
  %647 = load i8, ptr %646, align 1, !tbaa !19
  %648 = add i64 %643, 1
  %649 = getelementptr inbounds nuw i8, ptr %5, i64 %643
  store i8 %647, ptr %649, align 1, !tbaa !19
  %650 = icmp eq i64 %645, 0
  br i1 %650, label %651, label %642, !llvm.loop !207

651:                                              ; preds = %642, %637, %605
  %652 = phi i64 [ %607, %605 ], [ %613, %637 ], [ %648, %642 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  %653 = add i64 %652, 1
  %654 = tail call fastcc ptr @rt_alloc(i64 noundef %653, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %654, ptr noundef nonnull readonly align 1 %5, i64 noundef %652, i1 noundef false) #41
  %655 = getelementptr inbounds nuw i8, ptr %654, i64 %652
  store i8 0, ptr %655, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  %656 = ptrtoint ptr %654 to i64
  %657 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %658 = load i64, ptr %657, align 8, !tbaa !99
  %659 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %660 = load i64, ptr %659, align 8, !tbaa !98
  %661 = icmp eq i64 %658, %660
  br i1 %661, label %662, label %664

662:                                              ; preds = %651
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %663 = load i64, ptr %657, align 8, !tbaa !99
  br label %664

664:                                              ; preds = %651, %662
  %665 = phi i64 [ %663, %662 ], [ %658, %651 ]
  %666 = load ptr, ptr %0, align 8, !tbaa !97
  %667 = add i64 %665, 1
  store i64 %667, ptr %657, align 8, !tbaa !99
  %668 = getelementptr inbounds nuw i64, ptr %666, i64 %665
  store i64 %656, ptr %668, align 8, !tbaa !20
  br label %669

669:                                              ; preds = %200, %166, %36, %324, %549, %583, %664, %568, %419
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #41
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !6
  %7 = call fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  br i1 %12, label %540, label %13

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
  br label %540

42:                                               ; preds = %4
  %43 = bitcast i64 %0 to double
  %44 = bitcast i64 %1 to double
  %45 = fcmp oeq double %43, %44
  br label %540

46:                                               ; preds = %4
  %47 = icmp eq i64 %0, %1
  br label %540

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
  br label %540

83:                                               ; preds = %75
  %84 = load i64, ptr %3, align 8, !tbaa !208
  %85 = icmp eq i64 %77, %84
  br i1 %85, label %86, label %90

86:                                               ; preds = %83
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %88 = load i64, ptr %87, align 8, !tbaa !210
  %89 = icmp eq i64 %76, %88
  br i1 %89, label %540, label %90

90:                                               ; preds = %86, %83
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %92 = load i32, ptr %91, align 8, !tbaa !211
  %93 = add nsw i32 %92, 1
  store i32 %93, ptr %91, align 8, !tbaa !211
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %95 = load i32, ptr %94, align 4, !tbaa !212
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
  switch i8 %101, label %380 [
    i8 64, label %102
    i8 91, label %313
  ]

102:                                              ; preds = %100
  %103 = getelementptr inbounds nuw i8, ptr %2, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !213
  %104 = ptrtoint ptr %103 to i64
  %105 = lshr i64 %104, 6
  %106 = xor i64 %105, %104
  %107 = and i64 %106, 63
  %108 = getelementptr inbounds nuw %struct.Fields, ptr @fields_of.found_before, i64 %107
  %109 = load ptr, ptr %108, align 8, !tbaa !214
  %110 = icmp eq ptr %109, %103
  br i1 %110, label %112, label %111

111:                                              ; preds = %112, %102
  br label %122

112:                                              ; preds = %102
  %113 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %114 = load ptr, ptr %113, align 8, !tbaa !217
  %115 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %116 = icmp eq ptr %114, %115
  br i1 %116, label %117, label %111

117:                                              ; preds = %112
  %118 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %119 = load ptr, ptr %118, align 8, !tbaa !218
  %120 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %121 = load i64, ptr %120, align 8, !tbaa !20
  br label %281

122:                                              ; preds = %111, %122
  %123 = phi i64 [ %136, %122 ], [ 0, %111 ]
  %124 = getelementptr inbounds nuw i8, ptr %103, i64 %123
  %125 = load i8, ptr %124, align 1, !tbaa !19
  %126 = icmp eq i8 %125, 95
  %127 = and i8 %125, -33
  %128 = add i8 %127, -65
  %129 = icmp ult i8 %128, 26
  %130 = or i1 %126, %129
  %131 = add i8 %125, -48
  %132 = icmp ult i8 %131, 10
  %133 = or i1 %132, %130
  %134 = icmp slt i8 %125, 0
  %135 = or i1 %134, %133
  %136 = add i64 %123, 1
  br i1 %135, label %122, label %137, !llvm.loop !219

137:                                              ; preds = %122
  %138 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %139 = icmp eq ptr %138, null
  br i1 %139, label %156, label %140

140:                                              ; preds = %137
  %141 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %138, ptr noundef nonnull dereferenceable(1) @.str.77) #41
  %142 = icmp eq ptr %141, null
  br i1 %142, label %156, label %143

143:                                              ; preds = %140, %153
  %144 = phi ptr [ %154, %153 ], [ %141, %140 ]
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 2
  %146 = tail call i32 @strncmp(ptr noundef nonnull %145, ptr noundef nonnull %103, i64 noundef %123) #41
  %147 = icmp eq i32 %146, 0
  br i1 %147, label %148, label %153

148:                                              ; preds = %143
  %149 = getelementptr i8, ptr %144, i64 %123
  %150 = getelementptr i8, ptr %149, i64 2
  %151 = load i8, ptr %150, align 1, !tbaa !19
  %152 = icmp eq i8 %151, 9
  br i1 %152, label %156, label %153

153:                                              ; preds = %148, %143
  %154 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(1) @.str.77) #41
  %155 = icmp eq ptr %154, null
  br i1 %155, label %156, label %143

156:                                              ; preds = %153, %148, %140, %137
  %157 = phi ptr [ null, %137 ], [ null, %140 ], [ null, %153 ], [ %144, %148 ]
  %158 = ptrtoint ptr %157 to i64
  %159 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %160 = load ptr, ptr %159, align 8, !tbaa !220
  tail call void @free(ptr noundef %160)
  %161 = icmp eq ptr %157, null
  %162 = sext i1 %161 to i64
  store ptr %103, ptr %108, align 8, !tbaa !15
  %163 = getelementptr inbounds nuw i8, ptr %108, i64 8
  store ptr %138, ptr %163, align 8, !tbaa !15
  store ptr null, ptr %159, align 8, !tbaa !218
  %164 = getelementptr inbounds nuw i8, ptr %108, i64 24
  store i64 %162, ptr %164, align 8, !tbaa !20
  br i1 %161, label %281, label %165

165:                                              ; preds = %156
  %166 = getelementptr inbounds nuw i8, ptr %157, i64 3
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 %123
  %168 = tail call i64 @strcspn(ptr noundef nonnull %167, ptr noundef nonnull @.str.6)
  %169 = getelementptr inbounds nuw i8, ptr %167, i64 %168
  %170 = icmp eq i64 %168, 0
  br i1 %170, label %248, label %171

171:                                              ; preds = %165
  %172 = add i64 %168, %158
  %173 = add i64 %123, 3
  %174 = add i64 %172, %173
  %175 = add i64 %123, 4
  %176 = add i64 %175, %158
  %177 = tail call i64 @llvm.umax.i64(i64 %174, i64 %176)
  %178 = add i64 %123, %158
  %179 = sub i64 %177, %178
  %180 = add i64 %179, -3
  %181 = icmp ult i64 %180, 4
  br i1 %181, label %245, label %182

182:                                              ; preds = %171
  %183 = shl nuw nsw i64 %107, 5
  %184 = getelementptr i8, ptr @fields_of.found_before, i64 %183
  %185 = getelementptr i8, ptr %184, i64 32
  %186 = sub i64 0, %158
  %187 = getelementptr i8, ptr %157, i64 %186
  %188 = add i64 %168, %158
  %189 = add i64 %123, 3
  %190 = add i64 %188, %189
  %191 = add i64 %123, 4
  %192 = add i64 %191, %158
  %193 = tail call i64 @llvm.umax.i64(i64 %190, i64 %192)
  %194 = getelementptr i8, ptr %187, i64 %193
  %195 = icmp ult ptr %164, %194
  %196 = icmp ult ptr %167, %185
  %197 = and i1 %195, %196
  br i1 %197, label %245, label %198

198:                                              ; preds = %182
  %199 = icmp ult i64 %180, 32
  br i1 %199, label %226, label %200

200:                                              ; preds = %198
  %201 = and i64 %180, 28
  %202 = and i64 %180, -32
  br label %203

203:                                              ; preds = %203, %200
  %204 = phi i64 [ 0, %200 ], [ %217, %203 ]
  %205 = phi <16 x i64> [ zeroinitializer, %200 ], [ %215, %203 ]
  %206 = phi <16 x i64> [ zeroinitializer, %200 ], [ %216, %203 ]
  %207 = getelementptr i8, ptr %167, i64 %204
  %208 = getelementptr i8, ptr %207, i64 16
  %209 = load <16 x i8>, ptr %207, align 1, !tbaa !19, !alias.scope !221
  %210 = load <16 x i8>, ptr %208, align 1, !tbaa !19, !alias.scope !221
  %211 = icmp eq <16 x i8> %209, splat (i8 9)
  %212 = icmp eq <16 x i8> %210, splat (i8 9)
  %213 = zext <16 x i1> %211 to <16 x i64>
  %214 = zext <16 x i1> %212 to <16 x i64>
  %215 = add <16 x i64> %205, %213
  %216 = add <16 x i64> %206, %214
  %217 = add nuw i64 %204, 32
  %218 = icmp eq i64 %217, %202
  br i1 %218, label %219, label %203, !llvm.loop !224

219:                                              ; preds = %203
  %220 = add <16 x i64> %216, %215
  %221 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %220)
  store i64 %221, ptr %164, align 8, !tbaa !225, !alias.scope !226, !noalias !221
  %222 = icmp eq i64 %180, %202
  br i1 %222, label %248, label %223

223:                                              ; preds = %219
  %224 = getelementptr i8, ptr %167, i64 %202
  %225 = icmp eq i64 %201, 0
  br i1 %225, label %245, label %226, !prof !198

226:                                              ; preds = %198, %223
  %227 = phi i64 [ %202, %223 ], [ 0, %198 ]
  %228 = phi i64 [ %221, %223 ], [ 0, %198 ]
  %229 = and i64 %180, -4
  %230 = getelementptr i8, ptr %167, i64 %229
  %231 = insertelement <4 x i64> <i64 poison, i64 0, i64 0, i64 0>, i64 %228, i64 0
  br label %232

232:                                              ; preds = %232, %226
  %233 = phi i64 [ %227, %226 ], [ %240, %232 ]
  %234 = phi <4 x i64> [ %231, %226 ], [ %239, %232 ]
  %235 = getelementptr i8, ptr %167, i64 %233
  %236 = load <4 x i8>, ptr %235, align 1, !tbaa !19, !alias.scope !221
  %237 = icmp eq <4 x i8> %236, splat (i8 9)
  %238 = zext <4 x i1> %237 to <4 x i64>
  %239 = add <4 x i64> %234, %238
  %240 = add nuw i64 %233, 4
  %241 = icmp eq i64 %240, %229
  br i1 %241, label %242, label %232, !llvm.loop !228

242:                                              ; preds = %232
  %243 = tail call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %239)
  store i64 %243, ptr %164, align 8, !tbaa !225, !alias.scope !226, !noalias !221
  %244 = icmp eq i64 %180, %229
  br i1 %244, label %248, label %245

245:                                              ; preds = %182, %171, %223, %242
  %246 = phi i64 [ 0, %171 ], [ 0, %182 ], [ %221, %223 ], [ %243, %242 ]
  %247 = phi ptr [ %167, %171 ], [ %167, %182 ], [ %224, %223 ], [ %230, %242 ]
  br label %260

248:                                              ; preds = %260, %219, %242, %165
  %249 = phi i64 [ 0, %165 ], [ %243, %242 ], [ %221, %219 ], [ %266, %260 ]
  %250 = add nsw i64 %249, 1
  %251 = sdiv i64 %250, 2
  store i64 %251, ptr %164, align 8, !tbaa !225
  %252 = shl i64 %251, 3
  %253 = add i64 %252, 8
  %254 = tail call ptr @malloc(i64 noundef %253) #57
  store ptr %254, ptr %159, align 8, !tbaa !220
  %255 = icmp eq ptr %254, null
  br i1 %255, label %269, label %256

256:                                              ; preds = %248
  %257 = icmp sgt i64 %249, 0
  br i1 %257, label %258, label %281

258:                                              ; preds = %256
  %259 = tail call i64 @llvm.smax.i64(i64 %251, i64 1)
  br label %270

260:                                              ; preds = %245, %260
  %261 = phi i64 [ %266, %260 ], [ %246, %245 ]
  %262 = phi ptr [ %267, %260 ], [ %247, %245 ]
  %263 = load i8, ptr %262, align 1, !tbaa !19
  %264 = icmp eq i8 %263, 9
  %265 = zext i1 %264 to i64
  %266 = add nuw nsw i64 %261, %265
  store i64 %266, ptr %164, align 8, !tbaa !225
  %267 = getelementptr inbounds nuw i8, ptr %262, i64 1
  %268 = icmp ult ptr %267, %169
  br i1 %268, label %260, label %248, !llvm.loop !229

269:                                              ; preds = %248
  tail call fastcc void @out_of_memory() #54
  unreachable

270:                                              ; preds = %270, %258
  %271 = phi i64 [ %279, %270 ], [ 0, %258 ]
  %272 = phi ptr [ %278, %270 ], [ %167, %258 ]
  %273 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %272, i32 noundef 9) #41
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 1
  %275 = getelementptr inbounds nuw ptr, ptr %254, i64 %271
  store ptr %274, ptr %275, align 8, !tbaa !15
  %276 = tail call i64 @strcspn(ptr noundef nonnull %274, ptr noundef nonnull @.str.81)
  %277 = getelementptr inbounds nuw i8, ptr %274, i64 %276
  %278 = getelementptr inbounds nuw i8, ptr %277, i64 1
  %279 = add nuw nsw i64 %271, 1
  %280 = icmp eq i64 %279, %259
  br i1 %280, label %281, label %270, !llvm.loop !230

281:                                              ; preds = %270, %117, %156, %256
  %282 = phi i64 [ %121, %117 ], [ %251, %256 ], [ -1, %156 ], [ %251, %270 ]
  %283 = phi ptr [ %119, %117 ], [ %254, %256 ], [ null, %156 ], [ %254, %270 ]
  %284 = icmp slt i64 %282, 0
  br i1 %284, label %311, label %285

285:                                              ; preds = %281
  %286 = inttoptr i64 %77 to ptr
  %287 = inttoptr i64 %76 to ptr
  %288 = icmp eq i64 %282, 0
  br i1 %288, label %311, label %289

289:                                              ; preds = %285, %308
  %290 = phi i64 [ %309, %308 ], [ 0, %285 ]
  %291 = getelementptr inbounds nuw ptr, ptr %283, i64 %290
  %292 = load ptr, ptr %291, align 8, !tbaa !15
  %293 = load i8, ptr %292, align 1, !tbaa !19
  %294 = getelementptr inbounds nuw i64, ptr %286, i64 %290
  %295 = getelementptr inbounds nuw i64, ptr %287, i64 %290
  switch i8 %293, label %304 [
    i8 98, label %296
    i8 105, label %300
  ]

296:                                              ; preds = %289
  %297 = load i8, ptr %294, align 1, !tbaa !19
  %298 = load i8, ptr %295, align 1, !tbaa !19
  %299 = icmp eq i8 %297, %298
  br i1 %299, label %308, label %311

300:                                              ; preds = %289
  %301 = load i64, ptr %294, align 8, !tbaa !20
  %302 = load i64, ptr %295, align 8, !tbaa !20
  %303 = icmp eq i64 %301, %302
  br i1 %303, label %308, label %311

304:                                              ; preds = %289
  %305 = load i64, ptr %294, align 8, !tbaa !20
  %306 = load i64, ptr %295, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !213
  %307 = call fastcc zeroext i1 @same(i64 noundef %305, i64 noundef %306, ptr noundef nonnull %292, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  br i1 %307, label %308, label %311

308:                                              ; preds = %304, %300, %296
  %309 = add nuw nsw i64 %290, 1
  %310 = icmp eq i64 %309, %282
  br i1 %310, label %311, label %289, !llvm.loop !231

311:                                              ; preds = %304, %300, %296, %308, %285, %281
  %312 = phi i1 [ false, %281 ], [ true, %285 ], [ false, %296 ], [ false, %300 ], [ false, %304 ], [ true, %308 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %540

313:                                              ; preds = %100
  %314 = inttoptr i64 %77 to ptr
  %315 = inttoptr i64 %76 to ptr
  %316 = getelementptr inbounds nuw i8, ptr %314, i64 8
  %317 = load i64, ptr %316, align 8, !tbaa !99
  %318 = getelementptr inbounds nuw i8, ptr %315, i64 8
  %319 = load i64, ptr %318, align 8, !tbaa !99
  %320 = icmp eq i64 %317, %319
  br i1 %320, label %321, label %540

321:                                              ; preds = %313
  %322 = icmp eq i64 %317, 0
  br i1 %322, label %540, label %323

323:                                              ; preds = %321
  %324 = getelementptr inbounds nuw i8, ptr %314, i64 24
  %325 = getelementptr inbounds nuw i8, ptr %315, i64 24
  %326 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %331

327:                                              ; preds = %377
  %328 = add nuw nsw i64 %332, 1
  %329 = load i64, ptr %316, align 8, !tbaa !99
  %330 = icmp ult i64 %328, %329
  br i1 %330, label %331, label %540, !llvm.loop !232

331:                                              ; preds = %323, %327
  %332 = phi i64 [ 0, %323 ], [ %328, %327 ]
  %333 = load i64, ptr %324, align 8, !tbaa !95
  %334 = icmp ult i64 %333, 2
  br i1 %334, label %335, label %339

335:                                              ; preds = %331
  %336 = load ptr, ptr %314, align 8, !tbaa !97
  %337 = getelementptr inbounds nuw i64, ptr %336, i64 %332
  %338 = load i64, ptr %337, align 8, !tbaa !20
  br label %354

339:                                              ; preds = %331
  %340 = icmp eq i64 %333, 2
  %341 = load ptr, ptr %314, align 8, !tbaa !97
  br i1 %340, label %342, label %346

342:                                              ; preds = %339
  %343 = getelementptr inbounds nuw i32, ptr %341, i64 %332
  %344 = load i32, ptr %343, align 4, !tbaa !6
  %345 = sext i32 %344 to i64
  br label %354

346:                                              ; preds = %339
  %347 = getelementptr inbounds nuw i8, ptr %341, i64 %332
  %348 = load i8, ptr %347, align 1, !tbaa !19
  %349 = icmp eq i64 %333, 3
  %350 = zext i8 %348 to i64
  %351 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %350
  %352 = ptrtoint ptr %351 to i64
  %353 = select i1 %349, i64 %350, i64 %352
  br label %354

354:                                              ; preds = %335, %342, %346
  %355 = phi i64 [ %338, %335 ], [ %345, %342 ], [ %353, %346 ]
  %356 = load i64, ptr %325, align 8, !tbaa !95
  %357 = icmp ult i64 %356, 2
  br i1 %357, label %358, label %362

358:                                              ; preds = %354
  %359 = load ptr, ptr %315, align 8, !tbaa !97
  %360 = getelementptr inbounds nuw i64, ptr %359, i64 %332
  %361 = load i64, ptr %360, align 8, !tbaa !20
  br label %377

362:                                              ; preds = %354
  %363 = icmp eq i64 %356, 2
  %364 = load ptr, ptr %315, align 8, !tbaa !97
  br i1 %363, label %365, label %369

365:                                              ; preds = %362
  %366 = getelementptr inbounds nuw i32, ptr %364, i64 %332
  %367 = load i32, ptr %366, align 4, !tbaa !6
  %368 = sext i32 %367 to i64
  br label %377

369:                                              ; preds = %362
  %370 = getelementptr inbounds nuw i8, ptr %364, i64 %332
  %371 = load i8, ptr %370, align 1, !tbaa !19
  %372 = icmp eq i64 %356, 3
  %373 = zext i8 %371 to i64
  %374 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %373
  %375 = ptrtoint ptr %374 to i64
  %376 = select i1 %372, i64 %373, i64 %375
  br label %377

377:                                              ; preds = %358, %365, %369
  %378 = phi i64 [ %361, %358 ], [ %368, %365 ], [ %376, %369 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !213
  %379 = call fastcc zeroext i1 @same(i64 noundef %355, i64 noundef %378, ptr noundef nonnull %326, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  br i1 %379, label %327, label %540

380:                                              ; preds = %100
  %381 = inttoptr i64 %77 to ptr
  %382 = inttoptr i64 %76 to ptr
  %383 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %384 = load i32, ptr %383, align 8, !tbaa !173
  %385 = getelementptr inbounds nuw i8, ptr %382, i64 16
  %386 = load i32, ptr %385, align 8, !tbaa !173
  %387 = icmp eq i32 %384, %386
  br i1 %387, label %388, label %540

388:                                              ; preds = %380
  %389 = getelementptr inbounds nuw i8, ptr %381, i64 20
  %390 = load i32, ptr %389, align 4, !tbaa !171
  %391 = icmp eq i32 %390, 0
  br i1 %391, label %540, label %392

392:                                              ; preds = %388
  %393 = zext i32 %390 to i64
  %394 = getelementptr inbounds nuw i8, ptr %381, i64 8
  %395 = getelementptr inbounds nuw i8, ptr %382, i64 20
  %396 = getelementptr inbounds nuw i8, ptr %382, i64 8
  %397 = getelementptr inbounds nuw i8, ptr %381, i64 28
  %398 = getelementptr inbounds nuw i8, ptr %382, i64 28
  %399 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %400

400:                                              ; preds = %392, %534
  %401 = phi i64 [ %393, %392 ], [ %537, %534 ]
  %402 = phi i64 [ 0, %392 ], [ %535, %534 ]
  %403 = load ptr, ptr %394, align 8, !tbaa !175
  br label %404

404:                                              ; preds = %409, %400
  %405 = phi i64 [ %402, %400 ], [ %410, %409 ]
  %406 = getelementptr inbounds i32, ptr %403, i64 %405
  %407 = load i32, ptr %406, align 4, !tbaa !6
  %408 = icmp eq i32 %407, 0
  br i1 %408, label %409, label %412

409:                                              ; preds = %404
  %410 = add i64 %405, 1
  %411 = icmp eq i64 %410, %401
  br i1 %411, label %540, label %404, !llvm.loop !186

412:                                              ; preds = %404
  %413 = icmp slt i64 %405, 0
  br i1 %413, label %540, label %414

414:                                              ; preds = %412
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #41
  %415 = load ptr, ptr %381, align 8, !tbaa !170
  %416 = getelementptr inbounds nuw %struct.Entry, ptr %415, i64 %405
  %417 = load i64, ptr %416, align 8, !tbaa !179
  %418 = load i32, ptr %395, align 4, !tbaa !171
  %419 = zext i32 %418 to i64
  %420 = icmp samesign ult i64 %405, %419
  br i1 %420, label %424, label %421

421:                                              ; preds = %414
  %422 = load i8, ptr %397, align 4, !tbaa !162, !range !46
  %423 = load i8, ptr %398, align 4, !tbaa !162, !range !46
  br label %469

424:                                              ; preds = %414
  %425 = load ptr, ptr %396, align 8, !tbaa !175
  %426 = getelementptr inbounds nuw i32, ptr %425, i64 %405
  %427 = load i32, ptr %426, align 4, !tbaa !6
  %428 = icmp eq i32 %427, %407
  %429 = load i8, ptr %397, align 4, !tbaa !162, !range !46
  %430 = load i8, ptr %398, align 4, !tbaa !162, !range !46
  %431 = icmp eq i8 %429, %430
  %432 = select i1 %428, i1 %431, i1 false
  br i1 %432, label %433, label %469

433:                                              ; preds = %424
  %434 = load ptr, ptr %382, align 8, !tbaa !170
  %435 = getelementptr inbounds nuw %struct.Entry, ptr %434, i64 %405
  %436 = load i64, ptr %435, align 8, !tbaa !179
  %437 = icmp eq i64 %436, %417
  br i1 %437, label %503, label %438

438:                                              ; preds = %433
  %439 = trunc nuw i8 %429 to i1
  br i1 %439, label %440, label %497

440:                                              ; preds = %438
  %441 = inttoptr i64 %436 to ptr
  %442 = inttoptr i64 %417 to ptr
  %443 = load i8, ptr %441, align 1, !tbaa !19
  %444 = zext i8 %443 to i32
  %445 = load i8, ptr %442, align 1, !tbaa !19
  %446 = zext i8 %445 to i32
  %447 = sub nsw i32 %444, %446
  %448 = icmp ne i32 %447, 0
  %449 = icmp eq i8 %445, 0
  %450 = or i1 %449, %448
  br i1 %450, label %466, label %451

451:                                              ; preds = %440
  %452 = getelementptr inbounds nuw i8, ptr %441, i64 1
  %453 = load i8, ptr %452, align 1, !tbaa !19
  %454 = zext i8 %453 to i32
  %455 = getelementptr inbounds nuw i8, ptr %442, i64 1
  %456 = load i8, ptr %455, align 1, !tbaa !19
  %457 = zext i8 %456 to i32
  %458 = sub nsw i32 %454, %457
  %459 = icmp ne i32 %458, 0
  %460 = icmp eq i8 %456, 0
  %461 = or i1 %460, %459
  br i1 %461, label %466, label %462

462:                                              ; preds = %451
  %463 = getelementptr inbounds nuw i8, ptr %441, i64 2
  %464 = getelementptr inbounds nuw i8, ptr %442, i64 2
  %465 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %463, ptr noundef nonnull readonly %464)
  br label %466

466:                                              ; preds = %440, %451, %462
  %467 = phi i32 [ %458, %451 ], [ %447, %440 ], [ %465, %462 ]
  %468 = icmp eq i32 %467, 0
  br i1 %468, label %503, label %497

469:                                              ; preds = %421, %424
  %470 = phi i8 [ %423, %421 ], [ %430, %424 ]
  %471 = phi i8 [ %422, %421 ], [ %429, %424 ]
  %472 = icmp eq i8 %471, %470
  br i1 %472, label %497, label %473

473:                                              ; preds = %469
  %474 = trunc nuw i8 %470 to i1
  br i1 %474, label %475, label %489

475:                                              ; preds = %473
  %476 = inttoptr i64 %417 to ptr
  %477 = load i8, ptr %476, align 1, !tbaa !19
  %478 = icmp eq i8 %477, 0
  br i1 %478, label %491, label %479

479:                                              ; preds = %475, %479
  %480 = phi i8 [ %487, %479 ], [ %477, %475 ]
  %481 = phi ptr [ %486, %479 ], [ %476, %475 ]
  %482 = phi i64 [ %485, %479 ], [ -3750763034362895579, %475 ]
  %483 = zext i8 %480 to i64
  %484 = xor i64 %482, %483
  %485 = mul i64 %484, 1099511628211
  %486 = getelementptr inbounds nuw i8, ptr %481, i64 1
  %487 = load i8, ptr %486, align 1, !tbaa !19
  %488 = icmp eq i8 %487, 0
  br i1 %488, label %491, label %479, !llvm.loop !169

489:                                              ; preds = %473
  %490 = xor i64 %417, -3750763034362895579
  br label %491

491:                                              ; preds = %479, %475, %489
  %492 = phi i64 [ %490, %489 ], [ -3750763034362895579, %475 ], [ %485, %479 ]
  %493 = mul i64 %492, -7046029254386353131
  %494 = lshr i64 %493, 32
  %495 = trunc nuw i64 %494 to i32
  %496 = or i32 %495, 1
  br label %497

497:                                              ; preds = %466, %438, %469, %491
  %498 = phi i32 [ %496, %491 ], [ %407, %469 ], [ %407, %438 ], [ %407, %466 ]
  %499 = call fastcc i64 @find_entry(ptr noundef nonnull %382, i64 noundef %417, i32 noundef %498, ptr noundef %8)
  %500 = icmp slt i64 %499, 0
  br i1 %500, label %539, label %501

501:                                              ; preds = %497
  %502 = load ptr, ptr %382, align 8, !tbaa !170
  br label %503

503:                                              ; preds = %501, %433, %466
  %504 = phi ptr [ %502, %501 ], [ %434, %466 ], [ %434, %433 ]
  %505 = phi i64 [ %499, %501 ], [ %405, %466 ], [ %405, %433 ]
  %506 = getelementptr inbounds nuw i8, ptr %416, i64 8
  %507 = load i64, ptr %506, align 8, !tbaa !183
  %508 = getelementptr inbounds nuw %struct.Entry, ptr %504, i64 %505
  %509 = getelementptr inbounds nuw i8, ptr %508, i64 8
  %510 = load i64, ptr %509, align 8, !tbaa !183
  %511 = load i8, ptr %399, align 1, !tbaa !19
  br label %512

512:                                              ; preds = %530, %503
  %513 = phi i8 [ %511, %503 ], [ %525, %530 ]
  %514 = phi ptr [ %399, %503 ], [ %524, %530 ]
  %515 = phi i32 [ 0, %503 ], [ %523, %530 ]
  switch i8 %513, label %518 [
    i8 91, label %516
    i8 123, label %516
  ]

516:                                              ; preds = %512, %512
  %517 = add nsw i32 %515, 1
  br label %518

518:                                              ; preds = %516, %512
  %519 = phi i32 [ %517, %516 ], [ %515, %512 ]
  switch i8 %513, label %522 [
    i8 93, label %520
    i8 125, label %520
  ]

520:                                              ; preds = %518, %518
  %521 = add nsw i32 %519, -1
  br label %522

522:                                              ; preds = %520, %518
  %523 = phi i32 [ %521, %520 ], [ %519, %518 ]
  %524 = getelementptr inbounds nuw i8, ptr %514, i64 1
  %525 = load i8, ptr %524, align 1, !tbaa !19
  %526 = icmp eq i8 %525, 0
  br i1 %526, label %531, label %527

527:                                              ; preds = %522
  %528 = icmp eq i32 %523, 0
  br i1 %528, label %529, label %530

529:                                              ; preds = %527
  switch i8 %525, label %530 [
    i8 58, label %531
    i8 93, label %531
    i8 125, label %531
  ]

530:                                              ; preds = %529, %527
  br label %512

531:                                              ; preds = %522, %529, %529, %529
  %532 = getelementptr inbounds nuw i8, ptr %514, i64 3
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !213
  %533 = call fastcc zeroext i1 @same(i64 noundef %507, i64 noundef %510, ptr noundef nonnull %532, ptr dead_on_return noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #41
  br i1 %533, label %534, label %539

534:                                              ; preds = %531
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #41
  %535 = add nuw nsw i64 %405, 1
  %536 = load i32, ptr %389, align 4, !tbaa !171
  %537 = zext i32 %536 to i64
  %538 = icmp slt i64 %535, %537
  br i1 %538, label %400, label %540

539:                                              ; preds = %497, %531
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #41
  br label %540, !llvm.loop !233

540:                                              ; preds = %377, %327, %412, %534, %409, %321, %388, %539, %380, %313, %86, %11, %39, %311, %81, %46, %42
  %541 = phi i1 [ %82, %81 ], [ %45, %42 ], [ %47, %46 ], [ %41, %39 ], [ %312, %311 ], [ true, %86 ], [ false, %380 ], [ true, %11 ], [ true, %388 ], [ false, %313 ], [ true, %321 ], [ false, %539 ], [ true, %412 ], [ true, %409 ], [ true, %534 ], [ %379, %327 ], [ %379, %377 ]
  ret i1 %541
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #31

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #41
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !99
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %42, label %9

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %12

12:                                               ; preds = %9, %38
  %13 = phi i64 [ 0, %9 ], [ %39, %38 ]
  %14 = load i64, ptr %10, align 8, !tbaa !95
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !97
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !97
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %11, align 4, !tbaa !6
  %37 = call fastcc zeroext i1 @same(i64 noundef %36, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br i1 %37, label %42, label %38

38:                                               ; preds = %35
  %39 = add nuw nsw i64 %13, 1
  %40 = load i64, ptr %6, align 8, !tbaa !99
  %41 = icmp ult i64 %39, %40
  br i1 %41, label %12, label %42, !llvm.loop !234

42:                                               ; preds = %35, %38, %3
  %43 = phi i64 [ -1, %3 ], [ -1, %38 ], [ %13, %35 ]
  ret i64 %43
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !99
  %5 = icmp sgt i64 %4, 576460752303423487
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #54
  unreachable

7:                                                ; preds = %2
  %8 = shl i64 %4, 3
  %9 = icmp sgt i64 %4, 0
  %10 = icmp ult i64 %8, 65
  %11 = and i1 %9, %10
  br i1 %11, label %12, label %17

12:                                               ; preds = %7
  %13 = add nuw nsw i64 %8, 32
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !95
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store ptr %16, ptr %14, align 8, !tbaa !97
  br label %23

17:                                               ; preds = %7
  %18 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 24
  store i64 1, ptr %19, align 8, !tbaa !95
  %20 = icmp eq i64 %4, 0
  br i1 %20, label %23, label %21

21:                                               ; preds = %17
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef zeroext true)
  store ptr %22, ptr %18, align 8, !tbaa !97
  br label %23

23:                                               ; preds = %12, %17, %21
  %24 = phi ptr [ %18, %17 ], [ %18, %21 ], [ %14, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %4, ptr %25, align 8, !tbaa !98
  %26 = load i64, ptr %3, align 8, !tbaa !99
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %31

30:                                               ; preds = %54, %23
  ret ptr %24

31:                                               ; preds = %28, %54
  %32 = phi i64 [ 0, %28 ], [ %56, %54 ]
  %33 = load i64, ptr %29, align 8, !tbaa !95
  %34 = icmp ult i64 %33, 2
  br i1 %34, label %35, label %39

35:                                               ; preds = %31
  %36 = load ptr, ptr %0, align 8, !tbaa !97
  %37 = getelementptr inbounds nuw i64, ptr %36, i64 %32
  %38 = load i64, ptr %37, align 8, !tbaa !20
  br label %54

39:                                               ; preds = %31
  %40 = icmp eq i64 %33, 2
  %41 = load ptr, ptr %0, align 8, !tbaa !97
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
  %57 = load i64, ptr %3, align 8, !tbaa !99
  %58 = icmp ult i64 %56, %57
  br i1 %58, label %31, label %30, !llvm.loop !235
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %2) #41
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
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
  br i1 %17, label %18, label %6, !llvm.loop !51

18:                                               ; preds = %6
  %19 = icmp slt i64 %0, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %18
  store i8 45, ptr %3, align 1, !tbaa !19
  br label %21

21:                                               ; preds = %20, %18
  %22 = phi ptr [ %5, %20 ], [ %3, %18 ]
  %23 = phi i64 [ 1, %20 ], [ 0, %18 ]
  %24 = icmp eq i64 %15, 0
  br i1 %24, label %67, label %25

25:                                               ; preds = %21
  %26 = icmp ult i64 %15, 64
  br i1 %26, label %55, label %27

27:                                               ; preds = %25
  %28 = and i64 %15, -64
  %29 = or disjoint i64 %23, %28
  %30 = and i64 %15, 63
  br label %31

31:                                               ; preds = %31, %27
  %32 = phi i64 [ 0, %27 ], [ %51, %31 ]
  %33 = sub i64 %7, %32
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 %33
  %35 = getelementptr inbounds i8, ptr %34, i64 -15
  %36 = getelementptr inbounds i8, ptr %34, i64 -31
  %37 = getelementptr inbounds i8, ptr %34, i64 -47
  %38 = getelementptr inbounds i8, ptr %34, i64 -63
  %39 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %40 = load <16 x i8>, ptr %36, align 1, !tbaa !19
  %41 = load <16 x i8>, ptr %37, align 1, !tbaa !19
  %42 = load <16 x i8>, ptr %38, align 1, !tbaa !19
  %43 = shufflevector <16 x i8> %39, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %44 = shufflevector <16 x i8> %40, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %45 = shufflevector <16 x i8> %41, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %46 = shufflevector <16 x i8> %42, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %47 = getelementptr inbounds nuw i8, ptr %22, i64 %32
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 48
  store <16 x i8> %43, ptr %47, align 1, !tbaa !19
  store <16 x i8> %44, ptr %48, align 1, !tbaa !19
  store <16 x i8> %45, ptr %49, align 1, !tbaa !19
  store <16 x i8> %46, ptr %50, align 1, !tbaa !19
  %51 = add nuw i64 %32, 64
  %52 = icmp eq i64 %51, %28
  br i1 %52, label %53, label %31, !llvm.loop !236

53:                                               ; preds = %31
  %54 = icmp eq i64 %15, %28
  br i1 %54, label %67, label %55

55:                                               ; preds = %25, %53
  %56 = phi i64 [ %23, %25 ], [ %29, %53 ]
  %57 = phi i64 [ %15, %25 ], [ %30, %53 ]
  br label %58

58:                                               ; preds = %55, %58
  %59 = phi i64 [ %64, %58 ], [ %56, %55 ]
  %60 = phi i64 [ %61, %58 ], [ %57, %55 ]
  %61 = add i64 %60, -1
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !19
  %64 = add i64 %59, 1
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 %59
  store i8 %63, ptr %65, align 1, !tbaa !19
  %66 = icmp eq i64 %61, 0
  br i1 %66, label %67, label %58, !llvm.loop !237

67:                                               ; preds = %58, %53, %21
  %68 = phi i64 [ %23, %21 ], [ %29, %53 ], [ %64, %58 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 %68
  store i8 0, ptr %69, align 1, !tbaa !19
  %70 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %71 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %70) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_format(ptr noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef %0, double noundef %1)
  %8 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %9 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %8) #41
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %4 = call i32 @"\01_fputs"(ptr noundef nonnull %2, ptr noundef %3) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #32 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.25, i32 noundef 0) #54
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #55
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef %0) local_unnamed_addr #33 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #54
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %9 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %8) #41
  %10 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %11 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %10) #41
  tail call void @_Exit(i32 noundef 1) #56
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #41
  %6 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %7 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %6) #41
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_ask(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #57
  %4 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #41
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = icmp eq ptr %3, null
  br i1 %8, label %26, label %9

9:                                                ; preds = %2, %21
  %10 = phi i64 [ %22, %21 ], [ 64, %2 ]
  %11 = phi ptr [ %23, %21 ], [ %3, %2 ]
  %12 = phi i64 [ %15, %21 ], [ 0, %2 ]
  %13 = tail call i32 @getchar()
  switch i32 %13, label %14 [
    i32 -1, label %27
    i32 10, label %27
  ]

14:                                               ; preds = %9
  %15 = add i64 %12, 1
  %16 = icmp eq i64 %15, %10
  br i1 %16, label %17, label %21

17:                                               ; preds = %14
  %18 = shl i64 %10, 1
  %19 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %18) #58
  %20 = icmp eq ptr %19, null
  br i1 %20, label %26, label %21

21:                                               ; preds = %17, %14
  %22 = phi i64 [ %18, %17 ], [ %10, %14 ]
  %23 = phi ptr [ %19, %17 ], [ %11, %14 ]
  %24 = trunc i32 %13 to i8
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %12
  store i8 %24, ptr %25, align 1, !tbaa !19
  br label %9, !llvm.loop !238

26:                                               ; preds = %17, %2
  tail call fastcc void @out_of_memory() #54
  unreachable

27:                                               ; preds = %9, %9
  %28 = icmp eq i32 %13, -1
  %29 = icmp eq i64 %12, 0
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @rt_fail(ptr noundef nonnull @.str.26, i32 noundef %1) #54
  unreachable

32:                                               ; preds = %27
  br i1 %29, label %40, label %33

33:                                               ; preds = %32
  %34 = getelementptr i8, ptr %11, i64 %12
  %35 = getelementptr i8, ptr %34, i64 -1
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = icmp eq i8 %36, 13
  %38 = sext i1 %37 to i64
  %39 = add i64 %12, %38
  br label %40

40:                                               ; preds = %33, %32
  %41 = phi i64 [ 0, %32 ], [ %39, %33 ]
  %42 = add i64 %41, 1
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef nonnull readonly align 1 %11, i64 noundef %41, i1 noundef false) #41
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %41
  store i8 0, ptr %44, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %43
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #35

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %6 = tail call ptr @__error() #41
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @__error() #41
  %12 = load i32, ptr %11, align 4, !tbaa !6
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.11) #41
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.27)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %3 = call i32 @"\01_stat"(ptr noundef %0, ptr noundef nonnull %2) #41
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %7 = load i16, ptr %6, align 4, !tbaa !239
  %8 = and i16 %7, -4096
  %9 = icmp eq i16 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.28) #41
  %12 = icmp ne ptr %11, null
  br i1 %12, label %13, label %15

13:                                               ; preds = %10
  %14 = call i32 @fclose(ptr noundef nonnull %11)
  br label %15

15:                                               ; preds = %13, %10
  %16 = zext i1 %12 to i64
  br label %17

17:                                               ; preds = %1, %5, %15
  %18 = phi i64 [ %16, %15 ], [ 0, %5 ], [ 0, %1 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret i64 %18
}

declare i32 @"\01_stat"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.28) #41
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #57
  %9 = icmp eq ptr %8, null
  br i1 %9, label %28, label %10

10:                                               ; preds = %7, %24
  %11 = phi i64 [ %26, %24 ], [ 4096, %7 ]
  %12 = phi i64 [ %19, %24 ], [ 0, %7 ]
  %13 = phi ptr [ %25, %24 ], [ %8, %7 ]
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %12
  %15 = sub i64 %11, %12
  %16 = tail call i64 @fread(ptr noundef nonnull %14, i64 noundef 1, i64 noundef %15, ptr noundef nonnull %3)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %29, label %18

18:                                               ; preds = %10
  %19 = add i64 %16, %12
  %20 = icmp eq i64 %19, %11
  br i1 %20, label %21, label %24

21:                                               ; preds = %18
  %22 = shl i64 %11, 1
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #58
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !242

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #54
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.30, i64 noundef 3)
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %34, i64 3, i64 0
  br label %36

36:                                               ; preds = %32, %29
  %37 = phi i64 [ 0, %29 ], [ %35, %32 ]
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %37
  %39 = sub i64 %12, %37
  %40 = add i64 %39, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %41, ptr noundef nonnull readonly align 1 %38, i64 noundef %39, i1 noundef false) #41
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %13)
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #41
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.31)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #54
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = call i32 @"\01_stat"(ptr noundef %0, ptr noundef nonnull %4) #41
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %9 = load i16, ptr %8, align 4, !tbaa !239
  %10 = and i16 %9, -4096
  %11 = icmp eq i16 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.28) #41
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %20

17:                                               ; preds = %12
  %18 = call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  %19 = call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store <2 x i64> <i64 0, i64 1>, ptr %6, align 8, !tbaa !22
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
  store <2 x i64> <i64 0, i64 1>, ptr %15, align 8, !tbaa !22
  %16 = call fastcc ptr @csv_cell(ptr noundef %3)
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !99
  %19 = load i64, ptr %15, align 8, !tbaa !98
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %24

21:                                               ; preds = %11, %42
  %22 = phi ptr [ %38, %42 ], [ %16, %11 ]
  tail call fastcc void @grow(ptr noundef nonnull %13)
  %23 = load i64, ptr %17, align 8, !tbaa !99
  br label %24

24:                                               ; preds = %11, %21
  %25 = phi i64 [ %23, %21 ], [ %18, %11 ]
  %26 = phi ptr [ %22, %21 ], [ %16, %11 ]
  br label %27

27:                                               ; preds = %24, %36
  %28 = phi i64 [ %39, %36 ], [ %25, %24 ]
  %29 = phi ptr [ %38, %36 ], [ %26, %24 ]
  %30 = ptrtoint ptr %29 to i64
  %31 = load ptr, ptr %13, align 8, !tbaa !97
  %32 = add i64 %28, 1
  store i64 %32, ptr %17, align 8, !tbaa !99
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
  %39 = load i64, ptr %17, align 8, !tbaa !99
  %40 = load i64, ptr %15, align 8, !tbaa !98
  %41 = icmp eq i64 %39, %40
  br i1 %41, label %42, label %27, !llvm.loop !243

42:                                               ; preds = %36
  br label %21, !llvm.loop !243

43:                                               ; preds = %27
  %44 = getelementptr inbounds nuw i8, ptr %34, i64 1
  store ptr %44, ptr %3, align 8, !tbaa !15
  br label %45

45:                                               ; preds = %27, %43
  %46 = phi ptr [ %44, %43 ], [ %34, %27 ]
  %47 = icmp eq i64 %28, 0
  br i1 %47, label %48, label %70

48:                                               ; preds = %45
  %49 = load i64, ptr %14, align 8, !tbaa !95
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
  br i1 %69, label %153, label %70, !llvm.loop !244

70:                                               ; preds = %65, %45
  %71 = icmp eq ptr %12, null
  br i1 %71, label %153, label %72, !llvm.loop !244

72:                                               ; preds = %70
  %73 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !99
  %75 = icmp ugt i64 %32, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %72
  %77 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.32)
  tail call void @rt_fail(ptr noundef %77, i32 noundef %1) #54
  unreachable

78:                                               ; preds = %72
  %79 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 28
  store i8 1, ptr %80, align 4, !tbaa !162
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 29
  store i8 1, ptr %81, align 1, !tbaa !166
  %82 = load i64, ptr %73, align 8, !tbaa !99
  %83 = icmp eq i64 %82, 0
  br i1 %83, label %86, label %84

84:                                               ; preds = %78
  %85 = getelementptr inbounds nuw i8, ptr %12, i64 24
  br label %98

86:                                               ; preds = %147, %78
  %87 = ptrtoint ptr %79 to i64
  %88 = load i64, ptr %10, align 8, !tbaa !99
  %89 = load i64, ptr %6, align 8, !tbaa !98
  %90 = icmp eq i64 %88, %89
  br i1 %90, label %91, label %93

91:                                               ; preds = %86
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %92 = load i64, ptr %10, align 8, !tbaa !99
  br label %93

93:                                               ; preds = %86, %91
  %94 = phi i64 [ %92, %91 ], [ %88, %86 ]
  %95 = load ptr, ptr %5, align 8, !tbaa !97
  %96 = add i64 %94, 1
  store i64 %96, ptr %10, align 8, !tbaa !99
  %97 = getelementptr inbounds nuw i64, ptr %95, i64 %94
  store i64 %87, ptr %97, align 8, !tbaa !20
  br label %153

98:                                               ; preds = %84, %147
  %99 = phi i64 [ 0, %84 ], [ %150, %147 ]
  %100 = load i64, ptr %85, align 8, !tbaa !95
  %101 = icmp ult i64 %100, 2
  br i1 %101, label %102, label %106

102:                                              ; preds = %98
  %103 = load ptr, ptr %12, align 8, !tbaa !97
  %104 = getelementptr inbounds nuw i64, ptr %103, i64 %99
  %105 = load i64, ptr %104, align 8, !tbaa !20
  br label %121

106:                                              ; preds = %98
  %107 = icmp eq i64 %100, 2
  %108 = load ptr, ptr %12, align 8, !tbaa !97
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
  %123 = load i64, ptr %17, align 8, !tbaa !99
  %124 = icmp ult i64 %99, %123
  br i1 %124, label %125, label %147

125:                                              ; preds = %121
  %126 = load i64, ptr %14, align 8, !tbaa !95
  %127 = icmp ult i64 %126, 2
  br i1 %127, label %128, label %132

128:                                              ; preds = %125
  %129 = load ptr, ptr %13, align 8, !tbaa !97
  %130 = getelementptr inbounds nuw i64, ptr %129, i64 %99
  %131 = load i64, ptr %130, align 8, !tbaa !20
  br label %147

132:                                              ; preds = %125
  %133 = icmp eq i64 %126, 2
  %134 = load ptr, ptr %13, align 8, !tbaa !97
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
  %151 = load i64, ptr %73, align 8, !tbaa !99
  %152 = icmp ult i64 %150, %151
  br i1 %152, label %98, label %86, !llvm.loop !245

153:                                              ; preds = %70, %65, %93
  %154 = phi ptr [ %12, %93 ], [ %12, %65 ], [ %13, %70 ]
  %155 = load i8, ptr %46, align 1, !tbaa !19
  %156 = icmp eq i8 %155, 0
  br i1 %156, label %157, label %11

157:                                              ; preds = %153, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.82)
  %7 = getelementptr i8, ptr %2, i64 %6
  store ptr %7, ptr %0, align 8, !tbaa !15
  %8 = icmp eq i64 %6, 0
  br i1 %8, label %18, label %9

9:                                                ; preds = %5
  %10 = load i8, ptr %7, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 44
  br i1 %11, label %18, label %12

12:                                               ; preds = %9
  %13 = getelementptr i8, ptr %7, i64 -1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 13
  %16 = sext i1 %15 to i64
  %17 = add i64 %6, %16
  br label %18

18:                                               ; preds = %12, %9, %5
  %19 = phi i64 [ 0, %5 ], [ %17, %12 ], [ %6, %9 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %2, i64 noundef %19, i1 noundef false) #41
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  br label %53

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %25

25:                                               ; preds = %33, %23
  %26 = phi i64 [ 1, %23 ], [ %36, %33 ]
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 %26
  %28 = load i8, ptr %27, align 1, !tbaa !19
  switch i8 %28, label %33 [
    i8 0, label %37
    i8 34, label %29
  ]

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 1
  %31 = load i8, ptr %30, align 1, !tbaa !19
  %32 = icmp eq i8 %31, 34
  br i1 %32, label %33, label %37

33:                                               ; preds = %25, %29
  %34 = icmp eq i8 %28, 34
  %35 = select i1 %34, i64 2, i64 1
  %36 = add nuw nsw i64 %26, %35
  br label %25, !llvm.loop !246

37:                                               ; preds = %25, %29
  %38 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  %39 = icmp samesign ugt i64 %26, 1
  br i1 %39, label %40, label %49

40:                                               ; preds = %37, %40
  %41 = phi ptr [ %44, %40 ], [ %38, %37 ]
  %42 = phi ptr [ %47, %40 ], [ %24, %37 ]
  %43 = load i8, ptr %42, align 1, !tbaa !19
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 1
  store i8 %43, ptr %41, align 1, !tbaa !19
  %45 = icmp eq i8 %43, 34
  %46 = select i1 %45, i64 2, i64 1
  %47 = getelementptr inbounds nuw i8, ptr %42, i64 %46
  %48 = icmp ult ptr %47, %27
  br i1 %48, label %40, label %49, !llvm.loop !247

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.82)
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.33) #41
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %8 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4) #41
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = select i1 %11, i1 %9, i1 false
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #54
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_append(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.34) #41
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %8 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4) #41
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = select i1 %11, i1 %9, i1 false
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #54
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.28) #41
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 3, ptr %9, align 8, !tbaa !95
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef 4096, i1 noundef zeroext false)
  store ptr %10, ptr %8, align 8, !tbaa !97
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 4096, ptr %11, align 8, !tbaa !98
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !99
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 %13
  %15 = sub i64 4096, %13
  %16 = tail call i64 @fread(ptr noundef %14, i64 noundef 1, i64 noundef %15, ptr noundef nonnull %3)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %35, label %18

18:                                               ; preds = %7, %27
  %19 = phi i64 [ %33, %27 ], [ %16, %7 ]
  %20 = load i64, ptr %12, align 8, !tbaa !99
  %21 = add i64 %20, %19
  store i64 %21, ptr %12, align 8, !tbaa !99
  %22 = load i64, ptr %11, align 8, !tbaa !98
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %24, label %27

24:                                               ; preds = %18
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %25 = load i64, ptr %12, align 8, !tbaa !99
  %26 = load i64, ptr %11, align 8, !tbaa !98
  br label %27

27:                                               ; preds = %24, %18
  %28 = phi i64 [ %26, %24 ], [ %22, %18 ]
  %29 = phi i64 [ %25, %24 ], [ %21, %18 ]
  %30 = load ptr, ptr %8, align 8, !tbaa !97
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %29
  %32 = sub i64 %28, %29
  %33 = tail call i64 @fread(ptr noundef %31, i64 noundef 1, i64 noundef %32, ptr noundef nonnull %3)
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %35, label %18, !llvm.loop !248

35:                                               ; preds = %27, %7
  %36 = tail call i32 @fclose(ptr noundef nonnull %3)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !99
  %6 = tail call i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = tail call ptr @malloc(i64 noundef %6) #57
  %8 = icmp eq ptr %7, null
  br i1 %8, label %18, label %9

9:                                                ; preds = %3
  %10 = icmp eq i64 %5, 0
  br i1 %10, label %19, label %11

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !97
  br label %23

18:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #54
  unreachable

19:                                               ; preds = %48, %9
  %20 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.33) #41
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %54

22:                                               ; preds = %19
  tail call void @free(ptr noundef nonnull %7)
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
  tail call void @free(ptr noundef nonnull %7)
  %43 = tail call ptr @rt_int_text(i64 noundef %40)
  %44 = tail call ptr @rt_join(ptr noundef nonnull @.str.35, ptr noundef %43)
  %45 = tail call ptr @rt_int_text(i64 noundef %24)
  %46 = tail call ptr @rt_join(ptr noundef nonnull @.str.36, ptr noundef %45)
  %47 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %46)
  tail call void @rt_fail(ptr noundef %47, i32 noundef %2) #54
  unreachable

48:                                               ; preds = %33, %39
  %49 = phi i64 [ %40, %39 ], [ %36, %33 ]
  %50 = trunc nuw i64 %49 to i8
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 %24
  store i8 %50, ptr %51, align 1, !tbaa !19
  %52 = add nuw i64 %24, 1
  %53 = icmp eq i64 %52, %5
  br i1 %53, label %19, label %23, !llvm.loop !249

54:                                               ; preds = %19
  %55 = load i64, ptr %4, align 8, !tbaa !99
  %56 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %7, i64 noundef 1, i64 noundef %55, ptr noundef nonnull %20) #41
  %57 = load i64, ptr %4, align 8, !tbaa !99
  %58 = icmp eq i64 %56, %57
  %59 = tail call i32 @fclose(ptr noundef nonnull %20)
  %60 = icmp eq i32 %59, 0
  %61 = select i1 %60, i1 %58, i1 false
  tail call void @free(ptr noundef nonnull %7)
  br i1 %61, label %64, label %62

62:                                               ; preds = %22, %54
  %63 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %63, i32 noundef %2) #54
  unreachable

64:                                               ; preds = %54
  ret void
}

declare i64 @"\01_fwrite"(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0)
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1)
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i16 noundef zeroext 511)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call ptr @__error() #41
  %6 = load i32, ptr %5, align 4, !tbaa !6
  %7 = icmp eq i32 %6, 17
  %8 = zext i1 %7 to i64
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i64 [ 1, %1 ], [ %8, %4 ]
  ret i64 %10
}

; Function Attrs: nofree nounwind
declare noundef i32 @mkdir(ptr noundef readonly captures(none), i16 noundef zeroext) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_start_arguments(i32 noundef %0, ptr noundef %1) local_unnamed_addr #4 {
  store i32 %0, ptr @argument_count, align 4, !tbaa !6
  store ptr %1, ptr @argument_values, align 8, !tbaa !218
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %struct._opaque_pthread_attr_t, align 8
  %5 = alloca ptr, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #41
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #41
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #41
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #41
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #54
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @"\01_read"(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #41
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !250

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @"\01_close"(i32 noundef %20) #41
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @"\01_close"(i32 noundef %22) #41
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret void
}

declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @pipe(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #32 {
  tail call fastcc void @find_stack()
  tail call void %0() #41
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.85, ptr noundef %2) #41
  %4 = load ptr, ptr @test_name, align 8, !tbaa !15
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = tail call i32 @"\01_fputs"(ptr noundef %4, ptr noundef %5) #41
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %7) #41
  %9 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %10 = tail call i32 @fflush(ptr noundef %9)
  %11 = load i64, ptr @passed, align 8, !tbaa !20
  %12 = add nsw i64 %11, 1
  store i64 %12, ptr @passed, align 8, !tbaa !20
  %13 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %14 = tail call i64 @"\01_write"(i32 noundef %13, ptr noundef nonnull @.str.10, i64 noundef 1) #41
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #56
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @"\01_pause"() #41
  br label %17
}

declare i64 @"\01_read"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_close"(i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.38, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = call i32 @"\01_fputs"(ptr noundef nonnull %1, ptr noundef %5) #41
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %struct._opaque_pthread_attr_t, align 8
  %6 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store ptr %2, ptr %4, align 8, !tbaa !251
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !253
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !254
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store <2 x i32> <i32 1, i32 0>, ptr %12, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #41
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #41
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #41
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !253
  %19 = load ptr, ptr %10, align 8, !tbaa !254
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #41
  br label %25

21:                                               ; preds = %3
  %22 = load ptr, ptr %6, align 8, !tbaa !255
  %23 = call i32 @"\01_pthread_join"(ptr noundef %22, ptr noundef null) #41
  %24 = load i32, ptr %12, align 8, !tbaa !257
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !251
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !253
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !254
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #41
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !257
  ret ptr null
}

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = load i32, ptr @argument_count, align 4, !tbaa !6
  %2 = sext i32 %1 to i64
  %3 = shl nsw i64 %2, 3
  %4 = icmp sgt i32 %1, 0
  %5 = icmp ult i64 %3, 65
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %12

7:                                                ; preds = %0
  %8 = add nuw nsw i64 %3, 32
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %10, align 8, !tbaa !95
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store ptr %11, ptr %9, align 8, !tbaa !97
  br label %18

12:                                               ; preds = %0
  %13 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store i64 1, ptr %14, align 8, !tbaa !95
  %15 = icmp eq i32 %1, 0
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext true)
  store ptr %17, ptr %13, align 8, !tbaa !97
  br label %18

18:                                               ; preds = %7, %12, %16
  %19 = phi ptr [ %13, %12 ], [ %13, %16 ], [ %9, %7 ]
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  store i64 %2, ptr %20, align 8, !tbaa !98
  %21 = load i32, ptr @argument_count, align 4, !tbaa !6
  %22 = icmp sgt i32 %21, 0
  br i1 %22, label %23, label %25

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 8
  br label %26

25:                                               ; preds = %41, %18
  ret ptr %19

26:                                               ; preds = %23, %41
  %27 = phi i64 [ 0, %23 ], [ %46, %41 ]
  %28 = load ptr, ptr @argument_values, align 8, !tbaa !218
  %29 = getelementptr inbounds nuw ptr, ptr %28, i64 %27
  %30 = load ptr, ptr %29, align 8, !tbaa !15
  %31 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %30) #41
  %32 = add i64 %31, 1
  %33 = tail call fastcc ptr @rt_alloc(i64 noundef %32, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %33, ptr noundef nonnull readonly align 1 %30, i64 noundef %31, i1 noundef false) #41
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 %31
  store i8 0, ptr %34, align 1, !tbaa !19
  %35 = ptrtoint ptr %33 to i64
  %36 = load i64, ptr %24, align 8, !tbaa !99
  %37 = load i64, ptr %20, align 8, !tbaa !98
  %38 = icmp eq i64 %36, %37
  br i1 %38, label %39, label %41

39:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %19)
  %40 = load i64, ptr %24, align 8, !tbaa !99
  br label %41

41:                                               ; preds = %26, %39
  %42 = phi i64 [ %40, %39 ], [ %36, %26 ]
  %43 = load ptr, ptr %19, align 8, !tbaa !97
  %44 = add i64 %42, 1
  store i64 %44, ptr %24, align 8, !tbaa !99
  %45 = getelementptr inbounds nuw i64, ptr %43, i64 %42
  store i64 %35, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %27, 1
  %47 = load i32, ptr @argument_count, align 4, !tbaa !6
  %48 = sext i32 %47 to i64
  %49 = icmp slt i64 %46, %48
  br i1 %49, label %26, label %25, !llvm.loop !258
}

; Function Attrs: nounwind uwtable
define internal range(i64 -1, 256) i64 @rt_run_program(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call fastcc i64 @run_program(ptr noundef %0, ptr noundef null, ptr noundef null)
  ret i64 %2
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i64 -1, 256) i64 @run_program(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca i32, align 4
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !99
  %9 = shl i64 %8, 3
  %10 = add i64 %9, 8
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext true)
  %12 = load i64, ptr %7, align 8, !tbaa !99
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %21, label %14

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !95
  %17 = icmp ult i64 %16, 2
  %18 = icmp eq i64 %16, 2
  %19 = icmp eq i64 %16, 3
  %20 = load ptr, ptr %0, align 8, !tbaa !97
  br label %24

21:                                               ; preds = %41, %3
  %22 = tail call i32 @fork() #41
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
  br i1 %46, label %21, label %24, !llvm.loop !259

47:                                               ; preds = %21
  %48 = icmp eq ptr %2, null
  br i1 %48, label %63, label %49

49:                                               ; preds = %47
  %50 = load i8, ptr %1, align 1, !tbaa !19
  %51 = icmp eq i8 %50, 0
  %52 = select i1 %51, ptr @.str.86, ptr %1
  %53 = load ptr, ptr @__stdinp, align 8, !tbaa !17
  %54 = tail call ptr @"\01_freopen"(ptr noundef nonnull %52, ptr noundef nonnull @.str.28, ptr noundef %53) #41
  %55 = icmp eq ptr %54, null
  br i1 %55, label %60, label %56

56:                                               ; preds = %49
  %57 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %58 = tail call ptr @"\01_freopen"(ptr noundef nonnull %2, ptr noundef nonnull @.str.33, ptr noundef %57) #41
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %61

60:                                               ; preds = %56, %49
  tail call void @_exit(i32 noundef 127) #55
  unreachable

61:                                               ; preds = %56
  %62 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #41
  br label %63

63:                                               ; preds = %47, %61
  %64 = load ptr, ptr %11, align 8, !tbaa !15
  %65 = tail call i32 @execvp(ptr noundef %64, ptr noundef nonnull %11) #41
  tail call void @_exit(i32 noundef 127) #55
  unreachable

66:                                               ; preds = %21
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %67 = icmp slt i32 %22, 0
  br i1 %67, label %81, label %68

68:                                               ; preds = %66
  %69 = call i32 @"\01_waitpid"(i32 noundef %22, ptr noundef nonnull %4, i32 noundef 0) #41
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #41
  %6 = load i64, ptr %1, align 8, !tbaa !260
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !261
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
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

declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.39, i32 noundef %2) #54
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #41
  %17 = load i64, ptr %5, align 8, !tbaa !260
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !261
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #41
  %46 = load i64, ptr %4, align 8, !tbaa !260
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !261
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  br i1 %62, label %63, label %41, !llvm.loop !262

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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #41
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #41
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %6 = load i32, ptr %5, align 4, !tbaa !263
  %7 = add nsw i32 %6, 1900
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %10 = load i32, ptr %9, align 8, !tbaa !265
  %11 = add nsw i32 %10, 1
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %14 = load i32, ptr %13, align 4, !tbaa !266
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i32, ptr %16, align 8, !tbaa !267
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %20 = load i32, ptr %19, align 4, !tbaa !268
  %21 = sext i32 %20 to i64
  %22 = load i32, ptr %2, align 8, !tbaa !269
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !261
  %26 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  store ptr %27, ptr %26, align 8, !tbaa !97
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store <2 x i64> <i64 7, i64 0>, ptr %28, align 8, !tbaa !22
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !99
  %31 = icmp eq i64 %30, 7
  br i1 %31, label %32, label %36

32:                                               ; preds = %0
  call fastcc void @grow(ptr noundef nonnull %26)
  %33 = load i64, ptr %29, align 8, !tbaa !99
  %34 = load ptr, ptr %26, align 8, !tbaa !97
  %35 = load i64, ptr %28, align 8, !tbaa !98
  br label %36

36:                                               ; preds = %0, %32
  %37 = phi i64 [ %35, %32 ], [ 7, %0 ]
  %38 = phi ptr [ %34, %32 ], [ %27, %0 ]
  %39 = phi i64 [ %33, %32 ], [ %30, %0 ]
  %40 = add i64 %39, 1
  store i64 %40, ptr %29, align 8, !tbaa !99
  %41 = getelementptr inbounds nuw i64, ptr %38, i64 %39
  store i64 %8, ptr %41, align 8, !tbaa !20
  %42 = icmp eq i64 %40, %37
  br i1 %42, label %43, label %47

43:                                               ; preds = %36
  call fastcc void @grow(ptr noundef nonnull %26)
  %44 = load i64, ptr %29, align 8, !tbaa !99
  %45 = load ptr, ptr %26, align 8, !tbaa !97
  %46 = load i64, ptr %28, align 8, !tbaa !98
  br label %47

47:                                               ; preds = %43, %36
  %48 = phi i64 [ %46, %43 ], [ %37, %36 ]
  %49 = phi ptr [ %45, %43 ], [ %38, %36 ]
  %50 = phi i64 [ %44, %43 ], [ %40, %36 ]
  %51 = add i64 %50, 1
  store i64 %51, ptr %29, align 8, !tbaa !99
  %52 = getelementptr inbounds nuw i64, ptr %49, i64 %50
  store i64 %12, ptr %52, align 8, !tbaa !20
  %53 = icmp eq i64 %51, %48
  br i1 %53, label %54, label %58

54:                                               ; preds = %47
  call fastcc void @grow(ptr noundef nonnull %26)
  %55 = load i64, ptr %29, align 8, !tbaa !99
  %56 = load ptr, ptr %26, align 8, !tbaa !97
  %57 = load i64, ptr %28, align 8, !tbaa !98
  br label %58

58:                                               ; preds = %54, %47
  %59 = phi i64 [ %57, %54 ], [ %48, %47 ]
  %60 = phi ptr [ %56, %54 ], [ %49, %47 ]
  %61 = phi i64 [ %55, %54 ], [ %51, %47 ]
  %62 = add i64 %61, 1
  store i64 %62, ptr %29, align 8, !tbaa !99
  %63 = getelementptr inbounds nuw i64, ptr %60, i64 %61
  store i64 %15, ptr %63, align 8, !tbaa !20
  %64 = icmp eq i64 %62, %59
  br i1 %64, label %65, label %69

65:                                               ; preds = %58
  call fastcc void @grow(ptr noundef nonnull %26)
  %66 = load i64, ptr %29, align 8, !tbaa !99
  %67 = load ptr, ptr %26, align 8, !tbaa !97
  %68 = load i64, ptr %28, align 8, !tbaa !98
  br label %69

69:                                               ; preds = %65, %58
  %70 = phi i64 [ %68, %65 ], [ %59, %58 ]
  %71 = phi ptr [ %67, %65 ], [ %60, %58 ]
  %72 = phi i64 [ %66, %65 ], [ %62, %58 ]
  %73 = add i64 %72, 1
  store i64 %73, ptr %29, align 8, !tbaa !99
  %74 = getelementptr inbounds nuw i64, ptr %71, i64 %72
  store i64 %18, ptr %74, align 8, !tbaa !20
  %75 = icmp eq i64 %73, %70
  br i1 %75, label %76, label %80

76:                                               ; preds = %69
  call fastcc void @grow(ptr noundef nonnull %26)
  %77 = load i64, ptr %29, align 8, !tbaa !99
  %78 = load ptr, ptr %26, align 8, !tbaa !97
  %79 = load i64, ptr %28, align 8, !tbaa !98
  br label %80

80:                                               ; preds = %76, %69
  %81 = phi i64 [ %79, %76 ], [ %70, %69 ]
  %82 = phi ptr [ %78, %76 ], [ %71, %69 ]
  %83 = phi i64 [ %77, %76 ], [ %73, %69 ]
  %84 = add i64 %83, 1
  store i64 %84, ptr %29, align 8, !tbaa !99
  %85 = getelementptr inbounds nuw i64, ptr %82, i64 %83
  store i64 %21, ptr %85, align 8, !tbaa !20
  %86 = icmp eq i64 %84, %81
  br i1 %86, label %87, label %91

87:                                               ; preds = %80
  call fastcc void @grow(ptr noundef nonnull %26)
  %88 = load i64, ptr %29, align 8, !tbaa !99
  %89 = load ptr, ptr %26, align 8, !tbaa !97
  %90 = load i64, ptr %28, align 8, !tbaa !98
  br label %91

91:                                               ; preds = %87, %80
  %92 = phi i64 [ %90, %87 ], [ %81, %80 ]
  %93 = phi ptr [ %89, %87 ], [ %82, %80 ]
  %94 = phi i64 [ %88, %87 ], [ %84, %80 ]
  %95 = add i64 %94, 1
  store i64 %95, ptr %29, align 8, !tbaa !99
  %96 = getelementptr inbounds nuw i64, ptr %93, i64 %94
  store i64 %23, ptr %96, align 8, !tbaa !20
  %97 = icmp eq i64 %95, %92
  br i1 %97, label %98, label %101

98:                                               ; preds = %91
  call fastcc void @grow(ptr noundef nonnull %26)
  %99 = load i64, ptr %29, align 8, !tbaa !99
  %100 = load ptr, ptr %26, align 8, !tbaa !97
  br label %101

101:                                              ; preds = %98, %91
  %102 = phi ptr [ %100, %98 ], [ %93, %91 ]
  %103 = phi i64 [ %99, %98 ], [ %95, %91 ]
  %104 = sdiv i64 %25, 1000000
  %105 = add i64 %103, 1
  store i64 %105, ptr %29, align 8, !tbaa !99
  %106 = getelementptr inbounds nuw i64, ptr %102, i64 %103
  store i64 %104, ptr %106, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  ret ptr %26
}

declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #41
  ret i64 %1
}

declare i64 @time(ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [4 x i8], align 4
  %5 = alloca %struct.tm, align 8
  %6 = alloca i64, align 8
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.40) #41
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %111, label %9

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %10, label %55 [
    i8 0, label %73
    i8 47, label %108
  ]

11:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %12

12:                                               ; preds = %11, %66
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 47
  br i1 %14, label %108, label %15

15:                                               ; preds = %12
  %16 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.44) #41
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %108

18:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store i32 0, ptr %4, align 4
  %19 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %20 = add i64 %19, 1
  %21 = add i64 %19, 25
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %22, ptr noundef nonnull readonly align 1 dereferenceable(24) @.str.42, i64 noundef 24, i1 noundef false) #41
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %23, ptr noundef nonnull readonly align 1 %0, i64 noundef %20, i1 noundef false) #41
  %24 = tail call ptr @"\01_fopen"(ptr noundef nonnull %22, ptr noundef nonnull @.str.28) #41
  %25 = icmp eq ptr %24, null
  br i1 %25, label %33, label %26

26:                                               ; preds = %18
  %27 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %24)
  %28 = icmp eq i64 %27, 4
  %29 = load i32, ptr %4, align 4
  %30 = icmp eq i32 %29, 1718180436
  %31 = select i1 %28, i1 %30, i1 false
  %32 = tail call i32 @fclose(ptr noundef nonnull %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br i1 %31, label %73, label %34, !llvm.loop !270

33:                                               ; preds = %18
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %34

34:                                               ; preds = %33, %26
  %35 = load i8, ptr %0, align 1, !tbaa !19
  %36 = icmp eq i8 %35, 47
  br i1 %36, label %108, label %37

37:                                               ; preds = %34
  %38 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.44) #41
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %108

40:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store i32 0, ptr %4, align 4
  %41 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %42 = add i64 %41, 1
  %43 = add i64 %41, 15
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %44, ptr noundef nonnull readonly align 1 dereferenceable(14) @.str.43, i64 noundef 14, i1 noundef false) #41
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %45, ptr noundef nonnull readonly align 1 %0, i64 noundef %42, i1 noundef false) #41
  %46 = tail call ptr @"\01_fopen"(ptr noundef nonnull %44, ptr noundef nonnull @.str.28) #41
  %47 = icmp eq ptr %46, null
  br i1 %47, label %107, label %48

48:                                               ; preds = %40
  %49 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %46)
  %50 = icmp eq i64 %49, 4
  %51 = load i32, ptr %4, align 4
  %52 = icmp eq i32 %51, 1718180436
  %53 = select i1 %50, i1 %52, i1 false
  %54 = tail call i32 @fclose(ptr noundef nonnull %46)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br i1 %53, label %73, label %108

55:                                               ; preds = %9
  %56 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.44) #41
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %108

58:                                               ; preds = %55
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store i32 0, ptr %4, align 4
  %59 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %60 = add i64 %59, 1
  %61 = add i64 %59, 21
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(20) %62, ptr noundef nonnull readonly align 1 dereferenceable(20) @.str.41, i64 noundef 20, i1 noundef false) #41
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %63, ptr noundef nonnull readonly align 1 %0, i64 noundef %60, i1 noundef false) #41
  %64 = tail call ptr @"\01_fopen"(ptr noundef nonnull %62, ptr noundef nonnull @.str.28) #41
  %65 = icmp eq ptr %64, null
  br i1 %65, label %11, label %66

66:                                               ; preds = %58
  %67 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %64)
  %68 = icmp eq i64 %67, 4
  %69 = load i32, ptr %4, align 4
  %70 = icmp eq i32 %69, 1718180436
  %71 = select i1 %68, i1 %70, i1 false
  %72 = tail call i32 @fclose(ptr noundef nonnull %64)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br i1 %71, label %73, label %12, !llvm.loop !270

73:                                               ; preds = %66, %26, %9, %48
  %74 = tail call ptr @getenv(ptr noundef nonnull @.str.46)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  store i64 %1, ptr %6, align 8, !tbaa !22
  %75 = icmp eq ptr %74, null
  br i1 %75, label %81, label %76

76:                                               ; preds = %73
  %77 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %74) #41
  %78 = add i64 %77, 1
  %79 = tail call fastcc ptr @rt_alloc(i64 noundef %78, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %79, ptr noundef nonnull readonly align 1 %74, i64 noundef %77, i1 noundef false) #41
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %77
  store i8 0, ptr %80, align 1, !tbaa !19
  br label %81

81:                                               ; preds = %76, %73
  %82 = phi ptr [ %79, %76 ], [ null, %73 ]
  %83 = load i8, ptr %0, align 1, !tbaa !19
  %84 = icmp eq i8 %83, 0
  br i1 %84, label %92, label %85

85:                                               ; preds = %81
  %86 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %87 = add i64 %86, 1
  %88 = add i64 %86, 2
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef %88, i1 noundef zeroext false)
  store i8 58, ptr %89, align 1
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %90, ptr noundef nonnull readonly align 1 %0, i64 noundef %87, i1 noundef false) #41
  %91 = tail call i32 @"\01_setenv"(ptr noundef nonnull @.str.46, ptr noundef nonnull %89, i32 noundef 1) #41
  br label %92

92:                                               ; preds = %85, %81
  tail call void @tzset() #41
  %93 = call ptr @localtime_r(ptr noundef nonnull %6, ptr noundef nonnull %5) #41
  %94 = icmp eq ptr %93, null
  %95 = load i8, ptr %0, align 1, !tbaa !19
  %96 = icmp eq i8 %95, 0
  br i1 %96, label %104, label %97

97:                                               ; preds = %92
  %98 = icmp eq ptr %82, null
  br i1 %98, label %101, label %99

99:                                               ; preds = %97
  %100 = call i32 @"\01_setenv"(ptr noundef nonnull @.str.46, ptr noundef nonnull %82, i32 noundef 1) #41
  br label %103

101:                                              ; preds = %97
  %102 = call i32 @"\01_unsetenv"(ptr noundef nonnull @.str.46) #41
  br label %103

103:                                              ; preds = %101, %99
  call void @tzset() #41
  br label %104

104:                                              ; preds = %103, %92
  %105 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %106 = load i64, ptr %105, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  br i1 %94, label %108, label %111

107:                                              ; preds = %40
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %108

108:                                              ; preds = %107, %55, %12, %15, %34, %37, %9, %104, %48
  %109 = call ptr @rt_join(ptr noundef nonnull @.str.48, ptr noundef nonnull %0)
  %110 = call ptr @rt_join(ptr noundef %109, ptr noundef nonnull @.str.49)
  call void @rt_fail(ptr noundef %110, i32 noundef %2) #54
  unreachable

111:                                              ; preds = %104, %3
  %112 = phi i64 [ 0, %3 ], [ %106, %104 ]
  ret i64 %112
}

declare ptr @"\01_fopen"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #36

declare i32 @"\01_setenv"(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

declare void @tzset() local_unnamed_addr #10

declare i32 @"\01_unsetenv"(ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal noundef double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.50, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.sqrt.f64(double %0)
  ret double %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #12

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.51, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0)
  ret double %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #37 {
  %3 = tail call double @llvm.pow.f64(double %0, double %1)
  ret double %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.pow.f64(double, double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_exp(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @llvm.exp.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.exp.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_sin(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @llvm.sin.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sin.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_cos(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @llvm.cos.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.cos.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @llvm.tan.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.tan.f64(double) #38

; Function Attrs: nounwind uwtable
define internal double @rt_round_to(double noundef %0, i64 noundef %1) local_unnamed_addr #6 {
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
  %17 = tail call double @llvm.exp10.f64(double %16)
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.52, i32 noundef %22, double noundef %0)
  %24 = call double @"\01_strtod"(ptr noundef nonnull %3, ptr noundef null) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %25

25:                                               ; preds = %2, %21, %14, %10
  %26 = phi double [ %24, %21 ], [ %11, %10 ], [ %20, %14 ], [ %0, %2 ]
  ret double %26
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #12

; Function Attrs: nounwind uwtable
define internal i64 @rt_round(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.round.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.87)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #54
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.87)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #54
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.floor.f64(double) #12

; Function Attrs: nounwind uwtable
define internal i64 @rt_ceil(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.ceil.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.87)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #54
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #12

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_environment(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @getenv(ptr noundef %0)
  %3 = icmp eq ptr %2, null
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #41
  %6 = add i64 %5, 1
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull readonly align 1 %2, i64 noundef %5, i1 noundef false) #41
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %5
  store i8 0, ptr %8, align 1, !tbaa !19
  br label %9

9:                                                ; preds = %1, %4
  %10 = phi ptr [ %7, %4 ], [ @.str.10, %1 ]
  ret ptr %10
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
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.53, ptr noundef %8)
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #54
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !260
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !261
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @"\01_nanosleep"(ptr noundef nonnull %3, ptr noundef nonnull %3) #41
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = call ptr @__error() #41
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !271

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret void
}

declare i32 @"\01_nanosleep"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #41
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !272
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %16, ptr noundef align 1 %12, i64 noundef %15, i1 noundef false) #41
  %17 = load i64, ptr %4, align 8, !tbaa !274
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !274
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !274
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !275

26:                                               ; preds = %23, %1
  call fastcc void @sha_end(ptr noundef %2, ptr noundef %3)
  %27 = call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %57, %28 ]
  %30 = or disjoint i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 %30
  %33 = load i8, ptr %31, align 1, !tbaa !19
  %34 = load i8, ptr %32, align 1, !tbaa !19
  %35 = lshr i8 %33, 4
  %36 = lshr i8 %34, 4
  %37 = zext nneg i8 %35 to i64
  %38 = zext nneg i8 %36 to i64
  %39 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %37
  %40 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %38
  %41 = load i8, ptr %39, align 1, !tbaa !19
  %42 = load i8, ptr %40, align 1, !tbaa !19
  %43 = shl nuw nsw i64 %29, 1
  %44 = shl nuw nsw i64 %30, 1
  %45 = getelementptr inbounds nuw i8, ptr %27, i64 %43
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 %44
  store i8 %41, ptr %45, align 1, !tbaa !19
  store i8 %42, ptr %46, align 1, !tbaa !19
  %47 = and i8 %33, 15
  %48 = and i8 %34, 15
  %49 = zext nneg i8 %47 to i64
  %50 = zext nneg i8 %48 to i64
  %51 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %49
  %52 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %50
  %53 = load i8, ptr %51, align 1, !tbaa !19
  %54 = load i8, ptr %52, align 1, !tbaa !19
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 1
  %56 = getelementptr inbounds nuw i8, ptr %46, i64 1
  store i8 %53, ptr %55, align 1, !tbaa !19
  store i8 %54, ptr %56, align 1, !tbaa !19
  %57 = add nuw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !276

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #39 {
  %3 = alloca [72 x i8], align 1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !272
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(71) %7, i8 0, i64 71, i1 false)
  store i8 -128, ptr %3, align 1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %9 = load i64, ptr %8, align 8, !tbaa !274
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
  store i64 %37, ptr %4, align 8, !tbaa !272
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %48, ptr noundef align 1 %44, i64 noundef %47, i1 noundef false) #41
  %49 = load i64, ptr %8, align 8, !tbaa !274
  %50 = add i64 %49, %47
  store i64 %50, ptr %8, align 8, !tbaa !274
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 %47
  %52 = sub i64 %45, %47
  %53 = icmp eq i64 %50, 64
  br i1 %53, label %54, label %55

54:                                               ; preds = %42
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %41)
  store i64 0, ptr %8, align 8, !tbaa !274
  br label %55

55:                                               ; preds = %54, %42
  %56 = phi i64 [ 0, %54 ], [ %50, %42 ]
  %57 = icmp eq i64 %52, 0
  br i1 %57, label %39, label %42, !llvm.loop !275

58:                                               ; preds = %59
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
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
  br i1 %73, label %58, label %59, !llvm.loop !277
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !272
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !272
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !274
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %22, ptr noundef align 1 %18, i64 noundef %21, i1 noundef false) #41
  %23 = load i64, ptr %13, align 8, !tbaa !274
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !274
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !274
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !275

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !272
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !272
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !274
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %45, ptr noundef align 1 %41, i64 noundef %44, i1 noundef false) #41
  %46 = load i64, ptr %36, align 8, !tbaa !274
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !274
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !274
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !275

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  %56 = call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %86, %57 ]
  %59 = or disjoint i64 %58, 1
  %60 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %61 = getelementptr inbounds nuw i8, ptr %5, i64 %59
  %62 = load i8, ptr %60, align 1, !tbaa !19
  %63 = load i8, ptr %61, align 1, !tbaa !19
  %64 = lshr i8 %62, 4
  %65 = lshr i8 %63, 4
  %66 = zext nneg i8 %64 to i64
  %67 = zext nneg i8 %65 to i64
  %68 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %66
  %69 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %67
  %70 = load i8, ptr %68, align 1, !tbaa !19
  %71 = load i8, ptr %69, align 1, !tbaa !19
  %72 = shl nuw nsw i64 %58, 1
  %73 = shl nuw nsw i64 %59, 1
  %74 = getelementptr inbounds nuw i8, ptr %56, i64 %72
  %75 = getelementptr inbounds nuw i8, ptr %56, i64 %73
  store i8 %70, ptr %74, align 1, !tbaa !19
  store i8 %71, ptr %75, align 1, !tbaa !19
  %76 = and i8 %62, 15
  %77 = and i8 %63, 15
  %78 = zext nneg i8 %76 to i64
  %79 = zext nneg i8 %77 to i64
  %80 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %78
  %81 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %79
  %82 = load i8, ptr %80, align 1, !tbaa !19
  %83 = load i8, ptr %81, align 1, !tbaa !19
  %84 = getelementptr inbounds nuw i8, ptr %74, i64 1
  %85 = getelementptr inbounds nuw i8, ptr %75, i64 1
  store i8 %82, ptr %84, align 1, !tbaa !19
  store i8 %83, ptr %85, align 1, !tbaa !19
  %86 = add nuw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !278

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %3 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.89, ptr noundef nonnull @.str.28) #41
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.90, i32 noundef %0) #54
  unreachable

10:                                               ; preds = %5
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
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
  %34 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 1
  store i8 %35, ptr %13, align 1, !tbaa !19
  %37 = lshr i32 %31, 12
  %38 = and i32 %37, 63
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 2
  store i8 %41, ptr %36, align 1, !tbaa !19
  %43 = lshr i32 %31, 6
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 %47, ptr %42, align 1, !tbaa !19
  br i1 %24, label %49, label %56

49:                                               ; preds = %30
  %50 = and i32 %31, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.91, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %13, i64 4
  store i8 %53, ptr %48, align 1, !tbaa !19
  %55 = add nuw nsw i64 %14, 3
  br label %12

56:                                               ; preds = %30
  store i8 0, ptr %48, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 4
  %4 = alloca [32 x i8], align 1
  %5 = alloca [23 x i8], align 1
  %6 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %7 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.89, ptr noundef nonnull @.str.28) #41
  %8 = icmp eq ptr %7, null
  br i1 %8, label %144, label %9

9:                                                ; preds = %2
  %10 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 22, ptr noundef nonnull %7)
  %11 = icmp eq i64 %10, 22
  %12 = tail call i32 @fclose(ptr noundef nonnull %7)
  br i1 %11, label %13, label %144

13:                                               ; preds = %9
  %14 = load <4 x i8>, ptr %3, align 4, !tbaa !19
  %15 = urem <4 x i8> %14, splat (i8 62)
  %16 = extractelement <4 x i8> %15, i64 0
  %17 = zext nneg i8 %16 to i64
  %18 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %17
  %19 = extractelement <4 x i8> %15, i64 1
  %20 = zext nneg i8 %19 to i64
  %21 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %20
  %22 = extractelement <4 x i8> %15, i64 2
  %23 = zext nneg i8 %22 to i64
  %24 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %23
  %25 = extractelement <4 x i8> %15, i64 3
  %26 = zext nneg i8 %25 to i64
  %27 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %26
  %28 = load i8, ptr %18, align 1, !tbaa !19
  %29 = load i8, ptr %21, align 1, !tbaa !19
  %30 = load i8, ptr %24, align 1, !tbaa !19
  %31 = load i8, ptr %27, align 1, !tbaa !19
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 2
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 3
  store i8 %28, ptr %5, align 1, !tbaa !19
  store i8 %29, ptr %32, align 1, !tbaa !19
  store i8 %30, ptr %33, align 1, !tbaa !19
  store i8 %31, ptr %34, align 1, !tbaa !19
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %36 = load <4 x i8>, ptr %35, align 4, !tbaa !19
  %37 = urem <4 x i8> %36, splat (i8 62)
  %38 = extractelement <4 x i8> %37, i64 0
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %39
  %41 = extractelement <4 x i8> %37, i64 1
  %42 = zext nneg i8 %41 to i64
  %43 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %42
  %44 = extractelement <4 x i8> %37, i64 2
  %45 = zext nneg i8 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %45
  %47 = extractelement <4 x i8> %37, i64 3
  %48 = zext nneg i8 %47 to i64
  %49 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %48
  %50 = load i8, ptr %40, align 1, !tbaa !19
  %51 = load i8, ptr %43, align 1, !tbaa !19
  %52 = load i8, ptr %46, align 1, !tbaa !19
  %53 = load i8, ptr %49, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %55 = getelementptr inbounds nuw i8, ptr %5, i64 5
  %56 = getelementptr inbounds nuw i8, ptr %5, i64 6
  %57 = getelementptr inbounds nuw i8, ptr %5, i64 7
  store i8 %50, ptr %54, align 1, !tbaa !19
  store i8 %51, ptr %55, align 1, !tbaa !19
  store i8 %52, ptr %56, align 1, !tbaa !19
  store i8 %53, ptr %57, align 1, !tbaa !19
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %59 = load <4 x i8>, ptr %58, align 4, !tbaa !19
  %60 = urem <4 x i8> %59, splat (i8 62)
  %61 = extractelement <4 x i8> %60, i64 0
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %62
  %64 = extractelement <4 x i8> %60, i64 1
  %65 = zext nneg i8 %64 to i64
  %66 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %65
  %67 = extractelement <4 x i8> %60, i64 2
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %68
  %70 = extractelement <4 x i8> %60, i64 3
  %71 = zext nneg i8 %70 to i64
  %72 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %71
  %73 = load i8, ptr %63, align 1, !tbaa !19
  %74 = load i8, ptr %66, align 1, !tbaa !19
  %75 = load i8, ptr %69, align 1, !tbaa !19
  %76 = load i8, ptr %72, align 1, !tbaa !19
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 9
  %79 = getelementptr inbounds nuw i8, ptr %5, i64 10
  %80 = getelementptr inbounds nuw i8, ptr %5, i64 11
  store i8 %73, ptr %77, align 1, !tbaa !19
  store i8 %74, ptr %78, align 1, !tbaa !19
  store i8 %75, ptr %79, align 1, !tbaa !19
  store i8 %76, ptr %80, align 1, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %82 = load <4 x i8>, ptr %81, align 4, !tbaa !19
  %83 = urem <4 x i8> %82, splat (i8 62)
  %84 = extractelement <4 x i8> %83, i64 0
  %85 = zext nneg i8 %84 to i64
  %86 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %85
  %87 = extractelement <4 x i8> %83, i64 1
  %88 = zext nneg i8 %87 to i64
  %89 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %88
  %90 = extractelement <4 x i8> %83, i64 2
  %91 = zext nneg i8 %90 to i64
  %92 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %91
  %93 = extractelement <4 x i8> %83, i64 3
  %94 = zext nneg i8 %93 to i64
  %95 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %94
  %96 = load i8, ptr %86, align 1, !tbaa !19
  %97 = load i8, ptr %89, align 1, !tbaa !19
  %98 = load i8, ptr %92, align 1, !tbaa !19
  %99 = load i8, ptr %95, align 1, !tbaa !19
  %100 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 13
  %102 = getelementptr inbounds nuw i8, ptr %5, i64 14
  %103 = getelementptr inbounds nuw i8, ptr %5, i64 15
  store i8 %96, ptr %100, align 1, !tbaa !19
  store i8 %97, ptr %101, align 1, !tbaa !19
  store i8 %98, ptr %102, align 1, !tbaa !19
  store i8 %99, ptr %103, align 1, !tbaa !19
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %105 = load <4 x i8>, ptr %104, align 4, !tbaa !19
  %106 = urem <4 x i8> %105, splat (i8 62)
  %107 = extractelement <4 x i8> %106, i64 0
  %108 = zext nneg i8 %107 to i64
  %109 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %108
  %110 = extractelement <4 x i8> %106, i64 1
  %111 = zext nneg i8 %110 to i64
  %112 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %111
  %113 = extractelement <4 x i8> %106, i64 2
  %114 = zext nneg i8 %113 to i64
  %115 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %114
  %116 = extractelement <4 x i8> %106, i64 3
  %117 = zext nneg i8 %116 to i64
  %118 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %117
  %119 = load i8, ptr %109, align 1, !tbaa !19
  %120 = load i8, ptr %112, align 1, !tbaa !19
  %121 = load i8, ptr %115, align 1, !tbaa !19
  %122 = load i8, ptr %118, align 1, !tbaa !19
  %123 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %124 = getelementptr inbounds nuw i8, ptr %5, i64 17
  %125 = getelementptr inbounds nuw i8, ptr %5, i64 18
  %126 = getelementptr inbounds nuw i8, ptr %5, i64 19
  store i8 %119, ptr %123, align 1, !tbaa !19
  store i8 %120, ptr %124, align 1, !tbaa !19
  store i8 %121, ptr %125, align 1, !tbaa !19
  store i8 %122, ptr %126, align 1, !tbaa !19
  %127 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %128 = load i8, ptr %127, align 4, !tbaa !19
  %129 = urem i8 %128, 62
  %130 = zext nneg i8 %129 to i64
  %131 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %130
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = getelementptr inbounds nuw i8, ptr %5, i64 20
  store i8 %132, ptr %133, align 1, !tbaa !19
  %134 = getelementptr inbounds nuw i8, ptr %3, i64 21
  %135 = load i8, ptr %134, align 1, !tbaa !19
  %136 = urem i8 %135, 62
  %137 = zext nneg i8 %136 to i64
  %138 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %137
  %139 = load i8, ptr %138, align 1, !tbaa !19
  %140 = getelementptr inbounds nuw i8, ptr %5, i64 21
  store i8 %139, ptr %140, align 1, !tbaa !19
  %141 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %141, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  %142 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.55, i32 noundef 600000, ptr noundef nonnull %5)
  %143 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %145

144:                                              ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.90, i32 noundef %1) #54
  unreachable

145:                                              ; preds = %182, %13
  %146 = phi ptr [ %143, %13 ], [ %187, %182 ]
  %147 = phi i64 [ 0, %13 ], [ %188, %182 ]
  %148 = getelementptr inbounds nuw i8, ptr %4, i64 %147
  %149 = load i8, ptr %148, align 1, !tbaa !19
  %150 = zext i8 %149 to i32
  %151 = shl nuw nsw i32 %150, 16
  %152 = getelementptr inbounds nuw i8, ptr %148, i64 1
  %153 = load i8, ptr %152, align 1, !tbaa !19
  %154 = zext i8 %153 to i32
  %155 = shl nuw nsw i32 %154, 8
  %156 = or disjoint i32 %155, %151
  %157 = icmp samesign ult i64 %147, 30
  br i1 %157, label %158, label %163

158:                                              ; preds = %145
  %159 = getelementptr inbounds nuw i8, ptr %148, i64 2
  %160 = load i8, ptr %159, align 1, !tbaa !19
  %161 = zext i8 %160 to i32
  %162 = or disjoint i32 %156, %161
  br label %163

163:                                              ; preds = %158, %145
  %164 = phi i32 [ %162, %158 ], [ %156, %145 ]
  %165 = lshr i32 %164, 18
  %166 = zext nneg i32 %165 to i64
  %167 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %166
  %168 = load i8, ptr %167, align 1, !tbaa !19
  %169 = getelementptr inbounds nuw i8, ptr %146, i64 1
  store i8 %168, ptr %146, align 1, !tbaa !19
  %170 = lshr i32 %164, 12
  %171 = and i32 %170, 63
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %172
  %174 = load i8, ptr %173, align 1, !tbaa !19
  %175 = getelementptr inbounds nuw i8, ptr %146, i64 2
  store i8 %174, ptr %169, align 1, !tbaa !19
  %176 = lshr i32 %164, 6
  %177 = and i32 %176, 63
  %178 = zext nneg i32 %177 to i64
  %179 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %178
  %180 = load i8, ptr %179, align 1, !tbaa !19
  %181 = getelementptr inbounds nuw i8, ptr %146, i64 3
  store i8 %180, ptr %175, align 1, !tbaa !19
  br i1 %157, label %182, label %189

182:                                              ; preds = %163
  %183 = and i32 %164, 63
  %184 = zext nneg i32 %183 to i64
  %185 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %184
  %186 = load i8, ptr %185, align 1, !tbaa !19
  %187 = getelementptr inbounds nuw i8, ptr %146, i64 4
  store i8 %186, ptr %181, align 1, !tbaa !19
  %188 = add nuw nsw i64 %147, 3
  br label %145

189:                                              ; preds = %163
  store i8 61, ptr %181, align 1, !tbaa !19
  %190 = getelementptr inbounds nuw i8, ptr %146, i64 4
  store i8 0, ptr %190, align 1, !tbaa !19
  %191 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #41
  %192 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %143) #41
  %193 = add i64 %192, 1
  %194 = add i64 %193, %191
  %195 = call fastcc ptr @rt_alloc(i64 noundef %194, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %195, ptr noundef nonnull readonly align 1 %6, i64 noundef %191, i1 noundef false) #41
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 %191
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %196, ptr noundef nonnull readonly align 1 %143, i64 noundef %193, i1 noundef false) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %195
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull %3) unnamed_addr #39 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 4
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 4
  %11 = alloca [8 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !279
  %13 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !272
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !272
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !274
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !274
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %30, ptr noundef align 1 %26, i64 noundef %29, i1 noundef false) #41
  %31 = load i64, ptr %18, align 8, !tbaa !274
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !274
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !274
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !275

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !272
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !272
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.93, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %54, ptr noundef align 1 %50, i64 noundef %53, i1 noundef false) #41
  %55 = load i64, ptr %46, align 8, !tbaa !274
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !274
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !274
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !275

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #41
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !279
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !272
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !272
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !274
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %77, ptr noundef align 1 %73, i64 noundef %76, i1 noundef false) #41
  %78 = load i64, ptr %68, align 8, !tbaa !274
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !274
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !274
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !275

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 noundef 32, i1 noundef false) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #41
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
  %95 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %96 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %98 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %99 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %100 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %101 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %102 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %103 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %104 = getelementptr inbounds nuw i8, ptr %11, i64 28
  %105 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %106 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %107 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %108 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %109 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %111 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %112 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %113 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %114 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %115 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %116 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %117 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %118 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %119 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %8, i64 20
  %121 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %123 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %124 = getelementptr inbounds nuw i8, ptr %11, i64 28
  %125 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %126 = getelementptr inbounds nuw i8, ptr %8, i64 28
  %127 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %128 = getelementptr inbounds nuw i8, ptr %3, i64 28
  br label %130

129:                                              ; preds = %130, %87
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret void

130:                                              ; preds = %93, %130
  %131 = phi i64 [ %228, %130 ], [ 1, %93 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %10, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %5, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %132 = load i32, ptr %11, align 4, !tbaa !6
  %133 = insertelement <4 x i32> poison, i32 %132, i64 0
  %134 = shufflevector <4 x i32> %133, <4 x i32> poison, <4 x i32> zeroinitializer
  %135 = load i32, ptr %95, align 4, !tbaa !6
  %136 = insertelement <4 x i32> poison, i32 %135, i64 0
  %137 = shufflevector <4 x i32> %136, <4 x i32> poison, <4 x i32> zeroinitializer
  %138 = load i32, ptr %96, align 4, !tbaa !6
  %139 = insertelement <4 x i32> poison, i32 %138, i64 0
  %140 = shufflevector <4 x i32> %139, <4 x i32> poison, <4 x i32> zeroinitializer
  %141 = load i32, ptr %97, align 4, !tbaa !6
  %142 = insertelement <4 x i32> poison, i32 %141, i64 0
  %143 = shufflevector <4 x i32> %142, <4 x i32> poison, <4 x i32> zeroinitializer
  %144 = lshr <4 x i32> %134, <i32 24, i32 16, i32 8, i32 0>
  %145 = lshr <4 x i32> %137, <i32 24, i32 16, i32 8, i32 0>
  %146 = lshr <4 x i32> %140, <i32 24, i32 16, i32 8, i32 0>
  %147 = lshr <4 x i32> %143, <i32 24, i32 16, i32 8, i32 0>
  %148 = trunc <4 x i32> %144 to <4 x i8>
  %149 = trunc <4 x i32> %145 to <4 x i8>
  %150 = trunc <4 x i32> %146 to <4 x i8>
  %151 = trunc <4 x i32> %147 to <4 x i8>
  store <4 x i8> %148, ptr %10, align 4, !tbaa !19
  store <4 x i8> %149, ptr %98, align 4, !tbaa !19
  store <4 x i8> %150, ptr %99, align 4, !tbaa !19
  store <4 x i8> %151, ptr %100, align 4, !tbaa !19
  %152 = load i32, ptr %101, align 4, !tbaa !6
  %153 = insertelement <4 x i32> poison, i32 %152, i64 0
  %154 = shufflevector <4 x i32> %153, <4 x i32> poison, <4 x i32> zeroinitializer
  %155 = load i32, ptr %102, align 4, !tbaa !6
  %156 = insertelement <4 x i32> poison, i32 %155, i64 0
  %157 = shufflevector <4 x i32> %156, <4 x i32> poison, <4 x i32> zeroinitializer
  %158 = load i32, ptr %103, align 4, !tbaa !6
  %159 = insertelement <4 x i32> poison, i32 %158, i64 0
  %160 = shufflevector <4 x i32> %159, <4 x i32> poison, <4 x i32> zeroinitializer
  %161 = load i32, ptr %104, align 4, !tbaa !6
  %162 = insertelement <4 x i32> poison, i32 %161, i64 0
  %163 = shufflevector <4 x i32> %162, <4 x i32> poison, <4 x i32> zeroinitializer
  %164 = lshr <4 x i32> %154, <i32 24, i32 16, i32 8, i32 0>
  %165 = lshr <4 x i32> %157, <i32 24, i32 16, i32 8, i32 0>
  %166 = lshr <4 x i32> %160, <i32 24, i32 16, i32 8, i32 0>
  %167 = lshr <4 x i32> %163, <i32 24, i32 16, i32 8, i32 0>
  %168 = trunc <4 x i32> %164 to <4 x i8>
  %169 = trunc <4 x i32> %165 to <4 x i8>
  %170 = trunc <4 x i32> %166 to <4 x i8>
  %171 = trunc <4 x i32> %167 to <4 x i8>
  store <4 x i8> %168, ptr %105, align 4, !tbaa !19
  store <4 x i8> %169, ptr %106, align 4, !tbaa !19
  store <4 x i8> %170, ptr %107, align 4, !tbaa !19
  store <4 x i8> %171, ptr %108, align 4, !tbaa !19
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %6, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %172 = load i32, ptr %11, align 4, !tbaa !6
  %173 = insertelement <4 x i32> poison, i32 %172, i64 0
  %174 = shufflevector <4 x i32> %173, <4 x i32> poison, <4 x i32> zeroinitializer
  %175 = load i32, ptr %94, align 4, !tbaa !6
  %176 = insertelement <4 x i32> poison, i32 %175, i64 0
  %177 = shufflevector <4 x i32> %176, <4 x i32> poison, <4 x i32> zeroinitializer
  %178 = lshr <4 x i32> %174, <i32 24, i32 16, i32 8, i32 0>
  %179 = lshr <4 x i32> %177, <i32 24, i32 16, i32 8, i32 0>
  %180 = trunc <4 x i32> %178 to <4 x i8>
  %181 = trunc <4 x i32> %179 to <4 x i8>
  store <4 x i8> %180, ptr %8, align 4, !tbaa !19
  store <4 x i8> %181, ptr %109, align 4, !tbaa !19
  %182 = load <4 x i8>, ptr %3, align 1, !tbaa !19
  %183 = load <4 x i8>, ptr %110, align 1, !tbaa !19
  %184 = xor <4 x i8> %182, %180
  %185 = xor <4 x i8> %183, %181
  store <4 x i8> %184, ptr %3, align 1, !tbaa !19
  store <4 x i8> %185, ptr %110, align 1, !tbaa !19
  %186 = load i32, ptr %111, align 4, !tbaa !6
  %187 = insertelement <4 x i32> poison, i32 %186, i64 0
  %188 = shufflevector <4 x i32> %187, <4 x i32> poison, <4 x i32> zeroinitializer
  %189 = load i32, ptr %112, align 4, !tbaa !6
  %190 = insertelement <4 x i32> poison, i32 %189, i64 0
  %191 = shufflevector <4 x i32> %190, <4 x i32> poison, <4 x i32> zeroinitializer
  %192 = lshr <4 x i32> %188, <i32 24, i32 16, i32 8, i32 0>
  %193 = lshr <4 x i32> %191, <i32 24, i32 16, i32 8, i32 0>
  %194 = trunc <4 x i32> %192 to <4 x i8>
  %195 = trunc <4 x i32> %193 to <4 x i8>
  store <4 x i8> %194, ptr %113, align 4, !tbaa !19
  store <4 x i8> %195, ptr %114, align 4, !tbaa !19
  %196 = load <4 x i8>, ptr %115, align 1, !tbaa !19
  %197 = load <4 x i8>, ptr %116, align 1, !tbaa !19
  %198 = xor <4 x i8> %196, %194
  %199 = xor <4 x i8> %197, %195
  store <4 x i8> %198, ptr %115, align 1, !tbaa !19
  store <4 x i8> %199, ptr %116, align 1, !tbaa !19
  %200 = load i32, ptr %117, align 4, !tbaa !6
  %201 = insertelement <4 x i32> poison, i32 %200, i64 0
  %202 = shufflevector <4 x i32> %201, <4 x i32> poison, <4 x i32> zeroinitializer
  %203 = load i32, ptr %118, align 4, !tbaa !6
  %204 = insertelement <4 x i32> poison, i32 %203, i64 0
  %205 = shufflevector <4 x i32> %204, <4 x i32> poison, <4 x i32> zeroinitializer
  %206 = lshr <4 x i32> %202, <i32 24, i32 16, i32 8, i32 0>
  %207 = lshr <4 x i32> %205, <i32 24, i32 16, i32 8, i32 0>
  %208 = trunc <4 x i32> %206 to <4 x i8>
  %209 = trunc <4 x i32> %207 to <4 x i8>
  store <4 x i8> %208, ptr %119, align 4, !tbaa !19
  store <4 x i8> %209, ptr %120, align 4, !tbaa !19
  %210 = load <4 x i8>, ptr %121, align 1, !tbaa !19
  %211 = load <4 x i8>, ptr %122, align 1, !tbaa !19
  %212 = xor <4 x i8> %210, %208
  %213 = xor <4 x i8> %211, %209
  store <4 x i8> %212, ptr %121, align 1, !tbaa !19
  store <4 x i8> %213, ptr %122, align 1, !tbaa !19
  %214 = load i32, ptr %123, align 4, !tbaa !6
  %215 = insertelement <4 x i32> poison, i32 %214, i64 0
  %216 = shufflevector <4 x i32> %215, <4 x i32> poison, <4 x i32> zeroinitializer
  %217 = load i32, ptr %124, align 4, !tbaa !6
  %218 = insertelement <4 x i32> poison, i32 %217, i64 0
  %219 = shufflevector <4 x i32> %218, <4 x i32> poison, <4 x i32> zeroinitializer
  %220 = lshr <4 x i32> %216, <i32 24, i32 16, i32 8, i32 0>
  %221 = lshr <4 x i32> %219, <i32 24, i32 16, i32 8, i32 0>
  %222 = trunc <4 x i32> %220 to <4 x i8>
  %223 = trunc <4 x i32> %221 to <4 x i8>
  store <4 x i8> %222, ptr %125, align 4, !tbaa !19
  store <4 x i8> %223, ptr %126, align 4, !tbaa !19
  %224 = load <4 x i8>, ptr %127, align 1, !tbaa !19
  %225 = load <4 x i8>, ptr %128, align 1, !tbaa !19
  %226 = xor <4 x i8> %224, %222
  %227 = xor <4 x i8> %225, %223
  store <4 x i8> %226, ptr %127, align 1, !tbaa !19
  store <4 x i8> %227, ptr %128, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #41
  %228 = add nuw nsw i64 %131, 1
  %229 = icmp eq i64 %228, %2
  br i1 %229, label %129, label %130, !llvm.loop !280
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 1
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.56, i64 noundef 14) #41
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %9 = call i64 @strtoll(ptr noundef nonnull %8, ptr noundef nonnull %3, i32 noundef 10)
  %10 = load ptr, ptr %3, align 8, !tbaa !15
  %11 = icmp eq ptr %10, %8
  br i1 %11, label %100, label %12

12:                                               ; preds = %7
  %13 = load i8, ptr %10, align 1, !tbaa !19
  %14 = icmp ne i8 %13, 36
  %15 = add i64 %9, -100000001
  %16 = icmp ult i64 %15, -100000000
  %17 = select i1 %14, i1 true, i1 %16
  br i1 %17, label %100, label %18

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #41
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %23 = ptrtoint ptr %20 to i64
  %24 = ptrtoint ptr %19 to i64
  %25 = sub i64 %23, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %27, ptr noundef nonnull readonly align 1 %19, i64 noundef %25, i1 noundef false) #41
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  store i8 0, ptr %28, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %27, i64 noundef %9, ptr noundef %4)
  %29 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %30

30:                                               ; preds = %67, %22
  %31 = phi ptr [ %29, %22 ], [ %72, %67 ]
  %32 = phi i64 [ 0, %22 ], [ %73, %67 ]
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 %32
  %34 = load i8, ptr %33, align 1, !tbaa !19
  %35 = zext i8 %34 to i32
  %36 = shl nuw nsw i32 %35, 16
  %37 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %38 = load i8, ptr %37, align 1, !tbaa !19
  %39 = zext i8 %38 to i32
  %40 = shl nuw nsw i32 %39, 8
  %41 = or disjoint i32 %40, %36
  %42 = icmp samesign ult i64 %32, 30
  br i1 %42, label %43, label %48

43:                                               ; preds = %30
  %44 = getelementptr inbounds nuw i8, ptr %33, i64 2
  %45 = load i8, ptr %44, align 1, !tbaa !19
  %46 = zext i8 %45 to i32
  %47 = or disjoint i32 %41, %46
  br label %48

48:                                               ; preds = %43, %30
  %49 = phi i32 [ %47, %43 ], [ %41, %30 ]
  %50 = lshr i32 %49, 18
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %31, i64 1
  store i8 %53, ptr %31, align 1, !tbaa !19
  %55 = lshr i32 %49, 12
  %56 = and i32 %55, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %31, i64 2
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = lshr i32 %49, 6
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 3
  store i8 %65, ptr %60, align 1, !tbaa !19
  br i1 %42, label %67, label %74

67:                                               ; preds = %48
  %68 = and i32 %49, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = getelementptr inbounds nuw i8, ptr %31, i64 4
  store i8 %71, ptr %66, align 1, !tbaa !19
  %73 = add nuw nsw i64 %32, 3
  br label %30

74:                                               ; preds = %48
  store i8 61, ptr %66, align 1, !tbaa !19
  %75 = getelementptr inbounds nuw i8, ptr %31, i64 4
  store i8 0, ptr %75, align 1, !tbaa !19
  %76 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %77 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #41
  %78 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #41
  %79 = icmp eq i64 %77, %78
  br i1 %79, label %80, label %98

80:                                               ; preds = %74
  %81 = load i8, ptr %29, align 1, !tbaa !19
  %82 = icmp eq i8 %81, 0
  br i1 %82, label %98, label %86

83:                                               ; preds = %86
  %84 = icmp eq i8 %93, 0
  %85 = zext i1 %84 to i64
  br label %98

86:                                               ; preds = %80, %86
  %87 = phi i8 [ %96, %86 ], [ %81, %80 ]
  %88 = phi i64 [ %94, %86 ], [ 0, %80 ]
  %89 = phi i8 [ %93, %86 ], [ 0, %80 ]
  %90 = getelementptr inbounds nuw i8, ptr %76, i64 %88
  %91 = load i8, ptr %90, align 1, !tbaa !19
  %92 = xor i8 %91, %87
  %93 = or i8 %92, %89
  %94 = add i64 %88, 1
  %95 = getelementptr inbounds nuw i8, ptr %29, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !19
  %97 = icmp eq i8 %96, 0
  br i1 %97, label %83, label %86, !llvm.loop !281

98:                                               ; preds = %80, %83, %74
  %99 = phi i64 [ 0, %74 ], [ 1, %80 ], [ %85, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #40

declare ptr @pthread_get_stackaddr_np(ptr noundef) local_unnamed_addr #10

declare ptr @pthread_self() local_unnamed_addr #10

declare i64 @pthread_get_stacksize_np(ptr noundef) local_unnamed_addr #10

declare i32 @"\01_sigaltstack"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal void @broken_access(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2) #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !282
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %8, label %13

8:                                                ; preds = %3
  %9 = load ptr, ptr @stack_low, align 8, !tbaa !15
  %10 = getelementptr inbounds i8, ptr %9, i64 -1048576
  %11 = icmp ugt ptr %5, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call fastcc void @stack_full() #54
  unreachable

13:                                               ; preds = %8, %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #41
  ret void
}

declare i32 @sigaction(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !15
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.60, i32 noundef 0) #54
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.61, ptr noundef %7) #41
  %9 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %10 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.60, ptr noundef %9) #41
  %11 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %12 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %11) #41
  tail call void @_Exit(i32 noundef 1) #56
  unreachable
}

declare ptr @signal(i32 noundef, ptr noundef) local_unnamed_addr #10

declare ptr @"\01_mmap"(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @next_cell(ptr noundef captures(none) %0, i64 noundef range(i64 0, 65536) %1, i1 noundef zeroext %2) unnamed_addr #0 {
  %4 = alloca i8, align 1
  %5 = zext i1 %2 to i8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load ptr, ptr %6, align 8, !tbaa !284
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %14

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = add nuw nsw i64 %1, 4294967295
  %13 = load ptr, ptr %10, align 8, !tbaa !285
  br label %16

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !tbaa !286
  store ptr %15, ptr %6, align 8, !tbaa !284
  br label %103

16:                                               ; preds = %9, %101
  %17 = phi ptr [ %13, %9 ], [ %102, %101 ]
  %18 = icmp eq ptr %17, null
  br i1 %18, label %76, label %19

19:                                               ; preds = %16
  %20 = load ptr, ptr @marks, align 8, !tbaa !33
  %21 = load ptr, ptr @blocks, align 8, !tbaa !35
  %22 = ptrtoint ptr %17 to i64
  %23 = ptrtoint ptr %21 to i64
  %24 = sub i64 %22, %23
  %25 = getelementptr inbounds i64, ptr %20, i64 %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %27 = load i64, ptr %26, align 8, !tbaa !288
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %29 = load i64, ptr %28, align 8, !tbaa !289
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
  store i64 %67, ptr %49, align 8, !tbaa !288
  %68 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %69 = load ptr, ptr %68, align 8, !tbaa !44
  %70 = mul i64 %46, %1
  %71 = getelementptr inbounds nuw i8, ptr %69, i64 %70
  %72 = mul i64 %67, %1
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %73, ptr %74, align 8, !tbaa !50
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 %1
  store ptr %75, ptr %0, align 8, !tbaa !47
  br label %103

76:                                               ; preds = %40, %19, %44, %16
  %77 = load ptr, ptr %11, align 8, !tbaa !290
  %78 = icmp eq ptr %77, null
  br i1 %78, label %81, label %79

79:                                               ; preds = %76
  %80 = load ptr, ptr %77, align 8, !tbaa !291
  store ptr %80, ptr %11, align 8, !tbaa !290
  br label %101

81:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %82 = call fastcc ptr @take_units(i64 noundef 1, ptr noundef %4)
  %83 = udiv i64 %12, %1
  %84 = udiv i64 65536, %1
  store ptr null, ptr %82, align 8, !tbaa !35
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 %83, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  store i64 %1, ptr %86, align 8, !tbaa !22
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 24
  store i64 %84, ptr %87, align 8, !tbaa !22
  %88 = getelementptr inbounds nuw i8, ptr %82, i64 32
  store <2 x i64> <i64 1, i64 0>, ptr %88, align 8, !tbaa !22
  %89 = getelementptr inbounds nuw i8, ptr %82, i64 48
  store i8 %5, ptr %89, align 8, !tbaa !42
  %90 = getelementptr inbounds nuw i8, ptr %82, i64 49
  %91 = getelementptr inbounds nuw i8, ptr %82, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %90, i8 0, i64 7, i1 false)
  %92 = load ptr, ptr @marks, align 8, !tbaa !33
  %93 = load ptr, ptr @blocks, align 8, !tbaa !35
  %94 = ptrtoint ptr %82 to i64
  %95 = ptrtoint ptr %93 to i64
  %96 = sub i64 %94, %95
  %97 = getelementptr inbounds i64, ptr %92, i64 %96
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %97, i8 0, i64 512, i1 false)
  %98 = load ptr, ptr @heap, align 8, !tbaa !15
  %99 = shl i64 %96, 10
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 %99
  store ptr %100, ptr %91, align 8, !tbaa !44
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %101

101:                                              ; preds = %81, %79
  %102 = phi ptr [ %82, %81 ], [ %77, %79 ]
  store ptr %102, ptr %10, align 8, !tbaa !285
  br label %16

103:                                              ; preds = %66, %14
  %104 = phi ptr [ %7, %14 ], [ %71, %66 ]
  ret ptr %104
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #41

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #42

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = alloca [8 x %struct.anon], align 8
  %3 = load ptr, ptr @marks, align 8, !tbaa !33
  %4 = load i64, ptr @top, align 8, !tbaa !22
  %5 = shl i64 %4, 9
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %3, i8 noundef 0, i64 noundef %5, i1 noundef false) #41
  %6 = load i64, ptr @root_count, align 8, !tbaa !22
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %2, i8 0, i64 128, i1 false)
  %20 = load i64, ptr @pending_count, align 8, !tbaa !22
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %97, label %248

22:                                               ; preds = %8, %91
  %23 = phi i64 [ 0, %8 ], [ %95, %91 ]
  %24 = phi i64 [ %11, %8 ], [ %94, %91 ]
  %25 = phi i64 [ %10, %8 ], [ %93, %91 ]
  %26 = phi ptr [ %9, %8 ], [ %92, %91 ]
  %27 = getelementptr inbounds nuw ptr, ptr @roots, i64 %23
  %28 = load ptr, ptr %27, align 8, !tbaa !24
  %29 = load ptr, ptr %28, align 8, !tbaa !167
  %30 = ptrtoint ptr %29 to i64
  %31 = sub i64 %30, %13
  %32 = icmp ult i64 %31, %14
  br i1 %32, label %33, label %91

33:                                               ; preds = %22
  %34 = lshr i64 %31, 16
  %35 = getelementptr inbounds nuw ptr, ptr %15, i64 %34
  %36 = load ptr, ptr %35, align 8, !tbaa !35
  %37 = icmp eq ptr %36, null
  br i1 %37, label %91, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 56
  %40 = load ptr, ptr %39, align 8, !tbaa !44
  %41 = icmp ult ptr %29, %40
  br i1 %41, label %91, label %42

42:                                               ; preds = %38
  %43 = ptrtoint ptr %40 to i64
  %44 = sub nuw i64 %30, %43
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %46 = load i64, ptr %45, align 8, !tbaa !292
  %47 = mul i64 %46, %44
  %48 = lshr i64 %47, 32
  %49 = getelementptr inbounds nuw i8, ptr %36, i64 24
  %50 = load i64, ptr %49, align 8, !tbaa !289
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
  %66 = load i8, ptr %65, align 8, !tbaa !293, !range !46, !noundef !76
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
  %75 = tail call ptr @realloc(ptr noundef %26, i64 noundef %74) #58
  store ptr %75, ptr @pending, align 8, !tbaa !167
  %76 = icmp eq ptr %75, null
  br i1 %76, label %79, label %77

77:                                               ; preds = %70
  %78 = load ptr, ptr %39, align 8, !tbaa !44
  br label %80

79:                                               ; preds = %70
  tail call fastcc void @out_of_memory() #54
  unreachable

80:                                               ; preds = %77, %68
  %81 = phi ptr [ %75, %77 ], [ %26, %68 ]
  %82 = phi i64 [ %73, %77 ], [ %25, %68 ]
  %83 = phi ptr [ %78, %77 ], [ %40, %68 ]
  %84 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !294
  %86 = mul i64 %85, %48
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 %86
  %88 = getelementptr inbounds nuw %struct.anon.0, ptr %81, i64 %24
  store ptr %87, ptr %88, align 8, !tbaa !295
  %89 = add i64 %24, 1
  store i64 %89, ptr @pending_count, align 8, !tbaa !22
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 8
  store i64 %85, ptr %90, align 8, !tbaa !297
  br label %91

91:                                               ; preds = %22, %33, %38, %42, %52, %63, %80
  %92 = phi ptr [ %26, %22 ], [ %26, %33 ], [ %26, %38 ], [ %26, %42 ], [ %26, %52 ], [ %26, %63 ], [ %81, %80 ]
  %93 = phi i64 [ %25, %22 ], [ %25, %33 ], [ %25, %38 ], [ %25, %42 ], [ %25, %52 ], [ %25, %63 ], [ %82, %80 ]
  %94 = phi i64 [ %24, %22 ], [ %24, %33 ], [ %24, %38 ], [ %24, %42 ], [ %24, %52 ], [ %24, %63 ], [ %89, %80 ]
  %95 = add nuw i64 %23, 1
  %96 = icmp eq i64 %95, %6
  br i1 %96, label %18, label %22, !llvm.loop !298

97:                                               ; preds = %273, %18
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(2400) @runs, i8 0, i64 2400, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(384) @known, i8 0, i64 384, i1 false)
  %98 = load i64, ptr @top, align 8, !tbaa !22
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %246, label %100

100:                                              ; preds = %97
  %101 = load ptr, ptr @table, align 8, !tbaa !37
  br label %102

102:                                              ; preds = %226, %100
  %103 = phi ptr [ %227, %226 ], [ %101, %100 ]
  %104 = phi i64 [ %106, %226 ], [ %98, %100 ]
  %105 = phi i64 [ %228, %226 ], [ 0, %100 ]
  %106 = add i64 %104, -1
  %107 = getelementptr inbounds nuw ptr, ptr %103, i64 %106
  %108 = load ptr, ptr %107, align 8, !tbaa !35
  %109 = load ptr, ptr @blocks, align 8, !tbaa !35
  %110 = getelementptr inbounds nuw %struct.Block, ptr %109, i64 %106
  %111 = icmp eq ptr %108, %110
  br i1 %111, label %112, label %226, !llvm.loop !299

112:                                              ; preds = %102
  %113 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %114 = load i64, ptr %113, align 8, !tbaa !289
  %115 = icmp eq i64 %114, 0
  br i1 %115, label %116, label %120

116:                                              ; preds = %112
  %117 = ptrtoint ptr %108 to i64
  %118 = ptrtoint ptr %109 to i64
  %119 = sub i64 %117, %118
  br label %181

120:                                              ; preds = %112
  %121 = load ptr, ptr @marks, align 8, !tbaa !33
  %122 = ptrtoint ptr %108 to i64
  %123 = ptrtoint ptr %109 to i64
  %124 = sub i64 %122, %123
  %125 = getelementptr inbounds i64, ptr %121, i64 %124
  %126 = add i64 %114, -1
  %127 = lshr i64 %126, 6
  %128 = add nuw nsw i64 %127, 1
  %129 = icmp ult i64 %114, 449
  br i1 %129, label %165, label %130

130:                                              ; preds = %120
  %131 = and i64 %128, 576460752303423480
  %132 = shl i64 %131, 6
  br label %133

133:                                              ; preds = %133, %130
  %134 = phi i64 [ 0, %130 ], [ %157, %133 ]
  %135 = phi <2 x i64> [ zeroinitializer, %130 ], [ %153, %133 ]
  %136 = phi <2 x i64> [ zeroinitializer, %130 ], [ %154, %133 ]
  %137 = phi <2 x i64> [ zeroinitializer, %130 ], [ %155, %133 ]
  %138 = phi <2 x i64> [ zeroinitializer, %130 ], [ %156, %133 ]
  %139 = shl i64 %134, 3
  %140 = and i64 %139, 2305843009213693888
  %141 = getelementptr inbounds nuw i8, ptr %125, i64 %140
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %143 = getelementptr inbounds nuw i8, ptr %141, i64 32
  %144 = getelementptr inbounds nuw i8, ptr %141, i64 48
  %145 = load <2 x i64>, ptr %141, align 8, !tbaa !20
  %146 = load <2 x i64>, ptr %142, align 8, !tbaa !20
  %147 = load <2 x i64>, ptr %143, align 8, !tbaa !20
  %148 = load <2 x i64>, ptr %144, align 8, !tbaa !20
  %149 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %145)
  %150 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %146)
  %151 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %147)
  %152 = tail call range(i64 0, 65) <2 x i64> @llvm.ctpop.v2i64(<2 x i64> %148)
  %153 = add <2 x i64> %149, %135
  %154 = add <2 x i64> %150, %136
  %155 = add <2 x i64> %151, %137
  %156 = add <2 x i64> %152, %138
  %157 = add nuw i64 %134, 8
  %158 = icmp eq i64 %157, %131
  br i1 %158, label %159, label %133, !llvm.loop !300

159:                                              ; preds = %133
  %160 = add <2 x i64> %154, %153
  %161 = add <2 x i64> %155, %160
  %162 = add <2 x i64> %156, %161
  %163 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %162)
  %164 = icmp eq i64 %128, %131
  br i1 %164, label %168, label %165

165:                                              ; preds = %120, %159
  %166 = phi i64 [ 0, %120 ], [ %132, %159 ]
  %167 = phi i64 [ 0, %120 ], [ %163, %159 ]
  br label %171

168:                                              ; preds = %171, %159
  %169 = phi i64 [ %163, %159 ], [ %178, %171 ]
  %170 = icmp eq i64 %169, 0
  br i1 %170, label %181, label %203

171:                                              ; preds = %165, %171
  %172 = phi i64 [ %179, %171 ], [ %166, %165 ]
  %173 = phi i64 [ %178, %171 ], [ %167, %165 ]
  %174 = lshr exact i64 %172, 3
  %175 = getelementptr inbounds nuw i8, ptr %125, i64 %174
  %176 = load i64, ptr %175, align 8, !tbaa !20
  %177 = tail call range(i64 0, 65) i64 @llvm.ctpop.i64(i64 %176)
  %178 = add i64 %177, %173
  %179 = add nuw i64 %172, 64
  %180 = icmp ult i64 %179, %114
  br i1 %180, label %171, label %168, !llvm.loop !301

181:                                              ; preds = %116, %168
  %182 = phi i64 [ %119, %116 ], [ %124, %168 ]
  %183 = ashr exact i64 %182, 6
  %184 = getelementptr inbounds nuw i8, ptr %108, i64 32
  %185 = load i64, ptr %184, align 8, !tbaa !302
  %186 = getelementptr inbounds nuw ptr, ptr %103, i64 %183
  %187 = shl i64 %185, 3
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %186, i8 noundef 0, i64 noundef %187, i1 noundef false) #41
  %188 = icmp ugt i64 %185, 1
  br i1 %188, label %189, label %198

189:                                              ; preds = %181
  %190 = load ptr, ptr @heap, align 8, !tbaa !15
  %191 = shl i64 %182, 10
  %192 = getelementptr inbounds nuw i8, ptr %190, i64 %191
  %193 = shl i64 %185, 16
  %194 = tail call ptr @"\01_mmap"(ptr noundef %192, i64 noundef %193, i32 noundef 0, i32 noundef 4178, i32 noundef -1, i64 noundef 0) #41
  %195 = load ptr, ptr @usable, align 8, !tbaa !15
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 %183
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %196, i8 noundef 0, i64 noundef range(i64 2, 0) %185, i1 noundef false) #41
  %197 = load ptr, ptr @table, align 8, !tbaa !37
  br label %198

198:                                              ; preds = %189, %181
  %199 = phi ptr [ %197, %189 ], [ %103, %181 ]
  %200 = load i64, ptr @first_free, align 8, !tbaa !22
  %201 = icmp ult i64 %183, %200
  br i1 %201, label %202, label %226, !llvm.loop !299

202:                                              ; preds = %198
  store i64 %183, ptr @first_free, align 8, !tbaa !22
  br label %226, !llvm.loop !299

203:                                              ; preds = %168
  %204 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %205 = load i64, ptr %204, align 8, !tbaa !294
  %206 = mul i64 %205, %169
  %207 = add i64 %206, %105
  %208 = getelementptr inbounds nuw i8, ptr %108, i64 40
  store i64 0, ptr %208, align 8, !tbaa !288
  %209 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %210 = load i64, ptr %209, align 8, !tbaa !292
  %211 = icmp ne i64 %210, 0
  %212 = icmp ult i64 %169, %114
  %213 = and i1 %212, %211
  br i1 %213, label %214, label %226

214:                                              ; preds = %203
  %215 = lshr i64 %205, 3
  %216 = getelementptr inbounds nuw i8, ptr @class_of, i64 %215
  %217 = load i8, ptr %216, align 1, !tbaa !19
  %218 = zext i8 %217 to i64
  %219 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %218
  %220 = getelementptr inbounds nuw i8, ptr %108, i64 48
  %221 = load i8, ptr %220, align 8, !tbaa !293, !range !46, !noundef !76
  %222 = zext nneg i8 %221 to i64
  %223 = getelementptr inbounds nuw %struct.Run, ptr %219, i64 %222
  %224 = getelementptr inbounds nuw i8, ptr %223, i64 24
  %225 = load ptr, ptr %224, align 8, !tbaa !290
  store ptr %225, ptr %108, align 8, !tbaa !291
  store ptr %108, ptr %224, align 8, !tbaa !290
  br label %226

226:                                              ; preds = %214, %203, %202, %198, %102
  %227 = phi ptr [ %103, %102 ], [ %103, %203 ], [ %103, %214 ], [ %199, %202 ], [ %199, %198 ]
  %228 = phi i64 [ %105, %102 ], [ %207, %203 ], [ %207, %214 ], [ %105, %202 ], [ %105, %198 ]
  %229 = icmp eq i64 %106, 0
  br i1 %229, label %230, label %102

230:                                              ; preds = %226
  %231 = load i64, ptr @top, align 8, !tbaa !22
  %232 = lshr i64 %228, 1
  %233 = add nuw i64 %232, 2097152
  %234 = icmp eq i64 %231, 0
  br i1 %234, label %246, label %235

235:                                              ; preds = %230
  %236 = load ptr, ptr @table, align 8, !tbaa !37
  br label %237

237:                                              ; preds = %243, %235
  %238 = phi i64 [ %231, %235 ], [ %244, %243 ]
  %239 = getelementptr ptr, ptr %236, i64 %238
  %240 = getelementptr i8, ptr %239, i64 -8
  %241 = load ptr, ptr %240, align 8, !tbaa !35
  %242 = icmp eq ptr %241, null
  br i1 %242, label %243, label %246

243:                                              ; preds = %237
  %244 = add i64 %238, -1
  store i64 %244, ptr @top, align 8, !tbaa !22
  %245 = icmp eq i64 %244, 0
  br i1 %245, label %246, label %237, !llvm.loop !303

246:                                              ; preds = %237, %243, %97, %230
  %247 = phi i64 [ 2097152, %97 ], [ %233, %230 ], [ %233, %243 ], [ %233, %237 ]
  store i64 0, ptr @allocated, align 8, !tbaa !22
  store i64 %247, ptr @next_collection, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret void

248:                                              ; preds = %18, %273
  %249 = phi i64 [ %274, %273 ], [ %20, %18 ]
  %250 = phi i64 [ %275, %273 ], [ 0, %18 ]
  %251 = phi i64 [ %277, %273 ], [ 0, %18 ]
  %252 = getelementptr inbounds nuw %struct.anon, ptr %2, i64 %251
  %253 = load ptr, ptr %252, align 8, !tbaa !295
  %254 = getelementptr inbounds nuw i8, ptr %252, i64 8
  %255 = load i64, ptr %254, align 8, !tbaa !297
  store ptr null, ptr %252, align 8, !tbaa !295
  %256 = icmp eq i64 %249, 0
  br i1 %256, label %265, label %257

257:                                              ; preds = %248
  %258 = load ptr, ptr @pending, align 8, !tbaa !167
  %259 = add i64 %249, -1
  store i64 %259, ptr @pending_count, align 8, !tbaa !22
  %260 = getelementptr inbounds nuw %struct.anon.0, ptr %258, i64 %259
  %261 = load ptr, ptr %260, align 8, !tbaa !295
  store ptr %261, ptr %252, align 8, !tbaa !295
  %262 = getelementptr inbounds nuw i8, ptr %260, i64 8
  %263 = load i64, ptr %262, align 8, !tbaa !297
  store i64 %263, ptr %254, align 8, !tbaa !297
  tail call void @llvm.prefetch.p0(ptr %261, i32 0, i32 3, i32 1)
  %264 = add i64 %250, 1
  br label %265

265:                                              ; preds = %257, %248
  %266 = phi i64 [ %259, %257 ], [ 0, %248 ]
  %267 = phi i64 [ %264, %257 ], [ %250, %248 ]
  %268 = icmp eq ptr %253, null
  br i1 %268, label %273, label %269

269:                                              ; preds = %265
  %270 = add i64 %267, -1
  %271 = getelementptr inbounds nuw i8, ptr %253, i64 %255
  tail call fastcc void @mark_range(ptr noundef nonnull %253, ptr noundef nonnull %271)
  %272 = load i64, ptr @pending_count, align 8, !tbaa !22
  br label %273

273:                                              ; preds = %265, %269
  %274 = phi i64 [ %272, %269 ], [ %266, %265 ]
  %275 = phi i64 [ %270, %269 ], [ %267, %265 ]
  %276 = add nuw nsw i64 %251, 1
  %277 = and i64 %276, 7
  %278 = icmp ne i64 %274, 0
  %279 = icmp ne i64 %275, 0
  %280 = select i1 %278, i1 true, i1 %279
  br i1 %280, label %248, label %97, !llvm.loop !304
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
  %33 = load ptr, ptr %32, align 8, !tbaa !35
  %34 = icmp eq ptr %33, null
  br i1 %34, label %88, label %35

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 56
  %37 = load ptr, ptr %36, align 8, !tbaa !44
  %38 = ptrtoint ptr %37 to i64
  %39 = icmp ult i64 %27, %38
  br i1 %39, label %88, label %40

40:                                               ; preds = %35
  %41 = sub nuw i64 %27, %38
  %42 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %43 = load i64, ptr %42, align 8, !tbaa !292
  %44 = mul i64 %43, %41
  %45 = lshr i64 %44, 32
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %47 = load i64, ptr %46, align 8, !tbaa !289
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
  %63 = load i8, ptr %62, align 8, !tbaa !293, !range !46, !noundef !76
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
  %72 = tail call ptr @realloc(ptr noundef %26, i64 noundef %71) #58
  store ptr %72, ptr @pending, align 8, !tbaa !167
  %73 = icmp eq ptr %72, null
  br i1 %73, label %76, label %74

74:                                               ; preds = %67
  %75 = load ptr, ptr %36, align 8, !tbaa !44
  br label %77

76:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #54
  unreachable

77:                                               ; preds = %74, %65
  %78 = phi ptr [ %72, %74 ], [ %26, %65 ]
  %79 = phi i64 [ %70, %74 ], [ %25, %65 ]
  %80 = phi ptr [ %75, %74 ], [ %37, %65 ]
  %81 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %82 = load i64, ptr %81, align 8, !tbaa !294
  %83 = mul i64 %82, %45
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 %83
  %85 = getelementptr inbounds nuw %struct.anon.0, ptr %78, i64 %24
  store ptr %84, ptr %85, align 8, !tbaa !295
  %86 = add i64 %24, 1
  store i64 %86, ptr @pending_count, align 8, !tbaa !22
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 8
  store i64 %82, ptr %87, align 8, !tbaa !297
  br label %88

88:                                               ; preds = %21, %30, %35, %40, %49, %60, %77
  %89 = phi ptr [ %26, %21 ], [ %26, %30 ], [ %26, %35 ], [ %26, %40 ], [ %26, %49 ], [ %26, %60 ], [ %78, %77 ]
  %90 = phi i64 [ %25, %21 ], [ %25, %30 ], [ %25, %35 ], [ %25, %40 ], [ %25, %49 ], [ %25, %60 ], [ %79, %77 ]
  %91 = phi i64 [ %24, %21 ], [ %24, %30 ], [ %24, %35 ], [ %24, %40 ], [ %24, %49 ], [ %24, %60 ], [ %86, %77 ]
  %92 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %93 = icmp ugt ptr %92, %1
  br i1 %93, label %94, label %21, !llvm.loop !305

94:                                               ; preds = %88, %2
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @llvm.prefetch.p0(ptr readonly captures(none), i32 immarg, i32 immarg, i32 immarg) #43

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #12

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @take_units(i64 noundef range(i64 0, 281474976710656) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #6 {
  %3 = load i64, ptr @top, align 8, !tbaa !22
  %4 = load i64, ptr @first_free, align 8, !tbaa !22
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %16

6:                                                ; preds = %2
  %7 = load ptr, ptr @table, align 8, !tbaa !37
  br label %8

8:                                                ; preds = %6, %13
  %9 = phi i64 [ %4, %6 ], [ %14, %13 ]
  %10 = getelementptr inbounds nuw ptr, ptr %7, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !35
  %12 = icmp eq ptr %11, null
  br i1 %12, label %16, label %13

13:                                               ; preds = %8
  %14 = add i64 %9, 1
  store i64 %14, ptr @first_free, align 8, !tbaa !22
  %15 = icmp eq i64 %14, %3
  br i1 %15, label %23, label %8, !llvm.loop !306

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
  store i8 1, ptr %1, align 1, !tbaa !42
  %26 = icmp eq i64 %0, 0
  br i1 %26, label %63, label %27

27:                                               ; preds = %23
  %28 = load i64, ptr @ready, align 8, !tbaa !22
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
  %39 = load ptr, ptr %38, align 8, !tbaa !35
  %40 = icmp eq ptr %39, null
  br i1 %40, label %52, label %41

41:                                               ; preds = %37
  %42 = add nuw i64 %35, 1
  %43 = icmp ult i64 %42, %3
  br i1 %43, label %44, label %52

44:                                               ; preds = %41, %49
  %45 = phi i64 [ %50, %49 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw ptr, ptr %22, i64 %45
  %47 = load ptr, ptr %46, align 8, !tbaa !35
  %48 = icmp eq ptr %47, null
  br i1 %48, label %52, label %49

49:                                               ; preds = %44
  %50 = add nuw i64 %45, 1
  %51 = icmp ult i64 %50, %3
  br i1 %51, label %44, label %23, !llvm.loop !307

52:                                               ; preds = %44, %41, %32, %37
  %53 = phi i64 [ %34, %32 ], [ %34, %37 ], [ -1, %41 ], [ -1, %44 ]
  %54 = phi i64 [ %33, %32 ], [ %33, %37 ], [ %42, %41 ], [ %45, %44 ]
  %55 = add i64 %53, 1
  %56 = icmp ult i64 %55, %0
  %57 = icmp ult i64 %54, %3
  %58 = and i1 %56, %57
  br i1 %58, label %32, label %23, !llvm.loop !308

59:                                               ; preds = %27, %66
  %60 = phi i1 [ true, %27 ], [ %70, %66 ]
  %61 = phi i64 [ 0, %27 ], [ %72, %66 ]
  %62 = icmp eq i64 %61, %30
  br i1 %62, label %63, label %66

63:                                               ; preds = %59, %66, %23
  %64 = load ptr, ptr @blocks, align 8, !tbaa !35
  %65 = getelementptr inbounds nuw %struct.Block, ptr %64, i64 %25
  tail call fastcc void @own(ptr noundef %65, i64 noundef %25, i64 noundef %0)
  ret ptr %65

66:                                               ; preds = %59
  %67 = getelementptr i8, ptr %31, i64 %61
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  %70 = and i1 %69, %60
  %71 = zext i1 %70 to i8
  store i8 %71, ptr %1, align 1, !tbaa !42
  %72 = add nuw nsw i64 %61, 1
  %73 = icmp eq i64 %72, %0
  br i1 %73, label %63, label %59, !llvm.loop !309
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
  tail call fastcc void @out_of_memory() #54
  unreachable

11:                                               ; preds = %44, %7
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %98, label %13

13:                                               ; preds = %11
  %14 = load ptr, ptr @usable, align 8, !tbaa !15
  br label %48

15:                                               ; preds = %7, %44
  %16 = phi i64 [ %46, %44 ], [ %8, %7 ]
  %17 = load ptr, ptr @table, align 8, !tbaa !37
  %18 = getelementptr inbounds nuw ptr, ptr %17, i64 %16
  %19 = tail call i32 @"\01_mprotect"(ptr noundef %18, i64 noundef 65536, i32 noundef 3) #41
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %22, label %21

21:                                               ; preds = %15
  tail call fastcc void @out_of_memory() #54
  unreachable

22:                                               ; preds = %15
  %23 = load ptr, ptr @usable, align 8, !tbaa !15
  %24 = load i64, ptr @ready, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %24
  %26 = tail call i32 @"\01_mprotect"(ptr noundef %25, i64 noundef 8192, i32 noundef 3) #41
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %29, label %28

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #54
  unreachable

29:                                               ; preds = %22
  %30 = load ptr, ptr @blocks, align 8, !tbaa !35
  %31 = load i64, ptr @ready, align 8, !tbaa !22
  %32 = getelementptr inbounds nuw %struct.Block, ptr %30, i64 %31
  %33 = tail call i32 @"\01_mprotect"(ptr noundef %32, i64 noundef 524288, i32 noundef 3) #41
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %36, label %35

35:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #54
  unreachable

36:                                               ; preds = %29
  %37 = load ptr, ptr @marks, align 8, !tbaa !33
  %38 = load i64, ptr @ready, align 8, !tbaa !22
  %39 = shl i64 %38, 9
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 %39
  %41 = tail call i32 @"\01_mprotect"(ptr noundef %40, i64 noundef 4194304, i32 noundef 3) #41
  %42 = icmp eq i32 %41, 0
  br i1 %42, label %44, label %43

43:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #54
  unreachable

44:                                               ; preds = %36
  %45 = load i64, ptr @ready, align 8, !tbaa !22
  %46 = add i64 %45, 8192
  store i64 %46, ptr @ready, align 8, !tbaa !22
  %47 = icmp ugt i64 %4, %46
  br i1 %47, label %15, label %11, !llvm.loop !310

48:                                               ; preds = %13, %94
  %49 = phi ptr [ %95, %94 ], [ %14, %13 ]
  %50 = phi i64 [ %96, %94 ], [ 0, %13 ]
  %51 = getelementptr i8, ptr %49, i64 %1
  br label %72

52:                                               ; preds = %94
  %53 = load ptr, ptr @table, align 8, !tbaa !37
  %54 = getelementptr ptr, ptr %53, i64 %1
  %55 = icmp ult i64 %2, 8
  br i1 %55, label %70, label %56

56:                                               ; preds = %52
  %57 = and i64 %2, -8
  %58 = insertelement <2 x ptr> poison, ptr %0, i64 0
  %59 = shufflevector <2 x ptr> %58, <2 x ptr> poison, <2 x i32> zeroinitializer
  br label %60

60:                                               ; preds = %60, %56
  %61 = phi i64 [ 0, %56 ], [ %66, %60 ]
  %62 = getelementptr ptr, ptr %54, i64 %61
  %63 = getelementptr i8, ptr %62, i64 16
  %64 = getelementptr i8, ptr %62, i64 32
  %65 = getelementptr i8, ptr %62, i64 48
  store <2 x ptr> %59, ptr %62, align 8, !tbaa !35
  store <2 x ptr> %59, ptr %63, align 8, !tbaa !35
  store <2 x ptr> %59, ptr %64, align 8, !tbaa !35
  store <2 x ptr> %59, ptr %65, align 8, !tbaa !35
  %66 = add nuw i64 %61, 8
  %67 = icmp eq i64 %66, %57
  br i1 %67, label %68, label %60, !llvm.loop !311

68:                                               ; preds = %60
  %69 = icmp eq i64 %2, %57
  br i1 %69, label %98, label %70

70:                                               ; preds = %52, %68
  %71 = phi i64 [ 0, %52 ], [ %57, %68 ]
  br label %101

72:                                               ; preds = %48, %77
  %73 = phi i64 [ %50, %48 ], [ %78, %77 ]
  %74 = getelementptr i8, ptr %51, i64 %73
  %75 = load i8, ptr %74, align 1, !tbaa !19
  %76 = icmp eq i8 %75, 0
  br i1 %76, label %77, label %80

77:                                               ; preds = %72
  %78 = add nuw i64 %73, 1
  store i8 1, ptr %74, align 1, !tbaa !19
  %79 = icmp ult i64 %78, %2
  br i1 %79, label %72, label %80, !llvm.loop !312

80:                                               ; preds = %77, %72
  %81 = phi i64 [ %78, %77 ], [ %73, %72 ]
  %82 = icmp ugt i64 %81, %50
  br i1 %82, label %83, label %94

83:                                               ; preds = %80
  %84 = load ptr, ptr @heap, align 8, !tbaa !15
  %85 = add i64 %50, %1
  %86 = shl i64 %85, 16
  %87 = getelementptr inbounds nuw i8, ptr %84, i64 %86
  %88 = sub nuw i64 %81, %50
  %89 = shl i64 %88, 16
  %90 = tail call i32 @"\01_mprotect"(ptr noundef %87, i64 noundef %89, i32 noundef 3) #41
  %91 = icmp eq i32 %90, 0
  %92 = load ptr, ptr @usable, align 8, !tbaa !15
  br i1 %91, label %94, label %93

93:                                               ; preds = %83
  tail call fastcc void @out_of_memory() #54
  unreachable

94:                                               ; preds = %83, %80
  %95 = phi ptr [ %92, %83 ], [ %49, %80 ]
  %96 = add i64 %81, 1
  %97 = icmp ult i64 %96, %2
  br i1 %97, label %48, label %52, !llvm.loop !313

98:                                               ; preds = %101, %68, %11
  %99 = load i64, ptr @top, align 8, !tbaa !22
  %100 = icmp ugt i64 %4, %99
  br i1 %100, label %106, label %107

101:                                              ; preds = %70, %101
  %102 = phi i64 [ %104, %101 ], [ %71, %70 ]
  %103 = getelementptr ptr, ptr %54, i64 %102
  store ptr %0, ptr %103, align 8, !tbaa !35
  %104 = add nuw i64 %102, 1
  %105 = icmp eq i64 %104, %2
  br i1 %105, label %98, label %101, !llvm.loop !314

106:                                              ; preds = %98
  store i64 %4, ptr @top, align 8, !tbaa !22
  br label %107

107:                                              ; preds = %106, %98
  ret void
}

declare i32 @"\01_mprotect"(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #38

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #44

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #44

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i32 @compare_rest(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #45 {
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
  %179 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %177, ptr noundef nonnull dereferenceable(1) %178) #41
  br label %180

180:                                              ; preds = %2, %11, %22, %33, %44, %55, %66, %77, %88, %99, %110, %121, %132, %143, %154, %165, %176
  %181 = phi i32 [ %179, %176 ], [ %7, %2 ], [ %18, %11 ], [ %29, %22 ], [ %40, %33 ], [ %51, %44 ], [ %62, %55 ], [ %73, %66 ], [ %84, %77 ], [ %95, %88 ], [ %106, %99 ], [ %117, %110 ], [ %128, %121 ], [ %139, %132 ], [ %150, %143 ], [ %161, %154 ], [ %172, %165 ]
  ret i32 %181
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @count_letters(ptr dead_on_unwind noalias nonnull writable sret(%struct.Known) align 8 captures(none) %0, ptr noundef %1) unnamed_addr #46 {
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
  br i1 %14, label %15, label %5, !llvm.loop !315

15:                                               ; preds = %5, %2
  %16 = phi i64 [ 0, %2 ], [ %11, %5 ]
  %17 = phi ptr [ %1, %2 ], [ %12, %5 ]
  store ptr %1, ptr %0, align 8, !tbaa !65
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %16, ptr %18, align 8, !tbaa !71
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %20 = ptrtoint ptr %17 to i64
  %21 = ptrtoint ptr %1 to i64
  %22 = sub i64 %20, %21
  %23 = icmp eq i64 %16, %22
  %24 = zext i1 %23 to i8
  store i8 %24, ptr %19, align 8, !tbaa !75
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 17
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %25, i8 0, i64 7, i1 false)
  %26 = icmp samesign ugt i64 %16, 16
  br i1 %26, label %27, label %31

27:                                               ; preds = %15
  %28 = lshr i64 %21, 4
  %29 = and i64 %28, 15
  %30 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %30, ptr noundef nonnull align 8 dereferenceable(24) %0, i64 24, i1 false), !tbaa.struct !70
  br label %31

31:                                               ; preds = %27, %15
  ret void
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.66, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #54
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @give_back(ptr noundef %0) unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %55, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr @table, align 8, !tbaa !37
  %5 = load ptr, ptr @heap, align 8, !tbaa !15
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = lshr i64 %8, 16
  %10 = getelementptr inbounds nuw ptr, ptr %4, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !35
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !292
  %14 = icmp eq i64 %13, 0
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %16 = load i64, ptr %15, align 8, !tbaa !294
  br i1 %14, label %17, label %41

17:                                               ; preds = %3
  %18 = load i64, ptr @allocated, align 8, !tbaa !22
  %19 = tail call i64 @llvm.usub.sat.i64(i64 %18, i64 %16)
  store i64 %19, ptr @allocated, align 8, !tbaa !22
  %20 = load ptr, ptr @blocks, align 8, !tbaa !35
  %21 = ptrtoint ptr %11 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = ashr exact i64 %23, 6
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %26 = load i64, ptr %25, align 8, !tbaa !302
  %27 = getelementptr inbounds nuw ptr, ptr %4, i64 %24
  %28 = shl i64 %26, 3
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %27, i8 noundef 0, i64 noundef %28, i1 noundef false) #41
  %29 = icmp ugt i64 %26, 1
  br i1 %29, label %30, label %37

30:                                               ; preds = %17
  %31 = shl i64 %23, 10
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 %31
  %33 = shl i64 %26, 16
  %34 = tail call ptr @"\01_mmap"(ptr noundef %32, i64 noundef %33, i32 noundef 0, i32 noundef 4178, i32 noundef -1, i64 noundef 0) #41
  %35 = load ptr, ptr @usable, align 8, !tbaa !15
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %24
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %36, i8 noundef 0, i64 noundef range(i64 2, 0) %26, i1 noundef false) #41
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
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = zext i8 %44 to i64
  %46 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %45
  %47 = getelementptr inbounds nuw i8, ptr %11, i64 48
  %48 = load i8, ptr %47, align 8, !tbaa !293, !range !46, !noundef !76
  %49 = zext nneg i8 %48 to i64
  %50 = getelementptr inbounds nuw %struct.Run, ptr %46, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load ptr, ptr %51, align 8, !tbaa !284
  store ptr %52, ptr %0, align 8, !tbaa !286
  store ptr %0, ptr %51, align 8, !tbaa !284
  %53 = load i64, ptr @allocated, align 8, !tbaa !22
  %54 = tail call i64 @llvm.usub.sat.i64(i64 %53, i64 %16)
  store i64 %54, ptr @allocated, align 8, !tbaa !22
  br label %55

55:                                               ; preds = %40, %37, %41, %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @enlarge(ptr noundef nonnull %0, i64 noundef %1, i64 noundef %2, i1 noundef zeroext %3) unnamed_addr #0 {
  %5 = icmp ugt i64 %2, 8256
  br i1 %5, label %6, label %89

6:                                                ; preds = %4
  %7 = load ptr, ptr @table, align 8, !tbaa !37
  %8 = load ptr, ptr @heap, align 8, !tbaa !15
  %9 = ptrtoint ptr %0 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = sub i64 %9, %10
  %12 = lshr i64 %11, 16
  %13 = getelementptr inbounds nuw ptr, ptr %7, i64 %12
  %14 = load ptr, ptr %13, align 8, !tbaa !35
  %15 = add i64 %2, 1
  %16 = add i64 %2, 67584
  %17 = lshr i64 %16, 16
  %18 = load ptr, ptr @blocks, align 8, !tbaa !35
  %19 = ptrtoint ptr %14 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = ashr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !292
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %26, label %89

26:                                               ; preds = %6
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !302
  %29 = add i64 %28, %22
  %30 = sub i64 %17, %28
  %31 = icmp eq i64 %17, %28
  br i1 %31, label %54, label %32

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
  %40 = load ptr, ptr %39, align 8, !tbaa !35
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %89

42:                                               ; preds = %38, %34
  %43 = add nuw i64 %35, 1
  %44 = icmp eq i64 %43, %30
  br i1 %44, label %45, label %34, !llvm.loop !316

45:                                               ; preds = %42
  %46 = load i64, ptr @ready, align 8, !tbaa !22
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
  %57 = load i64, ptr %27, align 8, !tbaa !302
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
  br i1 %69, label %54, label %50, !llvm.loop !317

70:                                               ; preds = %54
  %71 = shl i64 %30, 16
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %60, i8 noundef 0, i64 noundef %71, i1 noundef false) #41
  br label %72

72:                                               ; preds = %70, %54
  br i1 %3, label %73, label %83

73:                                               ; preds = %72
  %74 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %75 = load ptr, ptr %74, align 8, !tbaa !44
  %76 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %77 = load i64, ptr %76, align 8, !tbaa !294
  %78 = getelementptr inbounds nuw i8, ptr %75, i64 %77
  %79 = ptrtoint ptr %60 to i64
  %80 = ptrtoint ptr %75 to i64
  %81 = add i64 %77, %80
  %82 = sub i64 %79, %81
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %78, i8 noundef 0, i64 noundef %82, i1 noundef false) #41
  br label %83

83:                                               ; preds = %72, %73
  %84 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !294
  %86 = sub i64 %15, %85
  %87 = load i64, ptr @allocated, align 8, !tbaa !22
  %88 = add i64 %86, %87
  store i64 %88, ptr @allocated, align 8, !tbaa !22
  store i64 %17, ptr %27, align 8, !tbaa !302
  store i64 %15, ptr %84, align 8, !tbaa !294
  br label %93

89:                                               ; preds = %38, %6, %4
  %90 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef zeroext %3)
  %91 = icmp eq i64 %1, 0
  br i1 %91, label %93, label %92

92:                                               ; preds = %89
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %90, ptr noundef nonnull align 1 %0, i64 noundef %1, i1 noundef false) #41
  br label %93

93:                                               ; preds = %83, %89, %92
  %94 = phi ptr [ %0, %83 ], [ %90, %92 ], [ %90, %89 ]
  ret ptr %94
}

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #32 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @"\01_write"(i32 noundef %1, ptr noundef nonnull @.str.10, i64 noundef 1) #41
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #56
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @"\01_pause"() #41
  br label %5
}

declare i64 @"\01_write"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_pause"() local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @fork() local_unnamed_addr #47

declare ptr @"\01_freopen"(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #7

declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #47

declare i32 @"\01_waitpid"(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #48 {
  %3 = alloca [64 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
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
  br i1 %60, label %19, label %35, !llvm.loop !318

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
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
  br i1 %110, label %61, label %70, !llvm.loop !319
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #39 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #41
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !272
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 32
  br label %12

12:                                               ; preds = %25, %8
  %13 = phi i64 [ 0, %8 ], [ %26, %25 ]
  %14 = phi ptr [ %2, %8 ], [ %21, %25 ]
  %15 = phi i64 [ %3, %8 ], [ %22, %25 ]
  %16 = sub i64 64, %13
  %17 = tail call i64 @llvm.umin.i64(i64 %16, i64 %15)
  %18 = getelementptr inbounds nuw i8, ptr %11, i64 %13
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %18, ptr noundef align 1 %14, i64 noundef %17, i1 noundef false) #41
  %19 = load i64, ptr %9, align 8, !tbaa !274
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !274
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !274
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !275

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  br label %31

29:                                               ; preds = %4
  %30 = call ptr @__memcpy_chk(ptr noundef nonnull %5, ptr noundef %2, i64 noundef %3, i64 noundef 64) #41
  br label %31

31:                                               ; preds = %29, %28
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %35 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %36 = load <16 x i8>, ptr %32, align 16, !tbaa !19
  %37 = load <16 x i8>, ptr %33, align 16, !tbaa !19
  %38 = load <16 x i8>, ptr %34, align 16, !tbaa !19
  %39 = xor <16 x i8> %35, splat (i8 54)
  %40 = xor <16 x i8> %36, splat (i8 54)
  %41 = xor <16 x i8> %37, splat (i8 54)
  %42 = xor <16 x i8> %38, splat (i8 54)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %0, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #41
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 0, ptr %43, align 8
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %39, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %40, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %41, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %42, ptr %47, align 8
  store <2 x i64> splat (i64 64), ptr %43, align 8, !tbaa !19
  call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %44)
  store i64 0, ptr %43, align 8, !tbaa !274
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %50 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %51 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %52 = load <16 x i8>, ptr %48, align 16, !tbaa !19
  %53 = load <16 x i8>, ptr %49, align 16, !tbaa !19
  %54 = load <16 x i8>, ptr %50, align 16, !tbaa !19
  %55 = xor <16 x i8> %51, splat (i8 92)
  %56 = xor <16 x i8> %52, splat (i8 92)
  %57 = xor <16 x i8> %53, splat (i8 92)
  %58 = xor <16 x i8> %54, splat (i8 92)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %1, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #41
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store i64 0, ptr %59, align 8
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %55, ptr %60, align 8
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %56, ptr %61, align 8
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %57, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %58, ptr %63, align 8
  store <2 x i64> splat (i64 64), ptr %59, align 8, !tbaa !19
  call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %60)
  store i64 0, ptr %59, align 8, !tbaa !274
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #49

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.exp10.f64(double) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #49

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr noundef) #51

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #50

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #50

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias returned writeonly, ptr noalias readonly captures(none)) #52

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #52

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v16i8(<16 x i8>) #50

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v8i8(<8 x i8>) #50

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.ctpop.v2i64(<2 x i64>) #49

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #50

attributes #0 = { noinline nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { returns_twice "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold noinline noreturn nounwind optsize uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { inlinehint nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nocallback nofree nounwind memory(argmem: readwrite) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #17 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { inlinehint nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #32 = { noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { cold noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { nofree nounwind memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #39 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { nounwind }
attributes #42 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #43 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) }
attributes #44 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #45 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #47 = { nofree "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #48 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #49 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #50 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #51 = { nofree nounwind }
attributes #52 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #53 = { nounwind returns_twice }
attributes #54 = { cold noreturn }
attributes #55 = { noreturn nounwind }
attributes #56 = { cold noreturn nounwind }
attributes #57 = { allocsize(0) }
attributes #58 = { allocsize(1) }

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
!18 = !{!"p1 _ZTS7__sFILE", !12, i64 0}
!19 = !{!8, !8, i64 0}
!20 = !{!21, !21, i64 0}
!21 = !{!"long long", !8, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"long", !8, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"any p2 pointer", !12, i64 0}
!26 = !{!27, !12, i64 0}
!27 = !{!"__darwin_sigaltstack", !12, i64 0, !23, i64 8, !7, i64 16}
!28 = !{!27, !23, i64 8}
!29 = !{!30, !7, i64 8}
!30 = !{!"sigaction", !8, i64 0, !7, i64 8, !7, i64 12}
!31 = distinct !{!31, !32}
!32 = !{!"llvm.loop.mustprogress"}
!33 = !{!34, !34, i64 0}
!34 = !{!"p1 long long", !12, i64 0}
!35 = !{!36, !36, i64 0}
!36 = !{!"p1 _ZTS5Block", !12, i64 0}
!37 = !{!38, !38, i64 0}
!38 = !{!"p2 _ZTS5Block", !25, i64 0}
!39 = !{!40, !40, i64 0}
!40 = !{!"short", !8, i64 0}
!41 = distinct !{!41, !32}
!42 = !{!43, !43, i64 0}
!43 = !{!"_Bool", !8, i64 0}
!44 = !{!45, !16, i64 56}
!45 = !{!"Block", !36, i64 0, !21, i64 8, !23, i64 16, !23, i64 24, !23, i64 32, !23, i64 40, !43, i64 48, !16, i64 56}
!46 = !{i8 0, i8 2}
!47 = !{!48, !16, i64 0}
!48 = !{!"Run", !16, i64 0, !16, i64 8, !36, i64 16, !36, i64 24, !49, i64 32}
!49 = !{!"p1 _ZTS4Cell", !12, i64 0}
!50 = !{!48, !16, i64 8}
!51 = distinct !{!51, !32}
!52 = distinct !{!52, !32, !53, !54}
!53 = !{!"llvm.loop.isvectorized", i32 1}
!54 = !{!"llvm.loop.unroll.runtime.disable"}
!55 = distinct !{!55, !32, !54, !53}
!56 = distinct !{!56, !32, !53, !54}
!57 = distinct !{!57, !32, !54, !53}
!58 = distinct !{!58, !32}
!59 = distinct !{!59, !32}
!60 = distinct !{!60, !32}
!61 = distinct !{!61, !32, !53, !54}
!62 = distinct !{!62, !32, !54, !53}
!63 = distinct !{!63, !32}
!64 = distinct !{!64, !32}
!65 = !{!66, !16, i64 0}
!66 = !{!"Known", !16, i64 0, !21, i64 8, !43, i64 16}
!67 = !{!68}
!68 = distinct !{!68, !69, !"about: argument 0"}
!69 = distinct !{!69, !"about"}
!70 = !{i64 0, i64 8, !15, i64 8, i64 8, !20, i64 16, i64 1, !42}
!71 = !{!66, !21, i64 8}
!72 = !{!73}
!73 = distinct !{!73, !74, !"about: argument 0"}
!74 = distinct !{!74, !"about"}
!75 = !{!66, !43, i64 16}
!76 = !{}
!77 = distinct !{!77, !32}
!78 = distinct !{!78, !32}
!79 = !{!80}
!80 = distinct !{!80, !81, !"about: argument 0"}
!81 = distinct !{!81, !"about"}
!82 = !{!83}
!83 = distinct !{!83, !84, !"about: argument 0"}
!84 = distinct !{!84, !"about"}
!85 = distinct !{!85, !32, !53, !54}
!86 = !{!"branch_weights", i32 8, i32 24}
!87 = distinct !{!87, !32, !53, !54}
!88 = distinct !{!88, !32, !54, !53}
!89 = distinct !{!89, !32}
!90 = distinct !{!90, !32}
!91 = distinct !{!91, !32}
!92 = distinct !{!92, !32}
!93 = distinct !{!93, !32}
!94 = distinct !{!94, !32}
!95 = !{!96, !23, i64 24}
!96 = !{!"List", !12, i64 0, !23, i64 8, !23, i64 16, !23, i64 24}
!97 = !{!96, !12, i64 0}
!98 = !{!96, !23, i64 16}
!99 = !{!96, !23, i64 8}
!100 = !{!"branch_weights", i32 1, i32 4000, i32 1}
!101 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!102 = !{!"branch_weights", i32 4000000, i32 4001}
!103 = distinct !{!103, !32}
!104 = distinct !{!104, !32}
!105 = distinct !{!105, !32}
!106 = distinct !{!106, !32}
!107 = distinct !{!107, !32}
!108 = distinct !{!108, !32}
!109 = distinct !{!109, !32}
!110 = distinct !{!110, !32}
!111 = distinct !{!111, !32}
!112 = distinct !{!112, !32}
!113 = distinct !{!113, !32}
!114 = distinct !{!114, !32}
!115 = distinct !{!115, !32}
!116 = distinct !{!116, !32}
!117 = distinct !{!117, !32}
!118 = distinct !{!118, !32}
!119 = distinct !{!119, !32}
!120 = !{!121, !21, i64 0}
!121 = !{!"Sorted", !21, i64 0, !21, i64 8}
!122 = !{i64 0, i64 8, !20, i64 8, i64 8, !20}
!123 = distinct !{!123, !32}
!124 = distinct !{!124, !32}
!125 = distinct !{!125, !32}
!126 = distinct !{!126, !32}
!127 = distinct !{!127, !32}
!128 = distinct !{!128, !32}
!129 = distinct !{!129, !32}
!130 = !{!121, !21, i64 8}
!131 = distinct !{!131, !32}
!132 = distinct !{!132, !32}
!133 = distinct !{!133, !32}
!134 = distinct !{!134, !32}
!135 = distinct !{!135, !32}
!136 = distinct !{!136, !32}
!137 = distinct !{!137, !32, !138}
!138 = !{!"llvm.loop.peeled.count", i32 1}
!139 = distinct !{!139, !32}
!140 = distinct !{!140, !32}
!141 = distinct !{!141, !32}
!142 = distinct !{!142, !32, !53, !54}
!143 = !{!"branch_weights", i32 8, i32 56}
!144 = distinct !{!144, !32, !53, !54}
!145 = distinct !{!145, !32, !54, !53}
!146 = !{!147}
!147 = distinct !{!147, !148, !"about: argument 0"}
!148 = distinct !{!148, !"about"}
!149 = distinct !{!149, !32}
!150 = distinct !{!150, !32}
!151 = distinct !{!151, !32}
!152 = distinct !{!152, !32}
!153 = distinct !{!153, !32}
!154 = distinct !{!154, !32}
!155 = distinct !{!155, !32}
!156 = !{!157}
!157 = distinct !{!157, !158, !"about: argument 0"}
!158 = distinct !{!158, !"about"}
!159 = distinct !{!159, !32}
!160 = distinct !{!160, !32}
!161 = distinct !{!161, !32}
!162 = !{!163, !43, i64 28}
!163 = !{!"Map", !164, i64 0, !165, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !43, i64 28, !43, i64 29}
!164 = !{!"p1 _ZTS5Entry", !12, i64 0}
!165 = !{!"p1 int", !12, i64 0}
!166 = !{!163, !43, i64 29}
!167 = !{!12, !12, i64 0}
!168 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!169 = distinct !{!169, !32}
!170 = !{!163, !164, i64 0}
!171 = !{!163, !7, i64 20}
!172 = !{!163, !7, i64 24}
!173 = !{!163, !7, i64 16}
!174 = distinct !{!174, !32}
!175 = !{!163, !165, i64 8}
!176 = distinct !{!176, !32}
!177 = distinct !{!177, !32}
!178 = distinct !{!178, !32}
!179 = !{!180, !21, i64 0}
!180 = !{!"Entry", !21, i64 0, !21, i64 8}
!181 = distinct !{!181, !32}
!182 = distinct !{!182, !32}
!183 = !{!180, !21, i64 8}
!184 = distinct !{!184, !32}
!185 = distinct !{!185, !32}
!186 = distinct !{!186, !32}
!187 = distinct !{!187, !32}
!188 = distinct !{!188, !32}
!189 = distinct !{!189, !32}
!190 = distinct !{!190, !32}
!191 = distinct !{!191, !32}
!192 = distinct !{!192, !32}
!193 = distinct !{!193, !32}
!194 = distinct !{!194, !32}
!195 = distinct !{!195, !32}
!196 = distinct !{!196, !32}
!197 = distinct !{!197, !32, !53, !54}
!198 = !{!"branch_weights", i32 4, i32 28}
!199 = distinct !{!199, !32, !53, !54}
!200 = distinct !{!200, !32, !54, !53}
!201 = distinct !{!201, !32}
!202 = distinct !{!202, !32}
!203 = distinct !{!203, !32, !138}
!204 = distinct !{!204, !32}
!205 = distinct !{!205, !32}
!206 = distinct !{!206, !32, !53, !54}
!207 = distinct !{!207, !32, !54, !53}
!208 = !{!209, !21, i64 0}
!209 = !{!"Pair", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20}
!210 = !{!209, !21, i64 8}
!211 = !{!209, !7, i64 16}
!212 = !{!209, !7, i64 20}
!213 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 4, !6, i64 20, i64 4, !6}
!214 = !{!215, !16, i64 0}
!215 = !{!"Fields", !16, i64 0, !16, i64 8, !216, i64 16, !21, i64 24}
!216 = !{!"p2 omnipotent char", !25, i64 0}
!217 = !{!215, !16, i64 8}
!218 = !{!216, !216, i64 0}
!219 = distinct !{!219, !32}
!220 = !{!215, !216, i64 16}
!221 = !{!222}
!222 = distinct !{!222, !223}
!223 = distinct !{!223, !"LVerDomain"}
!224 = distinct !{!224, !32, !53, !54}
!225 = !{!215, !21, i64 24}
!226 = !{!227}
!227 = distinct !{!227, !223}
!228 = distinct !{!228, !32, !53, !54}
!229 = distinct !{!229, !32, !53}
!230 = distinct !{!230, !32}
!231 = distinct !{!231, !32}
!232 = distinct !{!232, !32}
!233 = distinct !{!233, !32}
!234 = distinct !{!234, !32}
!235 = distinct !{!235, !32}
!236 = distinct !{!236, !32, !53, !54}
!237 = distinct !{!237, !32, !54, !53}
!238 = distinct !{!238, !32}
!239 = !{!240, !40, i64 4}
!240 = !{!"stat", !7, i64 0, !40, i64 4, !40, i64 6, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !241, i64 32, !241, i64 48, !241, i64 64, !241, i64 80, !21, i64 96, !21, i64 104, !7, i64 112, !7, i64 116, !7, i64 120, !7, i64 124, !8, i64 128}
!241 = !{!"timespec", !23, i64 0, !23, i64 8}
!242 = distinct !{!242, !32}
!243 = distinct !{!243, !32}
!244 = distinct !{!244, !32}
!245 = distinct !{!245, !32}
!246 = distinct !{!246, !32}
!247 = distinct !{!247, !32}
!248 = distinct !{!248, !32}
!249 = distinct !{!249, !32}
!250 = distinct !{!250, !32}
!251 = !{!252, !12, i64 0}
!252 = !{!"Launch", !12, i64 0, !7, i64 8, !216, i64 16, !7, i64 24}
!253 = !{!252, !7, i64 8}
!254 = !{!252, !216, i64 16}
!255 = !{!256, !256, i64 0}
!256 = !{!"p1 _ZTS17_opaque_pthread_t", !12, i64 0}
!257 = !{!252, !7, i64 24}
!258 = distinct !{!258, !32}
!259 = distinct !{!259, !32}
!260 = !{!241, !23, i64 0}
!261 = !{!241, !23, i64 8}
!262 = distinct !{!262, !32}
!263 = !{!264, !7, i64 20}
!264 = !{!"tm", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !7, i64 32, !23, i64 40, !16, i64 48}
!265 = !{!264, !7, i64 16}
!266 = !{!264, !7, i64 12}
!267 = !{!264, !7, i64 8}
!268 = !{!264, !7, i64 4}
!269 = !{!264, !7, i64 0}
!270 = distinct !{!270, !32}
!271 = distinct !{!271, !32}
!272 = !{!273, !21, i64 104}
!273 = !{!"Sha", !8, i64 0, !8, i64 32, !23, i64 96, !21, i64 104}
!274 = !{!273, !23, i64 96}
!275 = distinct !{!275, !32}
!276 = distinct !{!276, !32, !53, !54}
!277 = distinct !{!277, !32}
!278 = distinct !{!278, !32, !53, !54}
!279 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !22, i64 104, i64 8, !20}
!280 = distinct !{!280, !32}
!281 = distinct !{!281, !32}
!282 = !{!283, !12, i64 24}
!283 = !{!"__siginfo", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !12, i64 24, !8, i64 32, !23, i64 40, !8, i64 48}
!284 = !{!48, !49, i64 32}
!285 = !{!48, !36, i64 16}
!286 = !{!287, !49, i64 0}
!287 = !{!"Cell", !49, i64 0}
!288 = !{!45, !23, i64 40}
!289 = !{!45, !23, i64 24}
!290 = !{!48, !36, i64 24}
!291 = !{!45, !36, i64 0}
!292 = !{!45, !21, i64 8}
!293 = !{!45, !43, i64 48}
!294 = !{!45, !23, i64 16}
!295 = !{!296, !16, i64 0}
!296 = !{!"", !16, i64 0, !23, i64 8}
!297 = !{!296, !23, i64 8}
!298 = distinct !{!298, !32}
!299 = distinct !{!299, !32}
!300 = distinct !{!300, !32, !53, !54}
!301 = distinct !{!301, !32, !54, !53}
!302 = !{!45, !23, i64 32}
!303 = distinct !{!303, !32}
!304 = distinct !{!304, !32}
!305 = distinct !{!305, !32}
!306 = distinct !{!306, !32}
!307 = distinct !{!307, !32}
!308 = distinct !{!308, !32}
!309 = distinct !{!309, !32}
!310 = distinct !{!310, !32}
!311 = distinct !{!311, !32, !53, !54}
!312 = distinct !{!312, !32}
!313 = distinct !{!313, !32}
!314 = distinct !{!314, !32, !54, !53}
!315 = distinct !{!315, !32}
!316 = distinct !{!316, !32}
!317 = distinct !{!317, !32}
!318 = distinct !{!318, !32}
!319 = distinct !{!319, !32}

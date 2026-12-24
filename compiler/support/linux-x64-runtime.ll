; translated from runtime.c 706776277
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux5.10.0-gnu2.28.0"

%struct.List = type { ptr, i64, i64, i64 }
%struct.Run = type { ptr, ptr, ptr, ptr, ptr }
%struct.Known = type { ptr, i64, i8 }
%struct.Fields = type { ptr, ptr, ptr, i64, i64 }
%struct.Try = type { ptr, [1 x %struct.__jmp_buf_tag] }
%struct.__jmp_buf_tag = type { [8 x i64], i32, %struct.__sigset_t }
%struct.__sigset_t = type { [16 x i64] }
%struct.stack_t = type { ptr, i32, i64 }
%struct.sigaction = type { %union.anon, %struct.__sigset_t, i32, ptr }
%union.anon = type { ptr }
%union.pthread_attr_t = type { i64, [48 x i8] }
%struct.Block = type { ptr, i64, i64, i64, i64, i64, i8, ptr }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.Sorted = type { i64, i64 }
%struct.Map = type { ptr, ptr, i32, i32, i32, i8, i8 }
%struct.Entry = type { i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct.stat = type { i64, i64, i64, i32, i32, i32, i32, i64, i64, i64, i64, %struct.timespec, %struct.timespec, %struct.timespec, [3 x i64] }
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
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 16
@.str.10 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@single = internal constant [128 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] c"\01\00", [2 x i8] c"\02\00", [2 x i8] c"\03\00", [2 x i8] c"\04\00", [2 x i8] c"\05\00", [2 x i8] c"\06\00", [2 x i8] c"\07\00", [2 x i8] c"\08\00", [2 x i8] c"\09\00", [2 x i8] c"\0A\00", [2 x i8] c"\0B\00", [2 x i8] c"\0C\00", [2 x i8] c"\0D\00", [2 x i8] c"\0E\00", [2 x i8] c"\0F\00", [2 x i8] c"\10\00", [2 x i8] c"\11\00", [2 x i8] c"\12\00", [2 x i8] c"\13\00", [2 x i8] c"\14\00", [2 x i8] c"\15\00", [2 x i8] c"\16\00", [2 x i8] c"\17\00", [2 x i8] c"\18\00", [2 x i8] c"\19\00", [2 x i8] c"\1A\00", [2 x i8] c"\1B\00", [2 x i8] c"\1C\00", [2 x i8] c"\1D\00", [2 x i8] c"\1E\00", [2 x i8] c"\1F\00", [2 x i8] c" \00", [2 x i8] c"!\00", [2 x i8] c"\22\00", [2 x i8] c"#\00", [2 x i8] c"$\00", [2 x i8] c"%\00", [2 x i8] c"&\00", [2 x i8] c"'\00", [2 x i8] c"(\00", [2 x i8] c")\00", [2 x i8] c"*\00", [2 x i8] c"+\00", [2 x i8] c",\00", [2 x i8] c"-\00", [2 x i8] c".\00", [2 x i8] c"/\00", [2 x i8] c"0\00", [2 x i8] c"1\00", [2 x i8] c"2\00", [2 x i8] c"3\00", [2 x i8] c"4\00", [2 x i8] c"5\00", [2 x i8] c"6\00", [2 x i8] c"7\00", [2 x i8] c"8\00", [2 x i8] c"9\00", [2 x i8] c":\00", [2 x i8] c";\00", [2 x i8] c"<\00", [2 x i8] c"=\00", [2 x i8] c">\00", [2 x i8] c"?\00", [2 x i8] c"@\00", [2 x i8] c"A\00", [2 x i8] c"B\00", [2 x i8] c"C\00", [2 x i8] c"D\00", [2 x i8] c"E\00", [2 x i8] c"F\00", [2 x i8] c"G\00", [2 x i8] c"H\00", [2 x i8] c"I\00", [2 x i8] c"J\00", [2 x i8] c"K\00", [2 x i8] c"L\00", [2 x i8] c"M\00", [2 x i8] c"N\00", [2 x i8] c"O\00", [2 x i8] c"P\00", [2 x i8] c"Q\00", [2 x i8] c"R\00", [2 x i8] c"S\00", [2 x i8] c"T\00", [2 x i8] c"U\00", [2 x i8] c"V\00", [2 x i8] c"W\00", [2 x i8] c"X\00", [2 x i8] c"Y\00", [2 x i8] c"Z\00", [2 x i8] c"[\00", [2 x i8] c"\\\00", [2 x i8] c"]\00", [2 x i8] c"^\00", [2 x i8] c"_\00", [2 x i8] c"`\00", [2 x i8] c"a\00", [2 x i8] c"b\00", [2 x i8] c"c\00", [2 x i8] c"d\00", [2 x i8] c"e\00", [2 x i8] c"f\00", [2 x i8] c"g\00", [2 x i8] c"h\00", [2 x i8] c"i\00", [2 x i8] c"j\00", [2 x i8] c"k\00", [2 x i8] c"l\00", [2 x i8] c"m\00", [2 x i8] c"n\00", [2 x i8] c"o\00", [2 x i8] c"p\00", [2 x i8] c"q\00", [2 x i8] c"r\00", [2 x i8] c"s\00", [2 x i8] c"t\00", [2 x i8] c"u\00", [2 x i8] c"v\00", [2 x i8] c"w\00", [2 x i8] c"x\00", [2 x i8] c"y\00", [2 x i8] c"z\00", [2 x i8] c"{\00", [2 x i8] c"|\00", [2 x i8] c"}\00", [2 x i8] c"~\00", [2 x i8] c"\7F\00"], align 16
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
@empty_lists = internal constant [4 x %struct.List] [%struct.List zeroinitializer, %struct.List { ptr null, i64 0, i64 0, i64 1 }, %struct.List { ptr null, i64 0, i64 0, i64 2 }, %struct.List { ptr null, i64 0, i64 0, i64 3 }], align 16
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
@.str.38 = private unnamed_addr constant [24 x i8] c"%ld passed, %ld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.39 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.40 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@rt_zone_offset.FOLDERS = internal unnamed_addr constant [3 x ptr] [ptr @.str.41, ptr @.str.42, ptr @.str.43], align 16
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
@class_sizes = internal unnamed_addr constant [30 x i16] [i16 16, i16 24, i16 32, i16 40, i16 48, i16 56, i16 64, i16 72, i16 80, i16 96, i16 112, i16 128, i16 144, i16 168, i16 200, i16 240, i16 272, i16 336, i16 400, i16 528, i16 656, i16 784, i16 936, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 16
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 16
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
@runs = internal global [30 x [2 x %struct.Run]] zeroinitializer, align 16
@top = internal unnamed_addr global i64 0, align 8
@pending_count = internal unnamed_addr global i64 0, align 8
@pending = internal unnamed_addr global ptr null, align 8
@pending_size = internal unnamed_addr global i64 0, align 8
@known = internal unnamed_addr global [16 x %struct.Known] zeroinitializer, align 16
@first_free = internal unnamed_addr global i64 0, align 8
@ready = internal unnamed_addr global i64 0, align 8
@.str.62 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@.str.63 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.64 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.65 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.66 = private unnamed_addr constant [36 x i8] c"there is no item %ld; there are %ld\00", align 1
@empty_maps = internal constant [4 x { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] }] [{ ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } zeroinitializer, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 0, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 0, i8 1, [2 x i8] zeroinitializer }, { ptr, ptr, i32, i32, i32, i8, i8, [2 x i8] } { ptr null, ptr null, i32 0, i32 0, i32 0, i8 1, i8 1, [2 x i8] zeroinitializer }], align 16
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
@.str.78 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 16
@.str.79 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.80 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.81 = private unnamed_addr constant [2 x i8] c")\00", align 1
@fields_of.found_before = internal global [64 x %struct.Fields] zeroinitializer, align 16
@stdin = external local_unnamed_addr global ptr, align 8
@.str.82 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.83 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.85 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.86 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@.str.87 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 16
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 16
@.str.88 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.89 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.90 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.91 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.92 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.93 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #59
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #46
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #60
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !15
  %8 = load ptr, ptr @trying, align 8, !tbaa !10
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  tail call void @_longjmp(ptr noundef nonnull %9, i32 noundef 1) #61
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr @test_name, align 8, !tbaa !15
  %12 = icmp eq ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %10
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #60
  unreachable

14:                                               ; preds = %10
  %15 = load ptr, ptr @stdout, align 8, !tbaa !17
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = load ptr, ptr @stderr, align 8, !tbaa !17
  %18 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %17) #62
  %19 = load ptr, ptr @stderr, align 8, !tbaa !17
  %20 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %19) #62
  %21 = load ptr, ptr @stderr, align 8, !tbaa !17
  %22 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %21) #62
  %23 = load ptr, ptr @stderr, align 8, !tbaa !17
  %24 = tail call i32 @fputs(ptr noundef %0, ptr noundef %23) #62
  %25 = load ptr, ptr @stderr, align 8, !tbaa !17
  %26 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %25) #62
  tail call void @_Exit(i32 noundef 1) #63
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #60
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #60
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: noreturn nounwind
declare void @_longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = load ptr, ptr @stdout, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.83, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = load i32, ptr %3, align 16
  %12 = icmp eq i32 %11, 544108320
  %13 = select i1 %12, ptr @.str.69, ptr @.str.20
  %14 = load ptr, ptr @stdout, align 8, !tbaa !17
  %15 = tail call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = select i1 %12, i64 4, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 %16
  %18 = load ptr, ptr @stdout, align 8, !tbaa !17
  %19 = call i32 @fputs(ptr noundef nonnull %17, ptr noundef %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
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
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #64
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i64 @strtol(ptr noundef nonnull captures(none) %14, ptr noundef null, i32 noundef 10) #46
  %16 = trunc i64 %15 to i32
  %17 = icmp sgt i32 %1, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %8
  %19 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.57) #64
  %20 = trunc i64 %19 to i32
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #64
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
  %32 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.58, i32 noundef %28, ptr noundef nonnull %27, i32 noundef %31)
  br label %35

33:                                               ; preds = %2, %25
  %34 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.59, i32 noundef %1)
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
  tail call fastcc void @out_of_memory() #60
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %6 = tail call i64 @pthread_self() #65
  %7 = call i32 @pthread_getattr_np(i64 noundef %6, ptr noundef nonnull %3) #46
  %8 = call i32 @pthread_attr_getstack(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #46
  %9 = call i32 @pthread_attr_destroy(ptr noundef nonnull %3) #46
  %10 = load ptr, ptr %4, align 8, !tbaa !24
  %11 = load i64, ptr %5, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  store ptr %12, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #46
  %13 = call noalias dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #66
  store ptr %13, ptr %1, align 8, !tbaa !25
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i32 0, ptr %14, align 8, !tbaa !27
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 12
  store i32 0, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 65536, ptr %16, align 8, !tbaa !28
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(144) %17, i8 0, i64 144, i1 false)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 136
  store i32 134217732, ptr %18, align 8
  store ptr %10, ptr @stack_low, align 8, !tbaa !15
  %19 = icmp eq ptr %13, null
  br i1 %19, label %27, label %20

20:                                               ; preds = %0
  %21 = call i32 @sigaltstack(ptr noundef nonnull %1, ptr noundef null) #46
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %23, label %27

23:                                               ; preds = %20
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %24 = call i32 @sigemptyset(ptr noundef nonnull %17) #46
  %25 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #46
  %26 = call i32 @sigaction(i32 noundef 7, ptr noundef nonnull %2, ptr noundef null) #46
  br label %27

27:                                               ; preds = %0, %20, %23
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #46
  br label %57

28:                                               ; preds = %57
  %29 = load ptr, ptr @heap, align 8, !tbaa !15
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %56

31:                                               ; preds = %28
  store i64 16777216, ptr @heap_units, align 8, !tbaa !20
  br label %33

32:                                               ; preds = %41
  call fastcc void @out_of_memory() #60
  unreachable

33:                                               ; preds = %41, %31
  %34 = phi i64 [ 16777216, %31 ], [ %43, %41 ]
  %35 = mul nuw nsw i64 %34, 66121
  %36 = add nuw nsw i64 %35, 65536
  %37 = call ptr @mmap(ptr noundef null, i64 noundef range(i64 541728768, 1109326364673) %36, i32 noundef 0, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #46
  %38 = ptrtoint ptr %37 to i64
  %39 = add i64 %38, -1
  %40 = icmp ult i64 %39, -2
  br i1 %40, label %45, label %41

41:                                               ; preds = %33
  %42 = load i64, ptr @heap_units, align 8, !tbaa !20
  %43 = lshr i64 %42, 1
  store i64 %43, ptr @heap_units, align 8, !tbaa !20
  %44 = icmp ult i64 %42, 16384
  br i1 %44, label %32, label %33, !llvm.loop !29

45:                                               ; preds = %33
  %46 = add i64 %38, 65535
  %47 = and i64 %46, -65536
  %48 = inttoptr i64 %47 to ptr
  store ptr %48, ptr @heap, align 8, !tbaa !15
  %49 = load i64, ptr @heap_units, align 8, !tbaa !20
  %50 = shl nuw nsw i64 %49, 16
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 %50
  store ptr %51, ptr @marks, align 8, !tbaa !31
  %52 = shl nuw nsw i64 %49, 9
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 %52
  store ptr %53, ptr @blocks, align 8, !tbaa !33
  %54 = getelementptr inbounds nuw %struct.Block, ptr %53, i64 %49
  store ptr %54, ptr @table, align 8, !tbaa !35
  %55 = getelementptr inbounds nuw ptr, ptr %54, i64 %49
  store ptr %55, ptr @usable, align 8, !tbaa !15
  br label %56

56:                                               ; preds = %28, %45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret void

57:                                               ; preds = %70, %27
  %58 = phi i64 [ 0, %27 ], [ %78, %70 ]
  %59 = phi i64 [ 0, %27 ], [ %81, %70 ]
  %60 = shl nuw nsw i64 %59, 3
  %61 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %58
  %62 = load i16, ptr %61, align 2, !tbaa !37
  %63 = zext i16 %62 to i64
  %64 = icmp samesign ugt i64 %60, %63
  %65 = zext i1 %64 to i64
  %66 = add i64 %58, %65
  %67 = trunc i64 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr @class_of, i64 %59
  store i8 %67, ptr %68, align 2, !tbaa !19
  %69 = icmp eq i64 %59, 1032
  br i1 %69, label %28, label %70, !llvm.loop !39

70:                                               ; preds = %57
  %71 = or disjoint i64 %59, 1
  %72 = shl nuw nsw i64 %71, 3
  %73 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %66
  %74 = load i16, ptr %73, align 2, !tbaa !37
  %75 = zext i16 %74 to i64
  %76 = icmp samesign ugt i64 %72, %75
  %77 = zext i1 %76 to i64
  %78 = add i64 %66, %77
  %79 = trunc i64 %78 to i8
  %80 = getelementptr inbounds nuw i8, ptr @class_of, i64 %71
  store i8 %79, ptr %80, align 1, !tbaa !19
  %81 = add nuw nsw i64 %59, 2
  br label %57
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #9 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !20
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
  unreachable

17:                                               ; preds = %11, %6
  ret i64 %9
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_shift_right(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #60
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.9, i32 noundef %2) #60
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
define internal fastcc ptr @exact_object(i64 noundef %0, i1 noundef zeroext %1) unnamed_addr #12 {
  %3 = alloca i8, align 1
  %4 = load i64, ptr @allocated, align 8, !tbaa !20
  %5 = load i64, ptr @next_collection, align 8, !tbaa !20
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %8

8:                                                ; preds = %7, %2
  %9 = icmp ugt i64 %0, 8256
  br i1 %9, label %10, label %45

10:                                               ; preds = %8
  %11 = load i64, ptr @allocated, align 8, !tbaa !20
  %12 = add i64 %11, %0
  store i64 %12, ptr @allocated, align 8, !tbaa !20
  %13 = zext i1 %1 to i8
  %14 = add i64 %0, 67583
  %15 = lshr i64 %14, 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %16 = call fastcc ptr @take_units(i64 noundef %15, ptr noundef %3)
  %17 = load ptr, ptr @blocks, align 8, !tbaa !33
  %18 = ptrtoint ptr %16 to i64
  %19 = ptrtoint ptr %17 to i64
  %20 = sub i64 %18, %19
  %21 = lshr exact i64 %20, 6
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %16, i8 0, i64 16, i1 false)
  store i64 %0, ptr %22, align 8, !tbaa !20
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 1, ptr %23, align 8, !tbaa !20
  %24 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store i64 %15, ptr %24, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 40
  store i64 0, ptr %25, align 8, !tbaa !20
  %26 = getelementptr inbounds nuw i8, ptr %16, i64 48
  store i8 %13, ptr %26, align 8, !tbaa !40
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 49
  %28 = getelementptr inbounds nuw i8, ptr %16, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %27, i8 0, i64 7, i1 false)
  %29 = load ptr, ptr @marks, align 8, !tbaa !31
  %30 = getelementptr inbounds i64, ptr %29, i64 %20
  store i64 0, ptr %30, align 8, !tbaa !20
  %31 = load ptr, ptr @heap, align 8, !tbaa !15
  %32 = shl i64 %20, 10
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 %32
  %34 = mul i64 %21, 320
  %35 = and i64 %34, 1984
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 %35
  store ptr %36, ptr %28, align 8, !tbaa !42
  %37 = xor i1 %1, true
  %38 = load i8, ptr %3, align 1, !range !44
  %39 = trunc nuw i8 %38 to i1
  %40 = select i1 %37, i1 true, i1 %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %36, i8 0, i64 range(i64 8257, 0) %0, i1 false)
  %42 = load ptr, ptr %28, align 8, !tbaa !42
  br label %43

43:                                               ; preds = %10, %41
  %44 = phi ptr [ %42, %41 ], [ %36, %10 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  br label %70

45:                                               ; preds = %8
  %46 = add nuw nsw i64 %0, 7
  %47 = lshr i64 %46, 3
  %48 = getelementptr inbounds nuw i8, ptr @class_of, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = zext i8 %49 to i64
  %51 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %50
  %52 = load i16, ptr %51, align 2, !tbaa !37
  %53 = zext i16 %52 to i64
  %54 = load i64, ptr @allocated, align 8, !tbaa !20
  %55 = add i64 %54, %53
  store i64 %55, ptr @allocated, align 8, !tbaa !20
  %56 = getelementptr inbounds nuw [2 x %struct.Run], ptr @runs, i64 %50
  %57 = zext i1 %1 to i64
  %58 = getelementptr inbounds nuw %struct.Run, ptr %56, i64 %57
  %59 = load ptr, ptr %58, align 8, !tbaa !45
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !48
  %62 = icmp ult ptr %59, %61
  br i1 %62, label %63, label %65

63:                                               ; preds = %45
  %64 = getelementptr inbounds nuw i8, ptr %59, i64 %53
  store ptr %64, ptr %58, align 8, !tbaa !45
  br label %67

65:                                               ; preds = %45
  %66 = tail call fastcc ptr @next_cell(ptr noundef nonnull %58, i64 noundef %53, i1 noundef zeroext %1)
  br label %67

67:                                               ; preds = %65, %63
  %68 = phi ptr [ %59, %63 ], [ %66, %65 ]
  br i1 %1, label %69, label %70

69:                                               ; preds = %67
  tail call void @llvm.memset.p0.i64(ptr align 1 %68, i8 0, i64 %53, i1 false)
  br label %70

70:                                               ; preds = %67, %69, %43
  %71 = phi ptr [ %44, %43 ], [ %68, %69 ], [ %68, %67 ]
  ret ptr %71
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #13 {
  %1 = load ptr, ptr @stdout, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = load ptr, ptr @stderr, align 8, !tbaa !17
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.62, ptr noundef %3) #62
  tail call void @_Exit(i32 noundef 1) #63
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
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
  store i8 %11, ptr %13, align 1, !tbaa !19
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !49

16:                                               ; preds = %6
  %17 = icmp slt i64 %0, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %16
  store i8 45, ptr %3, align 16, !tbaa !19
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
  %35 = load <16 x i8>, ptr %33, align 1, !tbaa !19
  %36 = load <16 x i8>, ptr %34, align 1, !tbaa !19
  %37 = shufflevector <16 x i8> %35, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %38 = shufflevector <16 x i8> %36, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 %30
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  store <16 x i8> %37, ptr %39, align 1, !tbaa !19
  store <16 x i8> %38, ptr %40, align 1, !tbaa !19
  %41 = add nuw i64 %30, 32
  %42 = icmp eq i64 %41, %26
  br i1 %42, label %43, label %29, !llvm.loop !50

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
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = add i64 %49, 1
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 %49
  store i8 %53, ptr %55, align 1, !tbaa !19
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %57, label %48, !llvm.loop !53

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  %59 = add i64 %58, 1
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr nonnull readonly align 16 %3, i64 %58, i1 false)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %58
  store i8 0, ptr %61, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #64
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 16 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret ptr %5
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #9 {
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
  %16 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 15, double noundef %1)
  %17 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #46
  %18 = fcmp oeq double %17, %1
  br i1 %18, label %143, label %136

19:                                               ; preds = %128, %122, %116, %110, %104, %98, %10
  %20 = phi i64 [ 1, %10 ], [ 10, %98 ], [ 100, %104 ], [ 1000, %110 ], [ 10000, %116 ], [ 100000, %122 ], [ 1000000, %128 ]
  %21 = phi i64 [ %12, %10 ], [ %100, %98 ], [ %106, %104 ], [ %112, %110 ], [ %118, %116 ], [ %124, %122 ], [ %130, %128 ]
  br i1 %4, label %22, label %24

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1
  store i8 45, ptr %0, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %22, %19
  %25 = phi ptr [ %23, %22 ], [ %0, %19 ]
  %26 = sdiv i64 %21, %20
  %27 = srem i64 %21, %20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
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
  store i8 %34, ptr %36, align 1, !tbaa !19
  %37 = udiv i64 %31, 10
  %38 = icmp ult i64 %31, 10
  br i1 %38, label %39, label %29, !llvm.loop !49

39:                                               ; preds = %29
  %40 = icmp slt i64 %26, 0
  br i1 %40, label %41, label %42

41:                                               ; preds = %39
  store i8 45, ptr %25, align 1, !tbaa !19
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
  %58 = load <16 x i8>, ptr %56, align 1, !tbaa !19
  %59 = load <16 x i8>, ptr %57, align 1, !tbaa !19
  %60 = shufflevector <16 x i8> %58, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %61 = shufflevector <16 x i8> %59, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %62 = getelementptr inbounds nuw i8, ptr %51, i64 %53
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  store <16 x i8> %60, ptr %62, align 1, !tbaa !19
  store <16 x i8> %61, ptr %63, align 1, !tbaa !19
  %64 = add nuw i64 %53, 32
  %65 = icmp eq i64 %64, %48
  br i1 %65, label %66, label %52, !llvm.loop !54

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
  %76 = load i8, ptr %75, align 1, !tbaa !19
  %77 = add i64 %72, 1
  %78 = getelementptr inbounds nuw i8, ptr %25, i64 %72
  store i8 %76, ptr %78, align 1, !tbaa !19
  %79 = icmp eq i64 %74, 0
  br i1 %79, label %80, label %71, !llvm.loop !55

80:                                               ; preds = %71, %66, %42
  %81 = phi i64 [ %43, %42 ], [ %49, %66 ], [ %77, %71 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  %82 = getelementptr inbounds nuw i8, ptr %25, i64 %81
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 1
  store i8 46, ptr %82, align 1, !tbaa !19
  br i1 %14, label %84, label %86

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 2
  store i8 48, ptr %83, align 1, !tbaa !19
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
  store i8 %94, ptr %88, align 1, !tbaa !19
  %96 = add nsw i64 %89, 9
  %97 = icmp ult i64 %96, 19
  br i1 %97, label %134, label %86, !llvm.loop !56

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
  store i8 0, ptr %135, align 1, !tbaa !19
  br label %152

136:                                              ; preds = %15
  %137 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 16, double noundef %1)
  %138 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #46
  %139 = fcmp oeq double %138, %1
  br i1 %139, label %143, label %140

140:                                              ; preds = %136
  %141 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.63, i32 noundef 17, double noundef %1)
  %142 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #46
  br label %143

143:                                              ; preds = %140, %136, %15
  %144 = tail call double @llvm.fabs.f64(double %1)
  %145 = fcmp ueq double %144, 0x7FF0000000000000
  br i1 %145, label %152, label %146

146:                                              ; preds = %143
  %147 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.64) #64
  %148 = icmp eq ptr %147, null
  br i1 %148, label %149, label %152

149:                                              ; preds = %146
  %150 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %151 = getelementptr inbounds i8, ptr %0, i64 %150
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %151, ptr noundef nonnull align 1 dereferenceable(3) @.str.65, i64 3, i1 false)
  br label %152

152:                                              ; preds = %134, %143, %146, %149
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_format(ptr noundef readonly captures(none) %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef %0, double noundef %1)
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define internal noundef i32 @write_text(ptr noundef captures(none) %0, i64 noundef range(i64 -2147483647, 2147483648) %1, ptr noundef readonly captures(none) %2, ...) unnamed_addr #9 {
  %4 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef nonnull %4) #46
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  ret i32 %5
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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %28 = add i64 %27, %20
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %6 = icmp sgt i64 %0, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  store i8 0, ptr %5, align 16, !tbaa !19
  br label %106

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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #64
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !58

26:                                               ; preds = %8
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %8, %26
  %29 = phi ptr [ %27, %26 ], [ %5, %8 ]
  br label %32

30:                                               ; preds = %101
  store i8 0, ptr %103, align 1, !tbaa !19
  %31 = icmp eq ptr %29, %5
  br i1 %31, label %106, label %114

32:                                               ; preds = %28, %101
  %33 = phi i64 [ %104, %101 ], [ 0, %28 ]
  %34 = phi ptr [ %103, %101 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 %33
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = getelementptr inbounds nuw i64, ptr %2, i64 %33
  switch i8 %36, label %97 [
    i8 105, label %38
    i8 102, label %94
  ]

38:                                               ; preds = %32
  %39 = load i64, ptr %37, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %40 = call i64 @llvm.abs.i64(i64 %39, i1 false)
  br label %41

41:                                               ; preds = %41, %38
  %42 = phi i64 [ 0, %38 ], [ %47, %41 ]
  %43 = phi i64 [ %40, %38 ], [ %49, %41 ]
  %44 = urem i64 %43, 10
  %45 = trunc nuw nsw i64 %44 to i8
  %46 = or disjoint i8 %45, 48
  %47 = add i64 %42, 1
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 %42
  store i8 %46, ptr %48, align 1, !tbaa !19
  %49 = udiv i64 %43, 10
  %50 = icmp ult i64 %43, 10
  br i1 %50, label %51, label %41, !llvm.loop !49

51:                                               ; preds = %41
  %52 = icmp slt i64 %39, 0
  br i1 %52, label %53, label %54

53:                                               ; preds = %51
  store i8 45, ptr %34, align 1, !tbaa !19
  br label %54

54:                                               ; preds = %53, %51
  %55 = phi i64 [ 1, %53 ], [ 0, %51 ]
  %56 = icmp eq i64 %47, 0
  br i1 %56, label %92, label %57

57:                                               ; preds = %54
  %58 = icmp ult i64 %47, 32
  br i1 %58, label %80, label %59

59:                                               ; preds = %57
  %60 = and i64 %47, -32
  %61 = or disjoint i64 %55, %60
  %62 = and i64 %47, 31
  %63 = getelementptr inbounds nuw i8, ptr %34, i64 %55
  br label %64

64:                                               ; preds = %64, %59
  %65 = phi i64 [ 0, %59 ], [ %76, %64 ]
  %66 = sub i64 %42, %65
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 %66
  %68 = getelementptr inbounds i8, ptr %67, i64 -15
  %69 = getelementptr inbounds i8, ptr %67, i64 -31
  %70 = load <16 x i8>, ptr %68, align 1, !tbaa !19
  %71 = load <16 x i8>, ptr %69, align 1, !tbaa !19
  %72 = shufflevector <16 x i8> %70, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %73 = shufflevector <16 x i8> %71, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %74 = getelementptr inbounds nuw i8, ptr %63, i64 %65
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  store <16 x i8> %72, ptr %74, align 1, !tbaa !19
  store <16 x i8> %73, ptr %75, align 1, !tbaa !19
  %76 = add nuw i64 %65, 32
  %77 = icmp eq i64 %76, %60
  br i1 %77, label %78, label %64, !llvm.loop !59

78:                                               ; preds = %64
  %79 = icmp eq i64 %47, %60
  br i1 %79, label %92, label %80

80:                                               ; preds = %57, %78
  %81 = phi i64 [ %55, %57 ], [ %61, %78 ]
  %82 = phi i64 [ %47, %57 ], [ %62, %78 ]
  br label %83

83:                                               ; preds = %80, %83
  %84 = phi i64 [ %89, %83 ], [ %81, %80 ]
  %85 = phi i64 [ %86, %83 ], [ %82, %80 ]
  %86 = add i64 %85, -1
  %87 = getelementptr inbounds nuw i8, ptr %4, i64 %86
  %88 = load i8, ptr %87, align 1, !tbaa !19
  %89 = add i64 %84, 1
  %90 = getelementptr inbounds nuw i8, ptr %34, i64 %84
  store i8 %88, ptr %90, align 1, !tbaa !19
  %91 = icmp eq i64 %86, 0
  br i1 %91, label %92, label %83, !llvm.loop !60

92:                                               ; preds = %83, %78, %54
  %93 = phi i64 [ %55, %54 ], [ %61, %78 ], [ %89, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %101

94:                                               ; preds = %32
  %95 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %95)
  %96 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #64
  br label %101

97:                                               ; preds = %32
  %98 = load i64, ptr %37, align 8, !tbaa !20
  %99 = inttoptr i64 %98 to ptr
  %100 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %99) #64
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %99, i64 %100, i1 false)
  br label %101

101:                                              ; preds = %92, %97, %94
  %102 = phi i64 [ %93, %92 ], [ %100, %97 ], [ %96, %94 ]
  %103 = getelementptr inbounds nuw i8, ptr %34, i64 %102
  %104 = add nuw nsw i64 %33, 1
  %105 = icmp eq i64 %104, %0
  br i1 %105, label %30, label %32, !llvm.loop !61

106:                                              ; preds = %7, %30
  %107 = phi ptr [ %5, %7 ], [ %103, %30 ]
  %108 = ptrtoint ptr %107 to i64
  %109 = ptrtoint ptr %5 to i64
  %110 = sub i64 %108, %109
  %111 = add i64 %110, 1
  %112 = call fastcc ptr @rt_alloc(i64 noundef %111, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %112, ptr nonnull readonly align 16 %5, i64 %110, i1 false)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 %110
  store i8 0, ptr %113, align 1, !tbaa !19
  br label %114

114:                                              ; preds = %30, %106
  %115 = phi ptr [ %112, %106 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  ret ptr %115
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %51

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #60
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
  br i1 %31, label %32, label %24, !llvm.loop !62

32:                                               ; preds = %24, %19
  %33 = getelementptr inbounds nuw i8, ptr %14, i64 %12
  store i8 0, ptr %33, align 1, !tbaa !19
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
  br i1 %50, label %19, label %34, !llvm.loop !64

51:                                               ; preds = %2, %32
  %52 = phi ptr [ %14, %32 ], [ @.str.10, %2 ]
  ret ptr %52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret i64 %13
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %15, i32 noundef %2) #60
  unreachable

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %23 = load i8, ptr %22, align 8, !tbaa !75, !range !44, !noundef !76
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %64, ptr noundef nonnull readonly align 1 dereferenceable(1) %49, i64 %62, i1 false)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 %62
  store i8 0, ptr %65, align 1, !tbaa !19
  br label %66

66:                                               ; preds = %51, %59
  %67 = phi ptr [ %53, %51 ], [ %64, %59 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  ret ptr %67
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Known, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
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
  %31 = load i8, ptr %30, align 8, !tbaa !75, !range !44, !noundef !76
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr readonly align 1 %36, i64 %34, i1 false)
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %84, ptr nonnull readonly align 1 %63, i64 %82, i1 false)
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 %82
  store i8 0, ptr %85, align 1, !tbaa !19
  br label %86

86:                                               ; preds = %37, %41, %13, %78
  %87 = phi ptr [ %84, %78 ], [ @.str.10, %13 ], [ %40, %37 ], [ %43, %41 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #64
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #64
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp ne ptr %15, null
  %17 = zext i1 %16 to i64
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_digit(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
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
  br i1 %12, label %13, label %4, !llvm.loop !82

13:                                               ; preds = %9, %4, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %9 ], [ 0, %4 ]
  ret i64 %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_letter(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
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
  br i1 %15, label %16, label %4, !llvm.loop !83

16:                                               ; preds = %4, %12, %1
  %17 = phi i64 [ 0, %1 ], [ 1, %12 ], [ 0, %4 ]
  ret i64 %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_is_space(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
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
  br label %4, !llvm.loop !84

13:                                               ; preds = %4, %7, %1
  %14 = phi i64 [ 0, %1 ], [ 1, %4 ], [ 0, %7 ]
  ret i64 %14
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #64
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #64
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
define internal ptr @rt_before(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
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
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #64
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #64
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr nonnull readonly align 1 %0, i64 %20, i1 false)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %20
  store i8 0, ptr %23, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %14, %17
  %25 = phi ptr [ %22, %17 ], [ %0, %14 ]
  ret ptr %25
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_after(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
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
  %11 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %0, i32 noundef %4) #64
  br label %14

12:                                               ; preds = %6, %2
  %13 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %0, ptr noundef nonnull readonly dereferenceable(1) %1) #64
  br label %14

14:                                               ; preds = %10, %12
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = icmp eq ptr %15, null
  br i1 %16, label %24, label %17

17:                                               ; preds = %14
  %18 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 %18
  %20 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #64
  %21 = add i64 %20, 1
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr nonnull readonly align 1 %19, i64 %20, i1 false)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %20
  store i8 0, ptr %23, align 1, !tbaa !19
  br label %24

24:                                               ; preds = %14, %17
  %25 = phi ptr [ %22, %17 ], [ @.str.10, %14 ]
  ret ptr %25
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_find(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = ptrtoint ptr %0 to i64
  %4 = alloca %struct.Known, align 8
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
  %6 = ptrtoint ptr %5 to i64
  %7 = icmp eq ptr %5, null
  br i1 %7, label %62, label %8

8:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %9 = lshr i64 %3, 4
  %10 = and i64 %9, 15
  %11 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %10
  %12 = load ptr, ptr %11, align 8, !tbaa !65, !noalias !85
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
  %18 = load i8, ptr %17, align 8, !tbaa !75, !range !44, !noundef !76
  %19 = trunc nuw i8 %18 to i1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  %34 = load <2 x i8>, ptr %32, align 1, !tbaa !19
  %35 = load <2 x i8>, ptr %33, align 1, !tbaa !19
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
  %56 = load i8, ptr %55, align 1, !tbaa !19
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
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #64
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
  %19 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %14, i32 noundef %9) #64
  br label %22

20:                                               ; preds = %15, %12
  %21 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %14, ptr noundef nonnull readonly dereferenceable(1) %1) #64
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
  br label %12, !llvm.loop !90

30:                                               ; preds = %25
  %31 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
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
  %47 = tail call ptr @strchr(ptr noundef nonnull readonly dereferenceable(1) %38, i32 noundef %41) #64
  br label %50

48:                                               ; preds = %43, %37
  %49 = tail call ptr @strstr(ptr noundef nonnull readonly dereferenceable(1) %38, ptr noundef nonnull readonly dereferenceable(1) %1) #64
  br label %50

50:                                               ; preds = %46, %48
  %51 = phi ptr [ %47, %46 ], [ %49, %48 ]
  %52 = icmp eq ptr %51, null
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) %38) #46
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
  br label %37, !llvm.loop !91

62:                                               ; preds = %25, %3, %53
  %63 = phi ptr [ %36, %53 ], [ %0, %3 ], [ %0, %25 ]
  ret ptr %63
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #21

; Function Attrs: nounwind uwtable
define internal ptr @rt_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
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
  br label %2, !llvm.loop !92

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #64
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
  br i1 %17, label %18, label %10, !llvm.loop !93

18:                                               ; preds = %15, %10, %7
  %19 = phi i64 [ 0, %7 ], [ %11, %10 ], [ 0, %15 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr nonnull readonly align 1 %3, i64 %19, i1 false)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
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
  br i1 %18, label %19, label %8, !llvm.loop !94

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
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
  br i1 %18, label %19, label %8, !llvm.loop !94

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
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
  br i1 %35, label %8, label %9, !llvm.loop !95
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = tail call ptr @__errno_location() #65
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10) #46
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4, !tbaa !6
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %8
  %12 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.11) #64
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %19, label %16

16:                                               ; preds = %11, %8, %2
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %18 = tail call ptr @rt_join(ptr noundef %17, ptr noundef nonnull @.str.12)
  tail call void @rt_fail(ptr noundef %18, i32 noundef %1) #60
  unreachable

19:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret i64 %5
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #22

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #23

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #46
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.11) #64
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.13)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #60
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret double %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #23

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #60
  unreachable

6:                                                ; preds = %2
  %7 = fptosi double %0 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_order(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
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
  tail call fastcc void @out_of_memory() #60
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
  store i64 %1, ptr %17, align 8, !tbaa !96
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !99
  br label %26

19:                                               ; preds = %5
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !96
  %22 = icmp eq i64 %0, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %24)
  store ptr %25, ptr %20, align 8, !tbaa !99
  br label %26

26:                                               ; preds = %19, %23, %14
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %0, ptr %28, align 8, !tbaa !100
  ret ptr %27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #25 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !101
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = load ptr, ptr %0, align 8, !tbaa !99
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !20
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_int(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = load ptr, ptr %0, align 8, !tbaa !99
  switch i64 %4, label %14 [
    i64 2, label %6
    i64 3, label %10
  ], !prof !102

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
define internal range(i64 0, 256) i64 @rt_item_bool(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = load ptr, ptr %0, align 8, !tbaa !99
  %4 = getelementptr inbounds i8, ptr %3, i64 %1
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = zext i8 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item_text(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = icmp eq i64 %4, 4
  %6 = load ptr, ptr %0, align 8, !tbaa !99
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
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #60
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !99
  %13 = getelementptr inbounds i64, ptr %12, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_int(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #60
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !96
  %14 = load ptr, ptr %0, align 8, !tbaa !99
  switch i64 %13, label %23 [
    i64 2, label %15
    i64 3, label %19
  ], !prof !102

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
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #60
  unreachable

11:                                               ; preds = %3
  %12 = load ptr, ptr %0, align 8, !tbaa !99
  %13 = getelementptr inbounds i8, ptr %12, i64 %8
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = zext i8 %14 to i64
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get_text(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #60
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !96
  %14 = icmp eq i64 %13, 4
  %15 = load ptr, ptr %0, align 8, !tbaa !99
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
  %6 = load i64, ptr %5, align 8, !tbaa !101
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #60
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !99
  %14 = getelementptr inbounds i64, ptr %13, i64 %9
  store i64 %2, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_int(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !101
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #60
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !96
  %15 = icmp eq i64 %14, 2
  %16 = add i64 %2, 2147483648
  %17 = icmp ult i64 %16, 4294967296
  %18 = and i1 %17, %15
  br i1 %18, label %19, label %23, !prof !103

19:                                               ; preds = %12
  %20 = trunc nsw i64 %2 to i32
  %21 = load ptr, ptr %0, align 8, !tbaa !99
  %22 = getelementptr inbounds i32, ptr %21, i64 %9
  store i32 %20, ptr %22, align 4, !tbaa !6
  br label %29

23:                                               ; preds = %12
  %24 = icmp eq i64 %14, 0
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = load ptr, ptr %0, align 8, !tbaa !99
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
  %5 = load i64, ptr %4, align 8, !tbaa !96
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
  %22 = load i64, ptr %4, align 8, !tbaa !96
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %27

24:                                               ; preds = %3, %21
  %25 = load ptr, ptr %0, align 8, !tbaa !99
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
  %31 = load ptr, ptr %0, align 8, !tbaa !99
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
  %40 = load ptr, ptr %0, align 8, !tbaa !99
  %41 = getelementptr inbounds i8, ptr %40, i64 %1
  store i8 %39, ptr %41, align 1, !tbaa !19
  br label %42

42:                                               ; preds = %24, %29, %38
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_bool(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !101
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #60
  unreachable

12:                                               ; preds = %4
  %13 = load ptr, ptr %0, align 8, !tbaa !99
  %14 = trunc i64 %2 to i8
  %15 = getelementptr inbounds i8, ptr %13, i64 %9
  store i8 %14, ptr %15, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_set_text(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !101
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %6, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %6
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %6, i32 noundef %3) #60
  unreachable

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !96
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
  %31 = load i64, ptr %13, align 8, !tbaa !96
  %32 = icmp ult i64 %31, 2
  br i1 %32, label %33, label %36

33:                                               ; preds = %12, %30
  %34 = load ptr, ptr %0, align 8, !tbaa !99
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
  %40 = load ptr, ptr %0, align 8, !tbaa !99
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
  %49 = load ptr, ptr %0, align 8, !tbaa !99
  %50 = getelementptr inbounds i8, ptr %49, i64 %9
  store i8 %48, ptr %50, align 1, !tbaa !19
  br label %51

51:                                               ; preds = %33, %38, %47
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @widen(ptr noundef captures(address) %0, i64 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = icmp eq i64 %4, 4
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = select i1 %7, i64 2, i64 0
  %9 = select i1 %5, i64 1, i64 %8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i64, ptr %10, align 8, !tbaa !100
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %12, i64 4, i64 %11
  tail call fastcc void @move_items(ptr noundef %0, i64 noundef %13, i64 noundef %9)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !100
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %3, align 8, !tbaa !101
  br label %10

10:                                               ; preds = %8, %2
  %11 = phi i64 [ %9, %8 ], [ %4, %2 ]
  %12 = load ptr, ptr %0, align 8, !tbaa !99
  %13 = add i64 %11, 1
  store i64 %13, ptr %3, align 8, !tbaa !101
  %14 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(address) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !100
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
  %15 = load i64, ptr %14, align 8, !tbaa !96
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %13, i64 noundef %15)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_int(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = icmp eq i64 %4, 2
  %6 = add i64 %1, 2147483648
  %7 = icmp ult i64 %6, 4294967296
  %8 = and i1 %7, %5
  br i1 %8, label %9, label %20, !prof !104

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !101
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !100
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %32, !prof !103

15:                                               ; preds = %9
  %16 = trunc nsw i64 %1 to i32
  %17 = load ptr, ptr %0, align 8, !tbaa !99
  %18 = add nuw i64 %11, 1
  store i64 %18, ptr %10, align 8, !tbaa !101
  %19 = getelementptr inbounds nuw i32, ptr %17, i64 %11
  store i32 %16, ptr %19, align 4, !tbaa !6
  br label %33

20:                                               ; preds = %2
  %21 = icmp eq i64 %4, 0
  br i1 %21, label %22, label %32

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !101
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %26 = load i64, ptr %25, align 8, !tbaa !100
  %27 = icmp ult i64 %24, %26
  br i1 %27, label %28, label %32

28:                                               ; preds = %22
  %29 = load ptr, ptr %0, align 8, !tbaa !99
  %30 = add nuw i64 %24, 1
  store i64 %30, ptr %23, align 8, !tbaa !101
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
  %5 = load i64, ptr %4, align 8, !tbaa !96
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %7, label %18

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !101
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %11, label %36

11:                                               ; preds = %7
  %12 = load ptr, ptr %0, align 8, !tbaa !99
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  tail call fastcc void @give_back(ptr noundef %12)
  br label %16

16:                                               ; preds = %15, %11
  store ptr null, ptr %0, align 8, !tbaa !99
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %17, align 8, !tbaa !100
  store i64 %2, ptr %4, align 8, !tbaa !96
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
  %38 = load i64, ptr %37, align 8, !tbaa !101
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %40 = load i64, ptr %39, align 8, !tbaa !100
  %41 = icmp eq i64 %38, %40
  br i1 %41, label %42, label %44

42:                                               ; preds = %36
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %43 = load i64, ptr %37, align 8, !tbaa !101
  br label %44

44:                                               ; preds = %42, %36
  %45 = phi i64 [ %43, %42 ], [ %38, %36 ]
  %46 = load i64, ptr %4, align 8, !tbaa !96
  %47 = icmp ult i64 %46, 2
  br i1 %47, label %48, label %51

48:                                               ; preds = %44
  %49 = load ptr, ptr %0, align 8, !tbaa !99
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
  %54 = load ptr, ptr %0, align 8, !tbaa !99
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
  %63 = load ptr, ptr %0, align 8, !tbaa !99
  %64 = getelementptr inbounds i8, ptr %63, i64 %45
  store i8 %62, ptr %64, align 1, !tbaa !19
  %65 = load i64, ptr %37, align 8, !tbaa !101
  br label %66

66:                                               ; preds = %48, %52, %61
  %67 = phi i64 [ %45, %48 ], [ %45, %52 ], [ %65, %61 ]
  %68 = add i64 %67, 1
  store i64 %68, ptr %37, align 8, !tbaa !101
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_bool(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !101
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !99
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !99
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %16, align 8, !tbaa !100
  store i64 3, ptr %3, align 8, !tbaa !96
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !101
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !100
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !101
  br label %25

25:                                               ; preds = %23, %17
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = trunc i64 %1 to i8
  %28 = load ptr, ptr %0, align 8, !tbaa !99
  %29 = add i64 %26, 1
  store i64 %29, ptr %18, align 8, !tbaa !101
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 %26
  store i8 %27, ptr %30, align 1, !tbaa !19
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_decimal(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
  %5 = icmp eq i64 %4, 1
  br i1 %5, label %6, label %17

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !101
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !99
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = icmp eq ptr %11, %12
  br i1 %13, label %15, label %14

14:                                               ; preds = %10
  tail call fastcc void @give_back(ptr noundef %11)
  br label %15

15:                                               ; preds = %14, %10
  store ptr null, ptr %0, align 8, !tbaa !99
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %16, i8 0, i64 16, i1 false)
  br label %17

17:                                               ; preds = %2, %6, %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !101
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !100
  %22 = icmp eq i64 %19, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %17
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %24 = load i64, ptr %18, align 8, !tbaa !101
  br label %25

25:                                               ; preds = %17, %23
  %26 = phi i64 [ %24, %23 ], [ %19, %17 ]
  %27 = load ptr, ptr %0, align 8, !tbaa !99
  %28 = add i64 %26, 1
  store i64 %28, ptr %18, align 8, !tbaa !101
  %29 = getelementptr inbounds nuw i64, ptr %27, i64 %26
  store i64 %1, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_text(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !96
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
  %17 = load i64, ptr %16, align 8, !tbaa !101
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load i64, ptr %18, align 8, !tbaa !100
  %20 = icmp eq i64 %17, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %22 = load i64, ptr %16, align 8, !tbaa !101
  br label %23

23:                                               ; preds = %21, %15
  %24 = phi i64 [ %22, %21 ], [ %17, %15 ]
  %25 = load i64, ptr %3, align 8, !tbaa !96
  %26 = icmp ult i64 %25, 2
  br i1 %26, label %27, label %30

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8, !tbaa !99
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
  %33 = load ptr, ptr %0, align 8, !tbaa !99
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
  %41 = load ptr, ptr %0, align 8, !tbaa !99
  %42 = getelementptr inbounds i8, ptr %41, i64 %24
  store i8 %40, ptr %42, align 1, !tbaa !19
  %43 = load i64, ptr %16, align 8, !tbaa !101
  br label %44

44:                                               ; preds = %27, %31, %39
  %45 = phi i64 [ %24, %27 ], [ %24, %31 ], [ %43, %39 ]
  %46 = add i64 %45, 1
  store i64 %46, ptr %16, align 8, !tbaa !101
  br label %60

47:                                               ; preds = %2
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %49 = load i64, ptr %48, align 8, !tbaa !101
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %51 = load i64, ptr %50, align 8, !tbaa !100
  %52 = icmp eq i64 %49, %51
  br i1 %52, label %53, label %55

53:                                               ; preds = %47
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %54 = load i64, ptr %48, align 8, !tbaa !101
  br label %55

55:                                               ; preds = %47, %53
  %56 = phi i64 [ %54, %53 ], [ %49, %47 ]
  %57 = load ptr, ptr %0, align 8, !tbaa !99
  %58 = add i64 %56, 1
  store i64 %58, ptr %48, align 8, !tbaa !101
  %59 = getelementptr inbounds nuw i64, ptr %57, i64 %56
  store i64 %1, ptr %59, align 8, !tbaa !20
  br label %60

60:                                               ; preds = %55, %44
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !101
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %129, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !96
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !96
  %13 = icmp eq i64 %12, 1
  %14 = icmp eq i64 %4, 0
  %15 = select i1 %13, i1 %14, i1 false
  br i1 %15, label %16, label %24

16:                                               ; preds = %8
  %17 = load ptr, ptr %0, align 8, !tbaa !99
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %19 = icmp eq ptr %17, %18
  br i1 %19, label %21, label %20

20:                                               ; preds = %16
  tail call fastcc void @give_back(ptr noundef %17)
  br label %21

21:                                               ; preds = %20, %16
  store ptr null, ptr %0, align 8, !tbaa !99
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %22, align 8, !tbaa !100
  store i64 %10, ptr %11, align 8, !tbaa !96
  %23 = load i64, ptr %9, align 8, !tbaa !96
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
  %35 = load i64, ptr %34, align 8, !tbaa !100
  %36 = icmp sgt i64 %33, %35
  br i1 %36, label %37, label %41

37:                                               ; preds = %32
  %38 = shl nsw i64 %35, 1
  %39 = tail call i64 @llvm.smax.i64(i64 %33, i64 %38)
  tail call fastcc void @move_items(ptr noundef nonnull %0, i64 noundef %39, i64 noundef %25)
  %40 = load i64, ptr %11, align 8, !tbaa !96
  br label %41

41:                                               ; preds = %37, %32
  %42 = phi i64 [ %40, %37 ], [ %25, %32 ]
  %43 = icmp ult i64 %42, 2
  %44 = icmp eq i64 %42, 2
  %45 = load ptr, ptr %0, align 8, !tbaa !99
  %46 = select i1 %44, i64 2, i64 0
  %47 = select i1 %43, i64 3, i64 %46
  %48 = shl i64 %4, %47
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 %48
  %50 = load ptr, ptr %1, align 8, !tbaa !99
  %51 = shl i64 %6, %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %49, ptr align 1 %50, i64 %51, i1 false)
  %52 = load i64, ptr %3, align 8, !tbaa !101
  %53 = add i64 %52, %6
  store i64 %53, ptr %3, align 8, !tbaa !101
  br label %129

54:                                               ; preds = %30, %124
  %55 = phi i64 [ 0, %30 ], [ %127, %124 ]
  %56 = load i64, ptr %9, align 8, !tbaa !96
  %57 = icmp ult i64 %56, 2
  br i1 %57, label %58, label %62

58:                                               ; preds = %54
  %59 = load ptr, ptr %1, align 8, !tbaa !99
  %60 = getelementptr inbounds nuw i64, ptr %59, i64 %55
  %61 = load i64, ptr %60, align 8, !tbaa !20
  br label %77

62:                                               ; preds = %54
  %63 = icmp eq i64 %56, 2
  %64 = load ptr, ptr %1, align 8, !tbaa !99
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
  %79 = load i64, ptr %11, align 8, !tbaa !96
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
  %97 = load i64, ptr %3, align 8, !tbaa !101
  %98 = load i64, ptr %31, align 8, !tbaa !100
  %99 = icmp eq i64 %97, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %96
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %101 = load i64, ptr %3, align 8, !tbaa !101
  br label %102

102:                                              ; preds = %100, %96
  %103 = phi i64 [ %101, %100 ], [ %97, %96 ]
  %104 = load i64, ptr %11, align 8, !tbaa !96
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %0, align 8, !tbaa !99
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
  %112 = load ptr, ptr %0, align 8, !tbaa !99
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
  %121 = load ptr, ptr %0, align 8, !tbaa !99
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %3, align 8, !tbaa !101
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %3, align 8, !tbaa !101
  %127 = add nuw nsw i64 %55, 1
  %128 = icmp eq i64 %127, %6
  br i1 %128, label %129, label %54, !llvm.loop !105

129:                                              ; preds = %124, %28, %2, %41
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @move_items(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #6 {
  %4 = icmp sgt i64 %1, 576460752303423487
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call fastcc void @out_of_memory() #60
  unreachable

6:                                                ; preds = %3
  %7 = load ptr, ptr %0, align 8, !tbaa !99
  %8 = icmp ult i64 %2, 2
  %9 = icmp eq i64 %2, 2
  %10 = select i1 %9, i64 2, i64 0
  %11 = select i1 %8, i64 3, i64 %10
  %12 = shl i64 %1, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !101
  %15 = icmp eq ptr %7, null
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = icmp eq ptr %7, %16
  %18 = select i1 %15, i1 true, i1 %17
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !96
  %21 = icmp eq i64 %2, %20
  br i1 %21, label %22, label %32

22:                                               ; preds = %6
  %23 = shl i64 %14, %11
  %24 = icmp eq i64 %2, 1
  br i1 %18, label %28, label %25

25:                                               ; preds = %22
  %26 = tail call fastcc ptr @enlarge(ptr noundef %7, i64 noundef %23, i64 noundef %12, i1 noundef zeroext %24)
  store ptr %26, ptr %0, align 8, !tbaa !99
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %27, align 8, !tbaa !100
  br label %87

28:                                               ; preds = %22
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %24)
  store ptr %29, ptr %0, align 8, !tbaa !99
  %30 = icmp eq i64 %23, 0
  br i1 %30, label %81, label %31

31:                                               ; preds = %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %29, ptr align 1 %7, i64 %23, i1 false)
  br label %81

32:                                               ; preds = %6
  %33 = icmp eq i64 %2, 1
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %12, i1 noundef zeroext %33)
  store ptr %34, ptr %0, align 8, !tbaa !99
  store i64 %2, ptr %19, align 8, !tbaa !96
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
  %59 = load i64, ptr %19, align 8, !tbaa !96
  %60 = icmp ult i64 %59, 2
  br i1 %60, label %61, label %64

61:                                               ; preds = %57
  %62 = load ptr, ptr %0, align 8, !tbaa !99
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
  %67 = load ptr, ptr %0, align 8, !tbaa !99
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
  %76 = load ptr, ptr %0, align 8, !tbaa !99
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 %41
  store i8 %75, ptr %77, align 1, !tbaa !19
  br label %78

78:                                               ; preds = %61, %65, %74
  %79 = add nuw nsw i64 %41, 1
  %80 = icmp eq i64 %79, %14
  br i1 %80, label %83, label %40, !llvm.loop !106

81:                                               ; preds = %28, %31
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %82, align 8, !tbaa !100
  br label %91

83:                                               ; preds = %78, %32
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %1, ptr %84, align 8, !tbaa !100
  br i1 %18, label %91, label %85

85:                                               ; preds = %83
  %86 = load ptr, ptr %0, align 8, !tbaa !99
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
  %6 = load i64, ptr %5, align 8, !tbaa !96
  %7 = icmp eq i64 %6, 1
  br i1 %7, label %8, label %19

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !101
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load ptr, ptr %0, align 8, !tbaa !99
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  tail call fastcc void @give_back(ptr noundef %13)
  br label %17

17:                                               ; preds = %16, %12
  store ptr null, ptr %0, align 8, !tbaa !99
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %18, align 8, !tbaa !100
  store i64 %3, ptr %5, align 8, !tbaa !96
  br label %19

19:                                               ; preds = %4, %8, %17
  %20 = phi i64 [ %6, %4 ], [ 1, %8 ], [ %3, %17 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = load i64, ptr %21, align 8, !tbaa !101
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
  %45 = load i64, ptr %21, align 8, !tbaa !101
  br label %46

46:                                               ; preds = %44, %41, %37, %31, %19
  %47 = phi i64 [ %45, %44 ], [ %22, %41 ], [ %22, %37 ], [ %22, %31 ], [ %22, %19 ]
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i64, ptr %48, align 8, !tbaa !100
  %50 = icmp eq i64 %47, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %46
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %52 = load i64, ptr %21, align 8, !tbaa !101
  br label %53

53:                                               ; preds = %51, %46
  %54 = phi i64 [ %52, %51 ], [ %47, %46 ]
  %55 = load i64, ptr %5, align 8, !tbaa !96
  %56 = icmp ult i64 %55, 2
  br i1 %56, label %57, label %60

57:                                               ; preds = %53
  %58 = load ptr, ptr %0, align 8, !tbaa !99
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
  %63 = load ptr, ptr %0, align 8, !tbaa !99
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
  %72 = load ptr, ptr %0, align 8, !tbaa !99
  %73 = getelementptr inbounds i8, ptr %72, i64 %54
  store i8 %71, ptr %73, align 1, !tbaa !19
  %74 = load i64, ptr %21, align 8, !tbaa !101
  %75 = load i64, ptr %5, align 8, !tbaa !96
  %76 = load ptr, ptr %0, align 8, !tbaa !99
  br label %77

77:                                               ; preds = %57, %61, %70
  %78 = phi ptr [ %58, %57 ], [ %63, %61 ], [ %76, %70 ]
  %79 = phi i64 [ %55, %57 ], [ 2, %61 ], [ %75, %70 ]
  %80 = phi i64 [ %54, %57 ], [ %54, %61 ], [ %74, %70 ]
  %81 = add i64 %80, 1
  store i64 %81, ptr %21, align 8, !tbaa !101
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
  %93 = load i64, ptr %5, align 8, !tbaa !96
  %94 = icmp ult i64 %93, 2
  br i1 %94, label %95, label %98

95:                                               ; preds = %77
  %96 = load ptr, ptr %0, align 8, !tbaa !99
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
  %101 = load ptr, ptr %0, align 8, !tbaa !99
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
  %110 = load ptr, ptr %0, align 8, !tbaa !99
  %111 = getelementptr inbounds i8, ptr %110, i64 %28
  store i8 %109, ptr %111, align 1, !tbaa !19
  br label %112

112:                                              ; preds = %95, %99, %108
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #15

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp slt i64 %1, 0
  %7 = select i1 %6, i64 %5, i64 0
  %8 = add nsw i64 %7, %1
  %9 = icmp ult i64 %8, %5
  br i1 %9, label %11, label %10

10:                                               ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %2) #60
  unreachable

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !96
  %14 = icmp ult i64 %13, 2
  br i1 %14, label %15, label %19

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8, !tbaa !99
  %17 = getelementptr inbounds i64, ptr %16, i64 %8
  %18 = load i64, ptr %17, align 8, !tbaa !20
  br label %34

19:                                               ; preds = %11
  %20 = icmp eq i64 %13, 2
  %21 = load ptr, ptr %0, align 8, !tbaa !99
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
  store i64 %37, ptr %4, align 8, !tbaa !101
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
  %48 = load i64, ptr %12, align 8, !tbaa !96
  %49 = icmp eq i64 %48, 1
  br i1 %49, label %50, label %54

50:                                               ; preds = %34
  %51 = load ptr, ptr %0, align 8, !tbaa !99
  %52 = load i64, ptr %4, align 8, !tbaa !101
  %53 = getelementptr inbounds nuw i64, ptr %51, i64 %52
  store i64 0, ptr %53, align 8, !tbaa !20
  br label %54

54:                                               ; preds = %50, %34
  ret i64 %36
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !101
  %9 = load ptr, ptr %0, align 8, !tbaa !99
  %10 = getelementptr inbounds i64, ptr %9, i64 %8
  %11 = load i64, ptr %10, align 8, !tbaa !20
  store i64 0, ptr %10, align 8, !tbaa !20
  ret i64 %11
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_int(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !101
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !96
  %11 = load ptr, ptr %0, align 8, !tbaa !99
  switch i64 %10, label %20 [
    i64 2, label %12
    i64 3, label %16
  ], !prof !102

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
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !101
  %9 = load ptr, ptr %0, align 8, !tbaa !99
  %10 = getelementptr inbounds i8, ptr %9, i64 %8
  %11 = load i8, ptr %10, align 1, !tbaa !19
  %12 = zext i8 %11 to i64
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_remove_last_text(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @no_item(i64 noundef -1, i64 noundef 0, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = add i64 %4, -1
  store i64 %8, ptr %3, align 8, !tbaa !101
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !96
  %11 = icmp eq i64 %10, 4
  %12 = load ptr, ptr %0, align 8, !tbaa !99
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
  %5 = load i64, ptr %4, align 8, !tbaa !101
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
  %22 = load i64, ptr %21, align 8, !tbaa !96
  %23 = icmp sgt i64 %20, 576460752303423487
  br i1 %23, label %24, label %25

24:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #60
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
  store i64 %22, ptr %36, align 8, !tbaa !96
  br i1 %18, label %39, label %37

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 0, ptr %38, align 8, !tbaa !100
  br label %61

39:                                               ; preds = %34
  %40 = icmp eq i64 %22, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef zeroext %40)
  store ptr %41, ptr %35, align 8, !tbaa !99
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 %19, ptr %42, align 8, !tbaa !100
  br label %49

43:                                               ; preds = %25
  %44 = add nuw nsw i64 %30, 32
  %45 = tail call fastcc ptr @rt_alloc(i64 noundef %44, i1 noundef zeroext true)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  store i64 %22, ptr %46, align 8, !tbaa !96
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 32
  store ptr %47, ptr %45, align 8, !tbaa !99
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %20, ptr %48, align 8, !tbaa !100
  br i1 %18, label %49, label %61

49:                                               ; preds = %39, %43
  %50 = phi ptr [ %35, %39 ], [ %45, %43 ]
  %51 = load i64, ptr %21, align 8, !tbaa !96
  %52 = icmp ult i64 %51, 2
  %53 = icmp eq i64 %51, 2
  %54 = load ptr, ptr %50, align 8, !tbaa !99
  %55 = load ptr, ptr %0, align 8, !tbaa !99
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
  store i64 %20, ptr %63, align 8, !tbaa !101
  ret ptr %62
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #27 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %77

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !96
  %10 = icmp ult i64 %9, 2
  %11 = icmp eq i64 %9, 2
  %12 = icmp eq i64 %9, 3
  %13 = bitcast i64 %1 to double
  %14 = inttoptr i64 %1 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %17 = load ptr, ptr %0, align 8, !tbaa !99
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
  br i1 %76, label %77, label %18, !llvm.loop !107

77:                                               ; preds = %74, %71, %37, %3
  %78 = phi i64 [ -1, %3 ], [ %19, %37 ], [ %19, %71 ], [ -1, %74 ]
  ret i64 %78
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [256 x i64], align 16
  %5 = alloca [4 x [256 x i64]], align 16
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !101
  %8 = and i64 %2, 4
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %9, i32 1, i32 -1
  %11 = and i64 %2, -5
  %12 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef 0, i64 noundef %7)
  %13 = icmp slt i64 %7, 2
  br i1 %13, label %1519, label %14

14:                                               ; preds = %3
  %15 = icmp eq ptr %0, %1
  br i1 %15, label %16, label %917

16:                                               ; preds = %14
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = load i64, ptr %17, align 8, !tbaa !96
  %19 = icmp ugt i64 %18, 2
  br i1 %19, label %349, label %20

20:                                               ; preds = %16
  %21 = icmp eq i64 %18, 2
  %22 = icmp samesign ugt i64 %7, 256
  %23 = and i1 %22, %21
  br i1 %23, label %24, label %524

24:                                               ; preds = %20
  %25 = load ptr, ptr %12, align 8, !tbaa !99
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(8192) %5, i8 0, i64 8192, i1 false)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 2048
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 4096
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 6144
  br label %41

29:                                               ; preds = %41
  %30 = shl i64 %7, 2
  %31 = tail call noalias ptr @malloc(i64 noundef %30) #66
  %32 = icmp eq ptr %31, null
  br i1 %32, label %40, label %33

33:                                               ; preds = %29
  %34 = load i32, ptr %25, align 4, !tbaa !6
  %35 = and i32 %34, 255
  %36 = zext nneg i32 %35 to i64
  %37 = getelementptr inbounds nuw i64, ptr %5, i64 %36
  %38 = load i64, ptr %37, align 8, !tbaa !20
  %39 = icmp eq i64 %38, %7
  br i1 %39, label %128, label %70

40:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #60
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
  br i1 %69, label %29, label %41, !llvm.loop !108

70:                                               ; preds = %33, %70
  %71 = phi i64 [ %88, %70 ], [ 0, %33 ]
  %72 = phi i64 [ %87, %70 ], [ 0, %33 ]
  %73 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %74 = load i64, ptr %73, align 16, !tbaa !20
  store i64 %72, ptr %73, align 16, !tbaa !20
  %75 = add nsw i64 %74, %72
  %76 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 8
  %78 = load i64, ptr %77, align 8, !tbaa !20
  store i64 %75, ptr %77, align 8, !tbaa !20
  %79 = add nsw i64 %78, %75
  %80 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %82 = load i64, ptr %81, align 16, !tbaa !20
  store i64 %79, ptr %81, align 16, !tbaa !20
  %83 = add nsw i64 %82, %79
  %84 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 24
  %86 = load i64, ptr %85, align 8, !tbaa !20
  store i64 %83, ptr %85, align 8, !tbaa !20
  %87 = add nsw i64 %86, %83
  %88 = add nuw nsw i64 %71, 4
  %89 = icmp eq i64 %88, 256
  br i1 %89, label %90, label %70, !llvm.loop !109

90:                                               ; preds = %70
  %91 = and i64 %7, 1
  %92 = and i64 %7, 9223372036854775806
  br label %93

93:                                               ; preds = %93, %90
  %94 = phi i64 [ 0, %90 ], [ %113, %93 ]
  %95 = phi i64 [ 0, %90 ], [ %114, %93 ]
  %96 = getelementptr inbounds nuw i32, ptr %25, i64 %94
  %97 = load i32, ptr %96, align 4, !tbaa !6
  %98 = and i32 %97, 255
  %99 = zext nneg i32 %98 to i64
  %100 = getelementptr inbounds nuw i64, ptr %5, i64 %99
  %101 = load i64, ptr %100, align 8, !tbaa !20
  %102 = add nsw i64 %101, 1
  store i64 %102, ptr %100, align 8, !tbaa !20
  %103 = getelementptr inbounds i32, ptr %31, i64 %101
  store i32 %97, ptr %103, align 4, !tbaa !6
  %104 = getelementptr inbounds nuw i32, ptr %25, i64 %94
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 4
  %106 = load i32, ptr %105, align 4, !tbaa !6
  %107 = and i32 %106, 255
  %108 = zext nneg i32 %107 to i64
  %109 = getelementptr inbounds nuw i64, ptr %5, i64 %108
  %110 = load i64, ptr %109, align 8, !tbaa !20
  %111 = add nsw i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !20
  %112 = getelementptr inbounds i32, ptr %31, i64 %110
  store i32 %106, ptr %112, align 4, !tbaa !6
  %113 = add nuw nsw i64 %94, 2
  %114 = add nuw nsw i64 %95, 2
  %115 = icmp eq i64 %114, %92
  br i1 %115, label %116, label %93, !llvm.loop !110

116:                                              ; preds = %93
  %117 = icmp eq i64 %91, 0
  br i1 %117, label %128, label %118

118:                                              ; preds = %116
  %119 = icmp ne i64 %91, 0
  tail call void @llvm.assume(i1 %119)
  %120 = getelementptr inbounds nuw i32, ptr %25, i64 %113
  %121 = load i32, ptr %120, align 4, !tbaa !6
  %122 = and i32 %121, 255
  %123 = zext nneg i32 %122 to i64
  %124 = getelementptr inbounds nuw i64, ptr %5, i64 %123
  %125 = load i64, ptr %124, align 8, !tbaa !20
  %126 = add nsw i64 %125, 1
  store i64 %126, ptr %124, align 8, !tbaa !20
  %127 = getelementptr inbounds i32, ptr %31, i64 %125
  store i32 %121, ptr %127, align 4, !tbaa !6
  br label %128

128:                                              ; preds = %118, %116, %33
  %129 = phi ptr [ %25, %33 ], [ %31, %116 ], [ %31, %118 ]
  %130 = phi ptr [ %31, %33 ], [ %25, %116 ], [ %25, %118 ]
  %131 = lshr i32 %34, 8
  %132 = and i32 %131, 255
  %133 = zext nneg i32 %132 to i64
  %134 = getelementptr inbounds nuw i64, ptr %26, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !20
  %136 = icmp eq i64 %135, %7
  br i1 %136, label %200, label %137

137:                                              ; preds = %128, %137
  %138 = phi i64 [ %155, %137 ], [ 0, %128 ]
  %139 = phi i64 [ %154, %137 ], [ 0, %128 ]
  %140 = getelementptr inbounds nuw i64, ptr %26, i64 %138
  %141 = load i64, ptr %140, align 16, !tbaa !20
  store i64 %139, ptr %140, align 16, !tbaa !20
  %142 = add nsw i64 %141, %139
  %143 = getelementptr inbounds nuw i64, ptr %26, i64 %138
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %145 = load i64, ptr %144, align 8, !tbaa !20
  store i64 %142, ptr %144, align 8, !tbaa !20
  %146 = add nsw i64 %145, %142
  %147 = getelementptr inbounds nuw i64, ptr %26, i64 %138
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load i64, ptr %148, align 16, !tbaa !20
  store i64 %146, ptr %148, align 16, !tbaa !20
  %150 = add nsw i64 %149, %146
  %151 = getelementptr inbounds nuw i64, ptr %26, i64 %138
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 24
  %153 = load i64, ptr %152, align 8, !tbaa !20
  store i64 %150, ptr %152, align 8, !tbaa !20
  %154 = add nsw i64 %153, %150
  %155 = add nuw nsw i64 %138, 4
  %156 = icmp eq i64 %155, 256
  br i1 %156, label %157, label %137, !llvm.loop !109

157:                                              ; preds = %137
  %158 = and i64 %7, 1
  %159 = and i64 %7, 9223372036854775806
  br label %160

160:                                              ; preds = %160, %157
  %161 = phi i64 [ 0, %157 ], [ %182, %160 ]
  %162 = phi i64 [ 0, %157 ], [ %183, %160 ]
  %163 = getelementptr inbounds nuw i32, ptr %129, i64 %161
  %164 = load i32, ptr %163, align 4, !tbaa !6
  %165 = lshr i32 %164, 8
  %166 = and i32 %165, 255
  %167 = zext nneg i32 %166 to i64
  %168 = getelementptr inbounds nuw i64, ptr %26, i64 %167
  %169 = load i64, ptr %168, align 8, !tbaa !20
  %170 = add nsw i64 %169, 1
  store i64 %170, ptr %168, align 8, !tbaa !20
  %171 = getelementptr inbounds i32, ptr %130, i64 %169
  store i32 %164, ptr %171, align 4, !tbaa !6
  %172 = getelementptr inbounds nuw i32, ptr %129, i64 %161
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 4
  %174 = load i32, ptr %173, align 4, !tbaa !6
  %175 = lshr i32 %174, 8
  %176 = and i32 %175, 255
  %177 = zext nneg i32 %176 to i64
  %178 = getelementptr inbounds nuw i64, ptr %26, i64 %177
  %179 = load i64, ptr %178, align 8, !tbaa !20
  %180 = add nsw i64 %179, 1
  store i64 %180, ptr %178, align 8, !tbaa !20
  %181 = getelementptr inbounds i32, ptr %130, i64 %179
  store i32 %174, ptr %181, align 4, !tbaa !6
  %182 = add nuw nsw i64 %161, 2
  %183 = add i64 %162, 2
  %184 = icmp eq i64 %183, %159
  br i1 %184, label %185, label %160, !llvm.loop !110

185:                                              ; preds = %160
  %186 = icmp eq i64 %158, 0
  br i1 %186, label %198, label %187

187:                                              ; preds = %185
  %188 = icmp ne i64 %158, 0
  tail call void @llvm.assume(i1 %188)
  %189 = getelementptr inbounds nuw i32, ptr %129, i64 %182
  %190 = load i32, ptr %189, align 4, !tbaa !6
  %191 = lshr i32 %190, 8
  %192 = and i32 %191, 255
  %193 = zext nneg i32 %192 to i64
  %194 = getelementptr inbounds nuw i64, ptr %26, i64 %193
  %195 = load i64, ptr %194, align 8, !tbaa !20
  %196 = add nsw i64 %195, 1
  store i64 %196, ptr %194, align 8, !tbaa !20
  %197 = getelementptr inbounds i32, ptr %130, i64 %195
  store i32 %190, ptr %197, align 4, !tbaa !6
  br label %198

198:                                              ; preds = %185, %187
  %199 = load i32, ptr %25, align 4, !tbaa !6
  br label %200

200:                                              ; preds = %198, %128
  %201 = phi i32 [ %199, %198 ], [ %34, %128 ]
  %202 = phi ptr [ %130, %198 ], [ %129, %128 ]
  %203 = phi ptr [ %129, %198 ], [ %130, %128 ]
  %204 = lshr i32 %201, 16
  %205 = and i32 %204, 255
  %206 = zext nneg i32 %205 to i64
  %207 = getelementptr inbounds nuw i64, ptr %27, i64 %206
  %208 = load i64, ptr %207, align 8, !tbaa !20
  %209 = icmp eq i64 %208, %7
  br i1 %209, label %273, label %210

210:                                              ; preds = %200, %210
  %211 = phi i64 [ %228, %210 ], [ 0, %200 ]
  %212 = phi i64 [ %227, %210 ], [ 0, %200 ]
  %213 = getelementptr inbounds nuw i64, ptr %27, i64 %211
  %214 = load i64, ptr %213, align 16, !tbaa !20
  store i64 %212, ptr %213, align 16, !tbaa !20
  %215 = add nsw i64 %214, %212
  %216 = getelementptr inbounds nuw i64, ptr %27, i64 %211
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 8
  %218 = load i64, ptr %217, align 8, !tbaa !20
  store i64 %215, ptr %217, align 8, !tbaa !20
  %219 = add nsw i64 %218, %215
  %220 = getelementptr inbounds nuw i64, ptr %27, i64 %211
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 16
  %222 = load i64, ptr %221, align 16, !tbaa !20
  store i64 %219, ptr %221, align 16, !tbaa !20
  %223 = add nsw i64 %222, %219
  %224 = getelementptr inbounds nuw i64, ptr %27, i64 %211
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 24
  %226 = load i64, ptr %225, align 8, !tbaa !20
  store i64 %223, ptr %225, align 8, !tbaa !20
  %227 = add nsw i64 %226, %223
  %228 = add nuw nsw i64 %211, 4
  %229 = icmp eq i64 %228, 256
  br i1 %229, label %230, label %210, !llvm.loop !109

230:                                              ; preds = %210
  %231 = and i64 %7, 1
  %232 = and i64 %7, 9223372036854775806
  br label %233

233:                                              ; preds = %233, %230
  %234 = phi i64 [ 0, %230 ], [ %255, %233 ]
  %235 = phi i64 [ 0, %230 ], [ %256, %233 ]
  %236 = getelementptr inbounds nuw i32, ptr %202, i64 %234
  %237 = load i32, ptr %236, align 4, !tbaa !6
  %238 = lshr i32 %237, 16
  %239 = and i32 %238, 255
  %240 = zext nneg i32 %239 to i64
  %241 = getelementptr inbounds nuw i64, ptr %27, i64 %240
  %242 = load i64, ptr %241, align 8, !tbaa !20
  %243 = add nsw i64 %242, 1
  store i64 %243, ptr %241, align 8, !tbaa !20
  %244 = getelementptr inbounds i32, ptr %203, i64 %242
  store i32 %237, ptr %244, align 4, !tbaa !6
  %245 = getelementptr inbounds nuw i32, ptr %202, i64 %234
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 4
  %247 = load i32, ptr %246, align 4, !tbaa !6
  %248 = lshr i32 %247, 16
  %249 = and i32 %248, 255
  %250 = zext nneg i32 %249 to i64
  %251 = getelementptr inbounds nuw i64, ptr %27, i64 %250
  %252 = load i64, ptr %251, align 8, !tbaa !20
  %253 = add nsw i64 %252, 1
  store i64 %253, ptr %251, align 8, !tbaa !20
  %254 = getelementptr inbounds i32, ptr %203, i64 %252
  store i32 %247, ptr %254, align 4, !tbaa !6
  %255 = add nuw nsw i64 %234, 2
  %256 = add i64 %235, 2
  %257 = icmp eq i64 %256, %232
  br i1 %257, label %258, label %233, !llvm.loop !110

258:                                              ; preds = %233
  %259 = icmp eq i64 %231, 0
  br i1 %259, label %271, label %260

260:                                              ; preds = %258
  %261 = icmp ne i64 %231, 0
  tail call void @llvm.assume(i1 %261)
  %262 = getelementptr inbounds nuw i32, ptr %202, i64 %255
  %263 = load i32, ptr %262, align 4, !tbaa !6
  %264 = lshr i32 %263, 16
  %265 = and i32 %264, 255
  %266 = zext nneg i32 %265 to i64
  %267 = getelementptr inbounds nuw i64, ptr %27, i64 %266
  %268 = load i64, ptr %267, align 8, !tbaa !20
  %269 = add nsw i64 %268, 1
  store i64 %269, ptr %267, align 8, !tbaa !20
  %270 = getelementptr inbounds i32, ptr %203, i64 %268
  store i32 %263, ptr %270, align 4, !tbaa !6
  br label %271

271:                                              ; preds = %258, %260
  %272 = load i32, ptr %25, align 4, !tbaa !6
  br label %273

273:                                              ; preds = %271, %200
  %274 = phi i32 [ %272, %271 ], [ %201, %200 ]
  %275 = phi ptr [ %203, %271 ], [ %202, %200 ]
  %276 = phi ptr [ %202, %271 ], [ %203, %200 ]
  %277 = lshr i32 %274, 24
  %278 = xor i32 %277, 128
  %279 = zext nneg i32 %278 to i64
  %280 = getelementptr inbounds nuw i64, ptr %28, i64 %279
  %281 = load i64, ptr %280, align 8, !tbaa !20
  %282 = icmp eq i64 %281, %7
  br i1 %282, label %344, label %283

283:                                              ; preds = %273, %283
  %284 = phi i64 [ %301, %283 ], [ 0, %273 ]
  %285 = phi i64 [ %300, %283 ], [ 0, %273 ]
  %286 = getelementptr inbounds nuw i64, ptr %28, i64 %284
  %287 = load i64, ptr %286, align 16, !tbaa !20
  store i64 %285, ptr %286, align 16, !tbaa !20
  %288 = add nsw i64 %287, %285
  %289 = getelementptr inbounds nuw i64, ptr %28, i64 %284
  %290 = getelementptr inbounds nuw i8, ptr %289, i64 8
  %291 = load i64, ptr %290, align 8, !tbaa !20
  store i64 %288, ptr %290, align 8, !tbaa !20
  %292 = add nsw i64 %291, %288
  %293 = getelementptr inbounds nuw i64, ptr %28, i64 %284
  %294 = getelementptr inbounds nuw i8, ptr %293, i64 16
  %295 = load i64, ptr %294, align 16, !tbaa !20
  store i64 %292, ptr %294, align 16, !tbaa !20
  %296 = add nsw i64 %295, %292
  %297 = getelementptr inbounds nuw i64, ptr %28, i64 %284
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 24
  %299 = load i64, ptr %298, align 8, !tbaa !20
  store i64 %296, ptr %298, align 8, !tbaa !20
  %300 = add nsw i64 %299, %296
  %301 = add nuw nsw i64 %284, 4
  %302 = icmp eq i64 %301, 256
  br i1 %302, label %303, label %283, !llvm.loop !109

303:                                              ; preds = %283
  %304 = and i64 %7, 1
  %305 = and i64 %7, 9223372036854775806
  br label %306

306:                                              ; preds = %306, %303
  %307 = phi i64 [ 0, %303 ], [ %328, %306 ]
  %308 = phi i64 [ 0, %303 ], [ %329, %306 ]
  %309 = getelementptr inbounds nuw i32, ptr %275, i64 %307
  %310 = load i32, ptr %309, align 4, !tbaa !6
  %311 = lshr i32 %310, 24
  %312 = xor i32 %311, 128
  %313 = zext nneg i32 %312 to i64
  %314 = getelementptr inbounds nuw i64, ptr %28, i64 %313
  %315 = load i64, ptr %314, align 8, !tbaa !20
  %316 = add nsw i64 %315, 1
  store i64 %316, ptr %314, align 8, !tbaa !20
  %317 = getelementptr inbounds i32, ptr %276, i64 %315
  store i32 %310, ptr %317, align 4, !tbaa !6
  %318 = getelementptr inbounds nuw i32, ptr %275, i64 %307
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 4
  %320 = load i32, ptr %319, align 4, !tbaa !6
  %321 = lshr i32 %320, 24
  %322 = xor i32 %321, 128
  %323 = zext nneg i32 %322 to i64
  %324 = getelementptr inbounds nuw i64, ptr %28, i64 %323
  %325 = load i64, ptr %324, align 8, !tbaa !20
  %326 = add nsw i64 %325, 1
  store i64 %326, ptr %324, align 8, !tbaa !20
  %327 = getelementptr inbounds i32, ptr %276, i64 %325
  store i32 %320, ptr %327, align 4, !tbaa !6
  %328 = add nuw nsw i64 %307, 2
  %329 = add i64 %308, 2
  %330 = icmp eq i64 %329, %305
  br i1 %330, label %331, label %306, !llvm.loop !110

331:                                              ; preds = %306
  %332 = icmp eq i64 %304, 0
  br i1 %332, label %344, label %333

333:                                              ; preds = %331
  %334 = icmp ne i64 %304, 0
  tail call void @llvm.assume(i1 %334)
  %335 = getelementptr inbounds nuw i32, ptr %275, i64 %328
  %336 = load i32, ptr %335, align 4, !tbaa !6
  %337 = lshr i32 %336, 24
  %338 = xor i32 %337, 128
  %339 = zext nneg i32 %338 to i64
  %340 = getelementptr inbounds nuw i64, ptr %28, i64 %339
  %341 = load i64, ptr %340, align 8, !tbaa !20
  %342 = add nsw i64 %341, 1
  store i64 %342, ptr %340, align 8, !tbaa !20
  %343 = getelementptr inbounds i32, ptr %276, i64 %341
  store i32 %336, ptr %343, align 4, !tbaa !6
  br label %344

344:                                              ; preds = %333, %331, %273
  %345 = phi ptr [ %275, %273 ], [ %276, %331 ], [ %276, %333 ]
  %346 = icmp eq ptr %345, %25
  br i1 %346, label %348, label %347

347:                                              ; preds = %344
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 %25, ptr nonnull align 4 %345, i64 %30, i1 false)
  br label %348

348:                                              ; preds = %344, %347
  tail call void @free(ptr noundef nonnull %31) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  br label %452

349:                                              ; preds = %16
  %350 = load ptr, ptr %12, align 8, !tbaa !99
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(2048) %4, i8 0, i64 2048, i1 false)
  %351 = add nsw i64 %7, -1
  %352 = and i64 %7, 3
  %353 = icmp ult i64 %351, 3
  br i1 %353, label %391, label %354

354:                                              ; preds = %349
  %355 = and i64 %7, 9223372036854775804
  br label %356

356:                                              ; preds = %356, %354
  %357 = phi i64 [ 0, %354 ], [ %386, %356 ]
  %358 = phi i64 [ 0, %354 ], [ %387, %356 ]
  %359 = getelementptr inbounds nuw i8, ptr %350, i64 %357
  %360 = load i8, ptr %359, align 1, !tbaa !19
  %361 = zext i8 %360 to i64
  %362 = getelementptr inbounds nuw i64, ptr %4, i64 %361
  %363 = load i64, ptr %362, align 8, !tbaa !20
  %364 = add nsw i64 %363, 1
  store i64 %364, ptr %362, align 8, !tbaa !20
  %365 = getelementptr inbounds nuw i8, ptr %350, i64 %357
  %366 = getelementptr inbounds nuw i8, ptr %365, i64 1
  %367 = load i8, ptr %366, align 1, !tbaa !19
  %368 = zext i8 %367 to i64
  %369 = getelementptr inbounds nuw i64, ptr %4, i64 %368
  %370 = load i64, ptr %369, align 8, !tbaa !20
  %371 = add nsw i64 %370, 1
  store i64 %371, ptr %369, align 8, !tbaa !20
  %372 = getelementptr inbounds nuw i8, ptr %350, i64 %357
  %373 = getelementptr inbounds nuw i8, ptr %372, i64 2
  %374 = load i8, ptr %373, align 1, !tbaa !19
  %375 = zext i8 %374 to i64
  %376 = getelementptr inbounds nuw i64, ptr %4, i64 %375
  %377 = load i64, ptr %376, align 8, !tbaa !20
  %378 = add nsw i64 %377, 1
  store i64 %378, ptr %376, align 8, !tbaa !20
  %379 = getelementptr inbounds nuw i8, ptr %350, i64 %357
  %380 = getelementptr inbounds nuw i8, ptr %379, i64 3
  %381 = load i8, ptr %380, align 1, !tbaa !19
  %382 = zext i8 %381 to i64
  %383 = getelementptr inbounds nuw i64, ptr %4, i64 %382
  %384 = load i64, ptr %383, align 8, !tbaa !20
  %385 = add nsw i64 %384, 1
  store i64 %385, ptr %383, align 8, !tbaa !20
  %386 = add nuw nsw i64 %357, 4
  %387 = add i64 %358, 4
  %388 = icmp eq i64 %387, %355
  br i1 %388, label %389, label %356, !llvm.loop !111

389:                                              ; preds = %356
  %390 = icmp eq i64 %352, 0
  br i1 %390, label %406, label %391

391:                                              ; preds = %389, %349
  %392 = phi i64 [ 0, %349 ], [ %386, %389 ]
  %393 = icmp ne i64 %352, 0
  tail call void @llvm.assume(i1 %393)
  br label %394

394:                                              ; preds = %394, %391
  %395 = phi i64 [ %392, %391 ], [ %403, %394 ]
  %396 = phi i64 [ 0, %391 ], [ %404, %394 ]
  %397 = getelementptr inbounds nuw i8, ptr %350, i64 %395
  %398 = load i8, ptr %397, align 1, !tbaa !19
  %399 = zext i8 %398 to i64
  %400 = getelementptr inbounds nuw i64, ptr %4, i64 %399
  %401 = load i64, ptr %400, align 8, !tbaa !20
  %402 = add nsw i64 %401, 1
  store i64 %402, ptr %400, align 8, !tbaa !20
  %403 = add nuw nsw i64 %395, 1
  %404 = add i64 %396, 1
  %405 = icmp eq i64 %404, %352
  br i1 %405, label %406, label %394, !llvm.loop !112

406:                                              ; preds = %394, %389
  br label %407

407:                                              ; preds = %407, %406
  %408 = phi i64 [ 0, %406 ], [ %448, %407 ]
  %409 = phi ptr [ %350, %406 ], [ %449, %407 ]
  %410 = trunc i64 %408 to i8
  %411 = getelementptr inbounds nuw i64, ptr %4, i64 %408
  %412 = load i64, ptr %411, align 16, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %409, i8 %410, i64 %412, i1 false)
  %413 = or disjoint i64 %408, 1
  %414 = getelementptr inbounds i8, ptr %409, i64 %412
  %415 = trunc i64 %413 to i8
  %416 = getelementptr inbounds nuw i64, ptr %4, i64 %413
  %417 = load i64, ptr %416, align 8, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %414, i8 %415, i64 %417, i1 false)
  %418 = or disjoint i64 %408, 2
  %419 = getelementptr inbounds i8, ptr %414, i64 %417
  %420 = trunc i64 %418 to i8
  %421 = getelementptr inbounds nuw i64, ptr %4, i64 %418
  %422 = load i64, ptr %421, align 16, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %419, i8 %420, i64 %422, i1 false)
  %423 = or disjoint i64 %408, 3
  %424 = getelementptr inbounds i8, ptr %419, i64 %422
  %425 = trunc i64 %423 to i8
  %426 = getelementptr inbounds nuw i64, ptr %4, i64 %423
  %427 = load i64, ptr %426, align 8, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %424, i8 %425, i64 %427, i1 false)
  %428 = or disjoint i64 %408, 4
  %429 = getelementptr inbounds i8, ptr %424, i64 %427
  %430 = trunc i64 %428 to i8
  %431 = getelementptr inbounds nuw i64, ptr %4, i64 %428
  %432 = load i64, ptr %431, align 16, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %429, i8 %430, i64 %432, i1 false)
  %433 = or disjoint i64 %408, 5
  %434 = getelementptr inbounds i8, ptr %429, i64 %432
  %435 = trunc i64 %433 to i8
  %436 = getelementptr inbounds nuw i64, ptr %4, i64 %433
  %437 = load i64, ptr %436, align 8, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %434, i8 %435, i64 %437, i1 false)
  %438 = or disjoint i64 %408, 6
  %439 = getelementptr inbounds i8, ptr %434, i64 %437
  %440 = trunc i64 %438 to i8
  %441 = getelementptr inbounds nuw i64, ptr %4, i64 %438
  %442 = load i64, ptr %441, align 16, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %439, i8 %440, i64 %442, i1 false)
  %443 = or disjoint i64 %408, 7
  %444 = getelementptr inbounds i8, ptr %439, i64 %442
  %445 = trunc i64 %443 to i8
  %446 = getelementptr inbounds nuw i64, ptr %4, i64 %443
  %447 = load i64, ptr %446, align 8, !tbaa !20
  tail call void @llvm.memset.p0.i64(ptr align 1 %444, i8 %445, i64 %447, i1 false)
  %448 = add nuw nsw i64 %408, 8
  %449 = getelementptr inbounds i8, ptr %444, i64 %447
  %450 = icmp eq i64 %448, 256
  br i1 %450, label %451, label %407, !llvm.loop !113

451:                                              ; preds = %407
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %452

452:                                              ; preds = %451, %348
  br i1 %9, label %1519, label %453

453:                                              ; preds = %452
  %454 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %455 = load i64, ptr %454, align 8, !tbaa !101
  %456 = icmp sgt i64 %455, 1
  br i1 %456, label %457, label %1519

457:                                              ; preds = %453
  %458 = add nsw i64 %455, -1
  %459 = getelementptr inbounds nuw i8, ptr %12, i64 24
  br label %460

460:                                              ; preds = %520, %457
  %461 = phi i64 [ %458, %457 ], [ %522, %520 ]
  %462 = phi i64 [ 0, %457 ], [ %521, %520 ]
  %463 = load i64, ptr %459, align 8, !tbaa !96
  %464 = icmp ult i64 %463, 2
  br i1 %464, label %473, label %465

465:                                              ; preds = %460
  %466 = icmp eq i64 %463, 2
  %467 = load ptr, ptr %12, align 8, !tbaa !99
  br i1 %466, label %468, label %479

468:                                              ; preds = %465
  %469 = getelementptr inbounds nuw i32, ptr %467, i64 %462
  %470 = load i32, ptr %469, align 4, !tbaa !6
  %471 = getelementptr inbounds i32, ptr %467, i64 %461
  %472 = load i32, ptr %471, align 4, !tbaa !6
  store i32 %472, ptr %469, align 4, !tbaa !6
  br label %507

473:                                              ; preds = %460
  %474 = load ptr, ptr %12, align 8, !tbaa !99
  %475 = getelementptr inbounds nuw i64, ptr %474, i64 %462
  %476 = load i64, ptr %475, align 8, !tbaa !20
  %477 = getelementptr inbounds i64, ptr %474, i64 %461
  %478 = load i64, ptr %477, align 8, !tbaa !20
  store i64 %478, ptr %475, align 8, !tbaa !20
  br label %499

479:                                              ; preds = %465
  %480 = getelementptr inbounds nuw i8, ptr %467, i64 %462
  %481 = load i8, ptr %480, align 1, !tbaa !19
  %482 = icmp eq i64 %463, 3
  %483 = zext i8 %481 to i64
  %484 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %483
  %485 = ptrtoint ptr %484 to i64
  %486 = select i1 %482, i64 %483, i64 %485
  %487 = getelementptr inbounds i8, ptr %467, i64 %461
  %488 = load i8, ptr %487, align 1, !tbaa !19
  br i1 %482, label %493, label %489

489:                                              ; preds = %479
  %490 = zext i8 %488 to i64
  %491 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %490
  %492 = load i8, ptr %491, align 2, !tbaa !19
  br label %493

493:                                              ; preds = %489, %479
  %494 = phi i8 [ %492, %489 ], [ %488, %479 ]
  store i8 %494, ptr %480, align 1, !tbaa !19
  %495 = load i64, ptr %459, align 8, !tbaa !96
  %496 = icmp ult i64 %495, 2
  br i1 %496, label %497, label %503

497:                                              ; preds = %493
  %498 = load ptr, ptr %12, align 8, !tbaa !99
  br label %499

499:                                              ; preds = %497, %473
  %500 = phi ptr [ %474, %473 ], [ %498, %497 ]
  %501 = phi i64 [ %476, %473 ], [ %486, %497 ]
  %502 = getelementptr inbounds i64, ptr %500, i64 %461
  store i64 %501, ptr %502, align 8, !tbaa !20
  br label %520

503:                                              ; preds = %493
  switch i64 %495, label %513 [
    i64 2, label %504
    i64 3, label %511
  ]

504:                                              ; preds = %503
  %505 = load ptr, ptr %12, align 8, !tbaa !99
  %506 = trunc i64 %486 to i32
  br label %507

507:                                              ; preds = %504, %468
  %508 = phi ptr [ %467, %468 ], [ %505, %504 ]
  %509 = phi i32 [ %470, %468 ], [ %506, %504 ]
  %510 = getelementptr inbounds i32, ptr %508, i64 %461
  store i32 %509, ptr %510, align 4, !tbaa !6
  br label %520

511:                                              ; preds = %503
  %512 = trunc i64 %486 to i8
  br label %516

513:                                              ; preds = %503
  %514 = inttoptr i64 %486 to ptr
  %515 = load i8, ptr %514, align 1, !tbaa !19
  br label %516

516:                                              ; preds = %513, %511
  %517 = phi i8 [ %512, %511 ], [ %515, %513 ]
  %518 = load ptr, ptr %12, align 8, !tbaa !99
  %519 = getelementptr inbounds i8, ptr %518, i64 %461
  store i8 %517, ptr %519, align 1, !tbaa !19
  br label %520

520:                                              ; preds = %516, %507, %499
  %521 = add nuw nsw i64 %462, 1
  %522 = add nsw i64 %461, -1
  %523 = icmp slt i64 %521, %522
  br i1 %523, label %460, label %1519, !llvm.loop !114

524:                                              ; preds = %20
  br i1 %21, label %917, label %525

525:                                              ; preds = %524
  %526 = load ptr, ptr %12, align 8, !tbaa !99
  %527 = shl i64 %7, 3
  %528 = tail call noalias ptr @malloc(i64 noundef %527) #66
  %529 = icmp eq ptr %528, null
  br i1 %529, label %530, label %531

530:                                              ; preds = %525
  tail call fastcc void @out_of_memory() #60
  unreachable

531:                                              ; preds = %525
  switch i64 %11, label %814 [
    i64 2, label %537
    i64 1, label %699
  ]

532:                                              ; preds = %590, %537
  %533 = icmp samesign ult i64 %541, %7
  %534 = add nuw i64 %538, 8
  br i1 %533, label %537, label %535, !llvm.loop !115

535:                                              ; preds = %532
  %536 = icmp samesign ugt i64 %7, 8
  br i1 %536, label %595, label %1517

537:                                              ; preds = %531, %532
  %538 = phi i64 [ %534, %532 ], [ 8, %531 ]
  %539 = phi i64 [ %541, %532 ], [ 0, %531 ]
  %540 = tail call i64 @llvm.umin.i64(i64 %7, i64 %538)
  %541 = add nuw nsw i64 %539, 8
  %542 = tail call i64 @llvm.umin.i64(i64 %541, i64 range(i64 2, -9223372036854775808) %7)
  %543 = or disjoint i64 %539, 1
  %544 = icmp samesign ult i64 %543, %542
  br i1 %544, label %545, label %532

545:                                              ; preds = %537, %590
  %546 = phi i64 [ %593, %590 ], [ %543, %537 ]
  %547 = getelementptr inbounds nuw i64, ptr %526, i64 %546
  %548 = load i64, ptr %547, align 8, !tbaa !20
  %549 = icmp samesign ugt i64 %546, %539
  br i1 %549, label %550, label %590

550:                                              ; preds = %545
  %551 = inttoptr i64 %548 to ptr
  %552 = getelementptr inbounds nuw i8, ptr %551, i64 1
  %553 = getelementptr inbounds nuw i8, ptr %551, i64 2
  br label %554

554:                                              ; preds = %550, %587
  %555 = phi i64 [ %546, %550 ], [ %588, %587 ]
  %556 = getelementptr i64, ptr %526, i64 %555
  %557 = getelementptr i8, ptr %556, i64 -8
  %558 = load i64, ptr %557, align 8, !tbaa !20
  %559 = inttoptr i64 %558 to ptr
  %560 = icmp eq i64 %558, %548
  br i1 %560, label %583, label %561

561:                                              ; preds = %554
  %562 = load i8, ptr %559, align 1, !tbaa !19
  %563 = zext i8 %562 to i32
  %564 = load i8, ptr %551, align 1, !tbaa !19
  %565 = zext i8 %564 to i32
  %566 = sub nsw i32 %563, %565
  %567 = icmp ne i32 %566, 0
  %568 = icmp eq i8 %564, 0
  %569 = or i1 %568, %567
  br i1 %569, label %583, label %570

570:                                              ; preds = %561
  %571 = getelementptr inbounds nuw i8, ptr %559, i64 1
  %572 = load i8, ptr %571, align 1, !tbaa !19
  %573 = zext i8 %572 to i32
  %574 = load i8, ptr %552, align 1, !tbaa !19
  %575 = zext i8 %574 to i32
  %576 = sub nsw i32 %573, %575
  %577 = icmp ne i32 %576, 0
  %578 = icmp eq i8 %574, 0
  %579 = or i1 %578, %577
  br i1 %579, label %583, label %580

580:                                              ; preds = %570
  %581 = getelementptr inbounds nuw i8, ptr %559, i64 2
  %582 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %581, ptr noundef nonnull readonly %553)
  br label %583

583:                                              ; preds = %554, %561, %570, %580
  %584 = phi i32 [ %582, %580 ], [ %576, %570 ], [ 0, %554 ], [ %566, %561 ]
  %585 = mul nsw i32 %584, %10
  %586 = icmp sgt i32 %585, 0
  br i1 %586, label %587, label %590

587:                                              ; preds = %583
  store i64 %558, ptr %556, align 8, !tbaa !20
  %588 = add nsw i64 %555, -1
  %589 = icmp sgt i64 %588, %539
  br i1 %589, label %554, label %590, !llvm.loop !116

590:                                              ; preds = %587, %583, %545
  %591 = phi i64 [ %546, %545 ], [ %555, %583 ], [ %588, %587 ]
  %592 = getelementptr inbounds nuw i64, ptr %526, i64 %591
  store i64 %548, ptr %592, align 8, !tbaa !20
  %593 = add nuw nsw i64 %546, 1
  %594 = icmp eq i64 %593, %540
  br i1 %594, label %532, label %545, !llvm.loop !117

595:                                              ; preds = %535, %600
  %596 = phi ptr [ %597, %600 ], [ %526, %535 ]
  %597 = phi ptr [ %596, %600 ], [ %528, %535 ]
  %598 = phi i64 [ %599, %600 ], [ 8, %535 ]
  %599 = shl i64 %598, 1
  br label %602

600:                                              ; preds = %690
  %601 = icmp samesign ult i64 %599, %7
  br i1 %601, label %595, label %913, !llvm.loop !118

602:                                              ; preds = %595, %690
  %603 = phi i64 [ %598, %595 ], [ %693, %690 ]
  %604 = phi i64 [ 0, %595 ], [ %691, %690 ]
  %605 = tail call i64 @llvm.smin.i64(i64 %7, i64 %603)
  %606 = add i64 %598, %605
  %607 = tail call i64 @llvm.smin.i64(i64 %7, i64 %606)
  %608 = add nsw i64 %598, %604
  %609 = tail call i64 @llvm.smin.i64(i64 %7, i64 %608)
  %610 = add nsw i64 %609, %598
  %611 = tail call i64 @llvm.smin.i64(i64 %610, i64 range(i64 2, -9223372036854775808) %7)
  %612 = icmp slt i64 %604, %609
  %613 = icmp slt i64 %608, %611
  %614 = select i1 %612, i1 %613, i1 false
  br i1 %614, label %629, label %615

615:                                              ; preds = %664, %602
  %616 = phi i64 [ %604, %602 ], [ %669, %664 ]
  %617 = phi i64 [ %609, %602 ], [ %672, %664 ]
  %618 = phi i64 [ %604, %602 ], [ %675, %664 ]
  %619 = icmp slt i64 %616, %609
  br i1 %619, label %620, label %680

620:                                              ; preds = %615
  %621 = shl i64 %618, 3
  %622 = getelementptr i8, ptr %597, i64 %621
  %623 = shl i64 %616, 3
  %624 = getelementptr i8, ptr %596, i64 %623
  %625 = sub i64 %609, %616
  %626 = shl i64 %625, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %622, ptr align 8 %624, i64 %626, i1 false), !tbaa !20
  %627 = add i64 %618, %605
  %628 = sub i64 %627, %616
  br label %680

629:                                              ; preds = %602, %664
  %630 = phi i64 [ %675, %664 ], [ %604, %602 ]
  %631 = phi i64 [ %672, %664 ], [ %609, %602 ]
  %632 = phi i64 [ %669, %664 ], [ %604, %602 ]
  %633 = getelementptr inbounds nuw i64, ptr %596, i64 %632
  %634 = load i64, ptr %633, align 8, !tbaa !20
  %635 = getelementptr inbounds nuw i64, ptr %596, i64 %631
  %636 = load i64, ptr %635, align 8, !tbaa !20
  %637 = inttoptr i64 %634 to ptr
  %638 = inttoptr i64 %636 to ptr
  %639 = icmp eq i64 %634, %636
  br i1 %639, label %664, label %640

640:                                              ; preds = %629
  %641 = load i8, ptr %637, align 1, !tbaa !19
  %642 = zext i8 %641 to i32
  %643 = load i8, ptr %638, align 1, !tbaa !19
  %644 = zext i8 %643 to i32
  %645 = sub nsw i32 %642, %644
  %646 = icmp ne i32 %645, 0
  %647 = icmp eq i8 %643, 0
  %648 = or i1 %647, %646
  br i1 %648, label %664, label %649

649:                                              ; preds = %640
  %650 = getelementptr inbounds nuw i8, ptr %637, i64 1
  %651 = load i8, ptr %650, align 1, !tbaa !19
  %652 = zext i8 %651 to i32
  %653 = getelementptr inbounds nuw i8, ptr %638, i64 1
  %654 = load i8, ptr %653, align 1, !tbaa !19
  %655 = zext i8 %654 to i32
  %656 = sub nsw i32 %652, %655
  %657 = icmp ne i32 %656, 0
  %658 = icmp eq i8 %654, 0
  %659 = or i1 %658, %657
  br i1 %659, label %664, label %660

660:                                              ; preds = %649
  %661 = getelementptr inbounds nuw i8, ptr %637, i64 2
  %662 = getelementptr inbounds nuw i8, ptr %638, i64 2
  %663 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %661, ptr noundef nonnull readonly %662)
  br label %664

664:                                              ; preds = %629, %640, %649, %660
  %665 = phi i32 [ %663, %660 ], [ %656, %649 ], [ 0, %629 ], [ %645, %640 ]
  %666 = mul nsw i32 %665, %10
  %667 = icmp slt i32 %666, 1
  %668 = zext i1 %667 to i64
  %669 = add nuw nsw i64 %632, %668
  %670 = xor i1 %667, true
  %671 = zext i1 %670 to i64
  %672 = add nuw nsw i64 %631, %671
  %673 = select i1 %667, ptr %633, ptr %635
  %674 = load i64, ptr %673, align 8, !tbaa !20
  %675 = add nuw nsw i64 %630, 1
  %676 = getelementptr inbounds nuw i64, ptr %597, i64 %630
  store i64 %674, ptr %676, align 8, !tbaa !20
  %677 = icmp slt i64 %669, %609
  %678 = icmp slt i64 %672, %611
  %679 = select i1 %677, i1 %678, i1 false
  br i1 %679, label %629, label %615, !llvm.loop !119

680:                                              ; preds = %620, %615
  %681 = phi i64 [ %618, %615 ], [ %628, %620 ]
  %682 = icmp slt i64 %617, %611
  br i1 %682, label %683, label %690

683:                                              ; preds = %680
  %684 = shl i64 %681, 3
  %685 = getelementptr i8, ptr %597, i64 %684
  %686 = shl i64 %617, 3
  %687 = getelementptr i8, ptr %596, i64 %686
  %688 = sub i64 %607, %617
  %689 = shl i64 %688, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %685, ptr align 8 %687, i64 %689, i1 false), !tbaa !20
  br label %690

690:                                              ; preds = %683, %680
  %691 = add nsw i64 %604, %599
  %692 = icmp samesign ult i64 %691, %7
  %693 = add i64 %603, %599
  br i1 %692, label %602, label %600, !llvm.loop !120

694:                                              ; preds = %730, %699
  %695 = icmp samesign ult i64 %703, %7
  %696 = add nuw i64 %700, 8
  br i1 %695, label %699, label %697, !llvm.loop !115

697:                                              ; preds = %694
  %698 = icmp samesign ugt i64 %7, 8
  br i1 %698, label %735, label %1517

699:                                              ; preds = %531, %694
  %700 = phi i64 [ %696, %694 ], [ 8, %531 ]
  %701 = phi i64 [ %703, %694 ], [ 0, %531 ]
  %702 = tail call i64 @llvm.umin.i64(i64 %7, i64 %700)
  %703 = add nuw nsw i64 %701, 8
  %704 = tail call i64 @llvm.umin.i64(i64 %703, i64 range(i64 2, -9223372036854775808) %7)
  %705 = or disjoint i64 %701, 1
  %706 = icmp samesign ult i64 %705, %704
  br i1 %706, label %707, label %694

707:                                              ; preds = %699, %730
  %708 = phi i64 [ %733, %730 ], [ %705, %699 ]
  %709 = getelementptr inbounds nuw i64, ptr %526, i64 %708
  %710 = load i64, ptr %709, align 8, !tbaa !20
  %711 = icmp samesign ugt i64 %708, %701
  br i1 %711, label %712, label %730

712:                                              ; preds = %707
  %713 = bitcast i64 %710 to double
  br label %714

714:                                              ; preds = %712, %727
  %715 = phi i64 [ %708, %712 ], [ %728, %727 ]
  %716 = getelementptr i64, ptr %526, i64 %715
  %717 = getelementptr i8, ptr %716, i64 -8
  %718 = load i64, ptr %717, align 8, !tbaa !20
  %719 = bitcast i64 %718 to double
  %720 = fcmp ogt double %719, %713
  %721 = zext i1 %720 to i32
  %722 = fcmp olt double %719, %713
  %723 = sext i1 %722 to i32
  %724 = add nsw i32 %723, %721
  %725 = mul nsw i32 %724, %10
  %726 = icmp sgt i32 %725, 0
  br i1 %726, label %727, label %730

727:                                              ; preds = %714
  store i64 %718, ptr %716, align 8, !tbaa !20
  %728 = add nsw i64 %715, -1
  %729 = icmp sgt i64 %728, %701
  br i1 %729, label %714, label %730, !llvm.loop !116

730:                                              ; preds = %727, %714, %707
  %731 = phi i64 [ %708, %707 ], [ %715, %714 ], [ %728, %727 ]
  %732 = getelementptr inbounds nuw i64, ptr %526, i64 %731
  store i64 %710, ptr %732, align 8, !tbaa !20
  %733 = add nuw nsw i64 %708, 1
  %734 = icmp eq i64 %733, %702
  br i1 %734, label %694, label %707, !llvm.loop !117

735:                                              ; preds = %697, %740
  %736 = phi ptr [ %737, %740 ], [ %526, %697 ]
  %737 = phi ptr [ %736, %740 ], [ %528, %697 ]
  %738 = phi i64 [ %739, %740 ], [ 8, %697 ]
  %739 = shl i64 %738, 1
  br label %742

740:                                              ; preds = %805
  %741 = icmp samesign ult i64 %739, %7
  br i1 %741, label %735, label %913, !llvm.loop !118

742:                                              ; preds = %735, %805
  %743 = phi i64 [ %738, %735 ], [ %808, %805 ]
  %744 = phi i64 [ 0, %735 ], [ %806, %805 ]
  %745 = tail call i64 @llvm.smin.i64(i64 %7, i64 %743)
  %746 = add i64 %738, %745
  %747 = tail call i64 @llvm.smin.i64(i64 %7, i64 %746)
  %748 = add nsw i64 %738, %744
  %749 = tail call i64 @llvm.smin.i64(i64 %7, i64 %748)
  %750 = add nsw i64 %749, %738
  %751 = tail call i64 @llvm.smin.i64(i64 %750, i64 range(i64 2, -9223372036854775808) %7)
  %752 = icmp slt i64 %744, %749
  %753 = icmp slt i64 %748, %751
  %754 = select i1 %752, i1 %753, i1 false
  br i1 %754, label %769, label %755

755:                                              ; preds = %769, %742
  %756 = phi i64 [ %744, %742 ], [ %785, %769 ]
  %757 = phi i64 [ %749, %742 ], [ %788, %769 ]
  %758 = phi i64 [ %744, %742 ], [ %790, %769 ]
  %759 = icmp slt i64 %756, %749
  br i1 %759, label %760, label %795

760:                                              ; preds = %755
  %761 = shl i64 %758, 3
  %762 = getelementptr i8, ptr %737, i64 %761
  %763 = shl i64 %756, 3
  %764 = getelementptr i8, ptr %736, i64 %763
  %765 = sub i64 %749, %756
  %766 = shl i64 %765, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %762, ptr align 8 %764, i64 %766, i1 false), !tbaa !20
  %767 = add i64 %758, %745
  %768 = sub i64 %767, %756
  br label %795

769:                                              ; preds = %742, %769
  %770 = phi i64 [ %790, %769 ], [ %744, %742 ]
  %771 = phi i64 [ %788, %769 ], [ %749, %742 ]
  %772 = phi i64 [ %785, %769 ], [ %744, %742 ]
  %773 = getelementptr inbounds nuw i64, ptr %736, i64 %772
  %774 = load double, ptr %773, align 8
  %775 = getelementptr inbounds nuw i64, ptr %736, i64 %771
  %776 = load double, ptr %775, align 8
  %777 = fcmp ogt double %774, %776
  %778 = zext i1 %777 to i32
  %779 = fcmp olt double %774, %776
  %780 = sext i1 %779 to i32
  %781 = add nsw i32 %780, %778
  %782 = mul nsw i32 %781, %10
  %783 = icmp slt i32 %782, 1
  %784 = zext i1 %783 to i64
  %785 = add nuw nsw i64 %772, %784
  %786 = xor i1 %783, true
  %787 = zext i1 %786 to i64
  %788 = add nuw nsw i64 %771, %787
  %789 = select i1 %783, double %774, double %776
  %790 = add nuw nsw i64 %770, 1
  %791 = getelementptr inbounds nuw i64, ptr %737, i64 %770
  store double %789, ptr %791, align 8, !tbaa !20
  %792 = icmp slt i64 %785, %749
  %793 = icmp slt i64 %788, %751
  %794 = select i1 %792, i1 %793, i1 false
  br i1 %794, label %769, label %755, !llvm.loop !119

795:                                              ; preds = %760, %755
  %796 = phi i64 [ %758, %755 ], [ %768, %760 ]
  %797 = icmp slt i64 %757, %751
  br i1 %797, label %798, label %805

798:                                              ; preds = %795
  %799 = shl i64 %796, 3
  %800 = getelementptr i8, ptr %737, i64 %799
  %801 = shl i64 %757, 3
  %802 = getelementptr i8, ptr %736, i64 %801
  %803 = sub i64 %747, %757
  %804 = shl i64 %803, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %800, ptr align 8 %802, i64 %804, i1 false), !tbaa !20
  br label %805

805:                                              ; preds = %798, %795
  %806 = add nsw i64 %744, %739
  %807 = icmp samesign ult i64 %806, %7
  %808 = add i64 %743, %739
  br i1 %807, label %742, label %740, !llvm.loop !120

809:                                              ; preds = %838, %814
  %810 = icmp samesign ult i64 %818, %7
  %811 = add nuw i64 %815, 8
  br i1 %810, label %814, label %812, !llvm.loop !115

812:                                              ; preds = %809
  %813 = icmp samesign ugt i64 %7, 8
  br i1 %813, label %843, label %1517

814:                                              ; preds = %531, %809
  %815 = phi i64 [ %811, %809 ], [ 8, %531 ]
  %816 = phi i64 [ %818, %809 ], [ 0, %531 ]
  %817 = tail call i64 @llvm.umin.i64(i64 %7, i64 %815)
  %818 = add nuw nsw i64 %816, 8
  %819 = tail call i64 @llvm.umin.i64(i64 %818, i64 range(i64 2, -9223372036854775808) %7)
  %820 = or disjoint i64 %816, 1
  %821 = icmp samesign ult i64 %820, %819
  br i1 %821, label %822, label %809

822:                                              ; preds = %814, %838
  %823 = phi i64 [ %841, %838 ], [ %820, %814 ]
  %824 = getelementptr inbounds nuw i64, ptr %526, i64 %823
  %825 = load i64, ptr %824, align 8, !tbaa !20
  %826 = icmp samesign ugt i64 %823, %816
  br i1 %826, label %827, label %838

827:                                              ; preds = %822, %835
  %828 = phi i64 [ %836, %835 ], [ %823, %822 ]
  %829 = getelementptr i64, ptr %526, i64 %828
  %830 = getelementptr i8, ptr %829, i64 -8
  %831 = load i64, ptr %830, align 8, !tbaa !20
  %832 = tail call i32 @llvm.scmp.i32.i64(i64 %831, i64 %825)
  %833 = mul nsw i32 %832, %10
  %834 = icmp sgt i32 %833, 0
  br i1 %834, label %835, label %838

835:                                              ; preds = %827
  store i64 %831, ptr %829, align 8, !tbaa !20
  %836 = add nsw i64 %828, -1
  %837 = icmp sgt i64 %836, %816
  br i1 %837, label %827, label %838, !llvm.loop !116

838:                                              ; preds = %835, %827, %822
  %839 = phi i64 [ %823, %822 ], [ %828, %827 ], [ %836, %835 ]
  %840 = getelementptr inbounds nuw i64, ptr %526, i64 %839
  store i64 %825, ptr %840, align 8, !tbaa !20
  %841 = add nuw nsw i64 %823, 1
  %842 = icmp eq i64 %841, %817
  br i1 %842, label %809, label %822, !llvm.loop !117

843:                                              ; preds = %812, %848
  %844 = phi ptr [ %845, %848 ], [ %526, %812 ]
  %845 = phi ptr [ %844, %848 ], [ %528, %812 ]
  %846 = phi i64 [ %847, %848 ], [ 8, %812 ]
  %847 = shl i64 %846, 1
  br label %850

848:                                              ; preds = %909
  %849 = icmp samesign ult i64 %847, %7
  br i1 %849, label %843, label %913, !llvm.loop !118

850:                                              ; preds = %843, %909
  %851 = phi i64 [ %846, %843 ], [ %912, %909 ]
  %852 = phi i64 [ 0, %843 ], [ %910, %909 ]
  %853 = tail call i64 @llvm.smin.i64(i64 %7, i64 %851)
  %854 = add i64 %846, %853
  %855 = tail call i64 @llvm.smin.i64(i64 %7, i64 %854)
  %856 = add nsw i64 %846, %852
  %857 = tail call i64 @llvm.smin.i64(i64 %7, i64 %856)
  %858 = add nsw i64 %857, %846
  %859 = tail call i64 @llvm.smin.i64(i64 %858, i64 range(i64 2, -9223372036854775808) %7)
  %860 = icmp slt i64 %852, %857
  %861 = icmp slt i64 %856, %859
  %862 = select i1 %860, i1 %861, i1 false
  br i1 %862, label %877, label %863

863:                                              ; preds = %877, %850
  %864 = phi i64 [ %852, %850 ], [ %889, %877 ]
  %865 = phi i64 [ %857, %850 ], [ %892, %877 ]
  %866 = phi i64 [ %852, %850 ], [ %894, %877 ]
  %867 = icmp slt i64 %864, %857
  br i1 %867, label %868, label %899

868:                                              ; preds = %863
  %869 = shl i64 %866, 3
  %870 = getelementptr i8, ptr %845, i64 %869
  %871 = shl i64 %864, 3
  %872 = getelementptr i8, ptr %844, i64 %871
  %873 = sub i64 %857, %864
  %874 = shl i64 %873, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %870, ptr align 8 %872, i64 %874, i1 false), !tbaa !20
  %875 = add i64 %866, %853
  %876 = sub i64 %875, %864
  br label %899

877:                                              ; preds = %850, %877
  %878 = phi i64 [ %894, %877 ], [ %852, %850 ]
  %879 = phi i64 [ %892, %877 ], [ %857, %850 ]
  %880 = phi i64 [ %889, %877 ], [ %852, %850 ]
  %881 = getelementptr inbounds nuw i64, ptr %844, i64 %880
  %882 = load i64, ptr %881, align 8, !tbaa !20
  %883 = getelementptr inbounds nuw i64, ptr %844, i64 %879
  %884 = load i64, ptr %883, align 8, !tbaa !20
  %885 = tail call i32 @llvm.scmp.i32.i64(i64 %882, i64 %884)
  %886 = mul nsw i32 %885, %10
  %887 = icmp slt i32 %886, 1
  %888 = zext i1 %887 to i64
  %889 = add nuw nsw i64 %880, %888
  %890 = xor i1 %887, true
  %891 = zext i1 %890 to i64
  %892 = add nuw nsw i64 %879, %891
  %893 = select i1 %887, i64 %882, i64 %884
  %894 = add nuw nsw i64 %878, 1
  %895 = getelementptr inbounds nuw i64, ptr %845, i64 %878
  store i64 %893, ptr %895, align 8, !tbaa !20
  %896 = icmp slt i64 %889, %857
  %897 = icmp slt i64 %892, %859
  %898 = select i1 %896, i1 %897, i1 false
  br i1 %898, label %877, label %863, !llvm.loop !119

899:                                              ; preds = %868, %863
  %900 = phi i64 [ %866, %863 ], [ %876, %868 ]
  %901 = icmp slt i64 %865, %859
  br i1 %901, label %902, label %909

902:                                              ; preds = %899
  %903 = shl i64 %900, 3
  %904 = getelementptr i8, ptr %845, i64 %903
  %905 = shl i64 %865, 3
  %906 = getelementptr i8, ptr %844, i64 %905
  %907 = sub i64 %855, %865
  %908 = shl i64 %907, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %904, ptr align 8 %906, i64 %908, i1 false), !tbaa !20
  br label %909

909:                                              ; preds = %902, %899
  %910 = add nsw i64 %852, %847
  %911 = icmp samesign ult i64 %910, %7
  %912 = add i64 %851, %847
  br i1 %911, label %850, label %848, !llvm.loop !120

913:                                              ; preds = %740, %600, %848
  %914 = phi ptr [ %845, %848 ], [ %597, %600 ], [ %737, %740 ]
  %915 = icmp eq ptr %914, %526
  br i1 %915, label %1517, label %916

916:                                              ; preds = %913
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %526, ptr align 8 %914, i64 %527, i1 false)
  br label %1517

917:                                              ; preds = %14, %524
  %918 = shl i64 %7, 5
  %919 = tail call noalias ptr @malloc(i64 noundef %918) #66
  %920 = icmp eq ptr %919, null
  br i1 %920, label %934, label %921

921:                                              ; preds = %917
  %922 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %923 = load i64, ptr %922, align 8, !tbaa !96
  %924 = icmp ult i64 %923, 2
  %925 = icmp eq i64 %923, 2
  %926 = icmp eq i64 %923, 3
  %927 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %928 = load i64, ptr %927, align 8, !tbaa !96
  %929 = icmp ult i64 %928, 2
  %930 = icmp eq i64 %928, 2
  %931 = icmp eq i64 %928, 3
  %932 = load ptr, ptr %1, align 8, !tbaa !99
  %933 = load ptr, ptr %0, align 8, !tbaa !99
  br label %936

934:                                              ; preds = %917
  tail call fastcc void @out_of_memory() #60
  unreachable

935:                                              ; preds = %971
  switch i64 %11, label %1338 [
    i64 2, label %983
    i64 1, label %1188
  ]

936:                                              ; preds = %921, %971
  %937 = phi i64 [ 0, %921 ], [ %974, %971 ]
  %938 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %937
  br i1 %924, label %939, label %942

939:                                              ; preds = %936
  %940 = getelementptr inbounds nuw i64, ptr %932, i64 %937
  %941 = load i64, ptr %940, align 8, !tbaa !20
  br label %954

942:                                              ; preds = %936
  br i1 %925, label %943, label %947

943:                                              ; preds = %942
  %944 = getelementptr inbounds nuw i32, ptr %932, i64 %937
  %945 = load i32, ptr %944, align 4, !tbaa !6
  %946 = sext i32 %945 to i64
  br label %954

947:                                              ; preds = %942
  %948 = getelementptr inbounds nuw i8, ptr %932, i64 %937
  %949 = load i8, ptr %948, align 1, !tbaa !19
  %950 = zext i8 %949 to i64
  %951 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %950
  %952 = ptrtoint ptr %951 to i64
  %953 = select i1 %926, i64 %950, i64 %952
  br label %954

954:                                              ; preds = %939, %943, %947
  %955 = phi i64 [ %941, %939 ], [ %946, %943 ], [ %953, %947 ]
  br i1 %929, label %956, label %959

956:                                              ; preds = %954
  %957 = getelementptr inbounds nuw i64, ptr %933, i64 %937
  %958 = load i64, ptr %957, align 8, !tbaa !20
  br label %971

959:                                              ; preds = %954
  br i1 %930, label %960, label %964

960:                                              ; preds = %959
  %961 = getelementptr inbounds nuw i32, ptr %933, i64 %937
  %962 = load i32, ptr %961, align 4, !tbaa !6
  %963 = sext i32 %962 to i64
  br label %971

964:                                              ; preds = %959
  %965 = getelementptr inbounds nuw i8, ptr %933, i64 %937
  %966 = load i8, ptr %965, align 1, !tbaa !19
  %967 = zext i8 %966 to i64
  %968 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %967
  %969 = ptrtoint ptr %968 to i64
  %970 = select i1 %931, i64 %967, i64 %969
  br label %971

971:                                              ; preds = %956, %960, %964
  %972 = phi i64 [ %958, %956 ], [ %963, %960 ], [ %970, %964 ]
  store i64 %955, ptr %938, align 8, !tbaa !20
  %973 = getelementptr inbounds nuw i8, ptr %938, i64 8
  store i64 %972, ptr %973, align 8, !tbaa !20
  %974 = add nuw nsw i64 %937, 1
  %975 = icmp eq i64 %974, %7
  br i1 %975, label %935, label %936, !llvm.loop !121

976:                                              ; preds = %1037, %983
  %977 = icmp samesign ult i64 %987, %7
  %978 = add nuw i64 %984, 8
  br i1 %977, label %983, label %979, !llvm.loop !122

979:                                              ; preds = %976
  %980 = icmp samesign ugt i64 %7, 8
  br i1 %980, label %981, label %1486

981:                                              ; preds = %979
  %982 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %7
  br label %1042

983:                                              ; preds = %935, %976
  %984 = phi i64 [ %978, %976 ], [ 8, %935 ]
  %985 = phi i64 [ %987, %976 ], [ 0, %935 ]
  %986 = tail call i64 @llvm.umin.i64(i64 %7, i64 %984)
  %987 = add nuw nsw i64 %985, 8
  %988 = tail call i64 @llvm.umin.i64(i64 %987, i64 range(i64 2, -9223372036854775808) %7)
  %989 = or disjoint i64 %985, 1
  %990 = icmp samesign ult i64 %989, %988
  br i1 %990, label %991, label %976

991:                                              ; preds = %983, %1037
  %992 = phi i64 [ %1040, %1037 ], [ %989, %983 ]
  %993 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %992
  %994 = load <2 x i64>, ptr %993, align 8, !tbaa !20
  %995 = load i64, ptr %993, align 8, !tbaa !20
  %996 = icmp samesign ugt i64 %992, %985
  br i1 %996, label %997, label %1037

997:                                              ; preds = %991
  %998 = inttoptr i64 %995 to ptr
  %999 = getelementptr inbounds nuw i8, ptr %998, i64 1
  %1000 = getelementptr inbounds nuw i8, ptr %998, i64 2
  br label %1001

1001:                                             ; preds = %997, %1034
  %1002 = phi i64 [ %992, %997 ], [ %1035, %1034 ]
  %1003 = getelementptr %struct.Sorted, ptr %919, i64 %1002
  %1004 = getelementptr i8, ptr %1003, i64 -16
  %1005 = load i64, ptr %1004, align 8, !tbaa !123
  %1006 = inttoptr i64 %1005 to ptr
  %1007 = icmp eq i64 %1005, %995
  br i1 %1007, label %1030, label %1008

1008:                                             ; preds = %1001
  %1009 = load i8, ptr %1006, align 1, !tbaa !19
  %1010 = zext i8 %1009 to i32
  %1011 = load i8, ptr %998, align 1, !tbaa !19
  %1012 = zext i8 %1011 to i32
  %1013 = sub nsw i32 %1010, %1012
  %1014 = icmp ne i32 %1013, 0
  %1015 = icmp eq i8 %1011, 0
  %1016 = or i1 %1015, %1014
  br i1 %1016, label %1030, label %1017

1017:                                             ; preds = %1008
  %1018 = getelementptr inbounds nuw i8, ptr %1006, i64 1
  %1019 = load i8, ptr %1018, align 1, !tbaa !19
  %1020 = zext i8 %1019 to i32
  %1021 = load i8, ptr %999, align 1, !tbaa !19
  %1022 = zext i8 %1021 to i32
  %1023 = sub nsw i32 %1020, %1022
  %1024 = icmp ne i32 %1023, 0
  %1025 = icmp eq i8 %1021, 0
  %1026 = or i1 %1025, %1024
  br i1 %1026, label %1030, label %1027

1027:                                             ; preds = %1017
  %1028 = getelementptr inbounds nuw i8, ptr %1006, i64 2
  %1029 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %1028, ptr noundef nonnull readonly %1000)
  br label %1030

1030:                                             ; preds = %1001, %1008, %1017, %1027
  %1031 = phi i32 [ %1029, %1027 ], [ %1023, %1017 ], [ 0, %1001 ], [ %1013, %1008 ]
  %1032 = mul nsw i32 %1031, %10
  %1033 = icmp sgt i32 %1032, 0
  br i1 %1033, label %1034, label %1037

1034:                                             ; preds = %1030
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1003, ptr noundef nonnull align 8 dereferenceable(16) %1004, i64 16, i1 false), !tbaa.struct !125
  %1035 = add nsw i64 %1002, -1
  %1036 = icmp sgt i64 %1035, %985
  br i1 %1036, label %1001, label %1037, !llvm.loop !126

1037:                                             ; preds = %1034, %1030, %991
  %1038 = phi i64 [ %992, %991 ], [ %1002, %1030 ], [ %1035, %1034 ]
  %1039 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %1038
  store <2 x i64> %994, ptr %1039, align 8, !tbaa !20
  %1040 = add nuw nsw i64 %992, 1
  %1041 = icmp eq i64 %1040, %986
  br i1 %1041, label %976, label %991, !llvm.loop !127

1042:                                             ; preds = %981, %1047
  %1043 = phi ptr [ %1044, %1047 ], [ %919, %981 ]
  %1044 = phi ptr [ %1043, %1047 ], [ %982, %981 ]
  %1045 = phi i64 [ %1046, %1047 ], [ 8, %981 ]
  %1046 = shl i64 %1045, 1
  br label %1049

1047:                                             ; preds = %1177
  %1048 = icmp samesign ult i64 %1046, %7
  br i1 %1048, label %1042, label %1486, !llvm.loop !128

1049:                                             ; preds = %1042, %1177
  %1050 = phi i64 [ %1045, %1042 ], [ %1180, %1177 ]
  %1051 = phi i64 [ 0, %1042 ], [ %1178, %1177 ]
  %1052 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1050)
  %1053 = add i64 %1045, %1052
  %1054 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1053)
  %1055 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1050)
  %1056 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1050)
  %1057 = add i64 %1045, %1056
  %1058 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1057)
  %1059 = add nsw i64 %1051, %1045
  %1060 = tail call i64 @llvm.smin.i64(i64 %1059, i64 range(i64 2, -9223372036854775808) %7)
  %1061 = add nsw i64 %1060, %1045
  %1062 = tail call i64 @llvm.smin.i64(i64 %1061, i64 range(i64 2, -9223372036854775808) %7)
  %1063 = icmp slt i64 %1051, %1060
  %1064 = icmp slt i64 %1059, %1062
  %1065 = select i1 %1063, i1 %1064, i1 false
  br i1 %1065, label %1086, label %1066

1066:                                             ; preds = %1123, %1049
  %1067 = phi i64 [ %1051, %1049 ], [ %1129, %1123 ]
  %1068 = phi i64 [ %1060, %1049 ], [ %1132, %1123 ]
  %1069 = phi i64 [ %1051, %1049 ], [ %1090, %1123 ]
  %1070 = icmp slt i64 %1067, %1060
  br i1 %1070, label %1071, label %1136

1071:                                             ; preds = %1066
  %1072 = sub i64 %1055, %1067
  %1073 = add i64 %1067, 1
  %1074 = and i64 %1072, 1
  %1075 = icmp eq i64 %1074, 0
  br i1 %1075, label %1081, label %1076

1076:                                             ; preds = %1071
  %1077 = add nsw i64 %1069, 1
  %1078 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1069
  %1079 = add nsw i64 %1067, 1
  %1080 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1067
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1078, ptr noundef nonnull align 8 dereferenceable(16) %1080, i64 16, i1 false), !tbaa.struct !125
  br label %1081

1081:                                             ; preds = %1076, %1071
  %1082 = phi i64 [ poison, %1071 ], [ %1077, %1076 ]
  %1083 = phi i64 [ %1069, %1071 ], [ %1077, %1076 ]
  %1084 = phi i64 [ %1067, %1071 ], [ %1079, %1076 ]
  %1085 = icmp eq i64 %1055, %1073
  br i1 %1085, label %1136, label %1153

1086:                                             ; preds = %1049, %1123
  %1087 = phi i64 [ %1090, %1123 ], [ %1051, %1049 ]
  %1088 = phi i64 [ %1132, %1123 ], [ %1060, %1049 ]
  %1089 = phi i64 [ %1129, %1123 ], [ %1051, %1049 ]
  %1090 = add nsw i64 %1087, 1
  %1091 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1087
  %1092 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1089
  %1093 = load i64, ptr %1092, align 8, !tbaa !123
  %1094 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1088
  %1095 = load i64, ptr %1094, align 8, !tbaa !123
  %1096 = inttoptr i64 %1093 to ptr
  %1097 = inttoptr i64 %1095 to ptr
  %1098 = icmp eq i64 %1093, %1095
  br i1 %1098, label %1123, label %1099

1099:                                             ; preds = %1086
  %1100 = load i8, ptr %1096, align 1, !tbaa !19
  %1101 = zext i8 %1100 to i32
  %1102 = load i8, ptr %1097, align 1, !tbaa !19
  %1103 = zext i8 %1102 to i32
  %1104 = sub nsw i32 %1101, %1103
  %1105 = icmp ne i32 %1104, 0
  %1106 = icmp eq i8 %1102, 0
  %1107 = or i1 %1106, %1105
  br i1 %1107, label %1123, label %1108

1108:                                             ; preds = %1099
  %1109 = getelementptr inbounds nuw i8, ptr %1096, i64 1
  %1110 = load i8, ptr %1109, align 1, !tbaa !19
  %1111 = zext i8 %1110 to i32
  %1112 = getelementptr inbounds nuw i8, ptr %1097, i64 1
  %1113 = load i8, ptr %1112, align 1, !tbaa !19
  %1114 = zext i8 %1113 to i32
  %1115 = sub nsw i32 %1111, %1114
  %1116 = icmp ne i32 %1115, 0
  %1117 = icmp eq i8 %1113, 0
  %1118 = or i1 %1117, %1116
  br i1 %1118, label %1123, label %1119

1119:                                             ; preds = %1108
  %1120 = getelementptr inbounds nuw i8, ptr %1096, i64 2
  %1121 = getelementptr inbounds nuw i8, ptr %1097, i64 2
  %1122 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %1120, ptr noundef nonnull readonly %1121)
  br label %1123

1123:                                             ; preds = %1086, %1099, %1108, %1119
  %1124 = phi i32 [ %1122, %1119 ], [ %1115, %1108 ], [ 0, %1086 ], [ %1104, %1099 ]
  %1125 = mul nsw i32 %1124, %10
  %1126 = icmp slt i32 %1125, 1
  %1127 = select i1 %1126, ptr %1092, ptr %1094
  %1128 = zext i1 %1126 to i64
  %1129 = add nsw i64 %1089, %1128
  %1130 = xor i1 %1126, true
  %1131 = zext i1 %1130 to i64
  %1132 = add nsw i64 %1088, %1131
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1091, ptr noundef nonnull align 8 dereferenceable(16) %1127, i64 16, i1 false)
  %1133 = icmp slt i64 %1129, %1060
  %1134 = icmp slt i64 %1132, %1062
  %1135 = select i1 %1133, i1 %1134, i1 false
  br i1 %1135, label %1086, label %1066, !llvm.loop !129

1136:                                             ; preds = %1081, %1153, %1066
  %1137 = phi i64 [ %1069, %1066 ], [ %1082, %1081 ], [ %1158, %1153 ]
  %1138 = icmp slt i64 %1068, %1062
  br i1 %1138, label %1139, label %1177

1139:                                             ; preds = %1136
  %1140 = sub i64 %1054, %1068
  %1141 = add i64 %1068, 1
  %1142 = and i64 %1140, 1
  %1143 = icmp eq i64 %1142, 0
  br i1 %1143, label %1149, label %1144

1144:                                             ; preds = %1139
  %1145 = add nsw i64 %1137, 1
  %1146 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1137
  %1147 = add nsw i64 %1068, 1
  %1148 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1068
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1146, ptr noundef nonnull align 8 dereferenceable(16) %1148, i64 16, i1 false), !tbaa.struct !125
  br label %1149

1149:                                             ; preds = %1144, %1139
  %1150 = phi i64 [ %1137, %1139 ], [ %1145, %1144 ]
  %1151 = phi i64 [ %1068, %1139 ], [ %1147, %1144 ]
  %1152 = icmp eq i64 %1054, %1141
  br i1 %1152, label %1177, label %1165

1153:                                             ; preds = %1081, %1153
  %1154 = phi i64 [ %1158, %1153 ], [ %1083, %1081 ]
  %1155 = phi i64 [ %1161, %1153 ], [ %1084, %1081 ]
  %1156 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1154
  %1157 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1155
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1156, ptr noundef nonnull align 8 dereferenceable(16) %1157, i64 16, i1 false), !tbaa.struct !125
  %1158 = add nsw i64 %1154, 2
  %1159 = getelementptr %struct.Sorted, ptr %1044, i64 %1154
  %1160 = getelementptr i8, ptr %1159, i64 16
  %1161 = add nsw i64 %1155, 2
  %1162 = getelementptr %struct.Sorted, ptr %1043, i64 %1155
  %1163 = getelementptr i8, ptr %1162, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1160, ptr noundef nonnull align 8 dereferenceable(16) %1163, i64 16, i1 false), !tbaa.struct !125
  %1164 = icmp eq i64 %1161, %1056
  br i1 %1164, label %1136, label %1153, !llvm.loop !130

1165:                                             ; preds = %1149, %1165
  %1166 = phi i64 [ %1170, %1165 ], [ %1150, %1149 ]
  %1167 = phi i64 [ %1173, %1165 ], [ %1151, %1149 ]
  %1168 = getelementptr inbounds %struct.Sorted, ptr %1044, i64 %1166
  %1169 = getelementptr inbounds %struct.Sorted, ptr %1043, i64 %1167
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1168, ptr noundef nonnull align 8 dereferenceable(16) %1169, i64 16, i1 false), !tbaa.struct !125
  %1170 = add nsw i64 %1166, 2
  %1171 = getelementptr %struct.Sorted, ptr %1044, i64 %1166
  %1172 = getelementptr i8, ptr %1171, i64 16
  %1173 = add nsw i64 %1167, 2
  %1174 = getelementptr %struct.Sorted, ptr %1043, i64 %1167
  %1175 = getelementptr i8, ptr %1174, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1172, ptr noundef nonnull align 8 dereferenceable(16) %1175, i64 16, i1 false), !tbaa.struct !125
  %1176 = icmp eq i64 %1173, %1058
  br i1 %1176, label %1177, label %1165, !llvm.loop !131

1177:                                             ; preds = %1149, %1165, %1136
  %1178 = add nsw i64 %1051, %1046
  %1179 = icmp samesign ult i64 %1178, %7
  %1180 = add i64 %1050, %1046
  br i1 %1179, label %1049, label %1047, !llvm.loop !132

1181:                                             ; preds = %1218, %1188
  %1182 = icmp samesign ult i64 %1192, %7
  %1183 = add nuw i64 %1189, 8
  br i1 %1182, label %1188, label %1184, !llvm.loop !122

1184:                                             ; preds = %1181
  %1185 = icmp samesign ugt i64 %7, 8
  br i1 %1185, label %1186, label %1486

1186:                                             ; preds = %1184
  %1187 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %7
  br label %1223

1188:                                             ; preds = %935, %1181
  %1189 = phi i64 [ %1183, %1181 ], [ 8, %935 ]
  %1190 = phi i64 [ %1192, %1181 ], [ 0, %935 ]
  %1191 = tail call i64 @llvm.umin.i64(i64 %7, i64 %1189)
  %1192 = add nuw nsw i64 %1190, 8
  %1193 = tail call i64 @llvm.umin.i64(i64 %1192, i64 range(i64 2, -9223372036854775808) %7)
  %1194 = or disjoint i64 %1190, 1
  %1195 = icmp samesign ult i64 %1194, %1193
  br i1 %1195, label %1196, label %1181

1196:                                             ; preds = %1188, %1218
  %1197 = phi i64 [ %1221, %1218 ], [ %1194, %1188 ]
  %1198 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %1197
  %1199 = load <2 x i64>, ptr %1198, align 8, !tbaa !20
  %1200 = icmp samesign ugt i64 %1197, %1190
  br i1 %1200, label %1201, label %1218

1201:                                             ; preds = %1196
  %1202 = load double, ptr %1198, align 8, !tbaa !20
  br label %1203

1203:                                             ; preds = %1201, %1215
  %1204 = phi i64 [ %1197, %1201 ], [ %1216, %1215 ]
  %1205 = getelementptr %struct.Sorted, ptr %919, i64 %1204
  %1206 = getelementptr i8, ptr %1205, i64 -16
  %1207 = load double, ptr %1206, align 8, !tbaa !123
  %1208 = fcmp ogt double %1207, %1202
  %1209 = zext i1 %1208 to i32
  %1210 = fcmp olt double %1207, %1202
  %1211 = sext i1 %1210 to i32
  %1212 = add nsw i32 %1211, %1209
  %1213 = mul nsw i32 %1212, %10
  %1214 = icmp sgt i32 %1213, 0
  br i1 %1214, label %1215, label %1218

1215:                                             ; preds = %1203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1205, ptr noundef nonnull align 8 dereferenceable(16) %1206, i64 16, i1 false), !tbaa.struct !125
  %1216 = add nsw i64 %1204, -1
  %1217 = icmp sgt i64 %1216, %1190
  br i1 %1217, label %1203, label %1218, !llvm.loop !126

1218:                                             ; preds = %1215, %1203, %1196
  %1219 = phi i64 [ %1197, %1196 ], [ %1204, %1203 ], [ %1216, %1215 ]
  %1220 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %1219
  store <2 x i64> %1199, ptr %1220, align 8, !tbaa !20
  %1221 = add nuw nsw i64 %1197, 1
  %1222 = icmp eq i64 %1221, %1191
  br i1 %1222, label %1181, label %1196, !llvm.loop !127

1223:                                             ; preds = %1186, %1228
  %1224 = phi ptr [ %1225, %1228 ], [ %919, %1186 ]
  %1225 = phi ptr [ %1224, %1228 ], [ %1187, %1186 ]
  %1226 = phi i64 [ %1227, %1228 ], [ 8, %1186 ]
  %1227 = shl i64 %1226, 1
  br label %1230

1228:                                             ; preds = %1334
  %1229 = icmp samesign ult i64 %1227, %7
  br i1 %1229, label %1223, label %1486, !llvm.loop !128

1230:                                             ; preds = %1223, %1334
  %1231 = phi i64 [ %1226, %1223 ], [ %1337, %1334 ]
  %1232 = phi i64 [ 0, %1223 ], [ %1335, %1334 ]
  %1233 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1231)
  %1234 = add i64 %1226, %1233
  %1235 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1234)
  %1236 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1231)
  %1237 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1231)
  %1238 = add i64 %1226, %1237
  %1239 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1238)
  %1240 = add nsw i64 %1232, %1226
  %1241 = tail call i64 @llvm.smin.i64(i64 %1240, i64 range(i64 2, -9223372036854775808) %7)
  %1242 = add nsw i64 %1241, %1226
  %1243 = tail call i64 @llvm.smin.i64(i64 %1242, i64 range(i64 2, -9223372036854775808) %7)
  %1244 = icmp slt i64 %1232, %1241
  %1245 = icmp slt i64 %1240, %1243
  %1246 = select i1 %1244, i1 %1245, i1 false
  br i1 %1246, label %1267, label %1247

1247:                                             ; preds = %1267, %1230
  %1248 = phi i64 [ %1232, %1230 ], [ %1286, %1267 ]
  %1249 = phi i64 [ %1241, %1230 ], [ %1289, %1267 ]
  %1250 = phi i64 [ %1232, %1230 ], [ %1271, %1267 ]
  %1251 = icmp slt i64 %1248, %1241
  br i1 %1251, label %1252, label %1293

1252:                                             ; preds = %1247
  %1253 = sub i64 %1236, %1248
  %1254 = add i64 %1248, 1
  %1255 = and i64 %1253, 1
  %1256 = icmp eq i64 %1255, 0
  br i1 %1256, label %1262, label %1257

1257:                                             ; preds = %1252
  %1258 = add nsw i64 %1250, 1
  %1259 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1250
  %1260 = add nsw i64 %1248, 1
  %1261 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1248
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1259, ptr noundef nonnull align 8 dereferenceable(16) %1261, i64 16, i1 false), !tbaa.struct !125
  br label %1262

1262:                                             ; preds = %1257, %1252
  %1263 = phi i64 [ poison, %1252 ], [ %1258, %1257 ]
  %1264 = phi i64 [ %1250, %1252 ], [ %1258, %1257 ]
  %1265 = phi i64 [ %1248, %1252 ], [ %1260, %1257 ]
  %1266 = icmp eq i64 %1236, %1254
  br i1 %1266, label %1293, label %1310

1267:                                             ; preds = %1230, %1267
  %1268 = phi i64 [ %1271, %1267 ], [ %1232, %1230 ]
  %1269 = phi i64 [ %1289, %1267 ], [ %1241, %1230 ]
  %1270 = phi i64 [ %1286, %1267 ], [ %1232, %1230 ]
  %1271 = add nsw i64 %1268, 1
  %1272 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1268
  %1273 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1270
  %1274 = load double, ptr %1273, align 8, !tbaa !123
  %1275 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1269
  %1276 = load double, ptr %1275, align 8, !tbaa !123
  %1277 = fcmp ogt double %1274, %1276
  %1278 = zext i1 %1277 to i32
  %1279 = fcmp olt double %1274, %1276
  %1280 = sext i1 %1279 to i32
  %1281 = add nsw i32 %1280, %1278
  %1282 = mul nsw i32 %1281, %10
  %1283 = icmp slt i32 %1282, 1
  %1284 = select i1 %1283, ptr %1273, ptr %1275
  %1285 = zext i1 %1283 to i64
  %1286 = add nsw i64 %1270, %1285
  %1287 = xor i1 %1283, true
  %1288 = zext i1 %1287 to i64
  %1289 = add nsw i64 %1269, %1288
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1272, ptr noundef nonnull align 8 dereferenceable(16) %1284, i64 16, i1 false)
  %1290 = icmp slt i64 %1286, %1241
  %1291 = icmp slt i64 %1289, %1243
  %1292 = select i1 %1290, i1 %1291, i1 false
  br i1 %1292, label %1267, label %1247, !llvm.loop !129

1293:                                             ; preds = %1262, %1310, %1247
  %1294 = phi i64 [ %1250, %1247 ], [ %1263, %1262 ], [ %1315, %1310 ]
  %1295 = icmp slt i64 %1249, %1243
  br i1 %1295, label %1296, label %1334

1296:                                             ; preds = %1293
  %1297 = sub i64 %1235, %1249
  %1298 = add i64 %1249, 1
  %1299 = and i64 %1297, 1
  %1300 = icmp eq i64 %1299, 0
  br i1 %1300, label %1306, label %1301

1301:                                             ; preds = %1296
  %1302 = add nsw i64 %1294, 1
  %1303 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1294
  %1304 = add nsw i64 %1249, 1
  %1305 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1249
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1303, ptr noundef nonnull align 8 dereferenceable(16) %1305, i64 16, i1 false), !tbaa.struct !125
  br label %1306

1306:                                             ; preds = %1301, %1296
  %1307 = phi i64 [ %1294, %1296 ], [ %1302, %1301 ]
  %1308 = phi i64 [ %1249, %1296 ], [ %1304, %1301 ]
  %1309 = icmp eq i64 %1235, %1298
  br i1 %1309, label %1334, label %1322

1310:                                             ; preds = %1262, %1310
  %1311 = phi i64 [ %1315, %1310 ], [ %1264, %1262 ]
  %1312 = phi i64 [ %1318, %1310 ], [ %1265, %1262 ]
  %1313 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1311
  %1314 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1312
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1313, ptr noundef nonnull align 8 dereferenceable(16) %1314, i64 16, i1 false), !tbaa.struct !125
  %1315 = add nsw i64 %1311, 2
  %1316 = getelementptr %struct.Sorted, ptr %1225, i64 %1311
  %1317 = getelementptr i8, ptr %1316, i64 16
  %1318 = add nsw i64 %1312, 2
  %1319 = getelementptr %struct.Sorted, ptr %1224, i64 %1312
  %1320 = getelementptr i8, ptr %1319, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1317, ptr noundef nonnull align 8 dereferenceable(16) %1320, i64 16, i1 false), !tbaa.struct !125
  %1321 = icmp eq i64 %1318, %1237
  br i1 %1321, label %1293, label %1310, !llvm.loop !130

1322:                                             ; preds = %1306, %1322
  %1323 = phi i64 [ %1327, %1322 ], [ %1307, %1306 ]
  %1324 = phi i64 [ %1330, %1322 ], [ %1308, %1306 ]
  %1325 = getelementptr inbounds %struct.Sorted, ptr %1225, i64 %1323
  %1326 = getelementptr inbounds %struct.Sorted, ptr %1224, i64 %1324
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1325, ptr noundef nonnull align 8 dereferenceable(16) %1326, i64 16, i1 false), !tbaa.struct !125
  %1327 = add nsw i64 %1323, 2
  %1328 = getelementptr %struct.Sorted, ptr %1225, i64 %1323
  %1329 = getelementptr i8, ptr %1328, i64 16
  %1330 = add nsw i64 %1324, 2
  %1331 = getelementptr %struct.Sorted, ptr %1224, i64 %1324
  %1332 = getelementptr i8, ptr %1331, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1329, ptr noundef nonnull align 8 dereferenceable(16) %1332, i64 16, i1 false), !tbaa.struct !125
  %1333 = icmp eq i64 %1330, %1239
  br i1 %1333, label %1334, label %1322, !llvm.loop !131

1334:                                             ; preds = %1306, %1322, %1293
  %1335 = add nsw i64 %1232, %1227
  %1336 = icmp samesign ult i64 %1335, %7
  %1337 = add i64 %1231, %1227
  br i1 %1336, label %1230, label %1228, !llvm.loop !132

1338:                                             ; preds = %935
  %1339 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %7
  br label %1345

1340:                                             ; preds = %1370, %1345
  %1341 = icmp samesign ult i64 %1349, %7
  %1342 = add nuw i64 %1346, 8
  br i1 %1341, label %1345, label %1343, !llvm.loop !122

1343:                                             ; preds = %1340
  %1344 = icmp samesign ugt i64 %7, 8
  br i1 %1344, label %1375, label %1486

1345:                                             ; preds = %1338, %1340
  %1346 = phi i64 [ 8, %1338 ], [ %1342, %1340 ]
  %1347 = phi i64 [ 0, %1338 ], [ %1349, %1340 ]
  %1348 = tail call i64 @llvm.umin.i64(i64 %7, i64 %1346)
  %1349 = add nuw nsw i64 %1347, 8
  %1350 = tail call i64 @llvm.umin.i64(i64 %1349, i64 range(i64 2, -9223372036854775808) %7)
  %1351 = or disjoint i64 %1347, 1
  %1352 = icmp samesign ult i64 %1351, %1350
  br i1 %1352, label %1353, label %1340

1353:                                             ; preds = %1345, %1370
  %1354 = phi i64 [ %1373, %1370 ], [ %1351, %1345 ]
  %1355 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %1354
  %1356 = load <2 x i64>, ptr %1355, align 8, !tbaa !20
  %1357 = load i64, ptr %1355, align 8, !tbaa !20
  %1358 = icmp samesign ugt i64 %1354, %1347
  br i1 %1358, label %1359, label %1370

1359:                                             ; preds = %1353, %1367
  %1360 = phi i64 [ %1368, %1367 ], [ %1354, %1353 ]
  %1361 = getelementptr %struct.Sorted, ptr %919, i64 %1360
  %1362 = getelementptr i8, ptr %1361, i64 -16
  %1363 = load i64, ptr %1362, align 8, !tbaa !123
  %1364 = tail call i32 @llvm.scmp.i32.i64(i64 %1363, i64 %1357)
  %1365 = mul nsw i32 %1364, %10
  %1366 = icmp sgt i32 %1365, 0
  br i1 %1366, label %1367, label %1370

1367:                                             ; preds = %1359
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1361, ptr noundef nonnull align 8 dereferenceable(16) %1362, i64 16, i1 false), !tbaa.struct !125
  %1368 = add nsw i64 %1360, -1
  %1369 = icmp sgt i64 %1368, %1347
  br i1 %1369, label %1359, label %1370, !llvm.loop !126

1370:                                             ; preds = %1367, %1359, %1353
  %1371 = phi i64 [ %1354, %1353 ], [ %1360, %1359 ], [ %1368, %1367 ]
  %1372 = getelementptr inbounds nuw %struct.Sorted, ptr %919, i64 %1371
  store <2 x i64> %1356, ptr %1372, align 8, !tbaa !20
  %1373 = add nuw nsw i64 %1354, 1
  %1374 = icmp eq i64 %1373, %1348
  br i1 %1374, label %1340, label %1353, !llvm.loop !127

1375:                                             ; preds = %1343, %1380
  %1376 = phi ptr [ %1377, %1380 ], [ %919, %1343 ]
  %1377 = phi ptr [ %1376, %1380 ], [ %1339, %1343 ]
  %1378 = phi i64 [ %1379, %1380 ], [ 8, %1343 ]
  %1379 = shl i64 %1378, 1
  br label %1382

1380:                                             ; preds = %1482
  %1381 = icmp samesign ult i64 %1379, %7
  br i1 %1381, label %1375, label %1486, !llvm.loop !128

1382:                                             ; preds = %1375, %1482
  %1383 = phi i64 [ %1378, %1375 ], [ %1485, %1482 ]
  %1384 = phi i64 [ 0, %1375 ], [ %1483, %1482 ]
  %1385 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1383)
  %1386 = add i64 %1378, %1385
  %1387 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1386)
  %1388 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1383)
  %1389 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1383)
  %1390 = add i64 %1378, %1389
  %1391 = tail call i64 @llvm.smin.i64(i64 %7, i64 %1390)
  %1392 = add nsw i64 %1384, %1378
  %1393 = tail call i64 @llvm.smin.i64(i64 %1392, i64 range(i64 2, -9223372036854775808) %7)
  %1394 = add nsw i64 %1393, %1378
  %1395 = tail call i64 @llvm.smin.i64(i64 %1394, i64 range(i64 2, -9223372036854775808) %7)
  %1396 = icmp slt i64 %1384, %1393
  %1397 = icmp slt i64 %1392, %1395
  %1398 = select i1 %1396, i1 %1397, i1 false
  br i1 %1398, label %1419, label %1399

1399:                                             ; preds = %1419, %1382
  %1400 = phi i64 [ %1384, %1382 ], [ %1434, %1419 ]
  %1401 = phi i64 [ %1393, %1382 ], [ %1437, %1419 ]
  %1402 = phi i64 [ %1384, %1382 ], [ %1423, %1419 ]
  %1403 = icmp slt i64 %1400, %1393
  br i1 %1403, label %1404, label %1441

1404:                                             ; preds = %1399
  %1405 = sub i64 %1388, %1400
  %1406 = add i64 %1400, 1
  %1407 = and i64 %1405, 1
  %1408 = icmp eq i64 %1407, 0
  br i1 %1408, label %1414, label %1409

1409:                                             ; preds = %1404
  %1410 = add nsw i64 %1402, 1
  %1411 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1402
  %1412 = add nsw i64 %1400, 1
  %1413 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1400
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1411, ptr noundef nonnull align 8 dereferenceable(16) %1413, i64 16, i1 false), !tbaa.struct !125
  br label %1414

1414:                                             ; preds = %1409, %1404
  %1415 = phi i64 [ poison, %1404 ], [ %1410, %1409 ]
  %1416 = phi i64 [ %1402, %1404 ], [ %1410, %1409 ]
  %1417 = phi i64 [ %1400, %1404 ], [ %1412, %1409 ]
  %1418 = icmp eq i64 %1388, %1406
  br i1 %1418, label %1441, label %1458

1419:                                             ; preds = %1382, %1419
  %1420 = phi i64 [ %1423, %1419 ], [ %1384, %1382 ]
  %1421 = phi i64 [ %1437, %1419 ], [ %1393, %1382 ]
  %1422 = phi i64 [ %1434, %1419 ], [ %1384, %1382 ]
  %1423 = add nsw i64 %1420, 1
  %1424 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1420
  %1425 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1422
  %1426 = load i64, ptr %1425, align 8, !tbaa !123
  %1427 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1421
  %1428 = load i64, ptr %1427, align 8, !tbaa !123
  %1429 = tail call i32 @llvm.scmp.i32.i64(i64 %1426, i64 %1428)
  %1430 = mul nsw i32 %1429, %10
  %1431 = icmp slt i32 %1430, 1
  %1432 = select i1 %1431, ptr %1425, ptr %1427
  %1433 = zext i1 %1431 to i64
  %1434 = add nsw i64 %1422, %1433
  %1435 = xor i1 %1431, true
  %1436 = zext i1 %1435 to i64
  %1437 = add nsw i64 %1421, %1436
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1424, ptr noundef nonnull align 8 dereferenceable(16) %1432, i64 16, i1 false)
  %1438 = icmp slt i64 %1434, %1393
  %1439 = icmp slt i64 %1437, %1395
  %1440 = select i1 %1438, i1 %1439, i1 false
  br i1 %1440, label %1419, label %1399, !llvm.loop !129

1441:                                             ; preds = %1414, %1458, %1399
  %1442 = phi i64 [ %1402, %1399 ], [ %1415, %1414 ], [ %1463, %1458 ]
  %1443 = icmp slt i64 %1401, %1395
  br i1 %1443, label %1444, label %1482

1444:                                             ; preds = %1441
  %1445 = sub i64 %1387, %1401
  %1446 = add i64 %1401, 1
  %1447 = and i64 %1445, 1
  %1448 = icmp eq i64 %1447, 0
  br i1 %1448, label %1454, label %1449

1449:                                             ; preds = %1444
  %1450 = add nsw i64 %1442, 1
  %1451 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1442
  %1452 = add nsw i64 %1401, 1
  %1453 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1401
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1451, ptr noundef nonnull align 8 dereferenceable(16) %1453, i64 16, i1 false), !tbaa.struct !125
  br label %1454

1454:                                             ; preds = %1449, %1444
  %1455 = phi i64 [ %1442, %1444 ], [ %1450, %1449 ]
  %1456 = phi i64 [ %1401, %1444 ], [ %1452, %1449 ]
  %1457 = icmp eq i64 %1387, %1446
  br i1 %1457, label %1482, label %1470

1458:                                             ; preds = %1414, %1458
  %1459 = phi i64 [ %1463, %1458 ], [ %1416, %1414 ]
  %1460 = phi i64 [ %1466, %1458 ], [ %1417, %1414 ]
  %1461 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1459
  %1462 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1460
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1461, ptr noundef nonnull align 8 dereferenceable(16) %1462, i64 16, i1 false), !tbaa.struct !125
  %1463 = add nsw i64 %1459, 2
  %1464 = getelementptr %struct.Sorted, ptr %1377, i64 %1459
  %1465 = getelementptr i8, ptr %1464, i64 16
  %1466 = add nsw i64 %1460, 2
  %1467 = getelementptr %struct.Sorted, ptr %1376, i64 %1460
  %1468 = getelementptr i8, ptr %1467, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1465, ptr noundef nonnull align 8 dereferenceable(16) %1468, i64 16, i1 false), !tbaa.struct !125
  %1469 = icmp eq i64 %1466, %1389
  br i1 %1469, label %1441, label %1458, !llvm.loop !130

1470:                                             ; preds = %1454, %1470
  %1471 = phi i64 [ %1475, %1470 ], [ %1455, %1454 ]
  %1472 = phi i64 [ %1478, %1470 ], [ %1456, %1454 ]
  %1473 = getelementptr inbounds %struct.Sorted, ptr %1377, i64 %1471
  %1474 = getelementptr inbounds %struct.Sorted, ptr %1376, i64 %1472
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1473, ptr noundef nonnull align 8 dereferenceable(16) %1474, i64 16, i1 false), !tbaa.struct !125
  %1475 = add nsw i64 %1471, 2
  %1476 = getelementptr %struct.Sorted, ptr %1377, i64 %1471
  %1477 = getelementptr i8, ptr %1476, i64 16
  %1478 = add nsw i64 %1472, 2
  %1479 = getelementptr %struct.Sorted, ptr %1376, i64 %1472
  %1480 = getelementptr i8, ptr %1479, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1477, ptr noundef nonnull align 8 dereferenceable(16) %1480, i64 16, i1 false), !tbaa.struct !125
  %1481 = icmp eq i64 %1478, %1391
  br i1 %1481, label %1482, label %1470, !llvm.loop !131

1482:                                             ; preds = %1454, %1470, %1441
  %1483 = add nsw i64 %1384, %1379
  %1484 = icmp samesign ult i64 %1483, %7
  %1485 = add i64 %1383, %1379
  br i1 %1484, label %1382, label %1380, !llvm.loop !132

1486:                                             ; preds = %1228, %1047, %1380, %1343, %979, %1184
  %1487 = phi ptr [ %1377, %1380 ], [ %1044, %1047 ], [ %919, %1343 ], [ %919, %979 ], [ %919, %1184 ], [ %1225, %1228 ]
  %1488 = getelementptr inbounds nuw i8, ptr %12, i64 24
  %1489 = tail call i64 @llvm.smax.i64(i64 %7, i64 1)
  br label %1490

1490:                                             ; preds = %1486, %1514
  %1491 = phi i64 [ 0, %1486 ], [ %1515, %1514 ]
  %1492 = getelementptr inbounds nuw %struct.Sorted, ptr %1487, i64 %1491
  %1493 = getelementptr inbounds nuw i8, ptr %1492, i64 8
  %1494 = load i64, ptr %1493, align 8, !tbaa !133
  %1495 = load i64, ptr %1488, align 8, !tbaa !96
  %1496 = icmp ult i64 %1495, 2
  br i1 %1496, label %1497, label %1500

1497:                                             ; preds = %1490
  %1498 = load ptr, ptr %12, align 8, !tbaa !99
  %1499 = getelementptr inbounds nuw i64, ptr %1498, i64 %1491
  store i64 %1494, ptr %1499, align 8, !tbaa !20
  br label %1514

1500:                                             ; preds = %1490
  switch i64 %1495, label %1507 [
    i64 2, label %1501
    i64 3, label %1505
  ]

1501:                                             ; preds = %1500
  %1502 = trunc i64 %1494 to i32
  %1503 = load ptr, ptr %12, align 8, !tbaa !99
  %1504 = getelementptr inbounds nuw i32, ptr %1503, i64 %1491
  store i32 %1502, ptr %1504, align 4, !tbaa !6
  br label %1514

1505:                                             ; preds = %1500
  %1506 = trunc i64 %1494 to i8
  br label %1510

1507:                                             ; preds = %1500
  %1508 = inttoptr i64 %1494 to ptr
  %1509 = load i8, ptr %1508, align 1, !tbaa !19
  br label %1510

1510:                                             ; preds = %1507, %1505
  %1511 = phi i8 [ %1506, %1505 ], [ %1509, %1507 ]
  %1512 = load ptr, ptr %12, align 8, !tbaa !99
  %1513 = getelementptr inbounds nuw i8, ptr %1512, i64 %1491
  store i8 %1511, ptr %1513, align 1, !tbaa !19
  br label %1514

1514:                                             ; preds = %1497, %1501, %1510
  %1515 = add nuw nsw i64 %1491, 1
  %1516 = icmp eq i64 %1515, %1489
  br i1 %1516, label %1517, label %1490, !llvm.loop !134

1517:                                             ; preds = %1514, %913, %916, %812, %535, %697
  %1518 = phi ptr [ %528, %913 ], [ %528, %697 ], [ %528, %535 ], [ %528, %812 ], [ %528, %916 ], [ %919, %1514 ]
  tail call void @free(ptr noundef %1518) #46
  br label %1519

1519:                                             ; preds = %520, %1517, %453, %452, %3
  ret ptr %12
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #28

; Function Attrs: nounwind uwtable
define internal void @rt_heap_push(ptr noundef captures(address) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #6 {
  tail call fastcc void @add_other(ptr noundef %0, i64 noundef %1, i64 noundef %2)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !101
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
  %15 = load i64, ptr %10, align 8, !tbaa !96
  %16 = icmp ult i64 %15, 2
  br i1 %16, label %17, label %21

17:                                               ; preds = %11
  %18 = load ptr, ptr %0, align 8, !tbaa !99
  %19 = getelementptr inbounds nuw i64, ptr %18, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !20
  br label %36

21:                                               ; preds = %11
  %22 = icmp eq i64 %15, 2
  %23 = load ptr, ptr %0, align 8, !tbaa !99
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
  %38 = tail call i64 %3(i64 noundef %1, i64 noundef %37) #46
  %39 = icmp sgt i64 %38, -1
  br i1 %39, label %62, label %40

40:                                               ; preds = %36
  %41 = load i64, ptr %10, align 8, !tbaa !96
  %42 = icmp ult i64 %41, 2
  br i1 %42, label %43, label %46

43:                                               ; preds = %40
  %44 = load ptr, ptr %0, align 8, !tbaa !99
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
  %49 = load ptr, ptr %0, align 8, !tbaa !99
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
  %58 = load ptr, ptr %0, align 8, !tbaa !99
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %12
  store i8 %57, ptr %59, align 1, !tbaa !19
  br label %60

60:                                               ; preds = %56, %47, %43
  %61 = icmp eq i64 %14, 0
  br i1 %61, label %62, label %11, !llvm.loop !135

62:                                               ; preds = %60, %36, %4
  %63 = phi i64 [ %7, %4 ], [ %12, %36 ], [ 0, %60 ]
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %65 = load i64, ptr %64, align 8, !tbaa !96
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %62
  %68 = load ptr, ptr %0, align 8, !tbaa !99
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
  %73 = load ptr, ptr %0, align 8, !tbaa !99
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
  %82 = load ptr, ptr %0, align 8, !tbaa !99
  %83 = getelementptr inbounds i8, ptr %82, i64 %63
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_heap_pop(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #60
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !96
  %11 = icmp ult i64 %10, 2
  br i1 %11, label %41, label %12

12:                                               ; preds = %8
  %13 = icmp eq i64 %10, 2
  %14 = load ptr, ptr %0, align 8, !tbaa !99
  br i1 %13, label %15, label %22

15:                                               ; preds = %12
  %16 = load i32, ptr %14, align 4, !tbaa !6
  %17 = sext i32 %16 to i64
  %18 = add nsw i64 %5, -1
  %19 = getelementptr inbounds i32, ptr %14, i64 %18
  %20 = load i32, ptr %19, align 4, !tbaa !6
  %21 = sext i32 %20 to i64
  br label %37

22:                                               ; preds = %12
  %23 = load i8, ptr %14, align 1, !tbaa !19
  %24 = icmp eq i64 %10, 3
  %25 = zext i8 %23 to i64
  %26 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %25
  %27 = ptrtoint ptr %26 to i64
  %28 = select i1 %24, i64 %25, i64 %27
  %29 = add nsw i64 %5, -1
  %30 = getelementptr inbounds i8, ptr %14, i64 %29
  %31 = load i8, ptr %30, align 1, !tbaa !19
  %32 = icmp eq i64 %10, 3
  %33 = zext i8 %31 to i64
  %34 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %33
  %35 = ptrtoint ptr %34 to i64
  %36 = select i1 %32, i64 %33, i64 %35
  br label %37

37:                                               ; preds = %22, %15
  %38 = phi i64 [ %28, %22 ], [ %17, %15 ]
  %39 = phi i64 [ %29, %22 ], [ %18, %15 ]
  %40 = phi i64 [ %36, %22 ], [ %21, %15 ]
  store i64 %39, ptr %4, align 8, !tbaa !101
  br label %50

41:                                               ; preds = %8
  %42 = load ptr, ptr %0, align 8, !tbaa !99
  %43 = load i64, ptr %42, align 8, !tbaa !20
  %44 = add nsw i64 %5, -1
  %45 = getelementptr inbounds i64, ptr %42, i64 %44
  %46 = load i64, ptr %45, align 8, !tbaa !20
  store i64 %44, ptr %4, align 8, !tbaa !101
  %47 = icmp eq i64 %10, 1
  br i1 %47, label %48, label %50

48:                                               ; preds = %41
  %49 = getelementptr inbounds nuw i64, ptr %42, i64 %44
  store i64 0, ptr %49, align 8, !tbaa !20
  br label %50

50:                                               ; preds = %37, %41, %48
  %51 = phi i64 [ %40, %37 ], [ %46, %41 ], [ %46, %48 ]
  %52 = phi i64 [ %39, %37 ], [ %44, %41 ], [ %44, %48 ]
  %53 = phi i64 [ %38, %37 ], [ %43, %41 ], [ %43, %48 ]
  %54 = icmp eq i64 %52, 0
  br i1 %54, label %183, label %55

55:                                               ; preds = %50
  %56 = icmp sgt i64 %52, 1
  br i1 %56, label %57, label %162

57:                                               ; preds = %55, %156
  %58 = phi i64 [ %158, %156 ], [ 1, %55 ]
  %59 = phi i64 [ %157, %156 ], [ 0, %55 ]
  %60 = phi i64 [ %105, %156 ], [ 0, %55 ]
  %61 = add nsw i64 %59, 2
  %62 = icmp slt i64 %61, %52
  %63 = load i64, ptr %9, align 8, !tbaa !96
  br i1 %62, label %64, label %103

64:                                               ; preds = %57
  %65 = icmp ult i64 %63, 2
  br i1 %65, label %69, label %66

66:                                               ; preds = %64
  %67 = icmp eq i64 %63, 2
  %68 = load ptr, ptr %0, align 8, !tbaa !99
  br i1 %67, label %75, label %82

69:                                               ; preds = %64
  %70 = load ptr, ptr %0, align 8, !tbaa !99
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

96:                                               ; preds = %69, %75, %82
  %97 = phi i64 [ %72, %69 ], [ %78, %75 ], [ %89, %82 ]
  %98 = phi i64 [ %74, %69 ], [ %81, %75 ], [ %95, %82 ]
  %99 = tail call i64 %1(i64 noundef %97, i64 noundef %98) #46
  %100 = icmp slt i64 %99, 0
  %101 = select i1 %100, i64 %61, i64 %58
  %102 = load i64, ptr %9, align 8, !tbaa !96
  br label %103

103:                                              ; preds = %96, %57
  %104 = phi i64 [ %63, %57 ], [ %102, %96 ]
  %105 = phi i64 [ %58, %57 ], [ %101, %96 ]
  %106 = icmp ult i64 %104, 2
  br i1 %106, label %107, label %111

107:                                              ; preds = %103
  %108 = load ptr, ptr %0, align 8, !tbaa !99
  %109 = getelementptr inbounds i64, ptr %108, i64 %105
  %110 = load i64, ptr %109, align 8, !tbaa !20
  br label %126

111:                                              ; preds = %103
  %112 = icmp eq i64 %104, 2
  %113 = load ptr, ptr %0, align 8, !tbaa !99
  br i1 %112, label %114, label %118

114:                                              ; preds = %111
  %115 = getelementptr inbounds i32, ptr %113, i64 %105
  %116 = load i32, ptr %115, align 4, !tbaa !6
  %117 = sext i32 %116 to i64
  br label %126

118:                                              ; preds = %111
  %119 = getelementptr inbounds i8, ptr %113, i64 %105
  %120 = load i8, ptr %119, align 1, !tbaa !19
  %121 = icmp eq i64 %104, 3
  %122 = zext i8 %120 to i64
  %123 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %122
  %124 = ptrtoint ptr %123 to i64
  %125 = select i1 %121, i64 %122, i64 %124
  br label %126

126:                                              ; preds = %107, %114, %118
  %127 = phi i64 [ %110, %107 ], [ %117, %114 ], [ %125, %118 ]
  %128 = tail call i64 %1(i64 noundef %127, i64 noundef %51) #46
  %129 = icmp sgt i64 %128, -1
  %130 = load i64, ptr %9, align 8, !tbaa !96
  br i1 %129, label %162, label %131

131:                                              ; preds = %126
  %132 = icmp ult i64 %130, 2
  br i1 %132, label %140, label %133

133:                                              ; preds = %131
  %134 = icmp eq i64 %130, 2
  %135 = load ptr, ptr %0, align 8, !tbaa !99
  br i1 %134, label %136, label %145

136:                                              ; preds = %133
  %137 = getelementptr inbounds i32, ptr %135, i64 %105
  %138 = load i32, ptr %137, align 4, !tbaa !6
  %139 = getelementptr inbounds i32, ptr %135, i64 %60
  store i32 %138, ptr %139, align 4, !tbaa !6
  br label %156

140:                                              ; preds = %131
  %141 = load ptr, ptr %0, align 8, !tbaa !99
  %142 = getelementptr inbounds i64, ptr %141, i64 %105
  %143 = load i64, ptr %142, align 8, !tbaa !20
  %144 = getelementptr inbounds i64, ptr %141, i64 %60
  store i64 %143, ptr %144, align 8, !tbaa !20
  br label %156

145:                                              ; preds = %133
  %146 = getelementptr inbounds i8, ptr %135, i64 %105
  %147 = load i8, ptr %146, align 1, !tbaa !19
  %148 = icmp eq i64 %130, 3
  br i1 %148, label %153, label %149

149:                                              ; preds = %145
  %150 = zext i8 %147 to i64
  %151 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %150
  %152 = load i8, ptr %151, align 2, !tbaa !19
  br label %153

153:                                              ; preds = %145, %149
  %154 = phi i8 [ %152, %149 ], [ %147, %145 ]
  %155 = getelementptr inbounds i8, ptr %135, i64 %60
  store i8 %154, ptr %155, align 1, !tbaa !19
  br label %156

156:                                              ; preds = %140, %136, %153
  %157 = shl nsw i64 %105, 1
  %158 = or disjoint i64 %157, 1
  %159 = icmp slt i64 %158, %52
  br i1 %159, label %57, label %160, !llvm.loop !136

160:                                              ; preds = %156
  %161 = load i64, ptr %9, align 8, !tbaa !96
  br label %162, !llvm.loop !136

162:                                              ; preds = %126, %160, %55
  %163 = phi i64 [ %10, %55 ], [ %161, %160 ], [ %130, %126 ]
  %164 = phi i64 [ 0, %55 ], [ %105, %160 ], [ %60, %126 ]
  %165 = icmp ult i64 %163, 2
  br i1 %165, label %166, label %169

166:                                              ; preds = %162
  %167 = load ptr, ptr %0, align 8, !tbaa !99
  %168 = getelementptr inbounds i64, ptr %167, i64 %164
  store i64 %51, ptr %168, align 8, !tbaa !20
  br label %183

169:                                              ; preds = %162
  switch i64 %163, label %176 [
    i64 2, label %170
    i64 3, label %174
  ]

170:                                              ; preds = %169
  %171 = trunc i64 %51 to i32
  %172 = load ptr, ptr %0, align 8, !tbaa !99
  %173 = getelementptr inbounds i32, ptr %172, i64 %164
  store i32 %171, ptr %173, align 4, !tbaa !6
  br label %183

174:                                              ; preds = %169
  %175 = trunc i64 %51 to i8
  br label %179

176:                                              ; preds = %169
  %177 = inttoptr i64 %51 to ptr
  %178 = load i8, ptr %177, align 1, !tbaa !19
  br label %179

179:                                              ; preds = %176, %174
  %180 = phi i8 [ %175, %174 ], [ %178, %176 ]
  %181 = load ptr, ptr %0, align 8, !tbaa !99
  %182 = getelementptr inbounds i8, ptr %181, i64 %164
  store i8 %180, ptr %182, align 1, !tbaa !19
  br label %183

183:                                              ; preds = %179, %170, %166, %50
  ret i64 %53
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp sgt i64 %1, 0
  %6 = icmp ne i64 %4, 0
  %7 = select i1 %5, i1 %6, i1 false
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !96
  %11 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store i64 %10, ptr %12, align 8, !tbaa !96
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store i64 0, ptr %13, align 8, !tbaa !100
  br label %65

14:                                               ; preds = %2
  %15 = sdiv i64 576460752303423487, %4
  %16 = icmp sgt i64 %1, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #60
  unreachable

18:                                               ; preds = %14
  %19 = mul nsw i64 %4, %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = load i64, ptr %20, align 8, !tbaa !96
  %22 = icmp sgt i64 %19, 576460752303423487
  br i1 %22, label %23, label %24

23:                                               ; preds = %18
  tail call fastcc void @out_of_memory() #60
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
  store i64 %21, ptr %36, align 8, !tbaa !96
  %37 = getelementptr inbounds nuw i8, ptr %35, i64 32
  store ptr %37, ptr %35, align 8, !tbaa !99
  br label %43

38:                                               ; preds = %24
  %39 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 24
  store i64 %21, ptr %40, align 8, !tbaa !96
  %41 = icmp eq i64 %21, 1
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext %41)
  store ptr %42, ptr %39, align 8, !tbaa !99
  br label %43

43:                                               ; preds = %33, %38
  %44 = phi ptr [ %37, %33 ], [ %42, %38 ]
  %45 = phi ptr [ %35, %33 ], [ %39, %38 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store i64 %19, ptr %46, align 8, !tbaa !100
  %47 = load i64, ptr %20, align 8, !tbaa !96
  %48 = icmp ult i64 %47, 2
  %49 = icmp eq i64 %47, 2
  %50 = select i1 %49, i64 2, i64 0
  %51 = select i1 %48, i64 3, i64 %50
  %52 = shl i64 %4, %51
  %53 = mul i64 %52, %1
  %54 = load ptr, ptr %0, align 8, !tbaa !99
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr align 1 %54, i64 %52, i1 false)
  %55 = icmp ult i64 %52, %53
  br i1 %55, label %58, label %56

56:                                               ; preds = %58, %43
  %57 = getelementptr inbounds nuw i8, ptr %45, i64 8
  store i64 %19, ptr %57, align 8, !tbaa !101
  br label %65

58:                                               ; preds = %43, %58
  %59 = phi i64 [ %63, %58 ], [ %52, %43 ]
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %59
  %61 = sub nuw i64 %53, %59
  %62 = tail call i64 @llvm.umin.i64(i64 %59, i64 %61)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr align 1 %44, i64 %62, i1 false)
  %63 = shl i64 %59, 1
  %64 = icmp ult i64 %63, %53
  br i1 %64, label %58, label %56, !llvm.loop !137

65:                                               ; preds = %56, %8
  %66 = phi ptr [ %45, %56 ], [ %11, %8 ]
  ret ptr %66
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !101
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !96
  %6 = icmp sgt i64 %3, 576460752303423487
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #60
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
  store i64 %5, ptr %20, align 8, !tbaa !96
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 32
  store ptr %21, ptr %19, align 8, !tbaa !99
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16
  store i64 %3, ptr %22, align 8, !tbaa !100
  br label %33

23:                                               ; preds = %8
  %24 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %5, ptr %25, align 8, !tbaa !96
  %26 = icmp eq i64 %3, 0
  br i1 %26, label %27, label %29

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %28, align 8, !tbaa !100
  br label %36

29:                                               ; preds = %23
  %30 = icmp eq i64 %5, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext %30)
  store ptr %31, ptr %24, align 8, !tbaa !99
  %32 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %3, ptr %32, align 8, !tbaa !100
  br i1 %14, label %33, label %36

33:                                               ; preds = %17, %29
  %34 = phi ptr [ %19, %17 ], [ %24, %29 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 24
  br label %39

36:                                               ; preds = %85, %27, %29
  %37 = phi ptr [ %24, %27 ], [ %24, %29 ], [ %34, %85 ]
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 %3, ptr %38, align 8, !tbaa !101
  ret ptr %37

39:                                               ; preds = %33, %85
  %40 = phi i64 [ 0, %33 ], [ %86, %85 ]
  %41 = xor i64 %40, -1
  %42 = add nsw i64 %3, %41
  %43 = load i64, ptr %4, align 8, !tbaa !96
  %44 = icmp ult i64 %43, 2
  br i1 %44, label %45, label %49

45:                                               ; preds = %39
  %46 = load ptr, ptr %0, align 8, !tbaa !99
  %47 = getelementptr inbounds i64, ptr %46, i64 %42
  %48 = load i64, ptr %47, align 8, !tbaa !20
  br label %64

49:                                               ; preds = %39
  %50 = icmp eq i64 %43, 2
  %51 = load ptr, ptr %0, align 8, !tbaa !99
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
  %66 = load i64, ptr %35, align 8, !tbaa !96
  %67 = icmp ult i64 %66, 2
  br i1 %67, label %68, label %71

68:                                               ; preds = %64
  %69 = load ptr, ptr %34, align 8, !tbaa !99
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
  %74 = load ptr, ptr %34, align 8, !tbaa !99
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
  %83 = load ptr, ptr %34, align 8, !tbaa !99
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %40
  store i8 %82, ptr %84, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %68, %72, %81
  %86 = add nuw nsw i64 %40, 1
  %87 = icmp eq i64 %86, %3
  br i1 %87, label %36, label %39, !llvm.loop !138
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load i64, ptr %6, align 8, !tbaa !96
  %8 = icmp ne i64 %7, 4
  %9 = icmp ne i64 %3, 0
  %10 = select i1 %8, i1 true, i1 %9
  br i1 %10, label %16, label %11

11:                                               ; preds = %2
  %12 = load ptr, ptr %0, align 8, !tbaa !99
  %13 = add i64 %5, 1
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef %13, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr readonly align 1 %12, i64 %5, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 %5
  store i8 0, ptr %15, align 1, !tbaa !19
  br label %354

16:                                               ; preds = %2
  %17 = icmp eq i64 %5, 1
  br i1 %17, label %18, label %39

18:                                               ; preds = %16
  %19 = icmp ult i64 %7, 2
  br i1 %19, label %20, label %23

20:                                               ; preds = %18
  %21 = load ptr, ptr %0, align 8, !tbaa !99
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %36

23:                                               ; preds = %18
  %24 = icmp eq i64 %7, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !99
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
  br label %354

39:                                               ; preds = %16
  %40 = icmp sgt i64 %5, 0
  br i1 %40, label %43, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef 1, i1 noundef zeroext false)
  br label %161

43:                                               ; preds = %39
  %44 = add nsw i64 %5, -1
  %45 = mul i64 %44, %3
  %46 = add i64 %45, 1
  %47 = icmp ult i64 %7, 2
  %48 = icmp eq i64 %7, 2
  %49 = icmp eq i64 %7, 3
  %50 = load ptr, ptr %0, align 8, !tbaa !99
  br label %69

51:                                               ; preds = %156
  %52 = tail call fastcc ptr @rt_alloc(i64 noundef %158, i1 noundef zeroext false)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 2
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 3
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 5
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 7
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 9
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 11
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 13
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 15
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %164

69:                                               ; preds = %43, %156
  %70 = phi i64 [ 0, %43 ], [ %159, %156 ]
  %71 = phi i64 [ %46, %43 ], [ %158, %156 ]
  br i1 %47, label %72, label %75

72:                                               ; preds = %69
  %73 = getelementptr inbounds nuw i64, ptr %50, i64 %70
  %74 = load i64, ptr %73, align 8, !tbaa !20
  br label %87

75:                                               ; preds = %69
  br i1 %48, label %76, label %80

76:                                               ; preds = %75
  %77 = getelementptr inbounds nuw i32, ptr %50, i64 %70
  %78 = load i32, ptr %77, align 4, !tbaa !6
  %79 = sext i32 %78 to i64
  br label %87

80:                                               ; preds = %75
  %81 = getelementptr inbounds nuw i8, ptr %50, i64 %70
  %82 = load i8, ptr %81, align 1, !tbaa !19
  %83 = zext i8 %82 to i64
  %84 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %83
  %85 = ptrtoint ptr %84 to i64
  %86 = select i1 %49, i64 %83, i64 %85
  br label %87

87:                                               ; preds = %72, %76, %80
  %88 = phi i64 [ %74, %72 ], [ %79, %76 ], [ %86, %80 ]
  %89 = inttoptr i64 %88 to ptr
  %90 = load i8, ptr %89, align 1, !tbaa !19
  %91 = icmp eq i8 %90, 0
  br i1 %91, label %156, label %92

92:                                               ; preds = %87
  %93 = getelementptr inbounds nuw i8, ptr %89, i64 1
  %94 = load i8, ptr %93, align 1, !tbaa !19
  %95 = icmp eq i8 %94, 0
  br i1 %95, label %156, label %96

96:                                               ; preds = %92
  %97 = getelementptr inbounds nuw i8, ptr %89, i64 2
  %98 = load i8, ptr %97, align 1, !tbaa !19
  %99 = icmp eq i8 %98, 0
  br i1 %99, label %156, label %100

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr %89, i64 3
  %102 = load i8, ptr %101, align 1, !tbaa !19
  %103 = icmp eq i8 %102, 0
  br i1 %103, label %156, label %104

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr %89, i64 4
  %106 = load i8, ptr %105, align 1, !tbaa !19
  %107 = icmp eq i8 %106, 0
  br i1 %107, label %156, label %108

108:                                              ; preds = %104
  %109 = getelementptr inbounds nuw i8, ptr %89, i64 5
  %110 = load i8, ptr %109, align 1, !tbaa !19
  %111 = icmp eq i8 %110, 0
  br i1 %111, label %156, label %112

112:                                              ; preds = %108
  %113 = getelementptr inbounds nuw i8, ptr %89, i64 6
  %114 = load i8, ptr %113, align 1, !tbaa !19
  %115 = icmp eq i8 %114, 0
  br i1 %115, label %156, label %116

116:                                              ; preds = %112
  %117 = getelementptr inbounds nuw i8, ptr %89, i64 7
  %118 = load i8, ptr %117, align 1, !tbaa !19
  %119 = icmp eq i8 %118, 0
  br i1 %119, label %156, label %120

120:                                              ; preds = %116
  %121 = getelementptr inbounds nuw i8, ptr %89, i64 8
  %122 = load i8, ptr %121, align 1, !tbaa !19
  %123 = icmp eq i8 %122, 0
  br i1 %123, label %156, label %124

124:                                              ; preds = %120
  %125 = getelementptr inbounds nuw i8, ptr %89, i64 9
  %126 = load i8, ptr %125, align 1, !tbaa !19
  %127 = icmp eq i8 %126, 0
  br i1 %127, label %156, label %128

128:                                              ; preds = %124
  %129 = getelementptr inbounds nuw i8, ptr %89, i64 10
  %130 = load i8, ptr %129, align 1, !tbaa !19
  %131 = icmp eq i8 %130, 0
  br i1 %131, label %156, label %132

132:                                              ; preds = %128
  %133 = getelementptr inbounds nuw i8, ptr %89, i64 11
  %134 = load i8, ptr %133, align 1, !tbaa !19
  %135 = icmp eq i8 %134, 0
  br i1 %135, label %156, label %136

136:                                              ; preds = %132
  %137 = getelementptr inbounds nuw i8, ptr %89, i64 12
  %138 = load i8, ptr %137, align 1, !tbaa !19
  %139 = icmp eq i8 %138, 0
  br i1 %139, label %156, label %140

140:                                              ; preds = %136
  %141 = getelementptr inbounds nuw i8, ptr %89, i64 13
  %142 = load i8, ptr %141, align 1, !tbaa !19
  %143 = icmp eq i8 %142, 0
  br i1 %143, label %156, label %144

144:                                              ; preds = %140
  %145 = getelementptr inbounds nuw i8, ptr %89, i64 14
  %146 = load i8, ptr %145, align 1, !tbaa !19
  %147 = icmp eq i8 %146, 0
  br i1 %147, label %156, label %148

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %89, i64 15
  %150 = load i8, ptr %149, align 1, !tbaa !19
  %151 = icmp eq i8 %150, 0
  br i1 %151, label %156, label %152

152:                                              ; preds = %148
  %153 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %154 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %153) #64
  %155 = add i64 %154, 16
  br label %156

156:                                              ; preds = %87, %92, %96, %100, %104, %108, %112, %116, %120, %124, %128, %132, %136, %140, %144, %148, %152
  %157 = phi i64 [ %155, %152 ], [ 0, %87 ], [ 1, %92 ], [ 2, %96 ], [ 3, %100 ], [ 4, %104 ], [ 5, %108 ], [ 6, %112 ], [ 7, %116 ], [ 8, %120 ], [ 9, %124 ], [ 10, %128 ], [ 11, %132 ], [ 12, %136 ], [ 13, %140 ], [ 14, %144 ], [ 15, %148 ]
  %158 = add i64 %157, %71
  %159 = add nuw nsw i64 %70, 1
  %160 = icmp eq i64 %159, %5
  br i1 %160, label %51, label %69, !llvm.loop !139

161:                                              ; preds = %350, %41
  %162 = phi ptr [ %42, %41 ], [ %52, %350 ]
  %163 = phi ptr [ %42, %41 ], [ %351, %350 ]
  store i8 0, ptr %163, align 1, !tbaa !19
  br label %354

164:                                              ; preds = %51, %350
  %165 = phi i64 [ 0, %51 ], [ %352, %350 ]
  %166 = phi ptr [ %52, %51 ], [ %351, %350 ]
  %167 = icmp ne i64 %165, 0
  %168 = select i1 %167, i1 %9, i1 false
  br i1 %168, label %169, label %239

169:                                              ; preds = %164
  %170 = load i8, ptr %1, align 1, !tbaa !19
  %171 = icmp eq i8 %170, 0
  br i1 %171, label %236, label %172

172:                                              ; preds = %169
  store i8 %170, ptr %166, align 1, !tbaa !19
  %173 = load i8, ptr %53, align 1, !tbaa !19
  %174 = icmp eq i8 %173, 0
  br i1 %174, label %236, label %175

175:                                              ; preds = %172
  %176 = getelementptr inbounds nuw i8, ptr %166, i64 1
  store i8 %173, ptr %176, align 1, !tbaa !19
  %177 = load i8, ptr %54, align 1, !tbaa !19
  %178 = icmp eq i8 %177, 0
  br i1 %178, label %236, label %179

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr %166, i64 2
  store i8 %177, ptr %180, align 1, !tbaa !19
  %181 = load i8, ptr %55, align 1, !tbaa !19
  %182 = icmp eq i8 %181, 0
  br i1 %182, label %236, label %183

183:                                              ; preds = %179
  %184 = getelementptr inbounds nuw i8, ptr %166, i64 3
  store i8 %181, ptr %184, align 1, !tbaa !19
  %185 = load i8, ptr %56, align 1, !tbaa !19
  %186 = icmp eq i8 %185, 0
  br i1 %186, label %236, label %187

187:                                              ; preds = %183
  %188 = getelementptr inbounds nuw i8, ptr %166, i64 4
  store i8 %185, ptr %188, align 1, !tbaa !19
  %189 = load i8, ptr %57, align 1, !tbaa !19
  %190 = icmp eq i8 %189, 0
  br i1 %190, label %236, label %191

191:                                              ; preds = %187
  %192 = getelementptr inbounds nuw i8, ptr %166, i64 5
  store i8 %189, ptr %192, align 1, !tbaa !19
  %193 = load i8, ptr %58, align 1, !tbaa !19
  %194 = icmp eq i8 %193, 0
  br i1 %194, label %236, label %195

195:                                              ; preds = %191
  %196 = getelementptr inbounds nuw i8, ptr %166, i64 6
  store i8 %193, ptr %196, align 1, !tbaa !19
  %197 = load i8, ptr %59, align 1, !tbaa !19
  %198 = icmp eq i8 %197, 0
  br i1 %198, label %236, label %199

199:                                              ; preds = %195
  %200 = getelementptr inbounds nuw i8, ptr %166, i64 7
  store i8 %197, ptr %200, align 1, !tbaa !19
  %201 = load i8, ptr %60, align 1, !tbaa !19
  %202 = icmp eq i8 %201, 0
  br i1 %202, label %236, label %203

203:                                              ; preds = %199
  %204 = getelementptr inbounds nuw i8, ptr %166, i64 8
  store i8 %201, ptr %204, align 1, !tbaa !19
  %205 = load i8, ptr %61, align 1, !tbaa !19
  %206 = icmp eq i8 %205, 0
  br i1 %206, label %236, label %207

207:                                              ; preds = %203
  %208 = getelementptr inbounds nuw i8, ptr %166, i64 9
  store i8 %205, ptr %208, align 1, !tbaa !19
  %209 = load i8, ptr %62, align 1, !tbaa !19
  %210 = icmp eq i8 %209, 0
  br i1 %210, label %236, label %211

211:                                              ; preds = %207
  %212 = getelementptr inbounds nuw i8, ptr %166, i64 10
  store i8 %209, ptr %212, align 1, !tbaa !19
  %213 = load i8, ptr %63, align 1, !tbaa !19
  %214 = icmp eq i8 %213, 0
  br i1 %214, label %236, label %215

215:                                              ; preds = %211
  %216 = getelementptr inbounds nuw i8, ptr %166, i64 11
  store i8 %213, ptr %216, align 1, !tbaa !19
  %217 = load i8, ptr %64, align 1, !tbaa !19
  %218 = icmp eq i8 %217, 0
  br i1 %218, label %236, label %219

219:                                              ; preds = %215
  %220 = getelementptr inbounds nuw i8, ptr %166, i64 12
  store i8 %217, ptr %220, align 1, !tbaa !19
  %221 = load i8, ptr %65, align 1, !tbaa !19
  %222 = icmp eq i8 %221, 0
  br i1 %222, label %236, label %223

223:                                              ; preds = %219
  %224 = getelementptr inbounds nuw i8, ptr %166, i64 13
  store i8 %221, ptr %224, align 1, !tbaa !19
  %225 = load i8, ptr %66, align 1, !tbaa !19
  %226 = icmp eq i8 %225, 0
  br i1 %226, label %236, label %227

227:                                              ; preds = %223
  %228 = getelementptr inbounds nuw i8, ptr %166, i64 14
  store i8 %225, ptr %228, align 1, !tbaa !19
  %229 = load i8, ptr %67, align 1, !tbaa !19
  %230 = icmp eq i8 %229, 0
  br i1 %230, label %236, label %231

231:                                              ; preds = %227
  %232 = getelementptr inbounds nuw i8, ptr %166, i64 15
  store i8 %229, ptr %232, align 1, !tbaa !19
  %233 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %68) #64
  %234 = getelementptr inbounds nuw i8, ptr %166, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %234, ptr nonnull readonly align 1 %68, i64 %233, i1 false)
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 %233
  br label %239

236:                                              ; preds = %227, %223, %219, %215, %211, %207, %203, %199, %195, %191, %187, %183, %179, %175, %172, %169
  %237 = phi i64 [ 0, %169 ], [ 1, %172 ], [ 2, %175 ], [ 3, %179 ], [ 4, %183 ], [ 5, %187 ], [ 6, %191 ], [ 7, %195 ], [ 8, %199 ], [ 9, %203 ], [ 10, %207 ], [ 11, %211 ], [ 12, %215 ], [ 13, %219 ], [ 14, %223 ], [ 15, %227 ]
  %238 = getelementptr inbounds nuw i8, ptr %166, i64 %237
  br label %239

239:                                              ; preds = %236, %231, %164
  %240 = phi ptr [ %166, %164 ], [ %235, %231 ], [ %238, %236 ]
  %241 = load i64, ptr %6, align 8, !tbaa !96
  %242 = icmp ult i64 %241, 2
  br i1 %242, label %243, label %247

243:                                              ; preds = %239
  %244 = load ptr, ptr %0, align 8, !tbaa !99
  %245 = getelementptr inbounds nuw i64, ptr %244, i64 %165
  %246 = load i64, ptr %245, align 8, !tbaa !20
  br label %262

247:                                              ; preds = %239
  %248 = icmp eq i64 %241, 2
  %249 = load ptr, ptr %0, align 8, !tbaa !99
  br i1 %248, label %250, label %254

250:                                              ; preds = %247
  %251 = getelementptr inbounds nuw i32, ptr %249, i64 %165
  %252 = load i32, ptr %251, align 4, !tbaa !6
  %253 = sext i32 %252 to i64
  br label %262

254:                                              ; preds = %247
  %255 = getelementptr inbounds nuw i8, ptr %249, i64 %165
  %256 = load i8, ptr %255, align 1, !tbaa !19
  %257 = icmp eq i64 %241, 3
  %258 = zext i8 %256 to i64
  %259 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %258
  %260 = ptrtoint ptr %259 to i64
  %261 = select i1 %257, i64 %258, i64 %260
  br label %262

262:                                              ; preds = %243, %250, %254
  %263 = phi i64 [ %246, %243 ], [ %253, %250 ], [ %261, %254 ]
  %264 = inttoptr i64 %263 to ptr
  %265 = load i8, ptr %264, align 1, !tbaa !19
  %266 = icmp eq i8 %265, 0
  br i1 %266, label %347, label %267

267:                                              ; preds = %262
  store i8 %265, ptr %240, align 1, !tbaa !19
  %268 = getelementptr inbounds nuw i8, ptr %264, i64 1
  %269 = load i8, ptr %268, align 1, !tbaa !19
  %270 = icmp eq i8 %269, 0
  br i1 %270, label %347, label %271

271:                                              ; preds = %267
  %272 = getelementptr inbounds nuw i8, ptr %240, i64 1
  store i8 %269, ptr %272, align 1, !tbaa !19
  %273 = getelementptr inbounds nuw i8, ptr %264, i64 2
  %274 = load i8, ptr %273, align 1, !tbaa !19
  %275 = icmp eq i8 %274, 0
  br i1 %275, label %347, label %276

276:                                              ; preds = %271
  %277 = getelementptr inbounds nuw i8, ptr %240, i64 2
  store i8 %274, ptr %277, align 1, !tbaa !19
  %278 = getelementptr inbounds nuw i8, ptr %264, i64 3
  %279 = load i8, ptr %278, align 1, !tbaa !19
  %280 = icmp eq i8 %279, 0
  br i1 %280, label %347, label %281

281:                                              ; preds = %276
  %282 = getelementptr inbounds nuw i8, ptr %240, i64 3
  store i8 %279, ptr %282, align 1, !tbaa !19
  %283 = getelementptr inbounds nuw i8, ptr %264, i64 4
  %284 = load i8, ptr %283, align 1, !tbaa !19
  %285 = icmp eq i8 %284, 0
  br i1 %285, label %347, label %286

286:                                              ; preds = %281
  %287 = getelementptr inbounds nuw i8, ptr %240, i64 4
  store i8 %284, ptr %287, align 1, !tbaa !19
  %288 = getelementptr inbounds nuw i8, ptr %264, i64 5
  %289 = load i8, ptr %288, align 1, !tbaa !19
  %290 = icmp eq i8 %289, 0
  br i1 %290, label %347, label %291

291:                                              ; preds = %286
  %292 = getelementptr inbounds nuw i8, ptr %240, i64 5
  store i8 %289, ptr %292, align 1, !tbaa !19
  %293 = getelementptr inbounds nuw i8, ptr %264, i64 6
  %294 = load i8, ptr %293, align 1, !tbaa !19
  %295 = icmp eq i8 %294, 0
  br i1 %295, label %347, label %296

296:                                              ; preds = %291
  %297 = getelementptr inbounds nuw i8, ptr %240, i64 6
  store i8 %294, ptr %297, align 1, !tbaa !19
  %298 = getelementptr inbounds nuw i8, ptr %264, i64 7
  %299 = load i8, ptr %298, align 1, !tbaa !19
  %300 = icmp eq i8 %299, 0
  br i1 %300, label %347, label %301

301:                                              ; preds = %296
  %302 = getelementptr inbounds nuw i8, ptr %240, i64 7
  store i8 %299, ptr %302, align 1, !tbaa !19
  %303 = getelementptr inbounds nuw i8, ptr %264, i64 8
  %304 = load i8, ptr %303, align 1, !tbaa !19
  %305 = icmp eq i8 %304, 0
  br i1 %305, label %347, label %306

306:                                              ; preds = %301
  %307 = getelementptr inbounds nuw i8, ptr %240, i64 8
  store i8 %304, ptr %307, align 1, !tbaa !19
  %308 = getelementptr inbounds nuw i8, ptr %264, i64 9
  %309 = load i8, ptr %308, align 1, !tbaa !19
  %310 = icmp eq i8 %309, 0
  br i1 %310, label %347, label %311

311:                                              ; preds = %306
  %312 = getelementptr inbounds nuw i8, ptr %240, i64 9
  store i8 %309, ptr %312, align 1, !tbaa !19
  %313 = getelementptr inbounds nuw i8, ptr %264, i64 10
  %314 = load i8, ptr %313, align 1, !tbaa !19
  %315 = icmp eq i8 %314, 0
  br i1 %315, label %347, label %316

316:                                              ; preds = %311
  %317 = getelementptr inbounds nuw i8, ptr %240, i64 10
  store i8 %314, ptr %317, align 1, !tbaa !19
  %318 = getelementptr inbounds nuw i8, ptr %264, i64 11
  %319 = load i8, ptr %318, align 1, !tbaa !19
  %320 = icmp eq i8 %319, 0
  br i1 %320, label %347, label %321

321:                                              ; preds = %316
  %322 = getelementptr inbounds nuw i8, ptr %240, i64 11
  store i8 %319, ptr %322, align 1, !tbaa !19
  %323 = getelementptr inbounds nuw i8, ptr %264, i64 12
  %324 = load i8, ptr %323, align 1, !tbaa !19
  %325 = icmp eq i8 %324, 0
  br i1 %325, label %347, label %326

326:                                              ; preds = %321
  %327 = getelementptr inbounds nuw i8, ptr %240, i64 12
  store i8 %324, ptr %327, align 1, !tbaa !19
  %328 = getelementptr inbounds nuw i8, ptr %264, i64 13
  %329 = load i8, ptr %328, align 1, !tbaa !19
  %330 = icmp eq i8 %329, 0
  br i1 %330, label %347, label %331

331:                                              ; preds = %326
  %332 = getelementptr inbounds nuw i8, ptr %240, i64 13
  store i8 %329, ptr %332, align 1, !tbaa !19
  %333 = getelementptr inbounds nuw i8, ptr %264, i64 14
  %334 = load i8, ptr %333, align 1, !tbaa !19
  %335 = icmp eq i8 %334, 0
  br i1 %335, label %347, label %336

336:                                              ; preds = %331
  %337 = getelementptr inbounds nuw i8, ptr %240, i64 14
  store i8 %334, ptr %337, align 1, !tbaa !19
  %338 = getelementptr inbounds nuw i8, ptr %264, i64 15
  %339 = load i8, ptr %338, align 1, !tbaa !19
  %340 = icmp eq i8 %339, 0
  br i1 %340, label %347, label %341

341:                                              ; preds = %336
  %342 = getelementptr inbounds nuw i8, ptr %240, i64 15
  store i8 %339, ptr %342, align 1, !tbaa !19
  %343 = getelementptr inbounds nuw i8, ptr %264, i64 16
  %344 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %343) #64
  %345 = getelementptr inbounds nuw i8, ptr %240, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %345, ptr nonnull readonly align 1 %343, i64 %344, i1 false)
  %346 = getelementptr inbounds nuw i8, ptr %345, i64 %344
  br label %350

347:                                              ; preds = %336, %331, %326, %321, %316, %311, %306, %301, %296, %291, %286, %281, %276, %271, %267, %262
  %348 = phi i64 [ 0, %262 ], [ 1, %267 ], [ 2, %271 ], [ 3, %276 ], [ 4, %281 ], [ 5, %286 ], [ 6, %291 ], [ 7, %296 ], [ 8, %301 ], [ 9, %306 ], [ 10, %311 ], [ 11, %316 ], [ 12, %321 ], [ 13, %326 ], [ 14, %331 ], [ 15, %336 ]
  %349 = getelementptr inbounds nuw i8, ptr %240, i64 %348
  br label %350

350:                                              ; preds = %341, %347
  %351 = phi ptr [ %346, %341 ], [ %349, %347 ]
  %352 = add nuw nsw i64 %165, 1
  %353 = icmp eq i64 %352, %5
  br i1 %353, label %161, label %164, !llvm.loop !140

354:                                              ; preds = %161, %36, %11
  %355 = phi ptr [ %38, %36 ], [ %162, %161 ], [ %14, %11 ]
  ret ptr %355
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
  %7 = load i64, ptr %6, align 8, !tbaa !101
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %18, label %9

9:                                                ; preds = %5
  %10 = icmp sgt i64 %7, 1
  br i1 %10, label %11, label %19

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !96
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !99
  br label %45

18:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #60
  unreachable

19:                                               ; preds = %115, %9
  %20 = phi i64 [ 0, %9 ], [ %120, %115 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load i64, ptr %21, align 8, !tbaa !96
  %23 = icmp ult i64 %22, 2
  br i1 %23, label %24, label %28

24:                                               ; preds = %19
  %25 = load ptr, ptr %0, align 8, !tbaa !99
  %26 = getelementptr inbounds nuw i64, ptr %25, i64 %20
  %27 = load i64, ptr %26, align 8, !tbaa !20
  br label %43

28:                                               ; preds = %19
  %29 = icmp eq i64 %22, 2
  %30 = load ptr, ptr %0, align 8, !tbaa !99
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
  br i1 %122, label %19, label %45, !llvm.loop !141
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #29 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !101
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %12

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load i64, ptr %6, align 8, !tbaa !96
  %8 = icmp ult i64 %7, 2
  %9 = icmp eq i64 %7, 2
  %10 = icmp eq i64 %7, 3
  %11 = load ptr, ptr %0, align 8, !tbaa !99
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
  br i1 %38, label %12, label %14, !llvm.loop !142
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %4) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %4) #60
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
  tail call fastcc void @out_of_memory() #60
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
  store i64 %35, ptr %44, align 8, !tbaa !96
  %45 = getelementptr inbounds nuw i8, ptr %43, i64 32
  store ptr %45, ptr %43, align 8, !tbaa !99
  br label %54

46:                                               ; preds = %29
  %47 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store i64 %35, ptr %48, align 8, !tbaa !96
  %49 = icmp eq i64 %30, 0
  br i1 %49, label %52, label %50

50:                                               ; preds = %46
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext false)
  store ptr %51, ptr %47, align 8, !tbaa !99
  br label %54

52:                                               ; preds = %46
  %53 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store i64 %30, ptr %53, align 8, !tbaa !100
  br label %58

54:                                               ; preds = %41, %50
  %55 = phi ptr [ %43, %41 ], [ %47, %50 ]
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  store i64 %30, ptr %56, align 8, !tbaa !100
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 24
  br label %61

58:                                               ; preds = %84, %52
  %59 = phi ptr [ %47, %52 ], [ %55, %84 ]
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  store i64 %30, ptr %60, align 8, !tbaa !101
  ret ptr %59

61:                                               ; preds = %54, %84
  %62 = phi i64 [ 0, %54 ], [ %85, %84 ]
  %63 = mul nsw i64 %62, %2
  %64 = add nsw i64 %63, %0
  %65 = load i64, ptr %57, align 8, !tbaa !96
  %66 = icmp ult i64 %65, 2
  br i1 %66, label %67, label %70

67:                                               ; preds = %61
  %68 = load ptr, ptr %55, align 8, !tbaa !99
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
  %73 = load ptr, ptr %55, align 8, !tbaa !99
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
  %82 = load ptr, ptr %55, align 8, !tbaa !99
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 %62
  store i8 %81, ptr %83, align 1, !tbaa !19
  br label %84

84:                                               ; preds = %67, %71, %80
  %85 = add nuw nsw i64 %62, 1
  %86 = icmp eq i64 %85, %30
  br i1 %86, label %58, label %61, !llvm.loop !143
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Known, align 8
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = icmp eq i64 %3, 0
  br i1 %4, label %70, label %5

5:                                                ; preds = %1
  %6 = icmp ult i64 %3, 4
  br i1 %6, label %46, label %7

7:                                                ; preds = %5
  %8 = icmp ult i64 %3, 32
  br i1 %8, label %30, label %9

9:                                                ; preds = %7
  %10 = and i64 %3, 28
  %11 = and i64 %3, -32
  br label %12

12:                                               ; preds = %12, %9
  %13 = phi i64 [ 0, %9 ], [ %22, %12 ]
  %14 = phi <16 x i8> [ zeroinitializer, %9 ], [ %20, %12 ]
  %15 = phi <16 x i8> [ zeroinitializer, %9 ], [ %21, %12 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 %13
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load <16 x i8>, ptr %16, align 1, !tbaa !19
  %19 = load <16 x i8>, ptr %17, align 1, !tbaa !19
  %20 = or <16 x i8> %18, %14
  %21 = or <16 x i8> %19, %15
  %22 = add nuw i64 %13, 32
  %23 = icmp eq i64 %22, %11
  br i1 %23, label %24, label %12, !llvm.loop !144

24:                                               ; preds = %12
  %25 = or <16 x i8> %21, %20
  %26 = tail call i8 @llvm.vector.reduce.or.v16i8(<16 x i8> %25)
  %27 = icmp eq i64 %3, %11
  br i1 %27, label %49, label %28

28:                                               ; preds = %24
  %29 = icmp eq i64 %10, 0
  br i1 %29, label %46, label %30, !prof !145

30:                                               ; preds = %7, %28
  %31 = phi i64 [ %11, %28 ], [ 0, %7 ]
  %32 = phi i8 [ %26, %28 ], [ 0, %7 ]
  %33 = and i64 %3, -4
  %34 = insertelement <4 x i8> <i8 poison, i8 0, i8 0, i8 0>, i8 %32, i64 0
  br label %35

35:                                               ; preds = %35, %30
  %36 = phi i64 [ %31, %30 ], [ %41, %35 ]
  %37 = phi <4 x i8> [ %34, %30 ], [ %40, %35 ]
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 %36
  %39 = load <4 x i8>, ptr %38, align 1, !tbaa !19
  %40 = or <4 x i8> %39, %37
  %41 = add nuw i64 %36, 4
  %42 = icmp eq i64 %41, %33
  br i1 %42, label %43, label %35, !llvm.loop !146

43:                                               ; preds = %35
  %44 = tail call i8 @llvm.vector.reduce.or.v4i8(<4 x i8> %40)
  %45 = icmp eq i64 %3, %33
  br i1 %45, label %49, label %46

46:                                               ; preds = %5, %28, %43
  %47 = phi i8 [ 0, %5 ], [ %26, %28 ], [ %44, %43 ]
  %48 = phi i64 [ 0, %5 ], [ %11, %28 ], [ %33, %43 ]
  br label %52

49:                                               ; preds = %52, %43, %24
  %50 = phi i8 [ %44, %43 ], [ %26, %24 ], [ %57, %52 ]
  %51 = icmp sgt i8 %50, -1
  br i1 %51, label %60, label %85

52:                                               ; preds = %46, %52
  %53 = phi i8 [ %57, %52 ], [ %47, %46 ]
  %54 = phi i64 [ %58, %52 ], [ %48, %46 ]
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = or i8 %56, %53
  %58 = add nuw i64 %54, 1
  %59 = icmp eq i64 %58, %3
  br i1 %59, label %49, label %52, !llvm.loop !147

60:                                               ; preds = %49
  %61 = icmp sgt i64 %3, 576460752303423487
  br i1 %61, label %62, label %63

62:                                               ; preds = %60
  tail call fastcc void @out_of_memory() #60
  unreachable

63:                                               ; preds = %60
  %64 = icmp ult i64 %3, 65
  br i1 %64, label %65, label %74

65:                                               ; preds = %63
  %66 = add nuw nsw i64 %3, 32
  %67 = tail call fastcc ptr @rt_alloc(i64 noundef %66, i1 noundef zeroext true)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 24
  store i64 4, ptr %68, align 8, !tbaa !96
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 32
  store ptr %69, ptr %67, align 8, !tbaa !99
  br label %78

70:                                               ; preds = %1
  %71 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 24
  store i64 4, ptr %72, align 8, !tbaa !96
  %73 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store i64 0, ptr %73, align 8, !tbaa !100
  br label %82

74:                                               ; preds = %63
  %75 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 24
  store i64 4, ptr %76, align 8, !tbaa !96
  %77 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  store ptr %77, ptr %75, align 8, !tbaa !99
  br label %78

78:                                               ; preds = %74, %65
  %79 = phi ptr [ %75, %74 ], [ %67, %65 ]
  %80 = phi ptr [ %77, %74 ], [ %69, %65 ]
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 16
  store i64 %3, ptr %81, align 8, !tbaa !100
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %80, ptr nonnull align 1 %0, i64 %3, i1 false)
  br label %82

82:                                               ; preds = %70, %78
  %83 = phi ptr [ %71, %70 ], [ %79, %78 ]
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store i64 %3, ptr %84, align 8, !tbaa !101
  br label %165

85:                                               ; preds = %49
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %86 = ptrtoint ptr %0 to i64
  %87 = lshr i64 %86, 4
  %88 = and i64 %87, 15
  %89 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %88
  %90 = load ptr, ptr %89, align 8, !tbaa !65, !noalias !148
  %91 = icmp eq ptr %90, %0
  br i1 %91, label %92, label %93

92:                                               ; preds = %85
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %89, i64 24, i1 false), !tbaa.struct !70
  br label %94

93:                                               ; preds = %85
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %2, ptr noundef nonnull %0)
  br label %94

94:                                               ; preds = %92, %93
  %95 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %96 = load i64, ptr %95, align 8, !tbaa !71
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  %97 = icmp sgt i64 %96, 576460752303423487
  br i1 %97, label %98, label %99

98:                                               ; preds = %94
  tail call fastcc void @out_of_memory() #60
  unreachable

99:                                               ; preds = %94
  %100 = shl i64 %96, 3
  %101 = icmp sgt i64 %96, 0
  %102 = icmp ult i64 %100, 65
  %103 = and i1 %101, %102
  br i1 %103, label %104, label %109

104:                                              ; preds = %99
  %105 = add nuw nsw i64 %100, 32
  %106 = tail call fastcc ptr @rt_alloc(i64 noundef %105, i1 noundef zeroext true)
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 24
  store i64 1, ptr %107, align 8, !tbaa !96
  %108 = getelementptr inbounds nuw i8, ptr %106, i64 32
  store ptr %108, ptr %106, align 8, !tbaa !99
  br label %115

109:                                              ; preds = %99
  %110 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 24
  store i64 1, ptr %111, align 8, !tbaa !96
  %112 = icmp eq i64 %96, 0
  br i1 %112, label %115, label %113

113:                                              ; preds = %109
  %114 = tail call fastcc ptr @rt_alloc(i64 noundef %100, i1 noundef zeroext true)
  store ptr %114, ptr %110, align 8, !tbaa !99
  br label %115

115:                                              ; preds = %104, %109, %113
  %116 = phi ptr [ %110, %109 ], [ %110, %113 ], [ %106, %104 ]
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 16
  store i64 %96, ptr %117, align 8, !tbaa !100
  %118 = load i8, ptr %0, align 1, !tbaa !19
  %119 = icmp eq i8 %118, 0
  br i1 %119, label %165, label %120

120:                                              ; preds = %115
  %121 = getelementptr inbounds nuw i8, ptr %116, i64 8
  br label %122

122:                                              ; preds = %157, %120
  %123 = phi i8 [ %118, %120 ], [ %163, %157 ]
  %124 = phi ptr [ %0, %120 ], [ %162, %157 ]
  br label %125

125:                                              ; preds = %122, %125
  %126 = phi ptr [ %127, %125 ], [ %124, %122 ]
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 1
  %128 = load i8, ptr %127, align 1, !tbaa !19
  %129 = icmp slt i8 %128, -64
  br i1 %129, label %125, label %130, !llvm.loop !78

130:                                              ; preds = %125
  %131 = ptrtoint ptr %127 to i64
  %132 = ptrtoint ptr %124 to i64
  %133 = sub i64 %131, %132
  %134 = icmp sgt i8 %123, -1
  br i1 %134, label %135, label %138

135:                                              ; preds = %130
  %136 = zext nneg i8 %123 to i64
  %137 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %136
  br label %149

138:                                              ; preds = %130, %138
  %139 = phi ptr [ %140, %138 ], [ %124, %130 ]
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 1
  %141 = load i8, ptr %140, align 1, !tbaa !19
  %142 = icmp slt i8 %141, -64
  br i1 %142, label %138, label %143, !llvm.loop !78

143:                                              ; preds = %138
  %144 = ptrtoint ptr %140 to i64
  %145 = sub i64 %144, %132
  %146 = add i64 %145, 1
  %147 = tail call fastcc ptr @rt_alloc(i64 noundef %146, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %147, ptr noundef nonnull readonly align 1 dereferenceable(1) %124, i64 %145, i1 false)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  store i8 0, ptr %148, align 1, !tbaa !19
  br label %149

149:                                              ; preds = %135, %143
  %150 = phi ptr [ %137, %135 ], [ %147, %143 ]
  %151 = ptrtoint ptr %150 to i64
  %152 = load i64, ptr %121, align 8, !tbaa !101
  %153 = load i64, ptr %117, align 8, !tbaa !100
  %154 = icmp eq i64 %152, %153
  br i1 %154, label %155, label %157

155:                                              ; preds = %149
  tail call fastcc void @grow(ptr noundef nonnull %116)
  %156 = load i64, ptr %121, align 8, !tbaa !101
  br label %157

157:                                              ; preds = %149, %155
  %158 = phi i64 [ %156, %155 ], [ %152, %149 ]
  %159 = load ptr, ptr %116, align 8, !tbaa !99
  %160 = add i64 %158, 1
  store i64 %160, ptr %121, align 8, !tbaa !101
  %161 = getelementptr inbounds nuw i64, ptr %159, i64 %158
  store i64 %151, ptr %161, align 8, !tbaa !20
  %162 = getelementptr inbounds nuw i8, ptr %124, i64 %133
  %163 = load i8, ptr %162, align 1, !tbaa !19
  %164 = icmp eq i8 %163, 0
  br i1 %164, label %165, label %122, !llvm.loop !151

165:                                              ; preds = %157, %115, %82
  %166 = phi ptr [ %83, %82 ], [ %116, %115 ], [ %116, %157 ]
  ret ptr %166
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %3 = icmp sgt i64 %2, 576460752303423487
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #60
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, -1
  %7 = icmp ult i64 %6, 64
  br i1 %7, label %8, label %13

8:                                                ; preds = %5
  %9 = add nuw nsw i64 %2, 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 3, ptr %11, align 8, !tbaa !96
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store ptr %12, ptr %10, align 8, !tbaa !99
  br label %21

13:                                               ; preds = %5
  %14 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 3, ptr %15, align 8, !tbaa !96
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 0, ptr %18, align 8, !tbaa !100
  br label %25

19:                                               ; preds = %13
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %2, i1 noundef zeroext false)
  store ptr %20, ptr %14, align 8, !tbaa !99
  br label %21

21:                                               ; preds = %19, %8
  %22 = phi ptr [ %14, %19 ], [ %10, %8 ]
  %23 = phi ptr [ %20, %19 ], [ %12, %8 ]
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store i64 %2, ptr %24, align 8, !tbaa !100
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull align 1 %0, i64 %2, i1 false)
  br label %25

25:                                               ; preds = %17, %21
  %26 = phi ptr [ %14, %17 ], [ %22, %21 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 %2, ptr %27, align 8, !tbaa !101
  ret ptr %26
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.18, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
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
  br i1 %26, label %34, label %17, !llvm.loop !152

27:                                               ; preds = %9, %27
  %28 = phi ptr [ %32, %27 ], [ %10, %9 ]
  %29 = phi i64 [ %30, %27 ], [ 1, %9 ]
  %30 = add nuw nsw i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %4
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #64
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %27, !llvm.loop !153

34:                                               ; preds = %27, %17
  %35 = phi i64 [ %23, %17 ], [ %30, %27 ]
  %36 = icmp sgt i64 %35, 576460752303423487
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call fastcc void @out_of_memory() #60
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
  store i64 1, ptr %46, align 8, !tbaa !96
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 32
  store ptr %47, ptr %45, align 8, !tbaa !99
  br label %52

48:                                               ; preds = %38
  %49 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 24
  store i64 1, ptr %50, align 8, !tbaa !96
  %51 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef zeroext true)
  store ptr %51, ptr %49, align 8, !tbaa !99
  br label %52

52:                                               ; preds = %41, %48
  %53 = phi i64 [ %43, %41 ], [ %35, %48 ]
  %54 = phi ptr [ %45, %41 ], [ %49, %48 ]
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 16
  store i64 %53, ptr %55, align 8, !tbaa !100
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
  %66 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %62, i32 noundef %65) #64
  br label %69

67:                                               ; preds = %60
  %68 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %62, ptr noundef nonnull dereferenceable(1) %1) #64
  br label %69

69:                                               ; preds = %67, %63
  %70 = phi ptr [ %66, %63 ], [ %68, %67 ]
  %71 = ptrtoint ptr %70 to i64
  %72 = ptrtoint ptr %62 to i64
  %73 = sub i64 %71, %72
  %74 = add i64 %73, 1
  %75 = tail call fastcc ptr @rt_alloc(i64 noundef %74, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %75, ptr nonnull readonly align 1 %62, i64 %73, i1 false)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 %73
  store i8 0, ptr %76, align 1, !tbaa !19
  %77 = ptrtoint ptr %75 to i64
  %78 = load i64, ptr %59, align 8, !tbaa !101
  %79 = load i64, ptr %55, align 8, !tbaa !100
  %80 = icmp eq i64 %78, %79
  br i1 %80, label %81, label %83

81:                                               ; preds = %69
  tail call fastcc void @grow(ptr noundef nonnull %54)
  %82 = load i64, ptr %59, align 8, !tbaa !101
  br label %83

83:                                               ; preds = %69, %81
  %84 = phi i64 [ %82, %81 ], [ %78, %69 ]
  %85 = load ptr, ptr %54, align 8, !tbaa !99
  %86 = add i64 %84, 1
  store i64 %86, ptr %59, align 8, !tbaa !101
  %87 = getelementptr inbounds nuw i64, ptr %85, i64 %84
  store i64 %77, ptr %87, align 8, !tbaa !20
  %88 = getelementptr inbounds nuw i8, ptr %70, i64 %4
  %89 = add nsw i64 %61, -1
  %90 = icmp eq i64 %89, 0
  br i1 %90, label %91, label %60, !llvm.loop !154

91:                                               ; preds = %83, %52
  %92 = phi ptr [ %0, %52 ], [ %88, %83 ]
  %93 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %92) #64
  %94 = add i64 %93, 1
  %95 = tail call fastcc ptr @rt_alloc(i64 noundef %94, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %95, ptr nonnull readonly align 1 %92, i64 %93, i1 false)
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 %93
  store i8 0, ptr %96, align 1, !tbaa !19
  %97 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !101
  %99 = load i64, ptr %55, align 8, !tbaa !100
  %100 = icmp eq i64 %98, %99
  br i1 %100, label %101, label %103

101:                                              ; preds = %91
  tail call fastcc void @grow(ptr noundef nonnull %54)
  %102 = load i64, ptr %97, align 8, !tbaa !101
  br label %103

103:                                              ; preds = %91, %101
  %104 = phi i64 [ %102, %101 ], [ %98, %91 ]
  %105 = ptrtoint ptr %95 to i64
  %106 = load ptr, ptr %54, align 8, !tbaa !99
  %107 = add i64 %104, 1
  store i64 %107, ptr %97, align 8, !tbaa !101
  %108 = getelementptr inbounds nuw i64, ptr %106, i64 %104
  store i64 %105, ptr %108, align 8, !tbaa !20
  ret ptr %54
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !96
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 0, ptr %4, align 8, !tbaa !100
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %48, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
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

15:                                               ; preds = %12, %45
  %16 = phi i8 [ %14, %12 ], [ %46, %45 ]
  %17 = phi ptr [ %13, %12 ], [ %20, %45 ]
  br label %9, !llvm.loop !155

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
  br label %18, !llvm.loop !156

24:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  %25 = icmp ugt ptr %20, %11
  br i1 %25, label %26, label %45

26:                                               ; preds = %24
  %27 = ptrtoint ptr %20 to i64
  %28 = ptrtoint ptr %11 to i64
  %29 = sub i64 %27, %28
  %30 = add i64 %29, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr nonnull readonly align 1 %11, i64 %29, i1 false)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  store i8 0, ptr %32, align 1, !tbaa !19
  %33 = ptrtoint ptr %31 to i64
  %34 = load i64, ptr %8, align 8, !tbaa !101
  %35 = load i64, ptr %4, align 8, !tbaa !100
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %8, align 8, !tbaa !101
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %2, align 8, !tbaa !99
  %42 = add i64 %40, 1
  store i64 %42, ptr %8, align 8, !tbaa !101
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %40
  store i64 %33, ptr %43, align 8, !tbaa !20
  %44 = load i8, ptr %20, align 1, !tbaa !19
  br label %45

45:                                               ; preds = %39, %24
  %46 = phi i8 [ %44, %39 ], [ %19, %24 ]
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %15

48:                                               ; preds = %45, %1
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_lines(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !96
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 0, ptr %4, align 8, !tbaa !100
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %43, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %9

9:                                                ; preds = %7, %31
  %10 = phi ptr [ %0, %7 ], [ %40, %31 ]
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.6) #64
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %20, label %13

13:                                               ; preds = %9
  %14 = getelementptr i8, ptr %10, i64 %11
  %15 = getelementptr i8, ptr %14, i64 -1
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 13
  %18 = sext i1 %17 to i64
  %19 = add i64 %11, %18
  br label %20

20:                                               ; preds = %13, %9
  %21 = phi i64 [ 0, %9 ], [ %19, %13 ]
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull readonly align 1 %10, i64 %21, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %24, align 1, !tbaa !19
  %25 = ptrtoint ptr %23 to i64
  %26 = load i64, ptr %8, align 8, !tbaa !101
  %27 = load i64, ptr %4, align 8, !tbaa !100
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %8, align 8, !tbaa !101
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %2, align 8, !tbaa !99
  %34 = add i64 %32, 1
  store i64 %34, ptr %8, align 8, !tbaa !101
  %35 = getelementptr inbounds nuw i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !157

43:                                               ; preds = %31, %1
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
  tail call void @rt_fail(ptr noundef nonnull @.str.19, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  %8 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %9 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %10, align 8, !tbaa !96
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store i64 0, ptr %11, align 8, !tbaa !100
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !101
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %105, label %15

15:                                               ; preds = %7
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 8
  br label %21

19:                                               ; preds = %86
  %20 = icmp eq ptr %88, null
  br i1 %20, label %105, label %92

21:                                               ; preds = %15, %86
  %22 = phi ptr [ null, %15 ], [ %88, %86 ]
  %23 = phi i64 [ 0, %15 ], [ %87, %86 ]
  %24 = phi i64 [ 0, %15 ], [ %89, %86 ]
  %25 = load i64, ptr %16, align 8, !tbaa !96
  %26 = icmp ult i64 %25, 2
  br i1 %26, label %27, label %31

27:                                               ; preds = %21
  %28 = load ptr, ptr %8, align 8, !tbaa !99
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %24
  %30 = load i64, ptr %29, align 8, !tbaa !20
  br label %46

31:                                               ; preds = %21
  %32 = icmp eq i64 %25, 2
  %33 = load ptr, ptr %8, align 8, !tbaa !99
  br i1 %32, label %34, label %38

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i32, ptr %33, i64 %24
  %36 = load i32, ptr %35, align 4, !tbaa !6
  %37 = sext i32 %36 to i64
  br label %46

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw i8, ptr %33, i64 %24
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = icmp eq i64 %25, 3
  %42 = zext i8 %40 to i64
  %43 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %42
  %44 = ptrtoint ptr %43 to i64
  %45 = select i1 %41, i64 %42, i64 %44
  br label %46

46:                                               ; preds = %27, %34, %38
  %47 = phi i64 [ %30, %27 ], [ %37, %34 ], [ %45, %38 ]
  %48 = inttoptr i64 %47 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %49 = lshr i64 %47, 4
  %50 = and i64 %49, 15
  %51 = getelementptr inbounds nuw %struct.Known, ptr @known, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !65, !noalias !158
  %53 = icmp eq ptr %52, %48
  br i1 %53, label %54, label %55

54:                                               ; preds = %46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(24) %51, i64 24, i1 false), !tbaa.struct !70
  br label %56

55:                                               ; preds = %46
  call fastcc void @count_letters(ptr dead_on_unwind nonnull writable sret(%struct.Known) align 8 %4, ptr noundef %48)
  br label %56

56:                                               ; preds = %54, %55
  %57 = load i64, ptr %17, align 8, !tbaa !71
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  %58 = icmp eq ptr %22, null
  br i1 %58, label %86, label %59

59:                                               ; preds = %56
  %60 = add i64 %23, 1
  %61 = add i64 %60, %57
  %62 = icmp sgt i64 %61, %1
  br i1 %62, label %74, label %63

63:                                               ; preds = %59
  %64 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %22) #64
  %65 = add i64 %64, 2
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %66, ptr nonnull readonly align 1 %22, i64 %64, i1 false)
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 %64
  store i16 32, ptr %67, align 1
  %68 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %66) #64
  %69 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #64
  %70 = add i64 %69, 1
  %71 = add i64 %70, %68
  %72 = tail call fastcc ptr @rt_alloc(i64 noundef %71, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %72, ptr nonnull readonly align 1 %66, i64 %68, i1 false)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 %68
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 1 %48, i64 %70, i1 false)
  br label %86

74:                                               ; preds = %59
  %75 = ptrtoint ptr %22 to i64
  %76 = load i64, ptr %18, align 8, !tbaa !101
  %77 = load i64, ptr %11, align 8, !tbaa !100
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %80 = load i64, ptr %18, align 8, !tbaa !101
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = load ptr, ptr %9, align 8, !tbaa !99
  %84 = add i64 %82, 1
  store i64 %84, ptr %18, align 8, !tbaa !101
  %85 = getelementptr inbounds nuw i64, ptr %83, i64 %82
  store i64 %75, ptr %85, align 8, !tbaa !20
  br label %86

86:                                               ; preds = %81, %56, %63
  %87 = phi i64 [ %61, %63 ], [ %57, %56 ], [ %57, %81 ]
  %88 = phi ptr [ %72, %63 ], [ %48, %56 ], [ %48, %81 ]
  %89 = add nuw nsw i64 %24, 1
  %90 = load i64, ptr %12, align 8, !tbaa !101
  %91 = icmp ult i64 %89, %90
  br i1 %91, label %21, label %19, !llvm.loop !161

92:                                               ; preds = %19
  %93 = ptrtoint ptr %88 to i64
  %94 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !101
  %96 = load i64, ptr %11, align 8, !tbaa !100
  %97 = icmp eq i64 %95, %96
  br i1 %97, label %98, label %100

98:                                               ; preds = %92
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %99 = load i64, ptr %94, align 8, !tbaa !101
  br label %100

100:                                              ; preds = %92, %98
  %101 = phi i64 [ %99, %98 ], [ %95, %92 ]
  %102 = load ptr, ptr %9, align 8, !tbaa !99
  %103 = add i64 %101, 1
  store i64 %103, ptr %94, align 8, !tbaa !101
  %104 = getelementptr inbounds nuw i64, ptr %102, i64 %101
  store i64 %93, ptr %104, align 8, !tbaa !20
  br label %105

105:                                              ; preds = %7, %100, %19
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !96
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 0, ptr %4, align 8, !tbaa !100
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %88, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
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

26:                                               ; preds = %22, %85
  %27 = phi i8 [ %24, %22 ], [ %86, %85 ]
  %28 = phi ptr [ %23, %22 ], [ %34, %85 ]
  br label %9, !llvm.loop !162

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
  br label %32, !llvm.loop !163

65:                                               ; preds = %45
  br i1 %47, label %66, label %85

66:                                               ; preds = %55, %65
  %67 = ptrtoint ptr %34 to i64
  %68 = ptrtoint ptr %31 to i64
  %69 = sub i64 %67, %68
  %70 = add i64 %69, 1
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %31, i64 %69, i1 false)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %8, align 8, !tbaa !101
  %75 = load i64, ptr %4, align 8, !tbaa !100
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %8, align 8, !tbaa !101
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %2, align 8, !tbaa !99
  %82 = add i64 %80, 1
  store i64 %82, ptr %8, align 8, !tbaa !101
  %83 = getelementptr inbounds nuw i64, ptr %81, i64 %80
  store i64 %73, ptr %83, align 8, !tbaa !20
  %84 = load i8, ptr %34, align 1, !tbaa !19
  br label %85

85:                                               ; preds = %79, %65
  %86 = phi i8 [ %84, %79 ], [ %33, %65 ]
  %87 = icmp eq i8 %86, 0
  br i1 %87, label %88, label %26

88:                                               ; preds = %85, %1
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %0, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !164
  %7 = icmp ne i64 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 29
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !168
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_filled(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr %0, align 8, !tbaa !24
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7, !prof !169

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
  store i64 %1, ptr %6, align 8, !tbaa !96
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %7, align 8, !tbaa !100
  br label %15

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %10 = trunc i64 %1 to i8
  %11 = and i8 %10, 1
  store i8 %11, ptr %9, align 4, !tbaa !164
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 29
  %13 = lshr i8 %10, 1
  %14 = and i8 %13, 1
  store i8 %14, ptr %12, align 1, !tbaa !168
  br label %15

15:                                               ; preds = %8, %5
  store ptr %4, ptr %0, align 8, !tbaa !24
  ret ptr %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal nonnull ptr @rt_seen(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = load ptr, ptr %0, align 8, !tbaa !24
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %12, !prof !169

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
  %5 = load i8, ptr %4, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !170

21:                                               ; preds = %2
  %22 = xor i64 %1, -3750763034362895579
  br label %23

23:                                               ; preds = %11, %7, %21
  %24 = phi i64 [ %22, %21 ], [ -3750763034362895579, %7 ], [ %17, %11 ]
  %25 = mul i64 %24, -7046029254386353131
  %26 = lshr i64 %25, 32
  %27 = trunc nuw i64 %26 to i32
  %28 = or i32 %27, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %29 = call fastcc i64 @find_entry(ptr noundef nonnull %0, i64 noundef %1, i32 noundef %28, ptr noundef %3)
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %35

31:                                               ; preds = %23
  %32 = load ptr, ptr %0, align 8, !tbaa !171
  %33 = getelementptr inbounds nuw %struct.Entry, ptr %32, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  br label %177

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %37 = load i32, ptr %36, align 4, !tbaa !172
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i32, ptr %38, align 8, !tbaa !173
  %40 = icmp eq i32 %37, %39
  br i1 %40, label %41, label %138

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load i32, ptr %42, align 8, !tbaa !174
  %44 = zext i32 %43 to i64
  %45 = shl nuw nsw i64 %44, 1
  br label %46

46:                                               ; preds = %46, %41
  %47 = phi i64 [ 4, %41 ], [ %49, %46 ]
  %48 = icmp samesign ult i64 %47, %45
  %49 = shl nuw nsw i64 %47, 1
  br i1 %48, label %46, label %50, !llvm.loop !175

50:                                               ; preds = %46
  %51 = icmp samesign ugt i64 %47, 536870912
  br i1 %51, label %52, label %53

52:                                               ; preds = %50
  tail call fastcc void @out_of_memory() #60
  unreachable

53:                                               ; preds = %50
  %54 = load ptr, ptr %0, align 8, !tbaa !171
  %55 = shl nuw nsw i64 %47, 4
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %57 = load i8, ptr %56, align 1, !tbaa !168, !range !44, !noundef !76
  %58 = trunc nuw i8 %57 to i1
  %59 = tail call fastcc ptr @rt_alloc(i64 noundef %55, i1 noundef zeroext %58)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %61 = load ptr, ptr %60, align 8, !tbaa !176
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
  %72 = load i32, ptr %36, align 4, !tbaa !172
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %81

74:                                               ; preds = %71
  store ptr %59, ptr %0, align 8, !tbaa !171
  store ptr %66, ptr %60, align 8, !tbaa !176
  %75 = trunc nuw nsw i64 %47 to i32
  store i32 %75, ptr %38, align 8, !tbaa !173
  br label %136

76:                                               ; preds = %96
  store ptr %59, ptr %0, align 8, !tbaa !171
  store ptr %66, ptr %60, align 8, !tbaa !176
  %77 = trunc nuw nsw i64 %47 to i32
  store i32 %77, ptr %38, align 8, !tbaa !173
  store i32 %98, ptr %36, align 4, !tbaa !172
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %90, ptr noundef nonnull align 8 dereferenceable(16) %91, i64 16, i1 false), !tbaa.struct !125
  %92 = load i32, ptr %85, align 4, !tbaa !6
  %93 = add i32 %84, 1
  %94 = getelementptr inbounds nuw i32, ptr %66, i64 %89
  store i32 %92, ptr %94, align 4, !tbaa !6
  %95 = load i32, ptr %36, align 4, !tbaa !172
  br label %96

96:                                               ; preds = %88, %81
  %97 = phi i32 [ %95, %88 ], [ %82, %81 ]
  %98 = phi i32 [ %93, %88 ], [ %84, %81 ]
  %99 = add nuw nsw i64 %83, 1
  %100 = zext i32 %97 to i64
  %101 = icmp samesign ult i64 %99, %100
  br i1 %101, label %81, label %76, !llvm.loop !177

102:                                              ; preds = %133
  %103 = load i32, ptr %38, align 8, !tbaa !173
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
  br i1 %124, label %126, label %118, !llvm.loop !178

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
  br i1 %135, label %136, label %102, !llvm.loop !179

136:                                              ; preds = %133, %74, %76
  tail call fastcc void @give_back(ptr noundef %54)
  tail call fastcc void @give_back(ptr noundef %61)
  %137 = load i32, ptr %36, align 4, !tbaa !172
  br label %138

138:                                              ; preds = %136, %35
  %139 = phi i32 [ %137, %136 ], [ %37, %35 ]
  %140 = load ptr, ptr %0, align 8, !tbaa !171
  %141 = zext i32 %139 to i64
  %142 = getelementptr inbounds nuw %struct.Entry, ptr %140, i64 %141
  store i64 %1, ptr %142, align 8, !tbaa !20
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 8
  store i64 0, ptr %143, align 8, !tbaa !20
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %145 = load ptr, ptr %144, align 8, !tbaa !176
  %146 = getelementptr inbounds nuw i32, ptr %145, i64 %141
  store i32 %28, ptr %146, align 4, !tbaa !6
  %147 = load i32, ptr %36, align 4, !tbaa !172
  %148 = add i32 %147, 1
  store i32 %148, ptr %36, align 4, !tbaa !172
  %149 = load i32, ptr %38, align 8, !tbaa !173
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
  br i1 %166, label %168, label %160, !llvm.loop !178

168:                                              ; preds = %160
  %169 = getelementptr inbounds nuw i32, ptr %153, i64 %163
  %170 = sub i32 0, %154
  %171 = and i32 %158, %170
  %172 = or i32 %171, %148
  store i32 %172, ptr %169, align 4, !tbaa !6
  br label %173

173:                                              ; preds = %138, %168
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %175 = load i32, ptr %174, align 8, !tbaa !174
  %176 = add i32 %175, 1
  store i32 %176, ptr %174, align 8, !tbaa !174
  br label %177

177:                                              ; preds = %173, %31
  %178 = phi ptr [ %34, %31 ], [ %143, %173 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret ptr %178
}

; Function Attrs: inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i64 -1, 4294967295) i64 @find_entry(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2, ptr noundef nonnull writeonly captures(none) %3) unnamed_addr #30 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i32, ptr %5, align 8, !tbaa !174
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %139, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i32, ptr %9, align 8, !tbaa !173
  %11 = icmp ult i32 %10, 9
  br i1 %11, label %12, label %66

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %14 = load i32, ptr %13, align 4, !tbaa !172
  %15 = zext i32 %14 to i64
  %16 = icmp eq i32 %14, 0
  br i1 %16, label %139, label %17

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %19 = load ptr, ptr %18, align 8, !tbaa !176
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
  %30 = load ptr, ptr %0, align 8, !tbaa !171
  %31 = getelementptr inbounds nuw %struct.Entry, ptr %30, i64 %25
  %32 = load i64, ptr %31, align 8, !tbaa !180
  %33 = icmp eq i64 %32, %1
  br i1 %33, label %139, label %34

34:                                               ; preds = %29
  %35 = load i8, ptr %20, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %65, label %139, label %24, !llvm.loop !182

66:                                               ; preds = %8
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %68 = load ptr, ptr %67, align 8, !tbaa !176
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
  %98 = load ptr, ptr %0, align 8, !tbaa !171
  %99 = getelementptr inbounds nuw %struct.Entry, ptr %98, i64 %97
  %100 = load i64, ptr %99, align 8, !tbaa !180
  %101 = icmp eq i64 %100, %1
  br i1 %101, label %131, label %102

102:                                              ; preds = %95
  %103 = load i8, ptr %81, align 4, !tbaa !164, !range !44, !noundef !76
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
  store i64 %2, ptr %9, align 8, !tbaa !96
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 0, ptr %10, align 8, !tbaa !100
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
  store i8 %12, ptr %11, align 4, !tbaa !164
  %13 = icmp ne i64 %3, 0
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 29
  %15 = zext i1 %13 to i8
  store i8 %15, ptr %14, align 1, !tbaa !168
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
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #31 {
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
  %11 = load i64, ptr %10, align 8, !tbaa !101
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %82, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %15

15:                                               ; preds = %13, %38
  %16 = phi i64 [ 0, %13 ], [ %41, %38 ]
  %17 = load i64, ptr %14, align 8, !tbaa !96
  %18 = icmp ult i64 %17, 2
  br i1 %18, label %19, label %23

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8, !tbaa !99
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %16
  %22 = load i64, ptr %21, align 8, !tbaa !20
  br label %38

23:                                               ; preds = %15
  %24 = icmp eq i64 %17, 2
  %25 = load ptr, ptr %0, align 8, !tbaa !99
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
  %42 = load i64, ptr %10, align 8, !tbaa !101
  %43 = icmp ult i64 %41, %42
  br i1 %43, label %15, label %82, !llvm.loop !183

44:                                               ; preds = %4
  %45 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.21, i64 noundef 6) #64
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %53

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %49 = load i32, ptr %48, align 8, !tbaa !174
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %53

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 28
  store i8 1, ptr %52, align 4, !tbaa !164
  br label %53

53:                                               ; preds = %51, %47, %44
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #64
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 2
  %56 = load i8, ptr %55, align 1, !tbaa !19
  switch i8 %56, label %82 [
    i8 91, label %57
    i8 123, label %57
  ]

57:                                               ; preds = %53, %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %59 = load i32, ptr %58, align 4, !tbaa !172
  %60 = icmp eq i32 %59, 0
  br i1 %60, label %82, label %61

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %63

63:                                               ; preds = %61, %77
  %64 = phi i32 [ %59, %61 ], [ %78, %77 ]
  %65 = phi i64 [ 0, %61 ], [ %79, %77 ]
  %66 = load ptr, ptr %62, align 8, !tbaa !176
  %67 = getelementptr inbounds nuw i32, ptr %66, i64 %65
  %68 = load i32, ptr %67, align 4, !tbaa !6
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %77, label %70

70:                                               ; preds = %63
  %71 = load ptr, ptr %0, align 8, !tbaa !171
  %72 = getelementptr inbounds nuw %struct.Entry, ptr %71, i64 %65
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !184
  %75 = inttoptr i64 %74 to ptr
  tail call void @rt_text_keys(ptr noundef %75, ptr noundef nonnull %55)
  %76 = load i32, ptr %58, align 4, !tbaa !172
  br label %77

77:                                               ; preds = %63, %70
  %78 = phi i32 [ %64, %63 ], [ %76, %70 ]
  %79 = add nuw nsw i64 %65, 1
  %80 = zext i32 %78 to i64
  %81 = icmp samesign ult i64 %79, %80
  br i1 %81, label %63, label %82, !llvm.loop !185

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
define internal range(i64 -1, 4294967295) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #32 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !170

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret i64 %29
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_map_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %21, label %24, label %12, !llvm.loop !170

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  tail call void @rt_fail(ptr noundef %42, i32 noundef %2) #60
  unreachable

43:                                               ; preds = %24
  %44 = load ptr, ptr %0, align 8, !tbaa !171
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %30
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !184
  ret i64 %47
}

; Function Attrs: nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #32 {
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %21, label %24, label %12, !llvm.loop !170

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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %37, label %32

32:                                               ; preds = %24
  %33 = load ptr, ptr %0, align 8, !tbaa !171
  %34 = getelementptr inbounds nuw %struct.Entry, ptr %33, i64 %30
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !184
  br label %37

37:                                               ; preds = %24, %32
  %38 = phi i64 [ %36, %32 ], [ %2, %24 ]
  ret i64 %38
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %5 = load i8, ptr %4, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %20, label %23, label %11, !llvm.loop !170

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
  %33 = load i32, ptr %32, align 8, !tbaa !173
  %34 = icmp ugt i32 %33, 8
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %36 = load ptr, ptr %35, align 8, !tbaa !176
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
  %44 = load ptr, ptr %0, align 8, !tbaa !171
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %29
  %46 = getelementptr inbounds nuw i32, ptr %36, i64 %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %45, i8 0, i64 16, i1 false)
  store i32 0, ptr %46, align 4, !tbaa !6
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %48 = load i32, ptr %47, align 8, !tbaa !174
  %49 = add i32 %48, -1
  store i32 %49, ptr %47, align 8, !tbaa !174
  br label %50

50:                                               ; preds = %23, %43
  %51 = phi i64 [ 1, %43 ], [ 0, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret i64 %51
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i8, ptr %2, align 4, !tbaa !164, !range !44, !noundef !76
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %5 = load i8, ptr %4, align 1, !tbaa !168, !range !44, !noundef !76
  %6 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 28
  store i8 %3, ptr %7, align 4, !tbaa !164
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 29
  store i8 %5, ptr %8, align 1, !tbaa !168
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %10 = load i32, ptr %9, align 4, !tbaa !172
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
  %18 = load ptr, ptr %13, align 8, !tbaa !176
  %19 = getelementptr inbounds nuw i32, ptr %18, i64 %17
  %20 = load i32, ptr %19, align 4, !tbaa !6
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %30, label %22

22:                                               ; preds = %15
  %23 = load ptr, ptr %0, align 8, !tbaa !171
  %24 = getelementptr inbounds nuw %struct.Entry, ptr %23, i64 %17
  %25 = load i64, ptr %24, align 8, !tbaa !180
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load i64, ptr %26, align 8, !tbaa !184
  %28 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %25)
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i32, ptr %9, align 4, !tbaa !172
  br label %30

30:                                               ; preds = %15, %22
  %31 = phi i32 [ %16, %15 ], [ %29, %22 ]
  %32 = add nuw nsw i64 %17, 1
  %33 = zext i32 %31 to i64
  %34 = icmp samesign ult i64 %32, %33
  br i1 %34, label %15, label %14, !llvm.loop !186
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 4294967296) i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #25 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !174
  %4 = zext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %4 = load i32, ptr %3, align 4, !tbaa !172
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %18

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !176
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
  br i1 %17, label %18, label %10, !llvm.loop !187

18:                                               ; preds = %10, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %11, %10 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = load ptr, ptr %0, align 8, !tbaa !171
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !180
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = load ptr, ptr %0, align 8, !tbaa !171
  %4 = getelementptr inbounds %struct.Entry, ptr %3, i64 %1
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !184
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i32, ptr %2, align 8, !tbaa !174
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %6 = load i8, ptr %5, align 4, !tbaa !164, !range !44, !noundef !76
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
  store i64 %8, ptr %17, align 8, !tbaa !96
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !99
  br label %25

19:                                               ; preds = %1
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %8, ptr %21, align 8, !tbaa !96
  %22 = icmp eq i32 %3, 0
  br i1 %22, label %25, label %23

23:                                               ; preds = %19
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %7)
  store ptr %24, ptr %20, align 8, !tbaa !99
  br label %25

25:                                               ; preds = %14, %19, %23
  %26 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store i64 %4, ptr %27, align 8, !tbaa !100
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %29 = load i32, ptr %28, align 4, !tbaa !172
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
  %38 = load ptr, ptr %32, align 8, !tbaa !176
  %39 = getelementptr inbounds nuw i32, ptr %38, i64 %37
  %40 = load i32, ptr %39, align 4, !tbaa !6
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %67, label %42

42:                                               ; preds = %36
  %43 = load ptr, ptr %0, align 8, !tbaa !171
  %44 = getelementptr inbounds nuw %struct.Entry, ptr %43, i64 %37
  %45 = load i64, ptr %44, align 8, !tbaa !180
  %46 = load i64, ptr %33, align 8, !tbaa !96
  %47 = icmp ne i64 %46, 2
  %48 = add i64 %45, 2147483648
  %49 = icmp ult i64 %48, 4294967296
  %50 = select i1 %47, i1 true, i1 %49
  br i1 %50, label %53, label %51

51:                                               ; preds = %42
  tail call fastcc void @widen(ptr noundef nonnull %26, i64 noundef %45)
  %52 = load i64, ptr %33, align 8, !tbaa !96
  br label %53

53:                                               ; preds = %51, %42
  %54 = phi i64 [ %52, %51 ], [ %46, %42 ]
  %55 = icmp eq i64 %54, 2
  br i1 %55, label %56, label %62

56:                                               ; preds = %53
  %57 = trunc i64 %45 to i32
  %58 = load ptr, ptr %26, align 8, !tbaa !99
  %59 = load i64, ptr %34, align 8, !tbaa !101
  %60 = add i64 %59, 1
  store i64 %60, ptr %34, align 8, !tbaa !101
  %61 = getelementptr inbounds nuw i32, ptr %58, i64 %59
  store i32 %57, ptr %61, align 4, !tbaa !6
  br label %67

62:                                               ; preds = %53
  %63 = load ptr, ptr %26, align 8, !tbaa !99
  %64 = load i64, ptr %34, align 8, !tbaa !101
  %65 = add i64 %64, 1
  store i64 %65, ptr %34, align 8, !tbaa !101
  %66 = getelementptr inbounds nuw i64, ptr %63, i64 %64
  store i64 %45, ptr %66, align 8, !tbaa !20
  br label %67

67:                                               ; preds = %56, %62, %36
  %68 = add nuw nsw i64 %37, 1
  %69 = load i32, ptr %28, align 4, !tbaa !172
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %36, label %35, !llvm.loop !188
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 8, !tbaa !174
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
  store i64 %1, ptr %17, align 8, !tbaa !96
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  store ptr %18, ptr %16, align 8, !tbaa !99
  br label %26

19:                                               ; preds = %2
  %20 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %1, ptr %21, align 8, !tbaa !96
  %22 = icmp eq i32 %4, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %19
  %24 = icmp eq i64 %1, 1
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext %24)
  store ptr %25, ptr %20, align 8, !tbaa !99
  br label %26

26:                                               ; preds = %14, %19, %23
  %27 = phi ptr [ %20, %19 ], [ %20, %23 ], [ %16, %14 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 %5, ptr %28, align 8, !tbaa !100
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %30 = load i32, ptr %29, align 4, !tbaa !172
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
  %40 = load ptr, ptr %34, align 8, !tbaa !176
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
  br i1 %48, label %51, label %41, !llvm.loop !187

49:                                               ; preds = %41
  %50 = icmp sgt i64 %42, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %102, %46, %26
  ret ptr %27

52:                                               ; preds = %49
  %53 = load ptr, ptr %0, align 8, !tbaa !171
  %54 = getelementptr inbounds nuw %struct.Entry, ptr %53, i64 %42
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %56 = load i64, ptr %55, align 8, !tbaa !184
  %57 = load i64, ptr %35, align 8, !tbaa !96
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
  %75 = load i64, ptr %36, align 8, !tbaa !101
  %76 = load i64, ptr %28, align 8, !tbaa !100
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %27)
  %79 = load i64, ptr %36, align 8, !tbaa !101
  br label %80

80:                                               ; preds = %78, %74
  %81 = phi i64 [ %79, %78 ], [ %75, %74 ]
  %82 = load i64, ptr %35, align 8, !tbaa !96
  %83 = icmp ult i64 %82, 2
  br i1 %83, label %84, label %87

84:                                               ; preds = %80
  %85 = load ptr, ptr %27, align 8, !tbaa !99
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
  %90 = load ptr, ptr %27, align 8, !tbaa !99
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
  %99 = load ptr, ptr %27, align 8, !tbaa !99
  %100 = getelementptr inbounds i8, ptr %99, i64 %81
  store i8 %98, ptr %100, align 1, !tbaa !19
  %101 = load i64, ptr %36, align 8, !tbaa !101
  br label %102

102:                                              ; preds = %84, %88, %97
  %103 = phi i64 [ %81, %84 ], [ %81, %88 ], [ %101, %97 ]
  %104 = add i64 %103, 1
  store i64 %104, ptr %36, align 8, !tbaa !101
  %105 = add nuw nsw i64 %42, 1
  %106 = load i32, ptr %29, align 4, !tbaa !172
  %107 = zext i32 %106 to i64
  %108 = icmp samesign ult i64 %105, %107
  br i1 %108, label %37, label %51, !llvm.loop !189
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = icmp ne i64 %1, 0
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %6 = zext i1 %4 to i8
  store i8 %6, ptr %5, align 4, !tbaa !164
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 29
  store i8 %6, ptr %7, align 1, !tbaa !168
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !101
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %14

13:                                               ; preds = %37, %2
  ret ptr %3

14:                                               ; preds = %11, %37
  %15 = phi i64 [ 0, %11 ], [ %42, %37 ]
  %16 = load i64, ptr %12, align 8, !tbaa !96
  %17 = icmp ult i64 %16, 2
  br i1 %17, label %18, label %22

18:                                               ; preds = %14
  %19 = load ptr, ptr %0, align 8, !tbaa !99
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %15
  %21 = load i64, ptr %20, align 8, !tbaa !20
  br label %37

22:                                               ; preds = %14
  %23 = icmp eq i64 %16, 2
  %24 = load ptr, ptr %0, align 8, !tbaa !99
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
  %43 = load i64, ptr %8, align 8, !tbaa !101
  %44 = icmp ult i64 %42, %43
  br i1 %44, label %14, label %13, !llvm.loop !190
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_flat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 %1, ptr %4, align 8, !tbaa !96
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %5, align 8, !tbaa !100
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !101
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %12

11:                                               ; preds = %35, %2
  ret ptr %3

12:                                               ; preds = %9, %35
  %13 = phi i64 [ 0, %9 ], [ %38, %35 ]
  %14 = load i64, ptr %10, align 8, !tbaa !96
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !99
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !99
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
  %39 = load i64, ptr %6, align 8, !tbaa !101
  %40 = icmp ult i64 %38, %39
  br i1 %40, label %12, label %11, !llvm.loop !191
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_chunks(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.24, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 24
  store i64 1, ptr %8, align 8, !tbaa !96
  %9 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store i64 0, ptr %9, align 8, !tbaa !100
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !101
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %15

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %16

15:                                               ; preds = %29, %6
  ret ptr %7

16:                                               ; preds = %13, %29
  %17 = phi i64 [ 0, %13 ], [ %21, %29 ]
  %18 = sub nsw i64 %11, %17
  %19 = icmp slt i64 %1, %18
  %20 = add nuw nsw i64 %17, %1
  %21 = select i1 %19, i64 %20, i64 %11
  %22 = tail call ptr @rt_list_slice(ptr noundef %0, i64 noundef %17, i64 noundef %21)
  %23 = ptrtoint ptr %22 to i64
  %24 = load i64, ptr %14, align 8, !tbaa !101
  %25 = load i64, ptr %9, align 8, !tbaa !100
  %26 = icmp eq i64 %24, %25
  br i1 %26, label %27, label %29

27:                                               ; preds = %16
  tail call fastcc void @grow(ptr noundef nonnull %7)
  %28 = load i64, ptr %14, align 8, !tbaa !101
  br label %29

29:                                               ; preds = %16, %27
  %30 = phi i64 [ %28, %27 ], [ %24, %16 ]
  %31 = load ptr, ptr %7, align 8, !tbaa !99
  %32 = add i64 %30, 1
  store i64 %32, ptr %14, align 8, !tbaa !101
  %33 = getelementptr inbounds nuw i64, ptr %31, i64 %30
  store i64 %23, ptr %33, align 8, !tbaa !20
  %34 = icmp slt i64 %21, %11
  br i1 %34, label %16, label %15, !llvm.loop !192
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_by(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = icmp ne i64 %2, 0
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %8 = zext i1 %6 to i8
  store i8 %8, ptr %7, align 4, !tbaa !164
  %9 = icmp ne i64 %3, 0
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 29
  %11 = zext i1 %9 to i8
  store i8 %11, ptr %10, align 1, !tbaa !168
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !101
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
  %21 = load i64, ptr %16, align 8, !tbaa !96
  %22 = icmp ult i64 %21, 2
  br i1 %22, label %23, label %27

23:                                               ; preds = %19
  %24 = load ptr, ptr %1, align 8, !tbaa !99
  %25 = getelementptr inbounds nuw i64, ptr %24, i64 %20
  %26 = load i64, ptr %25, align 8, !tbaa !20
  br label %42

27:                                               ; preds = %19
  %28 = icmp eq i64 %21, 2
  %29 = load ptr, ptr %1, align 8, !tbaa !99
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
  %44 = load i64, ptr %17, align 8, !tbaa !96
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %42
  %47 = load ptr, ptr %0, align 8, !tbaa !99
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %20
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %42
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %0, align 8, !tbaa !99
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
  %69 = load i64, ptr %12, align 8, !tbaa !101
  %70 = icmp ult i64 %68, %69
  br i1 %70, label %19, label %18, !llvm.loop !193
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = icmp ne i64 %2, 0
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %7 = zext i1 %5 to i8
  store i8 %7, ptr %6, align 4, !tbaa !164
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 29
  store i8 1, ptr %8, align 1, !tbaa !168
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !101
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
  %18 = load i64, ptr %13, align 8, !tbaa !96
  %19 = icmp ult i64 %18, 2
  br i1 %19, label %20, label %24

20:                                               ; preds = %16
  %21 = load ptr, ptr %1, align 8, !tbaa !99
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !20
  br label %39

24:                                               ; preds = %16
  %25 = icmp eq i64 %18, 2
  %26 = load ptr, ptr %1, align 8, !tbaa !99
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
  %45 = load i64, ptr %14, align 8, !tbaa !96
  %46 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 24
  store i64 %45, ptr %47, align 8, !tbaa !96
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store i64 0, ptr %48, align 8, !tbaa !100
  %49 = ptrtoint ptr %46 to i64
  store i64 %49, ptr %41, align 8, !tbaa !20
  br label %50

50:                                               ; preds = %44, %39
  %51 = phi i64 [ %49, %44 ], [ %42, %39 ]
  %52 = inttoptr i64 %51 to ptr
  %53 = load i64, ptr %14, align 8, !tbaa !96
  %54 = icmp ult i64 %53, 2
  br i1 %54, label %55, label %59

55:                                               ; preds = %50
  %56 = load ptr, ptr %0, align 8, !tbaa !99
  %57 = getelementptr inbounds nuw i64, ptr %56, i64 %17
  %58 = load i64, ptr %57, align 8, !tbaa !20
  br label %74

59:                                               ; preds = %50
  %60 = icmp eq i64 %53, 2
  %61 = load ptr, ptr %0, align 8, !tbaa !99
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
  %77 = load i64, ptr %76, align 8, !tbaa !96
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
  %96 = load i64, ptr %95, align 8, !tbaa !101
  %97 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %98 = load i64, ptr %97, align 8, !tbaa !100
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %94
  tail call fastcc void @grow(ptr noundef nonnull %52)
  %101 = load i64, ptr %95, align 8, !tbaa !101
  br label %102

102:                                              ; preds = %100, %94
  %103 = phi i64 [ %101, %100 ], [ %96, %94 ]
  %104 = load i64, ptr %76, align 8, !tbaa !96
  %105 = icmp ult i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %102
  %107 = load ptr, ptr %52, align 8, !tbaa !99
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
  %112 = load ptr, ptr %52, align 8, !tbaa !99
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
  %121 = load ptr, ptr %52, align 8, !tbaa !99
  %122 = getelementptr inbounds i8, ptr %121, i64 %103
  store i8 %120, ptr %122, align 1, !tbaa !19
  %123 = load i64, ptr %95, align 8, !tbaa !101
  br label %124

124:                                              ; preds = %106, %110, %119
  %125 = phi i64 [ %103, %106 ], [ %103, %110 ], [ %123, %119 ]
  %126 = add i64 %125, 1
  store i64 %126, ptr %95, align 8, !tbaa !101
  %127 = add nuw nsw i64 %17, 1
  %128 = load i64, ptr %9, align 8, !tbaa !101
  %129 = icmp ult i64 %127, %128
  br i1 %129, label %16, label %15, !llvm.loop !194
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %4 = load i8, ptr %3, align 4, !tbaa !164, !range !44, !noundef !76
  %5 = trunc nuw i8 %4 to i1
  br i1 %5, label %11, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !96
  %9 = icmp eq i64 %8, 1
  %10 = zext i1 %9 to i8
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i8 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 28
  store i8 %4, ptr %14, align 4, !tbaa !164
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 29
  store i8 %12, ptr %15, align 1, !tbaa !168
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %17 = load i32, ptr %16, align 4, !tbaa !172
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %38, label %19

19:                                               ; preds = %11
  %20 = zext i32 %17 to i64
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 24
  br label %23

23:                                               ; preds = %19, %65
  %24 = phi i64 [ %20, %19 ], [ %70, %65 ]
  %25 = phi i64 [ 0, %19 ], [ %68, %65 ]
  %26 = phi i64 [ 0, %19 ], [ %43, %65 ]
  %27 = load ptr, ptr %21, align 8, !tbaa !176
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
  br i1 %35, label %38, label %28, !llvm.loop !187

36:                                               ; preds = %28
  %37 = icmp sgt i64 %29, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %65, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load ptr, ptr %0, align 8, !tbaa !171
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %29
  %42 = load i64, ptr %41, align 8, !tbaa !180
  %43 = add nuw nsw i64 %26, 1
  %44 = load i64, ptr %22, align 8, !tbaa !96
  %45 = icmp ult i64 %44, 2
  br i1 %45, label %46, label %50

46:                                               ; preds = %39
  %47 = load ptr, ptr %1, align 8, !tbaa !99
  %48 = getelementptr inbounds nuw i64, ptr %47, i64 %26
  %49 = load i64, ptr %48, align 8, !tbaa !20
  br label %65

50:                                               ; preds = %39
  %51 = icmp eq i64 %44, 2
  %52 = load ptr, ptr %1, align 8, !tbaa !99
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
  %67 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %42)
  store i64 %66, ptr %67, align 8, !tbaa !20
  %68 = add nuw nsw i64 %29, 1
  %69 = load i32, ptr %16, align 4, !tbaa !172
  %70 = zext i32 %69 to i64
  %71 = icmp samesign ult i64 %68, %70
  br i1 %71, label %23, label %38, !llvm.loop !195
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
  %16 = load i8, ptr %15, align 4, !tbaa !164, !range !44, !noundef !76
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 29
  %18 = load i8, ptr %17, align 1, !tbaa !168, !range !44, !noundef !76
  %19 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 28
  store i8 %16, ptr %20, align 4, !tbaa !164
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 29
  store i8 %18, ptr %21, align 1, !tbaa !168
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !101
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
  %32 = load i64, ptr %28, align 8, !tbaa !96
  %33 = icmp ult i64 %32, 2
  br i1 %33, label %37, label %34

34:                                               ; preds = %30
  %35 = icmp eq i64 %32, 2
  %36 = load ptr, ptr %14, align 8, !tbaa !99
  br i1 %35, label %41, label %45

37:                                               ; preds = %30
  %38 = load ptr, ptr %14, align 8, !tbaa !99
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
  %55 = load ptr, ptr %0, align 8, !tbaa !171
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %56 = load i8, ptr %15, align 4, !tbaa !164, !range !44, !noundef !76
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
  br i1 %71, label %74, label %62, !llvm.loop !170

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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  %81 = getelementptr inbounds %struct.Entry, ptr %55, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8, !tbaa !184
  %84 = tail call ptr @rt_map_place(ptr noundef %19, i64 noundef %54)
  store i64 %83, ptr %84, align 8, !tbaa !20
  %85 = add nuw nsw i64 %31, 1
  %86 = load i64, ptr %22, align 8, !tbaa !101
  %87 = icmp ult i64 %85, %86
  %88 = icmp slt i64 %85, %3
  %89 = and i1 %88, %87
  br i1 %89, label %30, label %29, !llvm.loop !196
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #64
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !96
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %6, align 8, !tbaa !100
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.10)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [32 x i8], align 16
  %6 = alloca [40 x i8], align 16
  %7 = load i8, ptr %2, align 1, !tbaa !19
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 1
  switch i8 %7, label %599 [
    i8 64, label %9
    i8 91, label %283
    i8 123, label %378
    i8 116, label %530
    i8 102, label %565
    i8 98, label %584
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
  br i1 %24, label %11, label %26, !llvm.loop !197

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !101
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %32 = load i64, ptr %31, align 8, !tbaa !100
  %33 = icmp eq i64 %30, %32
  br i1 %33, label %34, label %36

34:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %35 = load i64, ptr %29, align 8, !tbaa !101
  br label %36

36:                                               ; preds = %28, %34
  %37 = phi i64 [ %35, %34 ], [ %30, %28 ]
  %38 = load ptr, ptr %0, align 8, !tbaa !99
  %39 = add i64 %37, 1
  store i64 %39, ptr %29, align 8, !tbaa !101
  %40 = getelementptr inbounds nuw i64, ptr %38, i64 %37
  store i64 ptrtoint (ptr @.str.76 to i64), ptr %40, align 8, !tbaa !20
  br label %670

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.77) #64
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #64
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.77) #64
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
  br label %70

70:                                               ; preds = %66, %63, %60
  %71 = phi i1 [ false, %63 ], [ false, %60 ], [ %69, %66 ]
  %72 = inttoptr i64 %1 to ptr
  %73 = icmp eq ptr %61, null
  br i1 %73, label %106, label %74

74:                                               ; preds = %70
  %75 = getelementptr i8, ptr %61, i64 %12
  %76 = getelementptr i8, ptr %75, i64 3
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = icmp eq i8 %77, 35
  %79 = getelementptr inbounds nuw i8, ptr %61, i64 3
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %12
  br i1 %78, label %81, label %106

81:                                               ; preds = %74
  %82 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %83 = load i64, ptr %72, align 8, !tbaa !20
  %84 = tail call fastcc ptr @case_line(ptr noundef nonnull %10, i64 noundef %12, i64 noundef %83)
  %85 = tail call i64 @strcspn(ptr noundef %84, ptr noundef nonnull @.str.78) #64
  %86 = add i64 %85, 1
  %87 = tail call fastcc ptr @rt_alloc(i64 noundef %86, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %87, ptr readonly align 1 %84, i64 %85, i1 false)
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 %85
  store i8 0, ptr %88, align 1, !tbaa !19
  %89 = ptrtoint ptr %87 to i64
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %91 = load i64, ptr %90, align 8, !tbaa !101
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %93 = load i64, ptr %92, align 8, !tbaa !100
  %94 = icmp eq i64 %91, %93
  br i1 %94, label %95, label %97

95:                                               ; preds = %81
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %96 = load i64, ptr %90, align 8, !tbaa !101
  br label %97

97:                                               ; preds = %81, %95
  %98 = phi i64 [ %96, %95 ], [ %91, %81 ]
  %99 = load ptr, ptr %0, align 8, !tbaa !99
  %100 = add i64 %98, 1
  store i64 %100, ptr %90, align 8, !tbaa !101
  %101 = getelementptr inbounds nuw i64, ptr %99, i64 %98
  store i64 %89, ptr %101, align 8, !tbaa !20
  %102 = getelementptr inbounds nuw i8, ptr %84, i64 %85
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 1
  %104 = load i8, ptr %102, align 1, !tbaa !19
  %105 = icmp eq i8 %104, 9
  br i1 %105, label %124, label %670

106:                                              ; preds = %70, %74
  %107 = phi ptr [ %80, %74 ], [ null, %70 ]
  br i1 %71, label %124, label %108

108:                                              ; preds = %106
  %109 = tail call fastcc ptr @rt_alloc(i64 noundef %25, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %109, ptr nonnull readonly align 1 %10, i64 %12, i1 false)
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 %12
  store i8 0, ptr %110, align 1, !tbaa !19
  %111 = ptrtoint ptr %109 to i64
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %113 = load i64, ptr %112, align 8, !tbaa !101
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %115 = load i64, ptr %114, align 8, !tbaa !100
  %116 = icmp eq i64 %113, %115
  br i1 %116, label %117, label %119

117:                                              ; preds = %108
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %118 = load i64, ptr %112, align 8, !tbaa !101
  br label %119

119:                                              ; preds = %108, %117
  %120 = phi i64 [ %118, %117 ], [ %113, %108 ]
  %121 = load ptr, ptr %0, align 8, !tbaa !99
  %122 = add i64 %120, 1
  store i64 %122, ptr %112, align 8, !tbaa !101
  %123 = getelementptr inbounds nuw i64, ptr %121, i64 %120
  store i64 %111, ptr %123, align 8, !tbaa !20
  br label %124

124:                                              ; preds = %119, %106, %97
  %125 = phi ptr [ %82, %97 ], [ %72, %106 ], [ %72, %119 ]
  %126 = phi ptr [ %103, %97 ], [ %107, %106 ], [ %107, %119 ]
  %127 = load i32, ptr @model_depth, align 4, !tbaa !6
  %128 = icmp sgt i32 %127, 0
  br i1 %128, label %129, label %158

129:                                              ; preds = %124
  %130 = zext nneg i32 %127 to i64
  %131 = icmp ult i32 %127, 4
  br i1 %131, label %155, label %132

132:                                              ; preds = %129
  %133 = and i64 %130, 2147483644
  %134 = insertelement <2 x i64> poison, i64 %1, i64 0
  %135 = shufflevector <2 x i64> %134, <2 x i64> poison, <2 x i32> zeroinitializer
  br label %136

136:                                              ; preds = %136, %132
  %137 = phi i64 [ 0, %132 ], [ %148, %136 ]
  %138 = phi <2 x i1> [ zeroinitializer, %132 ], [ %146, %136 ]
  %139 = phi <2 x i1> [ zeroinitializer, %132 ], [ %147, %136 ]
  %140 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %137
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load <2 x i64>, ptr %140, align 16, !tbaa !20
  %143 = load <2 x i64>, ptr %141, align 16, !tbaa !20
  %144 = icmp eq <2 x i64> %142, %135
  %145 = icmp eq <2 x i64> %143, %135
  %146 = or <2 x i1> %138, %144
  %147 = or <2 x i1> %139, %145
  %148 = add nuw i64 %137, 4
  %149 = icmp eq i64 %148, %133
  br i1 %149, label %150, label %136, !llvm.loop !198

150:                                              ; preds = %136
  %151 = or <2 x i1> %147, %146
  %152 = bitcast <2 x i1> %151 to i2
  %153 = icmp ne i2 %152, 0
  %154 = icmp eq i64 %133, %130
  br i1 %154, label %158, label %155

155:                                              ; preds = %129, %150
  %156 = phi i64 [ 0, %129 ], [ %133, %150 ]
  %157 = phi i1 [ false, %129 ], [ %153, %150 ]
  br label %163

158:                                              ; preds = %163, %150, %124
  %159 = phi i1 [ false, %124 ], [ %153, %150 ], [ %169, %163 ]
  %160 = select i1 %73, i1 true, i1 %159
  %161 = icmp sgt i32 %127, 8
  %162 = or i1 %160, %161
  br i1 %162, label %172, label %185

163:                                              ; preds = %155, %163
  %164 = phi i64 [ %170, %163 ], [ %156, %155 ]
  %165 = phi i1 [ %169, %163 ], [ %157, %155 ]
  %166 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %164
  %167 = load i64, ptr %166, align 8, !tbaa !20
  %168 = icmp eq i64 %167, %1
  %169 = or i1 %165, %168
  %170 = add nuw nsw i64 %164, 1
  %171 = icmp eq i64 %170, %130
  br i1 %171, label %158, label %163, !llvm.loop !199

172:                                              ; preds = %158
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %174 = load i64, ptr %173, align 8, !tbaa !101
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %176 = load i64, ptr %175, align 8, !tbaa !100
  %177 = icmp eq i64 %174, %176
  br i1 %177, label %178, label %180

178:                                              ; preds = %172
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %179 = load i64, ptr %173, align 8, !tbaa !101
  br label %180

180:                                              ; preds = %172, %178
  %181 = phi i64 [ %179, %178 ], [ %174, %172 ]
  %182 = load ptr, ptr %0, align 8, !tbaa !99
  %183 = add i64 %181, 1
  store i64 %183, ptr %173, align 8, !tbaa !101
  %184 = getelementptr inbounds nuw i64, ptr %182, i64 %181
  store i64 ptrtoint (ptr @.str.79 to i64), ptr %184, align 8, !tbaa !20
  br label %670

185:                                              ; preds = %158
  %186 = add nsw i32 %127, 1
  store i32 %186, ptr @model_depth, align 4, !tbaa !6
  %187 = sext i32 %127 to i64
  %188 = getelementptr inbounds i64, ptr @model_stack, i64 %187
  store i64 %1, ptr %188, align 8, !tbaa !20
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %190 = load i64, ptr %189, align 8, !tbaa !101
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %192 = load i64, ptr %191, align 8, !tbaa !100
  %193 = icmp eq i64 %190, %192
  br i1 %193, label %194, label %196

194:                                              ; preds = %185
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %195 = load i64, ptr %189, align 8, !tbaa !101
  br label %196

196:                                              ; preds = %185, %194
  %197 = phi i64 [ %195, %194 ], [ %190, %185 ]
  %198 = load ptr, ptr %0, align 8, !tbaa !99
  %199 = add i64 %197, 1
  store i64 %199, ptr %189, align 8, !tbaa !101
  %200 = getelementptr inbounds nuw i64, ptr %198, i64 %197
  store i64 ptrtoint (ptr @.str.80 to i64), ptr %200, align 8, !tbaa !20
  br label %201

201:                                              ; preds = %276, %196
  %202 = phi ptr [ %126, %196 ], [ %281, %276 ]
  %203 = phi i64 [ 0, %196 ], [ %282, %276 ]
  %204 = load i8, ptr %202, align 1, !tbaa !19
  switch i8 %204, label %218 [
    i8 0, label %205
    i8 10, label %205
  ]

205:                                              ; preds = %201, %201
  %206 = load i64, ptr %189, align 8, !tbaa !101
  %207 = load i64, ptr %191, align 8, !tbaa !100
  %208 = icmp eq i64 %206, %207
  br i1 %208, label %209, label %211

209:                                              ; preds = %205
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %210 = load i64, ptr %189, align 8, !tbaa !101
  br label %211

211:                                              ; preds = %205, %209
  %212 = phi i64 [ %210, %209 ], [ %206, %205 ]
  %213 = load ptr, ptr %0, align 8, !tbaa !99
  %214 = add i64 %212, 1
  store i64 %214, ptr %189, align 8, !tbaa !101
  %215 = getelementptr inbounds nuw i64, ptr %213, i64 %212
  store i64 ptrtoint (ptr @.str.81 to i64), ptr %215, align 8, !tbaa !20
  %216 = load i32, ptr @model_depth, align 4, !tbaa !6
  %217 = add nsw i32 %216, -1
  store i32 %217, ptr @model_depth, align 4, !tbaa !6
  br label %670

218:                                              ; preds = %201
  %219 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %202, i32 noundef 9) #64
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 1
  br label %221

221:                                              ; preds = %224, %218
  %222 = phi ptr [ %220, %218 ], [ %225, %224 ]
  %223 = load i8, ptr %222, align 1, !tbaa !19
  switch i8 %223, label %224 [
    i8 0, label %226
    i8 9, label %226
    i8 10, label %226
  ]

224:                                              ; preds = %221
  %225 = getelementptr inbounds nuw i8, ptr %222, i64 1
  br label %221, !llvm.loop !200

226:                                              ; preds = %221, %221, %221
  %227 = icmp eq i64 %203, 0
  br i1 %227, label %239, label %228

228:                                              ; preds = %226
  %229 = load i64, ptr %189, align 8, !tbaa !101
  %230 = load i64, ptr %191, align 8, !tbaa !100
  %231 = icmp eq i64 %229, %230
  br i1 %231, label %232, label %234

232:                                              ; preds = %228
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %233 = load i64, ptr %189, align 8, !tbaa !101
  br label %234

234:                                              ; preds = %228, %232
  %235 = phi i64 [ %233, %232 ], [ %229, %228 ]
  %236 = load ptr, ptr %0, align 8, !tbaa !99
  %237 = add i64 %235, 1
  store i64 %237, ptr %189, align 8, !tbaa !101
  %238 = getelementptr inbounds nuw i64, ptr %236, i64 %235
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %238, align 8, !tbaa !20
  br label %239

239:                                              ; preds = %234, %226
  %240 = ptrtoint ptr %219 to i64
  %241 = ptrtoint ptr %202 to i64
  %242 = sub i64 %240, %241
  %243 = add i64 %242, 1
  %244 = tail call fastcc ptr @rt_alloc(i64 noundef %243, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %244, ptr nonnull readonly align 1 %202, i64 %242, i1 false)
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 %242
  store i8 0, ptr %245, align 1, !tbaa !19
  %246 = ptrtoint ptr %244 to i64
  %247 = load i64, ptr %189, align 8, !tbaa !101
  %248 = load i64, ptr %191, align 8, !tbaa !100
  %249 = icmp eq i64 %247, %248
  br i1 %249, label %250, label %253

250:                                              ; preds = %239
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %251 = load i64, ptr %189, align 8, !tbaa !101
  %252 = load i64, ptr %191, align 8, !tbaa !100
  br label %253

253:                                              ; preds = %239, %250
  %254 = phi i64 [ %252, %250 ], [ %248, %239 ]
  %255 = phi i64 [ %251, %250 ], [ %247, %239 ]
  %256 = load ptr, ptr %0, align 8, !tbaa !99
  %257 = add i64 %255, 1
  store i64 %257, ptr %189, align 8, !tbaa !101
  %258 = getelementptr inbounds nuw i64, ptr %256, i64 %255
  store i64 %246, ptr %258, align 8, !tbaa !20
  %259 = icmp eq i64 %257, %254
  br i1 %259, label %260, label %263

260:                                              ; preds = %253
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %261 = load i64, ptr %189, align 8, !tbaa !101
  %262 = load ptr, ptr %0, align 8, !tbaa !99
  br label %263

263:                                              ; preds = %253, %260
  %264 = phi ptr [ %262, %260 ], [ %256, %253 ]
  %265 = phi i64 [ %261, %260 ], [ %257, %253 ]
  %266 = add i64 %265, 1
  store i64 %266, ptr %189, align 8, !tbaa !101
  %267 = getelementptr inbounds nuw i64, ptr %264, i64 %265
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %267, align 8, !tbaa !20
  %268 = load i8, ptr %220, align 1, !tbaa !19
  %269 = icmp eq i8 %268, 98
  %270 = getelementptr inbounds nuw i64, ptr %125, i64 %203
  br i1 %269, label %271, label %274

271:                                              ; preds = %263
  %272 = load i8, ptr %270, align 1, !tbaa !19
  %273 = zext i8 %272 to i64
  br label %276

274:                                              ; preds = %263
  %275 = load i64, ptr %270, align 8, !tbaa !20
  br label %276

276:                                              ; preds = %274, %271
  %277 = phi i64 [ %273, %271 ], [ %275, %274 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %277, ptr noundef nonnull %220)
  %278 = load i8, ptr %222, align 1, !tbaa !19
  %279 = icmp eq i8 %278, 9
  %280 = zext i1 %279 to i64
  %281 = getelementptr inbounds nuw i8, ptr %222, i64 %280
  %282 = add nuw nsw i64 %203, 1
  br label %201, !llvm.loop !201

283:                                              ; preds = %3
  %284 = icmp eq i64 %1, 0
  %285 = inttoptr i64 %1 to ptr
  %286 = select i1 %284, ptr getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), ptr %285
  %287 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %288 = load i64, ptr %287, align 8, !tbaa !101
  %289 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %290 = load i64, ptr %289, align 8, !tbaa !100
  %291 = icmp eq i64 %288, %290
  br i1 %291, label %292, label %294

292:                                              ; preds = %283
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %293 = load i64, ptr %287, align 8, !tbaa !101
  br label %294

294:                                              ; preds = %283, %292
  %295 = phi i64 [ %293, %292 ], [ %288, %283 ]
  %296 = load ptr, ptr %0, align 8, !tbaa !99
  %297 = add i64 %295, 1
  store i64 %297, ptr %287, align 8, !tbaa !101
  %298 = getelementptr inbounds nuw i64, ptr %296, i64 %295
  store i64 ptrtoint (ptr @.str.68 to i64), ptr %298, align 8, !tbaa !20
  %299 = getelementptr inbounds nuw i8, ptr %286, i64 8
  %300 = load i64, ptr %299, align 8, !tbaa !101
  %301 = icmp eq i64 %300, 0
  br i1 %301, label %329, label %302

302:                                              ; preds = %294
  %303 = getelementptr inbounds nuw i8, ptr %286, i64 24
  %304 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %305 = load i64, ptr %303, align 8, !tbaa !96
  %306 = icmp ult i64 %305, 2
  br i1 %306, label %320, label %307

307:                                              ; preds = %302
  %308 = icmp eq i64 %305, 2
  %309 = load ptr, ptr %286, align 8, !tbaa !99
  br i1 %308, label %317, label %310

310:                                              ; preds = %307
  %311 = load i8, ptr %309, align 1, !tbaa !19
  %312 = icmp eq i64 %305, 3
  %313 = zext i8 %311 to i64
  %314 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %313
  %315 = ptrtoint ptr %314 to i64
  %316 = select i1 %312, i64 %313, i64 %315
  br label %323

317:                                              ; preds = %307
  %318 = load i32, ptr %309, align 4, !tbaa !6
  %319 = sext i32 %318 to i64
  br label %323

320:                                              ; preds = %302
  %321 = load ptr, ptr %286, align 8, !tbaa !99
  %322 = load i64, ptr %321, align 8, !tbaa !20
  br label %323

323:                                              ; preds = %320, %317, %310
  %324 = phi i64 [ %322, %320 ], [ %319, %317 ], [ %316, %310 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %324, ptr noundef nonnull %304)
  %325 = load i64, ptr %299, align 8, !tbaa !101
  %326 = icmp ugt i64 %325, 1
  br i1 %326, label %340, label %327

327:                                              ; preds = %373, %323
  %328 = load i64, ptr %287, align 8, !tbaa !101
  br label %329

329:                                              ; preds = %327, %294
  %330 = phi i64 [ %328, %327 ], [ %297, %294 ]
  %331 = load i64, ptr %289, align 8, !tbaa !100
  %332 = icmp eq i64 %330, %331
  br i1 %332, label %333, label %335

333:                                              ; preds = %329
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %334 = load i64, ptr %287, align 8, !tbaa !101
  br label %335

335:                                              ; preds = %329, %333
  %336 = phi i64 [ %334, %333 ], [ %330, %329 ]
  %337 = load ptr, ptr %0, align 8, !tbaa !99
  %338 = add i64 %336, 1
  store i64 %338, ptr %287, align 8, !tbaa !101
  %339 = getelementptr inbounds nuw i64, ptr %337, i64 %336
  store i64 ptrtoint (ptr @.str.70 to i64), ptr %339, align 8, !tbaa !20
  br label %670

340:                                              ; preds = %323, %373
  %341 = phi i64 [ %375, %373 ], [ 1, %323 ]
  %342 = load i64, ptr %287, align 8, !tbaa !101
  %343 = load i64, ptr %289, align 8, !tbaa !100
  %344 = icmp eq i64 %342, %343
  br i1 %344, label %345, label %347

345:                                              ; preds = %340
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %346 = load i64, ptr %287, align 8, !tbaa !101
  br label %347

347:                                              ; preds = %345, %340
  %348 = phi i64 [ %346, %345 ], [ %342, %340 ]
  %349 = load ptr, ptr %0, align 8, !tbaa !99
  %350 = add i64 %348, 1
  store i64 %350, ptr %287, align 8, !tbaa !101
  %351 = getelementptr inbounds nuw i64, ptr %349, i64 %348
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %351, align 8, !tbaa !20
  %352 = load i64, ptr %303, align 8, !tbaa !96
  %353 = icmp ult i64 %352, 2
  br i1 %353, label %354, label %358

354:                                              ; preds = %347
  %355 = load ptr, ptr %286, align 8, !tbaa !99
  %356 = getelementptr inbounds nuw i64, ptr %355, i64 %341
  %357 = load i64, ptr %356, align 8, !tbaa !20
  br label %373

358:                                              ; preds = %347
  %359 = icmp eq i64 %352, 2
  %360 = load ptr, ptr %286, align 8, !tbaa !99
  br i1 %359, label %361, label %365

361:                                              ; preds = %358
  %362 = getelementptr inbounds nuw i32, ptr %360, i64 %341
  %363 = load i32, ptr %362, align 4, !tbaa !6
  %364 = sext i32 %363 to i64
  br label %373

365:                                              ; preds = %358
  %366 = getelementptr inbounds nuw i8, ptr %360, i64 %341
  %367 = load i8, ptr %366, align 1, !tbaa !19
  %368 = icmp eq i64 %352, 3
  %369 = zext i8 %367 to i64
  %370 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %369
  %371 = ptrtoint ptr %370 to i64
  %372 = select i1 %368, i64 %369, i64 %371
  br label %373

373:                                              ; preds = %354, %361, %365
  %374 = phi i64 [ %357, %354 ], [ %364, %361 ], [ %372, %365 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %374, ptr noundef nonnull %304)
  %375 = add nuw nsw i64 %341, 1
  %376 = load i64, ptr %299, align 8, !tbaa !101
  %377 = icmp ult i64 %375, %376
  br i1 %377, label %340, label %327, !llvm.loop !202

378:                                              ; preds = %3
  %379 = icmp eq i64 %1, 0
  br i1 %379, label %382, label %380

380:                                              ; preds = %378
  %381 = inttoptr i64 %1 to ptr
  br label %388

382:                                              ; preds = %378
  %383 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %384 = load i8, ptr %383, align 1, !tbaa !19
  %385 = icmp eq i8 %384, 116
  %386 = zext i1 %385 to i64
  %387 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %386
  br label %388

388:                                              ; preds = %382, %380
  %389 = phi ptr [ %381, %380 ], [ %387, %382 ]
  %390 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %391 = load i64, ptr %390, align 8, !tbaa !101
  %392 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %393 = load i64, ptr %392, align 8, !tbaa !100
  %394 = icmp eq i64 %391, %393
  br i1 %394, label %395, label %397

395:                                              ; preds = %388
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %396 = load i64, ptr %390, align 8, !tbaa !101
  br label %397

397:                                              ; preds = %388, %395
  %398 = phi i64 [ %396, %395 ], [ %391, %388 ]
  %399 = load ptr, ptr %0, align 8, !tbaa !99
  %400 = add i64 %398, 1
  store i64 %400, ptr %390, align 8, !tbaa !101
  %401 = getelementptr inbounds nuw i64, ptr %399, i64 %398
  store i64 ptrtoint (ptr @.str.71 to i64), ptr %401, align 8, !tbaa !20
  %402 = getelementptr inbounds nuw i8, ptr %389, i64 20
  %403 = load i32, ptr %402, align 4, !tbaa !172
  %404 = icmp eq i32 %403, 0
  br i1 %404, label %424, label %405

405:                                              ; preds = %397
  %406 = zext i32 %403 to i64
  %407 = getelementptr inbounds nuw i8, ptr %389, i64 8
  %408 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %409

409:                                              ; preds = %405, %524
  %410 = phi i64 [ %406, %405 ], [ %528, %524 ]
  %411 = phi i64 [ 0, %405 ], [ %526, %524 ]
  %412 = phi i1 [ true, %405 ], [ false, %524 ]
  %413 = load ptr, ptr %407, align 8, !tbaa !176
  br label %414

414:                                              ; preds = %419, %409
  %415 = phi i64 [ %411, %409 ], [ %420, %419 ]
  %416 = getelementptr inbounds i32, ptr %413, i64 %415
  %417 = load i32, ptr %416, align 4, !tbaa !6
  %418 = icmp eq i32 %417, 0
  br i1 %418, label %419, label %422

419:                                              ; preds = %414
  %420 = add i64 %415, 1
  %421 = icmp eq i64 %420, %410
  br i1 %421, label %424, label %414, !llvm.loop !187

422:                                              ; preds = %414
  %423 = icmp sgt i64 %415, -1
  br i1 %423, label %435, label %424

424:                                              ; preds = %422, %524, %419, %397
  %425 = load i64, ptr %390, align 8, !tbaa !101
  %426 = load i64, ptr %392, align 8, !tbaa !100
  %427 = icmp eq i64 %425, %426
  br i1 %427, label %428, label %430

428:                                              ; preds = %424
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %429 = load i64, ptr %390, align 8, !tbaa !101
  br label %430

430:                                              ; preds = %424, %428
  %431 = phi i64 [ %429, %428 ], [ %425, %424 ]
  %432 = load ptr, ptr %0, align 8, !tbaa !99
  %433 = add i64 %431, 1
  store i64 %433, ptr %390, align 8, !tbaa !101
  %434 = getelementptr inbounds nuw i64, ptr %432, i64 %431
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %434, align 8, !tbaa !20
  br label %670

435:                                              ; preds = %422
  br i1 %412, label %447, label %436

436:                                              ; preds = %435
  %437 = load i64, ptr %390, align 8, !tbaa !101
  %438 = load i64, ptr %392, align 8, !tbaa !100
  %439 = icmp eq i64 %437, %438
  br i1 %439, label %440, label %442

440:                                              ; preds = %436
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %441 = load i64, ptr %390, align 8, !tbaa !101
  br label %442

442:                                              ; preds = %436, %440
  %443 = phi i64 [ %441, %440 ], [ %437, %436 ]
  %444 = load ptr, ptr %0, align 8, !tbaa !99
  %445 = add i64 %443, 1
  store i64 %445, ptr %390, align 8, !tbaa !101
  %446 = getelementptr inbounds nuw i64, ptr %444, i64 %443
  store i64 ptrtoint (ptr @.str.69 to i64), ptr %446, align 8, !tbaa !20
  br label %447

447:                                              ; preds = %442, %435
  %448 = load ptr, ptr %389, align 8, !tbaa !171
  %449 = getelementptr inbounds nuw %struct.Entry, ptr %448, i64 %415
  %450 = load i64, ptr %449, align 8, !tbaa !180
  %451 = load i8, ptr %408, align 1, !tbaa !19
  %452 = icmp eq i8 %451, 116
  br i1 %452, label %453, label %487

453:                                              ; preds = %447
  %454 = inttoptr i64 %450 to ptr
  %455 = load i8, ptr %454, align 1, !tbaa !19
  %456 = icmp ne i8 %455, 0
  %457 = add i8 %455, -58
  %458 = icmp ult i8 %457, -10
  %459 = and i1 %456, %458
  br i1 %459, label %460, label %487

460:                                              ; preds = %453, %464
  %461 = phi ptr [ %475, %464 ], [ %454, %453 ]
  %462 = load i8, ptr %461, align 1, !tbaa !19
  %463 = icmp eq i8 %462, 0
  br i1 %463, label %476, label %464

464:                                              ; preds = %460
  %465 = icmp eq i8 %462, 95
  %466 = and i8 %462, -33
  %467 = add i8 %466, -65
  %468 = icmp ult i8 %467, 26
  %469 = or i1 %465, %468
  %470 = add i8 %462, -48
  %471 = icmp ult i8 %470, 10
  %472 = or i1 %471, %469
  %473 = icmp slt i8 %462, 0
  %474 = or i1 %473, %472
  %475 = getelementptr inbounds nuw i8, ptr %461, i64 1
  br i1 %474, label %460, label %487, !llvm.loop !204

476:                                              ; preds = %460
  %477 = load i64, ptr %390, align 8, !tbaa !101
  %478 = load i64, ptr %392, align 8, !tbaa !100
  %479 = icmp eq i64 %477, %478
  br i1 %479, label %480, label %482

480:                                              ; preds = %476
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %481 = load i64, ptr %390, align 8, !tbaa !101
  br label %482

482:                                              ; preds = %476, %480
  %483 = phi i64 [ %481, %480 ], [ %477, %476 ]
  %484 = load ptr, ptr %0, align 8, !tbaa !99
  %485 = add i64 %483, 1
  store i64 %485, ptr %390, align 8, !tbaa !101
  %486 = getelementptr inbounds nuw i64, ptr %484, i64 %483
  store i64 %450, ptr %486, align 8, !tbaa !20
  br label %489

487:                                              ; preds = %464, %453, %447
  tail call fastcc void @show(ptr noundef %0, i64 noundef %450, ptr noundef nonnull %408)
  %488 = load i64, ptr %390, align 8, !tbaa !101
  br label %489

489:                                              ; preds = %487, %482
  %490 = phi i64 [ %488, %487 ], [ %485, %482 ]
  %491 = load i64, ptr %392, align 8, !tbaa !100
  %492 = icmp eq i64 %490, %491
  br i1 %492, label %493, label %495

493:                                              ; preds = %489
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %494 = load i64, ptr %390, align 8, !tbaa !101
  br label %495

495:                                              ; preds = %489, %493
  %496 = phi i64 [ %494, %493 ], [ %490, %489 ]
  %497 = load ptr, ptr %0, align 8, !tbaa !99
  %498 = add i64 %496, 1
  store i64 %498, ptr %390, align 8, !tbaa !101
  %499 = getelementptr inbounds nuw i64, ptr %497, i64 %496
  store i64 ptrtoint (ptr @.str.72 to i64), ptr %499, align 8, !tbaa !20
  %500 = load ptr, ptr %389, align 8, !tbaa !171
  %501 = getelementptr inbounds nuw %struct.Entry, ptr %500, i64 %415
  %502 = getelementptr inbounds nuw i8, ptr %501, i64 8
  %503 = load i64, ptr %502, align 8, !tbaa !184
  %504 = load i8, ptr %408, align 1, !tbaa !19
  br label %505

505:                                              ; preds = %523, %495
  %506 = phi i8 [ %504, %495 ], [ %518, %523 ]
  %507 = phi ptr [ %408, %495 ], [ %517, %523 ]
  %508 = phi i32 [ 0, %495 ], [ %516, %523 ]
  switch i8 %506, label %511 [
    i8 91, label %509
    i8 123, label %509
  ]

509:                                              ; preds = %505, %505
  %510 = add nsw i32 %508, 1
  br label %511

511:                                              ; preds = %509, %505
  %512 = phi i32 [ %510, %509 ], [ %508, %505 ]
  switch i8 %506, label %515 [
    i8 93, label %513
    i8 125, label %513
  ]

513:                                              ; preds = %511, %511
  %514 = add nsw i32 %512, -1
  br label %515

515:                                              ; preds = %513, %511
  %516 = phi i32 [ %514, %513 ], [ %512, %511 ]
  %517 = getelementptr inbounds nuw i8, ptr %507, i64 1
  %518 = load i8, ptr %517, align 1, !tbaa !19
  %519 = icmp eq i8 %518, 0
  br i1 %519, label %524, label %520

520:                                              ; preds = %515
  %521 = icmp eq i32 %516, 0
  br i1 %521, label %522, label %523

522:                                              ; preds = %520
  switch i8 %518, label %523 [
    i8 58, label %524
    i8 93, label %524
    i8 125, label %524
  ]

523:                                              ; preds = %522, %520
  br label %505

524:                                              ; preds = %515, %522, %522, %522
  %525 = getelementptr inbounds nuw i8, ptr %507, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %503, ptr noundef nonnull %525)
  %526 = add nuw nsw i64 %415, 1
  %527 = load i32, ptr %402, align 4, !tbaa !172
  %528 = zext i32 %527 to i64
  %529 = icmp slt i64 %526, %528
  br i1 %529, label %409, label %424, !llvm.loop !205

530:                                              ; preds = %3
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %532 = load i64, ptr %531, align 8, !tbaa !101
  %533 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %534 = load i64, ptr %533, align 8, !tbaa !100
  %535 = icmp eq i64 %532, %534
  br i1 %535, label %536, label %539

536:                                              ; preds = %530
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %537 = load i64, ptr %531, align 8, !tbaa !101
  %538 = load i64, ptr %533, align 8, !tbaa !100
  br label %539

539:                                              ; preds = %530, %536
  %540 = phi i64 [ %538, %536 ], [ %534, %530 ]
  %541 = phi i64 [ %537, %536 ], [ %532, %530 ]
  %542 = load ptr, ptr %0, align 8, !tbaa !99
  %543 = add i64 %541, 1
  store i64 %543, ptr %531, align 8, !tbaa !101
  %544 = getelementptr inbounds nuw i64, ptr %542, i64 %541
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %544, align 8, !tbaa !20
  %545 = icmp eq i64 %543, %540
  br i1 %545, label %546, label %550

546:                                              ; preds = %539
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %547 = load i64, ptr %531, align 8, !tbaa !101
  %548 = load ptr, ptr %0, align 8, !tbaa !99
  %549 = load i64, ptr %533, align 8, !tbaa !100
  br label %550

550:                                              ; preds = %539, %546
  %551 = phi i64 [ %549, %546 ], [ %540, %539 ]
  %552 = phi ptr [ %548, %546 ], [ %542, %539 ]
  %553 = phi i64 [ %547, %546 ], [ %543, %539 ]
  %554 = add i64 %553, 1
  store i64 %554, ptr %531, align 8, !tbaa !101
  %555 = getelementptr inbounds nuw i64, ptr %552, i64 %553
  store i64 %1, ptr %555, align 8, !tbaa !20
  %556 = icmp eq i64 %554, %551
  br i1 %556, label %557, label %560

557:                                              ; preds = %550
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %558 = load i64, ptr %531, align 8, !tbaa !101
  %559 = load ptr, ptr %0, align 8, !tbaa !99
  br label %560

560:                                              ; preds = %550, %557
  %561 = phi ptr [ %559, %557 ], [ %552, %550 ]
  %562 = phi i64 [ %558, %557 ], [ %554, %550 ]
  %563 = add i64 %562, 1
  store i64 %563, ptr %531, align 8, !tbaa !101
  %564 = getelementptr inbounds nuw i64, ptr %561, i64 %562
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %564, align 8, !tbaa !20
  br label %670

565:                                              ; preds = %3
  %566 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %566)
  %567 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #64
  %568 = add i64 %567, 1
  %569 = call fastcc ptr @rt_alloc(i64 noundef %568, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %569, ptr nonnull readonly align 16 %6, i64 %567, i1 false)
  %570 = getelementptr inbounds nuw i8, ptr %569, i64 %567
  store i8 0, ptr %570, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  %571 = ptrtoint ptr %569 to i64
  %572 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %573 = load i64, ptr %572, align 8, !tbaa !101
  %574 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %575 = load i64, ptr %574, align 8, !tbaa !100
  %576 = icmp eq i64 %573, %575
  br i1 %576, label %577, label %579

577:                                              ; preds = %565
  call fastcc void @grow(ptr noundef nonnull %0)
  %578 = load i64, ptr %572, align 8, !tbaa !101
  br label %579

579:                                              ; preds = %565, %577
  %580 = phi i64 [ %578, %577 ], [ %573, %565 ]
  %581 = load ptr, ptr %0, align 8, !tbaa !99
  %582 = add i64 %580, 1
  store i64 %582, ptr %572, align 8, !tbaa !101
  %583 = getelementptr inbounds nuw i64, ptr %581, i64 %580
  store i64 %571, ptr %583, align 8, !tbaa !20
  br label %670

584:                                              ; preds = %3
  %585 = icmp eq i64 %1, 0
  %586 = select i1 %585, i64 ptrtoint (ptr @.str.75 to i64), i64 ptrtoint (ptr @.str.74 to i64)
  %587 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %588 = load i64, ptr %587, align 8, !tbaa !101
  %589 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %590 = load i64, ptr %589, align 8, !tbaa !100
  %591 = icmp eq i64 %588, %590
  br i1 %591, label %592, label %594

592:                                              ; preds = %584
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %593 = load i64, ptr %587, align 8, !tbaa !101
  br label %594

594:                                              ; preds = %584, %592
  %595 = phi i64 [ %593, %592 ], [ %588, %584 ]
  %596 = load ptr, ptr %0, align 8, !tbaa !99
  %597 = add i64 %595, 1
  store i64 %597, ptr %587, align 8, !tbaa !101
  %598 = getelementptr inbounds nuw i64, ptr %596, i64 %595
  store i64 %586, ptr %598, align 8, !tbaa !20
  br label %670

599:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %600 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %601

601:                                              ; preds = %601, %599
  %602 = phi i64 [ 0, %599 ], [ %607, %601 ]
  %603 = phi i64 [ %600, %599 ], [ %609, %601 ]
  %604 = urem i64 %603, 10
  %605 = trunc nuw nsw i64 %604 to i8
  %606 = or disjoint i8 %605, 48
  %607 = add i64 %602, 1
  %608 = getelementptr inbounds nuw i8, ptr %4, i64 %602
  store i8 %606, ptr %608, align 1, !tbaa !19
  %609 = udiv i64 %603, 10
  %610 = icmp ult i64 %603, 10
  br i1 %610, label %611, label %601, !llvm.loop !49

611:                                              ; preds = %601
  %612 = icmp slt i64 %1, 0
  br i1 %612, label %613, label %614

613:                                              ; preds = %611
  store i8 45, ptr %5, align 16, !tbaa !19
  br label %614

614:                                              ; preds = %613, %611
  %615 = phi ptr [ %8, %613 ], [ %5, %611 ]
  %616 = phi i64 [ 1, %613 ], [ 0, %611 ]
  %617 = icmp eq i64 %607, 0
  br i1 %617, label %652, label %618

618:                                              ; preds = %614
  %619 = icmp ult i64 %607, 32
  br i1 %619, label %640, label %620

620:                                              ; preds = %618
  %621 = and i64 %607, -32
  %622 = or disjoint i64 %616, %621
  %623 = and i64 %607, 31
  br label %624

624:                                              ; preds = %624, %620
  %625 = phi i64 [ 0, %620 ], [ %636, %624 ]
  %626 = sub i64 %602, %625
  %627 = getelementptr inbounds nuw i8, ptr %4, i64 %626
  %628 = getelementptr inbounds i8, ptr %627, i64 -15
  %629 = getelementptr inbounds i8, ptr %627, i64 -31
  %630 = load <16 x i8>, ptr %628, align 1, !tbaa !19
  %631 = load <16 x i8>, ptr %629, align 1, !tbaa !19
  %632 = shufflevector <16 x i8> %630, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %633 = shufflevector <16 x i8> %631, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %634 = getelementptr inbounds nuw i8, ptr %615, i64 %625
  %635 = getelementptr inbounds nuw i8, ptr %634, i64 16
  store <16 x i8> %632, ptr %634, align 1, !tbaa !19
  store <16 x i8> %633, ptr %635, align 1, !tbaa !19
  %636 = add nuw i64 %625, 32
  %637 = icmp eq i64 %636, %621
  br i1 %637, label %638, label %624, !llvm.loop !206

638:                                              ; preds = %624
  %639 = icmp eq i64 %607, %621
  br i1 %639, label %652, label %640

640:                                              ; preds = %618, %638
  %641 = phi i64 [ %616, %618 ], [ %622, %638 ]
  %642 = phi i64 [ %607, %618 ], [ %623, %638 ]
  br label %643

643:                                              ; preds = %640, %643
  %644 = phi i64 [ %649, %643 ], [ %641, %640 ]
  %645 = phi i64 [ %646, %643 ], [ %642, %640 ]
  %646 = add i64 %645, -1
  %647 = getelementptr inbounds nuw i8, ptr %4, i64 %646
  %648 = load i8, ptr %647, align 1, !tbaa !19
  %649 = add i64 %644, 1
  %650 = getelementptr inbounds nuw i8, ptr %5, i64 %644
  store i8 %648, ptr %650, align 1, !tbaa !19
  %651 = icmp eq i64 %646, 0
  br i1 %651, label %652, label %643, !llvm.loop !207

652:                                              ; preds = %643, %638, %614
  %653 = phi i64 [ %616, %614 ], [ %622, %638 ], [ %649, %643 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  %654 = add i64 %653, 1
  %655 = tail call fastcc ptr @rt_alloc(i64 noundef %654, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %655, ptr nonnull readonly align 16 %5, i64 %653, i1 false)
  %656 = getelementptr inbounds nuw i8, ptr %655, i64 %653
  store i8 0, ptr %656, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  %657 = ptrtoint ptr %655 to i64
  %658 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %659 = load i64, ptr %658, align 8, !tbaa !101
  %660 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %661 = load i64, ptr %660, align 8, !tbaa !100
  %662 = icmp eq i64 %659, %661
  br i1 %662, label %663, label %665

663:                                              ; preds = %652
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %664 = load i64, ptr %658, align 8, !tbaa !101
  br label %665

665:                                              ; preds = %652, %663
  %666 = phi i64 [ %664, %663 ], [ %659, %652 ]
  %667 = load ptr, ptr %0, align 8, !tbaa !99
  %668 = add i64 %666, 1
  store i64 %668, ptr %658, align 8, !tbaa !101
  %669 = getelementptr inbounds nuw i64, ptr %667, i64 %666
  store i64 %657, ptr %669, align 8, !tbaa !20
  br label %670

670:                                              ; preds = %211, %180, %97, %36, %335, %560, %594, %665, %579, %430
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #64
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !208
  %7 = tail call fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef nonnull byval(%struct.Pair) align 8 %4)
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nounwind uwtable
define internal fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef byval(%struct.Pair) align 8 captures(none) %3) unnamed_addr #6 {
  %5 = alloca i32, align 4
  %6 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %6, label %42 [
    i8 116, label %7
    i8 102, label %38
    i8 91, label %44
    i8 123, label %44
    i8 64, label %71
  ]

7:                                                ; preds = %4
  %8 = icmp eq i64 %0, %1
  br i1 %8, label %373, label %9

9:                                                ; preds = %7
  %10 = inttoptr i64 %0 to ptr
  %11 = inttoptr i64 %1 to ptr
  %12 = load i8, ptr %10, align 1, !tbaa !19
  %13 = zext i8 %12 to i32
  %14 = load i8, ptr %11, align 1, !tbaa !19
  %15 = zext i8 %14 to i32
  %16 = sub nsw i32 %13, %15
  %17 = icmp ne i32 %16, 0
  %18 = icmp eq i8 %14, 0
  %19 = or i1 %18, %17
  br i1 %19, label %35, label %20

20:                                               ; preds = %9
  %21 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = zext i8 %22 to i32
  %24 = getelementptr inbounds nuw i8, ptr %11, i64 1
  %25 = load i8, ptr %24, align 1, !tbaa !19
  %26 = zext i8 %25 to i32
  %27 = sub nsw i32 %23, %26
  %28 = icmp ne i32 %27, 0
  %29 = icmp eq i8 %25, 0
  %30 = or i1 %29, %28
  br i1 %30, label %35, label %31

31:                                               ; preds = %20
  %32 = getelementptr inbounds nuw i8, ptr %10, i64 2
  %33 = getelementptr inbounds nuw i8, ptr %11, i64 2
  %34 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %32, ptr noundef nonnull readonly %33)
  br label %35

35:                                               ; preds = %9, %20, %31
  %36 = phi i32 [ %27, %20 ], [ %16, %9 ], [ %34, %31 ]
  %37 = icmp eq i32 %36, 0
  br label %373

38:                                               ; preds = %4
  %39 = bitcast i64 %0 to double
  %40 = bitcast i64 %1 to double
  %41 = fcmp oeq double %39, %40
  br label %373

42:                                               ; preds = %4
  %43 = icmp eq i64 %0, %1
  br label %373

44:                                               ; preds = %4, %4
  %45 = icmp eq i64 %0, 0
  br i1 %45, label %46, label %57

46:                                               ; preds = %44
  %47 = icmp eq i8 %6, 91
  br i1 %47, label %54, label %48

48:                                               ; preds = %46
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %50 = load i8, ptr %49, align 1, !tbaa !19
  %51 = icmp eq i8 %50, 116
  %52 = zext i1 %51 to i64
  %53 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %52
  br label %54

54:                                               ; preds = %46, %48
  %55 = phi ptr [ %53, %48 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), %46 ]
  %56 = ptrtoint ptr %55 to i64
  br label %57

57:                                               ; preds = %54, %44
  %58 = phi i64 [ %0, %44 ], [ %56, %54 ]
  %59 = icmp eq i64 %1, 0
  br i1 %59, label %60, label %71

60:                                               ; preds = %57
  %61 = icmp eq i8 %6, 91
  br i1 %61, label %68, label %62

62:                                               ; preds = %60
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 116
  %66 = zext i1 %65 to i64
  %67 = getelementptr inbounds nuw %struct.Map, ptr @empty_maps, i64 %66
  br label %68

68:                                               ; preds = %60, %62
  %69 = phi ptr [ %67, %62 ], [ getelementptr inbounds nuw (i8, ptr @empty_lists, i64 32), %60 ]
  %70 = ptrtoint ptr %69 to i64
  br label %71

71:                                               ; preds = %4, %57, %68
  %72 = phi i64 [ %1, %57 ], [ %70, %68 ], [ %1, %4 ]
  %73 = phi i64 [ %58, %57 ], [ %58, %68 ], [ %0, %4 ]
  %74 = icmp ne i64 %73, 0
  %75 = icmp ne i64 %72, 0
  %76 = select i1 %74, i1 %75, i1 false
  br i1 %76, label %79, label %77

77:                                               ; preds = %71
  %78 = icmp eq i64 %73, %72
  br label %373

79:                                               ; preds = %71
  %80 = load i64, ptr %3, align 8, !tbaa !210
  %81 = icmp eq i64 %73, %80
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %83 = load i64, ptr %82, align 8
  %84 = icmp eq i64 %72, %83
  %85 = select i1 %81, i1 %84, i1 false
  br i1 %85, label %373, label %86

86:                                               ; preds = %79
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %88 = load i32, ptr %87, align 8, !tbaa !211
  %89 = add nsw i32 %88, 1
  store i32 %89, ptr %87, align 8, !tbaa !211
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %91 = load i32, ptr %90, align 4, !tbaa !208
  %92 = icmp eq i32 %89, %91
  br i1 %92, label %93, label %95

93:                                               ; preds = %86
  %94 = shl nsw i32 %89, 1
  store i64 %73, ptr %3, align 8, !tbaa !20
  store i64 %72, ptr %82, align 8, !tbaa !20
  store i32 %94, ptr %90, align 4, !tbaa !6
  br label %95

95:                                               ; preds = %93, %86
  switch i8 %6, label %213 [
    i8 64, label %96
    i8 91, label %146
  ]

96:                                               ; preds = %95
  %97 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %98 = tail call fastcc ptr @fields_of(ptr noundef nonnull %97, i64 noundef -1)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 24
  %100 = load i64, ptr %99, align 8, !tbaa !20
  %101 = inttoptr i64 %73 to ptr
  %102 = inttoptr i64 %72 to ptr
  %103 = icmp eq i64 %100, -2
  br i1 %103, label %104, label %114

104:                                              ; preds = %96
  %105 = load i64, ptr %101, align 8, !tbaa !20
  %106 = load i64, ptr %102, align 8, !tbaa !20
  %107 = icmp eq i64 %105, %106
  br i1 %107, label %108, label %373

108:                                              ; preds = %104
  %109 = tail call fastcc ptr @fields_of(ptr noundef nonnull %97, i64 noundef %105)
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 24
  %111 = load i64, ptr %110, align 8, !tbaa !20
  %112 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %113 = getelementptr inbounds nuw i8, ptr %102, i64 8
  br label %114

114:                                              ; preds = %108, %96
  %115 = phi i64 [ %111, %108 ], [ %100, %96 ]
  %116 = phi ptr [ %109, %108 ], [ %98, %96 ]
  %117 = phi ptr [ %112, %108 ], [ %101, %96 ]
  %118 = phi ptr [ %113, %108 ], [ %102, %96 ]
  %119 = getelementptr inbounds nuw i8, ptr %116, i64 16
  %120 = load ptr, ptr %119, align 8, !tbaa !212
  %121 = icmp slt i64 %115, 0
  br i1 %121, label %373, label %122

122:                                              ; preds = %114
  %123 = icmp eq i64 %115, 0
  br i1 %123, label %373, label %124

124:                                              ; preds = %122, %143
  %125 = phi i64 [ %144, %143 ], [ 0, %122 ]
  %126 = getelementptr inbounds nuw ptr, ptr %120, i64 %125
  %127 = load ptr, ptr %126, align 8, !tbaa !15
  %128 = load i8, ptr %127, align 1, !tbaa !19
  %129 = getelementptr inbounds nuw i64, ptr %117, i64 %125
  %130 = getelementptr inbounds nuw i64, ptr %118, i64 %125
  switch i8 %128, label %139 [
    i8 98, label %131
    i8 105, label %135
  ]

131:                                              ; preds = %124
  %132 = load i8, ptr %129, align 1, !tbaa !19
  %133 = load i8, ptr %130, align 1, !tbaa !19
  %134 = icmp eq i8 %132, %133
  br i1 %134, label %143, label %373

135:                                              ; preds = %124
  %136 = load i64, ptr %129, align 8, !tbaa !20
  %137 = load i64, ptr %130, align 8, !tbaa !20
  %138 = icmp eq i64 %136, %137
  br i1 %138, label %143, label %373

139:                                              ; preds = %124
  %140 = load i64, ptr %129, align 8, !tbaa !20
  %141 = load i64, ptr %130, align 8, !tbaa !20
  %142 = tail call fastcc zeroext i1 @same(i64 noundef %140, i64 noundef %141, ptr noundef nonnull %127, ptr noundef nonnull byval(%struct.Pair) align 8 %3)
  br i1 %142, label %143, label %373

143:                                              ; preds = %139, %135, %131
  %144 = add nuw nsw i64 %125, 1
  %145 = icmp eq i64 %144, %115
  br i1 %145, label %373, label %124, !llvm.loop !214

146:                                              ; preds = %95
  %147 = inttoptr i64 %73 to ptr
  %148 = inttoptr i64 %72 to ptr
  %149 = getelementptr inbounds nuw i8, ptr %147, i64 8
  %150 = load i64, ptr %149, align 8, !tbaa !101
  %151 = getelementptr inbounds nuw i8, ptr %148, i64 8
  %152 = load i64, ptr %151, align 8, !tbaa !101
  %153 = icmp eq i64 %150, %152
  br i1 %153, label %154, label %373

154:                                              ; preds = %146
  %155 = icmp eq i64 %150, 0
  br i1 %155, label %373, label %156

156:                                              ; preds = %154
  %157 = getelementptr inbounds nuw i8, ptr %147, i64 24
  %158 = getelementptr inbounds nuw i8, ptr %148, i64 24
  %159 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %164

160:                                              ; preds = %210
  %161 = add nuw nsw i64 %165, 1
  %162 = load i64, ptr %149, align 8, !tbaa !101
  %163 = icmp ult i64 %161, %162
  br i1 %163, label %164, label %373, !llvm.loop !215

164:                                              ; preds = %156, %160
  %165 = phi i64 [ 0, %156 ], [ %161, %160 ]
  %166 = load i64, ptr %157, align 8, !tbaa !96
  %167 = icmp ult i64 %166, 2
  br i1 %167, label %168, label %172

168:                                              ; preds = %164
  %169 = load ptr, ptr %147, align 8, !tbaa !99
  %170 = getelementptr inbounds nuw i64, ptr %169, i64 %165
  %171 = load i64, ptr %170, align 8, !tbaa !20
  br label %187

172:                                              ; preds = %164
  %173 = icmp eq i64 %166, 2
  %174 = load ptr, ptr %147, align 8, !tbaa !99
  br i1 %173, label %175, label %179

175:                                              ; preds = %172
  %176 = getelementptr inbounds nuw i32, ptr %174, i64 %165
  %177 = load i32, ptr %176, align 4, !tbaa !6
  %178 = sext i32 %177 to i64
  br label %187

179:                                              ; preds = %172
  %180 = getelementptr inbounds nuw i8, ptr %174, i64 %165
  %181 = load i8, ptr %180, align 1, !tbaa !19
  %182 = icmp eq i64 %166, 3
  %183 = zext i8 %181 to i64
  %184 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %183
  %185 = ptrtoint ptr %184 to i64
  %186 = select i1 %182, i64 %183, i64 %185
  br label %187

187:                                              ; preds = %168, %175, %179
  %188 = phi i64 [ %171, %168 ], [ %178, %175 ], [ %186, %179 ]
  %189 = load i64, ptr %158, align 8, !tbaa !96
  %190 = icmp ult i64 %189, 2
  br i1 %190, label %191, label %195

191:                                              ; preds = %187
  %192 = load ptr, ptr %148, align 8, !tbaa !99
  %193 = getelementptr inbounds nuw i64, ptr %192, i64 %165
  %194 = load i64, ptr %193, align 8, !tbaa !20
  br label %210

195:                                              ; preds = %187
  %196 = icmp eq i64 %189, 2
  %197 = load ptr, ptr %148, align 8, !tbaa !99
  br i1 %196, label %198, label %202

198:                                              ; preds = %195
  %199 = getelementptr inbounds nuw i32, ptr %197, i64 %165
  %200 = load i32, ptr %199, align 4, !tbaa !6
  %201 = sext i32 %200 to i64
  br label %210

202:                                              ; preds = %195
  %203 = getelementptr inbounds nuw i8, ptr %197, i64 %165
  %204 = load i8, ptr %203, align 1, !tbaa !19
  %205 = icmp eq i64 %189, 3
  %206 = zext i8 %204 to i64
  %207 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %206
  %208 = ptrtoint ptr %207 to i64
  %209 = select i1 %205, i64 %206, i64 %208
  br label %210

210:                                              ; preds = %191, %198, %202
  %211 = phi i64 [ %194, %191 ], [ %201, %198 ], [ %209, %202 ]
  %212 = tail call fastcc zeroext i1 @same(i64 noundef %188, i64 noundef %211, ptr noundef nonnull %159, ptr noundef nonnull byval(%struct.Pair) align 8 %3)
  br i1 %212, label %160, label %373

213:                                              ; preds = %95
  %214 = inttoptr i64 %73 to ptr
  %215 = inttoptr i64 %72 to ptr
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 16
  %217 = load i32, ptr %216, align 8, !tbaa !174
  %218 = getelementptr inbounds nuw i8, ptr %215, i64 16
  %219 = load i32, ptr %218, align 8, !tbaa !174
  %220 = icmp eq i32 %217, %219
  br i1 %220, label %221, label %373

221:                                              ; preds = %213
  %222 = getelementptr inbounds nuw i8, ptr %214, i64 20
  %223 = load i32, ptr %222, align 4, !tbaa !172
  %224 = icmp eq i32 %223, 0
  br i1 %224, label %373, label %225

225:                                              ; preds = %221
  %226 = zext i32 %223 to i64
  %227 = getelementptr inbounds nuw i8, ptr %214, i64 8
  %228 = getelementptr inbounds nuw i8, ptr %215, i64 20
  %229 = getelementptr inbounds nuw i8, ptr %215, i64 8
  %230 = getelementptr inbounds nuw i8, ptr %214, i64 28
  %231 = getelementptr inbounds nuw i8, ptr %215, i64 28
  %232 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %233

233:                                              ; preds = %225, %367
  %234 = phi i64 [ %226, %225 ], [ %370, %367 ]
  %235 = phi i64 [ 0, %225 ], [ %368, %367 ]
  %236 = load ptr, ptr %227, align 8, !tbaa !176
  br label %237

237:                                              ; preds = %242, %233
  %238 = phi i64 [ %235, %233 ], [ %243, %242 ]
  %239 = getelementptr inbounds i32, ptr %236, i64 %238
  %240 = load i32, ptr %239, align 4, !tbaa !6
  %241 = icmp eq i32 %240, 0
  br i1 %241, label %242, label %245

242:                                              ; preds = %237
  %243 = add i64 %238, 1
  %244 = icmp eq i64 %243, %234
  br i1 %244, label %373, label %237, !llvm.loop !187

245:                                              ; preds = %237
  %246 = icmp slt i64 %238, 0
  br i1 %246, label %373, label %247

247:                                              ; preds = %245
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %248 = load ptr, ptr %214, align 8, !tbaa !171
  %249 = getelementptr inbounds nuw %struct.Entry, ptr %248, i64 %238
  %250 = load i64, ptr %249, align 8, !tbaa !180
  %251 = load i32, ptr %228, align 4, !tbaa !172
  %252 = zext i32 %251 to i64
  %253 = icmp samesign ult i64 %238, %252
  br i1 %253, label %257, label %254

254:                                              ; preds = %247
  %255 = load i8, ptr %230, align 4, !tbaa !164, !range !44
  %256 = load i8, ptr %231, align 4, !tbaa !164, !range !44
  br label %302

257:                                              ; preds = %247
  %258 = load ptr, ptr %229, align 8, !tbaa !176
  %259 = getelementptr inbounds nuw i32, ptr %258, i64 %238
  %260 = load i32, ptr %259, align 4, !tbaa !6
  %261 = icmp eq i32 %260, %240
  %262 = load i8, ptr %230, align 4, !tbaa !164, !range !44
  %263 = load i8, ptr %231, align 4, !tbaa !164, !range !44
  %264 = icmp eq i8 %262, %263
  %265 = select i1 %261, i1 %264, i1 false
  br i1 %265, label %266, label %302

266:                                              ; preds = %257
  %267 = load ptr, ptr %215, align 8, !tbaa !171
  %268 = getelementptr inbounds nuw %struct.Entry, ptr %267, i64 %238
  %269 = load i64, ptr %268, align 8, !tbaa !180
  %270 = icmp eq i64 %269, %250
  br i1 %270, label %336, label %271

271:                                              ; preds = %266
  %272 = trunc nuw i8 %262 to i1
  br i1 %272, label %273, label %330

273:                                              ; preds = %271
  %274 = inttoptr i64 %269 to ptr
  %275 = inttoptr i64 %250 to ptr
  %276 = load i8, ptr %274, align 1, !tbaa !19
  %277 = zext i8 %276 to i32
  %278 = load i8, ptr %275, align 1, !tbaa !19
  %279 = zext i8 %278 to i32
  %280 = sub nsw i32 %277, %279
  %281 = icmp ne i32 %280, 0
  %282 = icmp eq i8 %278, 0
  %283 = or i1 %282, %281
  br i1 %283, label %299, label %284

284:                                              ; preds = %273
  %285 = getelementptr inbounds nuw i8, ptr %274, i64 1
  %286 = load i8, ptr %285, align 1, !tbaa !19
  %287 = zext i8 %286 to i32
  %288 = getelementptr inbounds nuw i8, ptr %275, i64 1
  %289 = load i8, ptr %288, align 1, !tbaa !19
  %290 = zext i8 %289 to i32
  %291 = sub nsw i32 %287, %290
  %292 = icmp ne i32 %291, 0
  %293 = icmp eq i8 %289, 0
  %294 = or i1 %293, %292
  br i1 %294, label %299, label %295

295:                                              ; preds = %284
  %296 = getelementptr inbounds nuw i8, ptr %274, i64 2
  %297 = getelementptr inbounds nuw i8, ptr %275, i64 2
  %298 = tail call fastcc i32 @compare_rest(ptr noundef nonnull readonly %296, ptr noundef nonnull readonly %297)
  br label %299

299:                                              ; preds = %273, %284, %295
  %300 = phi i32 [ %291, %284 ], [ %280, %273 ], [ %298, %295 ]
  %301 = icmp eq i32 %300, 0
  br i1 %301, label %336, label %330

302:                                              ; preds = %254, %257
  %303 = phi i8 [ %256, %254 ], [ %263, %257 ]
  %304 = phi i8 [ %255, %254 ], [ %262, %257 ]
  %305 = icmp eq i8 %304, %303
  br i1 %305, label %330, label %306

306:                                              ; preds = %302
  %307 = trunc nuw i8 %303 to i1
  br i1 %307, label %308, label %322

308:                                              ; preds = %306
  %309 = inttoptr i64 %250 to ptr
  %310 = load i8, ptr %309, align 1, !tbaa !19
  %311 = icmp eq i8 %310, 0
  br i1 %311, label %324, label %312

312:                                              ; preds = %308, %312
  %313 = phi i8 [ %320, %312 ], [ %310, %308 ]
  %314 = phi ptr [ %319, %312 ], [ %309, %308 ]
  %315 = phi i64 [ %318, %312 ], [ -3750763034362895579, %308 ]
  %316 = zext i8 %313 to i64
  %317 = xor i64 %315, %316
  %318 = mul i64 %317, 1099511628211
  %319 = getelementptr inbounds nuw i8, ptr %314, i64 1
  %320 = load i8, ptr %319, align 1, !tbaa !19
  %321 = icmp eq i8 %320, 0
  br i1 %321, label %324, label %312, !llvm.loop !170

322:                                              ; preds = %306
  %323 = xor i64 %250, -3750763034362895579
  br label %324

324:                                              ; preds = %312, %308, %322
  %325 = phi i64 [ %323, %322 ], [ -3750763034362895579, %308 ], [ %318, %312 ]
  %326 = mul i64 %325, -7046029254386353131
  %327 = lshr i64 %326, 32
  %328 = trunc nuw i64 %327 to i32
  %329 = or i32 %328, 1
  br label %330

330:                                              ; preds = %299, %271, %302, %324
  %331 = phi i32 [ %329, %324 ], [ %240, %302 ], [ %240, %271 ], [ %240, %299 ]
  %332 = call fastcc i64 @find_entry(ptr noundef nonnull %215, i64 noundef %250, i32 noundef %331, ptr noundef %5)
  %333 = icmp slt i64 %332, 0
  br i1 %333, label %372, label %334

334:                                              ; preds = %330
  %335 = load ptr, ptr %215, align 8, !tbaa !171
  br label %336

336:                                              ; preds = %334, %266, %299
  %337 = phi ptr [ %335, %334 ], [ %267, %299 ], [ %267, %266 ]
  %338 = phi i64 [ %332, %334 ], [ %238, %299 ], [ %238, %266 ]
  %339 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %340 = load i64, ptr %339, align 8, !tbaa !184
  %341 = getelementptr inbounds nuw %struct.Entry, ptr %337, i64 %338
  %342 = getelementptr inbounds nuw i8, ptr %341, i64 8
  %343 = load i64, ptr %342, align 8, !tbaa !184
  %344 = load i8, ptr %232, align 1, !tbaa !19
  br label %345

345:                                              ; preds = %363, %336
  %346 = phi i8 [ %344, %336 ], [ %358, %363 ]
  %347 = phi ptr [ %232, %336 ], [ %357, %363 ]
  %348 = phi i32 [ 0, %336 ], [ %356, %363 ]
  switch i8 %346, label %351 [
    i8 91, label %349
    i8 123, label %349
  ]

349:                                              ; preds = %345, %345
  %350 = add nsw i32 %348, 1
  br label %351

351:                                              ; preds = %349, %345
  %352 = phi i32 [ %350, %349 ], [ %348, %345 ]
  switch i8 %346, label %355 [
    i8 93, label %353
    i8 125, label %353
  ]

353:                                              ; preds = %351, %351
  %354 = add nsw i32 %352, -1
  br label %355

355:                                              ; preds = %353, %351
  %356 = phi i32 [ %354, %353 ], [ %352, %351 ]
  %357 = getelementptr inbounds nuw i8, ptr %347, i64 1
  %358 = load i8, ptr %357, align 1, !tbaa !19
  %359 = icmp eq i8 %358, 0
  br i1 %359, label %364, label %360

360:                                              ; preds = %355
  %361 = icmp eq i32 %356, 0
  br i1 %361, label %362, label %363

362:                                              ; preds = %360
  switch i8 %358, label %363 [
    i8 58, label %364
    i8 93, label %364
    i8 125, label %364
  ]

363:                                              ; preds = %362, %360
  br label %345

364:                                              ; preds = %355, %362, %362, %362
  %365 = getelementptr inbounds nuw i8, ptr %347, i64 3
  %366 = tail call fastcc zeroext i1 @same(i64 noundef %340, i64 noundef %343, ptr noundef nonnull %365, ptr noundef nonnull byval(%struct.Pair) align 8 %3)
  br i1 %366, label %367, label %372

367:                                              ; preds = %364
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  %368 = add nuw nsw i64 %238, 1
  %369 = load i32, ptr %222, align 4, !tbaa !172
  %370 = zext i32 %369 to i64
  %371 = icmp slt i64 %368, %370
  br i1 %371, label %233, label %373

372:                                              ; preds = %330, %364
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  br label %373, !llvm.loop !216

373:                                              ; preds = %210, %160, %143, %131, %135, %139, %245, %367, %242, %114, %104, %122, %154, %221, %372, %213, %146, %79, %7, %35, %77, %42, %38
  %374 = phi i1 [ %78, %77 ], [ %41, %38 ], [ %43, %42 ], [ %37, %35 ], [ true, %242 ], [ true, %79 ], [ false, %213 ], [ true, %7 ], [ true, %221 ], [ false, %146 ], [ true, %154 ], [ false, %372 ], [ false, %131 ], [ true, %245 ], [ false, %114 ], [ false, %104 ], [ true, %122 ], [ true, %367 ], [ false, %135 ], [ false, %139 ], [ true, %143 ], [ %212, %160 ], [ %212, %210 ]
  ret i1 %374
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #64
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !101
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %42, label %9

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %12

12:                                               ; preds = %9, %38
  %13 = phi i64 [ 0, %9 ], [ %39, %38 ]
  %14 = load i64, ptr %10, align 8, !tbaa !96
  %15 = icmp ult i64 %14, 2
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !tbaa !99
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %13
  %19 = load i64, ptr %18, align 8, !tbaa !20
  br label %35

20:                                               ; preds = %12
  %21 = icmp eq i64 %14, 2
  %22 = load ptr, ptr %0, align 8, !tbaa !99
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
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  store i32 1, ptr %11, align 4, !tbaa !208
  %37 = tail call fastcc zeroext i1 @same(i64 noundef %36, i64 noundef %1, ptr noundef nonnull %2, ptr noundef nonnull byval(%struct.Pair) align 8 %4)
  br i1 %37, label %42, label %38

38:                                               ; preds = %35
  %39 = add nuw nsw i64 %13, 1
  %40 = load i64, ptr %6, align 8, !tbaa !101
  %41 = icmp ult i64 %39, %40
  br i1 %41, label %12, label %42, !llvm.loop !217

42:                                               ; preds = %35, %38, %3
  %43 = phi i64 [ -1, %3 ], [ -1, %38 ], [ %13, %35 ]
  ret i64 %43
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp sgt i64 %4, 576460752303423487
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #60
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
  store i64 1, ptr %15, align 8, !tbaa !96
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store ptr %16, ptr %14, align 8, !tbaa !99
  br label %23

17:                                               ; preds = %7
  %18 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 24
  store i64 1, ptr %19, align 8, !tbaa !96
  %20 = icmp eq i64 %4, 0
  br i1 %20, label %23, label %21

21:                                               ; preds = %17
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef zeroext true)
  store ptr %22, ptr %18, align 8, !tbaa !99
  br label %23

23:                                               ; preds = %12, %17, %21
  %24 = phi ptr [ %18, %17 ], [ %18, %21 ], [ %14, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  store i64 %4, ptr %25, align 8, !tbaa !100
  %26 = load i64, ptr %3, align 8, !tbaa !101
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %31

30:                                               ; preds = %54, %23
  ret ptr %24

31:                                               ; preds = %28, %54
  %32 = phi i64 [ 0, %28 ], [ %56, %54 ]
  %33 = load i64, ptr %29, align 8, !tbaa !96
  %34 = icmp ult i64 %33, 2
  br i1 %34, label %35, label %39

35:                                               ; preds = %31
  %36 = load ptr, ptr %0, align 8, !tbaa !99
  %37 = getelementptr inbounds nuw i64, ptr %36, i64 %32
  %38 = load i64, ptr %37, align 8, !tbaa !20
  br label %54

39:                                               ; preds = %31
  %40 = icmp eq i64 %33, 2
  %41 = load ptr, ptr %0, align 8, !tbaa !99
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
  %57 = load i64, ptr %3, align 8, !tbaa !101
  %58 = icmp ult i64 %56, %57
  br i1 %58, label %31, label %30, !llvm.loop !218
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fputs(ptr noundef %0, ptr noundef %2)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #9 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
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
  store i8 %11, ptr %13, align 1, !tbaa !19
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !49

16:                                               ; preds = %6
  %17 = icmp slt i64 %0, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %16
  store i8 45, ptr %3, align 16, !tbaa !19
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
  %35 = load <16 x i8>, ptr %33, align 1, !tbaa !19
  %36 = load <16 x i8>, ptr %34, align 1, !tbaa !19
  %37 = shufflevector <16 x i8> %35, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %38 = shufflevector <16 x i8> %36, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 %30
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  store <16 x i8> %37, ptr %39, align 1, !tbaa !19
  store <16 x i8> %38, ptr %40, align 1, !tbaa !19
  %41 = add nuw i64 %30, 32
  %42 = icmp eq i64 %41, %26
  br i1 %42, label %43, label %29, !llvm.loop !219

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
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = add i64 %49, 1
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 %49
  store i8 %53, ptr %55, align 1, !tbaa !19
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %57, label %48, !llvm.loop !220

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = load ptr, ptr @stdout, align 8, !tbaa !17
  %61 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %60)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_format(ptr noundef readonly captures(none) %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef null, i64 noundef 0, ptr noundef readonly %0, double noundef %1)
  %4 = add nsw i32 %3, 1
  %5 = sext i32 %4 to i64
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %6, i64 noundef %5, ptr noundef readonly %0, double noundef %1)
  %8 = load ptr, ptr @stdout, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %6, ptr noundef %8)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #9 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @stdout, align 8, !tbaa !17
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #33 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.25, i32 noundef 0) #60
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #61
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #34 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #60
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @stderr, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8) #62
  %10 = load ptr, ptr @stderr, align 8, !tbaa !17
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #63
  unreachable
}

; Function Attrs: cold nofree nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #35 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @stderr, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4) #62
  %6 = load ptr, ptr @stderr, align 8, !tbaa !17
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #66
  %4 = load ptr, ptr @stdout, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = icmp eq ptr %3, null
  br i1 %8, label %27, label %9

9:                                                ; preds = %2, %22
  %10 = phi i64 [ %23, %22 ], [ 64, %2 ]
  %11 = phi ptr [ %24, %22 ], [ %3, %2 ]
  %12 = phi i64 [ %16, %22 ], [ 0, %2 ]
  %13 = load ptr, ptr @stdin, align 8, !tbaa !17
  %14 = tail call i32 @getc(ptr noundef %13)
  switch i32 %14, label %15 [
    i32 -1, label %28
    i32 10, label %28
  ]

15:                                               ; preds = %9
  %16 = add i64 %12, 1
  %17 = icmp eq i64 %16, %10
  br i1 %17, label %18, label %22

18:                                               ; preds = %15
  %19 = shl i64 %10, 1
  %20 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %19) #67
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %18, %15
  %23 = phi i64 [ %19, %18 ], [ %10, %15 ]
  %24 = phi ptr [ %20, %18 ], [ %11, %15 ]
  %25 = trunc i32 %14 to i8
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 %12
  store i8 %25, ptr %26, align 1, !tbaa !19
  br label %9, !llvm.loop !221

27:                                               ; preds = %18, %2
  tail call fastcc void @out_of_memory() #60
  unreachable

28:                                               ; preds = %9, %9
  %29 = icmp eq i32 %14, -1
  %30 = icmp eq i64 %12, 0
  %31 = and i1 %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @rt_fail(ptr noundef nonnull @.str.26, i32 noundef %1) #60
  unreachable

33:                                               ; preds = %28
  br i1 %30, label %41, label %34

34:                                               ; preds = %33
  %35 = getelementptr i8, ptr %11, i64 %12
  %36 = getelementptr i8, ptr %35, i64 -1
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 13
  %39 = sext i1 %38 to i64
  %40 = add i64 %12, %39
  br label %41

41:                                               ; preds = %34, %33
  %42 = phi i64 [ 0, %33 ], [ %40, %34 ]
  %43 = add i64 %42, 1
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull readonly align 1 %11, i64 %42, i1 false)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 %42
  store i8 0, ptr %45, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %11) #46
  ret ptr %44
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #36

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #37

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %18, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %6 = tail call ptr @__errno_location() #65
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10) #46
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %18, label %10

10:                                               ; preds = %4
  %11 = load i32, ptr %6, align 4, !tbaa !6
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %10
  %14 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.11) #64
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %4, %10, %13
  %19 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.27)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  br label %4

20:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %3 = call i32 @stat(ptr noundef %0, ptr noundef nonnull %2) #46
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %7 = load i32, ptr %6, align 8, !tbaa !222
  %8 = and i32 %7, 61440
  %9 = icmp eq i32 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret i64 %18
}

; Function Attrs: nofree nounwind
declare noundef i32 @stat(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #66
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #67
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !225

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #60
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.30, i64 3)
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %34, i64 3, i64 0
  br label %36

36:                                               ; preds = %32, %29
  %37 = phi i64 [ 0, %29 ], [ %35, %32 ]
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %37
  %39 = sub i64 %12, %37
  %40 = add i64 %39, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr nonnull readonly align 1 %38, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %13) #46
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #64
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.31)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #60
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %5 = call i32 @stat(ptr noundef readonly %0, ptr noundef nonnull %4) #46
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %9 = load i32, ptr %8, align 8, !tbaa !222
  %10 = and i32 %9, 61440
  %11 = icmp eq i32 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %20

17:                                               ; preds = %12
  %18 = tail call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  %19 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !96
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %7, align 8, !tbaa !100
  %8 = load i8, ptr %4, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %158, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  br label %12

12:                                               ; preds = %10, %154
  %13 = phi ptr [ null, %10 ], [ %155, %154 ]
  %14 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !96
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 0, ptr %16, align 8, !tbaa !100
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !101
  %20 = load i64, ptr %16, align 8, !tbaa !100
  %21 = icmp eq i64 %19, %20
  br i1 %21, label %22, label %25

22:                                               ; preds = %12, %43
  %23 = phi ptr [ %39, %43 ], [ %17, %12 ]
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %24 = load i64, ptr %18, align 8, !tbaa !101
  br label %25

25:                                               ; preds = %12, %22
  %26 = phi i64 [ %24, %22 ], [ %19, %12 ]
  %27 = phi ptr [ %23, %22 ], [ %17, %12 ]
  br label %28

28:                                               ; preds = %25, %37
  %29 = phi i64 [ %40, %37 ], [ %26, %25 ]
  %30 = phi ptr [ %39, %37 ], [ %27, %25 ]
  %31 = ptrtoint ptr %30 to i64
  %32 = load ptr, ptr %14, align 8, !tbaa !99
  %33 = add i64 %29, 1
  store i64 %33, ptr %18, align 8, !tbaa !101
  %34 = getelementptr inbounds nuw i64, ptr %32, i64 %29
  store i64 %31, ptr %34, align 8, !tbaa !20
  %35 = load ptr, ptr %3, align 8, !tbaa !15
  %36 = load i8, ptr %35, align 1, !tbaa !19
  switch i8 %36, label %44 [
    i8 44, label %37
    i8 0, label %46
  ]

37:                                               ; preds = %28
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 1
  store ptr %38, ptr %3, align 8, !tbaa !15
  %39 = call fastcc ptr @csv_cell(ptr noundef %3)
  %40 = load i64, ptr %18, align 8, !tbaa !101
  %41 = load i64, ptr %16, align 8, !tbaa !100
  %42 = icmp eq i64 %40, %41
  br i1 %42, label %43, label %28, !llvm.loop !226

43:                                               ; preds = %37
  br label %22, !llvm.loop !226

44:                                               ; preds = %28
  %45 = getelementptr inbounds nuw i8, ptr %35, i64 1
  store ptr %45, ptr %3, align 8, !tbaa !15
  br label %46

46:                                               ; preds = %28, %44
  %47 = phi ptr [ %45, %44 ], [ %35, %28 ]
  %48 = icmp eq i64 %29, 0
  br i1 %48, label %49, label %71

49:                                               ; preds = %46
  %50 = load i64, ptr %15, align 8, !tbaa !96
  %51 = icmp ult i64 %50, 2
  br i1 %51, label %52, label %54

52:                                               ; preds = %49
  %53 = load i64, ptr %32, align 8, !tbaa !20
  br label %66

54:                                               ; preds = %49
  %55 = icmp eq i64 %50, 2
  br i1 %55, label %56, label %59

56:                                               ; preds = %54
  %57 = load i32, ptr %32, align 4, !tbaa !6
  %58 = sext i32 %57 to i64
  br label %66

59:                                               ; preds = %54
  %60 = load i8, ptr %32, align 1, !tbaa !19
  %61 = icmp eq i64 %50, 3
  %62 = zext i8 %60 to i64
  %63 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %62
  %64 = ptrtoint ptr %63 to i64
  %65 = select i1 %61, i64 %62, i64 %64
  br label %66

66:                                               ; preds = %52, %56, %59
  %67 = phi i64 [ %53, %52 ], [ %58, %56 ], [ %65, %59 ]
  %68 = inttoptr i64 %67 to ptr
  %69 = load i8, ptr %68, align 1, !tbaa !19
  %70 = icmp eq i8 %69, 0
  br i1 %70, label %154, label %71, !llvm.loop !227

71:                                               ; preds = %66, %46
  %72 = icmp eq ptr %13, null
  br i1 %72, label %154, label %73, !llvm.loop !227

73:                                               ; preds = %71
  %74 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %75 = load i64, ptr %74, align 8, !tbaa !101
  %76 = icmp ugt i64 %33, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %73
  %78 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.32)
  tail call void @rt_fail(ptr noundef %78, i32 noundef %1) #60
  unreachable

79:                                               ; preds = %73
  %80 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 28
  store i8 1, ptr %81, align 4, !tbaa !164
  %82 = getelementptr inbounds nuw i8, ptr %80, i64 29
  store i8 1, ptr %82, align 1, !tbaa !168
  %83 = load i64, ptr %74, align 8, !tbaa !101
  %84 = icmp eq i64 %83, 0
  br i1 %84, label %87, label %85

85:                                               ; preds = %79
  %86 = getelementptr inbounds nuw i8, ptr %13, i64 24
  br label %99

87:                                               ; preds = %148, %79
  %88 = ptrtoint ptr %80 to i64
  %89 = load i64, ptr %11, align 8, !tbaa !101
  %90 = load i64, ptr %7, align 8, !tbaa !100
  %91 = icmp eq i64 %89, %90
  br i1 %91, label %92, label %94

92:                                               ; preds = %87
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %93 = load i64, ptr %11, align 8, !tbaa !101
  br label %94

94:                                               ; preds = %87, %92
  %95 = phi i64 [ %93, %92 ], [ %89, %87 ]
  %96 = load ptr, ptr %5, align 8, !tbaa !99
  %97 = add i64 %95, 1
  store i64 %97, ptr %11, align 8, !tbaa !101
  %98 = getelementptr inbounds nuw i64, ptr %96, i64 %95
  store i64 %88, ptr %98, align 8, !tbaa !20
  br label %154

99:                                               ; preds = %85, %148
  %100 = phi i64 [ 0, %85 ], [ %151, %148 ]
  %101 = load i64, ptr %86, align 8, !tbaa !96
  %102 = icmp ult i64 %101, 2
  br i1 %102, label %103, label %107

103:                                              ; preds = %99
  %104 = load ptr, ptr %13, align 8, !tbaa !99
  %105 = getelementptr inbounds nuw i64, ptr %104, i64 %100
  %106 = load i64, ptr %105, align 8, !tbaa !20
  br label %122

107:                                              ; preds = %99
  %108 = icmp eq i64 %101, 2
  %109 = load ptr, ptr %13, align 8, !tbaa !99
  br i1 %108, label %110, label %114

110:                                              ; preds = %107
  %111 = getelementptr inbounds nuw i32, ptr %109, i64 %100
  %112 = load i32, ptr %111, align 4, !tbaa !6
  %113 = sext i32 %112 to i64
  br label %122

114:                                              ; preds = %107
  %115 = getelementptr inbounds nuw i8, ptr %109, i64 %100
  %116 = load i8, ptr %115, align 1, !tbaa !19
  %117 = icmp eq i64 %101, 3
  %118 = zext i8 %116 to i64
  %119 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %118
  %120 = ptrtoint ptr %119 to i64
  %121 = select i1 %117, i64 %118, i64 %120
  br label %122

122:                                              ; preds = %103, %110, %114
  %123 = phi i64 [ %106, %103 ], [ %113, %110 ], [ %121, %114 ]
  %124 = load i64, ptr %18, align 8, !tbaa !101
  %125 = icmp ult i64 %100, %124
  br i1 %125, label %126, label %148

126:                                              ; preds = %122
  %127 = load i64, ptr %15, align 8, !tbaa !96
  %128 = icmp ult i64 %127, 2
  br i1 %128, label %129, label %133

129:                                              ; preds = %126
  %130 = load ptr, ptr %14, align 8, !tbaa !99
  %131 = getelementptr inbounds nuw i64, ptr %130, i64 %100
  %132 = load i64, ptr %131, align 8, !tbaa !20
  br label %148

133:                                              ; preds = %126
  %134 = icmp eq i64 %127, 2
  %135 = load ptr, ptr %14, align 8, !tbaa !99
  br i1 %134, label %136, label %140

136:                                              ; preds = %133
  %137 = getelementptr inbounds nuw i32, ptr %135, i64 %100
  %138 = load i32, ptr %137, align 4, !tbaa !6
  %139 = sext i32 %138 to i64
  br label %148

140:                                              ; preds = %133
  %141 = getelementptr inbounds nuw i8, ptr %135, i64 %100
  %142 = load i8, ptr %141, align 1, !tbaa !19
  %143 = icmp eq i64 %127, 3
  %144 = zext i8 %142 to i64
  %145 = getelementptr inbounds nuw [2 x i8], ptr @single, i64 %144
  %146 = ptrtoint ptr %145 to i64
  %147 = select i1 %143, i64 %144, i64 %146
  br label %148

148:                                              ; preds = %140, %136, %129, %122
  %149 = phi i64 [ ptrtoint (ptr @.str.10 to i64), %122 ], [ %132, %129 ], [ %139, %136 ], [ %147, %140 ]
  %150 = tail call ptr @rt_map_place(ptr noundef %80, i64 noundef %123)
  store i64 %149, ptr %150, align 8, !tbaa !20
  %151 = add nuw nsw i64 %100, 1
  %152 = load i64, ptr %74, align 8, !tbaa !101
  %153 = icmp ult i64 %151, %152
  br i1 %153, label %99, label %87, !llvm.loop !228

154:                                              ; preds = %71, %66, %94
  %155 = phi ptr [ %13, %94 ], [ %13, %66 ], [ %14, %71 ]
  %156 = load i8, ptr %47, align 1, !tbaa !19
  %157 = icmp eq i8 %156, 0
  br i1 %157, label %158, label %12

158:                                              ; preds = %154, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.82) #64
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr nonnull readonly align 1 %2, i64 %19, i1 false)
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
  br label %25, !llvm.loop !229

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
  br i1 %48, label %40, label %49, !llvm.loop !230

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.82) #64
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull readonly @.str.33)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #64
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef readonly %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #60
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_append(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull readonly @.str.34)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %1) #64
  %8 = tail call i64 @fwrite(ptr noundef nonnull readonly %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %6, %3
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef readonly %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #60
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 3, ptr %9, align 8, !tbaa !96
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef 4096, i1 noundef zeroext false)
  store ptr %10, ptr %8, align 8, !tbaa !99
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 4096, ptr %11, align 8, !tbaa !100
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !101
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 %13
  %15 = sub i64 4096, %13
  %16 = tail call i64 @fread(ptr noundef %14, i64 noundef 1, i64 noundef %15, ptr noundef nonnull %3)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %35, label %18

18:                                               ; preds = %7, %27
  %19 = phi i64 [ %33, %27 ], [ %16, %7 ]
  %20 = load i64, ptr %12, align 8, !tbaa !101
  %21 = add i64 %20, %19
  store i64 %21, ptr %12, align 8, !tbaa !101
  %22 = load i64, ptr %11, align 8, !tbaa !100
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %24, label %27

24:                                               ; preds = %18
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %25 = load i64, ptr %12, align 8, !tbaa !101
  %26 = load i64, ptr %11, align 8, !tbaa !100
  br label %27

27:                                               ; preds = %24, %18
  %28 = phi i64 [ %26, %24 ], [ %22, %18 ]
  %29 = phi i64 [ %25, %24 ], [ %21, %18 ]
  %30 = load ptr, ptr %8, align 8, !tbaa !99
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %29
  %32 = sub i64 %28, %29
  %33 = tail call i64 @fread(ptr noundef %31, i64 noundef 1, i64 noundef %32, ptr noundef nonnull %3)
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %35, label %18, !llvm.loop !231

35:                                               ; preds = %27, %7
  %36 = tail call i32 @fclose(ptr noundef nonnull %3)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = tail call i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = tail call noalias ptr @malloc(i64 noundef %6) #66
  %8 = icmp eq ptr %7, null
  br i1 %8, label %18, label %9

9:                                                ; preds = %3
  %10 = icmp eq i64 %5, 0
  br i1 %10, label %19, label %11

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !96
  %14 = icmp ult i64 %13, 2
  %15 = icmp eq i64 %13, 2
  %16 = icmp eq i64 %13, 3
  %17 = load ptr, ptr %1, align 8, !tbaa !99
  br label %23

18:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #60
  unreachable

19:                                               ; preds = %48, %9
  %20 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.33)
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %54

22:                                               ; preds = %19
  tail call void @free(ptr noundef nonnull %7) #46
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
  tail call void @free(ptr noundef nonnull %7) #46
  %43 = tail call ptr @rt_int_text(i64 noundef %40)
  %44 = tail call ptr @rt_join(ptr noundef nonnull @.str.35, ptr noundef %43)
  %45 = tail call ptr @rt_int_text(i64 noundef %24)
  %46 = tail call ptr @rt_join(ptr noundef nonnull @.str.36, ptr noundef %45)
  %47 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %46)
  tail call void @rt_fail(ptr noundef %47, i32 noundef %2) #60
  unreachable

48:                                               ; preds = %33, %39
  %49 = phi i64 [ %40, %39 ], [ %36, %33 ]
  %50 = trunc nuw i64 %49 to i8
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 %24
  store i8 %50, ptr %51, align 1, !tbaa !19
  %52 = add nuw i64 %24, 1
  %53 = icmp eq i64 %52, %5
  br i1 %53, label %19, label %23, !llvm.loop !232

54:                                               ; preds = %19
  %55 = load i64, ptr %4, align 8, !tbaa !101
  %56 = tail call i64 @fwrite(ptr noundef nonnull %7, i64 noundef 1, i64 noundef %55, ptr noundef nonnull %20)
  %57 = load i64, ptr %4, align 8, !tbaa !101
  %58 = icmp eq i64 %56, %57
  %59 = tail call i32 @fclose(ptr noundef nonnull %20)
  %60 = icmp eq i32 %59, 0
  %61 = select i1 %60, i1 %58, i1 false
  tail call void @free(ptr noundef nonnull %7) #46
  br i1 %61, label %64, label %62

62:                                               ; preds = %22, %54
  %63 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %63, i32 noundef %2) #60
  unreachable

64:                                               ; preds = %54
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0) #46
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1) #46
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i32 noundef 511) #46
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call ptr @__errno_location() #65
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !212
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %union.pthread_attr_t, align 8
  %5 = alloca i64, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #46
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #46
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #46
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #46
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #60
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @read(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #46
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !233

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @close(i32 noundef %20) #46
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @close(i32 noundef %22) #46
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @pipe(ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #33 {
  tail call fastcc void @find_stack()
  tail call void %0() #46
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i64 @fwrite(ptr nonnull @.str.85, i64 8, i64 1, ptr %2)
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
  %14 = tail call i64 @write(i32 noundef %13, ptr noundef nonnull @.str.10, i64 noundef 1) #46
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #63
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @pause() #46
  br label %17
}

; Function Attrs: nofree
declare noundef i64 @read(i32 noundef, ptr noundef captures(none), i64 noundef) local_unnamed_addr #39

declare i32 @close(i32 noundef) local_unnamed_addr #40

; Function Attrs: nofree nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #9 {
  %1 = alloca [80 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #46
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.38, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #46
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %union.pthread_attr_t, align 8
  %6 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  store ptr %2, ptr %4, align 8, !tbaa !234
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !236
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !237
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 1, ptr %12, align 8, !tbaa !238
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %13, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  %14 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #46
  %15 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #46
  %16 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #46
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %3
  %19 = load i32, ptr %7, align 8, !tbaa !236
  %20 = load ptr, ptr %10, align 8, !tbaa !237
  %21 = call i32 %2(i32 noundef %19, ptr noundef %20) #46
  br label %26

22:                                               ; preds = %3
  %23 = load i64, ptr %6, align 8, !tbaa !20
  %24 = call i32 @pthread_join(i64 noundef %23, ptr noundef null) #46
  %25 = load i32, ptr %12, align 8, !tbaa !238
  br label %26

26:                                               ; preds = %22, %18
  %27 = phi i32 [ %21, %18 ], [ %25, %22 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  ret i32 %27
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !234
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !236
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !237
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #46
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !238
  ret ptr null
}

declare i32 @pthread_join(i64 noundef, ptr noundef) local_unnamed_addr #40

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
  store i64 1, ptr %10, align 8, !tbaa !96
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store ptr %11, ptr %9, align 8, !tbaa !99
  br label %18

12:                                               ; preds = %0
  %13 = tail call ptr @rt_new(i64 noundef 4, i64 noundef 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store i64 1, ptr %14, align 8, !tbaa !96
  %15 = icmp eq i32 %1, 0
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext true)
  store ptr %17, ptr %13, align 8, !tbaa !99
  br label %18

18:                                               ; preds = %7, %12, %16
  %19 = phi ptr [ %13, %12 ], [ %13, %16 ], [ %9, %7 ]
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  store i64 %2, ptr %20, align 8, !tbaa !100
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
  %28 = load ptr, ptr @argument_values, align 8, !tbaa !212
  %29 = getelementptr inbounds nuw ptr, ptr %28, i64 %27
  %30 = load ptr, ptr %29, align 8, !tbaa !15
  %31 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %30) #64
  %32 = add i64 %31, 1
  %33 = tail call fastcc ptr @rt_alloc(i64 noundef %32, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %33, ptr nonnull readonly align 1 %30, i64 %31, i1 false)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 %31
  store i8 0, ptr %34, align 1, !tbaa !19
  %35 = ptrtoint ptr %33 to i64
  %36 = load i64, ptr %24, align 8, !tbaa !101
  %37 = load i64, ptr %20, align 8, !tbaa !100
  %38 = icmp eq i64 %36, %37
  br i1 %38, label %39, label %41

39:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %19)
  %40 = load i64, ptr %24, align 8, !tbaa !101
  br label %41

41:                                               ; preds = %26, %39
  %42 = phi i64 [ %40, %39 ], [ %36, %26 ]
  %43 = load ptr, ptr %19, align 8, !tbaa !99
  %44 = add i64 %42, 1
  store i64 %44, ptr %24, align 8, !tbaa !101
  %45 = getelementptr inbounds nuw i64, ptr %43, i64 %42
  store i64 %35, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %27, 1
  %47 = load i32, ptr @argument_count, align 4, !tbaa !6
  %48 = sext i32 %47 to i64
  %49 = icmp slt i64 %46, %48
  br i1 %49, label %26, label %25, !llvm.loop !239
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
  %8 = load i64, ptr %7, align 8, !tbaa !101
  %9 = shl i64 %8, 3
  %10 = add i64 %9, 8
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext true)
  %12 = load i64, ptr %7, align 8, !tbaa !101
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %21, label %14

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !96
  %17 = icmp ult i64 %16, 2
  %18 = icmp eq i64 %16, 2
  %19 = icmp eq i64 %16, 3
  %20 = load ptr, ptr %0, align 8, !tbaa !99
  br label %24

21:                                               ; preds = %41, %3
  %22 = tail call i32 @fork() #46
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
  br i1 %46, label %21, label %24, !llvm.loop !240

47:                                               ; preds = %21
  %48 = icmp eq ptr %2, null
  br i1 %48, label %63, label %49

49:                                               ; preds = %47
  %50 = load i8, ptr %1, align 1, !tbaa !19
  %51 = icmp eq i8 %50, 0
  %52 = select i1 %51, ptr @.str.86, ptr %1
  %53 = load ptr, ptr @stdin, align 8, !tbaa !17
  %54 = tail call ptr @freopen(ptr noundef nonnull %52, ptr noundef nonnull @.str.28, ptr noundef %53) #46
  %55 = icmp eq ptr %54, null
  br i1 %55, label %60, label %56

56:                                               ; preds = %49
  %57 = load ptr, ptr @stdout, align 8, !tbaa !17
  %58 = tail call ptr @freopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.33, ptr noundef %57) #46
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %61

60:                                               ; preds = %56, %49
  tail call void @_exit(i32 noundef 127) #61
  unreachable

61:                                               ; preds = %56
  %62 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #46
  br label %63

63:                                               ; preds = %47, %61
  %64 = load ptr, ptr %11, align 8, !tbaa !15
  %65 = tail call i32 @execvp(ptr noundef %64, ptr noundef nonnull %11) #46
  tail call void @_exit(i32 noundef 127) #61
  unreachable

66:                                               ; preds = %21
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %67 = icmp slt i32 %22, 0
  br i1 %67, label %81, label %68

68:                                               ; preds = %66
  %69 = call i32 @waitpid(i32 noundef %22, ptr noundef nonnull %4, i32 noundef 0) #46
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #46
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #46
  %6 = load i64, ptr %1, align 8, !tbaa !241
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !242
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #46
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
declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #38

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.39, i32 noundef %2) #60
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #46
  %17 = load i64, ptr %5, align 8, !tbaa !241
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !242
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #46
  %46 = load i64, ptr %4, align 8, !tbaa !241
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !242
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  br i1 %62, label %63, label %41, !llvm.loop !243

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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #46
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #46
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %6 = load i32, ptr %5, align 4, !tbaa !244
  %7 = add nsw i32 %6, 1900
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %10 = load i32, ptr %9, align 8, !tbaa !246
  %11 = add nsw i32 %10, 1
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %14 = load i32, ptr %13, align 4, !tbaa !247
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i32, ptr %16, align 8, !tbaa !248
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %20 = load i32, ptr %19, align 4, !tbaa !249
  %21 = sext i32 %20 to i64
  %22 = load i32, ptr %2, align 8, !tbaa !250
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !242
  %26 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 24
  store i64 0, ptr %27, align 8, !tbaa !96
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 32
  store ptr %28, ptr %26, align 8, !tbaa !99
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store i64 7, ptr %29, align 8, !tbaa !100
  %30 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !101
  %32 = icmp eq i64 %31, 7
  br i1 %32, label %33, label %37

33:                                               ; preds = %0
  call fastcc void @grow(ptr noundef nonnull %26)
  %34 = load i64, ptr %30, align 8, !tbaa !101
  %35 = load ptr, ptr %26, align 8, !tbaa !99
  %36 = load i64, ptr %29, align 8, !tbaa !100
  br label %37

37:                                               ; preds = %0, %33
  %38 = phi i64 [ %36, %33 ], [ 7, %0 ]
  %39 = phi ptr [ %35, %33 ], [ %28, %0 ]
  %40 = phi i64 [ %34, %33 ], [ %31, %0 ]
  %41 = add i64 %40, 1
  store i64 %41, ptr %30, align 8, !tbaa !101
  %42 = getelementptr inbounds nuw i64, ptr %39, i64 %40
  store i64 %8, ptr %42, align 8, !tbaa !20
  %43 = icmp eq i64 %41, %38
  br i1 %43, label %44, label %48

44:                                               ; preds = %37
  call fastcc void @grow(ptr noundef nonnull %26)
  %45 = load i64, ptr %30, align 8, !tbaa !101
  %46 = load ptr, ptr %26, align 8, !tbaa !99
  %47 = load i64, ptr %29, align 8, !tbaa !100
  br label %48

48:                                               ; preds = %44, %37
  %49 = phi i64 [ %47, %44 ], [ %38, %37 ]
  %50 = phi ptr [ %46, %44 ], [ %39, %37 ]
  %51 = phi i64 [ %45, %44 ], [ %41, %37 ]
  %52 = add i64 %51, 1
  store i64 %52, ptr %30, align 8, !tbaa !101
  %53 = getelementptr inbounds nuw i64, ptr %50, i64 %51
  store i64 %12, ptr %53, align 8, !tbaa !20
  %54 = icmp eq i64 %52, %49
  br i1 %54, label %55, label %59

55:                                               ; preds = %48
  call fastcc void @grow(ptr noundef nonnull %26)
  %56 = load i64, ptr %30, align 8, !tbaa !101
  %57 = load ptr, ptr %26, align 8, !tbaa !99
  %58 = load i64, ptr %29, align 8, !tbaa !100
  br label %59

59:                                               ; preds = %55, %48
  %60 = phi i64 [ %58, %55 ], [ %49, %48 ]
  %61 = phi ptr [ %57, %55 ], [ %50, %48 ]
  %62 = phi i64 [ %56, %55 ], [ %52, %48 ]
  %63 = add i64 %62, 1
  store i64 %63, ptr %30, align 8, !tbaa !101
  %64 = getelementptr inbounds nuw i64, ptr %61, i64 %62
  store i64 %15, ptr %64, align 8, !tbaa !20
  %65 = icmp eq i64 %63, %60
  br i1 %65, label %66, label %70

66:                                               ; preds = %59
  call fastcc void @grow(ptr noundef nonnull %26)
  %67 = load i64, ptr %30, align 8, !tbaa !101
  %68 = load ptr, ptr %26, align 8, !tbaa !99
  %69 = load i64, ptr %29, align 8, !tbaa !100
  br label %70

70:                                               ; preds = %66, %59
  %71 = phi i64 [ %69, %66 ], [ %60, %59 ]
  %72 = phi ptr [ %68, %66 ], [ %61, %59 ]
  %73 = phi i64 [ %67, %66 ], [ %63, %59 ]
  %74 = add i64 %73, 1
  store i64 %74, ptr %30, align 8, !tbaa !101
  %75 = getelementptr inbounds nuw i64, ptr %72, i64 %73
  store i64 %18, ptr %75, align 8, !tbaa !20
  %76 = icmp eq i64 %74, %71
  br i1 %76, label %77, label %81

77:                                               ; preds = %70
  call fastcc void @grow(ptr noundef nonnull %26)
  %78 = load i64, ptr %30, align 8, !tbaa !101
  %79 = load ptr, ptr %26, align 8, !tbaa !99
  %80 = load i64, ptr %29, align 8, !tbaa !100
  br label %81

81:                                               ; preds = %77, %70
  %82 = phi i64 [ %80, %77 ], [ %71, %70 ]
  %83 = phi ptr [ %79, %77 ], [ %72, %70 ]
  %84 = phi i64 [ %78, %77 ], [ %74, %70 ]
  %85 = add i64 %84, 1
  store i64 %85, ptr %30, align 8, !tbaa !101
  %86 = getelementptr inbounds nuw i64, ptr %83, i64 %84
  store i64 %21, ptr %86, align 8, !tbaa !20
  %87 = icmp eq i64 %85, %82
  br i1 %87, label %88, label %92

88:                                               ; preds = %81
  call fastcc void @grow(ptr noundef nonnull %26)
  %89 = load i64, ptr %30, align 8, !tbaa !101
  %90 = load ptr, ptr %26, align 8, !tbaa !99
  %91 = load i64, ptr %29, align 8, !tbaa !100
  br label %92

92:                                               ; preds = %88, %81
  %93 = phi i64 [ %91, %88 ], [ %82, %81 ]
  %94 = phi ptr [ %90, %88 ], [ %83, %81 ]
  %95 = phi i64 [ %89, %88 ], [ %85, %81 ]
  %96 = add i64 %95, 1
  store i64 %96, ptr %30, align 8, !tbaa !101
  %97 = getelementptr inbounds nuw i64, ptr %94, i64 %95
  store i64 %23, ptr %97, align 8, !tbaa !20
  %98 = icmp eq i64 %96, %93
  br i1 %98, label %99, label %102

99:                                               ; preds = %92
  call fastcc void @grow(ptr noundef nonnull %26)
  %100 = load i64, ptr %30, align 8, !tbaa !101
  %101 = load ptr, ptr %26, align 8, !tbaa !99
  br label %102

102:                                              ; preds = %99, %92
  %103 = phi ptr [ %101, %99 ], [ %94, %92 ]
  %104 = phi i64 [ %100, %99 ], [ %96, %92 ]
  %105 = sdiv i64 %25, 1000000
  %106 = add i64 %104, 1
  store i64 %106, ptr %30, align 8, !tbaa !101
  %107 = getelementptr inbounds nuw i64, ptr %103, i64 %104
  store i64 %105, ptr %107, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #46
  ret ptr %26
}

; Function Attrs: nounwind
declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #46
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [4 x i8], align 4
  %5 = alloca %struct.tm, align 8
  %6 = alloca i64, align 8
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.40) #64
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %79, label %9

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %10, label %15 [
    i8 0, label %42
    i8 47, label %76
  ]

11:                                               ; preds = %38
  %12 = add nuw nsw i64 %16, 1
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 47
  br i1 %14, label %76, label %15

15:                                               ; preds = %9, %11
  %16 = phi i64 [ %12, %11 ], [ 0, %9 ]
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.44) #64
  %18 = icmp eq ptr %17, null
  br i1 %18, label %20, label %76

19:                                               ; preds = %38
  br i1 %39, label %42, label %76

20:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  store i32 0, ptr %4, align 4
  %21 = getelementptr inbounds nuw ptr, ptr @rt_zone_offset.FOLDERS, i64 %16
  %22 = load ptr, ptr %21, align 8, !tbaa !15
  %23 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %22) #64
  %24 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
  %25 = add i64 %24, 1
  %26 = add i64 %25, %23
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %22, i64 %23, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %23
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr nonnull readonly align 1 %0, i64 %25, i1 false)
  %29 = tail call noalias ptr @fopen(ptr noundef %27, ptr noundef nonnull @.str.28)
  %30 = icmp eq ptr %29, null
  br i1 %30, label %38, label %31

31:                                               ; preds = %20
  %32 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %29)
  %33 = icmp eq i64 %32, 4
  %34 = load i32, ptr %4, align 4
  %35 = icmp eq i32 %34, 1718180436
  %36 = select i1 %33, i1 %35, i1 false
  %37 = tail call i32 @fclose(ptr noundef nonnull %29)
  br label %38

38:                                               ; preds = %20, %31
  %39 = phi i1 [ %36, %31 ], [ false, %20 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  %40 = icmp samesign ugt i64 %16, 1
  %41 = select i1 %40, i1 true, i1 %39
  br i1 %41, label %19, label %11, !llvm.loop !251

42:                                               ; preds = %9, %19
  %43 = tail call ptr @getenv(ptr noundef nonnull @.str.46) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  store i64 %1, ptr %6, align 8, !tbaa !20
  %44 = icmp eq ptr %43, null
  br i1 %44, label %50, label %45

45:                                               ; preds = %42
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %43) #64
  %47 = add i64 %46, 1
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %43, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i8 0, ptr %49, align 1, !tbaa !19
  br label %50

50:                                               ; preds = %45, %42
  %51 = phi ptr [ %48, %45 ], [ null, %42 ]
  %52 = load i8, ptr %0, align 1, !tbaa !19
  %53 = icmp eq i8 %52, 0
  br i1 %53, label %61, label %54

54:                                               ; preds = %50
  %55 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
  %56 = add i64 %55, 1
  %57 = add i64 %55, 2
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext false)
  store i8 58, ptr %58, align 1
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %59, ptr nonnull readonly align 1 %0, i64 %56, i1 false)
  %60 = tail call i32 @setenv(ptr noundef nonnull @.str.46, ptr noundef nonnull %58, i32 noundef 1) #46
  br label %61

61:                                               ; preds = %54, %50
  tail call void @tzset() #46
  %62 = call ptr @localtime_r(ptr noundef nonnull %6, ptr noundef nonnull %5) #46
  %63 = icmp eq ptr %62, null
  %64 = load i8, ptr %0, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %73, label %66

66:                                               ; preds = %61
  %67 = icmp eq ptr %51, null
  br i1 %67, label %70, label %68

68:                                               ; preds = %66
  %69 = call i32 @setenv(ptr noundef nonnull @.str.46, ptr noundef nonnull %51, i32 noundef 1) #46
  br label %72

70:                                               ; preds = %66
  %71 = call i32 @unsetenv(ptr noundef nonnull @.str.46) #46
  br label %72

72:                                               ; preds = %70, %68
  call void @tzset() #46
  br label %73

73:                                               ; preds = %72, %61
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %75 = load i64, ptr %74, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  br i1 %63, label %76, label %79

76:                                               ; preds = %15, %11, %9, %73, %19
  %77 = call ptr @rt_join(ptr noundef nonnull @.str.48, ptr noundef nonnull %0)
  %78 = call ptr @rt_join(ptr noundef %77, ptr noundef nonnull @.str.49)
  call void @rt_fail(ptr noundef %78, i32 noundef %2) #60
  unreachable

79:                                               ; preds = %73, %3
  %80 = phi i64 [ 0, %3 ], [ %75, %73 ]
  ret i64 %80
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #41

; Function Attrs: nounwind
declare i32 @setenv(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare void @tzset() local_unnamed_addr #38

; Function Attrs: nofree nounwind
declare noundef i32 @unsetenv(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.50, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #46, !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sqrt(double noundef) local_unnamed_addr #42

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.51, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #43 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #46, !tbaa !6
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #42

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #43 {
  %2 = tail call double @exp(double noundef %0) #46, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @exp(double noundef) local_unnamed_addr #42

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #43 {
  %2 = tail call double @sin(double noundef %0) #46, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sin(double noundef) local_unnamed_addr #42

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #43 {
  %2 = tail call double @cos(double noundef %0) #46, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #42

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #43 {
  %2 = tail call double @tan(double noundef %0) #46, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @tan(double noundef) local_unnamed_addr #42

; Function Attrs: nofree nounwind uwtable
define internal double @rt_round_to(double noundef %0, i64 noundef %1) local_unnamed_addr #9 {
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
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #46, !tbaa !6
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.52, i32 noundef %22, double noundef %0)
  %24 = call double @strtod(ptr noundef nonnull captures(none) %3, ptr noundef null) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.87)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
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
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.87)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal ptr @rt_environment(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @getenv(ptr noundef %0) #46
  %3 = icmp eq ptr %2, null
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #64
  %6 = add i64 %5, 1
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %5, i1 false)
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
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #60
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !241
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !242
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @nanosleep(ptr noundef nonnull %3, ptr noundef nonnull %3) #46
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = tail call ptr @__errno_location() #65
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !252

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret void
}

declare i32 @nanosleep(ptr noundef, ptr noundef) local_unnamed_addr #40

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !253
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
  %17 = load i64, ptr %4, align 8, !tbaa !255
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !255
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !255
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !256

26:                                               ; preds = %23, %1
  call fastcc void @sha_end(ptr noundef %2, ptr noundef %3)
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %57, %28 ]
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %31 = load i8, ptr %30, align 2, !tbaa !19
  %32 = lshr i8 %31, 4
  %33 = zext nneg i8 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !19
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !19
  %43 = or disjoint i64 %29, 1
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !19
  %46 = lshr i8 %45, 4
  %47 = zext nneg i8 %46 to i64
  %48 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = shl nuw nsw i64 %43, 1
  %51 = getelementptr inbounds nuw i8, ptr %27, i64 %50
  store i8 %49, ptr %51, align 1, !tbaa !19
  %52 = and i8 %45, 15
  %53 = zext nneg i8 %52 to i64
  %54 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 %55, ptr %56, align 1, !tbaa !19
  %57 = add nuw nsw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !257

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #44 {
  %3 = alloca [72 x i8], align 16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !253
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) %3, i8 0, i64 72, i1 false)
  store i8 -128, ptr %3, align 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %8 = load i64, ptr %7, align 8, !tbaa !255
  %9 = icmp ult i64 %8, 56
  %10 = select i1 %9, i64 56, i64 120
  %11 = sub i64 %10, %8
  %12 = getelementptr i8, ptr %3, i64 %11
  %13 = lshr i64 %6, 56
  %14 = trunc nuw i64 %13 to i8
  store i8 %14, ptr %12, align 1, !tbaa !19
  %15 = lshr i64 %6, 48
  %16 = trunc i64 %15 to i8
  %17 = getelementptr i8, ptr %12, i64 1
  store i8 %16, ptr %17, align 1, !tbaa !19
  %18 = lshr i64 %6, 40
  %19 = trunc i64 %18 to i8
  %20 = getelementptr i8, ptr %12, i64 2
  store i8 %19, ptr %20, align 1, !tbaa !19
  %21 = lshr i64 %6, 32
  %22 = trunc i64 %21 to i8
  %23 = getelementptr i8, ptr %12, i64 3
  store i8 %22, ptr %23, align 1, !tbaa !19
  %24 = lshr i64 %6, 24
  %25 = trunc i64 %24 to i8
  %26 = getelementptr i8, ptr %12, i64 4
  store i8 %25, ptr %26, align 1, !tbaa !19
  %27 = lshr i64 %6, 16
  %28 = trunc i64 %27 to i8
  %29 = getelementptr i8, ptr %12, i64 5
  store i8 %28, ptr %29, align 1, !tbaa !19
  %30 = lshr i64 %6, 8
  %31 = trunc i64 %30 to i8
  %32 = getelementptr i8, ptr %12, i64 6
  store i8 %31, ptr %32, align 1, !tbaa !19
  %33 = trunc i64 %6 to i8
  %34 = getelementptr i8, ptr %12, i64 7
  store i8 %33, ptr %34, align 1, !tbaa !19
  %35 = add i64 %11, 8
  %36 = add i64 %35, %5
  store i64 %36, ptr %4, align 8, !tbaa !253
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
  %48 = load i64, ptr %7, align 8, !tbaa !255
  %49 = add i64 %48, %46
  store i64 %49, ptr %7, align 8, !tbaa !255
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %46
  %51 = sub i64 %44, %46
  %52 = icmp eq i64 %49, 64
  br i1 %52, label %53, label %54

53:                                               ; preds = %41
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %40)
  store i64 0, ptr %7, align 8, !tbaa !255
  br label %54

54:                                               ; preds = %53, %41
  %55 = phi i64 [ 0, %53 ], [ %49, %41 ]
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %38, label %41, !llvm.loop !256

57:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret void

58:                                               ; preds = %58, %38
  %59 = phi i64 [ 0, %38 ], [ %83, %58 ]
  %60 = lshr i64 %59, 2
  %61 = and i64 %60, 1073741823
  %62 = getelementptr inbounds nuw i32, ptr %0, i64 %61
  %63 = load i32, ptr %62, align 4, !tbaa !6
  %64 = trunc i64 %59 to i32
  %65 = shl i32 %64, 3
  %66 = and i32 %65, 16
  %67 = xor i32 %66, 24
  %68 = lshr i32 %63, %67
  %69 = trunc i32 %68 to i8
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 %59
  store i8 %69, ptr %70, align 1, !tbaa !19
  %71 = lshr i64 %59, 2
  %72 = and i64 %71, 1073741823
  %73 = getelementptr inbounds nuw i32, ptr %0, i64 %72
  %74 = load i32, ptr %73, align 4, !tbaa !6
  %75 = trunc i64 %59 to i32
  %76 = shl i32 %75, 3
  %77 = and i32 %76, 16
  %78 = xor i32 %77, 16
  %79 = lshr i32 %74, %78
  %80 = trunc i32 %79 to i8
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 %59
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 1
  store i8 %80, ptr %82, align 1, !tbaa !19
  %83 = add nuw nsw i64 %59, 2
  %84 = icmp eq i64 %83, 32
  br i1 %84, label %57, label %58, !llvm.loop !258
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !253
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !253
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !255
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = tail call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %18, i64 %21, i1 false)
  %23 = load i64, ptr %13, align 8, !tbaa !255
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !255
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !255
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !256

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !253
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !253
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !255
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = tail call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %45, ptr align 1 %41, i64 %44, i1 false)
  %46 = load i64, ptr %36, align 8, !tbaa !255
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !255
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !255
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !256

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %86, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 2, !tbaa !19
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !19
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = or disjoint i64 %58, 1
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 %72
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = lshr i8 %74, 4
  %76 = zext nneg i8 %75 to i64
  %77 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !19
  %79 = shl nuw nsw i64 %72, 1
  %80 = getelementptr inbounds nuw i8, ptr %56, i64 %79
  store i8 %78, ptr %80, align 1, !tbaa !19
  %81 = and i8 %74, 15
  %82 = zext nneg i8 %81 to i64
  %83 = getelementptr inbounds nuw i8, ptr @.str.88, i64 %82
  %84 = load i8, ptr %83, align 1, !tbaa !19
  %85 = getelementptr inbounds nuw i8, ptr %80, i64 1
  store i8 %84, ptr %85, align 1, !tbaa !19
  %86 = add nuw nsw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !257

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %3 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.89, ptr noundef nonnull @.str.28)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.90, i32 noundef %0) #60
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 16
  %4 = alloca [32 x i8], align 16
  %5 = alloca [23 x i8], align 16
  %6 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %7 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.89, ptr noundef nonnull @.str.28)
  %8 = icmp eq ptr %7, null
  br i1 %8, label %13, label %9

9:                                                ; preds = %2
  %10 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 22, ptr noundef nonnull %7)
  %11 = icmp eq i64 %10, 22
  %12 = tail call i32 @fclose(ptr noundef nonnull %7)
  br i1 %11, label %70, label %13

13:                                               ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.90, i32 noundef %1) #60
  unreachable

14:                                               ; preds = %70
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %15, align 2, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  %16 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.55, i32 noundef 600000, ptr noundef nonnull %5)
  %17 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %18

18:                                               ; preds = %55, %14
  %19 = phi ptr [ %17, %14 ], [ %60, %55 ]
  %20 = phi i64 [ 0, %14 ], [ %61, %55 ]
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 %20
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = zext i8 %22 to i32
  %24 = shl nuw nsw i32 %23, 16
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %26 = load i8, ptr %25, align 1, !tbaa !19
  %27 = zext i8 %26 to i32
  %28 = shl nuw nsw i32 %27, 8
  %29 = or disjoint i32 %28, %24
  %30 = icmp samesign ult i64 %20, 30
  br i1 %30, label %31, label %36

31:                                               ; preds = %18
  %32 = getelementptr inbounds nuw i8, ptr %21, i64 2
  %33 = load i8, ptr %32, align 1, !tbaa !19
  %34 = zext i8 %33 to i32
  %35 = or disjoint i32 %29, %34
  br label %36

36:                                               ; preds = %31, %18
  %37 = phi i32 [ %35, %31 ], [ %29, %18 ]
  %38 = lshr i32 %37, 18
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %19, i64 1
  store i8 %41, ptr %19, align 1, !tbaa !19
  %43 = lshr i32 %37, 12
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %19, i64 2
  store i8 %47, ptr %42, align 1, !tbaa !19
  %49 = lshr i32 %37, 6
  %50 = and i32 %49, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %19, i64 3
  store i8 %53, ptr %48, align 1, !tbaa !19
  br i1 %30, label %55, label %62

55:                                               ; preds = %36
  %56 = and i32 %37, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.92, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %19, i64 4
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = add nuw nsw i64 %20, 3
  br label %18

62:                                               ; preds = %36
  store i8 61, ptr %54, align 1, !tbaa !19
  %63 = getelementptr inbounds nuw i8, ptr %19, i64 4
  store i8 0, ptr %63, align 1, !tbaa !19
  %64 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #64
  %65 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %17) #64
  %66 = add i64 %65, 1
  %67 = add i64 %66, %64
  %68 = call fastcc ptr @rt_alloc(i64 noundef %67, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %68, ptr nonnull readonly align 16 %6, i64 %64, i1 false)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 %64
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %69, ptr nonnull readonly align 1 %17, i64 %66, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  ret ptr %68

70:                                               ; preds = %9, %70
  %71 = phi i64 [ %87, %70 ], [ 0, %9 ]
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 %71
  %73 = load i8, ptr %72, align 2, !tbaa !19
  %74 = urem i8 %73, 62
  %75 = zext nneg i8 %74 to i64
  %76 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 %71
  store i8 %77, ptr %78, align 2, !tbaa !19
  %79 = or disjoint i64 %71, 1
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 %79
  %81 = load i8, ptr %80, align 1, !tbaa !19
  %82 = urem i8 %81, 62
  %83 = zext nneg i8 %82 to i64
  %84 = getelementptr inbounds nuw i8, ptr @.str.54, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !19
  %86 = getelementptr inbounds nuw i8, ptr %5, i64 %79
  store i8 %85, ptr %86, align 1, !tbaa !19
  %87 = add nuw nsw i64 %71, 2
  %88 = icmp eq i64 %87, 22
  br i1 %88, label %14, label %70, !llvm.loop !259
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull captures(none) %3) unnamed_addr #45 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 16
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 16
  %11 = alloca [8 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !260
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !253
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !253
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !255
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !255
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = tail call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %30, ptr align 1 %26, i64 %29, i1 false)
  %31 = load i64, ptr %18, align 8, !tbaa !255
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !255
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !255
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !256

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !253
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !253
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.93, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = tail call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %54, ptr align 1 %50, i64 %53, i1 false)
  %55 = load i64, ptr %46, align 8, !tbaa !255
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !255
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !255
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !256

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #46
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !260
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !253
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !253
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !255
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = tail call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %77, ptr align 1 %73, i64 %76, i1 false)
  %78 = load i64, ptr %68, align 8, !tbaa !255
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !255
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !255
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !256

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46
  %88 = getelementptr inbounds nuw i8, ptr %10, i64 32
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %88, i8 0, i64 32, i1 false)
  %89 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i8 -128, ptr %89, align 16, !tbaa !19
  %90 = getelementptr inbounds nuw i8, ptr %10, i64 62
  store i8 3, ptr %90, align 2, !tbaa !19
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
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  ret void

108:                                              ; preds = %92, %171
  %109 = phi i64 [ %172, %171 ], [ 1, %92 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %10, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %5, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  %110 = load i32, ptr %11, align 16, !tbaa !6
  %111 = insertelement <4 x i32> poison, i32 %110, i64 0
  %112 = shufflevector <4 x i32> %111, <4 x i32> poison, <4 x i32> zeroinitializer
  %113 = lshr <4 x i32> %112, <i32 24, i32 16, i32 8, i32 0>
  %114 = trunc <4 x i32> %113 to <4 x i8>
  store <4 x i8> %114, ptr %10, align 16, !tbaa !19
  %115 = load i32, ptr %93, align 4, !tbaa !6
  %116 = insertelement <4 x i32> poison, i32 %115, i64 0
  %117 = shufflevector <4 x i32> %116, <4 x i32> poison, <4 x i32> zeroinitializer
  %118 = lshr <4 x i32> %117, <i32 24, i32 16, i32 8, i32 0>
  %119 = trunc <4 x i32> %118 to <4 x i8>
  store <4 x i8> %119, ptr %94, align 4, !tbaa !19
  %120 = load i32, ptr %95, align 8, !tbaa !6
  %121 = insertelement <4 x i32> poison, i32 %120, i64 0
  %122 = shufflevector <4 x i32> %121, <4 x i32> poison, <4 x i32> zeroinitializer
  %123 = lshr <4 x i32> %122, <i32 24, i32 16, i32 8, i32 0>
  %124 = trunc <4 x i32> %123 to <4 x i8>
  store <4 x i8> %124, ptr %96, align 8, !tbaa !19
  %125 = load i32, ptr %97, align 4, !tbaa !6
  %126 = insertelement <4 x i32> poison, i32 %125, i64 0
  %127 = shufflevector <4 x i32> %126, <4 x i32> poison, <4 x i32> zeroinitializer
  %128 = lshr <4 x i32> %127, <i32 24, i32 16, i32 8, i32 0>
  %129 = trunc <4 x i32> %128 to <4 x i8>
  store <4 x i8> %129, ptr %98, align 4, !tbaa !19
  %130 = load i32, ptr %99, align 16, !tbaa !6
  %131 = insertelement <4 x i32> poison, i32 %130, i64 0
  %132 = shufflevector <4 x i32> %131, <4 x i32> poison, <4 x i32> zeroinitializer
  %133 = lshr <4 x i32> %132, <i32 24, i32 16, i32 8, i32 0>
  %134 = trunc <4 x i32> %133 to <4 x i8>
  store <4 x i8> %134, ptr %100, align 16, !tbaa !19
  %135 = load i32, ptr %101, align 4, !tbaa !6
  %136 = insertelement <4 x i32> poison, i32 %135, i64 0
  %137 = shufflevector <4 x i32> %136, <4 x i32> poison, <4 x i32> zeroinitializer
  %138 = lshr <4 x i32> %137, <i32 24, i32 16, i32 8, i32 0>
  %139 = trunc <4 x i32> %138 to <4 x i8>
  store <4 x i8> %139, ptr %102, align 4, !tbaa !19
  %140 = load i32, ptr %103, align 8, !tbaa !6
  %141 = insertelement <4 x i32> poison, i32 %140, i64 0
  %142 = shufflevector <4 x i32> %141, <4 x i32> poison, <4 x i32> zeroinitializer
  %143 = lshr <4 x i32> %142, <i32 24, i32 16, i32 8, i32 0>
  %144 = trunc <4 x i32> %143 to <4 x i8>
  store <4 x i8> %144, ptr %104, align 8, !tbaa !19
  %145 = load i32, ptr %105, align 4, !tbaa !6
  %146 = insertelement <4 x i32> poison, i32 %145, i64 0
  %147 = shufflevector <4 x i32> %146, <4 x i32> poison, <4 x i32> zeroinitializer
  %148 = lshr <4 x i32> %147, <i32 24, i32 16, i32 8, i32 0>
  %149 = trunc <4 x i32> %148 to <4 x i8>
  store <4 x i8> %149, ptr %106, align 4, !tbaa !19
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %6, i64 32, i1 false)
  call fastcc void @sha_compress(ptr noundef %11, ptr noundef %10)
  br label %150

150:                                              ; preds = %150, %108
  %151 = phi i64 [ 0, %108 ], [ %168, %150 ]
  %152 = phi <4 x i32> [ <i32 0, i32 1, i32 2, i32 3>, %108 ], [ %169, %150 ]
  %153 = lshr exact i64 %151, 2
  %154 = and i64 %153, 1073741823
  %155 = getelementptr inbounds nuw i32, ptr %11, i64 %154
  %156 = load i32, ptr %155, align 4, !tbaa !6
  %157 = insertelement <4 x i32> poison, i32 %156, i64 0
  %158 = shufflevector <4 x i32> %157, <4 x i32> poison, <4 x i32> zeroinitializer
  %159 = shl <4 x i32> %152, splat (i32 3)
  %160 = and <4 x i32> %159, splat (i32 24)
  %161 = xor <4 x i32> %160, splat (i32 24)
  %162 = lshr <4 x i32> %158, %161
  %163 = trunc <4 x i32> %162 to <4 x i8>
  %164 = getelementptr inbounds nuw i8, ptr %8, i64 %151
  store <4 x i8> %163, ptr %164, align 4, !tbaa !19
  %165 = getelementptr inbounds nuw i8, ptr %3, i64 %151
  %166 = load <4 x i8>, ptr %165, align 1, !tbaa !19
  %167 = xor <4 x i8> %166, %163
  store <4 x i8> %167, ptr %165, align 1, !tbaa !19
  %168 = add nuw i64 %151, 4
  %169 = add <4 x i32> %152, splat (i32 4)
  %170 = icmp eq i64 %168, 32
  br i1 %170, label %171, label %150, !llvm.loop !261

171:                                              ; preds = %150
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46
  %172 = add nuw nsw i64 %109, 1
  %173 = icmp eq i64 %172, %2
  br i1 %173, label %107, label %108, !llvm.loop !262
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 16
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.56, i64 noundef 14) #64
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %9 = call i64 @strtoll(ptr noundef nonnull %8, ptr noundef nonnull %3, i32 noundef 10) #46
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
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #64
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %23 = ptrtoint ptr %20 to i64
  %24 = ptrtoint ptr %19 to i64
  %25 = sub i64 %23, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %25, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  store i8 0, ptr %28, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %27, i64 noundef %9, ptr noundef %4)
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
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
  %77 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #64
  %78 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #64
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
  br i1 %97, label %83, label %86, !llvm.loop !263

98:                                               ; preds = %80, %83, %74
  %99 = phi i64 [ 0, %74 ], [ 1, %80 ], [ %85, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #23

; Function Attrs: nounwind
declare i32 @pthread_getattr_np(i64 noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i64 @pthread_self() local_unnamed_addr #22

; Function Attrs: nounwind
declare i32 @pthread_attr_getstack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @pthread_attr_destroy(ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @sigaltstack(ptr noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind uwtable
define internal void @broken_access(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2) #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  %7 = icmp ult ptr %5, %6
  %8 = load ptr, ptr @stack_low, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 -1048576
  %10 = icmp ugt ptr %5, %9
  %11 = select i1 %7, i1 %10, i1 false
  br i1 %11, label %12, label %13

12:                                               ; preds = %3
  tail call fastcc void @stack_full() #60
  unreachable

13:                                               ; preds = %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #46
  ret void
}

; Function Attrs: nounwind
declare i32 @sigemptyset(ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare i32 @sigaction(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !15
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.60, i32 noundef 0) #60
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @stderr, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.61, ptr noundef %7) #62
  %9 = load ptr, ptr @stderr, align 8, !tbaa !17
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.60, ptr noundef %9) #62
  %11 = load ptr, ptr @stderr, align 8, !tbaa !17
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11) #62
  tail call void @_Exit(i32 noundef 1) #63
  unreachable
}

; Function Attrs: nounwind
declare ptr @signal(i32 noundef, ptr noundef) local_unnamed_addr #38

; Function Attrs: nounwind
declare ptr @mmap(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #38

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @next_cell(ptr noundef captures(none) %0, i64 noundef range(i64 0, 65536) %1, i1 noundef zeroext %2) unnamed_addr #0 {
  %4 = alloca i8, align 1
  %5 = zext i1 %2 to i8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load ptr, ptr %6, align 8, !tbaa !264
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %14

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = add nuw nsw i64 %1, 4294967295
  %13 = load ptr, ptr %10, align 8, !tbaa !265
  br label %16

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !tbaa !266
  store ptr %15, ptr %6, align 8, !tbaa !264
  br label %104

16:                                               ; preds = %9, %102
  %17 = phi ptr [ %13, %9 ], [ %103, %102 ]
  %18 = icmp eq ptr %17, null
  br i1 %18, label %76, label %19

19:                                               ; preds = %16
  %20 = load ptr, ptr @marks, align 8, !tbaa !31
  %21 = load ptr, ptr @blocks, align 8, !tbaa !33
  %22 = ptrtoint ptr %17 to i64
  %23 = ptrtoint ptr %21 to i64
  %24 = sub i64 %22, %23
  %25 = getelementptr inbounds i64, ptr %20, i64 %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %27 = load i64, ptr %26, align 8, !tbaa !268
  %28 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %29 = load i64, ptr %28, align 8, !tbaa !269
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
  store i64 %67, ptr %49, align 8, !tbaa !268
  %68 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %69 = load ptr, ptr %68, align 8, !tbaa !42
  %70 = mul i64 %46, %1
  %71 = getelementptr inbounds nuw i8, ptr %69, i64 %70
  %72 = mul i64 %67, %1
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %73, ptr %74, align 8, !tbaa !48
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 %1
  store ptr %75, ptr %0, align 8, !tbaa !45
  br label %104

76:                                               ; preds = %40, %19, %44, %16
  %77 = load ptr, ptr %11, align 8, !tbaa !270
  %78 = icmp eq ptr %77, null
  br i1 %78, label %81, label %79

79:                                               ; preds = %76
  %80 = load ptr, ptr %77, align 8, !tbaa !271
  store ptr %80, ptr %11, align 8, !tbaa !270
  br label %102

81:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %82 = call fastcc ptr @take_units(i64 noundef 1, ptr noundef %4)
  %83 = udiv i64 %12, %1
  %84 = udiv i64 65536, %1
  store ptr null, ptr %82, align 8, !tbaa !33
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 %83, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  store i64 %1, ptr %86, align 8, !tbaa !20
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 24
  store i64 %84, ptr %87, align 8, !tbaa !20
  %88 = getelementptr inbounds nuw i8, ptr %82, i64 32
  store i64 1, ptr %88, align 8, !tbaa !20
  %89 = getelementptr inbounds nuw i8, ptr %82, i64 40
  store i64 0, ptr %89, align 8, !tbaa !20
  %90 = getelementptr inbounds nuw i8, ptr %82, i64 48
  store i8 %5, ptr %90, align 8, !tbaa !40
  %91 = getelementptr inbounds nuw i8, ptr %82, i64 49
  %92 = getelementptr inbounds nuw i8, ptr %82, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %91, i8 0, i64 7, i1 false)
  %93 = load ptr, ptr @marks, align 8, !tbaa !31
  %94 = load ptr, ptr @blocks, align 8, !tbaa !33
  %95 = ptrtoint ptr %82 to i64
  %96 = ptrtoint ptr %94 to i64
  %97 = sub i64 %95, %96
  %98 = getelementptr inbounds i64, ptr %93, i64 %97
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %98, i8 0, i64 512, i1 false)
  %99 = load ptr, ptr @heap, align 8, !tbaa !15
  %100 = shl i64 %97, 10
  %101 = getelementptr inbounds nuw i8, ptr %99, i64 %100
  store ptr %101, ptr %92, align 8, !tbaa !42
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  br label %102

102:                                              ; preds = %81, %79
  %103 = phi ptr [ %82, %81 ], [ %77, %79 ]
  store ptr %103, ptr %10, align 8, !tbaa !265
  br label %16

104:                                              ; preds = %66, %14
  %105 = phi ptr [ %7, %14 ], [ %71, %66 ]
  ret ptr %105
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #46

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #47

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = alloca [8 x %struct.anon.9], align 16
  %3 = load ptr, ptr @marks, align 8, !tbaa !31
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %2, i8 0, i64 128, i1 false)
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
  %36 = load ptr, ptr %35, align 8, !tbaa !33
  %37 = icmp eq ptr %36, null
  br i1 %37, label %91, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 56
  %40 = load ptr, ptr %39, align 8, !tbaa !42
  %41 = icmp ult ptr %29, %40
  br i1 %41, label %91, label %42

42:                                               ; preds = %38
  %43 = ptrtoint ptr %40 to i64
  %44 = sub nuw i64 %30, %43
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %46 = load i64, ptr %45, align 8, !tbaa !272
  %47 = mul i64 %46, %44
  %48 = lshr i64 %47, 32
  %49 = getelementptr inbounds nuw i8, ptr %36, i64 24
  %50 = load i64, ptr %49, align 8, !tbaa !269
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
  %66 = load i8, ptr %65, align 8, !tbaa !273, !range !44, !noundef !76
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
  %75 = tail call ptr @realloc(ptr noundef %26, i64 noundef %74) #67
  store ptr %75, ptr @pending, align 8, !tbaa !24
  %76 = icmp eq ptr %75, null
  br i1 %76, label %79, label %77

77:                                               ; preds = %70
  %78 = load ptr, ptr %39, align 8, !tbaa !42
  br label %80

79:                                               ; preds = %70
  tail call fastcc void @out_of_memory() #60
  unreachable

80:                                               ; preds = %77, %68
  %81 = phi ptr [ %75, %77 ], [ %26, %68 ]
  %82 = phi i64 [ %73, %77 ], [ %25, %68 ]
  %83 = phi ptr [ %78, %77 ], [ %40, %68 ]
  %84 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %85 = load i64, ptr %84, align 8, !tbaa !274
  %86 = mul i64 %85, %48
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 %86
  %88 = getelementptr inbounds nuw %struct.anon.10, ptr %81, i64 %24
  store ptr %87, ptr %88, align 8, !tbaa !275
  %89 = add i64 %24, 1
  store i64 %89, ptr @pending_count, align 8, !tbaa !20
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 8
  store i64 %85, ptr %90, align 8, !tbaa !277
  br label %91

91:                                               ; preds = %22, %33, %38, %42, %52, %63, %80
  %92 = phi ptr [ %26, %22 ], [ %26, %33 ], [ %26, %38 ], [ %26, %42 ], [ %26, %52 ], [ %26, %63 ], [ %81, %80 ]
  %93 = phi i64 [ %25, %22 ], [ %25, %33 ], [ %25, %38 ], [ %25, %42 ], [ %25, %52 ], [ %25, %63 ], [ %82, %80 ]
  %94 = phi i64 [ %24, %22 ], [ %24, %33 ], [ %24, %38 ], [ %24, %42 ], [ %24, %52 ], [ %24, %63 ], [ %89, %80 ]
  %95 = add nuw i64 %23, 1
  %96 = icmp eq i64 %95, %6
  br i1 %96, label %18, label %22, !llvm.loop !278

97:                                               ; preds = %261, %18
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(2400) @runs, i8 0, i64 2400, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(384) @known, i8 0, i64 384, i1 false)
  %98 = load i64, ptr @top, align 8, !tbaa !20
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %234, label %100

100:                                              ; preds = %97
  %101 = load ptr, ptr @table, align 8, !tbaa !35
  br label %102

102:                                              ; preds = %214, %100
  %103 = phi ptr [ %215, %214 ], [ %101, %100 ]
  %104 = phi i64 [ %106, %214 ], [ %98, %100 ]
  %105 = phi i64 [ %216, %214 ], [ 0, %100 ]
  %106 = add i64 %104, -1
  %107 = getelementptr inbounds nuw ptr, ptr %103, i64 %106
  %108 = load ptr, ptr %107, align 8, !tbaa !33
  %109 = load ptr, ptr @blocks, align 8, !tbaa !33
  %110 = getelementptr inbounds nuw %struct.Block, ptr %109, i64 %106
  %111 = icmp eq ptr %108, %110
  br i1 %111, label %112, label %214, !llvm.loop !279

112:                                              ; preds = %102
  %113 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %114 = load i64, ptr %113, align 8, !tbaa !269
  %115 = icmp eq i64 %114, 0
  br i1 %115, label %116, label %120

116:                                              ; preds = %112
  %117 = ptrtoint ptr %108 to i64
  %118 = ptrtoint ptr %109 to i64
  %119 = sub i64 %117, %118
  br label %169

120:                                              ; preds = %112
  %121 = load ptr, ptr @marks, align 8, !tbaa !31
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
  br i1 %148, label %149, label %133, !llvm.loop !280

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
  br i1 %168, label %159, label %156, !llvm.loop !281

169:                                              ; preds = %116, %156
  %170 = phi i64 [ %119, %116 ], [ %124, %156 ]
  %171 = ashr exact i64 %170, 6
  %172 = getelementptr inbounds nuw i8, ptr %108, i64 32
  %173 = load i64, ptr %172, align 8, !tbaa !282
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
  %182 = tail call ptr @mmap(ptr noundef %180, i64 noundef %181, i32 noundef 0, i32 noundef 16434, i32 noundef -1, i64 noundef 0) #46
  %183 = load ptr, ptr @usable, align 8, !tbaa !15
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 %171
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %184, i8 0, i64 range(i64 2, 0) %173, i1 false)
  %185 = load ptr, ptr @table, align 8, !tbaa !35
  br label %186

186:                                              ; preds = %177, %169
  %187 = phi ptr [ %185, %177 ], [ %103, %169 ]
  %188 = load i64, ptr @first_free, align 8, !tbaa !20
  %189 = icmp ult i64 %171, %188
  br i1 %189, label %190, label %214, !llvm.loop !279

190:                                              ; preds = %186
  store i64 %171, ptr @first_free, align 8, !tbaa !20
  br label %214, !llvm.loop !279

191:                                              ; preds = %156
  %192 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %193 = load i64, ptr %192, align 8, !tbaa !274
  %194 = mul i64 %193, %157
  %195 = add i64 %194, %105
  %196 = getelementptr inbounds nuw i8, ptr %108, i64 40
  store i64 0, ptr %196, align 8, !tbaa !268
  %197 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %198 = load i64, ptr %197, align 8, !tbaa !272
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
  %209 = load i8, ptr %208, align 8, !tbaa !273, !range !44, !noundef !76
  %210 = zext nneg i8 %209 to i64
  %211 = getelementptr inbounds nuw %struct.Run, ptr %207, i64 %210
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 24
  %213 = load ptr, ptr %212, align 8, !tbaa !270
  store ptr %213, ptr %108, align 8, !tbaa !271
  store ptr %108, ptr %212, align 8, !tbaa !270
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
  %224 = load ptr, ptr @table, align 8, !tbaa !35
  br label %225

225:                                              ; preds = %231, %223
  %226 = phi i64 [ %219, %223 ], [ %232, %231 ]
  %227 = getelementptr ptr, ptr %224, i64 %226
  %228 = getelementptr i8, ptr %227, i64 -8
  %229 = load ptr, ptr %228, align 8, !tbaa !33
  %230 = icmp eq ptr %229, null
  br i1 %230, label %231, label %234

231:                                              ; preds = %225
  %232 = add i64 %226, -1
  store i64 %232, ptr @top, align 8, !tbaa !20
  %233 = icmp eq i64 %232, 0
  br i1 %233, label %234, label %225, !llvm.loop !283

234:                                              ; preds = %225, %231, %97, %218
  %235 = phi i64 [ 2097152, %97 ], [ %221, %218 ], [ %221, %231 ], [ %221, %225 ]
  store i64 0, ptr @allocated, align 8, !tbaa !20
  store i64 %235, ptr @next_collection, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  ret void

236:                                              ; preds = %18, %261
  %237 = phi i64 [ %262, %261 ], [ %20, %18 ]
  %238 = phi i64 [ %263, %261 ], [ 0, %18 ]
  %239 = phi i64 [ %265, %261 ], [ 0, %18 ]
  %240 = getelementptr inbounds nuw %struct.anon.9, ptr %2, i64 %239
  %241 = load ptr, ptr %240, align 16, !tbaa !275
  %242 = getelementptr inbounds nuw i8, ptr %240, i64 8
  %243 = load i64, ptr %242, align 8, !tbaa !277
  store ptr null, ptr %240, align 16, !tbaa !275
  %244 = icmp eq i64 %237, 0
  br i1 %244, label %253, label %245

245:                                              ; preds = %236
  %246 = load ptr, ptr @pending, align 8, !tbaa !24
  %247 = add i64 %237, -1
  store i64 %247, ptr @pending_count, align 8, !tbaa !20
  %248 = getelementptr inbounds nuw %struct.anon.10, ptr %246, i64 %247
  %249 = load ptr, ptr %248, align 8, !tbaa !275
  store ptr %249, ptr %240, align 16, !tbaa !275
  %250 = getelementptr inbounds nuw i8, ptr %248, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !277
  store i64 %251, ptr %242, align 8, !tbaa !277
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
  br i1 %268, label %236, label %97, !llvm.loop !284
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
  %33 = load ptr, ptr %32, align 8, !tbaa !33
  %34 = icmp eq ptr %33, null
  br i1 %34, label %88, label %35

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 56
  %37 = load ptr, ptr %36, align 8, !tbaa !42
  %38 = ptrtoint ptr %37 to i64
  %39 = icmp ult i64 %27, %38
  br i1 %39, label %88, label %40

40:                                               ; preds = %35
  %41 = sub nuw i64 %27, %38
  %42 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %43 = load i64, ptr %42, align 8, !tbaa !272
  %44 = mul i64 %43, %41
  %45 = lshr i64 %44, 32
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %47 = load i64, ptr %46, align 8, !tbaa !269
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
  %63 = load i8, ptr %62, align 8, !tbaa !273, !range !44, !noundef !76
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
  %72 = tail call ptr @realloc(ptr noundef %26, i64 noundef %71) #67
  store ptr %72, ptr @pending, align 8, !tbaa !24
  %73 = icmp eq ptr %72, null
  br i1 %73, label %76, label %74

74:                                               ; preds = %67
  %75 = load ptr, ptr %36, align 8, !tbaa !42
  br label %77

76:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #60
  unreachable

77:                                               ; preds = %74, %65
  %78 = phi ptr [ %72, %74 ], [ %26, %65 ]
  %79 = phi i64 [ %70, %74 ], [ %25, %65 ]
  %80 = phi ptr [ %75, %74 ], [ %37, %65 ]
  %81 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %82 = load i64, ptr %81, align 8, !tbaa !274
  %83 = mul i64 %82, %45
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 %83
  %85 = getelementptr inbounds nuw %struct.anon.10, ptr %78, i64 %24
  store ptr %84, ptr %85, align 8, !tbaa !275
  %86 = add i64 %24, 1
  store i64 %86, ptr @pending_count, align 8, !tbaa !20
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 8
  store i64 %82, ptr %87, align 8, !tbaa !277
  br label %88

88:                                               ; preds = %21, %30, %35, %40, %49, %60, %77
  %89 = phi ptr [ %26, %21 ], [ %26, %30 ], [ %26, %35 ], [ %26, %40 ], [ %26, %49 ], [ %26, %60 ], [ %78, %77 ]
  %90 = phi i64 [ %25, %21 ], [ %25, %30 ], [ %25, %35 ], [ %25, %40 ], [ %25, %49 ], [ %25, %60 ], [ %79, %77 ]
  %91 = phi i64 [ %24, %21 ], [ %24, %30 ], [ %24, %35 ], [ %24, %40 ], [ %24, %49 ], [ %24, %60 ], [ %86, %77 ]
  %92 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %93 = icmp ugt ptr %92, %1
  br i1 %93, label %94, label %21, !llvm.loop !285

94:                                               ; preds = %88, %2
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @llvm.prefetch.p0(ptr readonly captures(none), i32 immarg, i32 immarg, i32 immarg) #48

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #11

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @take_units(i64 noundef range(i64 0, 281474976710656) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #6 {
  %3 = load i64, ptr @top, align 8, !tbaa !20
  %4 = load i64, ptr @first_free, align 8, !tbaa !20
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %16

6:                                                ; preds = %2
  %7 = load ptr, ptr @table, align 8, !tbaa !35
  br label %8

8:                                                ; preds = %6, %13
  %9 = phi i64 [ %4, %6 ], [ %14, %13 ]
  %10 = getelementptr inbounds nuw ptr, ptr %7, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !33
  %12 = icmp eq ptr %11, null
  br i1 %12, label %16, label %13

13:                                               ; preds = %8
  %14 = add i64 %9, 1
  store i64 %14, ptr @first_free, align 8, !tbaa !20
  %15 = icmp eq i64 %14, %3
  br i1 %15, label %23, label %8, !llvm.loop !286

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
  store i8 1, ptr %1, align 1, !tbaa !40
  %26 = icmp eq i64 %0, 0
  br i1 %26, label %62, label %27

27:                                               ; preds = %23
  %28 = load i64, ptr @ready, align 8, !tbaa !20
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
  %37 = load ptr, ptr %36, align 8, !tbaa !33
  %38 = icmp eq ptr %37, null
  br i1 %38, label %50, label %39

39:                                               ; preds = %35
  %40 = add nuw i64 %33, 1
  %41 = icmp ult i64 %40, %3
  br i1 %41, label %42, label %50

42:                                               ; preds = %39, %47
  %43 = phi i64 [ %48, %47 ], [ %40, %39 ]
  %44 = getelementptr inbounds nuw ptr, ptr %22, i64 %43
  %45 = load ptr, ptr %44, align 8, !tbaa !33
  %46 = icmp eq ptr %45, null
  br i1 %46, label %50, label %47

47:                                               ; preds = %42
  %48 = add nuw i64 %43, 1
  %49 = icmp ult i64 %48, %3
  br i1 %49, label %42, label %23, !llvm.loop !287

50:                                               ; preds = %42, %39, %30, %35
  %51 = phi i64 [ %32, %30 ], [ %32, %35 ], [ -1, %39 ], [ -1, %42 ]
  %52 = phi i64 [ %31, %30 ], [ %31, %35 ], [ %40, %39 ], [ %43, %42 ]
  %53 = add i64 %51, 1
  %54 = icmp ult i64 %53, %0
  %55 = icmp ult i64 %52, %3
  %56 = and i1 %54, %55
  br i1 %56, label %30, label %23, !llvm.loop !288

57:                                               ; preds = %27, %65
  %58 = phi i1 [ true, %27 ], [ %69, %65 ]
  %59 = phi i64 [ 0, %27 ], [ %71, %65 ]
  %60 = add nuw i64 %59, %25
  %61 = icmp ult i64 %60, %28
  br i1 %61, label %65, label %62

62:                                               ; preds = %57, %65, %23
  %63 = load ptr, ptr @blocks, align 8, !tbaa !33
  %64 = getelementptr inbounds nuw %struct.Block, ptr %63, i64 %25
  tail call fastcc void @own(ptr noundef %64, i64 noundef %25, i64 noundef %0)
  ret ptr %64

65:                                               ; preds = %57
  %66 = getelementptr inbounds nuw i8, ptr %29, i64 %60
  %67 = load i8, ptr %66, align 1, !tbaa !19
  %68 = icmp eq i8 %67, 0
  %69 = and i1 %68, %58
  %70 = zext i1 %69 to i8
  store i8 %70, ptr %1, align 1, !tbaa !40
  %71 = add nuw nsw i64 %59, 1
  %72 = icmp eq i64 %71, %0
  br i1 %72, label %62, label %57, !llvm.loop !289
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
  tail call fastcc void @out_of_memory() #60
  unreachable

11:                                               ; preds = %44, %7
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %96, label %13

13:                                               ; preds = %11
  %14 = load ptr, ptr @usable, align 8, !tbaa !15
  br label %48

15:                                               ; preds = %7, %44
  %16 = phi i64 [ %46, %44 ], [ %8, %7 ]
  %17 = load ptr, ptr @table, align 8, !tbaa !35
  %18 = getelementptr inbounds nuw ptr, ptr %17, i64 %16
  %19 = tail call i32 @mprotect(ptr noundef %18, i64 noundef 65536, i32 noundef 3) #46
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %22, label %21

21:                                               ; preds = %15
  tail call fastcc void @out_of_memory() #60
  unreachable

22:                                               ; preds = %15
  %23 = load ptr, ptr @usable, align 8, !tbaa !15
  %24 = load i64, ptr @ready, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %24
  %26 = tail call i32 @mprotect(ptr noundef %25, i64 noundef 8192, i32 noundef 3) #46
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %29, label %28

28:                                               ; preds = %22
  tail call fastcc void @out_of_memory() #60
  unreachable

29:                                               ; preds = %22
  %30 = load ptr, ptr @blocks, align 8, !tbaa !33
  %31 = load i64, ptr @ready, align 8, !tbaa !20
  %32 = getelementptr inbounds nuw %struct.Block, ptr %30, i64 %31
  %33 = tail call i32 @mprotect(ptr noundef %32, i64 noundef 524288, i32 noundef 3) #46
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %36, label %35

35:                                               ; preds = %29
  tail call fastcc void @out_of_memory() #60
  unreachable

36:                                               ; preds = %29
  %37 = load ptr, ptr @marks, align 8, !tbaa !31
  %38 = load i64, ptr @ready, align 8, !tbaa !20
  %39 = shl i64 %38, 9
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 %39
  %41 = tail call i32 @mprotect(ptr noundef %40, i64 noundef 4194304, i32 noundef 3) #46
  %42 = icmp eq i32 %41, 0
  br i1 %42, label %44, label %43

43:                                               ; preds = %36
  tail call fastcc void @out_of_memory() #60
  unreachable

44:                                               ; preds = %36
  %45 = load i64, ptr @ready, align 8, !tbaa !20
  %46 = add i64 %45, 8192
  store i64 %46, ptr @ready, align 8, !tbaa !20
  %47 = icmp ugt i64 %4, %46
  br i1 %47, label %15, label %11, !llvm.loop !290

48:                                               ; preds = %13, %92
  %49 = phi ptr [ %93, %92 ], [ %14, %13 ]
  %50 = phi i64 [ %94, %92 ], [ 0, %13 ]
  %51 = getelementptr i8, ptr %49, i64 %1
  br label %70

52:                                               ; preds = %92
  %53 = load ptr, ptr @table, align 8, !tbaa !35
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
  store <2 x ptr> %59, ptr %62, align 8, !tbaa !33
  store <2 x ptr> %59, ptr %63, align 8, !tbaa !33
  %64 = add nuw i64 %61, 4
  %65 = icmp eq i64 %64, %57
  br i1 %65, label %66, label %60, !llvm.loop !291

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
  br i1 %77, label %70, label %78, !llvm.loop !292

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
  %88 = tail call i32 @mprotect(ptr noundef %85, i64 noundef %87, i32 noundef 3) #46
  %89 = icmp eq i32 %88, 0
  %90 = load ptr, ptr @usable, align 8, !tbaa !15
  br i1 %89, label %92, label %91

91:                                               ; preds = %81
  tail call fastcc void @out_of_memory() #60
  unreachable

92:                                               ; preds = %81, %78
  %93 = phi ptr [ %90, %81 ], [ %49, %78 ]
  %94 = add i64 %79, 1
  %95 = icmp ult i64 %94, %2
  br i1 %95, label %48, label %52, !llvm.loop !293

96:                                               ; preds = %99, %66, %11
  %97 = load i64, ptr @top, align 8, !tbaa !20
  %98 = icmp ugt i64 %4, %97
  br i1 %98, label %104, label %105

99:                                               ; preds = %68, %99
  %100 = phi i64 [ %102, %99 ], [ %69, %68 ]
  %101 = getelementptr ptr, ptr %54, i64 %100
  store ptr %0, ptr %101, align 8, !tbaa !33
  %102 = add nuw i64 %100, 1
  %103 = icmp eq i64 %102, %2
  br i1 %103, label %96, label %99, !llvm.loop !294

104:                                              ; preds = %96
  store i64 %4, ptr @top, align 8, !tbaa !20
  br label %105

105:                                              ; preds = %104, %96
  ret void
}

; Function Attrs: nounwind
declare i32 @mprotect(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #49

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #50

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #50

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i32 @compare_rest(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #51 {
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
  %179 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %177, ptr noundef nonnull dereferenceable(1) %178) #64
  br label %180

180:                                              ; preds = %2, %11, %22, %33, %44, %55, %66, %77, %88, %99, %110, %121, %132, %143, %154, %165, %176
  %181 = phi i32 [ %179, %176 ], [ %7, %2 ], [ %18, %11 ], [ %29, %22 ], [ %40, %33 ], [ %51, %44 ], [ %62, %55 ], [ %73, %66 ], [ %84, %77 ], [ %95, %88 ], [ %106, %99 ], [ %117, %110 ], [ %128, %121 ], [ %139, %132 ], [ %150, %143 ], [ %161, %154 ], [ %172, %165 ]
  ret i32 %181
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @count_letters(ptr dead_on_unwind noalias nonnull writable sret(%struct.Known) align 8 captures(none) %0, ptr noundef %1) unnamed_addr #52 {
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
  br i1 %14, label %15, label %5, !llvm.loop !295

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
  %4 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.66, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #60
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @give_back(ptr noundef %0) unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %55, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr @table, align 8, !tbaa !35
  %5 = load ptr, ptr @heap, align 8, !tbaa !15
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = lshr i64 %8, 16
  %10 = getelementptr inbounds nuw ptr, ptr %4, i64 %9
  %11 = load ptr, ptr %10, align 8, !tbaa !33
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !272
  %14 = icmp eq i64 %13, 0
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %16 = load i64, ptr %15, align 8, !tbaa !274
  br i1 %14, label %17, label %41

17:                                               ; preds = %3
  %18 = load i64, ptr @allocated, align 8, !tbaa !20
  %19 = tail call i64 @llvm.usub.sat.i64(i64 %18, i64 %16)
  store i64 %19, ptr @allocated, align 8, !tbaa !20
  %20 = load ptr, ptr @blocks, align 8, !tbaa !33
  %21 = ptrtoint ptr %11 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = ashr exact i64 %23, 6
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %26 = load i64, ptr %25, align 8, !tbaa !282
  %27 = getelementptr inbounds nuw ptr, ptr %4, i64 %24
  %28 = shl i64 %26, 3
  tail call void @llvm.memset.p0.i64(ptr align 8 %27, i8 0, i64 %28, i1 false)
  %29 = icmp ugt i64 %26, 1
  br i1 %29, label %30, label %37

30:                                               ; preds = %17
  %31 = shl i64 %23, 10
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 %31
  %33 = shl i64 %26, 16
  %34 = tail call ptr @mmap(ptr noundef %32, i64 noundef %33, i32 noundef 0, i32 noundef 16434, i32 noundef -1, i64 noundef 0) #46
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
  %48 = load i8, ptr %47, align 8, !tbaa !273, !range !44, !noundef !76
  %49 = zext nneg i8 %48 to i64
  %50 = getelementptr inbounds nuw %struct.Run, ptr %46, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load ptr, ptr %51, align 8, !tbaa !264
  store ptr %52, ptr %0, align 8, !tbaa !266
  store ptr %0, ptr %51, align 8, !tbaa !264
  %53 = load i64, ptr @allocated, align 8, !tbaa !20
  %54 = tail call i64 @llvm.usub.sat.i64(i64 %53, i64 %16)
  store i64 %54, ptr @allocated, align 8, !tbaa !20
  br label %55

55:                                               ; preds = %40, %37, %41, %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @enlarge(ptr noundef nonnull %0, i64 noundef %1, i64 noundef %2, i1 noundef zeroext %3) unnamed_addr #0 {
  %5 = icmp ugt i64 %2, 8256
  br i1 %5, label %6, label %88

6:                                                ; preds = %4
  %7 = load ptr, ptr @table, align 8, !tbaa !35
  %8 = load ptr, ptr @heap, align 8, !tbaa !15
  %9 = ptrtoint ptr %0 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = sub i64 %9, %10
  %12 = lshr i64 %11, 16
  %13 = getelementptr inbounds nuw ptr, ptr %7, i64 %12
  %14 = load ptr, ptr %13, align 8, !tbaa !33
  %15 = add i64 %2, 1
  %16 = add i64 %2, 67584
  %17 = lshr i64 %16, 16
  %18 = load ptr, ptr @blocks, align 8, !tbaa !33
  %19 = ptrtoint ptr %14 to i64
  %20 = ptrtoint ptr %18 to i64
  %21 = sub i64 %19, %20
  %22 = ashr exact i64 %21, 6
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !272
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %26, label %88

26:                                               ; preds = %6
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !282
  %29 = add i64 %28, %22
  %30 = sub i64 %17, %28
  %31 = icmp eq i64 %17, %28
  br i1 %31, label %53, label %32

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
  %40 = load ptr, ptr %39, align 8, !tbaa !33
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %88

42:                                               ; preds = %38, %34
  %43 = add nuw i64 %35, 1
  %44 = icmp eq i64 %43, %30
  br i1 %44, label %45, label %34, !llvm.loop !296

45:                                               ; preds = %42
  %46 = load i64, ptr @ready, align 8, !tbaa !20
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
  %55 = load ptr, ptr @heap, align 8, !tbaa !15
  %56 = load i64, ptr %27, align 8, !tbaa !282
  %57 = add i64 %56, %22
  %58 = shl i64 %57, 16
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 %58
  %60 = xor i1 %3, true
  %61 = select i1 %60, i1 true, i1 %54
  br i1 %61, label %71, label %69

62:                                               ; preds = %48
  %63 = getelementptr inbounds nuw i8, ptr %47, i64 %51
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 0
  %66 = and i1 %49, %65
  %67 = add nuw i64 %50, 1
  %68 = icmp eq i64 %67, %30
  br i1 %68, label %53, label %48, !llvm.loop !297

69:                                               ; preds = %53
  %70 = shl i64 %30, 16
  tail call void @llvm.memset.p0.i64(ptr align 1 %59, i8 0, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %69, %53
  br i1 %3, label %72, label %82

72:                                               ; preds = %71
  %73 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %74 = load ptr, ptr %73, align 8, !tbaa !42
  %75 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !274
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 %76
  %78 = ptrtoint ptr %59 to i64
  %79 = ptrtoint ptr %74 to i64
  %80 = add i64 %76, %79
  %81 = sub i64 %78, %80
  tail call void @llvm.memset.p0.i64(ptr align 1 %77, i8 0, i64 %81, i1 false)
  br label %82

82:                                               ; preds = %71, %72
  %83 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %84 = load i64, ptr %83, align 8, !tbaa !274
  %85 = sub i64 %15, %84
  %86 = load i64, ptr @allocated, align 8, !tbaa !20
  %87 = add i64 %85, %86
  store i64 %87, ptr @allocated, align 8, !tbaa !20
  store i64 %17, ptr %27, align 8, !tbaa !282
  store i64 %15, ptr %83, align 8, !tbaa !274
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
define internal fastcc ptr @case_line(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) unnamed_addr #27 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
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
  store i8 %12, ptr %14, align 1, !tbaa !19
  %15 = udiv i64 %9, 10
  %16 = icmp ult i64 %9, 10
  br i1 %16, label %17, label %7, !llvm.loop !49

17:                                               ; preds = %7
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %19 = icmp slt i64 %2, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %17
  store i8 45, ptr %18, align 1, !tbaa !19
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
  %37 = load <16 x i8>, ptr %35, align 1, !tbaa !19
  %38 = load <16 x i8>, ptr %36, align 1, !tbaa !19
  %39 = shufflevector <16 x i8> %37, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %40 = shufflevector <16 x i8> %38, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %41 = getelementptr inbounds nuw i8, ptr %30, i64 %32
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  store <16 x i8> %39, ptr %41, align 1, !tbaa !19
  store <16 x i8> %40, ptr %42, align 1, !tbaa !19
  %43 = add nuw i64 %32, 32
  %44 = icmp eq i64 %43, %27
  br i1 %44, label %45, label %31, !llvm.loop !298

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
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = add i64 %51, 1
  %57 = getelementptr inbounds nuw i8, ptr %18, i64 %51
  store i8 %55, ptr %57, align 1, !tbaa !19
  %58 = icmp eq i64 %53, 0
  br i1 %58, label %59, label %50, !llvm.loop !299

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %22, %21 ], [ %28, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  store i8 35, ptr %5, align 16, !tbaa !19
  %61 = add i64 %60, 2
  %62 = getelementptr i8, ptr %5, i64 %60
  %63 = getelementptr i8, ptr %62, i64 1
  store i8 9, ptr %63, align 1, !tbaa !19
  %64 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %65 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %64, ptr noundef nonnull dereferenceable(1) @.str.77) #64
  %66 = icmp eq ptr %65, null
  br i1 %66, label %81, label %67

67:                                               ; preds = %59, %78
  %68 = phi ptr [ %79, %78 ], [ %65, %59 ]
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 2
  %70 = tail call i32 @strncmp(ptr noundef nonnull %69, ptr noundef %0, i64 noundef %1) #64
  %71 = icmp eq i32 %70, 0
  br i1 %71, label %72, label %78

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 %1
  %74 = call i32 @strncmp(ptr noundef nonnull %73, ptr noundef nonnull %5, i64 noundef %61) #64
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %76, label %78

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %73, i64 %61
  br label %81

78:                                               ; preds = %67, %72
  %79 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %69, ptr noundef nonnull dereferenceable(1) @.str.77) #64
  %80 = icmp eq ptr %79, null
  br i1 %80, label %81, label %67, !llvm.loop !300

81:                                               ; preds = %78, %59, %76
  %82 = phi ptr [ %77, %76 ], [ null, %59 ], [ null, %78 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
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
  %11 = load ptr, ptr %10, align 8, !tbaa !301
  %12 = icmp eq ptr %11, %0
  br i1 %12, label %13, label %22

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %15 = load ptr, ptr %14, align 8, !tbaa !303
  %16 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %17 = icmp eq ptr %15, %16
  br i1 %17, label %18, label %22

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %20 = load i64, ptr %19, align 8, !tbaa !304
  %21 = icmp eq i64 %20, %1
  br i1 %21, label %173, label %22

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
  br i1 %36, label %23, label %38, !llvm.loop !305

38:                                               ; preds = %23
  %39 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %40 = icmp eq ptr %39, null
  br i1 %40, label %57, label %41

41:                                               ; preds = %38
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %39, ptr noundef nonnull dereferenceable(1) @.str.77) #64
  %43 = icmp eq ptr %42, null
  br i1 %43, label %57, label %44

44:                                               ; preds = %41, %54
  %45 = phi ptr [ %55, %54 ], [ %42, %41 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 2
  %47 = tail call i32 @strncmp(ptr noundef nonnull %46, ptr noundef %0, i64 noundef %24) #64
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %54

49:                                               ; preds = %44
  %50 = getelementptr i8, ptr %45, i64 %24
  %51 = getelementptr i8, ptr %50, i64 2
  %52 = load i8, ptr %51, align 1, !tbaa !19
  %53 = icmp eq i8 %52, 9
  br i1 %53, label %60, label %54

54:                                               ; preds = %49, %44
  %55 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) @.str.77) #64
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %44

57:                                               ; preds = %54, %41, %38
  %58 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !306
  tail call void @free(ptr noundef %59) #46
  br label %68

60:                                               ; preds = %49
  %61 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !306
  tail call void @free(ptr noundef %62) #46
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
  store ptr null, ptr %69, align 8, !tbaa !212
  %72 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %70, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 %1, ptr %73, align 8, !tbaa !20
  br label %173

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
  %83 = tail call i64 @strcspn(ptr noundef %82, ptr noundef nonnull @.str.78) #64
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
  %93 = tail call i64 @strcspn(ptr noundef nonnull %90, ptr noundef nonnull @.str.6) #64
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
  %123 = load <2 x i8>, ptr %121, align 1, !tbaa !19, !alias.scope !307
  %124 = load <2 x i8>, ptr %122, align 1, !tbaa !19, !alias.scope !307
  %125 = icmp eq <2 x i8> %123, splat (i8 9)
  %126 = icmp eq <2 x i8> %124, splat (i8 9)
  %127 = zext <2 x i1> %125 to <2 x i64>
  %128 = zext <2 x i1> %126 to <2 x i64>
  %129 = add <2 x i64> %119, %127
  %130 = add <2 x i64> %120, %128
  %131 = add nuw i64 %118, 4
  %132 = icmp eq i64 %131, %115
  br i1 %132, label %133, label %117, !llvm.loop !310

133:                                              ; preds = %117
  %134 = add <2 x i64> %130, %129
  %135 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %134)
  store i64 %135, ptr %92, align 8, !tbaa !311, !alias.scope !312, !noalias !307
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
  store i64 %143, ptr %92, align 8, !tbaa !311
  %144 = shl i64 %143, 3
  %145 = add i64 %144, 8
  %146 = tail call noalias ptr @malloc(i64 noundef %145) #66
  store ptr %146, ptr %61, align 8, !tbaa !306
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
  %155 = load i8, ptr %154, align 1, !tbaa !19
  %156 = icmp eq i8 %155, 9
  %157 = zext i1 %156 to i64
  %158 = add nuw nsw i64 %153, %157
  store i64 %158, ptr %92, align 8, !tbaa !311
  %159 = getelementptr inbounds nuw i8, ptr %154, i64 1
  %160 = icmp ult ptr %159, %94
  br i1 %160, label %152, label %140, !llvm.loop !314

161:                                              ; preds = %140
  tail call fastcc void @out_of_memory() #60
  unreachable

162:                                              ; preds = %150, %162
  %163 = phi i64 [ %171, %162 ], [ 0, %150 ]
  %164 = phi ptr [ %170, %162 ], [ %90, %150 ]
  %165 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %164, i32 noundef 9) #64
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 1
  %167 = getelementptr inbounds nuw ptr, ptr %146, i64 %163
  store ptr %166, ptr %167, align 8, !tbaa !15
  %168 = tail call i64 @strcspn(ptr noundef nonnull %166, ptr noundef nonnull @.str.78) #64
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 %168
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 1
  %171 = add nuw nsw i64 %163, 1
  %172 = icmp eq i64 %171, %151
  br i1 %172, label %173, label %162, !llvm.loop !315

173:                                              ; preds = %162, %148, %68, %18
  ret ptr %10
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #33 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @write(i32 noundef %1, ptr noundef nonnull @.str.10, i64 noundef 1) #46
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #63
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @pause() #46
  br label %5
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #39

declare i32 @pause() local_unnamed_addr #40

; Function Attrs: nofree nounwind
declare i32 @fork() local_unnamed_addr #8

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #40

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #53

; Function Attrs: nounwind
declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #38

; Function Attrs: nofree nounwind
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #8

declare i32 @waitpid(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #40

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #44 {
  %3 = alloca [64 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  br label %4

4:                                                ; preds = %2, %4
  %5 = phi i64 [ 0, %2 ], [ %26, %4 ]
  %6 = shl nuw nsw i64 %5, 2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 %6
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = zext i8 %8 to i32
  %10 = shl nuw i32 %9, 24
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = zext i8 %12 to i32
  %14 = shl nuw nsw i32 %13, 16
  %15 = or disjoint i32 %14, %10
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 2
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = zext i8 %17 to i32
  %19 = shl nuw nsw i32 %18, 8
  %20 = or disjoint i32 %15, %19
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 3
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = zext i8 %22 to i32
  %24 = or disjoint i32 %20, %23
  %25 = getelementptr inbounds nuw i32, ptr %3, i64 %5
  store i32 %24, ptr %25, align 4, !tbaa !6
  %26 = add nuw nsw i64 %5, 1
  %27 = icmp eq i64 %26, 16
  br i1 %27, label %44, label %4, !llvm.loop !316

28:                                               ; preds = %44
  %29 = load i32, ptr %0, align 4, !tbaa !6
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %31 = load i32, ptr %30, align 4, !tbaa !6
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i32, ptr %32, align 4, !tbaa !6
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %35 = load i32, ptr %34, align 4, !tbaa !6
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %37 = load i32, ptr %36, align 4, !tbaa !6
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %41 = load i32, ptr %40, align 4, !tbaa !6
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %43 = load i32, ptr %42, align 4, !tbaa !6
  br label %79

44:                                               ; preds = %4, %44
  %45 = phi i64 [ %68, %44 ], [ 16, %4 ]
  %46 = getelementptr i32, ptr %3, i64 %45
  %47 = getelementptr i8, ptr %46, i64 -60
  %48 = load i32, ptr %47, align 4, !tbaa !6
  %49 = tail call i32 @llvm.fshl.i32(i32 %48, i32 %48, i32 25)
  %50 = tail call i32 @llvm.fshl.i32(i32 %48, i32 %48, i32 14)
  %51 = xor i32 %49, %50
  %52 = lshr i32 %48, 3
  %53 = xor i32 %51, %52
  %54 = getelementptr i8, ptr %46, i64 -8
  %55 = load i32, ptr %54, align 4, !tbaa !6
  %56 = tail call i32 @llvm.fshl.i32(i32 %55, i32 %55, i32 15)
  %57 = tail call i32 @llvm.fshl.i32(i32 %55, i32 %55, i32 13)
  %58 = xor i32 %56, %57
  %59 = lshr i32 %55, 10
  %60 = xor i32 %58, %59
  %61 = getelementptr i8, ptr %46, i64 -64
  %62 = load i32, ptr %61, align 4, !tbaa !6
  %63 = add i32 %53, %62
  %64 = getelementptr i8, ptr %46, i64 -28
  %65 = load i32, ptr %64, align 4, !tbaa !6
  %66 = add i32 %63, %65
  %67 = add i32 %66, %60
  store i32 %67, ptr %46, align 4, !tbaa !6
  %68 = add nuw nsw i64 %45, 1
  %69 = icmp eq i64 %68, 64
  br i1 %69, label %28, label %44, !llvm.loop !317

70:                                               ; preds = %79
  %71 = add i32 %117, %29
  store i32 %71, ptr %0, align 4, !tbaa !6
  %72 = add i32 %88, %31
  store i32 %72, ptr %30, align 4, !tbaa !6
  %73 = add i32 %87, %33
  store i32 %73, ptr %32, align 4, !tbaa !6
  %74 = add i32 %86, %35
  store i32 %74, ptr %34, align 4, !tbaa !6
  %75 = add i32 %116, %37
  store i32 %75, ptr %36, align 4, !tbaa !6
  %76 = add i32 %84, %39
  store i32 %76, ptr %38, align 4, !tbaa !6
  %77 = add i32 %83, %41
  store i32 %77, ptr %40, align 4, !tbaa !6
  %78 = add i32 %82, %43
  store i32 %78, ptr %42, align 4, !tbaa !6
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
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
  %101 = load i32, ptr %100, align 4, !tbaa !6
  %102 = add i32 %99, %101
  %103 = getelementptr inbounds nuw i32, ptr %3, i64 %80
  %104 = load i32, ptr %103, align 4, !tbaa !6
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
  br i1 %119, label %70, label %79, !llvm.loop !318
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #44 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !253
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
  %19 = load i64, ptr %9, align 8, !tbaa !255
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !255
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !255
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !256

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 0, ptr %42, align 8
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 104
  store i64 64, ptr %43, align 8, !tbaa !253
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %34, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %35, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %40, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %41, ptr %47, align 8
  store i64 64, ptr %42, align 8, !tbaa !255
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %44)
  store i64 0, ptr %42, align 8, !tbaa !255
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %49 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %50 = load <16 x i8>, ptr %48, align 16, !tbaa !19
  %51 = xor <16 x i8> %49, splat (i8 92)
  %52 = xor <16 x i8> %50, splat (i8 92)
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %55 = load <16 x i8>, ptr %53, align 16, !tbaa !19
  %56 = load <16 x i8>, ptr %54, align 16, !tbaa !19
  %57 = xor <16 x i8> %55, splat (i8 92)
  %58 = xor <16 x i8> %56, splat (i8 92)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store i64 0, ptr %59, align 8
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 104
  store i64 64, ptr %60, align 8, !tbaa !253
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %51, ptr %61, align 8
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %52, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %57, ptr %63, align 8
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %58, ptr %64, align 8
  store i64 64, ptr %59, align 8, !tbaa !255
  tail call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %61)
  store i64 0, ptr %59, align 8, !tbaa !255
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #54

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #55

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #54

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #56

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #57

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #54

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #58

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v16i8(<16 x i8>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v4i8(<4 x i8>) #55

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.ctpop.v2i64(<2 x i64>) #54

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind returns_twice "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { inlinehint nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { inlinehint nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { cold noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { cold nofree nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { nofree "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { nofree nounwind memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { nounwind }
attributes #47 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #48 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) }
attributes #49 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #50 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #51 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #52 = { nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #53 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #54 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #55 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #56 = { nofree nounwind }
attributes #57 = { nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #58 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #59 = { nounwind returns_twice }
attributes #60 = { cold noreturn }
attributes #61 = { noreturn nounwind }
attributes #62 = { cold }
attributes #63 = { cold noreturn nounwind }
attributes #64 = { nounwind willreturn memory(read) }
attributes #65 = { nounwind willreturn memory(none) }
attributes #66 = { nounwind allocsize(0) }
attributes #67 = { nounwind allocsize(1) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}
!llvm.errno.tbaa = !{!6}

!0 = !{i32 7, !"Dwarf Version", i32 4}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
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
!27 = !{!26, !7, i64 8}
!28 = !{!26, !21, i64 16}
!29 = distinct !{!29, !30}
!30 = !{!"llvm.loop.mustprogress"}
!31 = !{!32, !32, i64 0}
!32 = !{!"p1 long", !12, i64 0}
!33 = !{!34, !34, i64 0}
!34 = !{!"p1 _ZTS5Block", !12, i64 0}
!35 = !{!36, !36, i64 0}
!36 = !{!"p2 _ZTS5Block", !23, i64 0}
!37 = !{!38, !38, i64 0}
!38 = !{!"short", !8, i64 0}
!39 = distinct !{!39, !30}
!40 = !{!41, !41, i64 0}
!41 = !{!"_Bool", !8, i64 0}
!42 = !{!43, !16, i64 56}
!43 = !{!"Block", !34, i64 0, !21, i64 8, !21, i64 16, !21, i64 24, !21, i64 32, !21, i64 40, !41, i64 48, !16, i64 56}
!44 = !{i8 0, i8 2}
!45 = !{!46, !16, i64 0}
!46 = !{!"Run", !16, i64 0, !16, i64 8, !34, i64 16, !34, i64 24, !47, i64 32}
!47 = !{!"p1 _ZTS4Cell", !12, i64 0}
!48 = !{!46, !16, i64 8}
!49 = distinct !{!49, !30}
!50 = distinct !{!50, !30, !51, !52}
!51 = !{!"llvm.loop.isvectorized", i32 1}
!52 = !{!"llvm.loop.unroll.runtime.disable"}
!53 = distinct !{!53, !30, !52, !51}
!54 = distinct !{!54, !30, !51, !52}
!55 = distinct !{!55, !30, !52, !51}
!56 = distinct !{!56, !30}
!57 = distinct !{!57, !30}
!58 = distinct !{!58, !30}
!59 = distinct !{!59, !30, !51, !52}
!60 = distinct !{!60, !30, !52, !51}
!61 = distinct !{!61, !30}
!62 = distinct !{!62, !63}
!63 = !{!"llvm.loop.unroll.disable"}
!64 = distinct !{!64, !30}
!65 = !{!66, !16, i64 0}
!66 = !{!"Known", !16, i64 0, !21, i64 8, !41, i64 16}
!67 = !{!68}
!68 = distinct !{!68, !69, !"about: argument 0"}
!69 = distinct !{!69, !"about"}
!70 = !{i64 0, i64 8, !15, i64 8, i64 8, !20, i64 16, i64 1, !40}
!71 = !{!66, !21, i64 8}
!72 = !{!73}
!73 = distinct !{!73, !74, !"about: argument 0"}
!74 = distinct !{!74, !"about"}
!75 = !{!66, !41, i64 16}
!76 = !{}
!77 = distinct !{!77, !30}
!78 = distinct !{!78, !30}
!79 = !{!80}
!80 = distinct !{!80, !81, !"about: argument 0"}
!81 = distinct !{!81, !"about"}
!82 = distinct !{!82, !30}
!83 = distinct !{!83, !30}
!84 = distinct !{!84, !30}
!85 = !{!86}
!86 = distinct !{!86, !87, !"about: argument 0"}
!87 = distinct !{!87, !"about"}
!88 = distinct !{!88, !30, !51, !52}
!89 = distinct !{!89, !30, !52, !51}
!90 = distinct !{!90, !30}
!91 = distinct !{!91, !30}
!92 = distinct !{!92, !30}
!93 = distinct !{!93, !30}
!94 = distinct !{!94, !30}
!95 = distinct !{!95, !30}
!96 = !{!97, !98, i64 24}
!97 = !{!"List", !12, i64 0, !98, i64 8, !98, i64 16, !98, i64 24}
!98 = !{!"long long", !8, i64 0}
!99 = !{!97, !12, i64 0}
!100 = !{!97, !98, i64 16}
!101 = !{!97, !98, i64 8}
!102 = !{!"branch_weights", i32 1, i32 4000, i32 1}
!103 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!104 = !{!"branch_weights", i32 4000000, i32 4001}
!105 = distinct !{!105, !30}
!106 = distinct !{!106, !30}
!107 = distinct !{!107, !30}
!108 = distinct !{!108, !30}
!109 = distinct !{!109, !30}
!110 = distinct !{!110, !30}
!111 = distinct !{!111, !30}
!112 = distinct !{!112, !63}
!113 = distinct !{!113, !30}
!114 = distinct !{!114, !30}
!115 = distinct !{!115, !30}
!116 = distinct !{!116, !30}
!117 = distinct !{!117, !30}
!118 = distinct !{!118, !30}
!119 = distinct !{!119, !30}
!120 = distinct !{!120, !30}
!121 = distinct !{!121, !30}
!122 = distinct !{!122, !30}
!123 = !{!124, !21, i64 0}
!124 = !{!"Sorted", !21, i64 0, !21, i64 8}
!125 = !{i64 0, i64 8, !20, i64 8, i64 8, !20}
!126 = distinct !{!126, !30}
!127 = distinct !{!127, !30}
!128 = distinct !{!128, !30}
!129 = distinct !{!129, !30}
!130 = distinct !{!130, !30}
!131 = distinct !{!131, !30}
!132 = distinct !{!132, !30}
!133 = !{!124, !21, i64 8}
!134 = distinct !{!134, !30}
!135 = distinct !{!135, !30}
!136 = distinct !{!136, !30}
!137 = distinct !{!137, !30}
!138 = distinct !{!138, !30}
!139 = distinct !{!139, !30}
!140 = distinct !{!140, !30}
!141 = distinct !{!141, !30}
!142 = distinct !{!142, !30}
!143 = distinct !{!143, !30}
!144 = distinct !{!144, !30, !51, !52}
!145 = !{!"branch_weights", i32 4, i32 28}
!146 = distinct !{!146, !30, !51, !52}
!147 = distinct !{!147, !30, !52, !51}
!148 = !{!149}
!149 = distinct !{!149, !150, !"about: argument 0"}
!150 = distinct !{!150, !"about"}
!151 = distinct !{!151, !30}
!152 = distinct !{!152, !30}
!153 = distinct !{!153, !30}
!154 = distinct !{!154, !30}
!155 = distinct !{!155, !30}
!156 = distinct !{!156, !30}
!157 = distinct !{!157, !30}
!158 = !{!159}
!159 = distinct !{!159, !160, !"about: argument 0"}
!160 = distinct !{!160, !"about"}
!161 = distinct !{!161, !30}
!162 = distinct !{!162, !30}
!163 = distinct !{!163, !30}
!164 = !{!165, !41, i64 28}
!165 = !{!"Map", !166, i64 0, !167, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !41, i64 28, !41, i64 29}
!166 = !{!"p1 _ZTS5Entry", !12, i64 0}
!167 = !{!"p1 int", !12, i64 0}
!168 = !{!165, !41, i64 29}
!169 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!170 = distinct !{!170, !30}
!171 = !{!165, !166, i64 0}
!172 = !{!165, !7, i64 20}
!173 = !{!165, !7, i64 24}
!174 = !{!165, !7, i64 16}
!175 = distinct !{!175, !30}
!176 = !{!165, !167, i64 8}
!177 = distinct !{!177, !30}
!178 = distinct !{!178, !30}
!179 = distinct !{!179, !30}
!180 = !{!181, !21, i64 0}
!181 = !{!"Entry", !21, i64 0, !21, i64 8}
!182 = distinct !{!182, !30}
!183 = distinct !{!183, !30}
!184 = !{!181, !21, i64 8}
!185 = distinct !{!185, !30}
!186 = distinct !{!186, !30}
!187 = distinct !{!187, !30}
!188 = distinct !{!188, !30}
!189 = distinct !{!189, !30}
!190 = distinct !{!190, !30}
!191 = distinct !{!191, !30}
!192 = distinct !{!192, !30}
!193 = distinct !{!193, !30}
!194 = distinct !{!194, !30}
!195 = distinct !{!195, !30}
!196 = distinct !{!196, !30}
!197 = distinct !{!197, !30}
!198 = distinct !{!198, !30, !51, !52}
!199 = distinct !{!199, !30, !52, !51}
!200 = distinct !{!200, !30}
!201 = distinct !{!201, !30}
!202 = distinct !{!202, !30, !203}
!203 = !{!"llvm.loop.peeled.count", i32 1}
!204 = distinct !{!204, !30}
!205 = distinct !{!205, !30}
!206 = distinct !{!206, !30, !51, !52}
!207 = distinct !{!207, !30, !52, !51}
!208 = !{!209, !7, i64 20}
!209 = !{!"Pair", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20}
!210 = !{!209, !21, i64 0}
!211 = !{!209, !7, i64 16}
!212 = !{!213, !213, i64 0}
!213 = !{!"p2 omnipotent char", !23, i64 0}
!214 = distinct !{!214, !30}
!215 = distinct !{!215, !30}
!216 = distinct !{!216, !30}
!217 = distinct !{!217, !30}
!218 = distinct !{!218, !30}
!219 = distinct !{!219, !30, !51, !52}
!220 = distinct !{!220, !30, !52, !51}
!221 = distinct !{!221, !30}
!222 = !{!223, !7, i64 24}
!223 = !{!"stat", !21, i64 0, !21, i64 8, !21, i64 16, !7, i64 24, !7, i64 28, !7, i64 32, !7, i64 36, !21, i64 40, !21, i64 48, !21, i64 56, !21, i64 64, !224, i64 72, !224, i64 88, !224, i64 104, !8, i64 120}
!224 = !{!"timespec", !21, i64 0, !21, i64 8}
!225 = distinct !{!225, !30}
!226 = distinct !{!226, !30}
!227 = distinct !{!227, !30}
!228 = distinct !{!228, !30}
!229 = distinct !{!229, !30}
!230 = distinct !{!230, !30}
!231 = distinct !{!231, !30}
!232 = distinct !{!232, !30}
!233 = distinct !{!233, !30}
!234 = !{!235, !12, i64 0}
!235 = !{!"Launch", !12, i64 0, !7, i64 8, !213, i64 16, !7, i64 24}
!236 = !{!235, !7, i64 8}
!237 = !{!235, !213, i64 16}
!238 = !{!235, !7, i64 24}
!239 = distinct !{!239, !30}
!240 = distinct !{!240, !30}
!241 = !{!224, !21, i64 0}
!242 = !{!224, !21, i64 8}
!243 = distinct !{!243, !30}
!244 = !{!245, !7, i64 20}
!245 = !{!"tm", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !7, i64 32, !21, i64 40, !16, i64 48}
!246 = !{!245, !7, i64 16}
!247 = !{!245, !7, i64 12}
!248 = !{!245, !7, i64 8}
!249 = !{!245, !7, i64 4}
!250 = !{!245, !7, i64 0}
!251 = distinct !{!251, !30}
!252 = distinct !{!252, !30}
!253 = !{!254, !21, i64 104}
!254 = !{!"Sha", !8, i64 0, !8, i64 32, !21, i64 96, !21, i64 104}
!255 = !{!254, !21, i64 96}
!256 = distinct !{!256, !30}
!257 = distinct !{!257, !30}
!258 = distinct !{!258, !30}
!259 = distinct !{!259, !30}
!260 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !20, i64 104, i64 8, !20}
!261 = distinct !{!261, !30, !51, !52}
!262 = distinct !{!262, !30}
!263 = distinct !{!263, !30}
!264 = !{!46, !47, i64 32}
!265 = !{!46, !34, i64 16}
!266 = !{!267, !47, i64 0}
!267 = !{!"Cell", !47, i64 0}
!268 = !{!43, !21, i64 40}
!269 = !{!43, !21, i64 24}
!270 = !{!46, !34, i64 24}
!271 = !{!43, !34, i64 0}
!272 = !{!43, !21, i64 8}
!273 = !{!43, !41, i64 48}
!274 = !{!43, !21, i64 16}
!275 = !{!276, !16, i64 0}
!276 = !{!"", !16, i64 0, !21, i64 8}
!277 = !{!276, !21, i64 8}
!278 = distinct !{!278, !30}
!279 = distinct !{!279, !30}
!280 = distinct !{!280, !30, !51, !52}
!281 = distinct !{!281, !30, !52, !51}
!282 = !{!43, !21, i64 32}
!283 = distinct !{!283, !30}
!284 = distinct !{!284, !30}
!285 = distinct !{!285, !30}
!286 = distinct !{!286, !30}
!287 = distinct !{!287, !30}
!288 = distinct !{!288, !30}
!289 = distinct !{!289, !30}
!290 = distinct !{!290, !30}
!291 = distinct !{!291, !30, !51, !52}
!292 = distinct !{!292, !30}
!293 = distinct !{!293, !30}
!294 = distinct !{!294, !30, !52, !51}
!295 = distinct !{!295, !30}
!296 = distinct !{!296, !30}
!297 = distinct !{!297, !30}
!298 = distinct !{!298, !30, !51, !52}
!299 = distinct !{!299, !30, !52, !51}
!300 = distinct !{!300, !30}
!301 = !{!302, !16, i64 0}
!302 = !{!"Fields", !16, i64 0, !16, i64 8, !213, i64 16, !21, i64 24, !21, i64 32}
!303 = !{!302, !16, i64 8}
!304 = !{!302, !21, i64 32}
!305 = distinct !{!305, !30}
!306 = !{!302, !213, i64 16}
!307 = !{!308}
!308 = distinct !{!308, !309}
!309 = distinct !{!309, !"LVerDomain"}
!310 = distinct !{!310, !30, !51, !52}
!311 = !{!302, !21, i64 24}
!312 = !{!313}
!313 = distinct !{!313, !309}
!314 = distinct !{!314, !30, !51}
!315 = distinct !{!315, !30}
!316 = distinct !{!316, !30}
!317 = distinct !{!317, !30}
!318 = distinct !{!318, !30}

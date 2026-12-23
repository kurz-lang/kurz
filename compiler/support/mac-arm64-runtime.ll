; translated from runtime.c 156440276
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx13.0.0-unknown"

%struct.sigaction = type { %union.__sigaction_u, i32, i32 }
%union.__sigaction_u = type { ptr }
%struct.Try = type { ptr, [48 x i32] }
%struct.__darwin_sigaltstack = type { ptr, i64, i32 }
%struct.Entry = type { i64, i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct.stat = type { i32, i16, i16, i64, i32, i32, i32, %struct.timespec, %struct.timespec, %struct.timespec, %struct.timespec, i64, i64, i32, i32, i32, i32, [2 x i64] }
%struct.timespec = type { i64, i64 }
%struct._opaque_pthread_attr_t = type { i64, [56 x i8] }
%struct.Launch = type { ptr, i32, ptr, i32 }
%struct.tm = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i64, ptr }
%struct.Sha = type { [8 x i32], [64 x i8], i64, i64 }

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
@.str.8 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 8
@.str.9 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.10 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.11 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@.str.12 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.13 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.14 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.15 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@rt_characters.single = internal global [128 x [2 x i8]] zeroinitializer, align 1
@.str.16 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.17 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.18 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.19 = private unnamed_addr constant [7 x i8] c"{text:\00", align 1
@.str.20 = private unnamed_addr constant [17 x i8] c"there is no key \00", align 1
@.str.21 = private unnamed_addr constant [70 x i8] c" in this map; .get(key, other) gives another value when it is missing\00", align 1
@model_shapes = internal unnamed_addr global ptr null, align 8
@.str.22 = private unnamed_addr constant [28 x i8] c"the program ended with exit\00", align 1
@.str.23 = private unnamed_addr constant [43 x i8] c"the input ended before an answer was given\00", align 1
@.str.24 = private unnamed_addr constant [28 x i8] c"Please enter a whole number\00", align 1
@.str.25 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.26 = private unnamed_addr constant [13 x i8] c"cannot read \00", align 1
@.str.27 = private unnamed_addr constant [4 x i8] c"\EF\BB\BF\00", align 1
@.str.28 = private unnamed_addr constant [20 x i8] c" is not a text file\00", align 1
@.str.29 = private unnamed_addr constant [51 x i8] c" has a row with more values than there are columns\00", align 1
@.str.30 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.31 = private unnamed_addr constant [14 x i8] c"cannot write \00", align 1
@.str.32 = private unnamed_addr constant [39 x i8] c"a byte is a number from 0 to 255, not \00", align 1
@.str.33 = private unnamed_addr constant [14 x i8] c" at position \00", align 1
@argument_count = internal unnamed_addr global i32 0, align 4
@argument_values = internal unnamed_addr global ptr null, align 8
@stack_base = internal unnamed_addr global ptr null, align 8
@test_pipe = internal global [2 x i32] zeroinitializer, align 4
@.str.34 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.35 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.36 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@.str.37 = private unnamed_addr constant [21 x i8] c"/usr/share/zoneinfo/\00", align 1
@.str.38 = private unnamed_addr constant [25 x i8] c"/usr/share/lib/zoneinfo/\00", align 1
@.str.39 = private unnamed_addr constant [15 x i8] c"/etc/zoneinfo/\00", align 1
@.str.40 = private unnamed_addr constant [3 x i8] c"..\00", align 1
@.str.42 = private unnamed_addr constant [3 x i8] c"TZ\00", align 1
@.str.44 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.45 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.46 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.47 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.48 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.49 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.50 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.51 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.52 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@.str.53 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.54 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.55 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [20 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 144, i16 192, i16 272, i16 384, i16 528, i16 768, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 2
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 1
@__const.watch_stack.action = private unnamed_addr constant %struct.sigaction { %union.__sigaction_u zeroinitializer, i32 0, i32 65 }, align 8
@stack_low = internal unnamed_addr global ptr null, align 8
@.str.56 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.57 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@.str.58 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 16777216, align 8
@free_cells = internal unnamed_addr global [20 x [2 x ptr]] zeroinitializer, align 8
@pending_count = internal unnamed_addr global i64 0, align 8
@pending = internal unnamed_addr global ptr null, align 8
@pending_size = internal unnamed_addr global i64 0, align 8
@lowest = internal unnamed_addr global i64 -1, align 8
@highest = internal unnamed_addr global i64 0, align 8
@table_size = internal unnamed_addr global i64 0, align 8
@table = internal unnamed_addr global ptr null, align 8
@blocks = internal unnamed_addr global ptr null, align 8
@spare_blocks = internal unnamed_addr global ptr null, align 8
@table_used = internal unnamed_addr global i64 0, align 8
@.str.59 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.60 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.61 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.62 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@.str.63 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.64 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.65 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.66 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.67 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.68 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.69 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.70 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.71 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.72 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 8
@.str.73 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.74 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.75 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.76 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@.str.77 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.78 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.79 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.80 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.81 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@__stdinp = external local_unnamed_addr global ptr, align 8
@.str.82 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 4
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 4
@.str.83 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.84 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.85 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.86 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.87 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.88 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #49
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #37
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #50
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #50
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
  tail call void @_longjmp(ptr noundef nonnull %9, i32 noundef 1) #51
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr @test_name, align 8, !tbaa !15
  %12 = icmp eq ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %10
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #50
  unreachable

14:                                               ; preds = %10
  %15 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %18 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.4, ptr noundef %17) #37
  %19 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %20 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %19) #37
  %21 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %22 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %21) #37
  %23 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %24 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %23) #37
  %25 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %26 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %25) #37
  call void @_Exit(i32 noundef 1) #52
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #50
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #37
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %8, ptr noundef nonnull align 1 %1, i64 noundef %5, i1 noundef false) #37
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_missing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.3)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #50
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #37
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
  %5 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.78, ptr noundef %4) #37
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %7) #37
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @memcmp(ptr nonnull dereferenceable(4) %3, ptr nonnull dereferenceable(4) @.str.79, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.64, ptr @.str.18
  %14 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %15 = call i32 @"\01_fputs"(ptr noundef nonnull %13, ptr noundef %14) #37
  %16 = call i32 @memcmp(ptr nonnull dereferenceable(4) %3, ptr nonnull dereferenceable(4) @.str.79, i64 4)
  %17 = icmp eq i32 %16, 0
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %21 = call i32 @"\01_fputs"(ptr noundef nonnull %19, ptr noundef %20) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  br label %22

22:                                               ; preds = %10, %2
  %23 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %24 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %23) #37
  %25 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %26 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %25) #37
  %27 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %28 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %27) #37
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
  %10 = phi ptr [ %11, %17 ], [ @.str.9, %5 ]
  %11 = phi ptr [ %21, %17 ], [ %3, %5 ]
  %12 = phi i32 [ %15, %17 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #37
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.53)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #37
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %24, label %8

24:                                               ; preds = %8, %17, %5
  %25 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %15, %17 ]
  %26 = phi ptr [ @.str.9, %5 ], [ %10, %8 ], [ %11, %17 ]
  %27 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %19, %17 ]
  %28 = icmp eq i32 %25, 0
  br i1 %28, label %32, label %29

29:                                               ; preds = %24
  %30 = sub nsw i32 %1, %25
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.54, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.55, i32 noundef %1)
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
  tail call fastcc void @out_of_memory() #50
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
  %3 = tail call ptr @pthread_self() #37
  %4 = tail call ptr @pthread_get_stackaddr_np(ptr noundef %3) #37
  store ptr %4, ptr @stack_base, align 8, !tbaa !15
  %5 = tail call ptr @pthread_self() #37
  %6 = tail call i64 @pthread_get_stacksize_np(ptr noundef %5) #37
  %7 = sub i64 0, %6
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #37
  %9 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #53
  store ptr %9, ptr %1, align 8, !tbaa !26
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i64 65536, ptr %10, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store <2 x i32> zeroinitializer, ptr %11, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) @__const.watch_stack.action, i64 16, i1 false)
  store ptr %8, ptr @stack_low, align 8, !tbaa !15
  %12 = icmp eq ptr %9, null
  br i1 %12, label %20, label %13

13:                                               ; preds = %0
  %14 = call i32 @"\01_sigaltstack"(ptr noundef nonnull %1, ptr noundef null) #37
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %20

16:                                               ; preds = %13
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 0, ptr %17, align 8, !tbaa !29
  %18 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #37
  %19 = call i32 @sigaction(i32 noundef 10, ptr noundef nonnull %2, ptr noundef null) #37
  br label %20

20:                                               ; preds = %0, %13, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #37
  br label %22

21:                                               ; preds = %22
  ret void

22:                                               ; preds = %20, %22
  %23 = phi i64 [ 0, %20 ], [ %31, %22 ]
  %24 = phi i64 [ 0, %20 ], [ %34, %22 ]
  %25 = shl nuw nsw i64 %24, 3
  %26 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %23
  %27 = load i16, ptr %26, align 2, !tbaa !31
  %28 = zext i16 %27 to i64
  %29 = icmp samesign ugt i64 %25, %28
  %30 = zext i1 %29 to i64
  %31 = add i64 %23, %30
  %32 = trunc i64 %31 to i8
  %33 = getelementptr inbounds nuw i8, ptr @class_of, i64 %24
  store i8 %32, ptr %33, align 1, !tbaa !19
  %34 = add nuw nsw i64 %24, 1
  %35 = icmp eq i64 %34, 1033
  br i1 %35, label %21, label %22, !llvm.loop !33
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #50
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #12

; Function Attrs: nounwind uwtable
define internal i64 @rt_floordiv(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  switch i64 %1, label %11 [
    i64 0, label %4
    i64 -1, label %5
  ]

4:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #50
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #50
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #5 {
  %1 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %4 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.58, ptr noundef %3) #37
  tail call void @_Exit(i32 noundef 1) #52
  unreachable
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = shl i64 %0, 3
  %4 = icmp ne i64 %1, 0
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext %4)
  ret ptr %5
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @rt_alloc(i64 noundef %0, i1 noundef zeroext %1) unnamed_addr #0 {
  %3 = add i64 %0, 1
  %4 = load i64, ptr @allocated, align 8, !tbaa !22
  %5 = load i64, ptr @next_collection, align 8, !tbaa !22
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %8

8:                                                ; preds = %7, %2
  %9 = icmp ugt i64 %3, 8256
  br i1 %9, label %10, label %75

10:                                               ; preds = %8
  %11 = add i64 %0, 65632
  %12 = lshr i64 %11, 16
  %13 = and i64 %11, -65536
  %14 = tail call align 65536 ptr @aligned_alloc(i64 noundef 65536, i64 noundef range(i64 0, -65535) %13) #54
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #50
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %20, align 8
  store i64 %3, ptr %19, align 16, !tbaa !22
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %21, align 8, !tbaa !22
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i64 %12, ptr %22, align 32, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i8 %18, ptr %23, align 8, !tbaa !35
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 41
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %24, i8 0, i64 7, i1 false)
  store ptr %27, ptr %25, align 16, !tbaa !37
  store i8 0, ptr %27, align 64, !tbaa !19
  %28 = ptrtoint ptr %27 to i64
  %29 = or disjoint i64 %28, 16
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr %26, align 8, !tbaa !40
  %31 = load ptr, ptr @blocks, align 8, !tbaa !41
  store ptr %31, ptr %14, align 65536, !tbaa !42
  store ptr %14, ptr @blocks, align 8, !tbaa !41
  %32 = load i64, ptr @table_used, align 8, !tbaa !22
  %33 = add i64 %32, %12
  %34 = shl i64 %33, 1
  %35 = load i64, ptr @table_size, align 8, !tbaa !22
  %36 = icmp ugt i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %33)
  %38 = load ptr, ptr %26, align 8, !tbaa !40
  br label %216

39:                                               ; preds = %17
  %40 = ptrtoint ptr %14 to i64
  %41 = lshr exact i64 %40, 16
  %42 = icmp eq i64 %12, 0
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = add i64 %35, -1
  %45 = load ptr, ptr @table, align 8, !tbaa !43
  br label %49

46:                                               ; preds = %62, %39
  %47 = load i64, ptr @lowest, align 8, !tbaa !22
  %48 = icmp ugt i64 %47, %40
  br i1 %48, label %68, label %69

49:                                               ; preds = %62, %43
  %50 = phi i64 [ 0, %43 ], [ %66, %62 ]
  %51 = add nuw nsw i64 %50, %41
  %52 = mul i64 %51, -7046029254386353131
  %53 = lshr i64 %52, 20
  br label %54

54:                                               ; preds = %54, %49
  %55 = phi i64 [ %53, %49 ], [ %61, %54 ]
  %56 = and i64 %55, %44
  %57 = shl i64 %56, 4
  %58 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %59 = load ptr, ptr %58, align 8, !tbaa !41
  %60 = icmp eq ptr %59, null
  %61 = add i64 %56, 1
  br i1 %60, label %62, label %54, !llvm.loop !45

62:                                               ; preds = %54
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %64 = inttoptr i64 %51 to ptr
  store ptr %64, ptr %63, align 8, !tbaa !41
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  store ptr %14, ptr %65, align 8, !tbaa !41
  %66 = add nuw nsw i64 %50, 1
  %67 = icmp eq i64 %66, %12
  br i1 %67, label %46, label %49, !llvm.loop !46

68:                                               ; preds = %46
  store i64 %40, ptr @lowest, align 8, !tbaa !22
  br label %69

69:                                               ; preds = %68, %46
  %70 = add i64 %13, %40
  %71 = load i64, ptr @highest, align 8, !tbaa !22
  %72 = icmp ugt i64 %70, %71
  br i1 %72, label %73, label %74

73:                                               ; preds = %69
  store i64 %70, ptr @highest, align 8, !tbaa !22
  br label %74

74:                                               ; preds = %73, %69
  store i64 %33, ptr @table_used, align 8, !tbaa !22
  br label %216

75:                                               ; preds = %8
  %76 = add nsw i64 %0, 8
  %77 = lshr i64 %76, 3
  %78 = getelementptr inbounds nuw i8, ptr @class_of, i64 %77
  %79 = load i8, ptr %78, align 1, !tbaa !19
  %80 = zext i8 %79 to i64
  %81 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %80
  %82 = zext i1 %1 to i64
  %83 = getelementptr inbounds nuw ptr, ptr %81, i64 %82
  %84 = load ptr, ptr %83, align 8, !tbaa !47
  %85 = icmp eq ptr %84, null
  br i1 %85, label %90, label %86

86:                                               ; preds = %75
  %87 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %88 = load i16, ptr %87, align 2, !tbaa !31
  %89 = zext i16 %88 to i64
  br label %212

90:                                               ; preds = %75
  %91 = zext i1 %1 to i8
  %92 = load ptr, ptr @spare_blocks, align 8, !tbaa !41
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = load ptr, ptr %92, align 8, !tbaa !42
  br label %116

96:                                               ; preds = %90
  %97 = tail call align 65536 dereferenceable_or_null(1048576) ptr @aligned_alloc(i64 noundef 65536, i64 noundef 1048576) #54
  %98 = icmp eq ptr %97, null
  br i1 %98, label %115, label %99

99:                                               ; preds = %96
  store ptr null, ptr %97, align 65536, !tbaa !42
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 65536
  store ptr %97, ptr %100, align 65536, !tbaa !42
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 131072
  store ptr %100, ptr %101, align 65536, !tbaa !42
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 196608
  store ptr %101, ptr %102, align 65536, !tbaa !42
  %103 = getelementptr inbounds nuw i8, ptr %97, i64 262144
  store ptr %102, ptr %103, align 65536, !tbaa !42
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 327680
  store ptr %103, ptr %104, align 65536, !tbaa !42
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 393216
  store ptr %104, ptr %105, align 65536, !tbaa !42
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 458752
  store ptr %105, ptr %106, align 65536, !tbaa !42
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 524288
  store ptr %106, ptr %107, align 65536, !tbaa !42
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 589824
  store ptr %107, ptr %108, align 65536, !tbaa !42
  %109 = getelementptr inbounds nuw i8, ptr %97, i64 655360
  store ptr %108, ptr %109, align 65536, !tbaa !42
  %110 = getelementptr inbounds nuw i8, ptr %97, i64 720896
  store ptr %109, ptr %110, align 65536, !tbaa !42
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 786432
  store ptr %110, ptr %111, align 65536, !tbaa !42
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 851968
  store ptr %111, ptr %112, align 65536, !tbaa !42
  %113 = getelementptr inbounds nuw i8, ptr %97, i64 917504
  store ptr %112, ptr %113, align 65536, !tbaa !42
  %114 = getelementptr inbounds nuw i8, ptr %97, i64 983040
  store ptr %113, ptr %114, align 65536, !tbaa !42
  br label %116

115:                                              ; preds = %96
  tail call fastcc void @out_of_memory() #50
  unreachable

116:                                              ; preds = %99, %94
  %117 = phi ptr [ %113, %99 ], [ %95, %94 ]
  %118 = phi ptr [ %114, %99 ], [ %92, %94 ]
  store ptr %117, ptr @spare_blocks, align 8, !tbaa !41
  %119 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %120 = load i16, ptr %119, align 2, !tbaa !31
  %121 = zext i16 %120 to i64
  %122 = zext i16 %120 to i32
  %123 = add nuw nsw i32 %122, 1
  %124 = udiv i32 65456, %123
  %125 = zext nneg i32 %124 to i64
  %126 = add nuw nsw i64 %121, 4294967295
  %127 = udiv i64 %126, %121
  store ptr null, ptr %118, align 8, !tbaa !41
  %128 = getelementptr inbounds nuw i8, ptr %118, i64 8
  store i64 %127, ptr %128, align 8, !tbaa !20
  %129 = getelementptr inbounds nuw i8, ptr %118, i64 16
  store i64 %121, ptr %129, align 8, !tbaa !22
  %130 = getelementptr inbounds nuw i8, ptr %118, i64 24
  store i64 %125, ptr %130, align 8, !tbaa !22
  %131 = getelementptr inbounds nuw i8, ptr %118, i64 32
  store i64 1, ptr %131, align 8, !tbaa !22
  %132 = getelementptr inbounds nuw i8, ptr %118, i64 40
  store i8 %91, ptr %132, align 8, !tbaa !35
  %133 = getelementptr inbounds nuw i8, ptr %118, i64 41
  %134 = getelementptr inbounds nuw i8, ptr %118, i64 48
  %135 = getelementptr inbounds nuw i8, ptr %118, i64 56
  %136 = getelementptr inbounds nuw i8, ptr %118, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %133, i8 0, i64 7, i1 false)
  store ptr %136, ptr %134, align 8, !tbaa !37
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 %136, i8 noundef 0, i64 noundef %125, i1 noundef false) #37
  %137 = ptrtoint ptr %136 to i64
  %138 = add i64 %137, 15
  %139 = add i64 %138, %125
  %140 = and i64 %139, -16
  %141 = inttoptr i64 %140 to ptr
  store ptr %141, ptr %135, align 8, !tbaa !40
  %142 = load ptr, ptr @blocks, align 8, !tbaa !41
  store ptr %142, ptr %118, align 8, !tbaa !42
  store ptr %118, ptr @blocks, align 8, !tbaa !41
  %143 = load i64, ptr @table_used, align 8, !tbaa !22
  %144 = add i64 %143, 1
  %145 = shl i64 %144, 1
  %146 = load i64, ptr @table_size, align 8, !tbaa !22
  %147 = icmp ugt i64 %145, %146
  br i1 %147, label %148, label %151

148:                                              ; preds = %116
  tail call fastcc void @table_rebuild(i64 noundef %144)
  %149 = load ptr, ptr %135, align 8, !tbaa !40
  %150 = load ptr, ptr %83, align 8, !tbaa !47
  br label %179

151:                                              ; preds = %116
  %152 = ptrtoint ptr %118 to i64
  %153 = lshr i64 %152, 16
  %154 = add i64 %146, -1
  %155 = load ptr, ptr @table, align 8, !tbaa !43
  %156 = mul i64 %153, -7046029254386353131
  %157 = lshr i64 %156, 20
  br label %158

158:                                              ; preds = %158, %151
  %159 = phi i64 [ %157, %151 ], [ %165, %158 ]
  %160 = and i64 %159, %154
  %161 = shl i64 %160, 4
  %162 = getelementptr inbounds nuw i8, ptr %155, i64 %161
  %163 = load ptr, ptr %162, align 8, !tbaa !41
  %164 = icmp eq ptr %163, null
  %165 = add i64 %160, 1
  br i1 %164, label %166, label %158, !llvm.loop !45

166:                                              ; preds = %158
  %167 = getelementptr inbounds nuw i8, ptr %155, i64 %161
  %168 = inttoptr i64 %153 to ptr
  store ptr %168, ptr %167, align 8, !tbaa !41
  %169 = getelementptr inbounds nuw i8, ptr %167, i64 8
  store ptr %118, ptr %169, align 8, !tbaa !41
  %170 = load i64, ptr @lowest, align 8, !tbaa !22
  %171 = icmp ugt i64 %170, %152
  br i1 %171, label %172, label %173

172:                                              ; preds = %166
  store i64 %152, ptr @lowest, align 8, !tbaa !22
  br label %173

173:                                              ; preds = %172, %166
  %174 = add i64 %152, 65536
  %175 = load i64, ptr @highest, align 8, !tbaa !22
  %176 = icmp ugt i64 %174, %175
  br i1 %176, label %177, label %178

177:                                              ; preds = %173
  store i64 %174, ptr @highest, align 8, !tbaa !22
  br label %178

178:                                              ; preds = %177, %173
  store i64 %144, ptr @table_used, align 8, !tbaa !22
  br label %179

179:                                              ; preds = %148, %178
  %180 = phi ptr [ null, %178 ], [ %150, %148 ]
  %181 = phi ptr [ %141, %178 ], [ %149, %148 ]
  %182 = and i64 %125, 65532
  %183 = and i64 %125, 3
  br label %184

184:                                              ; preds = %184, %179
  %185 = phi i64 [ 0, %179 ], [ %200, %184 ]
  %186 = phi ptr [ %180, %179 ], [ %199, %184 ]
  %187 = sub i64 %125, %185
  %188 = add i64 %187, -1
  %189 = add i64 %187, -2
  %190 = add i64 %187, -3
  %191 = add i64 %187, -4
  %192 = mul i64 %188, %121
  %193 = mul i64 %189, %121
  %194 = mul i64 %190, %121
  %195 = mul i64 %191, %121
  %196 = getelementptr inbounds nuw i8, ptr %181, i64 %192
  %197 = getelementptr inbounds nuw i8, ptr %181, i64 %193
  %198 = getelementptr inbounds nuw i8, ptr %181, i64 %194
  %199 = getelementptr inbounds nuw i8, ptr %181, i64 %195
  store ptr %186, ptr %196, align 8, !tbaa !49
  store ptr %196, ptr %197, align 8, !tbaa !49
  store ptr %197, ptr %198, align 8, !tbaa !49
  store ptr %198, ptr %199, align 8, !tbaa !49
  %200 = add nuw i64 %185, 4
  %201 = icmp eq i64 %200, %182
  br i1 %201, label %202, label %184, !llvm.loop !51

202:                                              ; preds = %184
  %203 = icmp eq i64 %182, %125
  br i1 %203, label %211, label %204

204:                                              ; preds = %202, %204
  %205 = phi ptr [ %209, %204 ], [ %199, %202 ]
  %206 = phi i64 [ %207, %204 ], [ %183, %202 ]
  %207 = add i64 %206, -1
  %208 = mul i64 %207, %121
  %209 = getelementptr inbounds nuw i8, ptr %181, i64 %208
  store ptr %205, ptr %209, align 8, !tbaa !49
  %210 = icmp eq i64 %207, 0
  br i1 %210, label %211, label %204, !llvm.loop !54

211:                                              ; preds = %204, %202
  store ptr %181, ptr %83, align 8, !tbaa !47
  br label %212

212:                                              ; preds = %86, %211
  %213 = phi i64 [ %89, %86 ], [ %121, %211 ]
  %214 = phi ptr [ %84, %86 ], [ %181, %211 ]
  %215 = load ptr, ptr %214, align 8, !tbaa !49
  store ptr %215, ptr %83, align 8, !tbaa !47
  br label %216

216:                                              ; preds = %74, %37, %212
  %217 = phi i64 [ %213, %212 ], [ %3, %37 ], [ %3, %74 ]
  %218 = phi ptr [ %214, %212 ], [ %38, %37 ], [ %30, %74 ]
  %219 = load i64, ptr @allocated, align 8, !tbaa !22
  %220 = add i64 %219, %217
  store i64 %220, ptr @allocated, align 8, !tbaa !22
  br i1 %1, label %221, label %222

221:                                              ; preds = %216
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %218, i8 noundef 0, i64 noundef %217, i1 noundef false) #37
  br label %222

222:                                              ; preds = %221, %216
  ret ptr %218
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nocallback nofree nounwind memory(argmem: readwrite)
declare ptr @__memcpy_chk(ptr noalias noundef writeonly, ptr noalias noundef readonly captures(none), i64 noundef, i64 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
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
  br i1 %17, label %18, label %6, !llvm.loop !55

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
  br i1 %52, label %53, label %31, !llvm.loop !56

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
  br i1 %66, label %67, label %58, !llvm.loop !57

67:                                               ; preds = %58, %53, %21
  %68 = phi i64 [ %23, %21 ], [ %29, %53 ], [ %64, %58 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  %69 = add i64 %68, 1
  %70 = tail call fastcc ptr @rt_alloc(i64 noundef %69, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %70, ptr noundef nonnull readonly align 1 %3, i64 noundef %68, i1 noundef false) #37
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 %68
  store i8 0, ptr %71, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret ptr %70
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #37
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %5, ptr noundef nonnull readonly align 1 %2, i64 noundef %3, i1 noundef false) #37
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 15, double noundef %1)
  %4 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #37
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 16, double noundef %1)
  %8 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #37
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 17, double noundef %1)
  %12 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #37
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.60) #37
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.61, i64 3, i1 false)
  br label %22

22:                                               ; preds = %19, %16, %13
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8, !tbaa !15
  %6 = call i32 @vsnprintf(ptr %0, i64 %1, ptr %2, ptr %5)
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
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
  br i1 %18, label %6, label %9, !llvm.loop !58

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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %28 = add i64 %27, %20
  %29 = add i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  %31 = select i1 %21, i8 48, i8 32
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %30, i8 noundef %31, i64 noundef %26, i1 noundef false) #37
  %32 = getelementptr inbounds i8, ptr %30, i64 %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %32, ptr noundef nonnull align 1 %0, i64 noundef %27, i1 noundef false) #37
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
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %38, i8 noundef 32, i64 noundef %39, i1 noundef false) #37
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #37
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !59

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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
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
  br i1 %52, label %53, label %41, !llvm.loop !55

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
  br i1 %87, label %88, label %66, !llvm.loop !60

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
  br i1 %101, label %102, label %93, !llvm.loop !61

102:                                              ; preds = %93, %88, %56
  %103 = phi i64 [ %57, %56 ], [ %63, %88 ], [ %99, %93 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %111

104:                                              ; preds = %32
  %105 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %105)
  %106 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #37
  br label %111

107:                                              ; preds = %32
  %108 = load i64, ptr %37, align 8, !tbaa !20
  %109 = inttoptr i64 %108 to ptr
  %110 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %109) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %34, ptr noundef nonnull align 1 %109, i64 noundef %110, i1 noundef false) #37
  br label %111

111:                                              ; preds = %102, %107, %104
  %112 = phi i64 [ %103, %102 ], [ %110, %107 ], [ %106, %104 ]
  %113 = getelementptr inbounds nuw i8, ptr %34, i64 %112
  %114 = add nuw nsw i64 %33, 1
  %115 = icmp eq i64 %114, %0
  br i1 %115, label %30, label %32, !llvm.loop !62

116:                                              ; preds = %7, %30
  %117 = phi ptr [ %5, %7 ], [ %113, %30 ]
  %118 = ptrtoint ptr %117 to i64
  %119 = ptrtoint ptr %5 to i64
  %120 = sub i64 %118, %119
  %121 = add i64 %120, 1
  %122 = call fastcc ptr @rt_alloc(i64 noundef %121, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %122, ptr noundef nonnull readonly align 1 %5, i64 noundef %120, i1 noundef false) #37
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 %120
  store i8 0, ptr %123, align 1, !tbaa !19
  br label %124

124:                                              ; preds = %30, %116
  %125 = phi ptr [ %122, %116 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  ret ptr %125
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %23

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #50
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %20, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #37
  %21 = add nuw nsw i64 %18, 1
  %22 = icmp eq i64 %21, %1
  br i1 %22, label %15, label %17, !llvm.loop !63

23:                                               ; preds = %2, %15
  %24 = phi ptr [ %14, %15 ], [ @.str.9, %2 ]
  ret ptr %24
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %4 = sext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal i64 @rt_text_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %14, label %4

4:                                                ; preds = %1, %4
  %5 = phi i8 [ %12, %4 ], [ %2, %1 ]
  %6 = phi i64 [ %10, %4 ], [ 0, %1 ]
  %7 = phi ptr [ %11, %4 ], [ %0, %1 ]
  %8 = icmp sgt i8 %5, -65
  %9 = zext i1 %8 to i64
  %10 = add nuw nsw i64 %6, %9
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %14, label %4, !llvm.loop !64

14:                                               ; preds = %4, %1
  %15 = phi i64 [ 0, %1 ], [ %10, %4 ]
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %21, label %6

6:                                                ; preds = %3, %6
  %7 = phi i8 [ %14, %6 ], [ %4, %3 ]
  %8 = phi i64 [ %12, %6 ], [ 0, %3 ]
  %9 = phi ptr [ %13, %6 ], [ %0, %3 ]
  %10 = icmp sgt i8 %7, -65
  %11 = zext i1 %10 to i64
  %12 = add nuw nsw i64 %8, %11
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %6, !llvm.loop !64

16:                                               ; preds = %6
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %12, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %12
  br i1 %20, label %23, label %21

21:                                               ; preds = %3, %16
  %22 = phi i64 [ %12, %16 ], [ 0, %3 ]
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #50
  unreachable

23:                                               ; preds = %16
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %29, label %40

25:                                               ; preds = %33
  %26 = icmp ult i64 %31, 2
  %27 = icmp eq i8 %36, 0
  %28 = or i1 %26, %27
  br i1 %28, label %38, label %29, !llvm.loop !65

29:                                               ; preds = %23, %25
  %30 = phi ptr [ %35, %25 ], [ %0, %23 ]
  %31 = phi i64 [ %32, %25 ], [ %19, %23 ]
  %32 = add nsw i64 %31, -1
  br label %33

33:                                               ; preds = %29, %33
  %34 = phi ptr [ %35, %33 ], [ %30, %29 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = icmp slt i8 %36, -64
  br i1 %37, label %33, label %25, !llvm.loop !66

38:                                               ; preds = %25
  %39 = icmp eq i8 %36, 0
  br i1 %39, label %47, label %40

40:                                               ; preds = %23, %38
  %41 = phi ptr [ %35, %38 ], [ %0, %23 ]
  br label %42

42:                                               ; preds = %40, %42
  %43 = phi ptr [ %44, %42 ], [ %41, %40 ]
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 1
  %45 = load i8, ptr %44, align 1, !tbaa !19
  %46 = icmp slt i8 %45, -64
  br i1 %46, label %42, label %47, !llvm.loop !66

47:                                               ; preds = %42, %38
  %48 = phi ptr [ %35, %38 ], [ %41, %42 ]
  %49 = phi ptr [ %35, %38 ], [ %44, %42 ]
  %50 = ptrtoint ptr %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = sub i64 %50, %51
  %53 = add i64 %52, 1
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %54, ptr noundef nonnull readonly align 1 %48, i64 noundef %52, i1 noundef false) #37
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %52
  store i8 0, ptr %55, align 1, !tbaa !19
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %16, label %6

6:                                                ; preds = %3, %6
  %7 = phi i8 [ %14, %6 ], [ %4, %3 ]
  %8 = phi i64 [ %12, %6 ], [ 0, %3 ]
  %9 = phi ptr [ %13, %6 ], [ %0, %3 ]
  %10 = icmp sgt i8 %7, -65
  %11 = zext i1 %10 to i64
  %12 = add nuw nsw i64 %8, %11
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %6, !llvm.loop !64

16:                                               ; preds = %6, %3
  %17 = phi i64 [ 0, %3 ], [ %12, %6 ]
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
  br i1 %30, label %31, label %71

31:                                               ; preds = %16
  %32 = icmp sgt i64 %23, 0
  br i1 %32, label %35, label %46

33:                                               ; preds = %41
  %34 = icmp samesign ugt i64 %37, 1
  br i1 %34, label %35, label %46, !llvm.loop !65

35:                                               ; preds = %31, %33
  %36 = phi i8 [ %44, %33 ], [ %4, %31 ]
  %37 = phi i64 [ %39, %33 ], [ %22, %31 ]
  %38 = phi ptr [ %43, %33 ], [ %0, %31 ]
  %39 = add nsw i64 %37, -1
  %40 = icmp eq i8 %36, 0
  br i1 %40, label %46, label %41

41:                                               ; preds = %35, %41
  %42 = phi ptr [ %43, %41 ], [ %38, %35 ]
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 1
  %44 = load i8, ptr %43, align 1, !tbaa !19
  %45 = icmp slt i8 %44, -64
  br i1 %45, label %41, label %33, !llvm.loop !66

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !65

52:                                               ; preds = %50, %46
  %53 = phi i8 [ %61, %50 ], [ %47, %46 ]
  %54 = phi i64 [ %56, %50 ], [ %49, %46 ]
  %55 = phi ptr [ %60, %50 ], [ %48, %46 ]
  %56 = add nsw i64 %54, -1
  %57 = icmp eq i8 %53, 0
  br i1 %57, label %63, label %58

58:                                               ; preds = %52, %58
  %59 = phi ptr [ %60, %58 ], [ %55, %52 ]
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 1
  %61 = load i8, ptr %60, align 1, !tbaa !19
  %62 = icmp slt i8 %61, -64
  br i1 %62, label %58, label %50, !llvm.loop !66

63:                                               ; preds = %50, %52
  %64 = phi ptr [ %55, %52 ], [ %60, %50 ]
  %65 = ptrtoint ptr %64 to i64
  %66 = ptrtoint ptr %48 to i64
  %67 = sub i64 %65, %66
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @rt_alloc(i64 noundef %68, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %69, ptr noundef nonnull readonly align 1 %48, i64 noundef %67, i1 noundef false) #37
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 %67
  store i8 0, ptr %70, align 1, !tbaa !19
  br label %71

71:                                               ; preds = %16, %63
  %72 = phi ptr [ %69, %63 ], [ @.str.9, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #37
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #37
  %11 = icmp eq i32 %10, 0
  %12 = zext i1 %11 to i64
  br label %13

13:                                               ; preds = %6, %2
  %14 = phi i64 [ 0, %2 ], [ %12, %6 ]
  ret i64 %14
}

; Function Attrs: nofree norecurse nounwind memory(argmem: read) uwtable
define internal i64 @rt_find(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #18 {
  %3 = ptrtoint ptr %0 to i64
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %5 = ptrtoint ptr %4 to i64
  %6 = icmp eq ptr %4, null
  br i1 %6, label %71, label %7

7:                                                ; preds = %2
  %8 = icmp ult ptr %0, %4
  br i1 %8, label %9, label %71

9:                                                ; preds = %7
  %10 = sub i64 %5, %3
  %11 = icmp ult i64 %10, 8
  br i1 %11, label %59, label %12

12:                                               ; preds = %9
  %13 = icmp ult i64 %10, 32
  br i1 %13, label %40, label %14

14:                                               ; preds = %12
  %15 = and i64 %10, 24
  %16 = and i64 %10, -32
  br label %17

17:                                               ; preds = %17, %14
  %18 = phi i64 [ 0, %14 ], [ %31, %17 ]
  %19 = phi <16 x i64> [ zeroinitializer, %14 ], [ %29, %17 ]
  %20 = phi <16 x i64> [ zeroinitializer, %14 ], [ %30, %17 ]
  %21 = getelementptr i8, ptr %0, i64 %18
  %22 = getelementptr i8, ptr %21, i64 16
  %23 = load <16 x i8>, ptr %21, align 1, !tbaa !19
  %24 = load <16 x i8>, ptr %22, align 1, !tbaa !19
  %25 = icmp sgt <16 x i8> %23, splat (i8 -65)
  %26 = icmp sgt <16 x i8> %24, splat (i8 -65)
  %27 = zext <16 x i1> %25 to <16 x i64>
  %28 = zext <16 x i1> %26 to <16 x i64>
  %29 = add <16 x i64> %19, %27
  %30 = add <16 x i64> %20, %28
  %31 = add nuw i64 %18, 32
  %32 = icmp eq i64 %31, %16
  br i1 %32, label %33, label %17, !llvm.loop !67

33:                                               ; preds = %17
  %34 = add <16 x i64> %30, %29
  %35 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %34)
  %36 = icmp eq i64 %10, %16
  br i1 %36, label %71, label %37

37:                                               ; preds = %33
  %38 = getelementptr i8, ptr %0, i64 %16
  %39 = icmp eq i64 %15, 0
  br i1 %39, label %59, label %40, !prof !68

40:                                               ; preds = %12, %37
  %41 = phi i64 [ %16, %37 ], [ 0, %12 ]
  %42 = phi i64 [ %35, %37 ], [ 0, %12 ]
  %43 = and i64 %10, -8
  %44 = getelementptr i8, ptr %0, i64 %43
  %45 = insertelement <8 x i64> <i64 poison, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0>, i64 %42, i64 0
  br label %46

46:                                               ; preds = %46, %40
  %47 = phi i64 [ %41, %40 ], [ %54, %46 ]
  %48 = phi <8 x i64> [ %45, %40 ], [ %53, %46 ]
  %49 = getelementptr i8, ptr %0, i64 %47
  %50 = load <8 x i8>, ptr %49, align 1, !tbaa !19
  %51 = icmp sgt <8 x i8> %50, splat (i8 -65)
  %52 = zext <8 x i1> %51 to <8 x i64>
  %53 = add <8 x i64> %48, %52
  %54 = add nuw i64 %47, 8
  %55 = icmp eq i64 %54, %43
  br i1 %55, label %56, label %46, !llvm.loop !69

56:                                               ; preds = %46
  %57 = tail call i64 @llvm.vector.reduce.add.v8i64(<8 x i64> %53)
  %58 = icmp eq i64 %10, %43
  br i1 %58, label %71, label %59

59:                                               ; preds = %9, %37, %56
  %60 = phi i64 [ 0, %9 ], [ %35, %37 ], [ %57, %56 ]
  %61 = phi ptr [ %0, %9 ], [ %38, %37 ], [ %44, %56 ]
  br label %62

62:                                               ; preds = %59, %62
  %63 = phi i64 [ %68, %62 ], [ %60, %59 ]
  %64 = phi ptr [ %69, %62 ], [ %61, %59 ]
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = icmp sgt i8 %65, -65
  %67 = zext i1 %66 to i64
  %68 = add nuw nsw i64 %63, %67
  %69 = getelementptr inbounds nuw i8, ptr %64, i64 1
  %70 = icmp eq ptr %69, %4
  br i1 %70, label %71, label %62, !llvm.loop !70

71:                                               ; preds = %62, %33, %56, %7, %2
  %72 = phi i64 [ -1, %2 ], [ 0, %7 ], [ %57, %56 ], [ %35, %33 ], [ %68, %62 ]
  ret i64 %72
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #37
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %9 = icmp eq ptr %8, null
  br i1 %9, label %44, label %12

10:                                               ; preds = %12
  %11 = icmp eq i64 %15, 0
  br i1 %11, label %44, label %19

12:                                               ; preds = %7, %12
  %13 = phi ptr [ %17, %12 ], [ %8, %7 ]
  %14 = phi i64 [ %15, %12 ], [ 0, %7 ]
  %15 = add i64 %14, 1
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %4
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #37
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !71

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %32, %19
  %29 = phi ptr [ %0, %19 ], [ %41, %32 ]
  %30 = phi ptr [ %25, %19 ], [ %40, %32 ]
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29)
  br label %44

32:                                               ; preds = %19, %32
  %33 = phi ptr [ %42, %32 ], [ %26, %19 ]
  %34 = phi ptr [ %40, %32 ], [ %25, %19 ]
  %35 = phi ptr [ %41, %32 ], [ %0, %19 ]
  %36 = ptrtoint ptr %33 to i64
  %37 = ptrtoint ptr %35 to i64
  %38 = sub i64 %36, %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %34, ptr noundef nonnull align 1 %35, i64 noundef %38, i1 noundef false) #37
  %39 = getelementptr inbounds i8, ptr %34, i64 %38
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %39, ptr noundef nonnull align 1 %2, i64 noundef %5, i1 noundef false) #37
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %5
  %41 = getelementptr inbounds nuw i8, ptr %33, i64 %4
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #37
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !72

44:                                               ; preds = %7, %10, %3, %28
  %45 = phi ptr [ %25, %28 ], [ %0, %3 ], [ %0, %10 ], [ %0, %7 ]
  ret ptr %45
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
  br label %2, !llvm.loop !73

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #37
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
  br i1 %17, label %18, label %10, !llvm.loop !74

18:                                               ; preds = %15, %10, %7
  %19 = phi i64 [ 0, %7 ], [ %11, %10 ], [ 0, %15 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %3, i64 noundef %19, i1 noundef false) #37
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #37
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
  br i1 %18, label %19, label %8, !llvm.loop !75

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #37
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
  br i1 %18, label %19, label %8, !llvm.loop !75

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #37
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
  br i1 %35, label %8, label %9, !llvm.loop !76
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %4 = tail call ptr @__error() #37
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10)
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = tail call ptr @__error() #37
  %10 = load i32, ptr %9, align 4, !tbaa !6
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %8
  %13 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.10) #37
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %12, %8, %2
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %1) #50
  unreachable

20:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret i64 %5
}

declare ptr @__error() local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #19

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %4 = call double @"\01_strtod"(ptr noundef %0, ptr noundef nonnull %3) #37
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.10) #37
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.12)
  call void @rt_fail(ptr noundef %14, i32 noundef %1) #50
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret double %4
}

declare double @"\01_strtod"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #50
  unreachable

6:                                                ; preds = %2
  %7 = fptosi double %0 to i64
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = add i64 %0, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %0, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %0, ptr %11, align 8, !tbaa !20
  br label %18

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %1, ptr %13, align 8, !tbaa !77
  %14 = icmp eq i64 %0, 0
  br i1 %14, label %23, label %15

15:                                               ; preds = %12
  %16 = icmp ne i64 %1, 0
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext %16)
  br label %18

18:                                               ; preds = %9, %15
  %19 = phi ptr [ %17, %15 ], [ %10, %9 ]
  %20 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %21 = phi i64 [ %0, %15 ], [ %1, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %19, ptr %22, align 8, !tbaa !80
  br label %23

23:                                               ; preds = %18, %12
  %24 = phi i64 [ 8, %12 ], [ %20, %18 ]
  %25 = phi i64 [ %0, %12 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !81
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !82
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !20
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #50
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !82
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = load i64, ptr %0, align 8, !tbaa !81
  %6 = icmp ult i64 %1, %5
  br i1 %6, label %13, label %7

7:                                                ; preds = %4
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %5, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %5
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #50
  unreachable

13:                                               ; preds = %7, %4
  %14 = phi i64 [ %1, %4 ], [ %10, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !82
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !81
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !83
  %6 = icmp eq i64 %3, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %8 = load i64, ptr %0, align 8, !tbaa !81
  br label %9

9:                                                ; preds = %7, %2
  %10 = phi i64 [ %8, %7 ], [ %3, %2 ]
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !82
  %13 = add nsw i64 %10, 1
  store i64 %13, ptr %0, align 8, !tbaa !81
  %14 = getelementptr inbounds i64, ptr %12, i64 %10
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(none) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !83
  %4 = icmp eq i64 %3, 0
  %5 = shl nsw i64 %3, 1
  %6 = select i1 %4, i64 4, i64 %5
  %7 = shl i64 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !77
  %10 = icmp ne i64 %9, 0
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %10)
  %12 = load i64, ptr %0, align 8, !tbaa !81
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !82
  %17 = shl i64 %12, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %11, ptr noundef align 1 %16, i64 noundef %17, i1 noundef false) #37
  br label %18

18:                                               ; preds = %14, %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr %11, ptr %19, align 8, !tbaa !82
  store i64 %6, ptr %2, align 8, !tbaa !83
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %1, align 8, !tbaa !81
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %10

9:                                                ; preds = %20, %2
  ret void

10:                                               ; preds = %5, %20
  %11 = phi i64 [ 0, %5 ], [ %25, %20 ]
  %12 = load ptr, ptr %6, align 8, !tbaa !82
  %13 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = load i64, ptr %0, align 8, !tbaa !81
  %16 = load i64, ptr %7, align 8, !tbaa !83
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %19 = load i64, ptr %0, align 8, !tbaa !81
  br label %20

20:                                               ; preds = %10, %18
  %21 = phi i64 [ %19, %18 ], [ %15, %10 ]
  %22 = load ptr, ptr %8, align 8, !tbaa !82
  %23 = add nsw i64 %21, 1
  store i64 %23, ptr %0, align 8, !tbaa !81
  %24 = getelementptr inbounds i64, ptr %22, i64 %21
  store i64 %14, ptr %24, align 8, !tbaa !20
  %25 = add nuw nsw i64 %11, 1
  %26 = icmp eq i64 %25, %3
  br i1 %26, label %9, label %10, !llvm.loop !84
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !83
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %3
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %0, align 8, !tbaa !81
  br label %10

10:                                               ; preds = %3, %8
  %11 = phi i64 [ %9, %8 ], [ %4, %3 ]
  %12 = icmp slt i64 %1, 0
  %13 = select i1 %12, i64 %4, i64 0
  %14 = add nsw i64 %13, %1
  %15 = icmp slt i64 %14, 0
  %16 = tail call i64 @llvm.smin.i64(i64 %14, i64 %4)
  %17 = select i1 %15, i64 0, i64 %16
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !82
  %20 = add nsw i64 %11, 1
  store i64 %20, ptr %0, align 8, !tbaa !81
  %21 = getelementptr inbounds i64, ptr %19, i64 %11
  store i64 %2, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !81
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %23, ptr noundef align 1 %22, i64 noundef %27, i1 noundef false) #37
  %28 = load ptr, ptr %18, align 8, !tbaa !82
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #50
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !82
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !81
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %13, ptr noundef nonnull align 1 %16, i64 noundef %18, i1 noundef false) #37
  %19 = load ptr, ptr %11, align 8, !tbaa !82
  %20 = load i64, ptr %0, align 8, !tbaa !81
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp slt i64 %7, 0
  %9 = tail call i64 @llvm.smin.i64(i64 %7, i64 %4)
  %10 = select i1 %8, i64 0, i64 %9
  %11 = icmp slt i64 %2, 0
  %12 = select i1 %11, i64 %4, i64 0
  %13 = add nsw i64 %12, %2
  %14 = icmp slt i64 %13, 0
  %15 = tail call i64 @llvm.smin.i64(i64 %13, i64 %4)
  %16 = select i1 %14, i64 0, i64 %15
  %17 = icmp sgt i64 %16, %10
  %18 = sub nsw i64 %16, %10
  %19 = select i1 %17, i64 %18, i64 0
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = load i64, ptr %20, align 8, !tbaa !77
  %22 = add i64 %19, -1
  %23 = icmp ult i64 %22, 8
  %24 = shl i64 %19, 3
  %25 = add i64 %24, 32
  %26 = select i1 %23, i64 %25, i64 32
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !77
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !80
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !20
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !20
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !20
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !80
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !20
  br i1 %17, label %40, label %47

40:                                               ; preds = %30, %35
  %41 = phi ptr [ %32, %30 ], [ %36, %35 ]
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !82
  %44 = getelementptr inbounds i64, ptr %43, i64 %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %41, ptr noundef align 1 %44, i64 noundef %24, i1 noundef false) #37
  br label %47

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %46, align 8, !tbaa !20
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !81
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %33

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !82
  %9 = bitcast i64 %1 to double
  %10 = inttoptr i64 %1 to ptr
  br label %11

11:                                               ; preds = %6, %30
  %12 = phi i64 [ 0, %6 ], [ %31, %30 ]
  %13 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  %14 = load i64, ptr %13, align 8, !tbaa !20
  switch i64 %2, label %25 [
    i64 2, label %15
    i64 1, label %18
  ]

15:                                               ; preds = %11
  %16 = inttoptr i64 %14 to ptr
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #37
  br label %27

18:                                               ; preds = %11
  %19 = bitcast i64 %14 to double
  %20 = fcmp ogt double %19, %9
  %21 = zext i1 %20 to i32
  %22 = fcmp olt double %19, %9
  %23 = sext i1 %22 to i32
  %24 = add nsw i32 %23, %21
  br label %27

25:                                               ; preds = %11
  %26 = tail call i32 @llvm.scmp.i32.i64(i64 %14, i64 %1)
  br label %27

27:                                               ; preds = %15, %18, %25
  %28 = phi i32 [ %17, %15 ], [ %24, %18 ], [ %26, %25 ]
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %33, label %30

30:                                               ; preds = %27
  %31 = add nuw nsw i64 %12, 1
  %32 = icmp eq i64 %31, %4
  br i1 %32, label %33, label %11, !llvm.loop !85

33:                                               ; preds = %27, %30, %3
  %34 = phi i64 [ -1, %3 ], [ -1, %30 ], [ %12, %27 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = and i64 %2, 4
  %6 = icmp eq i64 %5, 0
  %7 = and i64 %2, -5
  %8 = tail call ptr @rt_list_slice(ptr noundef nonnull %0, i64 noundef 0, i64 noundef %4)
  %9 = tail call ptr @rt_list_slice(ptr noundef %1, i64 noundef 0, i64 noundef %4)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load i64, ptr %10, align 8, !tbaa !77
  %12 = add i64 %4, -1
  %13 = icmp ult i64 %12, 8
  %14 = shl i64 %4, 3
  %15 = add i64 %14, 32
  %16 = select i1 %13, i64 %15, i64 32
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  br i1 %13, label %18, label %21

18:                                               ; preds = %3
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 32
  store i64 0, ptr %17, align 8, !tbaa !20
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store i64 %4, ptr %20, align 8, !tbaa !20
  br label %34

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 24
  store i64 %11, ptr %22, align 8, !tbaa !77
  %23 = icmp eq i64 %4, 0
  br i1 %23, label %24, label %31

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store i64 0, ptr %25, align 8, !tbaa !20
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !77
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 24
  store i64 %27, ptr %29, align 8, !tbaa !77
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 8
  store i64 0, ptr %30, align 8, !tbaa !20
  br label %141

31:                                               ; preds = %21
  %32 = icmp ne i64 %11, 0
  %33 = tail call fastcc ptr @rt_alloc(i64 noundef %14, i1 noundef zeroext %32)
  br label %34

34:                                               ; preds = %18, %31
  %35 = phi ptr [ %33, %31 ], [ %19, %18 ]
  %36 = phi i64 [ 8, %31 ], [ 24, %18 ]
  %37 = phi i64 [ %4, %31 ], [ %11, %18 ]
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 16
  store ptr %35, ptr %38, align 8, !tbaa !80
  %39 = getelementptr inbounds nuw i8, ptr %17, i64 %36
  store i64 %37, ptr %39, align 8, !tbaa !20
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %41 = load i64, ptr %40, align 8, !tbaa !77
  %42 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  br i1 %13, label %43, label %46

43:                                               ; preds = %34
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 32
  store i64 0, ptr %42, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 8
  store i64 %4, ptr %45, align 8, !tbaa !20
  br label %50

46:                                               ; preds = %34
  %47 = getelementptr inbounds nuw i8, ptr %42, i64 24
  store i64 %41, ptr %47, align 8, !tbaa !77
  %48 = icmp ne i64 %41, 0
  %49 = tail call fastcc ptr @rt_alloc(i64 noundef %14, i1 noundef zeroext %48)
  br label %50

50:                                               ; preds = %43, %46
  %51 = phi ptr [ %49, %46 ], [ %44, %43 ]
  %52 = phi i64 [ 8, %46 ], [ 24, %43 ]
  %53 = phi i64 [ %4, %46 ], [ %41, %43 ]
  %54 = getelementptr inbounds nuw i8, ptr %42, i64 16
  store ptr %51, ptr %54, align 8, !tbaa !80
  %55 = getelementptr inbounds nuw i8, ptr %42, i64 %52
  store i64 %53, ptr %55, align 8, !tbaa !20
  %56 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !82
  %58 = icmp sgt i64 %4, 1
  br i1 %58, label %59, label %141

59:                                               ; preds = %50
  %60 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !82
  %62 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %63 = load ptr, ptr %62, align 8, !tbaa !82
  %64 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %65 = load ptr, ptr %64, align 8, !tbaa !82
  br label %66

66:                                               ; preds = %75, %59
  %67 = phi ptr [ %57, %59 ], [ %71, %75 ]
  %68 = phi ptr [ %65, %59 ], [ %70, %75 ]
  %69 = phi i64 [ 1, %59 ], [ %72, %75 ]
  %70 = phi ptr [ %61, %59 ], [ %68, %75 ]
  %71 = phi ptr [ %63, %59 ], [ %67, %75 ]
  %72 = shl i64 %69, 1
  br label %77

73:                                               ; preds = %75
  %74 = icmp eq ptr %71, %57
  br i1 %74, label %141, label %140

75:                                               ; preds = %88
  %76 = icmp slt i64 %72, %4
  br i1 %76, label %66, label %73, !llvm.loop !86

77:                                               ; preds = %66, %88
  %78 = phi i64 [ %69, %66 ], [ %91, %88 ]
  %79 = phi i64 [ 0, %66 ], [ %89, %88 ]
  %80 = tail call i64 @llvm.smin.i64(i64 %4, i64 %78)
  %81 = add nsw i64 %69, %80
  %82 = tail call i64 @llvm.smin.i64(i64 %4, i64 %81)
  %83 = add nsw i64 %79, %69
  %84 = tail call i64 @llvm.smin.i64(i64 %83, i64 %4)
  %85 = add nsw i64 %84, %69
  %86 = tail call i64 @llvm.smin.i64(i64 %85, i64 %4)
  %87 = icmp slt i64 %79, %86
  br i1 %87, label %92, label %88

88:                                               ; preds = %128, %77
  %89 = add nsw i64 %79, %72
  %90 = icmp slt i64 %89, %4
  %91 = add i64 %78, %72
  br i1 %90, label %77, label %75, !llvm.loop !87

92:                                               ; preds = %77, %128
  %93 = phi i64 [ %138, %128 ], [ %79, %77 ]
  %94 = phi i64 [ %130, %128 ], [ %84, %77 ]
  %95 = phi i64 [ %129, %128 ], [ %79, %77 ]
  %96 = icmp slt i64 %95, %84
  br i1 %96, label %97, label %126

97:                                               ; preds = %92
  %98 = icmp slt i64 %94, %86
  br i1 %98, label %99, label %124

99:                                               ; preds = %97
  %100 = getelementptr inbounds i64, ptr %68, i64 %95
  %101 = load i64, ptr %100, align 8, !tbaa !20
  %102 = getelementptr inbounds i64, ptr %68, i64 %94
  %103 = load i64, ptr %102, align 8, !tbaa !20
  switch i64 %7, label %116 [
    i64 2, label %104
    i64 1, label %108
  ]

104:                                              ; preds = %99
  %105 = inttoptr i64 %101 to ptr
  %106 = inttoptr i64 %103 to ptr
  %107 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %105, ptr noundef nonnull dereferenceable(1) %106) #37
  br label %118

108:                                              ; preds = %99
  %109 = bitcast i64 %101 to double
  %110 = bitcast i64 %103 to double
  %111 = fcmp ogt double %109, %110
  %112 = zext i1 %111 to i32
  %113 = fcmp olt double %109, %110
  %114 = sext i1 %113 to i32
  %115 = add nsw i32 %114, %112
  br label %118

116:                                              ; preds = %99
  %117 = tail call i32 @llvm.scmp.i32.i64(i64 %101, i64 %103)
  br label %118

118:                                              ; preds = %104, %108, %116
  %119 = phi i32 [ %107, %104 ], [ %115, %108 ], [ %117, %116 ]
  %120 = sext i32 %119 to i64
  %121 = sub nsw i64 0, %120
  %122 = select i1 %6, i64 %120, i64 %121
  %123 = icmp slt i64 %122, 1
  br i1 %123, label %124, label %126

124:                                              ; preds = %118, %97
  %125 = add nsw i64 %95, 1
  br label %128

126:                                              ; preds = %118, %92
  %127 = add nsw i64 %94, 1
  br label %128

128:                                              ; preds = %126, %124
  %129 = phi i64 [ %125, %124 ], [ %95, %126 ]
  %130 = phi i64 [ %94, %124 ], [ %127, %126 ]
  %131 = phi i64 [ %95, %124 ], [ %94, %126 ]
  %132 = getelementptr inbounds i64, ptr %67, i64 %131
  %133 = load i64, ptr %132, align 8, !tbaa !20
  %134 = getelementptr inbounds i64, ptr %71, i64 %93
  store i64 %133, ptr %134, align 8, !tbaa !20
  %135 = getelementptr inbounds i64, ptr %68, i64 %131
  %136 = load i64, ptr %135, align 8, !tbaa !20
  %137 = getelementptr inbounds i64, ptr %70, i64 %93
  store i64 %136, ptr %137, align 8, !tbaa !20
  %138 = add nsw i64 %93, 1
  %139 = icmp eq i64 %138, %82
  br i1 %139, label %88, label %92, !llvm.loop !88

140:                                              ; preds = %73
  store i64 %4, ptr %17, align 8, !tbaa !81
  br label %141

141:                                              ; preds = %24, %50, %73, %140
  %142 = phi ptr [ %17, %140 ], [ %8, %73 ], [ %8, %50 ], [ %8, %24 ]
  ret ptr %142
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !81
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !77
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !77
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !80
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i64, ptr %0, align 8, !tbaa !81
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %31, label %36

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !82
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !82
  br label %38

36:                                               ; preds = %38, %25
  %37 = phi i64 [ %29, %25 ], [ %47, %38 ]
  store i64 %37, ptr %10, align 8, !tbaa !81
  ret ptr %10

38:                                               ; preds = %31, %38
  %39 = phi i64 [ %29, %31 ], [ %47, %38 ]
  %40 = phi i64 [ 0, %31 ], [ %46, %38 ]
  %41 = xor i64 %40, -1
  %42 = getelementptr i64, ptr %33, i64 %39
  %43 = getelementptr i64, ptr %42, i64 %41
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i64, ptr %35, i64 %40
  store i64 %44, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %40, 1
  %47 = load i64, ptr %0, align 8, !tbaa !81
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !89
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %4 = load i64, ptr %0, align 8, !tbaa !81
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !82
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #37
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext false)
  %17 = load i64, ptr %0, align 8, !tbaa !81
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !82
  %22 = load i64, ptr %21, align 8, !tbaa !20
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #37
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %16, ptr noundef nonnull align 1 %23, i64 noundef %24, i1 noundef false) #37
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !81
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !20
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #37
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !90

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !19
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef nonnull align 1 %1, i64 noundef %3, i1 noundef false) #37
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !82
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !20
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #37
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %44, ptr noundef nonnull align 1 %48, i64 noundef %49, i1 noundef false) #37
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 %49
  %51 = add nuw nsw i64 %42, 1
  %52 = load i64, ptr %0, align 8, !tbaa !81
  %53 = icmp slt i64 %51, %52
  br i1 %53, label %41, label %39, !llvm.loop !92
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_top(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = or i64 %1, 4
  %5 = tail call ptr @rt_list_sort(ptr noundef %0, ptr noundef %0, i64 noundef %4)
  %6 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %7 = tail call ptr @rt_list_slice(ptr noundef %5, i64 noundef 0, i64 noundef %6)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_best(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = load i64, ptr %0, align 8, !tbaa !81
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = icmp sgt i64 %6, 1
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !82
  br label %20

13:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %4) #50
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !82
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %15
  %19 = load i64, ptr %18, align 8, !tbaa !20
  ret i64 %19

20:                                               ; preds = %10, %41
  %21 = phi i64 [ 1, %10 ], [ %47, %41 ]
  %22 = phi i64 [ 0, %10 ], [ %46, %41 ]
  %23 = getelementptr inbounds nuw i64, ptr %12, i64 %21
  %24 = load i64, ptr %23, align 8, !tbaa !20
  %25 = getelementptr inbounds nuw i64, ptr %12, i64 %22
  %26 = load i64, ptr %25, align 8, !tbaa !20
  switch i64 %2, label %39 [
    i64 2, label %27
    i64 1, label %31
  ]

27:                                               ; preds = %20
  %28 = inttoptr i64 %24 to ptr
  %29 = inttoptr i64 %26 to ptr
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #37
  br label %41

31:                                               ; preds = %20
  %32 = bitcast i64 %24 to double
  %33 = bitcast i64 %26 to double
  %34 = fcmp ogt double %32, %33
  %35 = zext i1 %34 to i32
  %36 = fcmp olt double %32, %33
  %37 = sext i1 %36 to i32
  %38 = add nsw i32 %37, %35
  br label %41

39:                                               ; preds = %20
  %40 = tail call i32 @llvm.scmp.i32.i64(i64 %24, i64 %26)
  br label %41

41:                                               ; preds = %27, %31, %39
  %42 = phi i32 [ %30, %27 ], [ %38, %31 ], [ %40, %39 ]
  %43 = sext i32 %42 to i64
  %44 = mul nsw i64 %3, %43
  %45 = icmp sgt i64 %44, 0
  %46 = select i1 %45, i64 %21, i64 %22
  %47 = add nuw nsw i64 %21, 1
  %48 = icmp eq i64 %47, %6
  br i1 %48, label %14, label %20, !llvm.loop !93
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #50
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #23 {
  %2 = load i64, ptr %0, align 8, !tbaa !81
  %3 = icmp sgt i64 %2, 0
  br i1 %3, label %4, label %39

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !82
  %7 = icmp ult i64 %2, 8
  br i1 %7, label %36, label %8

8:                                                ; preds = %4
  %9 = and i64 %2, 9223372036854775800
  br label %10

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %28, %10 ]
  %12 = phi <2 x i64> [ zeroinitializer, %8 ], [ %24, %10 ]
  %13 = phi <2 x i64> [ zeroinitializer, %8 ], [ %25, %10 ]
  %14 = phi <2 x i64> [ zeroinitializer, %8 ], [ %26, %10 ]
  %15 = phi <2 x i64> [ zeroinitializer, %8 ], [ %27, %10 ]
  %16 = getelementptr inbounds nuw i64, ptr %6, i64 %11
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 32
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 48
  %20 = load <2 x i64>, ptr %16, align 8, !tbaa !20
  %21 = load <2 x i64>, ptr %17, align 8, !tbaa !20
  %22 = load <2 x i64>, ptr %18, align 8, !tbaa !20
  %23 = load <2 x i64>, ptr %19, align 8, !tbaa !20
  %24 = add <2 x i64> %20, %12
  %25 = add <2 x i64> %21, %13
  %26 = add <2 x i64> %22, %14
  %27 = add <2 x i64> %23, %15
  %28 = add nuw i64 %11, 8
  %29 = icmp eq i64 %28, %9
  br i1 %29, label %30, label %10, !llvm.loop !94

30:                                               ; preds = %10
  %31 = add <2 x i64> %25, %24
  %32 = add <2 x i64> %26, %31
  %33 = add <2 x i64> %27, %32
  %34 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %33)
  %35 = icmp eq i64 %2, %9
  br i1 %35, label %39, label %36

36:                                               ; preds = %4, %30
  %37 = phi i64 [ 0, %4 ], [ %9, %30 ]
  %38 = phi i64 [ 0, %4 ], [ %34, %30 ]
  br label %41

39:                                               ; preds = %41, %30, %1
  %40 = phi i64 [ 0, %1 ], [ %34, %30 ], [ %46, %41 ]
  ret i64 %40

41:                                               ; preds = %36, %41
  %42 = phi i64 [ %47, %41 ], [ %37, %36 ]
  %43 = phi i64 [ %46, %41 ], [ %38, %36 ]
  %44 = getelementptr inbounds nuw i64, ptr %6, i64 %42
  %45 = load i64, ptr %44, align 8, !tbaa !20
  %46 = add nsw i64 %45, %43
  %47 = add nuw nsw i64 %42, 1
  %48 = icmp eq i64 %47, %2
  br i1 %48, label %39, label %41, !llvm.loop !95
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #50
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #50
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
  tail call fastcc void @out_of_memory() #50
  unreachable

29:                                               ; preds = %19, %12, %10, %22
  %30 = phi i64 [ %26, %22 ], [ 0, %10 ], [ 0, %12 ], [ 0, %19 ]
  %31 = add nsw i64 %30, -1
  %32 = icmp ult i64 %31, 8
  %33 = shl nuw nsw i64 %30, 3
  %34 = add nuw nsw i64 %33, 32
  %35 = select i1 %32, i64 %34, i64 32
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef zeroext true)
  br i1 %32, label %37, label %40

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 %30, ptr %39, align 8, !tbaa !20
  br label %47

40:                                               ; preds = %29
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 24
  store i64 0, ptr %41, align 8, !tbaa !77
  %42 = icmp eq i64 %30, 0
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 0, ptr %44, align 8, !tbaa !20
  br label %79

45:                                               ; preds = %40
  %46 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  br label %47

47:                                               ; preds = %45, %37
  %48 = phi ptr [ %46, %45 ], [ %38, %37 ]
  %49 = phi i64 [ 8, %45 ], [ 24, %37 ]
  %50 = phi i64 [ %30, %45 ], [ 0, %37 ]
  %51 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store ptr %48, ptr %51, align 8, !tbaa !80
  %52 = getelementptr inbounds nuw i8, ptr %36, i64 %49
  store i64 %50, ptr %52, align 8, !tbaa !20
  %53 = icmp samesign ult i64 %30, 4
  br i1 %53, label %77, label %54

54:                                               ; preds = %47
  %55 = and i64 %30, 576460752303423484
  br label %56

56:                                               ; preds = %56, %54
  %57 = phi i64 [ 0, %54 ], [ %73, %56 ]
  %58 = or disjoint i64 %57, 1
  %59 = or disjoint i64 %57, 2
  %60 = or disjoint i64 %57, 3
  %61 = mul nsw i64 %57, %2
  %62 = mul nsw i64 %58, %2
  %63 = mul nsw i64 %59, %2
  %64 = mul nsw i64 %60, %2
  %65 = add nsw i64 %61, %0
  %66 = add nsw i64 %62, %0
  %67 = add nsw i64 %63, %0
  %68 = add nsw i64 %64, %0
  %69 = getelementptr inbounds nuw i64, ptr %48, i64 %57
  %70 = getelementptr inbounds nuw i64, ptr %48, i64 %58
  %71 = getelementptr inbounds nuw i64, ptr %48, i64 %59
  %72 = getelementptr inbounds nuw i64, ptr %48, i64 %60
  store i64 %65, ptr %69, align 8, !tbaa !20
  store i64 %66, ptr %70, align 8, !tbaa !20
  store i64 %67, ptr %71, align 8, !tbaa !20
  store i64 %68, ptr %72, align 8, !tbaa !20
  %73 = add nuw i64 %57, 4
  %74 = icmp eq i64 %73, %55
  br i1 %74, label %75, label %56, !llvm.loop !96

75:                                               ; preds = %56
  %76 = icmp eq i64 %30, %55
  br i1 %76, label %79, label %77

77:                                               ; preds = %47, %75
  %78 = phi i64 [ 0, %47 ], [ %55, %75 ]
  br label %80

79:                                               ; preds = %80, %75, %43
  store i64 %30, ptr %36, align 8, !tbaa !81
  ret ptr %36

80:                                               ; preds = %77, %80
  %81 = phi i64 [ %85, %80 ], [ %78, %77 ]
  %82 = mul nsw i64 %81, %2
  %83 = add nsw i64 %82, %0
  %84 = getelementptr inbounds nuw i64, ptr %48, i64 %81
  store i64 %83, ptr %84, align 8, !tbaa !20
  %85 = add nuw nsw i64 %81, 1
  %86 = icmp eq i64 %85, %30
  br i1 %86, label %79, label %80, !llvm.loop !97
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !77
  %14 = icmp eq i64 %2, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext true)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 1, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !80
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !20
  %26 = load i8, ptr %0, align 1, !tbaa !19
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %76, label %28

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %31

31:                                               ; preds = %67, %28
  %32 = phi i8 [ %26, %28 ], [ %74, %67 ]
  %33 = phi ptr [ %0, %28 ], [ %73, %67 ]
  br label %34

34:                                               ; preds = %31, %34
  %35 = phi ptr [ %36, %34 ], [ %33, %31 ]
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 1
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp slt i8 %37, -64
  br i1 %38, label %34, label %39, !llvm.loop !66

39:                                               ; preds = %34
  %40 = ptrtoint ptr %36 to i64
  %41 = ptrtoint ptr %33 to i64
  %42 = sub i64 %40, %41
  %43 = icmp eq i64 %42, 1
  %44 = icmp sgt i8 %32, -1
  %45 = and i1 %44, %43
  br i1 %45, label %46, label %56

46:                                               ; preds = %39
  %47 = zext nneg i8 %32 to i64
  %48 = getelementptr inbounds nuw [2 x i8], ptr @rt_characters.single, i64 %47
  store i8 %32, ptr %48, align 1, !tbaa !19
  %49 = load i8, ptr %33, align 1, !tbaa !19
  %50 = sext i8 %49 to i64
  %51 = getelementptr inbounds [2 x i8], ptr @rt_characters.single, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = load i64, ptr %8, align 8, !tbaa !81
  %54 = load i64, ptr %29, align 8, !tbaa !83
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 noundef %42, i1 noundef false) #37
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = ptrtoint ptr %58 to i64
  %61 = load i64, ptr %8, align 8, !tbaa !81
  %62 = load i64, ptr %29, align 8, !tbaa !83
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %67

64:                                               ; preds = %56, %46
  %65 = phi i64 [ %52, %46 ], [ %60, %56 ]
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %66 = load i64, ptr %8, align 8, !tbaa !81
  br label %67

67:                                               ; preds = %64, %56, %46
  %68 = phi i64 [ %53, %46 ], [ %61, %56 ], [ %66, %64 ]
  %69 = phi i64 [ %52, %46 ], [ %60, %56 ], [ %65, %64 ]
  %70 = load ptr, ptr %30, align 8, !tbaa !82
  %71 = add nsw i64 %68, 1
  store i64 %71, ptr %8, align 8, !tbaa !81
  %72 = getelementptr inbounds i64, ptr %70, i64 %68
  store i64 %69, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !98

76:                                               ; preds = %67, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 0, ptr %13, align 8, !tbaa !77
  %14 = icmp eq i64 %2, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 0, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !80
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !20
  %26 = load i8, ptr %0, align 1, !tbaa !19
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %48, label %28

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %31

31:                                               ; preds = %28, %40
  %32 = phi i8 [ %26, %28 ], [ %46, %40 ]
  %33 = phi ptr [ %0, %28 ], [ %45, %40 ]
  %34 = zext i8 %32 to i64
  %35 = load i64, ptr %8, align 8, !tbaa !81
  %36 = load i64, ptr %29, align 8, !tbaa !83
  %37 = icmp eq i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %31
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %39 = load i64, ptr %8, align 8, !tbaa !81
  br label %40

40:                                               ; preds = %31, %38
  %41 = phi i64 [ %39, %38 ], [ %35, %31 ]
  %42 = load ptr, ptr %30, align 8, !tbaa !82
  %43 = add nsw i64 %41, 1
  store i64 %43, ptr %8, align 8, !tbaa !81
  %44 = getelementptr inbounds i64, ptr %42, i64 %41
  store i64 %34, ptr %44, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !19
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !99

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #50
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #37
  %11 = icmp eq ptr %10, null
  br i1 %11, label %34, label %27

12:                                               ; preds = %7
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %34, label %15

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
  br i1 %26, label %34, label %17, !llvm.loop !100

27:                                               ; preds = %9, %27
  %28 = phi ptr [ %32, %27 ], [ %10, %9 ]
  %29 = phi i64 [ %30, %27 ], [ 1, %9 ]
  %30 = add nuw nsw i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %4
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #37
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %27, !llvm.loop !101

34:                                               ; preds = %27, %17, %9, %12
  %35 = phi i64 [ %23, %17 ], [ 1, %12 ], [ 1, %9 ], [ %30, %27 ]
  %36 = icmp ult i64 %35, 9
  %37 = shl i64 %35, 3
  %38 = add i64 %37, 32
  %39 = select i1 %36, i64 %38, i64 32
  %40 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef zeroext true)
  br i1 %36, label %47, label %41

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 24
  store i64 1, ptr %42, align 8, !tbaa !77
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext true)
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !80
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i64 %35, ptr %45, align 8, !tbaa !20
  %46 = add nsw i64 %35, -1
  br label %54

47:                                               ; preds = %34
  %48 = getelementptr inbounds nuw i8, ptr %40, i64 32
  store i64 0, ptr %40, align 8, !tbaa !20
  %49 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i64 %35, ptr %49, align 8, !tbaa !20
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr %48, ptr %50, align 8, !tbaa !80
  %51 = getelementptr inbounds nuw i8, ptr %40, i64 24
  store i64 1, ptr %51, align 8, !tbaa !20
  %52 = add nsw i64 %35, -1
  %53 = icmp eq i64 %52, 0
  br i1 %53, label %89, label %54

54:                                               ; preds = %41, %47
  %55 = phi i64 [ %46, %41 ], [ %52, %47 ]
  %56 = phi ptr [ %44, %41 ], [ %50, %47 ]
  %57 = getelementptr inbounds nuw i8, ptr %40, i64 8
  br label %58

58:                                               ; preds = %54, %81
  %59 = phi i64 [ %55, %54 ], [ %87, %81 ]
  %60 = phi ptr [ %0, %54 ], [ %86, %81 ]
  br i1 %8, label %61, label %65

61:                                               ; preds = %58
  %62 = load i8, ptr %1, align 1, !tbaa !19
  %63 = sext i8 %62 to i32
  %64 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %60, i32 noundef %63) #37
  br label %67

65:                                               ; preds = %58
  %66 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %60, ptr noundef nonnull dereferenceable(1) %1) #37
  br label %67

67:                                               ; preds = %65, %61
  %68 = phi ptr [ %64, %61 ], [ %66, %65 ]
  %69 = ptrtoint ptr %68 to i64
  %70 = ptrtoint ptr %60 to i64
  %71 = sub i64 %69, %70
  %72 = add i64 %71, 1
  %73 = tail call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %73, ptr noundef nonnull readonly align 1 %60, i64 noundef %71, i1 noundef false) #37
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  store i8 0, ptr %74, align 1, !tbaa !19
  %75 = ptrtoint ptr %73 to i64
  %76 = load i64, ptr %40, align 8, !tbaa !81
  %77 = load i64, ptr %57, align 8, !tbaa !83
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %67
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %80 = load i64, ptr %40, align 8, !tbaa !81
  br label %81

81:                                               ; preds = %67, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %67 ]
  %83 = load ptr, ptr %56, align 8, !tbaa !82
  %84 = add nsw i64 %82, 1
  store i64 %84, ptr %40, align 8, !tbaa !81
  %85 = getelementptr inbounds i64, ptr %83, i64 %82
  store i64 %75, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds nuw i8, ptr %68, i64 %4
  %87 = add nsw i64 %59, -1
  %88 = icmp eq i64 %87, 0
  br i1 %88, label %89, label %58, !llvm.loop !102

89:                                               ; preds = %81, %47
  %90 = phi ptr [ %50, %47 ], [ %56, %81 ]
  %91 = phi ptr [ %0, %47 ], [ %86, %81 ]
  %92 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %91) #37
  %93 = add i64 %92, 1
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %93, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %94, ptr noundef nonnull readonly align 1 %91, i64 noundef %92, i1 noundef false) #37
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 %92
  store i8 0, ptr %95, align 1, !tbaa !19
  %96 = load i64, ptr %40, align 8, !tbaa !81
  %97 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !83
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %89
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %101 = load i64, ptr %40, align 8, !tbaa !81
  br label %102

102:                                              ; preds = %89, %100
  %103 = phi i64 [ %101, %100 ], [ %96, %89 ]
  %104 = ptrtoint ptr %94 to i64
  %105 = load ptr, ptr %90, align 8, !tbaa !82
  %106 = add nsw i64 %103, 1
  store i64 %106, ptr %40, align 8, !tbaa !81
  %107 = getelementptr inbounds i64, ptr %105, i64 %103
  store i64 %104, ptr %107, align 8, !tbaa !20
  ret ptr %40
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !77
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !20
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %48, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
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
  br label %9, !llvm.loop !103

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
  br label %18, !llvm.loop !104

24:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  %25 = icmp ugt ptr %20, %11
  br i1 %25, label %26, label %45

26:                                               ; preds = %24
  %27 = ptrtoint ptr %20 to i64
  %28 = ptrtoint ptr %11 to i64
  %29 = sub i64 %27, %28
  %30 = add i64 %29, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %31, ptr noundef nonnull readonly align 1 %11, i64 noundef %29, i1 noundef false) #37
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  store i8 0, ptr %32, align 1, !tbaa !19
  %33 = ptrtoint ptr %31 to i64
  %34 = load i64, ptr %2, align 8, !tbaa !81
  %35 = load i64, ptr %4, align 8, !tbaa !83
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %2, align 8, !tbaa !81
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %8, align 8, !tbaa !82
  %42 = add nsw i64 %40, 1
  store i64 %42, ptr %2, align 8, !tbaa !81
  %43 = getelementptr inbounds i64, ptr %41, i64 %40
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
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !77
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !20
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %43, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
  br label %9

9:                                                ; preds = %7, %31
  %10 = phi ptr [ %0, %7 ], [ %40, %31 ]
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.6)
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %23, ptr noundef nonnull readonly align 1 %10, i64 noundef %21, i1 noundef false) #37
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %24, align 1, !tbaa !19
  %25 = ptrtoint ptr %23 to i64
  %26 = load i64, ptr %2, align 8, !tbaa !81
  %27 = load i64, ptr %4, align 8, !tbaa !83
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %2, align 8, !tbaa !81
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !82
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %2, align 8, !tbaa !81
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !105

43:                                               ; preds = %31, %1
  ret ptr %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_wrap(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #50
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !77
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = load i64, ptr %7, align 8, !tbaa !81
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %87

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %18

16:                                               ; preds = %68
  %17 = icmp eq ptr %70, null
  br i1 %17, label %87, label %74

18:                                               ; preds = %13, %68
  %19 = phi ptr [ null, %13 ], [ %70, %68 ]
  %20 = phi i64 [ 0, %13 ], [ %69, %68 ]
  %21 = phi i64 [ 0, %13 ], [ %71, %68 ]
  %22 = load ptr, ptr %14, align 8, !tbaa !82
  %23 = getelementptr inbounds nuw i64, ptr %22, i64 %21
  %24 = load i64, ptr %23, align 8, !tbaa !20
  %25 = inttoptr i64 %24 to ptr
  %26 = load i8, ptr %25, align 1, !tbaa !19
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %38, label %28

28:                                               ; preds = %18, %28
  %29 = phi i8 [ %36, %28 ], [ %26, %18 ]
  %30 = phi i64 [ %34, %28 ], [ 0, %18 ]
  %31 = phi ptr [ %35, %28 ], [ %25, %18 ]
  %32 = icmp sgt i8 %29, -65
  %33 = zext i1 %32 to i64
  %34 = add nuw nsw i64 %30, %33
  %35 = getelementptr inbounds nuw i8, ptr %31, i64 1
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = icmp eq i8 %36, 0
  br i1 %37, label %38, label %28, !llvm.loop !64

38:                                               ; preds = %28, %18
  %39 = phi i64 [ 0, %18 ], [ %34, %28 ]
  %40 = icmp eq ptr %19, null
  br i1 %40, label %68, label %41

41:                                               ; preds = %38
  %42 = add i64 %20, 1
  %43 = add i64 %42, %39
  %44 = icmp sgt i64 %43, %1
  br i1 %44, label %56, label %45

45:                                               ; preds = %41
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #37
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %48, ptr noundef nonnull readonly align 1 %19, i64 noundef %46, i1 noundef false) #37
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #37
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #37
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %54, ptr noundef nonnull readonly align 1 %48, i64 noundef %50, i1 noundef false) #37
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %50
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %55, ptr noundef nonnull readonly align 1 %25, i64 noundef %52, i1 noundef false) #37
  br label %68

56:                                               ; preds = %41
  %57 = ptrtoint ptr %19 to i64
  %58 = load i64, ptr %8, align 8, !tbaa !81
  %59 = load i64, ptr %10, align 8, !tbaa !83
  %60 = icmp eq i64 %58, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %56
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %62 = load i64, ptr %8, align 8, !tbaa !81
  br label %63

63:                                               ; preds = %56, %61
  %64 = phi i64 [ %62, %61 ], [ %58, %56 ]
  %65 = load ptr, ptr %15, align 8, !tbaa !82
  %66 = add nsw i64 %64, 1
  store i64 %66, ptr %8, align 8, !tbaa !81
  %67 = getelementptr inbounds i64, ptr %65, i64 %64
  store i64 %57, ptr %67, align 8, !tbaa !20
  br label %68

68:                                               ; preds = %63, %38, %45
  %69 = phi i64 [ %43, %45 ], [ %39, %38 ], [ %39, %63 ]
  %70 = phi ptr [ %54, %45 ], [ %25, %38 ], [ %25, %63 ]
  %71 = add nuw nsw i64 %21, 1
  %72 = load i64, ptr %7, align 8, !tbaa !81
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %18, label %16, !llvm.loop !106

74:                                               ; preds = %16
  %75 = ptrtoint ptr %70 to i64
  %76 = load i64, ptr %8, align 8, !tbaa !81
  %77 = load i64, ptr %10, align 8, !tbaa !83
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %80 = load i64, ptr %8, align 8, !tbaa !81
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !82
  %85 = add nsw i64 %82, 1
  store i64 %85, ptr %8, align 8, !tbaa !81
  %86 = getelementptr inbounds i64, ptr %84, i64 %82
  store i64 %75, ptr %86, align 8, !tbaa !20
  br label %87

87:                                               ; preds = %6, %81, %16
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !77
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !20
  %5 = load i8, ptr %0, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %88, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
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
  br label %9, !llvm.loop !107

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
  br label %32, !llvm.loop !108

65:                                               ; preds = %45
  br i1 %47, label %66, label %85

66:                                               ; preds = %55, %65
  %67 = ptrtoint ptr %34 to i64
  %68 = ptrtoint ptr %31 to i64
  %69 = sub i64 %67, %68
  %70 = add i64 %69, 1
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %31, i64 noundef %69, i1 noundef false) #37
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %2, align 8, !tbaa !81
  %75 = load i64, ptr %4, align 8, !tbaa !83
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %2, align 8, !tbaa !81
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %8, align 8, !tbaa !82
  %82 = add nsw i64 %80, 1
  store i64 %82, ptr %2, align 8, !tbaa !81
  %83 = getelementptr inbounds i64, ptr %81, i64 %80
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
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %0, ptr %4, align 8, !tbaa !109
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !113
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !109
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %20, label %6

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %6, %10
  %11 = phi i8 [ %18, %10 ], [ %8, %6 ]
  %12 = phi ptr [ %17, %10 ], [ %7, %6 ]
  %13 = phi i64 [ %16, %10 ], [ -3750763034362895579, %6 ]
  %14 = zext i8 %11 to i64
  %15 = xor i64 %13, %14
  %16 = mul i64 %15, 1099511628211
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %18 = load i8, ptr %17, align 1, !tbaa !19
  %19 = icmp eq i8 %18, 0
  br i1 %19, label %22, label %10, !llvm.loop !114

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !115
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %72, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !116
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !117
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %72, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !118
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = sext i32 %46 to i64
  %49 = getelementptr %struct.Entry, ptr %43, i64 %48
  %50 = getelementptr i8, ptr %49, i64 -8
  %51 = load i64, ptr %50, align 8, !tbaa !119
  %52 = icmp eq i64 %51, %27
  br i1 %52, label %53, label %62

53:                                               ; preds = %45
  %54 = getelementptr i8, ptr %49, i64 -24
  %55 = load i64, ptr %54, align 8, !tbaa !121
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %53
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #37
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %68, label %62

62:                                               ; preds = %58, %57, %45
  %63 = add i64 %47, 1
  %64 = and i64 %63, %36
  %65 = getelementptr inbounds nuw i32, ptr %33, i64 %64
  %66 = load i32, ptr %65, align 4, !tbaa !6
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %72, label %45

68:                                               ; preds = %53, %58
  %69 = icmp sgt i32 %46, 0
  br i1 %69, label %70, label %72

70:                                               ; preds = %68
  %71 = getelementptr i8, ptr %49, i64 -16
  br label %175

72:                                               ; preds = %62, %30, %22, %68
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !122
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !123
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %83, label %78

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !118
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %82 = load ptr, ptr %81, align 8, !tbaa !116
  br label %146

83:                                               ; preds = %72
  %84 = shl nsw i64 %28, 1
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 8, %83 ], [ %88, %85 ]
  %87 = icmp slt i64 %86, %84
  %88 = shl i64 %86, 1
  br i1 %87, label %85, label %89, !llvm.loop !124

89:                                               ; preds = %85
  %90 = mul i64 %86, 24
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %92 = load i64, ptr %91, align 8, !tbaa !113
  %93 = icmp ne i64 %92, 0
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef zeroext %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !118
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef zeroext false)
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %98, i8 noundef 0, i64 noundef %97, i1 noundef false) #37
  %99 = load i64, ptr %73, align 8, !tbaa !122
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %110, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !118
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !116
  store i64 %86, ptr %75, align 8, !tbaa !123
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !117
  store i64 0, ptr %73, align 8, !tbaa !122
  br label %146

104:                                              ; preds = %122
  store ptr %94, ptr %95, align 8, !tbaa !118
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !116
  store i64 %86, ptr %75, align 8, !tbaa !123
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !117
  store i64 %124, ptr %73, align 8, !tbaa !122
  %107 = icmp sgt i64 %124, 0
  br i1 %107, label %108, label %146

108:                                              ; preds = %104
  %109 = add nsw i64 %88, -1
  br label %127

110:                                              ; preds = %89, %122
  %111 = phi i64 [ %123, %122 ], [ %99, %89 ]
  %112 = phi i64 [ %125, %122 ], [ 0, %89 ]
  %113 = phi i64 [ %124, %122 ], [ 0, %89 ]
  %114 = getelementptr inbounds nuw %struct.Entry, ptr %96, i64 %112
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 16
  %116 = load i64, ptr %115, align 8, !tbaa !119
  %117 = icmp eq i64 %116, 0
  br i1 %117, label %122, label %118

118:                                              ; preds = %110
  %119 = add nsw i64 %113, 1
  %120 = getelementptr inbounds %struct.Entry, ptr %94, i64 %113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %120, ptr noundef nonnull align 8 dereferenceable(24) %114, i64 24, i1 false), !tbaa.struct !125
  %121 = load i64, ptr %73, align 8, !tbaa !122
  br label %122

122:                                              ; preds = %118, %110
  %123 = phi i64 [ %121, %118 ], [ %111, %110 ]
  %124 = phi i64 [ %119, %118 ], [ %113, %110 ]
  %125 = add nuw nsw i64 %112, 1
  %126 = icmp slt i64 %125, %123
  br i1 %126, label %110, label %104, !llvm.loop !126

127:                                              ; preds = %140, %108
  %128 = phi i64 [ 0, %108 ], [ %144, %140 ]
  %129 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %128
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 16
  %131 = load i64, ptr %130, align 8, !tbaa !119
  %132 = lshr i64 %131, 1
  br label %133

133:                                              ; preds = %133, %127
  %134 = phi i64 [ %132, %127 ], [ %139, %133 ]
  %135 = and i64 %134, %109
  %136 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %137 = load i32, ptr %136, align 4, !tbaa !6
  %138 = icmp eq i32 %137, 0
  %139 = add i64 %134, 1
  br i1 %138, label %140, label %133, !llvm.loop !127

140:                                              ; preds = %133
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %142 = trunc i64 %128 to i32
  %143 = add i32 %142, 1
  store i32 %143, ptr %141, align 4, !tbaa !6
  %144 = add nuw nsw i64 %128, 1
  %145 = icmp eq i64 %144, %124
  br i1 %145, label %146, label %127, !llvm.loop !128

146:                                              ; preds = %140, %78, %104, %101
  %147 = phi ptr [ %82, %78 ], [ %98, %101 ], [ %98, %104 ], [ %98, %140 ]
  %148 = phi i64 [ %74, %78 ], [ 0, %101 ], [ %124, %104 ], [ %124, %140 ]
  %149 = phi ptr [ %80, %78 ], [ %94, %101 ], [ %94, %104 ], [ %94, %140 ]
  %150 = getelementptr inbounds %struct.Entry, ptr %149, i64 %148
  store i64 %1, ptr %150, align 8, !tbaa !20
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 8
  store i64 0, ptr %151, align 8, !tbaa !20
  %152 = getelementptr inbounds nuw i8, ptr %150, i64 16
  store i64 %27, ptr %152, align 8, !tbaa !20
  %153 = load i64, ptr %73, align 8, !tbaa !122
  %154 = add nsw i64 %153, 1
  store i64 %154, ptr %73, align 8, !tbaa !122
  %155 = getelementptr inbounds %struct.Entry, ptr %149, i64 %153
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load i64, ptr %156, align 8, !tbaa !119
  %158 = lshr i64 %157, 1
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %160 = load i64, ptr %159, align 8, !tbaa !117
  %161 = add nsw i64 %160, -1
  br label %162

162:                                              ; preds = %162, %146
  %163 = phi i64 [ %158, %146 ], [ %168, %162 ]
  %164 = and i64 %163, %161
  %165 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %166 = load i32, ptr %165, align 4, !tbaa !6
  %167 = icmp eq i32 %166, 0
  %168 = add i64 %163, 1
  br i1 %167, label %169, label %162, !llvm.loop !127

169:                                              ; preds = %162
  %170 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %171 = trunc i64 %153 to i32
  %172 = add i32 %171, 1
  store i32 %172, ptr %170, align 4, !tbaa !6
  %173 = load i64, ptr %0, align 8, !tbaa !115
  %174 = add nsw i64 %173, 1
  store i64 %174, ptr %0, align 8, !tbaa !115
  br label %175

175:                                              ; preds = %169, %70
  %176 = phi ptr [ %71, %70 ], [ %151, %169 ]
  ret ptr %176
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_list(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %5 = load i64, ptr %4, align 8, !tbaa !20
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %13

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %2, ptr %9, align 8, !tbaa !77
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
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
  br i1 %7, label %8, label %14

8:                                                ; preds = %4
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 48
  store i64 %2, ptr %10, align 8, !tbaa !109
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 56
  store i64 %3, ptr %11, align 8, !tbaa !113
  %12 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %13 = ptrtoint ptr %9 to i64
  store i64 %13, ptr %12, align 8, !tbaa !20
  br label %14

14:                                               ; preds = %8, %4
  %15 = phi i64 [ %6, %4 ], [ %13, %8 ]
  %16 = inttoptr i64 %15 to ptr
  ret ptr %16
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #24 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %58, label %4

4:                                                ; preds = %2
  %5 = load i8, ptr %1, align 1, !tbaa !19
  switch i8 %5, label %58 [
    i8 91, label %6
    i8 123, label %23
  ]

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !19
  switch i8 %8, label %58 [
    i8 91, label %9
    i8 123, label %9
  ]

9:                                                ; preds = %6, %6
  %10 = load i64, ptr %0, align 8, !tbaa !81
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %58

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %14

14:                                               ; preds = %12, %14
  %15 = phi i64 [ 0, %12 ], [ %20, %14 ]
  %16 = load ptr, ptr %13, align 8, !tbaa !82
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = inttoptr i64 %18 to ptr
  tail call void @rt_text_keys(ptr noundef %19, ptr noundef nonnull %7)
  %20 = add nuw nsw i64 %15, 1
  %21 = load i64, ptr %0, align 8, !tbaa !81
  %22 = icmp slt i64 %20, %21
  br i1 %22, label %14, label %58, !llvm.loop !129

23:                                               ; preds = %4
  %24 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.19, i64 noundef 6) #37
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %31

26:                                               ; preds = %23
  %27 = load i64, ptr %0, align 8, !tbaa !115
  %28 = icmp eq i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store i64 1, ptr %30, align 8, !tbaa !109
  br label %31

31:                                               ; preds = %29, %26, %23
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #37
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 2
  %34 = load i8, ptr %33, align 1, !tbaa !19
  switch i8 %34, label %58 [
    i8 91, label %35
    i8 123, label %35
  ]

35:                                               ; preds = %31, %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !122
  %38 = icmp sgt i64 %37, 0
  br i1 %38, label %39, label %58

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %41

41:                                               ; preds = %39, %54
  %42 = phi i64 [ %37, %39 ], [ %55, %54 ]
  %43 = phi i64 [ 0, %39 ], [ %56, %54 ]
  %44 = load ptr, ptr %40, align 8, !tbaa !118
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %43
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load i64, ptr %46, align 8, !tbaa !119
  %48 = icmp eq i64 %47, 0
  br i1 %48, label %54, label %49

49:                                               ; preds = %41
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !130
  %52 = inttoptr i64 %51 to ptr
  tail call void @rt_text_keys(ptr noundef %52, ptr noundef nonnull %33)
  %53 = load i64, ptr %36, align 8, !tbaa !122
  br label %54

54:                                               ; preds = %41, %49
  %55 = phi i64 [ %42, %41 ], [ %53, %49 ]
  %56 = add nuw nsw i64 %43, 1
  %57 = icmp slt i64 %56, %55
  br i1 %57, label %41, label %58, !llvm.loop !131

58:                                               ; preds = %54, %14, %35, %9, %31, %4, %6, %2
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !20
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !109
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %20, label %6

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %6, %10
  %11 = phi i8 [ %18, %10 ], [ %8, %6 ]
  %12 = phi ptr [ %17, %10 ], [ %7, %6 ]
  %13 = phi i64 [ %16, %10 ], [ -3750763034362895579, %6 ]
  %14 = zext i8 %11 to i64
  %15 = xor i64 %13, %14
  %16 = mul i64 %15, 1099511628211
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 1
  %18 = load i8, ptr %17, align 1, !tbaa !19
  %19 = icmp eq i8 %18, 0
  br i1 %19, label %22, label %10, !llvm.loop !114

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !115
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %68, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !116
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !117
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %68, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !118
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = add nsw i32 %46, -1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.Entry, ptr %43, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load i64, ptr %51, align 8, !tbaa !119
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %54, label %62

54:                                               ; preds = %45
  %55 = load i64, ptr %50, align 8, !tbaa !121
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %54
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #37
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %68, label %62

62:                                               ; preds = %58, %57, %45
  %63 = add i64 %47, 1
  %64 = and i64 %63, %36
  %65 = getelementptr inbounds nuw i32, ptr %33, i64 %64
  %66 = load i32, ptr %65, align 4, !tbaa !6
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %68, label %45

68:                                               ; preds = %54, %58, %62, %22, %30
  %69 = phi i64 [ -1, %22 ], [ -1, %30 ], [ %49, %54 ], [ %49, %58 ], [ -1, %62 ]
  ret i64 %69
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_map_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %6, label %20

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %8 = load i64, ptr %7, align 8, !tbaa !109
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %14, label %10

10:                                               ; preds = %6
  %11 = inttoptr i64 %1 to ptr
  %12 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %11)
  %13 = tail call ptr @rt_join(ptr noundef %12, ptr noundef nonnull @.str.2)
  br label %16

14:                                               ; preds = %6
  %15 = tail call ptr @rt_int_text(i64 noundef %1)
  br label %16

16:                                               ; preds = %14, %10
  %17 = phi ptr [ %13, %10 ], [ %15, %14 ]
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.20, ptr noundef %17)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.21)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #50
  unreachable

20:                                               ; preds = %3
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load ptr, ptr %21, align 8, !tbaa !118
  %23 = getelementptr inbounds nuw %struct.Entry, ptr %22, i64 %4
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !130
  ret i64 %25
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !118
  %9 = getelementptr inbounds nuw %struct.Entry, ptr %8, i64 %4
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !130
  br label %12

12:                                               ; preds = %3, %6
  %13 = phi i64 [ %11, %6 ], [ %2, %3 ]
  ret i64 %13
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %4 = icmp slt i64 %3, 0
  br i1 %4, label %11, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !118
  %8 = getelementptr inbounds nuw %struct.Entry, ptr %7, i64 %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %9 = load i64, ptr %0, align 8, !tbaa !115
  %10 = add nsw i64 %9, -1
  store i64 %10, ptr %0, align 8, !tbaa !115
  br label %11

11:                                               ; preds = %2, %5
  %12 = phi i64 [ 1, %5 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #26

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !109
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %5 = load i64, ptr %4, align 8, !tbaa !113
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 48
  store i64 %3, ptr %7, align 8, !tbaa !109
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 56
  store i64 %5, ptr %8, align 8, !tbaa !113
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !122
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %15

14:                                               ; preds = %29, %1
  ret ptr %6

15:                                               ; preds = %12, %29
  %16 = phi i64 [ %10, %12 ], [ %30, %29 ]
  %17 = phi i64 [ 0, %12 ], [ %31, %29 ]
  %18 = load ptr, ptr %13, align 8, !tbaa !118
  %19 = getelementptr inbounds nuw %struct.Entry, ptr %18, i64 %17
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !119
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %29, label %23

23:                                               ; preds = %15
  %24 = load i64, ptr %19, align 8, !tbaa !121
  %25 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !130
  %27 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %24)
  store i64 %26, ptr %27, align 8, !tbaa !20
  %28 = load i64, ptr %9, align 8, !tbaa !122
  br label %29

29:                                               ; preds = %15, %23
  %30 = phi i64 [ %16, %15 ], [ %28, %23 ]
  %31 = add nuw nsw i64 %17, 1
  %32 = icmp slt i64 %31, %30
  br i1 %32, label %15, label %14, !llvm.loop !132
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !115
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !122
  %5 = icmp slt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !118
  br label %9

9:                                                ; preds = %6, %15
  %10 = phi i64 [ %1, %6 ], [ %16, %15 ]
  %11 = getelementptr inbounds %struct.Entry, ptr %8, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !119
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %9
  %16 = add i64 %10, 1
  %17 = icmp eq i64 %16, %4
  br i1 %17, label %18, label %9, !llvm.loop !133

18:                                               ; preds = %9, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %10, %9 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !118
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !121
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !118
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !130
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !115
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !109
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !77
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !80
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !122
  %31 = icmp sgt i64 %30, 0
  br i1 %31, label %32, label %51

32:                                               ; preds = %25
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %35 = getelementptr inbounds nuw i8, ptr %10, i64 16
  br label %36

36:                                               ; preds = %32, %59
  %37 = phi i64 [ %30, %32 ], [ %65, %59 ]
  %38 = phi i64 [ 0, %32 ], [ %64, %59 ]
  %39 = load ptr, ptr %33, align 8, !tbaa !118
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !119
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !133

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %59, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = load i64, ptr %42, align 8, !tbaa !121
  %54 = load i64, ptr %10, align 8, !tbaa !81
  %55 = load i64, ptr %34, align 8, !tbaa !83
  %56 = icmp eq i64 %54, %55
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %58 = load i64, ptr %10, align 8, !tbaa !81
  br label %59

59:                                               ; preds = %52, %57
  %60 = phi i64 [ %58, %57 ], [ %54, %52 ]
  %61 = load ptr, ptr %35, align 8, !tbaa !82
  %62 = add nsw i64 %60, 1
  store i64 %62, ptr %10, align 8, !tbaa !81
  %63 = getelementptr inbounds i64, ptr %61, i64 %60
  store i64 %53, ptr %63, align 8, !tbaa !20
  %64 = add nuw nsw i64 %41, 1
  %65 = load i64, ptr %29, align 8, !tbaa !122
  %66 = icmp slt i64 %64, %65
  br i1 %66, label %36, label %51, !llvm.loop !134
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !115
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %4 = load i64, ptr %3, align 8, !tbaa !113
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !77
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !80
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !122
  %31 = icmp sgt i64 %30, 0
  br i1 %31, label %32, label %51

32:                                               ; preds = %25
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %35 = getelementptr inbounds nuw i8, ptr %10, i64 16
  br label %36

36:                                               ; preds = %32, %60
  %37 = phi i64 [ %30, %32 ], [ %66, %60 ]
  %38 = phi i64 [ 0, %32 ], [ %65, %60 ]
  %39 = load ptr, ptr %33, align 8, !tbaa !118
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !119
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !133

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %60, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !130
  %55 = load i64, ptr %10, align 8, !tbaa !81
  %56 = load i64, ptr %34, align 8, !tbaa !83
  %57 = icmp eq i64 %55, %56
  br i1 %57, label %58, label %60

58:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %59 = load i64, ptr %10, align 8, !tbaa !81
  br label %60

60:                                               ; preds = %52, %58
  %61 = phi i64 [ %59, %58 ], [ %55, %52 ]
  %62 = load ptr, ptr %35, align 8, !tbaa !82
  %63 = add nsw i64 %61, 1
  store i64 %63, ptr %10, align 8, !tbaa !81
  %64 = getelementptr inbounds i64, ptr %62, i64 %61
  store i64 %54, ptr %64, align 8, !tbaa !20
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !122
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !135
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %1, ptr %4, align 8, !tbaa !109
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !113
  %6 = load i64, ptr %0, align 8, !tbaa !81
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %11

10:                                               ; preds = %11, %2
  ret ptr %3

11:                                               ; preds = %8, %11
  %12 = phi i64 [ 0, %8 ], [ %19, %11 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !82
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !20
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !81
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !136
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store i64 %2, ptr %5, align 8, !tbaa !109
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 56
  store i64 1, ptr %6, align 8, !tbaa !113
  %7 = load i64, ptr %1, align 8, !tbaa !81
  %8 = icmp sgt i64 %7, 0
  br i1 %8, label %9, label %13

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %14

13:                                               ; preds = %40, %3
  ret ptr %4

14:                                               ; preds = %9, %40
  %15 = phi i64 [ 0, %9 ], [ %46, %40 ]
  %16 = load ptr, ptr %10, align 8, !tbaa !82
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !20
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !77
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !77
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !20
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !20
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !82
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load i64, ptr %30, align 8, !tbaa !81
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !83
  %37 = icmp eq i64 %34, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %30)
  %39 = load i64, ptr %30, align 8, !tbaa !81
  br label %40

40:                                               ; preds = %28, %38
  %41 = phi i64 [ %39, %38 ], [ %34, %28 ]
  %42 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !82
  %44 = add nsw i64 %41, 1
  store i64 %44, ptr %30, align 8, !tbaa !81
  %45 = getelementptr inbounds i64, ptr %43, i64 %41
  store i64 %33, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %15, 1
  %47 = load i64, ptr %1, align 8, !tbaa !81
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %14, label %13, !llvm.loop !137
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !109
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !77
  %9 = icmp ne i64 %8, 0
  %10 = zext i1 %9 to i64
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i64 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 48
  store i64 %4, ptr %14, align 8, !tbaa !109
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 56
  store i64 %12, ptr %15, align 8, !tbaa !113
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !122
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %38

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %22

22:                                               ; preds = %19, %39
  %23 = phi i64 [ %17, %19 ], [ %47, %39 ]
  %24 = phi i64 [ 0, %19 ], [ %46, %39 ]
  %25 = phi i64 [ 0, %19 ], [ %42, %39 ]
  %26 = load ptr, ptr %20, align 8, !tbaa !118
  br label %27

27:                                               ; preds = %33, %22
  %28 = phi i64 [ %24, %22 ], [ %34, %33 ]
  %29 = getelementptr inbounds %struct.Entry, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8, !tbaa !119
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %27
  %34 = add i64 %28, 1
  %35 = icmp eq i64 %34, %23
  br i1 %35, label %38, label %27, !llvm.loop !133

36:                                               ; preds = %27
  %37 = icmp sgt i64 %28, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %39, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load i64, ptr %29, align 8, !tbaa !121
  %41 = load ptr, ptr %21, align 8, !tbaa !82
  %42 = add nuw nsw i64 %25, 1
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %25
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %28, 1
  %47 = load i64, ptr %16, align 8, !tbaa !122
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %22, label %38, !llvm.loop !138
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_sort(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_map_keys(ptr noundef %0)
  %6 = icmp eq i64 %1, 0
  br i1 %6, label %9, label %7

7:                                                ; preds = %4
  %8 = tail call ptr @rt_map_values(ptr noundef %0)
  br label %9

9:                                                ; preds = %4, %7
  %10 = phi ptr [ %8, %7 ], [ %5, %4 ]
  %11 = or i64 %2, 4
  %12 = select i1 %6, i64 %2, i64 %11
  %13 = tail call ptr @rt_list_sort(ptr noundef %5, ptr noundef %10, i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %15 = load i64, ptr %14, align 8, !tbaa !109
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %17 = load i64, ptr %16, align 8, !tbaa !113
  %18 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 48
  store i64 %15, ptr %19, align 8, !tbaa !109
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 56
  store i64 %17, ptr %20, align 8, !tbaa !113
  %21 = load i64, ptr %13, align 8, !tbaa !81
  %22 = icmp sgt i64 %21, 0
  %23 = icmp sgt i64 %3, 0
  %24 = and i1 %23, %22
  br i1 %24, label %25, label %28

25:                                               ; preds = %9
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %29

28:                                               ; preds = %29, %9
  ret ptr %18

29:                                               ; preds = %25, %29
  %30 = phi i64 [ 0, %25 ], [ %40, %29 ]
  %31 = load ptr, ptr %26, align 8, !tbaa !82
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %30
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load ptr, ptr %27, align 8, !tbaa !118
  %35 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %33)
  %36 = getelementptr inbounds %struct.Entry, ptr %34, i64 %35
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !130
  %39 = tail call ptr @rt_map_place(ptr noundef nonnull %18, i64 noundef %33)
  store i64 %38, ptr %39, align 8, !tbaa !20
  %40 = add nuw nsw i64 %30, 1
  %41 = load i64, ptr %13, align 8, !tbaa !81
  %42 = icmp slt i64 %40, %41
  %43 = icmp slt i64 %40, %3
  %44 = and i1 %43, %42
  br i1 %44, label %29, label %28, !llvm.loop !139
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #37
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !77
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %6, align 8, !tbaa !20
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.9)
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca [20 x i8], align 1
  %5 = alloca [32 x i8], align 1
  %6 = alloca [40 x i8], align 1
  %7 = load i8, ptr %2, align 1, !tbaa !19
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 1
  switch i8 %7, label %535 [
    i8 64, label %9
    i8 91, label %272
    i8 123, label %324
    i8 116, label %466
    i8 102, label %501
    i8 98, label %520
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
  br i1 %24, label %11, label %26, !llvm.loop !140

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = load i64, ptr %0, align 8, !tbaa !81
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !83
  %32 = icmp eq i64 %29, %31
  br i1 %32, label %33, label %35

33:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %34 = load i64, ptr %0, align 8, !tbaa !81
  br label %35

35:                                               ; preds = %28, %33
  %36 = phi i64 [ %34, %33 ], [ %29, %28 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !82
  %39 = add nsw i64 %36, 1
  store i64 %39, ptr %0, align 8, !tbaa !81
  %40 = getelementptr inbounds i64, ptr %38, i64 %36
  store i64 ptrtoint (ptr @.str.71 to i64), ptr %40, align 8, !tbaa !20
  br label %616

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.72) #37
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #37
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.72) #37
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %10, i64 noundef %12, i1 noundef false) #37
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %12
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %0, align 8, !tbaa !81
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !83
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %79 = load i64, ptr %0, align 8, !tbaa !81
  br label %80

80:                                               ; preds = %70, %78
  %81 = phi i64 [ %79, %78 ], [ %74, %70 ]
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !82
  %84 = add nsw i64 %81, 1
  store i64 %84, ptr %0, align 8, !tbaa !81
  %85 = getelementptr inbounds i64, ptr %83, i64 %81
  store i64 %73, ptr %85, align 8, !tbaa !20
  br label %86

86:                                               ; preds = %80, %66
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
  br i1 %112, label %113, label %99, !llvm.loop !141

113:                                              ; preds = %99
  %114 = or <16 x i1> %110, %109
  %115 = bitcast <16 x i1> %114 to i16
  %116 = icmp ne i16 %115, 0
  %117 = icmp eq i64 %96, %90
  br i1 %117, label %143, label %118

118:                                              ; preds = %113
  %119 = icmp eq i64 %95, 0
  br i1 %119, label %140, label %120, !prof !142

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
  br i1 %135, label %136, label %127, !llvm.loop !143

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
  br i1 %157, label %143, label %149, !llvm.loop !144

158:                                              ; preds = %143
  %159 = load i64, ptr %0, align 8, !tbaa !81
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %161 = load i64, ptr %160, align 8, !tbaa !83
  %162 = icmp eq i64 %159, %161
  br i1 %162, label %163, label %165

163:                                              ; preds = %158
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %164 = load i64, ptr %0, align 8, !tbaa !81
  br label %165

165:                                              ; preds = %158, %163
  %166 = phi i64 [ %164, %163 ], [ %159, %158 ]
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !82
  %169 = add nsw i64 %166, 1
  store i64 %169, ptr %0, align 8, !tbaa !81
  %170 = getelementptr inbounds i64, ptr %168, i64 %166
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %170, align 8, !tbaa !20
  br label %616

171:                                              ; preds = %143
  %172 = add nsw i32 %87, 1
  store i32 %172, ptr @model_depth, align 4, !tbaa !6
  %173 = sext i32 %87 to i64
  %174 = getelementptr inbounds i64, ptr @model_stack, i64 %173
  store i64 %1, ptr %174, align 8, !tbaa !20
  %175 = load i64, ptr %0, align 8, !tbaa !81
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %177 = load i64, ptr %176, align 8, !tbaa !83
  %178 = icmp eq i64 %175, %177
  br i1 %178, label %179, label %181

179:                                              ; preds = %171
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %180 = load i64, ptr %0, align 8, !tbaa !81
  br label %181

181:                                              ; preds = %171, %179
  %182 = phi i64 [ %180, %179 ], [ %175, %171 ]
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !82
  %185 = add nsw i64 %182, 1
  store i64 %185, ptr %0, align 8, !tbaa !81
  %186 = getelementptr inbounds i64, ptr %184, i64 %182
  store i64 ptrtoint (ptr @.str.74 to i64), ptr %186, align 8, !tbaa !20
  %187 = getelementptr inbounds nuw i8, ptr %61, i64 3
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 %12
  %189 = inttoptr i64 %1 to ptr
  br label %190

190:                                              ; preds = %265, %181
  %191 = phi ptr [ %188, %181 ], [ %270, %265 ]
  %192 = phi i64 [ 0, %181 ], [ %271, %265 ]
  %193 = load i8, ptr %191, align 1, !tbaa !19
  switch i8 %193, label %207 [
    i8 0, label %194
    i8 10, label %194
  ]

194:                                              ; preds = %190, %190
  %195 = load i64, ptr %0, align 8, !tbaa !81
  %196 = load i64, ptr %176, align 8, !tbaa !83
  %197 = icmp eq i64 %195, %196
  br i1 %197, label %198, label %200

198:                                              ; preds = %194
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %199 = load i64, ptr %0, align 8, !tbaa !81
  br label %200

200:                                              ; preds = %194, %198
  %201 = phi i64 [ %199, %198 ], [ %195, %194 ]
  %202 = load ptr, ptr %183, align 8, !tbaa !82
  %203 = add nsw i64 %201, 1
  store i64 %203, ptr %0, align 8, !tbaa !81
  %204 = getelementptr inbounds i64, ptr %202, i64 %201
  store i64 ptrtoint (ptr @.str.75 to i64), ptr %204, align 8, !tbaa !20
  %205 = load i32, ptr @model_depth, align 4, !tbaa !6
  %206 = add nsw i32 %205, -1
  store i32 %206, ptr @model_depth, align 4, !tbaa !6
  br label %616

207:                                              ; preds = %190
  %208 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %191, i32 noundef 9) #37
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
  br label %210, !llvm.loop !145

215:                                              ; preds = %210, %210, %210
  %216 = icmp eq i64 %192, 0
  br i1 %216, label %228, label %217

217:                                              ; preds = %215
  %218 = load i64, ptr %0, align 8, !tbaa !81
  %219 = load i64, ptr %176, align 8, !tbaa !83
  %220 = icmp eq i64 %218, %219
  br i1 %220, label %221, label %223

221:                                              ; preds = %217
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %222 = load i64, ptr %0, align 8, !tbaa !81
  br label %223

223:                                              ; preds = %217, %221
  %224 = phi i64 [ %222, %221 ], [ %218, %217 ]
  %225 = load ptr, ptr %183, align 8, !tbaa !82
  %226 = add nsw i64 %224, 1
  store i64 %226, ptr %0, align 8, !tbaa !81
  %227 = getelementptr inbounds i64, ptr %225, i64 %224
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %227, align 8, !tbaa !20
  br label %228

228:                                              ; preds = %223, %215
  %229 = ptrtoint ptr %208 to i64
  %230 = ptrtoint ptr %191 to i64
  %231 = sub i64 %229, %230
  %232 = add i64 %231, 1
  %233 = tail call fastcc ptr @rt_alloc(i64 noundef %232, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %233, ptr noundef nonnull readonly align 1 %191, i64 noundef %231, i1 noundef false) #37
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 %231
  store i8 0, ptr %234, align 1, !tbaa !19
  %235 = ptrtoint ptr %233 to i64
  %236 = load i64, ptr %0, align 8, !tbaa !81
  %237 = load i64, ptr %176, align 8, !tbaa !83
  %238 = icmp eq i64 %236, %237
  br i1 %238, label %239, label %241

239:                                              ; preds = %228
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %240 = load i64, ptr %0, align 8, !tbaa !81
  br label %241

241:                                              ; preds = %228, %239
  %242 = phi i64 [ %240, %239 ], [ %236, %228 ]
  %243 = load ptr, ptr %183, align 8, !tbaa !82
  %244 = add nsw i64 %242, 1
  store i64 %244, ptr %0, align 8, !tbaa !81
  %245 = getelementptr inbounds i64, ptr %243, i64 %242
  store i64 %235, ptr %245, align 8, !tbaa !20
  %246 = load i64, ptr %0, align 8, !tbaa !81
  %247 = load i64, ptr %176, align 8, !tbaa !83
  %248 = icmp eq i64 %246, %247
  br i1 %248, label %249, label %252

249:                                              ; preds = %241
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %250 = load i64, ptr %0, align 8, !tbaa !81
  %251 = load ptr, ptr %183, align 8, !tbaa !82
  br label %252

252:                                              ; preds = %241, %249
  %253 = phi ptr [ %251, %249 ], [ %243, %241 ]
  %254 = phi i64 [ %250, %249 ], [ %246, %241 ]
  %255 = add nsw i64 %254, 1
  store i64 %255, ptr %0, align 8, !tbaa !81
  %256 = getelementptr inbounds i64, ptr %253, i64 %254
  store i64 ptrtoint (ptr @.str.67 to i64), ptr %256, align 8, !tbaa !20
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
  br label %190, !llvm.loop !146

272:                                              ; preds = %3
  %273 = inttoptr i64 %1 to ptr
  %274 = load i64, ptr %0, align 8, !tbaa !81
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %276 = load i64, ptr %275, align 8, !tbaa !83
  %277 = icmp eq i64 %274, %276
  br i1 %277, label %278, label %280

278:                                              ; preds = %272
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %279 = load i64, ptr %0, align 8, !tbaa !81
  br label %280

280:                                              ; preds = %272, %278
  %281 = phi i64 [ %279, %278 ], [ %274, %272 ]
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !82
  %284 = add nsw i64 %281, 1
  store i64 %284, ptr %0, align 8, !tbaa !81
  %285 = getelementptr inbounds i64, ptr %283, i64 %281
  store i64 ptrtoint (ptr @.str.63 to i64), ptr %285, align 8, !tbaa !20
  %286 = load i64, ptr %273, align 8, !tbaa !81
  %287 = icmp sgt i64 %286, 0
  br i1 %287, label %288, label %295

288:                                              ; preds = %280
  %289 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %290 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %291 = load ptr, ptr %289, align 8, !tbaa !82
  %292 = load i64, ptr %291, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %292, ptr noundef nonnull %290)
  %293 = load i64, ptr %273, align 8, !tbaa !81
  %294 = icmp sgt i64 %293, 1
  br i1 %294, label %306, label %295

295:                                              ; preds = %313, %288, %280
  %296 = load i64, ptr %0, align 8, !tbaa !81
  %297 = load i64, ptr %275, align 8, !tbaa !83
  %298 = icmp eq i64 %296, %297
  br i1 %298, label %299, label %301

299:                                              ; preds = %295
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %300 = load i64, ptr %0, align 8, !tbaa !81
  br label %301

301:                                              ; preds = %295, %299
  %302 = phi i64 [ %300, %299 ], [ %296, %295 ]
  %303 = load ptr, ptr %282, align 8, !tbaa !82
  %304 = add nsw i64 %302, 1
  store i64 %304, ptr %0, align 8, !tbaa !81
  %305 = getelementptr inbounds i64, ptr %303, i64 %302
  store i64 ptrtoint (ptr @.str.65 to i64), ptr %305, align 8, !tbaa !20
  br label %616

306:                                              ; preds = %288, %313
  %307 = phi i64 [ %321, %313 ], [ 1, %288 ]
  %308 = load i64, ptr %0, align 8, !tbaa !81
  %309 = load i64, ptr %275, align 8, !tbaa !83
  %310 = icmp eq i64 %308, %309
  br i1 %310, label %311, label %313

311:                                              ; preds = %306
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %312 = load i64, ptr %0, align 8, !tbaa !81
  br label %313

313:                                              ; preds = %311, %306
  %314 = phi i64 [ %312, %311 ], [ %308, %306 ]
  %315 = load ptr, ptr %282, align 8, !tbaa !82
  %316 = add nsw i64 %314, 1
  store i64 %316, ptr %0, align 8, !tbaa !81
  %317 = getelementptr inbounds i64, ptr %315, i64 %314
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %317, align 8, !tbaa !20
  %318 = load ptr, ptr %289, align 8, !tbaa !82
  %319 = getelementptr inbounds nuw i64, ptr %318, i64 %307
  %320 = load i64, ptr %319, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %320, ptr noundef nonnull %290)
  %321 = add nuw nsw i64 %307, 1
  %322 = load i64, ptr %273, align 8, !tbaa !81
  %323 = icmp slt i64 %321, %322
  br i1 %323, label %306, label %295, !llvm.loop !147

324:                                              ; preds = %3
  %325 = inttoptr i64 %1 to ptr
  %326 = load i64, ptr %0, align 8, !tbaa !81
  %327 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %328 = load i64, ptr %327, align 8, !tbaa !83
  %329 = icmp eq i64 %326, %328
  br i1 %329, label %330, label %332

330:                                              ; preds = %324
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %331 = load i64, ptr %0, align 8, !tbaa !81
  br label %332

332:                                              ; preds = %324, %330
  %333 = phi i64 [ %331, %330 ], [ %326, %324 ]
  %334 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !82
  %336 = add nsw i64 %333, 1
  store i64 %336, ptr %0, align 8, !tbaa !81
  %337 = getelementptr inbounds i64, ptr %335, i64 %333
  store i64 ptrtoint (ptr @.str.66 to i64), ptr %337, align 8, !tbaa !20
  %338 = getelementptr inbounds nuw i8, ptr %325, i64 8
  %339 = load i64, ptr %338, align 8, !tbaa !122
  %340 = icmp sgt i64 %339, 0
  br i1 %340, label %341, label %360

341:                                              ; preds = %332
  %342 = getelementptr inbounds nuw i8, ptr %325, i64 24
  %343 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %344

344:                                              ; preds = %341, %461
  %345 = phi i64 [ %339, %341 ], [ %464, %461 ]
  %346 = phi i64 [ 0, %341 ], [ %463, %461 ]
  %347 = phi i1 [ true, %341 ], [ false, %461 ]
  %348 = load ptr, ptr %342, align 8, !tbaa !118
  br label %349

349:                                              ; preds = %355, %344
  %350 = phi i64 [ %346, %344 ], [ %356, %355 ]
  %351 = getelementptr inbounds %struct.Entry, ptr %348, i64 %350
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 16
  %353 = load i64, ptr %352, align 8, !tbaa !119
  %354 = icmp eq i64 %353, 0
  br i1 %354, label %355, label %358

355:                                              ; preds = %349
  %356 = add i64 %350, 1
  %357 = icmp eq i64 %356, %345
  br i1 %357, label %360, label %349, !llvm.loop !133

358:                                              ; preds = %349
  %359 = icmp sgt i64 %350, -1
  br i1 %359, label %371, label %360

360:                                              ; preds = %358, %461, %355, %332
  %361 = load i64, ptr %0, align 8, !tbaa !81
  %362 = load i64, ptr %327, align 8, !tbaa !83
  %363 = icmp eq i64 %361, %362
  br i1 %363, label %364, label %366

364:                                              ; preds = %360
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %365 = load i64, ptr %0, align 8, !tbaa !81
  br label %366

366:                                              ; preds = %360, %364
  %367 = phi i64 [ %365, %364 ], [ %361, %360 ]
  %368 = load ptr, ptr %334, align 8, !tbaa !82
  %369 = add nsw i64 %367, 1
  store i64 %369, ptr %0, align 8, !tbaa !81
  %370 = getelementptr inbounds i64, ptr %368, i64 %367
  store i64 ptrtoint (ptr @.str.68 to i64), ptr %370, align 8, !tbaa !20
  br label %616

371:                                              ; preds = %358
  br i1 %347, label %385, label %372

372:                                              ; preds = %371
  %373 = load i64, ptr %0, align 8, !tbaa !81
  %374 = load i64, ptr %327, align 8, !tbaa !83
  %375 = icmp eq i64 %373, %374
  br i1 %375, label %376, label %379

376:                                              ; preds = %372
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %377 = load i64, ptr %0, align 8, !tbaa !81
  %378 = load ptr, ptr %342, align 8, !tbaa !118
  br label %379

379:                                              ; preds = %372, %376
  %380 = phi ptr [ %378, %376 ], [ %348, %372 ]
  %381 = phi i64 [ %377, %376 ], [ %373, %372 ]
  %382 = load ptr, ptr %334, align 8, !tbaa !82
  %383 = add nsw i64 %381, 1
  store i64 %383, ptr %0, align 8, !tbaa !81
  %384 = getelementptr inbounds i64, ptr %382, i64 %381
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %384, align 8, !tbaa !20
  br label %385

385:                                              ; preds = %379, %371
  %386 = phi ptr [ %380, %379 ], [ %348, %371 ]
  %387 = getelementptr inbounds nuw %struct.Entry, ptr %386, i64 %350
  %388 = load i64, ptr %387, align 8, !tbaa !121
  %389 = load i8, ptr %343, align 1, !tbaa !19
  %390 = icmp eq i8 %389, 116
  br i1 %390, label %391, label %425

391:                                              ; preds = %385
  %392 = inttoptr i64 %388 to ptr
  %393 = load i8, ptr %392, align 1, !tbaa !19
  %394 = icmp ne i8 %393, 0
  %395 = add i8 %393, -58
  %396 = icmp ult i8 %395, -10
  %397 = and i1 %394, %396
  br i1 %397, label %398, label %425

398:                                              ; preds = %391, %402
  %399 = phi ptr [ %413, %402 ], [ %392, %391 ]
  %400 = load i8, ptr %399, align 1, !tbaa !19
  %401 = icmp eq i8 %400, 0
  br i1 %401, label %414, label %402

402:                                              ; preds = %398
  %403 = icmp eq i8 %400, 95
  %404 = and i8 %400, -33
  %405 = add i8 %404, -65
  %406 = icmp ult i8 %405, 26
  %407 = or i1 %403, %406
  %408 = add i8 %400, -48
  %409 = icmp ult i8 %408, 10
  %410 = or i1 %409, %407
  %411 = icmp slt i8 %400, 0
  %412 = or i1 %411, %410
  %413 = getelementptr inbounds nuw i8, ptr %399, i64 1
  br i1 %412, label %398, label %425, !llvm.loop !148

414:                                              ; preds = %398
  %415 = load i64, ptr %0, align 8, !tbaa !81
  %416 = load i64, ptr %327, align 8, !tbaa !83
  %417 = icmp eq i64 %415, %416
  br i1 %417, label %418, label %420

418:                                              ; preds = %414
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %419 = load i64, ptr %0, align 8, !tbaa !81
  br label %420

420:                                              ; preds = %414, %418
  %421 = phi i64 [ %419, %418 ], [ %415, %414 ]
  %422 = load ptr, ptr %334, align 8, !tbaa !82
  %423 = add nsw i64 %421, 1
  store i64 %423, ptr %0, align 8, !tbaa !81
  %424 = getelementptr inbounds i64, ptr %422, i64 %421
  store i64 %388, ptr %424, align 8, !tbaa !20
  br label %426

425:                                              ; preds = %402, %391, %385
  tail call fastcc void @show(ptr noundef %0, i64 noundef %388, ptr noundef nonnull %343)
  br label %426

426:                                              ; preds = %425, %420
  %427 = load i64, ptr %0, align 8, !tbaa !81
  %428 = load i64, ptr %327, align 8, !tbaa !83
  %429 = icmp eq i64 %427, %428
  br i1 %429, label %430, label %432

430:                                              ; preds = %426
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %431 = load i64, ptr %0, align 8, !tbaa !81
  br label %432

432:                                              ; preds = %426, %430
  %433 = phi i64 [ %431, %430 ], [ %427, %426 ]
  %434 = load ptr, ptr %334, align 8, !tbaa !82
  %435 = add nsw i64 %433, 1
  store i64 %435, ptr %0, align 8, !tbaa !81
  %436 = getelementptr inbounds i64, ptr %434, i64 %433
  store i64 ptrtoint (ptr @.str.67 to i64), ptr %436, align 8, !tbaa !20
  %437 = load ptr, ptr %342, align 8, !tbaa !118
  %438 = getelementptr inbounds nuw %struct.Entry, ptr %437, i64 %350
  %439 = getelementptr inbounds nuw i8, ptr %438, i64 8
  %440 = load i64, ptr %439, align 8, !tbaa !130
  %441 = load i8, ptr %343, align 1, !tbaa !19
  br label %442

442:                                              ; preds = %460, %432
  %443 = phi i8 [ %441, %432 ], [ %455, %460 ]
  %444 = phi ptr [ %343, %432 ], [ %454, %460 ]
  %445 = phi i32 [ 0, %432 ], [ %453, %460 ]
  switch i8 %443, label %448 [
    i8 91, label %446
    i8 123, label %446
  ]

446:                                              ; preds = %442, %442
  %447 = add nsw i32 %445, 1
  br label %448

448:                                              ; preds = %446, %442
  %449 = phi i32 [ %447, %446 ], [ %445, %442 ]
  switch i8 %443, label %452 [
    i8 93, label %450
    i8 125, label %450
  ]

450:                                              ; preds = %448, %448
  %451 = add nsw i32 %449, -1
  br label %452

452:                                              ; preds = %450, %448
  %453 = phi i32 [ %451, %450 ], [ %449, %448 ]
  %454 = getelementptr inbounds nuw i8, ptr %444, i64 1
  %455 = load i8, ptr %454, align 1, !tbaa !19
  %456 = icmp eq i8 %455, 0
  br i1 %456, label %461, label %457

457:                                              ; preds = %452
  %458 = icmp eq i32 %453, 0
  br i1 %458, label %459, label %460

459:                                              ; preds = %457
  switch i8 %455, label %460 [
    i8 58, label %461
    i8 93, label %461
    i8 125, label %461
  ]

460:                                              ; preds = %459, %457
  br label %442

461:                                              ; preds = %452, %459, %459, %459
  %462 = getelementptr inbounds nuw i8, ptr %444, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %440, ptr noundef nonnull %462)
  %463 = add nuw nsw i64 %350, 1
  %464 = load i64, ptr %338, align 8, !tbaa !122
  %465 = icmp slt i64 %463, %464
  br i1 %465, label %344, label %360, !llvm.loop !149

466:                                              ; preds = %3
  %467 = load i64, ptr %0, align 8, !tbaa !81
  %468 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %469 = load i64, ptr %468, align 8, !tbaa !83
  %470 = icmp eq i64 %467, %469
  br i1 %470, label %471, label %473

471:                                              ; preds = %466
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %472 = load i64, ptr %0, align 8, !tbaa !81
  br label %473

473:                                              ; preds = %466, %471
  %474 = phi i64 [ %472, %471 ], [ %467, %466 ]
  %475 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %476 = load ptr, ptr %475, align 8, !tbaa !82
  %477 = add nsw i64 %474, 1
  store i64 %477, ptr %0, align 8, !tbaa !81
  %478 = getelementptr inbounds i64, ptr %476, i64 %474
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %478, align 8, !tbaa !20
  %479 = load i64, ptr %0, align 8, !tbaa !81
  %480 = load i64, ptr %468, align 8, !tbaa !83
  %481 = icmp eq i64 %479, %480
  br i1 %481, label %482, label %485

482:                                              ; preds = %473
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %483 = load i64, ptr %0, align 8, !tbaa !81
  %484 = load ptr, ptr %475, align 8, !tbaa !82
  br label %485

485:                                              ; preds = %473, %482
  %486 = phi ptr [ %484, %482 ], [ %476, %473 ]
  %487 = phi i64 [ %483, %482 ], [ %479, %473 ]
  %488 = add nsw i64 %487, 1
  store i64 %488, ptr %0, align 8, !tbaa !81
  %489 = getelementptr inbounds i64, ptr %486, i64 %487
  store i64 %1, ptr %489, align 8, !tbaa !20
  %490 = load i64, ptr %0, align 8, !tbaa !81
  %491 = load i64, ptr %468, align 8, !tbaa !83
  %492 = icmp eq i64 %490, %491
  br i1 %492, label %493, label %496

493:                                              ; preds = %485
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %494 = load i64, ptr %0, align 8, !tbaa !81
  %495 = load ptr, ptr %475, align 8, !tbaa !82
  br label %496

496:                                              ; preds = %485, %493
  %497 = phi ptr [ %495, %493 ], [ %486, %485 ]
  %498 = phi i64 [ %494, %493 ], [ %490, %485 ]
  %499 = add nsw i64 %498, 1
  store i64 %499, ptr %0, align 8, !tbaa !81
  %500 = getelementptr inbounds i64, ptr %497, i64 %498
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %500, align 8, !tbaa !20
  br label %616

501:                                              ; preds = %3
  %502 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %502)
  %503 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #37
  %504 = add i64 %503, 1
  %505 = call fastcc ptr @rt_alloc(i64 noundef %504, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %505, ptr noundef nonnull readonly align 1 %6, i64 noundef %503, i1 noundef false) #37
  %506 = getelementptr inbounds nuw i8, ptr %505, i64 %503
  store i8 0, ptr %506, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  %507 = ptrtoint ptr %505 to i64
  %508 = load i64, ptr %0, align 8, !tbaa !81
  %509 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %510 = load i64, ptr %509, align 8, !tbaa !83
  %511 = icmp eq i64 %508, %510
  br i1 %511, label %512, label %514

512:                                              ; preds = %501
  call fastcc void @grow(ptr noundef nonnull %0)
  %513 = load i64, ptr %0, align 8, !tbaa !81
  br label %514

514:                                              ; preds = %501, %512
  %515 = phi i64 [ %513, %512 ], [ %508, %501 ]
  %516 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %517 = load ptr, ptr %516, align 8, !tbaa !82
  %518 = add nsw i64 %515, 1
  store i64 %518, ptr %0, align 8, !tbaa !81
  %519 = getelementptr inbounds i64, ptr %517, i64 %515
  store i64 %507, ptr %519, align 8, !tbaa !20
  br label %616

520:                                              ; preds = %3
  %521 = icmp eq i64 %1, 0
  %522 = select i1 %521, i64 ptrtoint (ptr @.str.70 to i64), i64 ptrtoint (ptr @.str.69 to i64)
  %523 = load i64, ptr %0, align 8, !tbaa !81
  %524 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %525 = load i64, ptr %524, align 8, !tbaa !83
  %526 = icmp eq i64 %523, %525
  br i1 %526, label %527, label %529

527:                                              ; preds = %520
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %528 = load i64, ptr %0, align 8, !tbaa !81
  br label %529

529:                                              ; preds = %520, %527
  %530 = phi i64 [ %528, %527 ], [ %523, %520 ]
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %532 = load ptr, ptr %531, align 8, !tbaa !82
  %533 = add nsw i64 %530, 1
  store i64 %533, ptr %0, align 8, !tbaa !81
  %534 = getelementptr inbounds i64, ptr %532, i64 %530
  store i64 %522, ptr %534, align 8, !tbaa !20
  br label %616

535:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %536 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %537

537:                                              ; preds = %537, %535
  %538 = phi i64 [ 0, %535 ], [ %546, %537 ]
  %539 = phi i64 [ %536, %535 ], [ %541, %537 ]
  %540 = freeze i64 %539
  %541 = udiv i64 %540, 10
  %542 = mul i64 %541, 10
  %543 = sub i64 %540, %542
  %544 = trunc nuw nsw i64 %543 to i8
  %545 = or disjoint i8 %544, 48
  %546 = add i64 %538, 1
  %547 = getelementptr inbounds nuw i8, ptr %4, i64 %538
  store i8 %545, ptr %547, align 1, !tbaa !19
  %548 = icmp ult i64 %539, 10
  br i1 %548, label %549, label %537, !llvm.loop !55

549:                                              ; preds = %537
  %550 = icmp slt i64 %1, 0
  br i1 %550, label %551, label %552

551:                                              ; preds = %549
  store i8 45, ptr %5, align 1, !tbaa !19
  br label %552

552:                                              ; preds = %551, %549
  %553 = phi ptr [ %8, %551 ], [ %5, %549 ]
  %554 = phi i64 [ 1, %551 ], [ 0, %549 ]
  %555 = icmp eq i64 %546, 0
  br i1 %555, label %598, label %556

556:                                              ; preds = %552
  %557 = icmp ult i64 %546, 64
  br i1 %557, label %586, label %558

558:                                              ; preds = %556
  %559 = and i64 %546, -64
  %560 = or disjoint i64 %554, %559
  %561 = and i64 %546, 63
  br label %562

562:                                              ; preds = %562, %558
  %563 = phi i64 [ 0, %558 ], [ %582, %562 ]
  %564 = sub i64 %538, %563
  %565 = getelementptr inbounds nuw i8, ptr %4, i64 %564
  %566 = getelementptr inbounds i8, ptr %565, i64 -15
  %567 = getelementptr inbounds i8, ptr %565, i64 -31
  %568 = getelementptr inbounds i8, ptr %565, i64 -47
  %569 = getelementptr inbounds i8, ptr %565, i64 -63
  %570 = load <16 x i8>, ptr %566, align 1, !tbaa !19
  %571 = load <16 x i8>, ptr %567, align 1, !tbaa !19
  %572 = load <16 x i8>, ptr %568, align 1, !tbaa !19
  %573 = load <16 x i8>, ptr %569, align 1, !tbaa !19
  %574 = shufflevector <16 x i8> %570, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %575 = shufflevector <16 x i8> %571, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %576 = shufflevector <16 x i8> %572, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %577 = shufflevector <16 x i8> %573, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %578 = getelementptr inbounds nuw i8, ptr %553, i64 %563
  %579 = getelementptr inbounds nuw i8, ptr %578, i64 16
  %580 = getelementptr inbounds nuw i8, ptr %578, i64 32
  %581 = getelementptr inbounds nuw i8, ptr %578, i64 48
  store <16 x i8> %574, ptr %578, align 1, !tbaa !19
  store <16 x i8> %575, ptr %579, align 1, !tbaa !19
  store <16 x i8> %576, ptr %580, align 1, !tbaa !19
  store <16 x i8> %577, ptr %581, align 1, !tbaa !19
  %582 = add nuw i64 %563, 64
  %583 = icmp eq i64 %582, %559
  br i1 %583, label %584, label %562, !llvm.loop !150

584:                                              ; preds = %562
  %585 = icmp eq i64 %546, %559
  br i1 %585, label %598, label %586

586:                                              ; preds = %556, %584
  %587 = phi i64 [ %554, %556 ], [ %560, %584 ]
  %588 = phi i64 [ %546, %556 ], [ %561, %584 ]
  br label %589

589:                                              ; preds = %586, %589
  %590 = phi i64 [ %595, %589 ], [ %587, %586 ]
  %591 = phi i64 [ %592, %589 ], [ %588, %586 ]
  %592 = add i64 %591, -1
  %593 = getelementptr inbounds nuw i8, ptr %4, i64 %592
  %594 = load i8, ptr %593, align 1, !tbaa !19
  %595 = add i64 %590, 1
  %596 = getelementptr inbounds nuw i8, ptr %5, i64 %590
  store i8 %594, ptr %596, align 1, !tbaa !19
  %597 = icmp eq i64 %592, 0
  br i1 %597, label %598, label %589, !llvm.loop !151

598:                                              ; preds = %589, %584, %552
  %599 = phi i64 [ %554, %552 ], [ %560, %584 ], [ %595, %589 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  %600 = add i64 %599, 1
  %601 = tail call fastcc ptr @rt_alloc(i64 noundef %600, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %601, ptr noundef nonnull readonly align 1 %5, i64 noundef %599, i1 noundef false) #37
  %602 = getelementptr inbounds nuw i8, ptr %601, i64 %599
  store i8 0, ptr %602, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  %603 = ptrtoint ptr %601 to i64
  %604 = load i64, ptr %0, align 8, !tbaa !81
  %605 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %606 = load i64, ptr %605, align 8, !tbaa !83
  %607 = icmp eq i64 %604, %606
  br i1 %607, label %608, label %610

608:                                              ; preds = %598
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %609 = load i64, ptr %0, align 8, !tbaa !81
  br label %610

610:                                              ; preds = %598, %608
  %611 = phi i64 [ %609, %608 ], [ %604, %598 ]
  %612 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %613 = load ptr, ptr %612, align 8, !tbaa !82
  %614 = add nsw i64 %611, 1
  store i64 %614, ptr %0, align 8, !tbaa !81
  %615 = getelementptr inbounds i64, ptr %613, i64 %611
  store i64 %603, ptr %615, align 8, !tbaa !20
  br label %616

616:                                              ; preds = %200, %165, %35, %301, %496, %529, %610, %514, %366
  ret void
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #24 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #37
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !6
  %7 = call fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull captures(none) %3) unnamed_addr #24 {
  %5 = alloca %struct.Pair, align 8
  %6 = alloca %struct.Pair, align 8
  %7 = alloca %struct.Pair, align 8
  %8 = alloca %struct.Pair, align 8
  %9 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %9, label %21 [
    i8 116, label %10
    i8 102, label %17
    i8 64, label %23
    i8 91, label %23
    i8 123, label %23
  ]

10:                                               ; preds = %4
  %11 = icmp eq i64 %0, %1
  br i1 %11, label %209, label %12

12:                                               ; preds = %10
  %13 = inttoptr i64 %0 to ptr
  %14 = inttoptr i64 %1 to ptr
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(1) %14) #37
  %16 = icmp eq i32 %15, 0
  br label %209

17:                                               ; preds = %4
  %18 = bitcast i64 %0 to double
  %19 = bitcast i64 %1 to double
  %20 = fcmp oeq double %18, %19
  br label %209

21:                                               ; preds = %4
  %22 = icmp eq i64 %0, %1
  br label %209

23:                                               ; preds = %4, %4, %4
  %24 = icmp ne i64 %0, 0
  %25 = icmp ne i64 %1, 0
  %26 = and i1 %24, %25
  br i1 %26, label %29, label %27

27:                                               ; preds = %23
  %28 = icmp eq i64 %0, %1
  br label %209

29:                                               ; preds = %23
  %30 = load i64, ptr %3, align 8, !tbaa !152
  %31 = icmp eq i64 %0, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !154
  %35 = icmp eq i64 %1, %34
  br i1 %35, label %209, label %36

36:                                               ; preds = %32, %29
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %38 = load i32, ptr %37, align 8, !tbaa !155
  %39 = add nsw i32 %38, 1
  store i32 %39, ptr %37, align 8, !tbaa !155
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %41 = load i32, ptr %40, align 4, !tbaa !156
  %42 = icmp eq i32 %39, %41
  br i1 %42, label %43, label %46

43:                                               ; preds = %36
  %44 = shl nsw i32 %39, 1
  store i64 %0, ptr %3, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 %1, ptr %45, align 8, !tbaa !20
  store i32 %44, ptr %40, align 4, !tbaa !6
  br label %46

46:                                               ; preds = %43, %36
  %47 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %47, label %146 [
    i8 64, label %48
    i8 91, label %121
  ]

48:                                               ; preds = %46
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !157
  br label %50

50:                                               ; preds = %50, %48
  %51 = phi i64 [ 0, %48 ], [ %64, %50 ]
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = icmp eq i8 %53, 95
  %55 = and i8 %53, -33
  %56 = add i8 %55, -65
  %57 = icmp ult i8 %56, 26
  %58 = or i1 %54, %57
  %59 = add i8 %53, -48
  %60 = icmp ult i8 %59, 10
  %61 = or i1 %60, %58
  %62 = icmp slt i8 %53, 0
  %63 = or i1 %62, %61
  %64 = add i64 %51, 1
  br i1 %63, label %50, label %65, !llvm.loop !158

65:                                               ; preds = %50
  %66 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %67 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %66, ptr noundef nonnull dereferenceable(1) @.str.72) #37
  %68 = icmp eq ptr %67, null
  br i1 %68, label %119, label %69

69:                                               ; preds = %65, %79
  %70 = phi ptr [ %80, %79 ], [ %67, %65 ]
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 2
  %72 = tail call i32 @strncmp(ptr noundef nonnull %71, ptr noundef nonnull %49, i64 noundef %51) #37
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %79

74:                                               ; preds = %69
  %75 = getelementptr i8, ptr %70, i64 %51
  %76 = getelementptr i8, ptr %75, i64 2
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = icmp eq i8 %77, 9
  br i1 %78, label %82, label %79

79:                                               ; preds = %74, %69
  %80 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %71, ptr noundef nonnull dereferenceable(1) @.str.72) #37
  %81 = icmp eq ptr %80, null
  br i1 %81, label %119, label %69, !llvm.loop !159

82:                                               ; preds = %74
  %83 = getelementptr inbounds nuw i8, ptr %70, i64 3
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %51
  %85 = inttoptr i64 %0 to ptr
  %86 = inttoptr i64 %1 to ptr
  br label %87

87:                                               ; preds = %111, %82
  %88 = phi ptr [ %84, %82 ], [ %117, %111 ]
  %89 = phi i64 [ 0, %82 ], [ %118, %111 ]
  %90 = load i8, ptr %88, align 1, !tbaa !19
  switch i8 %90, label %91 [
    i8 0, label %119
    i8 10, label %119
  ]

91:                                               ; preds = %87
  %92 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %88, i32 noundef 9) #37
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 1
  %94 = load i8, ptr %93, align 1, !tbaa !19
  %95 = icmp eq i8 %94, 98
  %96 = getelementptr inbounds nuw i64, ptr %85, i64 %89
  br i1 %95, label %97, label %103

97:                                               ; preds = %91
  %98 = load i8, ptr %96, align 1, !tbaa !19
  %99 = zext i8 %98 to i64
  %100 = getelementptr inbounds nuw i64, ptr %86, i64 %89
  %101 = load i8, ptr %100, align 1, !tbaa !19
  %102 = zext i8 %101 to i64
  br label %107

103:                                              ; preds = %91
  %104 = load i64, ptr %96, align 8, !tbaa !20
  %105 = getelementptr inbounds nuw i64, ptr %86, i64 %89
  %106 = load i64, ptr %105, align 8, !tbaa !20
  br label %107

107:                                              ; preds = %103, %97
  %108 = phi i64 [ %99, %97 ], [ %104, %103 ]
  %109 = phi i64 [ %102, %97 ], [ %106, %103 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !157
  %110 = call fastcc zeroext i1 @same(i64 noundef %108, i64 noundef %109, ptr noundef nonnull %93, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  br i1 %110, label %111, label %119

111:                                              ; preds = %107
  %112 = tail call i64 @strcspn(ptr noundef nonnull %93, ptr noundef nonnull @.str.76)
  %113 = getelementptr inbounds nuw i8, ptr %93, i64 %112
  %114 = load i8, ptr %113, align 1, !tbaa !19
  %115 = icmp eq i8 %114, 9
  %116 = zext i1 %115 to i64
  %117 = getelementptr inbounds nuw i8, ptr %113, i64 %116
  %118 = add nuw nsw i64 %89, 1
  br label %87, !llvm.loop !160

119:                                              ; preds = %79, %87, %87, %107, %65
  %120 = phi i1 [ false, %65 ], [ true, %87 ], [ true, %87 ], [ false, %107 ], [ false, %79 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %209

121:                                              ; preds = %46
  %122 = inttoptr i64 %0 to ptr
  %123 = inttoptr i64 %1 to ptr
  %124 = load i64, ptr %122, align 8, !tbaa !81
  %125 = load i64, ptr %123, align 8, !tbaa !81
  %126 = icmp eq i64 %124, %125
  br i1 %126, label %127, label %209

127:                                              ; preds = %121
  %128 = icmp slt i64 %124, 1
  br i1 %128, label %209, label %129

129:                                              ; preds = %127
  %130 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %131 = getelementptr inbounds nuw i8, ptr %123, i64 16
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %137

133:                                              ; preds = %137
  %134 = add nuw nsw i64 %138, 1
  %135 = load i64, ptr %122, align 8, !tbaa !81
  %136 = icmp slt i64 %134, %135
  br i1 %136, label %137, label %209, !llvm.loop !161

137:                                              ; preds = %129, %133
  %138 = phi i64 [ 0, %129 ], [ %134, %133 ]
  %139 = load ptr, ptr %130, align 8, !tbaa !82
  %140 = getelementptr inbounds nuw i64, ptr %139, i64 %138
  %141 = load i64, ptr %140, align 8, !tbaa !20
  %142 = load ptr, ptr %131, align 8, !tbaa !82
  %143 = getelementptr inbounds nuw i64, ptr %142, i64 %138
  %144 = load i64, ptr %143, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !157
  %145 = call fastcc zeroext i1 @same(i64 noundef %141, i64 noundef %144, ptr noundef nonnull %132, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #37
  br i1 %145, label %133, label %209

146:                                              ; preds = %46
  %147 = inttoptr i64 %0 to ptr
  %148 = inttoptr i64 %1 to ptr
  %149 = load i64, ptr %147, align 8, !tbaa !115
  %150 = load i64, ptr %148, align 8, !tbaa !115
  %151 = icmp eq i64 %149, %150
  br i1 %151, label %152, label %209

152:                                              ; preds = %146
  %153 = getelementptr inbounds nuw i8, ptr %147, i64 8
  %154 = getelementptr inbounds nuw i8, ptr %147, i64 24
  %155 = getelementptr inbounds nuw i8, ptr %148, i64 24
  %156 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %157

157:                                              ; preds = %152, %206
  %158 = phi i64 [ %165, %206 ], [ -1, %152 ]
  %159 = add nsw i64 %158, 1
  %160 = load i64, ptr %153, align 8, !tbaa !122
  %161 = icmp slt i64 %159, %160
  br i1 %161, label %162, label %209

162:                                              ; preds = %157
  %163 = load ptr, ptr %154, align 8, !tbaa !118
  br label %164

164:                                              ; preds = %170, %162
  %165 = phi i64 [ %159, %162 ], [ %171, %170 ]
  %166 = getelementptr inbounds %struct.Entry, ptr %163, i64 %165
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %168 = load i64, ptr %167, align 8, !tbaa !119
  %169 = icmp eq i64 %168, 0
  br i1 %169, label %170, label %173

170:                                              ; preds = %164
  %171 = add i64 %165, 1
  %172 = icmp eq i64 %171, %160
  br i1 %172, label %209, label %164, !llvm.loop !133

173:                                              ; preds = %164
  %174 = icmp slt i64 %165, 0
  br i1 %174, label %209, label %175

175:                                              ; preds = %173
  %176 = load i64, ptr %166, align 8, !tbaa !121
  %177 = tail call i64 @rt_map_find(ptr noundef nonnull %148, i64 noundef %176)
  %178 = icmp slt i64 %177, 0
  br i1 %178, label %209, label %179, !llvm.loop !162

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr %166, i64 8
  %181 = load i64, ptr %180, align 8, !tbaa !130
  %182 = load ptr, ptr %155, align 8, !tbaa !118
  %183 = getelementptr inbounds nuw %struct.Entry, ptr %182, i64 %177
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 8
  %185 = load i64, ptr %184, align 8, !tbaa !130
  %186 = load i8, ptr %156, align 1, !tbaa !19
  br label %187

187:                                              ; preds = %205, %179
  %188 = phi i8 [ %186, %179 ], [ %200, %205 ]
  %189 = phi ptr [ %156, %179 ], [ %199, %205 ]
  %190 = phi i32 [ 0, %179 ], [ %198, %205 ]
  switch i8 %188, label %193 [
    i8 91, label %191
    i8 123, label %191
  ]

191:                                              ; preds = %187, %187
  %192 = add nsw i32 %190, 1
  br label %193

193:                                              ; preds = %191, %187
  %194 = phi i32 [ %192, %191 ], [ %190, %187 ]
  switch i8 %188, label %197 [
    i8 93, label %195
    i8 125, label %195
  ]

195:                                              ; preds = %193, %193
  %196 = add nsw i32 %194, -1
  br label %197

197:                                              ; preds = %195, %193
  %198 = phi i32 [ %196, %195 ], [ %194, %193 ]
  %199 = getelementptr inbounds nuw i8, ptr %189, i64 1
  %200 = load i8, ptr %199, align 1, !tbaa !19
  %201 = icmp eq i8 %200, 0
  br i1 %201, label %206, label %202

202:                                              ; preds = %197
  %203 = icmp eq i32 %198, 0
  br i1 %203, label %204, label %205

204:                                              ; preds = %202
  switch i8 %200, label %205 [
    i8 58, label %206
    i8 93, label %206
    i8 125, label %206
  ]

205:                                              ; preds = %204, %202
  br label %187

206:                                              ; preds = %197, %204, %204, %204
  %207 = getelementptr inbounds nuw i8, ptr %189, i64 3
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !157
  %208 = call fastcc zeroext i1 @same(i64 noundef %181, i64 noundef %185, ptr noundef nonnull %207, ptr dead_on_return noundef %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #37
  br i1 %208, label %157, label %209, !llvm.loop !162

209:                                              ; preds = %137, %133, %157, %173, %175, %206, %170, %127, %146, %121, %32, %10, %12, %119, %27, %21, %17
  %210 = phi i1 [ %28, %27 ], [ %20, %17 ], [ %22, %21 ], [ %16, %12 ], [ %120, %119 ], [ true, %32 ], [ false, %146 ], [ true, %10 ], [ true, %173 ], [ false, %121 ], [ true, %170 ], [ true, %127 ], [ true, %157 ], [ false, %175 ], [ false, %206 ], [ %145, %133 ], [ %145, %137 ]
  ret i1 %210
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #24 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #37
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  %6 = load i64, ptr %0, align 8, !tbaa !81
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %21

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %11

11:                                               ; preds = %8, %17
  %12 = phi i64 [ 0, %8 ], [ %18, %17 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !82
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %10, align 4, !tbaa !6
  %16 = call fastcc zeroext i1 @same(i64 noundef %15, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br i1 %16, label %21, label %17

17:                                               ; preds = %11
  %18 = add nuw nsw i64 %12, 1
  %19 = load i64, ptr %0, align 8, !tbaa !81
  %20 = icmp slt i64 %18, %19
  br i1 %20, label %11, label %21, !llvm.loop !163

21:                                               ; preds = %11, %17, %3
  %22 = phi i64 [ -1, %3 ], [ -1, %17 ], [ %12, %11 ]
  ret i64 %22
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !81
  %4 = add i64 %3, -1
  %5 = icmp ult i64 %4, 8
  %6 = shl i64 %3, 3
  %7 = add i64 %6, 32
  %8 = select i1 %5, i64 %7, i64 32
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef zeroext true)
  br i1 %5, label %10, label %13

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store i64 0, ptr %9, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 %3, ptr %12, align 8, !tbaa !20
  br label %18

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %14, align 8, !tbaa !77
  %15 = icmp eq i64 %3, 0
  br i1 %15, label %23, label %16

16:                                               ; preds = %13
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext true)
  br label %18

18:                                               ; preds = %16, %10
  %19 = phi ptr [ %17, %16 ], [ %11, %10 ]
  %20 = phi i64 [ 8, %16 ], [ 24, %10 ]
  %21 = phi i64 [ %3, %16 ], [ 1, %10 ]
  %22 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store ptr %19, ptr %22, align 8, !tbaa !80
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  %27 = load i64, ptr %0, align 8, !tbaa !81
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %32

31:                                               ; preds = %32, %23
  ret ptr %9

32:                                               ; preds = %29, %32
  %33 = phi i64 [ 0, %29 ], [ %37, %32 ]
  %34 = load ptr, ptr %30, align 8, !tbaa !82
  %35 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !81
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !164
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %2) #37
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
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
  br i1 %17, label %18, label %6, !llvm.loop !55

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
  br i1 %52, label %53, label %31, !llvm.loop !165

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
  br i1 %66, label %67, label %58, !llvm.loop !166

67:                                               ; preds = %58, %53, %21
  %68 = phi i64 [ %23, %21 ], [ %29, %53 ], [ %64, %58 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 %68
  store i8 0, ptr %69, align 1, !tbaa !19
  %70 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %71 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %70) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  %9 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %8) #37
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %4 = call i32 @"\01_fputs"(ptr noundef nonnull %2, ptr noundef %3) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #27 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.22, i32 noundef 0) #50
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #51
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef %0) local_unnamed_addr #28 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #50
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %9 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %8) #37
  %10 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %11 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %10) #37
  tail call void @_Exit(i32 noundef 1) #52
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #37
  %6 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %7 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %6) #37
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_ask(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #53
  %4 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #37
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
  %19 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %18) #54
  %20 = icmp eq ptr %19, null
  br i1 %20, label %26, label %21

21:                                               ; preds = %17, %14
  %22 = phi i64 [ %18, %17 ], [ %10, %14 ]
  %23 = phi ptr [ %19, %17 ], [ %11, %14 ]
  %24 = trunc i32 %13 to i8
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %12
  store i8 %24, ptr %25, align 1, !tbaa !19
  br label %9, !llvm.loop !167

26:                                               ; preds = %17, %2
  tail call fastcc void @out_of_memory() #50
  unreachable

27:                                               ; preds = %9, %9
  %28 = icmp eq i32 %13, -1
  %29 = icmp eq i64 %12, 0
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @rt_fail(ptr noundef nonnull @.str.23, i32 noundef %1) #50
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef nonnull readonly align 1 %11, i64 noundef %41, i1 noundef false) #37
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %41
  store i8 0, ptr %44, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %43
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #29

; Function Attrs: nofree nounwind
declare noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #31

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %6 = tail call ptr @__error() #37
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @__error() #37
  %12 = load i32, ptr %11, align 4, !tbaa !6
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.10) #37
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.24)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  %3 = call i32 @"\01_stat"(ptr noundef %0, ptr noundef nonnull %2) #37
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %7 = load i16, ptr %6, align 4, !tbaa !168
  %8 = and i16 %7, -4096
  %9 = icmp eq i16 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.25) #37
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  ret i64 %18
}

declare i32 @"\01_stat"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.25) #37
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #50
  unreachable

7:                                                ; preds = %2
  %8 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #53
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #54
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !171

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #50
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.27, i64 noundef 3)
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %34, i64 3, i64 0
  br label %36

36:                                               ; preds = %32, %29
  %37 = phi i64 [ 0, %29 ], [ %35, %32 ]
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %37
  %39 = sub i64 %12, %37
  %40 = add i64 %39, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %41, ptr noundef nonnull readonly align 1 %38, i64 noundef %39, i1 noundef false) #37
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %13)
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #37
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.28)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #50
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %5 = call i32 @"\01_stat"(ptr noundef %0, ptr noundef nonnull %4) #37
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %9 = load i16, ptr %8, align 4, !tbaa !168
  %10 = and i16 %9, -4096
  %11 = icmp eq i16 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.25) #37
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %20

17:                                               ; preds = %12
  %18 = call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  %19 = call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !77
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %7, align 8, !tbaa !20
  %8 = load i8, ptr %4, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %103, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %12

12:                                               ; preds = %10, %99
  %13 = phi ptr [ null, %10 ], [ %100, %99 ]
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !77
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !20
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = load i64, ptr %14, align 8, !tbaa !81
  %19 = load i64, ptr %16, align 8, !tbaa !83
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %12
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %22 = load i64, ptr %14, align 8, !tbaa !81
  br label %23

23:                                               ; preds = %12, %21
  %24 = phi i64 [ %22, %21 ], [ %18, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %26

26:                                               ; preds = %41, %23
  %27 = phi i64 [ %24, %23 ], [ %42, %41 ]
  %28 = phi ptr [ %17, %23 ], [ %37, %41 ]
  %29 = ptrtoint ptr %28 to i64
  %30 = load ptr, ptr %25, align 8, !tbaa !82
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %14, align 8, !tbaa !81
  %32 = getelementptr inbounds i64, ptr %30, i64 %27
  store i64 %29, ptr %32, align 8, !tbaa !20
  %33 = load ptr, ptr %3, align 8, !tbaa !15
  %34 = load i8, ptr %33, align 1, !tbaa !19
  switch i8 %34, label %45 [
    i8 44, label %35
    i8 0, label %47
  ]

35:                                               ; preds = %26
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %36, ptr %3, align 8, !tbaa !15
  %37 = call fastcc ptr @csv_cell(ptr noundef %3)
  %38 = load i64, ptr %14, align 8, !tbaa !81
  %39 = load i64, ptr %16, align 8, !tbaa !83
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !172

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !81
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !15
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !81
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !20
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %99, label %56, !llvm.loop !173

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %99, label %58, !llvm.loop !173

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !81
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.29)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #50
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store <2 x i64> splat (i64 1), ptr %65, align 8, !tbaa !20
  %66 = load i64, ptr %13, align 8, !tbaa !81
  %67 = icmp sgt i64 %66, 0
  br i1 %67, label %68, label %70

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %82

70:                                               ; preds = %93, %63
  %71 = ptrtoint ptr %64 to i64
  %72 = load i64, ptr %5, align 8, !tbaa !81
  %73 = load i64, ptr %7, align 8, !tbaa !83
  %74 = icmp eq i64 %72, %73
  br i1 %74, label %75, label %77

75:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %76 = load i64, ptr %5, align 8, !tbaa !81
  br label %77

77:                                               ; preds = %70, %75
  %78 = phi i64 [ %76, %75 ], [ %72, %70 ]
  %79 = load ptr, ptr %11, align 8, !tbaa !82
  %80 = add nsw i64 %78, 1
  store i64 %80, ptr %5, align 8, !tbaa !81
  %81 = getelementptr inbounds i64, ptr %79, i64 %78
  store i64 %71, ptr %81, align 8, !tbaa !20
  br label %99

82:                                               ; preds = %68, %93
  %83 = phi i64 [ 0, %68 ], [ %96, %93 ]
  %84 = load ptr, ptr %69, align 8, !tbaa !82
  %85 = getelementptr inbounds nuw i64, ptr %84, i64 %83
  %86 = load i64, ptr %85, align 8, !tbaa !20
  %87 = load i64, ptr %14, align 8, !tbaa !81
  %88 = icmp slt i64 %83, %87
  br i1 %88, label %89, label %93

89:                                               ; preds = %82
  %90 = load ptr, ptr %25, align 8, !tbaa !82
  %91 = getelementptr inbounds nuw i64, ptr %90, i64 %83
  %92 = load i64, ptr %91, align 8, !tbaa !20
  br label %93

93:                                               ; preds = %82, %89
  %94 = phi i64 [ %92, %89 ], [ ptrtoint (ptr @.str.9 to i64), %82 ]
  %95 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %86)
  store i64 %94, ptr %95, align 8, !tbaa !20
  %96 = add nuw nsw i64 %83, 1
  %97 = load i64, ptr %13, align 8, !tbaa !81
  %98 = icmp slt i64 %96, %97
  br i1 %98, label %82, label %70, !llvm.loop !174

99:                                               ; preds = %56, %51, %77
  %100 = phi ptr [ %13, %77 ], [ %13, %51 ], [ %14, %56 ]
  %101 = load i8, ptr %48, align 1, !tbaa !19
  %102 = icmp eq i8 %101, 0
  br i1 %102, label %103, label %12

103:                                              ; preds = %99, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.77)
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %2, i64 noundef %19, i1 noundef false) #37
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
  br label %25, !llvm.loop !175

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
  br i1 %48, label %40, label %49, !llvm.loop !176

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.77)
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.30) #37
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %8 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4) #37
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = select i1 %11, i1 %9, i1 false
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #50
  unreachable

15:                                               ; preds = %6
  ret void
}

declare i64 @"\01_fwrite"(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 1
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.25) #37
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #50
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !77
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %12 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %38, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 16
  br label %19

16:                                               ; preds = %31
  %17 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %38, label %19, !llvm.loop !177

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = zext i8 %24 to i64
  %26 = load i64, ptr %9, align 8, !tbaa !81
  %27 = load i64, ptr %11, align 8, !tbaa !83
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %21
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %30 = load i64, ptr %9, align 8, !tbaa !81
  br label %31

31:                                               ; preds = %21, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %21 ]
  %33 = load ptr, ptr %15, align 8, !tbaa !82
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %9, align 8, !tbaa !81
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !178

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !81
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call ptr @malloc(i64 noundef %5) #53
  %7 = icmp eq ptr %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %3
  %9 = icmp sgt i64 %4, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !82
  br label %18

13:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #50
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.30) #37
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  tail call void @free(ptr noundef nonnull %6)
  br label %42

18:                                               ; preds = %10, %29
  %19 = phi i64 [ 0, %10 ], [ %32, %29 ]
  %20 = getelementptr inbounds nuw i64, ptr %12, i64 %19
  %21 = load i64, ptr %20, align 8, !tbaa !20
  %22 = icmp ugt i64 %21, 255
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  tail call void @free(ptr noundef nonnull %6)
  %24 = tail call ptr @rt_int_text(i64 noundef %21)
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.33, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #50
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !19
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !179

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !81
  %36 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15) #37
  %37 = load i64, ptr %1, align 8, !tbaa !81
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6)
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #50
  unreachable

44:                                               ; preds = %34
  ret void
}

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
  %5 = tail call ptr @__error() #37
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !180
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %struct._opaque_pthread_attr_t, align 8
  %5 = alloca ptr, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #37
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #37
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #37
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #37
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #50
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @"\01_read"(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #37
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !182

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @"\01_close"(i32 noundef %20) #37
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @"\01_close"(i32 noundef %22) #37
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret void
}

declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @pipe(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #27 {
  tail call fastcc void @find_stack()
  tail call void %0() #37
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.80, ptr noundef %2) #37
  %4 = load ptr, ptr @test_name, align 8, !tbaa !15
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = tail call i32 @"\01_fputs"(ptr noundef %4, ptr noundef %5) #37
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %7) #37
  %9 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %10 = tail call i32 @fflush(ptr noundef %9)
  %11 = load i64, ptr @passed, align 8, !tbaa !20
  %12 = add nsw i64 %11, 1
  store i64 %12, ptr @passed, align 8, !tbaa !20
  %13 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %14 = tail call i64 @"\01_write"(i32 noundef %13, ptr noundef nonnull @.str.9, i64 noundef 1) #37
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #52
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @"\01_pause"() #37
  br label %17
}

declare i64 @"\01_read"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_close"(i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #37
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.34, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = call i32 @"\01_fputs"(ptr noundef nonnull %1, ptr noundef %5) #37
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #37
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %struct._opaque_pthread_attr_t, align 8
  %6 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  store ptr %2, ptr %4, align 8, !tbaa !183
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !185
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !186
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store <2 x i32> <i32 1, i32 0>, ptr %12, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #37
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #37
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #37
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !185
  %19 = load ptr, ptr %10, align 8, !tbaa !186
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #37
  br label %25

21:                                               ; preds = %3
  %22 = load ptr, ptr %6, align 8, !tbaa !187
  %23 = call i32 @"\01_pthread_join"(ptr noundef %22, ptr noundef null) #37
  %24 = load i32, ptr %12, align 8, !tbaa !189
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !183
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !185
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !186
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #37
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !189
  ret ptr null
}

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = load i32, ptr @argument_count, align 4, !tbaa !6
  %2 = sext i32 %1 to i64
  %3 = add nsw i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl nsw i64 %2, 3
  %6 = add nsw i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !77
  %14 = icmp eq i32 %1, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext true)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 1, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !80
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !20
  %26 = load i32, ptr @argument_count, align 4, !tbaa !6
  %27 = icmp sgt i32 %26, 0
  br i1 %27, label %28, label %31

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %32

31:                                               ; preds = %47, %22
  ret ptr %8

32:                                               ; preds = %28, %47
  %33 = phi i64 [ 0, %28 ], [ %52, %47 ]
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !180
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !15
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #37
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %39, ptr noundef nonnull readonly align 1 %36, i64 noundef %37, i1 noundef false) #37
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !19
  %41 = ptrtoint ptr %39 to i64
  %42 = load i64, ptr %8, align 8, !tbaa !81
  %43 = load i64, ptr %29, align 8, !tbaa !83
  %44 = icmp eq i64 %42, %43
  br i1 %44, label %45, label %47

45:                                               ; preds = %32
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %46 = load i64, ptr %8, align 8, !tbaa !81
  br label %47

47:                                               ; preds = %32, %45
  %48 = phi i64 [ %46, %45 ], [ %42, %32 ]
  %49 = load ptr, ptr %30, align 8, !tbaa !82
  %50 = add nsw i64 %48, 1
  store i64 %50, ptr %8, align 8, !tbaa !81
  %51 = getelementptr inbounds i64, ptr %49, i64 %48
  store i64 %41, ptr %51, align 8, !tbaa !20
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !6
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !190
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
  %7 = load i64, ptr %0, align 8, !tbaa !81
  %8 = shl i64 %7, 3
  %9 = add i64 %8, 8
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = load i64, ptr %0, align 8, !tbaa !81
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %43

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !82
  %16 = icmp ult i64 %11, 8
  br i1 %16, label %41, label %17

17:                                               ; preds = %13
  %18 = and i64 %11, 9223372036854775800
  br label %19

19:                                               ; preds = %19, %17
  %20 = phi i64 [ 0, %17 ], [ %37, %19 ]
  %21 = getelementptr inbounds nuw i64, ptr %15, i64 %20
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 48
  %25 = load <2 x i64>, ptr %21, align 8, !tbaa !20
  %26 = load <2 x i64>, ptr %22, align 8, !tbaa !20
  %27 = load <2 x i64>, ptr %23, align 8, !tbaa !20
  %28 = load <2 x i64>, ptr %24, align 8, !tbaa !20
  %29 = inttoptr <2 x i64> %25 to <2 x ptr>
  %30 = inttoptr <2 x i64> %26 to <2 x ptr>
  %31 = inttoptr <2 x i64> %27 to <2 x ptr>
  %32 = inttoptr <2 x i64> %28 to <2 x ptr>
  %33 = getelementptr inbounds nuw ptr, ptr %10, i64 %20
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 48
  store <2 x ptr> %29, ptr %33, align 8, !tbaa !15
  store <2 x ptr> %30, ptr %34, align 8, !tbaa !15
  store <2 x ptr> %31, ptr %35, align 8, !tbaa !15
  store <2 x ptr> %32, ptr %36, align 8, !tbaa !15
  %37 = add nuw i64 %20, 8
  %38 = icmp eq i64 %37, %18
  br i1 %38, label %39, label %19, !llvm.loop !191

39:                                               ; preds = %19
  %40 = icmp eq i64 %11, %18
  br i1 %40, label %43, label %41

41:                                               ; preds = %13, %39
  %42 = phi i64 [ 0, %13 ], [ %18, %39 ]
  br label %46

43:                                               ; preds = %46, %39, %3
  %44 = tail call i32 @fork() #37
  %45 = icmp eq i32 %44, 0
  br i1 %45, label %54, label %73

46:                                               ; preds = %41, %46
  %47 = phi i64 [ %52, %46 ], [ %42, %41 ]
  %48 = getelementptr inbounds nuw i64, ptr %15, i64 %47
  %49 = load i64, ptr %48, align 8, !tbaa !20
  %50 = inttoptr i64 %49 to ptr
  %51 = getelementptr inbounds nuw ptr, ptr %10, i64 %47
  store ptr %50, ptr %51, align 8, !tbaa !15
  %52 = add nuw nsw i64 %47, 1
  %53 = icmp eq i64 %52, %11
  br i1 %53, label %43, label %46, !llvm.loop !192

54:                                               ; preds = %43
  %55 = icmp eq ptr %2, null
  br i1 %55, label %70, label %56

56:                                               ; preds = %54
  %57 = load i8, ptr %1, align 1, !tbaa !19
  %58 = icmp eq i8 %57, 0
  %59 = select i1 %58, ptr @.str.81, ptr %1
  %60 = load ptr, ptr @__stdinp, align 8, !tbaa !17
  %61 = tail call ptr @"\01_freopen"(ptr noundef nonnull %59, ptr noundef nonnull @.str.25, ptr noundef %60) #37
  %62 = icmp eq ptr %61, null
  br i1 %62, label %67, label %63

63:                                               ; preds = %56
  %64 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %65 = tail call ptr @"\01_freopen"(ptr noundef nonnull %2, ptr noundef nonnull @.str.30, ptr noundef %64) #37
  %66 = icmp eq ptr %65, null
  br i1 %66, label %67, label %68

67:                                               ; preds = %63, %56
  tail call void @_exit(i32 noundef 127) #51
  unreachable

68:                                               ; preds = %63
  %69 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #37
  br label %70

70:                                               ; preds = %54, %68
  %71 = load ptr, ptr %10, align 8, !tbaa !15
  %72 = tail call i32 @execvp(ptr noundef %71, ptr noundef nonnull %10) #37
  tail call void @_exit(i32 noundef 127) #51
  unreachable

73:                                               ; preds = %43
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %74 = icmp slt i32 %44, 0
  br i1 %74, label %88, label %75

75:                                               ; preds = %73
  %76 = call i32 @"\01_waitpid"(i32 noundef %44, ptr noundef nonnull %4, i32 noundef 0) #37
  %77 = icmp slt i32 %76, 0
  br i1 %77, label %88, label %78

78:                                               ; preds = %75
  %79 = load i32, ptr %4, align 4, !tbaa !6
  %80 = and i32 %79, 127
  %81 = icmp eq i32 %80, 0
  br i1 %81, label %82, label %88

82:                                               ; preds = %78
  %83 = lshr i32 %79, 8
  %84 = and i32 %83, 255
  %85 = icmp eq i32 %84, 127
  %86 = select i1 %85, i32 -1, i32 %84
  %87 = sext i32 %86 to i64
  br label %88

88:                                               ; preds = %73, %75, %78, %82
  %89 = phi i64 [ %87, %82 ], [ -1, %78 ], [ -1, %75 ], [ -1, %73 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  ret i64 %89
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #37
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #37
  %6 = load i64, ptr %1, align 8, !tbaa !193
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !194
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #37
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
  tail call void @rt_fail(ptr noundef nonnull @.str.35, i32 noundef %2) #50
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #37
  %17 = load i64, ptr %5, align 8, !tbaa !193
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !194
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #37
  %46 = load i64, ptr %4, align 8, !tbaa !193
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !194
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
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
  br i1 %62, label %63, label %41, !llvm.loop !195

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
  %2 = alloca %struct.tm, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #37
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #37
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !194
  %8 = load <2 x i32>, ptr %5, align 16, !tbaa !6
  %9 = add nsw <2 x i32> %8, <i32 1, i32 1900>
  %10 = shufflevector <2 x i32> %9, <2 x i32> poison, <2 x i32> <i32 1, i32 0>
  %11 = sext <2 x i32> %10 to <2 x i64>
  %12 = load <4 x i32>, ptr %2, align 16, !tbaa !6
  %13 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store ptr %14, ptr %15, align 8, !tbaa !80
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store i64 0, ptr %16, align 8, !tbaa !20
  store <2 x i64> %11, ptr %14, align 8, !tbaa !20
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 48
  %18 = shufflevector <4 x i32> %12, <4 x i32> poison, <4 x i32> <i32 3, i32 2, i32 1, i32 0>
  %19 = sext <4 x i32> %18 to <4 x i64>
  store <4 x i64> %19, ptr %17, align 8, !tbaa !20
  %20 = sdiv i64 %7, 1000000
  store <2 x i64> splat (i64 7), ptr %13, align 8, !tbaa !20
  %21 = getelementptr inbounds nuw i8, ptr %13, i64 80
  store i64 %20, ptr %21, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #37
  ret ptr %13
}

declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #37
  ret i64 %1
}

declare i64 @time(ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [4 x i8], align 4
  %5 = alloca %struct.tm, align 8
  %6 = alloca i64, align 8
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.36) #37
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %111, label %9

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %10, label %55 [
    i8 0, label %73
    i8 47, label %108
  ]

11:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %12

12:                                               ; preds = %11, %66
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 47
  br i1 %14, label %108, label %15

15:                                               ; preds = %12
  %16 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #37
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %108

18:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  store i32 0, ptr %4, align 4
  %19 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %20 = add i64 %19, 1
  %21 = add i64 %19, 25
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %22, ptr noundef nonnull readonly align 1 dereferenceable(24) @.str.38, i64 noundef 24, i1 noundef false) #37
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %23, ptr noundef nonnull readonly align 1 %0, i64 noundef %20, i1 noundef false) #37
  %24 = tail call ptr @"\01_fopen"(ptr noundef nonnull %22, ptr noundef nonnull @.str.25) #37
  %25 = icmp eq ptr %24, null
  br i1 %25, label %33, label %26

26:                                               ; preds = %18
  %27 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %24)
  %28 = icmp eq i64 %27, 4
  %29 = load i32, ptr %4, align 4
  %30 = icmp eq i32 %29, 1718180436
  %31 = select i1 %28, i1 %30, i1 false
  %32 = tail call i32 @fclose(ptr noundef nonnull %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br i1 %31, label %73, label %34, !llvm.loop !196

33:                                               ; preds = %18
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %34

34:                                               ; preds = %33, %26
  %35 = load i8, ptr %0, align 1, !tbaa !19
  %36 = icmp eq i8 %35, 47
  br i1 %36, label %108, label %37

37:                                               ; preds = %34
  %38 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #37
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %108

40:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  store i32 0, ptr %4, align 4
  %41 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %42 = add i64 %41, 1
  %43 = add i64 %41, 15
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %44, ptr noundef nonnull readonly align 1 dereferenceable(14) @.str.39, i64 noundef 14, i1 noundef false) #37
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %45, ptr noundef nonnull readonly align 1 %0, i64 noundef %42, i1 noundef false) #37
  %46 = tail call ptr @"\01_fopen"(ptr noundef nonnull %44, ptr noundef nonnull @.str.25) #37
  %47 = icmp eq ptr %46, null
  br i1 %47, label %107, label %48

48:                                               ; preds = %40
  %49 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %46)
  %50 = icmp eq i64 %49, 4
  %51 = load i32, ptr %4, align 4
  %52 = icmp eq i32 %51, 1718180436
  %53 = select i1 %50, i1 %52, i1 false
  %54 = tail call i32 @fclose(ptr noundef nonnull %46)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br i1 %53, label %73, label %108

55:                                               ; preds = %9
  %56 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #37
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %108

58:                                               ; preds = %55
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  store i32 0, ptr %4, align 4
  %59 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %60 = add i64 %59, 1
  %61 = add i64 %59, 21
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(20) %62, ptr noundef nonnull readonly align 1 dereferenceable(20) @.str.37, i64 noundef 20, i1 noundef false) #37
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %63, ptr noundef nonnull readonly align 1 %0, i64 noundef %60, i1 noundef false) #37
  %64 = tail call ptr @"\01_fopen"(ptr noundef nonnull %62, ptr noundef nonnull @.str.25) #37
  %65 = icmp eq ptr %64, null
  br i1 %65, label %11, label %66

66:                                               ; preds = %58
  %67 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %64)
  %68 = icmp eq i64 %67, 4
  %69 = load i32, ptr %4, align 4
  %70 = icmp eq i32 %69, 1718180436
  %71 = select i1 %68, i1 %70, i1 false
  %72 = tail call i32 @fclose(ptr noundef nonnull %64)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br i1 %71, label %73, label %12, !llvm.loop !196

73:                                               ; preds = %66, %26, %9, %48
  %74 = tail call ptr @getenv(ptr noundef nonnull @.str.42)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  store i64 %1, ptr %6, align 8, !tbaa !22
  %75 = icmp eq ptr %74, null
  br i1 %75, label %81, label %76

76:                                               ; preds = %73
  %77 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %74) #37
  %78 = add i64 %77, 1
  %79 = tail call fastcc ptr @rt_alloc(i64 noundef %78, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %79, ptr noundef nonnull readonly align 1 %74, i64 noundef %77, i1 noundef false) #37
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %77
  store i8 0, ptr %80, align 1, !tbaa !19
  br label %81

81:                                               ; preds = %76, %73
  %82 = phi ptr [ %79, %76 ], [ null, %73 ]
  %83 = load i8, ptr %0, align 1, !tbaa !19
  %84 = icmp eq i8 %83, 0
  br i1 %84, label %92, label %85

85:                                               ; preds = %81
  %86 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #37
  %87 = add i64 %86, 1
  %88 = add i64 %86, 2
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef %88, i1 noundef zeroext false)
  store i8 58, ptr %89, align 1
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %90, ptr noundef nonnull readonly align 1 %0, i64 noundef %87, i1 noundef false) #37
  %91 = tail call i32 @"\01_setenv"(ptr noundef nonnull @.str.42, ptr noundef nonnull %89, i32 noundef 1) #37
  br label %92

92:                                               ; preds = %85, %81
  tail call void @tzset() #37
  %93 = call ptr @localtime_r(ptr noundef nonnull %6, ptr noundef nonnull %5) #37
  %94 = icmp eq ptr %93, null
  %95 = load i8, ptr %0, align 1, !tbaa !19
  %96 = icmp eq i8 %95, 0
  br i1 %96, label %104, label %97

97:                                               ; preds = %92
  %98 = icmp eq ptr %82, null
  br i1 %98, label %101, label %99

99:                                               ; preds = %97
  %100 = call i32 @"\01_setenv"(ptr noundef nonnull @.str.42, ptr noundef nonnull %82, i32 noundef 1) #37
  br label %103

101:                                              ; preds = %97
  %102 = call i32 @"\01_unsetenv"(ptr noundef nonnull @.str.42) #37
  br label %103

103:                                              ; preds = %101, %99
  call void @tzset() #37
  br label %104

104:                                              ; preds = %103, %92
  %105 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %106 = load i64, ptr %105, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  br i1 %94, label %108, label %111

107:                                              ; preds = %40
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %108

108:                                              ; preds = %107, %55, %12, %15, %34, %37, %9, %104, %48
  %109 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef nonnull %0)
  %110 = call ptr @rt_join(ptr noundef %109, ptr noundef nonnull @.str.45)
  call void @rt_fail(ptr noundef %110, i32 noundef %2) #50
  unreachable

111:                                              ; preds = %104, %3
  %112 = phi i64 [ 0, %3 ], [ %106, %104 ]
  ret i64 %112
}

declare ptr @"\01_fopen"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #32

declare i32 @"\01_setenv"(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

declare void @tzset() local_unnamed_addr #10

declare i32 @"\01_unsetenv"(ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal noundef double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.46, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #50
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
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.47, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #50
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0)
  ret double %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #33 {
  %3 = tail call double @llvm.pow.f64(double %0, double %1)
  ret double %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.pow.f64(double, double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_exp(double noundef %0) local_unnamed_addr #33 {
  %2 = tail call double @llvm.exp.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.exp.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_sin(double noundef %0) local_unnamed_addr #33 {
  %2 = tail call double @llvm.sin.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sin.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_cos(double noundef %0) local_unnamed_addr #33 {
  %2 = tail call double @llvm.cos.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.cos.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #33 {
  %2 = tail call double @llvm.tan.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.tan.f64(double) #34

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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.48, i32 noundef %22, double noundef %0)
  %24 = call double @"\01_strtod"(ptr noundef nonnull %3, ptr noundef null) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #50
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #50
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #50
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
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #37
  %6 = add i64 %5, 1
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull readonly align 1 %2, i64 noundef %5, i1 noundef false) #37
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %5
  store i8 0, ptr %8, align 1, !tbaa !19
  br label %9

9:                                                ; preds = %1, %4
  %10 = phi ptr [ %7, %4 ], [ @.str.9, %1 ]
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
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.49, ptr noundef %8)
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #50
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !193
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !194
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @"\01_nanosleep"(ptr noundef nonnull %3, ptr noundef nonnull %3) #37
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = call ptr @__error() #37
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !197

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret void
}

declare i32 @"\01_nanosleep"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #37
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !198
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %16, ptr noundef align 1 %12, i64 noundef %15, i1 noundef false) #37
  %17 = load i64, ptr %4, align 8, !tbaa !200
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !200
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !200
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !201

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
  %39 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %37
  %40 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %38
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
  %51 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %49
  %52 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %50
  %53 = load i8, ptr %51, align 1, !tbaa !19
  %54 = load i8, ptr %52, align 1, !tbaa !19
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 1
  %56 = getelementptr inbounds nuw i8, ptr %46, i64 1
  store i8 %53, ptr %55, align 1, !tbaa !19
  store i8 %54, ptr %56, align 1, !tbaa !19
  %57 = add nuw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !202

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #35 {
  %3 = alloca [72 x i8], align 1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !198
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(71) %7, i8 0, i64 71, i1 false)
  store i8 -128, ptr %3, align 1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %9 = load i64, ptr %8, align 8, !tbaa !200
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
  store i64 %37, ptr %4, align 8, !tbaa !198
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %48, ptr noundef align 1 %44, i64 noundef %47, i1 noundef false) #37
  %49 = load i64, ptr %8, align 8, !tbaa !200
  %50 = add i64 %49, %47
  store i64 %50, ptr %8, align 8, !tbaa !200
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 %47
  %52 = sub i64 %45, %47
  %53 = icmp eq i64 %50, 64
  br i1 %53, label %54, label %55

54:                                               ; preds = %42
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %41)
  store i64 0, ptr %8, align 8, !tbaa !200
  br label %55

55:                                               ; preds = %54, %42
  %56 = phi i64 [ 0, %54 ], [ %50, %42 ]
  %57 = icmp eq i64 %52, 0
  br i1 %57, label %39, label %42, !llvm.loop !201

58:                                               ; preds = %59
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  br i1 %73, label %58, label %59, !llvm.loop !203
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !198
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !198
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !200
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %22, ptr noundef align 1 %18, i64 noundef %21, i1 noundef false) #37
  %23 = load i64, ptr %13, align 8, !tbaa !200
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !200
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !200
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !201

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !198
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !198
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !200
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %45, ptr noundef align 1 %41, i64 noundef %44, i1 noundef false) #37
  %46 = load i64, ptr %36, align 8, !tbaa !200
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !200
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !200
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !201

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  %68 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %66
  %69 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %67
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
  %80 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %78
  %81 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %79
  %82 = load i8, ptr %80, align 1, !tbaa !19
  %83 = load i8, ptr %81, align 1, !tbaa !19
  %84 = getelementptr inbounds nuw i8, ptr %74, i64 1
  %85 = getelementptr inbounds nuw i8, ptr %75, i64 1
  store i8 %82, ptr %84, align 1, !tbaa !19
  store i8 %83, ptr %85, align 1, !tbaa !19
  %86 = add nuw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !204

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  %3 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.84, ptr noundef nonnull @.str.25) #37
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.85, i32 noundef %0) #50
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
  %34 = getelementptr inbounds nuw i8, ptr @.str.86, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 1
  store i8 %35, ptr %13, align 1, !tbaa !19
  %37 = lshr i32 %31, 12
  %38 = and i32 %37, 63
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.86, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 2
  store i8 %41, ptr %36, align 1, !tbaa !19
  %43 = lshr i32 %31, 6
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.86, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 %47, ptr %42, align 1, !tbaa !19
  br i1 %24, label %49, label %56

49:                                               ; preds = %30
  %50 = and i32 %31, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.86, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %13, i64 4
  store i8 %53, ptr %48, align 1, !tbaa !19
  %55 = add nuw nsw i64 %14, 3
  br label %12

56:                                               ; preds = %30
  store i8 0, ptr %48, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 4
  %4 = alloca [32 x i8], align 1
  %5 = alloca [23 x i8], align 1
  %6 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  %7 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.84, ptr noundef nonnull @.str.25) #37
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
  %18 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %17
  %19 = extractelement <4 x i8> %15, i64 1
  %20 = zext nneg i8 %19 to i64
  %21 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %20
  %22 = extractelement <4 x i8> %15, i64 2
  %23 = zext nneg i8 %22 to i64
  %24 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %23
  %25 = extractelement <4 x i8> %15, i64 3
  %26 = zext nneg i8 %25 to i64
  %27 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %26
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
  %40 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %39
  %41 = extractelement <4 x i8> %37, i64 1
  %42 = zext nneg i8 %41 to i64
  %43 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %42
  %44 = extractelement <4 x i8> %37, i64 2
  %45 = zext nneg i8 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %45
  %47 = extractelement <4 x i8> %37, i64 3
  %48 = zext nneg i8 %47 to i64
  %49 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %48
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
  %63 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %62
  %64 = extractelement <4 x i8> %60, i64 1
  %65 = zext nneg i8 %64 to i64
  %66 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %65
  %67 = extractelement <4 x i8> %60, i64 2
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %68
  %70 = extractelement <4 x i8> %60, i64 3
  %71 = zext nneg i8 %70 to i64
  %72 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %71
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
  %86 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %85
  %87 = extractelement <4 x i8> %83, i64 1
  %88 = zext nneg i8 %87 to i64
  %89 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %88
  %90 = extractelement <4 x i8> %83, i64 2
  %91 = zext nneg i8 %90 to i64
  %92 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %91
  %93 = extractelement <4 x i8> %83, i64 3
  %94 = zext nneg i8 %93 to i64
  %95 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %94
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
  %109 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %108
  %110 = extractelement <4 x i8> %106, i64 1
  %111 = zext nneg i8 %110 to i64
  %112 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %111
  %113 = extractelement <4 x i8> %106, i64 2
  %114 = zext nneg i8 %113 to i64
  %115 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %114
  %116 = extractelement <4 x i8> %106, i64 3
  %117 = zext nneg i8 %116 to i64
  %118 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %117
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
  %131 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %130
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = getelementptr inbounds nuw i8, ptr %5, i64 20
  store i8 %132, ptr %133, align 1, !tbaa !19
  %134 = getelementptr inbounds nuw i8, ptr %3, i64 21
  %135 = load i8, ptr %134, align 1, !tbaa !19
  %136 = urem i8 %135, 62
  %137 = zext nneg i8 %136 to i64
  %138 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %137
  %139 = load i8, ptr %138, align 1, !tbaa !19
  %140 = getelementptr inbounds nuw i8, ptr %5, i64 21
  store i8 %139, ptr %140, align 1, !tbaa !19
  %141 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %141, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  %142 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.51, i32 noundef 600000, ptr noundef nonnull %5)
  %143 = call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %145

144:                                              ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.85, i32 noundef %1) #50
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
  %167 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %166
  %168 = load i8, ptr %167, align 1, !tbaa !19
  %169 = getelementptr inbounds nuw i8, ptr %146, i64 1
  store i8 %168, ptr %146, align 1, !tbaa !19
  %170 = lshr i32 %164, 12
  %171 = and i32 %170, 63
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %172
  %174 = load i8, ptr %173, align 1, !tbaa !19
  %175 = getelementptr inbounds nuw i8, ptr %146, i64 2
  store i8 %174, ptr %169, align 1, !tbaa !19
  %176 = lshr i32 %164, 6
  %177 = and i32 %176, 63
  %178 = zext nneg i32 %177 to i64
  %179 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %178
  %180 = load i8, ptr %179, align 1, !tbaa !19
  %181 = getelementptr inbounds nuw i8, ptr %146, i64 3
  store i8 %180, ptr %175, align 1, !tbaa !19
  br i1 %157, label %182, label %189

182:                                              ; preds = %163
  %183 = and i32 %164, 63
  %184 = zext nneg i32 %183 to i64
  %185 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %184
  %186 = load i8, ptr %185, align 1, !tbaa !19
  %187 = getelementptr inbounds nuw i8, ptr %146, i64 4
  store i8 %186, ptr %181, align 1, !tbaa !19
  %188 = add nuw nsw i64 %147, 3
  br label %145

189:                                              ; preds = %163
  store i8 61, ptr %181, align 1, !tbaa !19
  %190 = getelementptr inbounds nuw i8, ptr %146, i64 4
  store i8 0, ptr %190, align 1, !tbaa !19
  %191 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #37
  %192 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %143) #37
  %193 = add i64 %192, 1
  %194 = add i64 %193, %191
  %195 = call fastcc ptr @rt_alloc(i64 noundef %194, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %195, ptr noundef nonnull readonly align 1 %6, i64 noundef %191, i1 noundef false) #37
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 %191
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %196, ptr noundef nonnull readonly align 1 %143, i64 noundef %193, i1 noundef false) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  ret ptr %195
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull %3) unnamed_addr #35 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 4
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 4
  %11 = alloca [8 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #37
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !205
  %13 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #37
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !198
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !198
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !200
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !200
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %30, ptr noundef align 1 %26, i64 noundef %29, i1 noundef false) #37
  %31 = load i64, ptr %18, align 8, !tbaa !200
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !200
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !200
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !201

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !198
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !198
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.88, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %54, ptr noundef align 1 %50, i64 noundef %53, i1 noundef false) #37
  %55 = load i64, ptr %46, align 8, !tbaa !200
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !200
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !200
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !201

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #37
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !205
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !198
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !198
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !200
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %77, ptr noundef align 1 %73, i64 noundef %76, i1 noundef false) #37
  %78 = load i64, ptr %68, align 8, !tbaa !200
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !200
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !200
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !201

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 noundef 32, i1 noundef false) #37
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #37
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
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  ret void

130:                                              ; preds = %93, %130
  %131 = phi i64 [ %228, %130 ], [ 1, %93 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #37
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
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #37
  %228 = add nuw nsw i64 %131, 1
  %229 = icmp eq i64 %228, %2
  br i1 %229, label %129, label %130, !llvm.loop !206
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 1
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.52, i64 noundef 14) #37
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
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
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #37
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %23 = ptrtoint ptr %20 to i64
  %24 = ptrtoint ptr %19 to i64
  %25 = sub i64 %23, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %27, ptr noundef nonnull readonly align 1 %19, i64 noundef %25, i1 noundef false) #37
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %31, i64 1
  store i8 %53, ptr %31, align 1, !tbaa !19
  %55 = lshr i32 %49, 12
  %56 = and i32 %55, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %31, i64 2
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = lshr i32 %49, 6
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 3
  store i8 %65, ptr %60, align 1, !tbaa !19
  br i1 %42, label %67, label %74

67:                                               ; preds = %48
  %68 = and i32 %49, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %69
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
  %77 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #37
  %78 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #37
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
  br i1 %97, label %83, label %86, !llvm.loop !207

98:                                               ; preds = %80, %83, %74
  %99 = phi i64 [ 0, %74 ], [ 1, %80 ], [ %85, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #37
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #36

declare ptr @pthread_get_stackaddr_np(ptr noundef) local_unnamed_addr #10

declare ptr @pthread_self() local_unnamed_addr #10

declare i64 @pthread_get_stacksize_np(ptr noundef) local_unnamed_addr #10

declare i32 @"\01_sigaltstack"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal void @broken_access(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2) #6 {
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !208
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %8, label %13

8:                                                ; preds = %3
  %9 = load ptr, ptr @stack_low, align 8, !tbaa !15
  %10 = getelementptr inbounds i8, ptr %9, i64 -1048576
  %11 = icmp ugt ptr %5, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call fastcc void @stack_full() #50
  unreachable

13:                                               ; preds = %8, %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #37
  ret void
}

declare i32 @sigaction(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !15
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.56, i32 noundef 0) #50
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.57, ptr noundef %7) #37
  %9 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %10 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.56, ptr noundef %9) #37
  %11 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %12 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %11) #37
  tail call void @_Exit(i32 noundef 1) #52
  unreachable
}

declare ptr @signal(i32 noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #37
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #37
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #37

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #38

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 0
  br i1 %3, label %4, label %21

4:                                                ; preds = %21, %1
  %5 = load ptr, ptr @stack_base, align 8, !tbaa !15
  %6 = ptrtoint ptr %0 to i64
  %7 = add i64 %6, 7
  %8 = and i64 %7, -8
  %9 = inttoptr i64 %8 to ptr
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = icmp ugt ptr %10, %5
  br i1 %11, label %18, label %12

12:                                               ; preds = %4, %12
  %13 = phi ptr [ %16, %12 ], [ %10, %4 ]
  %14 = phi ptr [ %13, %12 ], [ %9, %4 ]
  %15 = load i64, ptr %14, align 8, !tbaa !22
  tail call fastcc void @mark(i64 noundef %15)
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = icmp ugt ptr %16, %5
  br i1 %17, label %18, label %12, !llvm.loop !210

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !22
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !24
  %25 = load ptr, ptr %24, align 8, !tbaa !211
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !22
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !212

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !180
  %33 = add i64 %31, -1
  store i64 %33, ptr @pending_count, align 8, !tbaa !22
  %34 = getelementptr inbounds nuw ptr, ptr %32, i64 %33
  %35 = load ptr, ptr %34, align 8, !tbaa !15
  %36 = ptrtoint ptr %35 to i64
  %37 = load i64, ptr @lowest, align 8, !tbaa !22
  %38 = icmp ule i64 %37, %36
  %39 = load i64, ptr @highest, align 8
  %40 = icmp ugt i64 %39, %36
  tail call void @llvm.assume(i1 %38)
  tail call void @llvm.assume(i1 %40)
  %41 = lshr i64 %36, 16
  %42 = mul i64 %41, -7046029254386353131
  %43 = lshr i64 %42, 20
  %44 = load i64, ptr @table_size, align 8, !tbaa !22
  %45 = add i64 %44, -1
  %46 = load ptr, ptr @table, align 8, !tbaa !43
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !41, !nonnull !213, !noundef !213
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !41
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load i64, ptr %60, align 8, !tbaa !214
  %62 = getelementptr inbounds nuw i8, ptr %35, i64 %61
  %63 = add i64 %36, 7
  %64 = and i64 %63, -8
  %65 = inttoptr i64 %64 to ptr
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 8
  %67 = icmp ugt ptr %66, %62
  br i1 %67, label %76, label %68

68:                                               ; preds = %56, %68
  %69 = phi ptr [ %72, %68 ], [ %66, %56 ]
  %70 = phi ptr [ %69, %68 ], [ %65, %56 ]
  %71 = load i64, ptr %70, align 8, !tbaa !22
  tail call fastcc void @mark(i64 noundef %71)
  %72 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %73 = icmp ugt ptr %72, %62
  br i1 %73, label %74, label %68, !llvm.loop !210

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !22
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !215

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !41
  store ptr null, ptr @blocks, align 8, !tbaa !41
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(320) @free_cells, i8 0, i64 320, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %214, label %82

82:                                               ; preds = %79, %207
  %83 = phi i64 [ %209, %207 ], [ 0, %79 ]
  %84 = phi i64 [ %208, %207 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %207 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !42
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %88 = load i64, ptr %87, align 8, !tbaa !216
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %163, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 48
  %92 = load ptr, ptr %91, align 8, !tbaa !37
  %93 = icmp ult i64 %88, 16
  br i1 %93, label %148, label %94

94:                                               ; preds = %90
  %95 = icmp ult i64 %88, 64
  br i1 %95, label %131, label %96

96:                                               ; preds = %94
  %97 = and i64 %88, 48
  %98 = and i64 %88, -64
  br label %99

99:                                               ; preds = %99, %96
  %100 = phi i64 [ 0, %96 ], [ %121, %99 ]
  %101 = phi <2 x i64> [ zeroinitializer, %96 ], [ %114, %99 ]
  %102 = phi <2 x i64> [ zeroinitializer, %96 ], [ %116, %99 ]
  %103 = phi <2 x i64> [ zeroinitializer, %96 ], [ %118, %99 ]
  %104 = phi <2 x i64> [ zeroinitializer, %96 ], [ %120, %99 ]
  %105 = getelementptr inbounds nuw i8, ptr %92, i64 %100
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %107 = getelementptr inbounds nuw i8, ptr %105, i64 32
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 48
  %109 = load <16 x i8>, ptr %105, align 1, !tbaa !19
  %110 = load <16 x i8>, ptr %106, align 1, !tbaa !19
  %111 = load <16 x i8>, ptr %107, align 1, !tbaa !19
  %112 = load <16 x i8>, ptr %108, align 1, !tbaa !19
  %113 = zext <16 x i8> %109 to <16 x i64>
  %114 = tail call <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64> %101, <16 x i64> %113)
  %115 = zext <16 x i8> %110 to <16 x i64>
  %116 = tail call <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64> %102, <16 x i64> %115)
  %117 = zext <16 x i8> %111 to <16 x i64>
  %118 = tail call <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64> %103, <16 x i64> %117)
  %119 = zext <16 x i8> %112 to <16 x i64>
  %120 = tail call <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64> %104, <16 x i64> %119)
  %121 = add nuw i64 %100, 64
  %122 = icmp eq i64 %121, %98
  br i1 %122, label %123, label %99, !llvm.loop !217

123:                                              ; preds = %99
  %124 = add <2 x i64> %116, %114
  %125 = add <2 x i64> %118, %124
  %126 = add <2 x i64> %120, %125
  %127 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %126)
  %128 = icmp eq i64 %88, %98
  br i1 %128, label %151, label %129

129:                                              ; preds = %123
  %130 = icmp eq i64 %97, 0
  br i1 %130, label %148, label %131, !prof !218

131:                                              ; preds = %94, %129
  %132 = phi i64 [ %98, %129 ], [ 0, %94 ]
  %133 = phi i64 [ %127, %129 ], [ 0, %94 ]
  %134 = and i64 %88, -16
  %135 = insertelement <2 x i64> <i64 poison, i64 0>, i64 %133, i64 0
  br label %136

136:                                              ; preds = %136, %131
  %137 = phi i64 [ %132, %131 ], [ %143, %136 ]
  %138 = phi <2 x i64> [ %135, %131 ], [ %142, %136 ]
  %139 = getelementptr inbounds nuw i8, ptr %92, i64 %137
  %140 = load <16 x i8>, ptr %139, align 1, !tbaa !19
  %141 = zext <16 x i8> %140 to <16 x i64>
  %142 = tail call <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64> %138, <16 x i64> %141)
  %143 = add nuw i64 %137, 16
  %144 = icmp eq i64 %143, %134
  br i1 %144, label %145, label %136, !llvm.loop !219

145:                                              ; preds = %136
  %146 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %142)
  %147 = icmp eq i64 %88, %134
  br i1 %147, label %151, label %148

148:                                              ; preds = %90, %129, %145
  %149 = phi i64 [ 0, %90 ], [ %98, %129 ], [ %134, %145 ]
  %150 = phi i64 [ 0, %90 ], [ %127, %129 ], [ %146, %145 ]
  br label %154

151:                                              ; preds = %154, %145, %123
  %152 = phi i64 [ %146, %145 ], [ %127, %123 ], [ %160, %154 ]
  %153 = icmp eq i64 %152, 0
  br i1 %153, label %163, label %170

154:                                              ; preds = %148, %154
  %155 = phi i64 [ %161, %154 ], [ %149, %148 ]
  %156 = phi i64 [ %160, %154 ], [ %150, %148 ]
  %157 = getelementptr inbounds nuw i8, ptr %92, i64 %155
  %158 = load i8, ptr %157, align 1, !tbaa !19
  %159 = zext i8 %158 to i64
  %160 = add i64 %156, %159
  %161 = add nuw i64 %155, 1
  %162 = icmp eq i64 %161, %88
  br i1 %162, label %151, label %154, !llvm.loop !220

163:                                              ; preds = %151, %82
  %164 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %165 = load i64, ptr %164, align 8, !tbaa !221
  %166 = icmp ugt i64 %165, 1
  br i1 %166, label %167, label %168

167:                                              ; preds = %163
  tail call void @free(ptr noundef nonnull %85)
  br label %207, !llvm.loop !222

168:                                              ; preds = %163
  %169 = load ptr, ptr @spare_blocks, align 8, !tbaa !41
  store ptr %169, ptr %85, align 8, !tbaa !42
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !41
  br label %207, !llvm.loop !222

170:                                              ; preds = %151
  %171 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %172 = load i64, ptr %171, align 8, !tbaa !214
  %173 = mul i64 %172, %152
  %174 = add i64 %173, %83
  %175 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %176 = load i64, ptr %175, align 8, !tbaa !221
  %177 = add i64 %176, %84
  %178 = load ptr, ptr @blocks, align 8, !tbaa !41
  store ptr %178, ptr %85, align 8, !tbaa !42
  store ptr %85, ptr @blocks, align 8, !tbaa !41
  %179 = icmp ult i64 %172, 8257
  br i1 %179, label %180, label %206

180:                                              ; preds = %170
  %181 = lshr i64 %172, 3
  %182 = getelementptr inbounds nuw i8, ptr @class_of, i64 %181
  %183 = load i8, ptr %182, align 1, !tbaa !19
  %184 = zext i8 %183 to i64
  %185 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %184
  %186 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %187 = load i8, ptr %186, align 8, !tbaa !223, !range !224, !noundef !213
  %188 = zext nneg i8 %187 to i64
  %189 = getelementptr inbounds nuw ptr, ptr %185, i64 %188
  %190 = icmp ult i64 %152, %88
  br i1 %190, label %191, label %206

191:                                              ; preds = %180
  %192 = getelementptr inbounds nuw i8, ptr %85, i64 56
  br label %193

193:                                              ; preds = %191, %204
  %194 = phi i64 [ %88, %191 ], [ %195, %204 ]
  %195 = add i64 %194, -1
  %196 = getelementptr inbounds nuw i8, ptr %92, i64 %195
  %197 = load i8, ptr %196, align 1, !tbaa !19
  %198 = icmp eq i8 %197, 0
  br i1 %198, label %199, label %204

199:                                              ; preds = %193
  %200 = load ptr, ptr %192, align 8, !tbaa !40
  %201 = mul i64 %195, %172
  %202 = getelementptr inbounds nuw i8, ptr %200, i64 %201
  %203 = load ptr, ptr %189, align 8, !tbaa !47
  store ptr %203, ptr %202, align 8, !tbaa !49
  store ptr %202, ptr %189, align 8, !tbaa !47
  br label %204

204:                                              ; preds = %199, %193
  %205 = icmp eq i64 %195, 0
  br i1 %205, label %206, label %193

206:                                              ; preds = %204, %180, %170
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 %92, i8 noundef 0, i64 noundef %88, i1 noundef false) #37
  br label %207

207:                                              ; preds = %206, %168, %167
  %208 = phi i64 [ %177, %206 ], [ %84, %168 ], [ %84, %167 ]
  %209 = phi i64 [ %174, %206 ], [ %83, %168 ], [ %83, %167 ]
  %210 = icmp eq ptr %86, null
  br i1 %210, label %211, label %82

211:                                              ; preds = %207
  %212 = shl i64 %209, 1
  %213 = tail call i64 @llvm.umax.i64(i64 %212, i64 16777216)
  br label %214

214:                                              ; preds = %79, %211
  %215 = phi i64 [ 0, %79 ], [ %208, %211 ]
  %216 = phi i64 [ 16777216, %79 ], [ %213, %211 ]
  tail call fastcc void @table_rebuild(i64 noundef %215)
  store i64 0, ptr @allocated, align 8, !tbaa !22
  store i64 %216, ptr @next_collection, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @mark(i64 noundef %0) unnamed_addr #6 {
  %2 = load i64, ptr @lowest, align 8, !tbaa !22
  %3 = icmp uge i64 %0, %2
  %4 = load i64, ptr @highest, align 8
  %5 = icmp ult i64 %0, %4
  %6 = select i1 %3, i1 %5, i1 false
  br i1 %6, label %7, label %85

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !22
  %12 = add i64 %11, -1
  %13 = load ptr, ptr @table, align 8, !tbaa !43
  %14 = and i64 %12, %10
  %15 = shl nuw nsw i64 %14, 4
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %15
  %17 = load ptr, ptr %16, align 8, !tbaa !41
  %18 = icmp eq ptr %17, null
  br i1 %18, label %85, label %19

19:                                               ; preds = %7
  %20 = ptrtoint ptr %17 to i64
  %21 = icmp eq i64 %8, %20
  br i1 %21, label %33, label %22

22:                                               ; preds = %19, %30
  %23 = phi i64 [ %25, %30 ], [ %14, %19 ]
  %24 = add i64 %23, 1
  %25 = and i64 %24, %12
  %26 = shl i64 %25, 4
  %27 = getelementptr inbounds nuw i8, ptr %13, i64 %26
  %28 = load ptr, ptr %27, align 8, !tbaa !41
  %29 = icmp eq ptr %28, null
  br i1 %29, label %85, label %30, !llvm.loop !225

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !225

33:                                               ; preds = %30, %19
  %34 = phi i64 [ %15, %19 ], [ %26, %30 ]
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 %34
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !41
  %38 = icmp eq ptr %37, null
  br i1 %38, label %85, label %39

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 56
  %41 = load ptr, ptr %40, align 8, !tbaa !40
  %42 = ptrtoint ptr %41 to i64
  %43 = icmp ult i64 %0, %42
  br i1 %43, label %85, label %44

44:                                               ; preds = %39
  %45 = sub nuw i64 %0, %42
  %46 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !226
  %48 = mul i64 %47, %45
  %49 = lshr i64 %48, 32
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 24
  %51 = load i64, ptr %50, align 8, !tbaa !216
  %52 = icmp ult i64 %49, %51
  br i1 %52, label %53, label %85

53:                                               ; preds = %44
  %54 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %55 = load ptr, ptr %54, align 8, !tbaa !37
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 %49
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = icmp eq i8 %57, 0
  br i1 %58, label %59, label %85

59:                                               ; preds = %53
  store i8 1, ptr %56, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %61 = load i8, ptr %60, align 8, !tbaa !223, !range !224, !noundef !213
  %62 = trunc nuw i8 %61 to i1
  br i1 %62, label %63, label %85

63:                                               ; preds = %59
  %64 = load i64, ptr @pending_count, align 8, !tbaa !22
  %65 = load i64, ptr @pending_size, align 8, !tbaa !22
  %66 = icmp eq i64 %64, %65
  %67 = load ptr, ptr @pending, align 8, !tbaa !180
  br i1 %66, label %68, label %76

68:                                               ; preds = %63
  %69 = icmp eq i64 %64, 0
  %70 = shl i64 %64, 1
  %71 = select i1 %69, i64 4096, i64 %70
  store i64 %71, ptr @pending_size, align 8, !tbaa !22
  %72 = shl i64 %71, 3
  %73 = tail call ptr @realloc(ptr noundef %67, i64 noundef %72) #54
  store ptr %73, ptr @pending, align 8, !tbaa !180
  %74 = icmp eq ptr %73, null
  br i1 %74, label %75, label %76

75:                                               ; preds = %68
  tail call fastcc void @out_of_memory() #50
  unreachable

76:                                               ; preds = %68, %63
  %77 = phi ptr [ %73, %68 ], [ %67, %63 ]
  %78 = load ptr, ptr %40, align 8, !tbaa !40
  %79 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %80 = load i64, ptr %79, align 8, !tbaa !214
  %81 = mul i64 %80, %49
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 %81
  %83 = add i64 %64, 1
  store i64 %83, ptr @pending_count, align 8, !tbaa !22
  %84 = getelementptr inbounds nuw ptr, ptr %77, i64 %64
  store ptr %82, ptr %84, align 8, !tbaa !15
  br label %85

85:                                               ; preds = %22, %7, %1, %76, %53, %44, %59, %33, %39
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @table_rebuild(i64 noundef %0) unnamed_addr #6 {
  %2 = shl i64 %0, 1
  %3 = add i64 %2, 64
  %4 = load i64, ptr @table_size, align 8, !tbaa !22
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %13

6:                                                ; preds = %1, %6
  %7 = phi i64 [ %10, %6 ], [ %4, %1 ]
  %8 = icmp eq i64 %7, 0
  %9 = shl i64 %7, 1
  %10 = select i1 %8, i64 1024, i64 %9
  %11 = icmp ult i64 %10, %3
  br i1 %11, label %6, label %12, !llvm.loop !227

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !22
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !43
  tail call void @free(ptr noundef %15)
  %16 = shl i64 %14, 1
  %17 = tail call ptr @calloc(i64 noundef %16, i64 noundef 8) #55
  store ptr %17, ptr @table, align 8, !tbaa !43
  %18 = icmp eq ptr %17, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = load ptr, ptr @blocks, align 8, !tbaa !41
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %19
  %23 = load i64, ptr @highest, align 8
  %24 = load i64, ptr @lowest, align 8
  %25 = add i64 %14, -1
  br label %29

26:                                               ; preds = %13
  tail call fastcc void @out_of_memory() #50
  unreachable

27:                                               ; preds = %67, %19
  %28 = phi i64 [ 0, %19 ], [ %69, %67 ]
  store i64 %28, ptr @table_used, align 8, !tbaa !22
  ret void

29:                                               ; preds = %22, %67
  %30 = phi ptr [ %20, %22 ], [ %70, %67 ]
  %31 = phi i64 [ 0, %22 ], [ %69, %67 ]
  %32 = phi i64 [ %24, %22 ], [ %62, %67 ]
  %33 = phi i64 [ %23, %22 ], [ %68, %67 ]
  %34 = ptrtoint ptr %30 to i64
  %35 = lshr i64 %34, 16
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %37 = load i64, ptr %36, align 8, !tbaa !221
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %41

39:                                               ; preds = %54, %29
  %40 = icmp ugt i64 %32, %34
  br i1 %40, label %60, label %61

41:                                               ; preds = %29, %54
  %42 = phi i64 [ %58, %54 ], [ 0, %29 ]
  %43 = add i64 %42, %35
  %44 = mul i64 %43, -7046029254386353131
  %45 = lshr i64 %44, 20
  br label %46

46:                                               ; preds = %46, %41
  %47 = phi i64 [ %45, %41 ], [ %53, %46 ]
  %48 = and i64 %47, %25
  %49 = shl i64 %48, 4
  %50 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !41
  %52 = icmp eq ptr %51, null
  %53 = add i64 %48, 1
  br i1 %52, label %54, label %46, !llvm.loop !45

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %56 = inttoptr i64 %43 to ptr
  store ptr %56, ptr %55, align 8, !tbaa !41
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %30, ptr %57, align 8, !tbaa !41
  %58 = add nuw i64 %42, 1
  %59 = icmp eq i64 %58, %37
  br i1 %59, label %39, label %41, !llvm.loop !46

60:                                               ; preds = %39
  store i64 %34, ptr @lowest, align 8, !tbaa !22
  br label %61

61:                                               ; preds = %60, %39
  %62 = phi i64 [ %34, %60 ], [ %32, %39 ]
  %63 = shl i64 %37, 16
  %64 = add i64 %63, %34
  %65 = icmp ugt i64 %64, %33
  br i1 %65, label %66, label %67

66:                                               ; preds = %61
  store i64 %64, ptr @highest, align 8, !tbaa !22
  br label %67

67:                                               ; preds = %61, %66
  %68 = phi i64 [ %33, %61 ], [ %64, %66 ]
  %69 = add i64 %37, %31
  %70 = load ptr, ptr %30, align 8, !tbaa !41
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !228
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #39

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @aligned_alloc(i64 allocalign noundef, i64 noundef) local_unnamed_addr #40

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #41

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #41

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #37
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.62, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #50
  unreachable
}

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #27 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @"\01_write"(i32 noundef %1, ptr noundef nonnull @.str.9, i64 noundef 1) #37
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #52
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @"\01_pause"() #37
  br label %5
}

declare i64 @"\01_write"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_pause"() local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @fork() local_unnamed_addr #42

declare ptr @"\01_freopen"(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #7

declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #42

declare i32 @"\01_waitpid"(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #43 {
  %3 = alloca [64 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #37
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
  br i1 %60, label %19, label %35, !llvm.loop !229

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #37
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
  br i1 %110, label %61, label %70, !llvm.loop !230
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #35 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #37
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #37
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #37
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !198
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 32
  br label %12

12:                                               ; preds = %25, %8
  %13 = phi i64 [ 0, %8 ], [ %26, %25 ]
  %14 = phi ptr [ %2, %8 ], [ %21, %25 ]
  %15 = phi i64 [ %3, %8 ], [ %22, %25 ]
  %16 = sub i64 64, %13
  %17 = tail call i64 @llvm.umin.i64(i64 %16, i64 %15)
  %18 = getelementptr inbounds nuw i8, ptr %11, i64 %13
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %18, ptr noundef align 1 %14, i64 noundef %17, i1 noundef false) #37
  %19 = load i64, ptr %9, align 8, !tbaa !200
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !200
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !200
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !201

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #37
  br label %31

29:                                               ; preds = %4
  %30 = call ptr @__memcpy_chk(ptr noundef nonnull %5, ptr noundef %2, i64 noundef %3, i64 noundef 64) #37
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %0, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #37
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
  store i64 0, ptr %43, align 8, !tbaa !200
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %1, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #37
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
  store i64 0, ptr %59, align 8, !tbaa !200
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #37
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #44

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.exp10.f64(double) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #45

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #45

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #46

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #45

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr noundef) #47

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #44

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #44

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias returned writeonly, ptr noalias readonly captures(none)) #48

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #48

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #44

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.vector.partial.reduce.add.v2i64.v16i64(<2 x i64>, <16 x i64>) #44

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
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nocallback nofree nounwind memory(argmem: readwrite) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #27 = { noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { cold noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { nofree nounwind memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #35 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { nounwind }
attributes #38 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #39 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #42 = { nofree "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #45 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #46 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #47 = { nofree nounwind }
attributes #48 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #49 = { nounwind returns_twice }
attributes #50 = { cold noreturn }
attributes #51 = { noreturn nounwind }
attributes #52 = { cold noreturn nounwind }
attributes #53 = { allocsize(0) }
attributes #54 = { allocsize(1) }
attributes #55 = { allocsize(0,1) }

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
!31 = !{!32, !32, i64 0}
!32 = !{!"short", !8, i64 0}
!33 = distinct !{!33, !34}
!34 = !{!"llvm.loop.mustprogress"}
!35 = !{!36, !36, i64 0}
!36 = !{!"_Bool", !8, i64 0}
!37 = !{!38, !16, i64 48}
!38 = !{!"Block", !39, i64 0, !21, i64 8, !23, i64 16, !23, i64 24, !23, i64 32, !36, i64 40, !16, i64 48, !16, i64 56}
!39 = !{!"p1 _ZTS5Block", !12, i64 0}
!40 = !{!38, !16, i64 56}
!41 = !{!39, !39, i64 0}
!42 = !{!38, !39, i64 0}
!43 = !{!44, !44, i64 0}
!44 = !{!"p2 _ZTS5Block", !25, i64 0}
!45 = distinct !{!45, !34}
!46 = distinct !{!46, !34}
!47 = !{!48, !48, i64 0}
!48 = !{!"p1 _ZTS4Cell", !12, i64 0}
!49 = !{!50, !48, i64 0}
!50 = !{!"Cell", !48, i64 0}
!51 = distinct !{!51, !34, !52, !53}
!52 = !{!"llvm.loop.isvectorized", i32 1}
!53 = !{!"llvm.loop.unroll.runtime.disable"}
!54 = distinct !{!54, !34, !52}
!55 = distinct !{!55, !34}
!56 = distinct !{!56, !34, !52, !53}
!57 = distinct !{!57, !34, !53, !52}
!58 = distinct !{!58, !34}
!59 = distinct !{!59, !34}
!60 = distinct !{!60, !34, !52, !53}
!61 = distinct !{!61, !34, !53, !52}
!62 = distinct !{!62, !34}
!63 = distinct !{!63, !34}
!64 = distinct !{!64, !34}
!65 = distinct !{!65, !34}
!66 = distinct !{!66, !34}
!67 = distinct !{!67, !34, !52, !53}
!68 = !{!"branch_weights", i32 8, i32 24}
!69 = distinct !{!69, !34, !52, !53}
!70 = distinct !{!70, !34, !53, !52}
!71 = distinct !{!71, !34}
!72 = distinct !{!72, !34}
!73 = distinct !{!73, !34}
!74 = distinct !{!74, !34}
!75 = distinct !{!75, !34}
!76 = distinct !{!76, !34}
!77 = !{!78, !21, i64 24}
!78 = !{!"List", !21, i64 0, !21, i64 8, !79, i64 16, !21, i64 24}
!79 = !{!"p1 long long", !12, i64 0}
!80 = !{!79, !79, i64 0}
!81 = !{!78, !21, i64 0}
!82 = !{!78, !79, i64 16}
!83 = !{!78, !21, i64 8}
!84 = distinct !{!84, !34}
!85 = distinct !{!85, !34}
!86 = distinct !{!86, !34}
!87 = distinct !{!87, !34}
!88 = distinct !{!88, !34}
!89 = distinct !{!89, !34}
!90 = distinct !{!90, !34, !91}
!91 = !{!"llvm.loop.peeled.count", i32 1}
!92 = distinct !{!92, !34, !91}
!93 = distinct !{!93, !34}
!94 = distinct !{!94, !34, !52, !53}
!95 = distinct !{!95, !34, !53, !52}
!96 = distinct !{!96, !34, !52, !53}
!97 = distinct !{!97, !34, !52}
!98 = distinct !{!98, !34}
!99 = distinct !{!99, !34}
!100 = distinct !{!100, !34}
!101 = distinct !{!101, !34}
!102 = distinct !{!102, !34}
!103 = distinct !{!103, !34}
!104 = distinct !{!104, !34}
!105 = distinct !{!105, !34}
!106 = distinct !{!106, !34}
!107 = distinct !{!107, !34}
!108 = distinct !{!108, !34}
!109 = !{!110, !21, i64 48}
!110 = !{!"Map", !21, i64 0, !21, i64 8, !21, i64 16, !111, i64 24, !112, i64 32, !21, i64 40, !21, i64 48, !21, i64 56}
!111 = !{!"p1 _ZTS5Entry", !12, i64 0}
!112 = !{!"p1 int", !12, i64 0}
!113 = !{!110, !21, i64 56}
!114 = distinct !{!114, !34}
!115 = !{!110, !21, i64 0}
!116 = !{!110, !112, i64 32}
!117 = !{!110, !21, i64 40}
!118 = !{!110, !111, i64 24}
!119 = !{!120, !21, i64 16}
!120 = !{!"Entry", !21, i64 0, !21, i64 8, !21, i64 16}
!121 = !{!120, !21, i64 0}
!122 = !{!110, !21, i64 8}
!123 = !{!110, !21, i64 16}
!124 = distinct !{!124, !34}
!125 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 8, !20}
!126 = distinct !{!126, !34}
!127 = distinct !{!127, !34}
!128 = distinct !{!128, !34}
!129 = distinct !{!129, !34}
!130 = !{!120, !21, i64 8}
!131 = distinct !{!131, !34}
!132 = distinct !{!132, !34}
!133 = distinct !{!133, !34}
!134 = distinct !{!134, !34}
!135 = distinct !{!135, !34}
!136 = distinct !{!136, !34}
!137 = distinct !{!137, !34}
!138 = distinct !{!138, !34}
!139 = distinct !{!139, !34}
!140 = distinct !{!140, !34}
!141 = distinct !{!141, !34, !52, !53}
!142 = !{!"branch_weights", i32 4, i32 28}
!143 = distinct !{!143, !34, !52, !53}
!144 = distinct !{!144, !34, !53, !52}
!145 = distinct !{!145, !34}
!146 = distinct !{!146, !34}
!147 = distinct !{!147, !34, !91}
!148 = distinct !{!148, !34}
!149 = distinct !{!149, !34}
!150 = distinct !{!150, !34, !52, !53}
!151 = distinct !{!151, !34, !53, !52}
!152 = !{!153, !21, i64 0}
!153 = !{!"Pair", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20}
!154 = !{!153, !21, i64 8}
!155 = !{!153, !7, i64 16}
!156 = !{!153, !7, i64 20}
!157 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 4, !6, i64 20, i64 4, !6}
!158 = distinct !{!158, !34}
!159 = distinct !{!159, !34}
!160 = distinct !{!160, !34}
!161 = distinct !{!161, !34}
!162 = distinct !{!162, !34}
!163 = distinct !{!163, !34}
!164 = distinct !{!164, !34}
!165 = distinct !{!165, !34, !52, !53}
!166 = distinct !{!166, !34, !53, !52}
!167 = distinct !{!167, !34}
!168 = !{!169, !32, i64 4}
!169 = !{!"stat", !7, i64 0, !32, i64 4, !32, i64 6, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !170, i64 32, !170, i64 48, !170, i64 64, !170, i64 80, !21, i64 96, !21, i64 104, !7, i64 112, !7, i64 116, !7, i64 120, !7, i64 124, !8, i64 128}
!170 = !{!"timespec", !23, i64 0, !23, i64 8}
!171 = distinct !{!171, !34}
!172 = distinct !{!172, !34}
!173 = distinct !{!173, !34}
!174 = distinct !{!174, !34}
!175 = distinct !{!175, !34}
!176 = distinct !{!176, !34}
!177 = distinct !{!177, !34}
!178 = distinct !{!178, !34}
!179 = distinct !{!179, !34}
!180 = !{!181, !181, i64 0}
!181 = !{!"p2 omnipotent char", !25, i64 0}
!182 = distinct !{!182, !34}
!183 = !{!184, !12, i64 0}
!184 = !{!"Launch", !12, i64 0, !7, i64 8, !181, i64 16, !7, i64 24}
!185 = !{!184, !7, i64 8}
!186 = !{!184, !181, i64 16}
!187 = !{!188, !188, i64 0}
!188 = !{!"p1 _ZTS17_opaque_pthread_t", !12, i64 0}
!189 = !{!184, !7, i64 24}
!190 = distinct !{!190, !34}
!191 = distinct !{!191, !34, !52, !53}
!192 = distinct !{!192, !34, !53, !52}
!193 = !{!170, !23, i64 0}
!194 = !{!170, !23, i64 8}
!195 = distinct !{!195, !34}
!196 = distinct !{!196, !34}
!197 = distinct !{!197, !34}
!198 = !{!199, !21, i64 104}
!199 = !{!"Sha", !8, i64 0, !8, i64 32, !23, i64 96, !21, i64 104}
!200 = !{!199, !23, i64 96}
!201 = distinct !{!201, !34}
!202 = distinct !{!202, !34, !52, !53}
!203 = distinct !{!203, !34}
!204 = distinct !{!204, !34, !52, !53}
!205 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !22, i64 104, i64 8, !20}
!206 = distinct !{!206, !34}
!207 = distinct !{!207, !34}
!208 = !{!209, !12, i64 24}
!209 = !{!"__siginfo", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !12, i64 24, !8, i64 32, !23, i64 40, !8, i64 48}
!210 = distinct !{!210, !34}
!211 = !{!12, !12, i64 0}
!212 = distinct !{!212, !34}
!213 = !{}
!214 = !{!38, !23, i64 16}
!215 = distinct !{!215, !34}
!216 = !{!38, !23, i64 24}
!217 = distinct !{!217, !34, !52, !53}
!218 = !{!"branch_weights", i32 16, i32 48}
!219 = distinct !{!219, !34, !52, !53}
!220 = distinct !{!220, !34, !53, !52}
!221 = !{!38, !23, i64 32}
!222 = distinct !{!222, !34}
!223 = !{!38, !36, i64 40}
!224 = !{i8 0, i8 2}
!225 = distinct !{!225, !34}
!226 = !{!38, !21, i64 8}
!227 = distinct !{!227, !34}
!228 = distinct !{!228, !34}
!229 = distinct !{!229, !34}
!230 = distinct !{!230, !34}

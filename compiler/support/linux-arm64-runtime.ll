; translated from runtime.c 156440276
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux5.10.0-gnu2.28.0"

%struct.Try = type { ptr, [1 x %struct.__jmp_buf_tag] }
%struct.__jmp_buf_tag = type { [22 x i64], i32, %struct.__sigset_t }
%struct.__sigset_t = type { [16 x i64] }
%struct.stack_t = type { ptr, i32, i64 }
%struct.sigaction = type { %union.anon, %struct.__sigset_t, i32, ptr }
%union.anon = type { ptr }
%union.pthread_attr_t = type { i64, [56 x i8] }
%struct.__va_list = type { ptr, ptr, ptr, i32, i32 }
%struct.Entry = type { i64, i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct.stat = type { i64, i64, i32, i32, i32, i32, i64, i64, i64, i32, i32, i64, %struct.timespec, %struct.timespec, %struct.timespec, [2 x i32] }
%struct.timespec = type { i64, i64 }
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
@stdout = external local_unnamed_addr global ptr, align 8
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@stderr = external local_unnamed_addr global ptr, align 8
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
@.str.34 = private unnamed_addr constant [24 x i8] c"%ld passed, %ld failed\0A\00", align 1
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
@.str.62 = private unnamed_addr constant [36 x i8] c"there is no item %ld; there are %ld\00", align 1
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
@stdin = external local_unnamed_addr global ptr, align 8
@.str.77 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.78 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.79 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.80 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.81 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@.str.82 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 4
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #53
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #42
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #54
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
  %15 = load ptr, ptr @stdout, align 8, !tbaa !17
  %16 = tail call i32 @fflush(ptr noundef %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %17 = load ptr, ptr @stderr, align 8, !tbaa !17
  %18 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %17) #56
  %19 = load ptr, ptr @stderr, align 8, !tbaa !17
  %20 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %19) #56
  %21 = load ptr, ptr @stderr, align 8, !tbaa !17
  %22 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %21) #56
  %23 = load ptr, ptr @stderr, align 8, !tbaa !17
  %24 = tail call i32 @fputs(ptr noundef %0, ptr noundef %23) #56
  %25 = load ptr, ptr @stderr, align 8, !tbaa !17
  %26 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %25) #56
  tail call void @_Exit(i32 noundef 1) #57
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
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #54
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: noreturn nounwind
declare void @_longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @stdout, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.78, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @bcmp(ptr noundef nonnull dereferenceable(4) %3, ptr noundef nonnull dereferenceable(4) @.str.79, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.64, ptr @.str.18
  %14 = load ptr, ptr @stdout, align 8, !tbaa !17
  %15 = tail call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = select i1 %12, i64 4, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 %16
  %18 = load ptr, ptr @stdout, align 8, !tbaa !17
  %19 = call i32 @fputs(ptr noundef nonnull %17, ptr noundef %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  %10 = phi ptr [ %11, %18 ], [ @.str.9, %5 ]
  %11 = phi ptr [ %22, %18 ], [ %3, %5 ]
  %12 = phi i32 [ %16, %18 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #58
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i64 @strtol(ptr noundef nonnull captures(none) %14, ptr noundef null, i32 noundef 10) #42
  %16 = trunc i64 %15 to i32
  %17 = icmp sgt i32 %1, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %8
  %19 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.53) #58
  %20 = trunc i64 %19 to i32
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #58
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %8

25:                                               ; preds = %8, %18, %5
  %26 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %16, %18 ]
  %27 = phi ptr [ @.str.9, %5 ], [ %10, %8 ], [ %11, %18 ]
  %28 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %20, %18 ]
  %29 = icmp eq i32 %26, 0
  br i1 %29, label %33, label %30

30:                                               ; preds = %25
  %31 = sub nsw i32 %1, %26
  %32 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.54, i32 noundef %28, ptr noundef nonnull %27, i32 noundef %31)
  br label %35

33:                                               ; preds = %2, %25
  %34 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.55, i32 noundef %1)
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
  tail call fastcc void @out_of_memory() #54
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %6 = tail call i64 @pthread_self() #59
  %7 = call i32 @pthread_getattr_np(i64 noundef %6, ptr noundef nonnull %3) #42
  %8 = call i32 @pthread_attr_getstack(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #42
  %9 = call i32 @pthread_attr_destroy(ptr noundef nonnull %3) #42
  %10 = load ptr, ptr %4, align 8, !tbaa !24
  %11 = load i64, ptr %5, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  store ptr %12, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #42
  %13 = call noalias dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #60
  store ptr %13, ptr %1, align 8, !tbaa !25
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store <2 x i32> zeroinitializer, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 65536, ptr %15, align 8, !tbaa !27
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(144) %16, i8 0, i64 144, i1 false)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 136
  store i32 134217732, ptr %17, align 8
  store ptr %10, ptr @stack_low, align 8, !tbaa !15
  %18 = icmp eq ptr %13, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %0
  %20 = call i32 @sigaltstack(ptr noundef nonnull %1, ptr noundef null) #42
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %26

22:                                               ; preds = %19
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %23 = call i32 @sigemptyset(ptr noundef nonnull %16) #42
  %24 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #42
  %25 = call i32 @sigaction(i32 noundef 7, ptr noundef nonnull %2, ptr noundef null) #42
  br label %26

26:                                               ; preds = %0, %19, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #42
  br label %28

27:                                               ; preds = %28
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret void

28:                                               ; preds = %26, %28
  %29 = phi i64 [ 0, %26 ], [ %37, %28 ]
  %30 = phi i64 [ 0, %26 ], [ %40, %28 ]
  %31 = shl nuw nsw i64 %30, 3
  %32 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %29
  %33 = load i16, ptr %32, align 2, !tbaa !28
  %34 = zext i16 %33 to i64
  %35 = icmp samesign ugt i64 %31, %34
  %36 = zext i1 %35 to i64
  %37 = add i64 %29, %36
  %38 = trunc i64 %37 to i8
  %39 = getelementptr inbounds nuw i8, ptr @class_of, i64 %30
  store i8 %38, ptr %39, align 1, !tbaa !19
  %40 = add nuw nsw i64 %30, 1
  %41 = icmp eq i64 %40, 1033
  br i1 %41, label %27, label %28, !llvm.loop !30
}

; Function Attrs: nofree nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #9 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !20
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = extractvalue { i64, i1 } %4, 0
  ret i64 %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #11

; Function Attrs: nounwind uwtable
define internal i64 @rt_floordiv(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  switch i64 %1, label %11 [
    i64 0, label %4
    i64 -1, label %5
  ]

4:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #12 {
  %1 = load ptr, ptr @stdout, align 8, !tbaa !17
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = load ptr, ptr @stderr, align 8, !tbaa !17
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.58, ptr noundef %3) #56
  tail call void @_Exit(i32 noundef 1) #57
  unreachable
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = shl i64 %0, 3
  %4 = icmp ne i64 %1, 0
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef %4)
  ret ptr %5
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc ptr @rt_alloc(i64 noundef %0, i1 noundef %1) unnamed_addr #0 {
  %3 = add i64 %0, 1
  %4 = load i64, ptr @allocated, align 8, !tbaa !20
  %5 = load i64, ptr @next_collection, align 8, !tbaa !20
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
  %14 = tail call noalias align 65536 ptr @aligned_alloc(i64 noundef 65536, i64 noundef range(i64 0, -65535) %13) #61
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #54
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %20, align 8
  store i64 %3, ptr %19, align 16, !tbaa !20
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i64 %12, ptr %22, align 32, !tbaa !20
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i8 %18, ptr %23, align 8, !tbaa !32
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 41
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %24, i8 0, i64 7, i1 false)
  store ptr %27, ptr %25, align 16, !tbaa !34
  store i8 0, ptr %27, align 64, !tbaa !19
  %28 = ptrtoint ptr %27 to i64
  %29 = or disjoint i64 %28, 16
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr %26, align 8, !tbaa !37
  %31 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %31, ptr %14, align 65536, !tbaa !39
  store ptr %14, ptr @blocks, align 8, !tbaa !38
  %32 = load i64, ptr @table_used, align 8, !tbaa !20
  %33 = add i64 %32, %12
  %34 = shl i64 %33, 1
  %35 = load i64, ptr @table_size, align 8, !tbaa !20
  %36 = icmp ugt i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %33)
  %38 = load ptr, ptr %26, align 8, !tbaa !37
  br label %210

39:                                               ; preds = %17
  %40 = ptrtoint ptr %14 to i64
  %41 = lshr exact i64 %40, 16
  %42 = icmp eq i64 %12, 0
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = add i64 %35, -1
  %45 = load ptr, ptr @table, align 8, !tbaa !40
  br label %49

46:                                               ; preds = %62, %39
  %47 = load i64, ptr @lowest, align 8, !tbaa !20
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
  %59 = load ptr, ptr %58, align 8, !tbaa !38
  %60 = icmp eq ptr %59, null
  %61 = add i64 %56, 1
  br i1 %60, label %62, label %54, !llvm.loop !42

62:                                               ; preds = %54
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %64 = inttoptr i64 %51 to ptr
  store ptr %64, ptr %63, align 8, !tbaa !38
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  store ptr %14, ptr %65, align 8, !tbaa !38
  %66 = add nuw nsw i64 %50, 1
  %67 = icmp eq i64 %66, %12
  br i1 %67, label %46, label %49, !llvm.loop !43

68:                                               ; preds = %46
  store i64 %40, ptr @lowest, align 8, !tbaa !20
  br label %69

69:                                               ; preds = %68, %46
  %70 = add i64 %13, %40
  %71 = load i64, ptr @highest, align 8, !tbaa !20
  %72 = icmp ugt i64 %70, %71
  br i1 %72, label %73, label %74

73:                                               ; preds = %69
  store i64 %70, ptr @highest, align 8, !tbaa !20
  br label %74

74:                                               ; preds = %73, %69
  store i64 %33, ptr @table_used, align 8, !tbaa !20
  br label %210

75:                                               ; preds = %8
  %76 = add nsw i64 %0, 8
  %77 = lshr i64 %76, 3
  %78 = getelementptr inbounds nuw i8, ptr @class_of, i64 %77
  %79 = load i8, ptr %78, align 1, !tbaa !19
  %80 = zext i8 %79 to i64
  %81 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %80
  %82 = zext i1 %1 to i64
  %83 = getelementptr inbounds nuw ptr, ptr %81, i64 %82
  %84 = load ptr, ptr %83, align 8, !tbaa !44
  %85 = icmp eq ptr %84, null
  br i1 %85, label %90, label %86

86:                                               ; preds = %75
  %87 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %88 = load i16, ptr %87, align 2, !tbaa !28
  %89 = zext i16 %88 to i64
  br label %206

90:                                               ; preds = %75
  %91 = zext i1 %1 to i8
  %92 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = load ptr, ptr %92, align 8, !tbaa !39
  br label %116

96:                                               ; preds = %90
  %97 = tail call noalias align 65536 dereferenceable_or_null(1048576) ptr @aligned_alloc(i64 noundef 65536, i64 noundef 1048576) #61
  %98 = icmp eq ptr %97, null
  br i1 %98, label %115, label %99

99:                                               ; preds = %96
  store ptr null, ptr %97, align 65536, !tbaa !39
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 65536
  store ptr %97, ptr %100, align 65536, !tbaa !39
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 131072
  store ptr %100, ptr %101, align 65536, !tbaa !39
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 196608
  store ptr %101, ptr %102, align 65536, !tbaa !39
  %103 = getelementptr inbounds nuw i8, ptr %97, i64 262144
  store ptr %102, ptr %103, align 65536, !tbaa !39
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 327680
  store ptr %103, ptr %104, align 65536, !tbaa !39
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 393216
  store ptr %104, ptr %105, align 65536, !tbaa !39
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 458752
  store ptr %105, ptr %106, align 65536, !tbaa !39
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 524288
  store ptr %106, ptr %107, align 65536, !tbaa !39
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 589824
  store ptr %107, ptr %108, align 65536, !tbaa !39
  %109 = getelementptr inbounds nuw i8, ptr %97, i64 655360
  store ptr %108, ptr %109, align 65536, !tbaa !39
  %110 = getelementptr inbounds nuw i8, ptr %97, i64 720896
  store ptr %109, ptr %110, align 65536, !tbaa !39
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 786432
  store ptr %110, ptr %111, align 65536, !tbaa !39
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 851968
  store ptr %111, ptr %112, align 65536, !tbaa !39
  %113 = getelementptr inbounds nuw i8, ptr %97, i64 917504
  store ptr %112, ptr %113, align 65536, !tbaa !39
  %114 = getelementptr inbounds nuw i8, ptr %97, i64 983040
  store ptr %113, ptr %114, align 65536, !tbaa !39
  br label %116

115:                                              ; preds = %96
  tail call fastcc void @out_of_memory() #54
  unreachable

116:                                              ; preds = %99, %94
  %117 = phi ptr [ %113, %99 ], [ %95, %94 ]
  %118 = phi ptr [ %114, %99 ], [ %92, %94 ]
  store ptr %117, ptr @spare_blocks, align 8, !tbaa !38
  %119 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %120 = load i16, ptr %119, align 2, !tbaa !28
  %121 = zext i16 %120 to i64
  %122 = zext i16 %120 to i32
  %123 = add nuw nsw i32 %122, 1
  %124 = udiv i32 65456, %123
  %125 = zext nneg i32 %124 to i64
  %126 = add nuw nsw i64 %121, 4294967295
  %127 = udiv i64 %126, %121
  store ptr null, ptr %118, align 8, !tbaa !38
  %128 = getelementptr inbounds nuw i8, ptr %118, i64 8
  store i64 %127, ptr %128, align 8, !tbaa !20
  %129 = getelementptr inbounds nuw i8, ptr %118, i64 16
  store i64 %121, ptr %129, align 8, !tbaa !20
  %130 = getelementptr inbounds nuw i8, ptr %118, i64 24
  store i64 %125, ptr %130, align 8, !tbaa !20
  %131 = getelementptr inbounds nuw i8, ptr %118, i64 32
  store i64 1, ptr %131, align 8, !tbaa !20
  %132 = getelementptr inbounds nuw i8, ptr %118, i64 40
  store i8 %91, ptr %132, align 8, !tbaa !32
  %133 = getelementptr inbounds nuw i8, ptr %118, i64 41
  %134 = getelementptr inbounds nuw i8, ptr %118, i64 48
  %135 = getelementptr inbounds nuw i8, ptr %118, i64 56
  %136 = getelementptr inbounds nuw i8, ptr %118, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %133, i8 0, i64 7, i1 false)
  store ptr %136, ptr %134, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %136, i8 0, i64 %125, i1 false)
  %137 = ptrtoint ptr %136 to i64
  %138 = add i64 %137, 15
  %139 = add i64 %138, %125
  %140 = and i64 %139, -16
  %141 = inttoptr i64 %140 to ptr
  store ptr %141, ptr %135, align 8, !tbaa !37
  %142 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %142, ptr %118, align 8, !tbaa !39
  store ptr %118, ptr @blocks, align 8, !tbaa !38
  %143 = load i64, ptr @table_used, align 8, !tbaa !20
  %144 = add i64 %143, 1
  %145 = shl i64 %144, 1
  %146 = load i64, ptr @table_size, align 8, !tbaa !20
  %147 = icmp ugt i64 %145, %146
  br i1 %147, label %148, label %151

148:                                              ; preds = %116
  tail call fastcc void @table_rebuild(i64 noundef %144)
  %149 = load ptr, ptr %135, align 8, !tbaa !37
  %150 = load ptr, ptr %83, align 8, !tbaa !44
  br label %179

151:                                              ; preds = %116
  %152 = ptrtoint ptr %118 to i64
  %153 = lshr i64 %152, 16
  %154 = add i64 %146, -1
  %155 = load ptr, ptr @table, align 8, !tbaa !40
  %156 = mul i64 %153, -7046029254386353131
  %157 = lshr i64 %156, 20
  br label %158

158:                                              ; preds = %158, %151
  %159 = phi i64 [ %157, %151 ], [ %165, %158 ]
  %160 = and i64 %159, %154
  %161 = shl i64 %160, 4
  %162 = getelementptr inbounds nuw i8, ptr %155, i64 %161
  %163 = load ptr, ptr %162, align 8, !tbaa !38
  %164 = icmp eq ptr %163, null
  %165 = add i64 %160, 1
  br i1 %164, label %166, label %158, !llvm.loop !42

166:                                              ; preds = %158
  %167 = getelementptr inbounds nuw i8, ptr %155, i64 %161
  %168 = inttoptr i64 %153 to ptr
  store ptr %168, ptr %167, align 8, !tbaa !38
  %169 = getelementptr inbounds nuw i8, ptr %167, i64 8
  store ptr %118, ptr %169, align 8, !tbaa !38
  %170 = load i64, ptr @lowest, align 8, !tbaa !20
  %171 = icmp ugt i64 %170, %152
  br i1 %171, label %172, label %173

172:                                              ; preds = %166
  store i64 %152, ptr @lowest, align 8, !tbaa !20
  br label %173

173:                                              ; preds = %172, %166
  %174 = add i64 %152, 65536
  %175 = load i64, ptr @highest, align 8, !tbaa !20
  %176 = icmp ugt i64 %174, %175
  br i1 %176, label %177, label %178

177:                                              ; preds = %173
  store i64 %174, ptr @highest, align 8, !tbaa !20
  br label %178

178:                                              ; preds = %177, %173
  store i64 %144, ptr @table_used, align 8, !tbaa !20
  br label %179

179:                                              ; preds = %148, %178
  %180 = phi ptr [ null, %178 ], [ %150, %148 ]
  %181 = phi ptr [ %141, %178 ], [ %149, %148 ]
  %182 = and i64 %125, 65534
  %183 = and i64 %125, 1
  br label %184

184:                                              ; preds = %184, %179
  %185 = phi i64 [ 0, %179 ], [ %194, %184 ]
  %186 = phi ptr [ %180, %179 ], [ %193, %184 ]
  %187 = sub i64 %125, %185
  %188 = add i64 %187, -1
  %189 = add i64 %187, -2
  %190 = mul i64 %188, %121
  %191 = mul i64 %189, %121
  %192 = getelementptr inbounds nuw i8, ptr %181, i64 %190
  %193 = getelementptr inbounds nuw i8, ptr %181, i64 %191
  store ptr %186, ptr %192, align 8, !tbaa !46
  store ptr %192, ptr %193, align 8, !tbaa !46
  %194 = add nuw i64 %185, 2
  %195 = icmp eq i64 %194, %182
  br i1 %195, label %196, label %184, !llvm.loop !48

196:                                              ; preds = %184
  %197 = icmp eq i64 %182, %125
  br i1 %197, label %205, label %198

198:                                              ; preds = %196, %198
  %199 = phi ptr [ %203, %198 ], [ %193, %196 ]
  %200 = phi i64 [ %201, %198 ], [ %183, %196 ]
  %201 = add i64 %200, -1
  %202 = mul i64 %201, %121
  %203 = getelementptr inbounds nuw i8, ptr %181, i64 %202
  store ptr %199, ptr %203, align 8, !tbaa !46
  %204 = icmp eq i64 %201, 0
  br i1 %204, label %205, label %198, !llvm.loop !51

205:                                              ; preds = %198, %196
  store ptr %181, ptr %83, align 8, !tbaa !44
  br label %206

206:                                              ; preds = %86, %205
  %207 = phi i64 [ %89, %86 ], [ %121, %205 ]
  %208 = phi ptr [ %84, %86 ], [ %181, %205 ]
  %209 = load ptr, ptr %208, align 8, !tbaa !46
  store ptr %209, ptr %83, align 8, !tbaa !44
  br label %210

210:                                              ; preds = %74, %37, %206
  %211 = phi i64 [ %207, %206 ], [ %3, %37 ], [ %3, %74 ]
  %212 = phi ptr [ %208, %206 ], [ %38, %37 ], [ %30, %74 ]
  %213 = load i64, ptr @allocated, align 8, !tbaa !20
  %214 = add i64 %213, %211
  store i64 %214, ptr @allocated, align 8, !tbaa !20
  br i1 %1, label %215, label %216

215:                                              ; preds = %210
  tail call void @llvm.memset.p0.i64(ptr align 1 %212, i8 0, i64 %211, i1 false)
  br label %216

216:                                              ; preds = %215, %210
  ret ptr %212
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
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
  br i1 %17, label %18, label %6, !llvm.loop !52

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
  br i1 %44, label %45, label %31, !llvm.loop !53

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
  br i1 %58, label %59, label %50, !llvm.loop !54

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %23, %21 ], [ %29, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  %61 = add i64 %60, 1
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %62, ptr nonnull readonly align 4 %3, i64 %60, i1 false)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 %60
  store i8 0, ptr %63, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret ptr %62
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #58
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 1 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  ret ptr %5
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #9 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 15, double noundef %1)
  %4 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #42
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 16, double noundef %1)
  %8 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #42
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.59, i32 noundef 17, double noundef %1)
  %12 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #42
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.60) #58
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.va_start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef nonnull align 8 dereferenceable(32) %4, i64 32, i1 false), !tbaa.struct !55
  %6 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull %5) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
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
  %4 = alloca [20 x i8], align 1
  %5 = alloca [512 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %6 = icmp sgt i64 %0, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  store i8 0, ptr %5, align 4, !tbaa !19
  br label %108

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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #58
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !57

26:                                               ; preds = %8
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef false)
  br label %28

28:                                               ; preds = %8, %26
  %29 = phi ptr [ %27, %26 ], [ %5, %8 ]
  br label %32

30:                                               ; preds = %103
  store i8 0, ptr %105, align 1, !tbaa !19
  %31 = icmp eq ptr %29, %5
  br i1 %31, label %108, label %116

32:                                               ; preds = %28, %103
  %33 = phi i64 [ %106, %103 ], [ 0, %28 ]
  %34 = phi ptr [ %105, %103 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 %33
  %36 = load i8, ptr %35, align 1, !tbaa !19
  %37 = getelementptr inbounds nuw i64, ptr %2, i64 %33
  switch i8 %36, label %99 [
    i8 105, label %38
    i8 102, label %96
  ]

38:                                               ; preds = %32
  %39 = load i64, ptr %37, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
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
  br i1 %52, label %53, label %41, !llvm.loop !52

53:                                               ; preds = %41
  %54 = icmp slt i64 %39, 0
  br i1 %54, label %55, label %56

55:                                               ; preds = %53
  store i8 45, ptr %34, align 1, !tbaa !19
  br label %56

56:                                               ; preds = %55, %53
  %57 = phi i64 [ 1, %55 ], [ 0, %53 ]
  %58 = icmp eq i64 %50, 0
  br i1 %58, label %94, label %59

59:                                               ; preds = %56
  %60 = icmp ult i64 %50, 32
  br i1 %60, label %82, label %61

61:                                               ; preds = %59
  %62 = and i64 %50, -32
  %63 = or disjoint i64 %57, %62
  %64 = and i64 %50, 31
  %65 = getelementptr inbounds nuw i8, ptr %34, i64 %57
  br label %66

66:                                               ; preds = %66, %61
  %67 = phi i64 [ 0, %61 ], [ %78, %66 ]
  %68 = sub i64 %42, %67
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 %68
  %70 = getelementptr inbounds i8, ptr %69, i64 -15
  %71 = getelementptr inbounds i8, ptr %69, i64 -31
  %72 = load <16 x i8>, ptr %70, align 1, !tbaa !19
  %73 = load <16 x i8>, ptr %71, align 1, !tbaa !19
  %74 = shufflevector <16 x i8> %72, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %75 = shufflevector <16 x i8> %73, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %76 = getelementptr inbounds nuw i8, ptr %65, i64 %67
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 16
  store <16 x i8> %74, ptr %76, align 1, !tbaa !19
  store <16 x i8> %75, ptr %77, align 1, !tbaa !19
  %78 = add nuw i64 %67, 32
  %79 = icmp eq i64 %78, %62
  br i1 %79, label %80, label %66, !llvm.loop !58

80:                                               ; preds = %66
  %81 = icmp eq i64 %50, %62
  br i1 %81, label %94, label %82

82:                                               ; preds = %59, %80
  %83 = phi i64 [ %57, %59 ], [ %63, %80 ]
  %84 = phi i64 [ %50, %59 ], [ %64, %80 ]
  br label %85

85:                                               ; preds = %82, %85
  %86 = phi i64 [ %91, %85 ], [ %83, %82 ]
  %87 = phi i64 [ %88, %85 ], [ %84, %82 ]
  %88 = add i64 %87, -1
  %89 = getelementptr inbounds nuw i8, ptr %4, i64 %88
  %90 = load i8, ptr %89, align 1, !tbaa !19
  %91 = add i64 %86, 1
  %92 = getelementptr inbounds nuw i8, ptr %34, i64 %86
  store i8 %90, ptr %92, align 1, !tbaa !19
  %93 = icmp eq i64 %88, 0
  br i1 %93, label %94, label %85, !llvm.loop !59

94:                                               ; preds = %85, %80, %56
  %95 = phi i64 [ %57, %56 ], [ %63, %80 ], [ %91, %85 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %103

96:                                               ; preds = %32
  %97 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %97)
  %98 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #58
  br label %103

99:                                               ; preds = %32
  %100 = load i64, ptr %37, align 8, !tbaa !20
  %101 = inttoptr i64 %100 to ptr
  %102 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %101) #58
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %101, i64 %102, i1 false)
  br label %103

103:                                              ; preds = %94, %99, %96
  %104 = phi i64 [ %95, %94 ], [ %102, %99 ], [ %98, %96 ]
  %105 = getelementptr inbounds nuw i8, ptr %34, i64 %104
  %106 = add nuw nsw i64 %33, 1
  %107 = icmp eq i64 %106, %0
  br i1 %107, label %30, label %32, !llvm.loop !60

108:                                              ; preds = %7, %30
  %109 = phi ptr [ %5, %7 ], [ %105, %30 ]
  %110 = ptrtoint ptr %109 to i64
  %111 = ptrtoint ptr %5 to i64
  %112 = sub i64 %110, %111
  %113 = add i64 %112, 1
  %114 = call fastcc ptr @rt_alloc(i64 noundef %113, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %114, ptr nonnull readonly align 4 %5, i64 %112, i1 false)
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 %112
  store i8 0, ptr %115, align 1, !tbaa !19
  br label %116

116:                                              ; preds = %30, %108
  %117 = phi ptr [ %114, %108 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  ret ptr %117
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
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
  br i1 %22, label %15, label %17, !llvm.loop !61

23:                                               ; preds = %2, %15
  %24 = phi ptr [ %14, %15 ], [ @.str.9, %2 ]
  ret ptr %24
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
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
  br i1 %13, label %14, label %4, !llvm.loop !62

14:                                               ; preds = %4, %1
  %15 = phi i64 [ 0, %1 ], [ %10, %4 ]
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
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
  br i1 %15, label %16, label %6, !llvm.loop !62

16:                                               ; preds = %6
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %12, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %12
  br i1 %20, label %23, label %21

21:                                               ; preds = %3, %16
  %22 = phi i64 [ %12, %16 ], [ 0, %3 ]
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #54
  unreachable

23:                                               ; preds = %16
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %29, label %40

25:                                               ; preds = %33
  %26 = icmp ult i64 %31, 2
  %27 = icmp eq i8 %36, 0
  %28 = or i1 %26, %27
  br i1 %28, label %38, label %29, !llvm.loop !63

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
  br i1 %37, label %33, label %25, !llvm.loop !64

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
  br i1 %46, label %42, label %47, !llvm.loop !64

47:                                               ; preds = %42, %38
  %48 = phi ptr [ %35, %38 ], [ %41, %42 ]
  %49 = phi ptr [ %35, %38 ], [ %44, %42 ]
  %50 = ptrtoint ptr %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = sub i64 %50, %51
  %53 = add i64 %52, 1
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %48, i64 %52, i1 false)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %52
  store i8 0, ptr %55, align 1, !tbaa !19
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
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
  br i1 %15, label %16, label %6, !llvm.loop !62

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
  br i1 %34, label %35, label %46, !llvm.loop !63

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
  br i1 %45, label %41, label %33, !llvm.loop !64

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !63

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
  br i1 %62, label %58, label %50, !llvm.loop !64

63:                                               ; preds = %50, %52
  %64 = phi ptr [ %55, %52 ], [ %60, %50 ]
  %65 = ptrtoint ptr %64 to i64
  %66 = ptrtoint ptr %48 to i64
  %67 = sub i64 %65, %66
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @rt_alloc(i64 noundef %68, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %69, ptr nonnull readonly align 1 %48, i64 %67, i1 false)
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 %67
  store i8 0, ptr %70, align 1, !tbaa !19
  br label %71

71:                                               ; preds = %16, %63
  %72 = phi ptr [ %69, %63 ], [ @.str.9, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #58
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #58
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
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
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
  br i1 %32, label %33, label %17, !llvm.loop !65

33:                                               ; preds = %17
  %34 = add <16 x i64> %30, %29
  %35 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %34)
  %36 = icmp eq i64 %10, %16
  br i1 %36, label %71, label %37

37:                                               ; preds = %33
  %38 = getelementptr i8, ptr %0, i64 %16
  %39 = icmp eq i64 %15, 0
  br i1 %39, label %59, label %40, !prof !66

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
  br i1 %55, label %56, label %46, !llvm.loop !67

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
  br i1 %70, label %71, label %62, !llvm.loop !68

71:                                               ; preds = %62, %33, %56, %7, %2
  %72 = phi i64 [ -1, %2 ], [ 0, %7 ], [ %57, %56 ], [ %35, %33 ], [ %68, %62 ]
  ret i64 %72
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #58
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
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
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #58
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !69

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %32, %19
  %29 = phi ptr [ %0, %19 ], [ %41, %32 ]
  %30 = phi ptr [ %25, %19 ], [ %40, %32 ]
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29) #42
  br label %44

32:                                               ; preds = %19, %32
  %33 = phi ptr [ %42, %32 ], [ %26, %19 ]
  %34 = phi ptr [ %40, %32 ], [ %25, %19 ]
  %35 = phi ptr [ %41, %32 ], [ %0, %19 ]
  %36 = ptrtoint ptr %33 to i64
  %37 = ptrtoint ptr %35 to i64
  %38 = sub i64 %36, %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %35, i64 %38, i1 false)
  %39 = getelementptr inbounds i8, ptr %34, i64 %38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull align 1 %2, i64 %5, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %5
  %41 = getelementptr inbounds nuw i8, ptr %33, i64 %4
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #58
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !70

44:                                               ; preds = %7, %10, %3, %28
  %45 = phi ptr [ %25, %28 ], [ %0, %3 ], [ %0, %10 ], [ %0, %7 ]
  ret ptr %45
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #19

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
  br label %2, !llvm.loop !71

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #58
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
  br i1 %17, label %18, label %10, !llvm.loop !72

18:                                               ; preds = %15, %10, %7
  %19 = phi i64 [ 0, %7 ], [ %11, %10 ], [ 0, %15 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr nonnull readonly align 1 %3, i64 %19, i1 false)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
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
  br i1 %18, label %19, label %8, !llvm.loop !73

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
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
  br i1 %18, label %19, label %8, !llvm.loop !73

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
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
  br i1 %35, label %8, label %9, !llvm.loop !74
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %4 = tail call ptr @__errno_location() #59
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10) #42
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4, !tbaa !6
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %8
  %12 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.10) #58
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %19, label %16

16:                                               ; preds = %11, %8, %2
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %18 = tail call ptr @rt_join(ptr noundef %17, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %18, i32 noundef %1) #54
  unreachable

19:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret i64 %5
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #42
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.10) #58
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.12)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #54
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret double %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #21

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

; Function Attrs: nounwind uwtable
define internal ptr @rt_list(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = add i64 %0, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %0, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %0, ptr %11, align 8, !tbaa !20
  br label %18

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %1, ptr %13, align 8, !tbaa !75
  %14 = icmp eq i64 %0, 0
  br i1 %14, label %23, label %15

15:                                               ; preds = %12
  %16 = icmp ne i64 %1, 0
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef %16)
  br label %18

18:                                               ; preds = %9, %15
  %19 = phi ptr [ %17, %15 ], [ %10, %9 ]
  %20 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %21 = phi i64 [ %0, %15 ], [ %1, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %19, ptr %22, align 8, !tbaa !78
  br label %23

23:                                               ; preds = %18, %12
  %24 = phi i64 [ 8, %12 ], [ %20, %18 ]
  %25 = phi i64 [ %0, %12 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = load i64, ptr %0, align 8, !tbaa !79
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !80
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !20
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #54
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !80
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = load i64, ptr %0, align 8, !tbaa !79
  %6 = icmp ult i64 %1, %5
  br i1 %6, label %13, label %7

7:                                                ; preds = %4
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %5, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %5
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #54
  unreachable

13:                                               ; preds = %7, %4
  %14 = phi i64 [ %1, %4 ], [ %10, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !80
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !79
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !81
  %6 = icmp eq i64 %3, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %8 = load i64, ptr %0, align 8, !tbaa !79
  br label %9

9:                                                ; preds = %7, %2
  %10 = phi i64 [ %8, %7 ], [ %3, %2 ]
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !80
  %13 = add nsw i64 %10, 1
  store i64 %13, ptr %0, align 8, !tbaa !79
  %14 = getelementptr inbounds i64, ptr %12, i64 %10
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(none) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !81
  %4 = icmp eq i64 %3, 0
  %5 = shl nsw i64 %3, 1
  %6 = select i1 %4, i64 4, i64 %5
  %7 = shl i64 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !75
  %10 = icmp ne i64 %9, 0
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef %10)
  %12 = load i64, ptr %0, align 8, !tbaa !79
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !80
  %17 = shl i64 %12, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %16, i64 %17, i1 false)
  br label %18

18:                                               ; preds = %14, %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr %11, ptr %19, align 8, !tbaa !80
  store i64 %6, ptr %2, align 8, !tbaa !81
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %1, align 8, !tbaa !79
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
  %12 = load ptr, ptr %6, align 8, !tbaa !80
  %13 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = load i64, ptr %0, align 8, !tbaa !79
  %16 = load i64, ptr %7, align 8, !tbaa !81
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %19 = load i64, ptr %0, align 8, !tbaa !79
  br label %20

20:                                               ; preds = %10, %18
  %21 = phi i64 [ %19, %18 ], [ %15, %10 ]
  %22 = load ptr, ptr %8, align 8, !tbaa !80
  %23 = add nsw i64 %21, 1
  store i64 %23, ptr %0, align 8, !tbaa !79
  %24 = getelementptr inbounds i64, ptr %22, i64 %21
  store i64 %14, ptr %24, align 8, !tbaa !20
  %25 = add nuw nsw i64 %11, 1
  %26 = icmp eq i64 %25, %3
  br i1 %26, label %9, label %10, !llvm.loop !82
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !81
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %3
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %0, align 8, !tbaa !79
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
  %19 = load ptr, ptr %18, align 8, !tbaa !80
  %20 = add nsw i64 %11, 1
  store i64 %20, ptr %0, align 8, !tbaa !79
  %21 = getelementptr inbounds i64, ptr %19, i64 %11
  store i64 %2, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !79
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %23, ptr align 8 %22, i64 %27, i1 false)
  %28 = load ptr, ptr %18, align 8, !tbaa !80
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #54
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !80
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !79
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %13, ptr nonnull align 8 %16, i64 %18, i1 false)
  %19 = load ptr, ptr %11, align 8, !tbaa !80
  %20 = load i64, ptr %0, align 8, !tbaa !79
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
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
  %21 = load i64, ptr %20, align 8, !tbaa !75
  %22 = add i64 %19, -1
  %23 = icmp ult i64 %22, 8
  %24 = shl i64 %19, 3
  %25 = add i64 %24, 32
  %26 = select i1 %23, i64 %25, i64 32
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !75
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !78
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !20
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !20
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !20
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !78
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !20
  br i1 %17, label %40, label %47

40:                                               ; preds = %30, %35
  %41 = phi ptr [ %32, %30 ], [ %36, %35 ]
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !80
  %44 = getelementptr inbounds i64, ptr %43, i64 %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %41, ptr align 8 %44, i64 %24, i1 false)
  br label %47

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %46, align 8, !tbaa !20
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !79
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %33

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !80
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
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #58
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
  br i1 %32, label %33, label %11, !llvm.loop !83

33:                                               ; preds = %27, %30, %3
  %34 = phi i64 [ -1, %3 ], [ -1, %30 ], [ %12, %27 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = and i64 %2, 4
  %6 = icmp eq i64 %5, 0
  %7 = and i64 %2, -5
  %8 = tail call i64 @llvm.smin.i64(i64 %4, i64 0)
  %9 = icmp slt i64 %4, 0
  %10 = add nsw i64 %8, %4
  %11 = tail call i64 @llvm.smax.i64(i64 %10, i64 0)
  %12 = icmp sgt i64 %11, %8
  %13 = sub nsw i64 %11, %8
  %14 = select i1 %12, i64 %13, i64 0
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !75
  %17 = add nsw i64 %14, -1
  %18 = icmp ult i64 %17, 8
  %19 = shl i64 %14, 3
  %20 = add i64 %19, 32
  %21 = select i1 %18, i64 %20, i64 32
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef true)
  br i1 %18, label %30, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %24, align 8, !tbaa !75
  br i1 %12, label %25, label %40

25:                                               ; preds = %23
  %26 = icmp ne i64 %16, 0
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef %26)
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %27, ptr %28, align 8, !tbaa !78
  %29 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %13, ptr %29, align 8, !tbaa !20
  br label %35

30:                                               ; preds = %3
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 32
  store i64 0, ptr %22, align 8, !tbaa !20
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %14, ptr %32, align 8, !tbaa !20
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %31, ptr %33, align 8, !tbaa !78
  %34 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %34, align 8, !tbaa !20
  br i1 %12, label %35, label %42

35:                                               ; preds = %30, %25
  %36 = phi ptr [ %27, %25 ], [ %31, %30 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !80
  %39 = getelementptr inbounds i64, ptr %38, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %36, ptr align 8 %39, i64 %19, i1 false)
  br label %42

40:                                               ; preds = %23
  %41 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 0, ptr %41, align 8, !tbaa !20
  br label %42

42:                                               ; preds = %30, %35, %40
  store i64 %14, ptr %22, align 8, !tbaa !79
  %43 = load i64, ptr %1, align 8, !tbaa !79
  %44 = tail call i64 @llvm.smin.i64(i64 %43, i64 0)
  %45 = select i1 %9, i64 %43, i64 0
  %46 = add nsw i64 %45, %4
  %47 = icmp slt i64 %46, 0
  %48 = tail call i64 @llvm.smin.i64(i64 %46, i64 %43)
  %49 = select i1 %47, i64 0, i64 %48
  %50 = icmp sgt i64 %49, %44
  %51 = sub nsw i64 %49, %44
  %52 = select i1 %50, i64 %51, i64 0
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %54 = load i64, ptr %53, align 8, !tbaa !75
  %55 = add i64 %52, -1
  %56 = icmp ult i64 %55, 8
  %57 = shl i64 %52, 3
  %58 = add i64 %57, 32
  %59 = select i1 %56, i64 %58, i64 32
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef true)
  br i1 %56, label %68, label %61

61:                                               ; preds = %42
  %62 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %62, align 8, !tbaa !75
  br i1 %50, label %63, label %78

63:                                               ; preds = %61
  %64 = icmp ne i64 %54, 0
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef %64)
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %65, ptr %66, align 8, !tbaa !78
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %51, ptr %67, align 8, !tbaa !20
  br label %73

68:                                               ; preds = %42
  %69 = getelementptr inbounds nuw i8, ptr %60, i64 32
  store i64 0, ptr %60, align 8, !tbaa !20
  %70 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %52, ptr %70, align 8, !tbaa !20
  %71 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %69, ptr %71, align 8, !tbaa !78
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %72, align 8, !tbaa !20
  br i1 %50, label %73, label %80

73:                                               ; preds = %68, %63
  %74 = phi ptr [ %65, %63 ], [ %69, %68 ]
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !80
  %77 = getelementptr inbounds i64, ptr %76, i64 %44
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %74, ptr align 8 %77, i64 %57, i1 false)
  br label %80

78:                                               ; preds = %61
  %79 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 0, ptr %79, align 8, !tbaa !20
  br label %80

80:                                               ; preds = %68, %73, %78
  store i64 %52, ptr %60, align 8, !tbaa !79
  %81 = load i64, ptr %15, align 8, !tbaa !75
  %82 = add i64 %4, -1
  %83 = icmp ult i64 %82, 8
  %84 = shl i64 %4, 3
  %85 = add i64 %84, 32
  %86 = select i1 %83, i64 %85, i64 32
  %87 = tail call fastcc ptr @rt_alloc(i64 noundef %86, i1 noundef true)
  br i1 %83, label %88, label %91

88:                                               ; preds = %80
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 32
  store i64 0, ptr %87, align 8, !tbaa !20
  %90 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 %4, ptr %90, align 8, !tbaa !20
  br label %104

91:                                               ; preds = %80
  %92 = getelementptr inbounds nuw i8, ptr %87, i64 24
  store i64 %81, ptr %92, align 8, !tbaa !75
  %93 = icmp eq i64 %4, 0
  br i1 %93, label %94, label %101

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 0, ptr %95, align 8, !tbaa !20
  %96 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %97 = load i64, ptr %96, align 8, !tbaa !75
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 24
  store i64 %97, ptr %99, align 8, !tbaa !75
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 8
  store i64 0, ptr %100, align 8, !tbaa !20
  br label %211

101:                                              ; preds = %91
  %102 = icmp ne i64 %81, 0
  %103 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef %102)
  br label %104

104:                                              ; preds = %88, %101
  %105 = phi ptr [ %103, %101 ], [ %89, %88 ]
  %106 = phi i64 [ 8, %101 ], [ 24, %88 ]
  %107 = phi i64 [ %4, %101 ], [ %81, %88 ]
  %108 = getelementptr inbounds nuw i8, ptr %87, i64 16
  store ptr %105, ptr %108, align 8, !tbaa !78
  %109 = getelementptr inbounds nuw i8, ptr %87, i64 %106
  store i64 %107, ptr %109, align 8, !tbaa !20
  %110 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %111 = load i64, ptr %110, align 8, !tbaa !75
  %112 = tail call fastcc ptr @rt_alloc(i64 noundef %86, i1 noundef true)
  br i1 %83, label %113, label %116

113:                                              ; preds = %104
  %114 = getelementptr inbounds nuw i8, ptr %112, i64 32
  store i64 0, ptr %112, align 8, !tbaa !20
  %115 = getelementptr inbounds nuw i8, ptr %112, i64 8
  store i64 %4, ptr %115, align 8, !tbaa !20
  br label %120

116:                                              ; preds = %104
  %117 = getelementptr inbounds nuw i8, ptr %112, i64 24
  store i64 %111, ptr %117, align 8, !tbaa !75
  %118 = icmp ne i64 %111, 0
  %119 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef %118)
  br label %120

120:                                              ; preds = %113, %116
  %121 = phi ptr [ %119, %116 ], [ %114, %113 ]
  %122 = phi i64 [ 8, %116 ], [ 24, %113 ]
  %123 = phi i64 [ %4, %116 ], [ %111, %113 ]
  %124 = getelementptr inbounds nuw i8, ptr %112, i64 16
  store ptr %121, ptr %124, align 8, !tbaa !78
  %125 = getelementptr inbounds nuw i8, ptr %112, i64 %122
  store i64 %123, ptr %125, align 8, !tbaa !20
  %126 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !80
  %128 = icmp sgt i64 %4, 1
  br i1 %128, label %129, label %211

129:                                              ; preds = %120
  %130 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !80
  %132 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %133 = load ptr, ptr %132, align 8, !tbaa !80
  %134 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !80
  br label %136

136:                                              ; preds = %145, %129
  %137 = phi ptr [ %127, %129 ], [ %141, %145 ]
  %138 = phi ptr [ %135, %129 ], [ %140, %145 ]
  %139 = phi i64 [ 1, %129 ], [ %142, %145 ]
  %140 = phi ptr [ %131, %129 ], [ %138, %145 ]
  %141 = phi ptr [ %133, %129 ], [ %137, %145 ]
  %142 = shl i64 %139, 1
  br label %147

143:                                              ; preds = %145
  %144 = icmp eq ptr %141, %127
  br i1 %144, label %211, label %210

145:                                              ; preds = %158
  %146 = icmp slt i64 %142, %4
  br i1 %146, label %136, label %143, !llvm.loop !84

147:                                              ; preds = %136, %158
  %148 = phi i64 [ %139, %136 ], [ %161, %158 ]
  %149 = phi i64 [ 0, %136 ], [ %159, %158 ]
  %150 = tail call i64 @llvm.smin.i64(i64 %4, i64 %148)
  %151 = add nsw i64 %139, %150
  %152 = tail call i64 @llvm.smin.i64(i64 %4, i64 %151)
  %153 = add nsw i64 %149, %139
  %154 = tail call i64 @llvm.smin.i64(i64 %153, i64 %4)
  %155 = add nsw i64 %154, %139
  %156 = tail call i64 @llvm.smin.i64(i64 %155, i64 %4)
  %157 = icmp slt i64 %149, %156
  br i1 %157, label %162, label %158

158:                                              ; preds = %198, %147
  %159 = add nsw i64 %149, %142
  %160 = icmp slt i64 %159, %4
  %161 = add i64 %148, %142
  br i1 %160, label %147, label %145, !llvm.loop !85

162:                                              ; preds = %147, %198
  %163 = phi i64 [ %208, %198 ], [ %149, %147 ]
  %164 = phi i64 [ %200, %198 ], [ %154, %147 ]
  %165 = phi i64 [ %199, %198 ], [ %149, %147 ]
  %166 = icmp slt i64 %165, %154
  br i1 %166, label %167, label %196

167:                                              ; preds = %162
  %168 = icmp slt i64 %164, %156
  br i1 %168, label %169, label %194

169:                                              ; preds = %167
  %170 = getelementptr inbounds i64, ptr %138, i64 %165
  %171 = load i64, ptr %170, align 8, !tbaa !20
  %172 = getelementptr inbounds i64, ptr %138, i64 %164
  %173 = load i64, ptr %172, align 8, !tbaa !20
  switch i64 %7, label %186 [
    i64 2, label %174
    i64 1, label %178
  ]

174:                                              ; preds = %169
  %175 = inttoptr i64 %171 to ptr
  %176 = inttoptr i64 %173 to ptr
  %177 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %175, ptr noundef nonnull dereferenceable(1) %176) #58
  br label %188

178:                                              ; preds = %169
  %179 = bitcast i64 %171 to double
  %180 = bitcast i64 %173 to double
  %181 = fcmp ogt double %179, %180
  %182 = zext i1 %181 to i32
  %183 = fcmp olt double %179, %180
  %184 = sext i1 %183 to i32
  %185 = add nsw i32 %184, %182
  br label %188

186:                                              ; preds = %169
  %187 = tail call i32 @llvm.scmp.i32.i64(i64 %171, i64 %173)
  br label %188

188:                                              ; preds = %174, %178, %186
  %189 = phi i32 [ %177, %174 ], [ %185, %178 ], [ %187, %186 ]
  %190 = sext i32 %189 to i64
  %191 = sub nsw i64 0, %190
  %192 = select i1 %6, i64 %190, i64 %191
  %193 = icmp slt i64 %192, 1
  br i1 %193, label %194, label %196

194:                                              ; preds = %188, %167
  %195 = add nsw i64 %165, 1
  br label %198

196:                                              ; preds = %188, %162
  %197 = add nsw i64 %164, 1
  br label %198

198:                                              ; preds = %196, %194
  %199 = phi i64 [ %195, %194 ], [ %165, %196 ]
  %200 = phi i64 [ %164, %194 ], [ %197, %196 ]
  %201 = phi i64 [ %165, %194 ], [ %164, %196 ]
  %202 = getelementptr inbounds i64, ptr %137, i64 %201
  %203 = load i64, ptr %202, align 8, !tbaa !20
  %204 = getelementptr inbounds i64, ptr %141, i64 %163
  store i64 %203, ptr %204, align 8, !tbaa !20
  %205 = getelementptr inbounds i64, ptr %138, i64 %201
  %206 = load i64, ptr %205, align 8, !tbaa !20
  %207 = getelementptr inbounds i64, ptr %140, i64 %163
  store i64 %206, ptr %207, align 8, !tbaa !20
  %208 = add nsw i64 %163, 1
  %209 = icmp eq i64 %208, %152
  br i1 %209, label %158, label %162, !llvm.loop !86

210:                                              ; preds = %143
  store i64 %4, ptr %87, align 8, !tbaa !79
  br label %211

211:                                              ; preds = %94, %120, %143, %210
  %212 = phi ptr [ %87, %210 ], [ %22, %143 ], [ %22, %120 ], [ %22, %94 ]
  ret ptr %212
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !79
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !75
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !75
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !78
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i64, ptr %0, align 8, !tbaa !79
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %31, label %36

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !80
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !80
  br label %38

36:                                               ; preds = %38, %25
  %37 = phi i64 [ %29, %25 ], [ %47, %38 ]
  store i64 %37, ptr %10, align 8, !tbaa !79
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
  %47 = load i64, ptr %0, align 8, !tbaa !79
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !87
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !80
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #58
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef false)
  %17 = load i64, ptr %0, align 8, !tbaa !79
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !80
  %22 = load i64, ptr %21, align 8, !tbaa !20
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #58
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr nonnull align 1 %23, i64 %24, i1 false)
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !79
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !20
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #58
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !88

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !19
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr nonnull align 1 %1, i64 %3, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !80
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !20
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #58
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull align 1 %48, i64 %49, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 %49
  %51 = add nuw nsw i64 %42, 1
  %52 = load i64, ptr %0, align 8, !tbaa !79
  %53 = icmp slt i64 %51, %52
  br i1 %53, label %41, label %39, !llvm.loop !90
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_top(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = or i64 %1, 4
  %5 = tail call ptr @rt_list_sort(ptr noundef %0, ptr noundef %0, i64 noundef %4)
  %6 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %7 = load i64, ptr %5, align 8, !tbaa !79
  %8 = tail call i64 @llvm.smin.i64(i64 %7, i64 0)
  %9 = tail call i64 @llvm.smin.i64(i64 %6, i64 %7)
  %10 = icmp sgt i64 %9, 0
  %11 = sub nsw i64 %9, %8
  %12 = select i1 %10, i64 %11, i64 0
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !75
  %15 = add i64 %12, -1
  %16 = icmp ult i64 %15, 8
  %17 = shl i64 %12, 3
  %18 = add i64 %17, 32
  %19 = select i1 %16, i64 %18, i64 32
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef true)
  br i1 %16, label %28, label %21

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %22, align 8, !tbaa !75
  br i1 %10, label %23, label %38

23:                                               ; preds = %21
  %24 = icmp ne i64 %14, 0
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %17, i1 noundef %24)
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !78
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %11, ptr %27, align 8, !tbaa !20
  br label %33

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 32
  store i64 0, ptr %20, align 8, !tbaa !20
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %12, ptr %30, align 8, !tbaa !20
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %29, ptr %31, align 8, !tbaa !78
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %32, align 8, !tbaa !20
  br i1 %10, label %33, label %40

33:                                               ; preds = %28, %23
  %34 = phi ptr [ %25, %23 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !80
  %37 = getelementptr inbounds i64, ptr %36, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %34, ptr align 8 %37, i64 %17, i1 false)
  br label %40

38:                                               ; preds = %21
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 0, ptr %39, align 8, !tbaa !20
  br label %40

40:                                               ; preds = %28, %33, %38
  store i64 %12, ptr %20, align 8, !tbaa !79
  ret ptr %20
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_best(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = load i64, ptr %0, align 8, !tbaa !79
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = icmp sgt i64 %6, 1
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !80
  br label %20

13:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %4) #54
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !80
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
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #58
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
  br i1 %48, label %14, label %20, !llvm.loop !91
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #25 {
  %2 = load i64, ptr %0, align 8, !tbaa !79
  %3 = icmp sgt i64 %2, 0
  br i1 %3, label %4, label %29

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !80
  %7 = icmp ult i64 %2, 4
  br i1 %7, label %26, label %8

8:                                                ; preds = %4
  %9 = and i64 %2, 9223372036854775804
  br label %10

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %20, %10 ]
  %12 = phi <2 x i64> [ zeroinitializer, %8 ], [ %18, %10 ]
  %13 = phi <2 x i64> [ zeroinitializer, %8 ], [ %19, %10 ]
  %14 = getelementptr inbounds nuw i64, ptr %6, i64 %11
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load <2 x i64>, ptr %14, align 8, !tbaa !20
  %17 = load <2 x i64>, ptr %15, align 8, !tbaa !20
  %18 = add <2 x i64> %16, %12
  %19 = add <2 x i64> %17, %13
  %20 = add nuw i64 %11, 4
  %21 = icmp eq i64 %20, %9
  br i1 %21, label %22, label %10, !llvm.loop !92

22:                                               ; preds = %10
  %23 = add <2 x i64> %19, %18
  %24 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %23)
  %25 = icmp eq i64 %2, %9
  br i1 %25, label %29, label %26

26:                                               ; preds = %4, %22
  %27 = phi i64 [ 0, %4 ], [ %9, %22 ]
  %28 = phi i64 [ 0, %4 ], [ %24, %22 ]
  br label %31

29:                                               ; preds = %31, %22, %1
  %30 = phi i64 [ 0, %1 ], [ %24, %22 ], [ %36, %31 ]
  ret i64 %30

31:                                               ; preds = %26, %31
  %32 = phi i64 [ %37, %31 ], [ %27, %26 ]
  %33 = phi i64 [ %36, %31 ], [ %28, %26 ]
  %34 = getelementptr inbounds nuw i64, ptr %6, i64 %32
  %35 = load i64, ptr %34, align 8, !tbaa !20
  %36 = add nsw i64 %35, %33
  %37 = add nuw nsw i64 %32, 1
  %38 = icmp eq i64 %37, %2
  br i1 %38, label %29, label %31, !llvm.loop !93
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #54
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #54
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
  %31 = add nsw i64 %30, -1
  %32 = icmp ult i64 %31, 8
  %33 = shl nuw nsw i64 %30, 3
  %34 = add nuw nsw i64 %33, 32
  %35 = select i1 %32, i64 %34, i64 32
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef true)
  br i1 %32, label %37, label %40

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 %30, ptr %39, align 8, !tbaa !20
  br label %47

40:                                               ; preds = %29
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 24
  store i64 0, ptr %41, align 8, !tbaa !75
  %42 = icmp eq i64 %30, 0
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 0, ptr %44, align 8, !tbaa !20
  br label %71

45:                                               ; preds = %40
  %46 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef false)
  br label %47

47:                                               ; preds = %45, %37
  %48 = phi ptr [ %46, %45 ], [ %38, %37 ]
  %49 = phi i64 [ 8, %45 ], [ 24, %37 ]
  %50 = phi i64 [ %30, %45 ], [ 0, %37 ]
  %51 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store ptr %48, ptr %51, align 8, !tbaa !78
  %52 = getelementptr inbounds nuw i8, ptr %36, i64 %49
  store i64 %50, ptr %52, align 8, !tbaa !20
  %53 = icmp samesign ult i64 %30, 2
  br i1 %53, label %69, label %54

54:                                               ; preds = %47
  %55 = and i64 %30, 576460752303423486
  br label %56

56:                                               ; preds = %56, %54
  %57 = phi i64 [ 0, %54 ], [ %65, %56 ]
  %58 = or disjoint i64 %57, 1
  %59 = mul nsw i64 %57, %2
  %60 = mul nsw i64 %58, %2
  %61 = add nsw i64 %59, %0
  %62 = add nsw i64 %60, %0
  %63 = getelementptr inbounds nuw i64, ptr %48, i64 %57
  %64 = getelementptr inbounds nuw i64, ptr %48, i64 %58
  store i64 %61, ptr %63, align 8, !tbaa !20
  store i64 %62, ptr %64, align 8, !tbaa !20
  %65 = add nuw i64 %57, 2
  %66 = icmp eq i64 %65, %55
  br i1 %66, label %67, label %56, !llvm.loop !94

67:                                               ; preds = %56
  %68 = icmp eq i64 %30, %55
  br i1 %68, label %71, label %69

69:                                               ; preds = %47, %67
  %70 = phi i64 [ 0, %47 ], [ %55, %67 ]
  br label %72

71:                                               ; preds = %72, %67, %43
  store i64 %30, ptr %36, align 8, !tbaa !79
  ret ptr %36

72:                                               ; preds = %69, %72
  %73 = phi i64 [ %77, %72 ], [ %70, %69 ]
  %74 = mul nsw i64 %73, %2
  %75 = add nsw i64 %74, %0
  %76 = getelementptr inbounds nuw i64, ptr %48, i64 %73
  store i64 %75, ptr %76, align 8, !tbaa !20
  %77 = add nuw nsw i64 %73, 1
  %78 = icmp eq i64 %77, %30
  br i1 %78, label %71, label %72, !llvm.loop !95
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !75
  %14 = icmp eq i64 %2, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef true)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 1, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !78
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
  br i1 %38, label %34, label %39, !llvm.loop !64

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
  %50 = zext i8 %49 to i64
  %51 = getelementptr inbounds nuw [2 x i8], ptr @rt_characters.single, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = load i64, ptr %8, align 8, !tbaa !79
  %54 = load i64, ptr %29, align 8, !tbaa !81
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 %42, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = ptrtoint ptr %58 to i64
  %61 = load i64, ptr %8, align 8, !tbaa !79
  %62 = load i64, ptr %29, align 8, !tbaa !81
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %67

64:                                               ; preds = %56, %46
  %65 = phi i64 [ %52, %46 ], [ %60, %56 ]
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %66 = load i64, ptr %8, align 8, !tbaa !79
  br label %67

67:                                               ; preds = %64, %56, %46
  %68 = phi i64 [ %53, %46 ], [ %61, %56 ], [ %66, %64 ]
  %69 = phi i64 [ %52, %46 ], [ %60, %56 ], [ %65, %64 ]
  %70 = load ptr, ptr %30, align 8, !tbaa !80
  %71 = add nsw i64 %68, 1
  store i64 %71, ptr %8, align 8, !tbaa !79
  %72 = getelementptr inbounds i64, ptr %70, i64 %68
  store i64 %69, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !96

76:                                               ; preds = %67, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 0, ptr %13, align 8, !tbaa !75
  %14 = icmp eq i64 %2, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef false)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 0, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !78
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
  %35 = load i64, ptr %8, align 8, !tbaa !79
  %36 = load i64, ptr %29, align 8, !tbaa !81
  %37 = icmp eq i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %31
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %39 = load i64, ptr %8, align 8, !tbaa !79
  br label %40

40:                                               ; preds = %31, %38
  %41 = phi i64 [ %39, %38 ], [ %35, %31 ]
  %42 = load ptr, ptr %30, align 8, !tbaa !80
  %43 = add nsw i64 %41, 1
  store i64 %43, ptr %8, align 8, !tbaa !79
  %44 = getelementptr inbounds i64, ptr %42, i64 %41
  store i64 %34, ptr %44, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !19
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !97

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #54
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #58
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
  br i1 %26, label %34, label %17, !llvm.loop !98

27:                                               ; preds = %9, %27
  %28 = phi ptr [ %32, %27 ], [ %10, %9 ]
  %29 = phi i64 [ %30, %27 ], [ 1, %9 ]
  %30 = add nuw nsw i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %4
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #58
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %27, !llvm.loop !99

34:                                               ; preds = %27, %17, %9, %12
  %35 = phi i64 [ %23, %17 ], [ 1, %12 ], [ 1, %9 ], [ %30, %27 ]
  %36 = icmp ult i64 %35, 9
  %37 = shl i64 %35, 3
  %38 = add i64 %37, 32
  %39 = select i1 %36, i64 %38, i64 32
  %40 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef true)
  br i1 %36, label %47, label %41

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 24
  store i64 1, ptr %42, align 8, !tbaa !75
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef true)
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !78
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
  store ptr %48, ptr %50, align 8, !tbaa !78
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
  %63 = zext i8 %62 to i32
  %64 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %60, i32 noundef %63) #58
  br label %67

65:                                               ; preds = %58
  %66 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %60, ptr noundef nonnull dereferenceable(1) %1) #58
  br label %67

67:                                               ; preds = %65, %61
  %68 = phi ptr [ %64, %61 ], [ %66, %65 ]
  %69 = ptrtoint ptr %68 to i64
  %70 = ptrtoint ptr %60 to i64
  %71 = sub i64 %69, %70
  %72 = add i64 %71, 1
  %73 = tail call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 1 %60, i64 %71, i1 false)
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  store i8 0, ptr %74, align 1, !tbaa !19
  %75 = ptrtoint ptr %73 to i64
  %76 = load i64, ptr %40, align 8, !tbaa !79
  %77 = load i64, ptr %57, align 8, !tbaa !81
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %67
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %80 = load i64, ptr %40, align 8, !tbaa !79
  br label %81

81:                                               ; preds = %67, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %67 ]
  %83 = load ptr, ptr %56, align 8, !tbaa !80
  %84 = add nsw i64 %82, 1
  store i64 %84, ptr %40, align 8, !tbaa !79
  %85 = getelementptr inbounds i64, ptr %83, i64 %82
  store i64 %75, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds nuw i8, ptr %68, i64 %4
  %87 = add nsw i64 %59, -1
  %88 = icmp eq i64 %87, 0
  br i1 %88, label %89, label %58, !llvm.loop !100

89:                                               ; preds = %81, %47
  %90 = phi ptr [ %50, %47 ], [ %56, %81 ]
  %91 = phi ptr [ %0, %47 ], [ %86, %81 ]
  %92 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %91) #58
  %93 = add i64 %92, 1
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %93, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %94, ptr nonnull readonly align 1 %91, i64 %92, i1 false)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 %92
  store i8 0, ptr %95, align 1, !tbaa !19
  %96 = load i64, ptr %40, align 8, !tbaa !79
  %97 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !81
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %89
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %101 = load i64, ptr %40, align 8, !tbaa !79
  br label %102

102:                                              ; preds = %89, %100
  %103 = phi i64 [ %101, %100 ], [ %96, %89 ]
  %104 = ptrtoint ptr %94 to i64
  %105 = load ptr, ptr %90, align 8, !tbaa !80
  %106 = add nsw i64 %103, 1
  store i64 %106, ptr %40, align 8, !tbaa !79
  %107 = getelementptr inbounds i64, ptr %105, i64 %103
  store i64 %104, ptr %107, align 8, !tbaa !20
  ret ptr %40
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !75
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
  br label %9, !llvm.loop !101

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
  br label %18, !llvm.loop !102

24:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  %25 = icmp ugt ptr %20, %11
  br i1 %25, label %26, label %45

26:                                               ; preds = %24
  %27 = ptrtoint ptr %20 to i64
  %28 = ptrtoint ptr %11 to i64
  %29 = sub i64 %27, %28
  %30 = add i64 %29, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr nonnull readonly align 1 %11, i64 %29, i1 false)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  store i8 0, ptr %32, align 1, !tbaa !19
  %33 = ptrtoint ptr %31 to i64
  %34 = load i64, ptr %2, align 8, !tbaa !79
  %35 = load i64, ptr %4, align 8, !tbaa !81
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %2, align 8, !tbaa !79
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %8, align 8, !tbaa !80
  %42 = add nsw i64 %40, 1
  store i64 %42, ptr %2, align 8, !tbaa !79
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
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !75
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
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.6) #58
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
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull readonly align 1 %10, i64 %21, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %24, align 1, !tbaa !19
  %25 = ptrtoint ptr %23 to i64
  %26 = load i64, ptr %2, align 8, !tbaa !79
  %27 = load i64, ptr %4, align 8, !tbaa !81
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %2, align 8, !tbaa !79
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !80
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %2, align 8, !tbaa !79
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !103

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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #54
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !75
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = load i64, ptr %7, align 8, !tbaa !79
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
  %22 = load ptr, ptr %14, align 8, !tbaa !80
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
  br i1 %37, label %38, label %28, !llvm.loop !62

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
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #58
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %19, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #58
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #58
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %48, i64 %50, i1 false)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %50
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %55, ptr nonnull readonly align 1 %25, i64 %52, i1 false)
  br label %68

56:                                               ; preds = %41
  %57 = ptrtoint ptr %19 to i64
  %58 = load i64, ptr %8, align 8, !tbaa !79
  %59 = load i64, ptr %10, align 8, !tbaa !81
  %60 = icmp eq i64 %58, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %56
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %62 = load i64, ptr %8, align 8, !tbaa !79
  br label %63

63:                                               ; preds = %56, %61
  %64 = phi i64 [ %62, %61 ], [ %58, %56 ]
  %65 = load ptr, ptr %15, align 8, !tbaa !80
  %66 = add nsw i64 %64, 1
  store i64 %66, ptr %8, align 8, !tbaa !79
  %67 = getelementptr inbounds i64, ptr %65, i64 %64
  store i64 %57, ptr %67, align 8, !tbaa !20
  br label %68

68:                                               ; preds = %63, %38, %45
  %69 = phi i64 [ %43, %45 ], [ %39, %38 ], [ %39, %63 ]
  %70 = phi ptr [ %54, %45 ], [ %25, %38 ], [ %25, %63 ]
  %71 = add nuw nsw i64 %21, 1
  %72 = load i64, ptr %7, align 8, !tbaa !79
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %18, label %16, !llvm.loop !104

74:                                               ; preds = %16
  %75 = ptrtoint ptr %70 to i64
  %76 = load i64, ptr %8, align 8, !tbaa !79
  %77 = load i64, ptr %10, align 8, !tbaa !81
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %80 = load i64, ptr %8, align 8, !tbaa !79
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !80
  %85 = add nsw i64 %82, 1
  store i64 %85, ptr %8, align 8, !tbaa !79
  %86 = getelementptr inbounds i64, ptr %84, i64 %82
  store i64 %75, ptr %86, align 8, !tbaa !20
  br label %87

87:                                               ; preds = %6, %81, %16
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !75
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
  br label %9, !llvm.loop !105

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
  br label %32, !llvm.loop !106

65:                                               ; preds = %45
  br i1 %47, label %66, label %85

66:                                               ; preds = %55, %65
  %67 = ptrtoint ptr %34 to i64
  %68 = ptrtoint ptr %31 to i64
  %69 = sub i64 %67, %68
  %70 = add i64 %69, 1
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %31, i64 %69, i1 false)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %2, align 8, !tbaa !79
  %75 = load i64, ptr %4, align 8, !tbaa !81
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %2, align 8, !tbaa !79
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %8, align 8, !tbaa !80
  %82 = add nsw i64 %80, 1
  store i64 %82, ptr %2, align 8, !tbaa !79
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
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %0, ptr %4, align 8, !tbaa !107
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !111
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !107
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
  br i1 %19, label %22, label %10, !llvm.loop !112

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !113
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %72, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !114
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !115
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %72, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !116
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = sext i32 %46 to i64
  %49 = getelementptr %struct.Entry, ptr %43, i64 %48
  %50 = getelementptr i8, ptr %49, i64 -8
  %51 = load i64, ptr %50, align 8, !tbaa !117
  %52 = icmp eq i64 %51, %27
  br i1 %52, label %53, label %62

53:                                               ; preds = %45
  %54 = getelementptr i8, ptr %49, i64 -24
  %55 = load i64, ptr %54, align 8, !tbaa !119
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %53
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #58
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
  %74 = load i64, ptr %73, align 8, !tbaa !120
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !121
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %83, label %78

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !116
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %82 = load ptr, ptr %81, align 8, !tbaa !114
  br label %146

83:                                               ; preds = %72
  %84 = shl nsw i64 %28, 1
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 8, %83 ], [ %88, %85 ]
  %87 = icmp slt i64 %86, %84
  %88 = shl i64 %86, 1
  br i1 %87, label %85, label %89, !llvm.loop !122

89:                                               ; preds = %85
  %90 = mul i64 %86, 24
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %92 = load i64, ptr %91, align 8, !tbaa !111
  %93 = icmp ne i64 %92, 0
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !116
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef false)
  tail call void @llvm.memset.p0.i64(ptr align 4 %98, i8 0, i64 %97, i1 false)
  %99 = load i64, ptr %73, align 8, !tbaa !120
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %110, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !116
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !114
  store i64 %86, ptr %75, align 8, !tbaa !121
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !115
  store i64 0, ptr %73, align 8, !tbaa !120
  br label %146

104:                                              ; preds = %122
  store ptr %94, ptr %95, align 8, !tbaa !116
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !114
  store i64 %86, ptr %75, align 8, !tbaa !121
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !115
  store i64 %124, ptr %73, align 8, !tbaa !120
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
  %116 = load i64, ptr %115, align 8, !tbaa !117
  %117 = icmp eq i64 %116, 0
  br i1 %117, label %122, label %118

118:                                              ; preds = %110
  %119 = add nsw i64 %113, 1
  %120 = getelementptr inbounds %struct.Entry, ptr %94, i64 %113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %120, ptr noundef nonnull align 8 dereferenceable(24) %114, i64 24, i1 false), !tbaa.struct !123
  %121 = load i64, ptr %73, align 8, !tbaa !120
  br label %122

122:                                              ; preds = %118, %110
  %123 = phi i64 [ %121, %118 ], [ %111, %110 ]
  %124 = phi i64 [ %119, %118 ], [ %113, %110 ]
  %125 = add nuw nsw i64 %112, 1
  %126 = icmp slt i64 %125, %123
  br i1 %126, label %110, label %104, !llvm.loop !124

127:                                              ; preds = %140, %108
  %128 = phi i64 [ 0, %108 ], [ %144, %140 ]
  %129 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %128
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 16
  %131 = load i64, ptr %130, align 8, !tbaa !117
  %132 = lshr i64 %131, 1
  br label %133

133:                                              ; preds = %133, %127
  %134 = phi i64 [ %132, %127 ], [ %139, %133 ]
  %135 = and i64 %134, %109
  %136 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %137 = load i32, ptr %136, align 4, !tbaa !6
  %138 = icmp eq i32 %137, 0
  %139 = add i64 %134, 1
  br i1 %138, label %140, label %133, !llvm.loop !125

140:                                              ; preds = %133
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %142 = trunc i64 %128 to i32
  %143 = add i32 %142, 1
  store i32 %143, ptr %141, align 4, !tbaa !6
  %144 = add nuw nsw i64 %128, 1
  %145 = icmp eq i64 %144, %124
  br i1 %145, label %146, label %127, !llvm.loop !126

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
  %153 = load i64, ptr %73, align 8, !tbaa !120
  %154 = add nsw i64 %153, 1
  store i64 %154, ptr %73, align 8, !tbaa !120
  %155 = getelementptr inbounds %struct.Entry, ptr %149, i64 %153
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load i64, ptr %156, align 8, !tbaa !117
  %158 = lshr i64 %157, 1
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %160 = load i64, ptr %159, align 8, !tbaa !115
  %161 = add nsw i64 %160, -1
  br label %162

162:                                              ; preds = %162, %146
  %163 = phi i64 [ %158, %146 ], [ %168, %162 ]
  %164 = and i64 %163, %161
  %165 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %166 = load i32, ptr %165, align 4, !tbaa !6
  %167 = icmp eq i32 %166, 0
  %168 = add i64 %163, 1
  br i1 %167, label %169, label %162, !llvm.loop !125

169:                                              ; preds = %162
  %170 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %171 = trunc i64 %153 to i32
  %172 = add i32 %171, 1
  store i32 %172, ptr %170, align 4, !tbaa !6
  %173 = load i64, ptr %0, align 8, !tbaa !113
  %174 = add nsw i64 %173, 1
  store i64 %174, ptr %0, align 8, !tbaa !113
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
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %2, ptr %9, align 8, !tbaa !75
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
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 48
  store i64 %2, ptr %10, align 8, !tbaa !107
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 56
  store i64 %3, ptr %11, align 8, !tbaa !111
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
define internal void @rt_text_keys(ptr noundef captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #26 {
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
  %10 = load i64, ptr %0, align 8, !tbaa !79
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %58

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %14

14:                                               ; preds = %12, %14
  %15 = phi i64 [ 0, %12 ], [ %20, %14 ]
  %16 = load ptr, ptr %13, align 8, !tbaa !80
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = inttoptr i64 %18 to ptr
  tail call void @rt_text_keys(ptr noundef %19, ptr noundef nonnull %7)
  %20 = add nuw nsw i64 %15, 1
  %21 = load i64, ptr %0, align 8, !tbaa !79
  %22 = icmp slt i64 %20, %21
  br i1 %22, label %14, label %58, !llvm.loop !127

23:                                               ; preds = %4
  %24 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.19, i64 noundef 6) #58
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %31

26:                                               ; preds = %23
  %27 = load i64, ptr %0, align 8, !tbaa !113
  %28 = icmp eq i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store i64 1, ptr %30, align 8, !tbaa !107
  br label %31

31:                                               ; preds = %29, %26, %23
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #58
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 2
  %34 = load i8, ptr %33, align 1, !tbaa !19
  switch i8 %34, label %58 [
    i8 91, label %35
    i8 123, label %35
  ]

35:                                               ; preds = %31, %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !120
  %38 = icmp sgt i64 %37, 0
  br i1 %38, label %39, label %58

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %41

41:                                               ; preds = %39, %54
  %42 = phi i64 [ %37, %39 ], [ %55, %54 ]
  %43 = phi i64 [ 0, %39 ], [ %56, %54 ]
  %44 = load ptr, ptr %40, align 8, !tbaa !116
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %43
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load i64, ptr %46, align 8, !tbaa !117
  %48 = icmp eq i64 %47, 0
  br i1 %48, label %54, label %49

49:                                               ; preds = %41
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !128
  %52 = inttoptr i64 %51 to ptr
  tail call void @rt_text_keys(ptr noundef %52, ptr noundef nonnull %33)
  %53 = load i64, ptr %36, align 8, !tbaa !120
  br label %54

54:                                               ; preds = %41, %49
  %55 = phi i64 [ %42, %41 ], [ %53, %49 ]
  %56 = add nuw nsw i64 %43, 1
  %57 = icmp slt i64 %56, %55
  br i1 %57, label %41, label %58, !llvm.loop !129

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
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !107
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
  br i1 %19, label %22, label %10, !llvm.loop !112

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !113
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %68, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !114
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !115
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %68, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !116
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = add nsw i32 %46, -1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.Entry, ptr %43, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load i64, ptr %51, align 8, !tbaa !117
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %54, label %62

54:                                               ; preds = %45
  %55 = load i64, ptr %50, align 8, !tbaa !119
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %54
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #58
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
  %8 = load i64, ptr %7, align 8, !tbaa !107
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
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #54
  unreachable

20:                                               ; preds = %3
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load ptr, ptr %21, align 8, !tbaa !116
  %23 = getelementptr inbounds nuw %struct.Entry, ptr %22, i64 %4
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !128
  ret i64 %25
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !116
  %9 = getelementptr inbounds nuw %struct.Entry, ptr %8, i64 %4
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !128
  br label %12

12:                                               ; preds = %3, %6
  %13 = phi i64 [ %11, %6 ], [ %2, %3 ]
  ret i64 %13
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #27 {
  %3 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %4 = icmp slt i64 %3, 0
  br i1 %4, label %11, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !116
  %8 = getelementptr inbounds nuw %struct.Entry, ptr %7, i64 %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %9 = load i64, ptr %0, align 8, !tbaa !113
  %10 = add nsw i64 %9, -1
  store i64 %10, ptr %0, align 8, !tbaa !113
  br label %11

11:                                               ; preds = %2, %5
  %12 = phi i64 [ 1, %5 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !107
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %5 = load i64, ptr %4, align 8, !tbaa !111
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 48
  store i64 %3, ptr %7, align 8, !tbaa !107
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 56
  store i64 %5, ptr %8, align 8, !tbaa !111
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !120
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
  %18 = load ptr, ptr %13, align 8, !tbaa !116
  %19 = getelementptr inbounds nuw %struct.Entry, ptr %18, i64 %17
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !117
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %29, label %23

23:                                               ; preds = %15
  %24 = load i64, ptr %19, align 8, !tbaa !119
  %25 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !128
  %27 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %24)
  store i64 %26, ptr %27, align 8, !tbaa !20
  %28 = load i64, ptr %9, align 8, !tbaa !120
  br label %29

29:                                               ; preds = %15, %23
  %30 = phi i64 [ %16, %15 ], [ %28, %23 ]
  %31 = add nuw nsw i64 %17, 1
  %32 = icmp slt i64 %31, %30
  br i1 %32, label %15, label %14, !llvm.loop !130
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = load i64, ptr %0, align 8, !tbaa !113
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !120
  %5 = icmp slt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !116
  br label %9

9:                                                ; preds = %6, %15
  %10 = phi i64 [ %1, %6 ], [ %16, %15 ]
  %11 = getelementptr inbounds %struct.Entry, ptr %8, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !117
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %9
  %16 = add i64 %10, 1
  %17 = icmp eq i64 %16, %4
  br i1 %17, label %18, label %9, !llvm.loop !131

18:                                               ; preds = %9, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %10, %9 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !116
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !119
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !116
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !128
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !113
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !107
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !75
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !78
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !120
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
  %39 = load ptr, ptr %33, align 8, !tbaa !116
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !117
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !131

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %59, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = load i64, ptr %42, align 8, !tbaa !119
  %54 = load i64, ptr %10, align 8, !tbaa !79
  %55 = load i64, ptr %34, align 8, !tbaa !81
  %56 = icmp eq i64 %54, %55
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %58 = load i64, ptr %10, align 8, !tbaa !79
  br label %59

59:                                               ; preds = %52, %57
  %60 = phi i64 [ %58, %57 ], [ %54, %52 ]
  %61 = load ptr, ptr %35, align 8, !tbaa !80
  %62 = add nsw i64 %60, 1
  store i64 %62, ptr %10, align 8, !tbaa !79
  %63 = getelementptr inbounds i64, ptr %61, i64 %60
  store i64 %53, ptr %63, align 8, !tbaa !20
  %64 = add nuw nsw i64 %41, 1
  %65 = load i64, ptr %29, align 8, !tbaa !120
  %66 = icmp slt i64 %64, %65
  br i1 %66, label %36, label %51, !llvm.loop !132
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !113
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %4 = load i64, ptr %3, align 8, !tbaa !111
  %5 = add i64 %2, -1
  %6 = icmp ult i64 %5, 8
  %7 = shl i64 %2, 3
  %8 = add i64 %7, 32
  %9 = select i1 %6, i64 %8, i64 32
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !20
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !20
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !75
  %16 = icmp eq i64 %2, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = icmp ne i64 %4, 0
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef %18)
  br label %20

20:                                               ; preds = %17, %11
  %21 = phi ptr [ %19, %17 ], [ %12, %11 ]
  %22 = phi i64 [ 8, %17 ], [ 24, %11 ]
  %23 = phi i64 [ %2, %17 ], [ %4, %11 ]
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %21, ptr %24, align 8, !tbaa !78
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !120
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
  %39 = load ptr, ptr %33, align 8, !tbaa !116
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !117
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !131

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %60, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !128
  %55 = load i64, ptr %10, align 8, !tbaa !79
  %56 = load i64, ptr %34, align 8, !tbaa !81
  %57 = icmp eq i64 %55, %56
  br i1 %57, label %58, label %60

58:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %59 = load i64, ptr %10, align 8, !tbaa !79
  br label %60

60:                                               ; preds = %52, %58
  %61 = phi i64 [ %59, %58 ], [ %55, %52 ]
  %62 = load ptr, ptr %35, align 8, !tbaa !80
  %63 = add nsw i64 %61, 1
  store i64 %63, ptr %10, align 8, !tbaa !79
  %64 = getelementptr inbounds i64, ptr %62, i64 %61
  store i64 %54, ptr %64, align 8, !tbaa !20
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !120
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !133
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %1, ptr %4, align 8, !tbaa !107
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !111
  %6 = load i64, ptr %0, align 8, !tbaa !79
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %11

10:                                               ; preds = %11, %2
  ret ptr %3

11:                                               ; preds = %8, %11
  %12 = phi i64 [ 0, %8 ], [ %19, %11 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !80
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !20
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !79
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !134
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store i64 %2, ptr %5, align 8, !tbaa !107
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 56
  store i64 1, ptr %6, align 8, !tbaa !111
  %7 = load i64, ptr %1, align 8, !tbaa !79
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
  %16 = load ptr, ptr %10, align 8, !tbaa !80
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !20
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !75
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !75
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !20
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !20
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !80
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load i64, ptr %30, align 8, !tbaa !79
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !81
  %37 = icmp eq i64 %34, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %30)
  %39 = load i64, ptr %30, align 8, !tbaa !79
  br label %40

40:                                               ; preds = %28, %38
  %41 = phi i64 [ %39, %38 ], [ %34, %28 ]
  %42 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !80
  %44 = add nsw i64 %41, 1
  store i64 %44, ptr %30, align 8, !tbaa !79
  %45 = getelementptr inbounds i64, ptr %43, i64 %41
  store i64 %33, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %15, 1
  %47 = load i64, ptr %1, align 8, !tbaa !79
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %14, label %13, !llvm.loop !135
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !107
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !75
  %9 = icmp ne i64 %8, 0
  %10 = zext i1 %9 to i64
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i64 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 48
  store i64 %4, ptr %14, align 8, !tbaa !107
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 56
  store i64 %12, ptr %15, align 8, !tbaa !111
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !120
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
  %26 = load ptr, ptr %20, align 8, !tbaa !116
  br label %27

27:                                               ; preds = %33, %22
  %28 = phi i64 [ %24, %22 ], [ %34, %33 ]
  %29 = getelementptr inbounds %struct.Entry, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8, !tbaa !117
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %27
  %34 = add i64 %28, 1
  %35 = icmp eq i64 %34, %23
  br i1 %35, label %38, label %27, !llvm.loop !131

36:                                               ; preds = %27
  %37 = icmp sgt i64 %28, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %39, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load i64, ptr %29, align 8, !tbaa !119
  %41 = load ptr, ptr %21, align 8, !tbaa !80
  %42 = add nuw nsw i64 %25, 1
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %25
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %28, 1
  %47 = load i64, ptr %16, align 8, !tbaa !120
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %22, label %38, !llvm.loop !136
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
  %15 = load i64, ptr %14, align 8, !tbaa !107
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %17 = load i64, ptr %16, align 8, !tbaa !111
  %18 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 48
  store i64 %15, ptr %19, align 8, !tbaa !107
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 56
  store i64 %17, ptr %20, align 8, !tbaa !111
  %21 = load i64, ptr %13, align 8, !tbaa !79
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
  %31 = load ptr, ptr %26, align 8, !tbaa !80
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %30
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load ptr, ptr %27, align 8, !tbaa !116
  %35 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %33)
  %36 = getelementptr inbounds %struct.Entry, ptr %34, i64 %35
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !128
  %39 = tail call ptr @rt_map_place(ptr noundef nonnull %18, i64 noundef %33)
  store i64 %38, ptr %39, align 8, !tbaa !20
  %40 = add nuw nsw i64 %30, 1
  %41 = load i64, ptr %13, align 8, !tbaa !79
  %42 = icmp slt i64 %40, %41
  %43 = icmp slt i64 %40, %3
  %44 = and i1 %43, %42
  br i1 %44, label %29, label %28, !llvm.loop !137
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #58
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !75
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
  %5 = alloca [32 x i8], align 4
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
  br i1 %24, label %11, label %26, !llvm.loop !138

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = load i64, ptr %0, align 8, !tbaa !79
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !81
  %32 = icmp eq i64 %29, %31
  br i1 %32, label %33, label %35

33:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %34 = load i64, ptr %0, align 8, !tbaa !79
  br label %35

35:                                               ; preds = %28, %33
  %36 = phi i64 [ %34, %33 ], [ %29, %28 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !80
  %39 = add nsw i64 %36, 1
  store i64 %39, ptr %0, align 8, !tbaa !79
  %40 = getelementptr inbounds i64, ptr %38, i64 %36
  store i64 ptrtoint (ptr @.str.71 to i64), ptr %40, align 8, !tbaa !20
  br label %608

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.72) #58
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #58
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.72) #58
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
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %25, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %10, i64 %12, i1 false)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %12
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %0, align 8, !tbaa !79
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !81
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %79 = load i64, ptr %0, align 8, !tbaa !79
  br label %80

80:                                               ; preds = %70, %78
  %81 = phi i64 [ %79, %78 ], [ %74, %70 ]
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !80
  %84 = add nsw i64 %81, 1
  store i64 %84, ptr %0, align 8, !tbaa !79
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
  br i1 %112, label %113, label %99, !llvm.loop !139

113:                                              ; preds = %99
  %114 = or <16 x i1> %110, %109
  %115 = bitcast <16 x i1> %114 to i16
  %116 = icmp ne i16 %115, 0
  %117 = icmp eq i64 %96, %90
  br i1 %117, label %143, label %118

118:                                              ; preds = %113
  %119 = icmp eq i64 %95, 0
  br i1 %119, label %140, label %120, !prof !140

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
  br i1 %135, label %136, label %127, !llvm.loop !141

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
  br i1 %157, label %143, label %149, !llvm.loop !142

158:                                              ; preds = %143
  %159 = load i64, ptr %0, align 8, !tbaa !79
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %161 = load i64, ptr %160, align 8, !tbaa !81
  %162 = icmp eq i64 %159, %161
  br i1 %162, label %163, label %165

163:                                              ; preds = %158
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %164 = load i64, ptr %0, align 8, !tbaa !79
  br label %165

165:                                              ; preds = %158, %163
  %166 = phi i64 [ %164, %163 ], [ %159, %158 ]
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !80
  %169 = add nsw i64 %166, 1
  store i64 %169, ptr %0, align 8, !tbaa !79
  %170 = getelementptr inbounds i64, ptr %168, i64 %166
  store i64 ptrtoint (ptr @.str.73 to i64), ptr %170, align 8, !tbaa !20
  br label %608

171:                                              ; preds = %143
  %172 = add nsw i32 %87, 1
  store i32 %172, ptr @model_depth, align 4, !tbaa !6
  %173 = sext i32 %87 to i64
  %174 = getelementptr inbounds i64, ptr @model_stack, i64 %173
  store i64 %1, ptr %174, align 8, !tbaa !20
  %175 = load i64, ptr %0, align 8, !tbaa !79
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %177 = load i64, ptr %176, align 8, !tbaa !81
  %178 = icmp eq i64 %175, %177
  br i1 %178, label %179, label %181

179:                                              ; preds = %171
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %180 = load i64, ptr %0, align 8, !tbaa !79
  br label %181

181:                                              ; preds = %171, %179
  %182 = phi i64 [ %180, %179 ], [ %175, %171 ]
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !80
  %185 = add nsw i64 %182, 1
  store i64 %185, ptr %0, align 8, !tbaa !79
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
  %195 = load i64, ptr %0, align 8, !tbaa !79
  %196 = load i64, ptr %176, align 8, !tbaa !81
  %197 = icmp eq i64 %195, %196
  br i1 %197, label %198, label %200

198:                                              ; preds = %194
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %199 = load i64, ptr %0, align 8, !tbaa !79
  br label %200

200:                                              ; preds = %194, %198
  %201 = phi i64 [ %199, %198 ], [ %195, %194 ]
  %202 = load ptr, ptr %183, align 8, !tbaa !80
  %203 = add nsw i64 %201, 1
  store i64 %203, ptr %0, align 8, !tbaa !79
  %204 = getelementptr inbounds i64, ptr %202, i64 %201
  store i64 ptrtoint (ptr @.str.75 to i64), ptr %204, align 8, !tbaa !20
  %205 = load i32, ptr @model_depth, align 4, !tbaa !6
  %206 = add nsw i32 %205, -1
  store i32 %206, ptr @model_depth, align 4, !tbaa !6
  br label %608

207:                                              ; preds = %190
  %208 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %191, i32 noundef 9) #58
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
  br label %210, !llvm.loop !143

215:                                              ; preds = %210, %210, %210
  %216 = icmp eq i64 %192, 0
  br i1 %216, label %228, label %217

217:                                              ; preds = %215
  %218 = load i64, ptr %0, align 8, !tbaa !79
  %219 = load i64, ptr %176, align 8, !tbaa !81
  %220 = icmp eq i64 %218, %219
  br i1 %220, label %221, label %223

221:                                              ; preds = %217
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %222 = load i64, ptr %0, align 8, !tbaa !79
  br label %223

223:                                              ; preds = %217, %221
  %224 = phi i64 [ %222, %221 ], [ %218, %217 ]
  %225 = load ptr, ptr %183, align 8, !tbaa !80
  %226 = add nsw i64 %224, 1
  store i64 %226, ptr %0, align 8, !tbaa !79
  %227 = getelementptr inbounds i64, ptr %225, i64 %224
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %227, align 8, !tbaa !20
  br label %228

228:                                              ; preds = %223, %215
  %229 = ptrtoint ptr %208 to i64
  %230 = ptrtoint ptr %191 to i64
  %231 = sub i64 %229, %230
  %232 = add i64 %231, 1
  %233 = tail call fastcc ptr @rt_alloc(i64 noundef %232, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %233, ptr nonnull readonly align 1 %191, i64 %231, i1 false)
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 %231
  store i8 0, ptr %234, align 1, !tbaa !19
  %235 = ptrtoint ptr %233 to i64
  %236 = load i64, ptr %0, align 8, !tbaa !79
  %237 = load i64, ptr %176, align 8, !tbaa !81
  %238 = icmp eq i64 %236, %237
  br i1 %238, label %239, label %241

239:                                              ; preds = %228
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %240 = load i64, ptr %0, align 8, !tbaa !79
  br label %241

241:                                              ; preds = %228, %239
  %242 = phi i64 [ %240, %239 ], [ %236, %228 ]
  %243 = load ptr, ptr %183, align 8, !tbaa !80
  %244 = add nsw i64 %242, 1
  store i64 %244, ptr %0, align 8, !tbaa !79
  %245 = getelementptr inbounds i64, ptr %243, i64 %242
  store i64 %235, ptr %245, align 8, !tbaa !20
  %246 = load i64, ptr %0, align 8, !tbaa !79
  %247 = load i64, ptr %176, align 8, !tbaa !81
  %248 = icmp eq i64 %246, %247
  br i1 %248, label %249, label %252

249:                                              ; preds = %241
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %250 = load i64, ptr %0, align 8, !tbaa !79
  %251 = load ptr, ptr %183, align 8, !tbaa !80
  br label %252

252:                                              ; preds = %241, %249
  %253 = phi ptr [ %251, %249 ], [ %243, %241 ]
  %254 = phi i64 [ %250, %249 ], [ %246, %241 ]
  %255 = add nsw i64 %254, 1
  store i64 %255, ptr %0, align 8, !tbaa !79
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
  br label %190, !llvm.loop !144

272:                                              ; preds = %3
  %273 = inttoptr i64 %1 to ptr
  %274 = load i64, ptr %0, align 8, !tbaa !79
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %276 = load i64, ptr %275, align 8, !tbaa !81
  %277 = icmp eq i64 %274, %276
  br i1 %277, label %278, label %280

278:                                              ; preds = %272
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %279 = load i64, ptr %0, align 8, !tbaa !79
  br label %280

280:                                              ; preds = %272, %278
  %281 = phi i64 [ %279, %278 ], [ %274, %272 ]
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !80
  %284 = add nsw i64 %281, 1
  store i64 %284, ptr %0, align 8, !tbaa !79
  %285 = getelementptr inbounds i64, ptr %283, i64 %281
  store i64 ptrtoint (ptr @.str.63 to i64), ptr %285, align 8, !tbaa !20
  %286 = load i64, ptr %273, align 8, !tbaa !79
  %287 = icmp sgt i64 %286, 0
  br i1 %287, label %288, label %295

288:                                              ; preds = %280
  %289 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %290 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %291 = load ptr, ptr %289, align 8, !tbaa !80
  %292 = load i64, ptr %291, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %292, ptr noundef nonnull %290)
  %293 = load i64, ptr %273, align 8, !tbaa !79
  %294 = icmp sgt i64 %293, 1
  br i1 %294, label %306, label %295

295:                                              ; preds = %313, %288, %280
  %296 = load i64, ptr %0, align 8, !tbaa !79
  %297 = load i64, ptr %275, align 8, !tbaa !81
  %298 = icmp eq i64 %296, %297
  br i1 %298, label %299, label %301

299:                                              ; preds = %295
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %300 = load i64, ptr %0, align 8, !tbaa !79
  br label %301

301:                                              ; preds = %295, %299
  %302 = phi i64 [ %300, %299 ], [ %296, %295 ]
  %303 = load ptr, ptr %282, align 8, !tbaa !80
  %304 = add nsw i64 %302, 1
  store i64 %304, ptr %0, align 8, !tbaa !79
  %305 = getelementptr inbounds i64, ptr %303, i64 %302
  store i64 ptrtoint (ptr @.str.65 to i64), ptr %305, align 8, !tbaa !20
  br label %608

306:                                              ; preds = %288, %313
  %307 = phi i64 [ %321, %313 ], [ 1, %288 ]
  %308 = load i64, ptr %0, align 8, !tbaa !79
  %309 = load i64, ptr %275, align 8, !tbaa !81
  %310 = icmp eq i64 %308, %309
  br i1 %310, label %311, label %313

311:                                              ; preds = %306
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %312 = load i64, ptr %0, align 8, !tbaa !79
  br label %313

313:                                              ; preds = %311, %306
  %314 = phi i64 [ %312, %311 ], [ %308, %306 ]
  %315 = load ptr, ptr %282, align 8, !tbaa !80
  %316 = add nsw i64 %314, 1
  store i64 %316, ptr %0, align 8, !tbaa !79
  %317 = getelementptr inbounds i64, ptr %315, i64 %314
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %317, align 8, !tbaa !20
  %318 = load ptr, ptr %289, align 8, !tbaa !80
  %319 = getelementptr inbounds nuw i64, ptr %318, i64 %307
  %320 = load i64, ptr %319, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %320, ptr noundef nonnull %290)
  %321 = add nuw nsw i64 %307, 1
  %322 = load i64, ptr %273, align 8, !tbaa !79
  %323 = icmp slt i64 %321, %322
  br i1 %323, label %306, label %295, !llvm.loop !145

324:                                              ; preds = %3
  %325 = inttoptr i64 %1 to ptr
  %326 = load i64, ptr %0, align 8, !tbaa !79
  %327 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %328 = load i64, ptr %327, align 8, !tbaa !81
  %329 = icmp eq i64 %326, %328
  br i1 %329, label %330, label %332

330:                                              ; preds = %324
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %331 = load i64, ptr %0, align 8, !tbaa !79
  br label %332

332:                                              ; preds = %324, %330
  %333 = phi i64 [ %331, %330 ], [ %326, %324 ]
  %334 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !80
  %336 = add nsw i64 %333, 1
  store i64 %336, ptr %0, align 8, !tbaa !79
  %337 = getelementptr inbounds i64, ptr %335, i64 %333
  store i64 ptrtoint (ptr @.str.66 to i64), ptr %337, align 8, !tbaa !20
  %338 = getelementptr inbounds nuw i8, ptr %325, i64 8
  %339 = load i64, ptr %338, align 8, !tbaa !120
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
  %348 = load ptr, ptr %342, align 8, !tbaa !116
  br label %349

349:                                              ; preds = %355, %344
  %350 = phi i64 [ %346, %344 ], [ %356, %355 ]
  %351 = getelementptr inbounds %struct.Entry, ptr %348, i64 %350
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 16
  %353 = load i64, ptr %352, align 8, !tbaa !117
  %354 = icmp eq i64 %353, 0
  br i1 %354, label %355, label %358

355:                                              ; preds = %349
  %356 = add i64 %350, 1
  %357 = icmp eq i64 %356, %345
  br i1 %357, label %360, label %349, !llvm.loop !131

358:                                              ; preds = %349
  %359 = icmp sgt i64 %350, -1
  br i1 %359, label %371, label %360

360:                                              ; preds = %358, %461, %355, %332
  %361 = load i64, ptr %0, align 8, !tbaa !79
  %362 = load i64, ptr %327, align 8, !tbaa !81
  %363 = icmp eq i64 %361, %362
  br i1 %363, label %364, label %366

364:                                              ; preds = %360
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %365 = load i64, ptr %0, align 8, !tbaa !79
  br label %366

366:                                              ; preds = %360, %364
  %367 = phi i64 [ %365, %364 ], [ %361, %360 ]
  %368 = load ptr, ptr %334, align 8, !tbaa !80
  %369 = add nsw i64 %367, 1
  store i64 %369, ptr %0, align 8, !tbaa !79
  %370 = getelementptr inbounds i64, ptr %368, i64 %367
  store i64 ptrtoint (ptr @.str.68 to i64), ptr %370, align 8, !tbaa !20
  br label %608

371:                                              ; preds = %358
  br i1 %347, label %385, label %372

372:                                              ; preds = %371
  %373 = load i64, ptr %0, align 8, !tbaa !79
  %374 = load i64, ptr %327, align 8, !tbaa !81
  %375 = icmp eq i64 %373, %374
  br i1 %375, label %376, label %379

376:                                              ; preds = %372
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %377 = load i64, ptr %0, align 8, !tbaa !79
  %378 = load ptr, ptr %342, align 8, !tbaa !116
  br label %379

379:                                              ; preds = %372, %376
  %380 = phi ptr [ %378, %376 ], [ %348, %372 ]
  %381 = phi i64 [ %377, %376 ], [ %373, %372 ]
  %382 = load ptr, ptr %334, align 8, !tbaa !80
  %383 = add nsw i64 %381, 1
  store i64 %383, ptr %0, align 8, !tbaa !79
  %384 = getelementptr inbounds i64, ptr %382, i64 %381
  store i64 ptrtoint (ptr @.str.64 to i64), ptr %384, align 8, !tbaa !20
  br label %385

385:                                              ; preds = %379, %371
  %386 = phi ptr [ %380, %379 ], [ %348, %371 ]
  %387 = getelementptr inbounds nuw %struct.Entry, ptr %386, i64 %350
  %388 = load i64, ptr %387, align 8, !tbaa !119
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
  br i1 %412, label %398, label %425, !llvm.loop !146

414:                                              ; preds = %398
  %415 = load i64, ptr %0, align 8, !tbaa !79
  %416 = load i64, ptr %327, align 8, !tbaa !81
  %417 = icmp eq i64 %415, %416
  br i1 %417, label %418, label %420

418:                                              ; preds = %414
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %419 = load i64, ptr %0, align 8, !tbaa !79
  br label %420

420:                                              ; preds = %414, %418
  %421 = phi i64 [ %419, %418 ], [ %415, %414 ]
  %422 = load ptr, ptr %334, align 8, !tbaa !80
  %423 = add nsw i64 %421, 1
  store i64 %423, ptr %0, align 8, !tbaa !79
  %424 = getelementptr inbounds i64, ptr %422, i64 %421
  store i64 %388, ptr %424, align 8, !tbaa !20
  br label %426

425:                                              ; preds = %402, %391, %385
  tail call fastcc void @show(ptr noundef %0, i64 noundef %388, ptr noundef nonnull %343)
  br label %426

426:                                              ; preds = %425, %420
  %427 = load i64, ptr %0, align 8, !tbaa !79
  %428 = load i64, ptr %327, align 8, !tbaa !81
  %429 = icmp eq i64 %427, %428
  br i1 %429, label %430, label %432

430:                                              ; preds = %426
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %431 = load i64, ptr %0, align 8, !tbaa !79
  br label %432

432:                                              ; preds = %426, %430
  %433 = phi i64 [ %431, %430 ], [ %427, %426 ]
  %434 = load ptr, ptr %334, align 8, !tbaa !80
  %435 = add nsw i64 %433, 1
  store i64 %435, ptr %0, align 8, !tbaa !79
  %436 = getelementptr inbounds i64, ptr %434, i64 %433
  store i64 ptrtoint (ptr @.str.67 to i64), ptr %436, align 8, !tbaa !20
  %437 = load ptr, ptr %342, align 8, !tbaa !116
  %438 = getelementptr inbounds nuw %struct.Entry, ptr %437, i64 %350
  %439 = getelementptr inbounds nuw i8, ptr %438, i64 8
  %440 = load i64, ptr %439, align 8, !tbaa !128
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
  %464 = load i64, ptr %338, align 8, !tbaa !120
  %465 = icmp slt i64 %463, %464
  br i1 %465, label %344, label %360, !llvm.loop !147

466:                                              ; preds = %3
  %467 = load i64, ptr %0, align 8, !tbaa !79
  %468 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %469 = load i64, ptr %468, align 8, !tbaa !81
  %470 = icmp eq i64 %467, %469
  br i1 %470, label %471, label %473

471:                                              ; preds = %466
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %472 = load i64, ptr %0, align 8, !tbaa !79
  br label %473

473:                                              ; preds = %466, %471
  %474 = phi i64 [ %472, %471 ], [ %467, %466 ]
  %475 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %476 = load ptr, ptr %475, align 8, !tbaa !80
  %477 = add nsw i64 %474, 1
  store i64 %477, ptr %0, align 8, !tbaa !79
  %478 = getelementptr inbounds i64, ptr %476, i64 %474
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %478, align 8, !tbaa !20
  %479 = load i64, ptr %0, align 8, !tbaa !79
  %480 = load i64, ptr %468, align 8, !tbaa !81
  %481 = icmp eq i64 %479, %480
  br i1 %481, label %482, label %485

482:                                              ; preds = %473
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %483 = load i64, ptr %0, align 8, !tbaa !79
  %484 = load ptr, ptr %475, align 8, !tbaa !80
  br label %485

485:                                              ; preds = %473, %482
  %486 = phi ptr [ %484, %482 ], [ %476, %473 ]
  %487 = phi i64 [ %483, %482 ], [ %479, %473 ]
  %488 = add nsw i64 %487, 1
  store i64 %488, ptr %0, align 8, !tbaa !79
  %489 = getelementptr inbounds i64, ptr %486, i64 %487
  store i64 %1, ptr %489, align 8, !tbaa !20
  %490 = load i64, ptr %0, align 8, !tbaa !79
  %491 = load i64, ptr %468, align 8, !tbaa !81
  %492 = icmp eq i64 %490, %491
  br i1 %492, label %493, label %496

493:                                              ; preds = %485
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %494 = load i64, ptr %0, align 8, !tbaa !79
  %495 = load ptr, ptr %475, align 8, !tbaa !80
  br label %496

496:                                              ; preds = %485, %493
  %497 = phi ptr [ %495, %493 ], [ %486, %485 ]
  %498 = phi i64 [ %494, %493 ], [ %490, %485 ]
  %499 = add nsw i64 %498, 1
  store i64 %499, ptr %0, align 8, !tbaa !79
  %500 = getelementptr inbounds i64, ptr %497, i64 %498
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %500, align 8, !tbaa !20
  br label %608

501:                                              ; preds = %3
  %502 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %502)
  %503 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #58
  %504 = add i64 %503, 1
  %505 = call fastcc ptr @rt_alloc(i64 noundef %504, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %505, ptr nonnull readonly align 1 %6, i64 %503, i1 false)
  %506 = getelementptr inbounds nuw i8, ptr %505, i64 %503
  store i8 0, ptr %506, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
  %507 = ptrtoint ptr %505 to i64
  %508 = load i64, ptr %0, align 8, !tbaa !79
  %509 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %510 = load i64, ptr %509, align 8, !tbaa !81
  %511 = icmp eq i64 %508, %510
  br i1 %511, label %512, label %514

512:                                              ; preds = %501
  call fastcc void @grow(ptr noundef nonnull %0)
  %513 = load i64, ptr %0, align 8, !tbaa !79
  br label %514

514:                                              ; preds = %501, %512
  %515 = phi i64 [ %513, %512 ], [ %508, %501 ]
  %516 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %517 = load ptr, ptr %516, align 8, !tbaa !80
  %518 = add nsw i64 %515, 1
  store i64 %518, ptr %0, align 8, !tbaa !79
  %519 = getelementptr inbounds i64, ptr %517, i64 %515
  store i64 %507, ptr %519, align 8, !tbaa !20
  br label %608

520:                                              ; preds = %3
  %521 = icmp eq i64 %1, 0
  %522 = select i1 %521, i64 ptrtoint (ptr @.str.70 to i64), i64 ptrtoint (ptr @.str.69 to i64)
  %523 = load i64, ptr %0, align 8, !tbaa !79
  %524 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %525 = load i64, ptr %524, align 8, !tbaa !81
  %526 = icmp eq i64 %523, %525
  br i1 %526, label %527, label %529

527:                                              ; preds = %520
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %528 = load i64, ptr %0, align 8, !tbaa !79
  br label %529

529:                                              ; preds = %520, %527
  %530 = phi i64 [ %528, %527 ], [ %523, %520 ]
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %532 = load ptr, ptr %531, align 8, !tbaa !80
  %533 = add nsw i64 %530, 1
  store i64 %533, ptr %0, align 8, !tbaa !79
  %534 = getelementptr inbounds i64, ptr %532, i64 %530
  store i64 %522, ptr %534, align 8, !tbaa !20
  br label %608

535:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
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
  br i1 %548, label %549, label %537, !llvm.loop !52

549:                                              ; preds = %537
  %550 = icmp slt i64 %1, 0
  br i1 %550, label %551, label %552

551:                                              ; preds = %549
  store i8 45, ptr %5, align 4, !tbaa !19
  br label %552

552:                                              ; preds = %551, %549
  %553 = phi ptr [ %8, %551 ], [ %5, %549 ]
  %554 = phi i64 [ 1, %551 ], [ 0, %549 ]
  %555 = icmp eq i64 %546, 0
  br i1 %555, label %590, label %556

556:                                              ; preds = %552
  %557 = icmp ult i64 %546, 32
  br i1 %557, label %578, label %558

558:                                              ; preds = %556
  %559 = and i64 %546, -32
  %560 = or disjoint i64 %554, %559
  %561 = and i64 %546, 31
  br label %562

562:                                              ; preds = %562, %558
  %563 = phi i64 [ 0, %558 ], [ %574, %562 ]
  %564 = sub i64 %538, %563
  %565 = getelementptr inbounds nuw i8, ptr %4, i64 %564
  %566 = getelementptr inbounds i8, ptr %565, i64 -15
  %567 = getelementptr inbounds i8, ptr %565, i64 -31
  %568 = load <16 x i8>, ptr %566, align 1, !tbaa !19
  %569 = load <16 x i8>, ptr %567, align 1, !tbaa !19
  %570 = shufflevector <16 x i8> %568, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %571 = shufflevector <16 x i8> %569, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %572 = getelementptr inbounds nuw i8, ptr %553, i64 %563
  %573 = getelementptr inbounds nuw i8, ptr %572, i64 16
  store <16 x i8> %570, ptr %572, align 1, !tbaa !19
  store <16 x i8> %571, ptr %573, align 1, !tbaa !19
  %574 = add nuw i64 %563, 32
  %575 = icmp eq i64 %574, %559
  br i1 %575, label %576, label %562, !llvm.loop !148

576:                                              ; preds = %562
  %577 = icmp eq i64 %546, %559
  br i1 %577, label %590, label %578

578:                                              ; preds = %556, %576
  %579 = phi i64 [ %554, %556 ], [ %560, %576 ]
  %580 = phi i64 [ %546, %556 ], [ %561, %576 ]
  br label %581

581:                                              ; preds = %578, %581
  %582 = phi i64 [ %587, %581 ], [ %579, %578 ]
  %583 = phi i64 [ %584, %581 ], [ %580, %578 ]
  %584 = add i64 %583, -1
  %585 = getelementptr inbounds nuw i8, ptr %4, i64 %584
  %586 = load i8, ptr %585, align 1, !tbaa !19
  %587 = add i64 %582, 1
  %588 = getelementptr inbounds nuw i8, ptr %5, i64 %582
  store i8 %586, ptr %588, align 1, !tbaa !19
  %589 = icmp eq i64 %584, 0
  br i1 %589, label %590, label %581, !llvm.loop !149

590:                                              ; preds = %581, %576, %552
  %591 = phi i64 [ %554, %552 ], [ %560, %576 ], [ %587, %581 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  %592 = add i64 %591, 1
  %593 = tail call fastcc ptr @rt_alloc(i64 noundef %592, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %593, ptr nonnull readonly align 4 %5, i64 %591, i1 false)
  %594 = getelementptr inbounds nuw i8, ptr %593, i64 %591
  store i8 0, ptr %594, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  %595 = ptrtoint ptr %593 to i64
  %596 = load i64, ptr %0, align 8, !tbaa !79
  %597 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %598 = load i64, ptr %597, align 8, !tbaa !81
  %599 = icmp eq i64 %596, %598
  br i1 %599, label %600, label %602

600:                                              ; preds = %590
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %601 = load i64, ptr %0, align 8, !tbaa !79
  br label %602

602:                                              ; preds = %590, %600
  %603 = phi i64 [ %601, %600 ], [ %596, %590 ]
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %605 = load ptr, ptr %604, align 8, !tbaa !80
  %606 = add nsw i64 %603, 1
  store i64 %606, ptr %0, align 8, !tbaa !79
  %607 = getelementptr inbounds i64, ptr %605, i64 %603
  store i64 %595, ptr %607, align 8, !tbaa !20
  br label %608

608:                                              ; preds = %200, %165, %35, %301, %496, %529, %602, %514, %366
  ret void
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #26 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #58
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !6
  %7 = call fastcc i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull captures(none) %3) unnamed_addr #26 {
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
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(1) %14) #58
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
  %30 = load i64, ptr %3, align 8, !tbaa !150
  %31 = icmp eq i64 %0, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !152
  %35 = icmp eq i64 %1, %34
  br i1 %35, label %209, label %36

36:                                               ; preds = %32, %29
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %38 = load i32, ptr %37, align 8, !tbaa !153
  %39 = add nsw i32 %38, 1
  store i32 %39, ptr %37, align 8, !tbaa !153
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %41 = load i32, ptr %40, align 4, !tbaa !154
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !155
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
  br i1 %63, label %50, label %65, !llvm.loop !156

65:                                               ; preds = %50
  %66 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %67 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %66, ptr noundef nonnull dereferenceable(1) @.str.72) #58
  %68 = icmp eq ptr %67, null
  br i1 %68, label %119, label %69

69:                                               ; preds = %65, %79
  %70 = phi ptr [ %80, %79 ], [ %67, %65 ]
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 2
  %72 = tail call i32 @strncmp(ptr noundef nonnull %71, ptr noundef nonnull %49, i64 noundef %51) #58
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %79

74:                                               ; preds = %69
  %75 = getelementptr i8, ptr %70, i64 %51
  %76 = getelementptr i8, ptr %75, i64 2
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = icmp eq i8 %77, 9
  br i1 %78, label %82, label %79

79:                                               ; preds = %74, %69
  %80 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %71, ptr noundef nonnull dereferenceable(1) @.str.72) #58
  %81 = icmp eq ptr %80, null
  br i1 %81, label %119, label %69, !llvm.loop !157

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
  %92 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %88, i32 noundef 9) #58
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !155
  %110 = call fastcc i1 @same(i64 noundef %108, i64 noundef %109, ptr noundef nonnull %93, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  br i1 %110, label %111, label %119

111:                                              ; preds = %107
  %112 = tail call i64 @strcspn(ptr noundef nonnull %93, ptr noundef nonnull @.str.76) #58
  %113 = getelementptr inbounds nuw i8, ptr %93, i64 %112
  %114 = load i8, ptr %113, align 1, !tbaa !19
  %115 = icmp eq i8 %114, 9
  %116 = zext i1 %115 to i64
  %117 = getelementptr inbounds nuw i8, ptr %113, i64 %116
  %118 = add nuw nsw i64 %89, 1
  br label %87, !llvm.loop !158

119:                                              ; preds = %79, %87, %87, %107, %65
  %120 = phi i1 [ false, %65 ], [ true, %87 ], [ true, %87 ], [ false, %107 ], [ false, %79 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %209

121:                                              ; preds = %46
  %122 = inttoptr i64 %0 to ptr
  %123 = inttoptr i64 %1 to ptr
  %124 = load i64, ptr %122, align 8, !tbaa !79
  %125 = load i64, ptr %123, align 8, !tbaa !79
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
  %135 = load i64, ptr %122, align 8, !tbaa !79
  %136 = icmp slt i64 %134, %135
  br i1 %136, label %137, label %209, !llvm.loop !159

137:                                              ; preds = %129, %133
  %138 = phi i64 [ 0, %129 ], [ %134, %133 ]
  %139 = load ptr, ptr %130, align 8, !tbaa !80
  %140 = getelementptr inbounds nuw i64, ptr %139, i64 %138
  %141 = load i64, ptr %140, align 8, !tbaa !20
  %142 = load ptr, ptr %131, align 8, !tbaa !80
  %143 = getelementptr inbounds nuw i64, ptr %142, i64 %138
  %144 = load i64, ptr %143, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !155
  %145 = call fastcc i1 @same(i64 noundef %141, i64 noundef %144, ptr noundef nonnull %132, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #42
  br i1 %145, label %133, label %209

146:                                              ; preds = %46
  %147 = inttoptr i64 %0 to ptr
  %148 = inttoptr i64 %1 to ptr
  %149 = load i64, ptr %147, align 8, !tbaa !113
  %150 = load i64, ptr %148, align 8, !tbaa !113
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
  %160 = load i64, ptr %153, align 8, !tbaa !120
  %161 = icmp slt i64 %159, %160
  br i1 %161, label %162, label %209

162:                                              ; preds = %157
  %163 = load ptr, ptr %154, align 8, !tbaa !116
  br label %164

164:                                              ; preds = %170, %162
  %165 = phi i64 [ %159, %162 ], [ %171, %170 ]
  %166 = getelementptr inbounds %struct.Entry, ptr %163, i64 %165
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %168 = load i64, ptr %167, align 8, !tbaa !117
  %169 = icmp eq i64 %168, 0
  br i1 %169, label %170, label %173

170:                                              ; preds = %164
  %171 = add i64 %165, 1
  %172 = icmp eq i64 %171, %160
  br i1 %172, label %209, label %164, !llvm.loop !131

173:                                              ; preds = %164
  %174 = icmp slt i64 %165, 0
  br i1 %174, label %209, label %175

175:                                              ; preds = %173
  %176 = load i64, ptr %166, align 8, !tbaa !119
  %177 = tail call i64 @rt_map_find(ptr noundef nonnull %148, i64 noundef %176)
  %178 = icmp slt i64 %177, 0
  br i1 %178, label %209, label %179, !llvm.loop !160

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr %166, i64 8
  %181 = load i64, ptr %180, align 8, !tbaa !128
  %182 = load ptr, ptr %155, align 8, !tbaa !116
  %183 = getelementptr inbounds nuw %struct.Entry, ptr %182, i64 %177
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 8
  %185 = load i64, ptr %184, align 8, !tbaa !128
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !155
  %208 = call fastcc i1 @same(i64 noundef %181, i64 noundef %185, ptr noundef nonnull %207, ptr dead_on_return noundef %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #42
  br i1 %208, label %157, label %209, !llvm.loop !160

209:                                              ; preds = %137, %133, %157, %173, %175, %206, %170, %127, %146, %121, %32, %10, %12, %119, %27, %21, %17
  %210 = phi i1 [ %28, %27 ], [ %20, %17 ], [ %22, %21 ], [ %16, %12 ], [ %120, %119 ], [ true, %32 ], [ false, %146 ], [ true, %10 ], [ true, %173 ], [ false, %121 ], [ true, %170 ], [ true, %127 ], [ true, %157 ], [ false, %175 ], [ false, %206 ], [ %145, %133 ], [ %145, %137 ]
  ret i1 %210
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #26 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #58
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  %6 = load i64, ptr %0, align 8, !tbaa !79
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %21

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %11

11:                                               ; preds = %8, %17
  %12 = phi i64 [ 0, %8 ], [ %18, %17 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !80
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %10, align 4, !tbaa !6
  %16 = call fastcc i1 @same(i64 noundef %15, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br i1 %16, label %21, label %17

17:                                               ; preds = %11
  %18 = add nuw nsw i64 %12, 1
  %19 = load i64, ptr %0, align 8, !tbaa !79
  %20 = icmp slt i64 %18, %19
  br i1 %20, label %11, label %21, !llvm.loop !161

21:                                               ; preds = %11, %17, %3
  %22 = phi i64 [ -1, %3 ], [ -1, %17 ], [ %12, %11 ]
  ret i64 %22
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !79
  %4 = add i64 %3, -1
  %5 = icmp ult i64 %4, 8
  %6 = shl i64 %3, 3
  %7 = add i64 %6, 32
  %8 = select i1 %5, i64 %7, i64 32
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef true)
  br i1 %5, label %10, label %13

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store i64 0, ptr %9, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 %3, ptr %12, align 8, !tbaa !20
  br label %18

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %14, align 8, !tbaa !75
  %15 = icmp eq i64 %3, 0
  br i1 %15, label %23, label %16

16:                                               ; preds = %13
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef true)
  br label %18

18:                                               ; preds = %16, %10
  %19 = phi ptr [ %17, %16 ], [ %11, %10 ]
  %20 = phi i64 [ 8, %16 ], [ 24, %10 ]
  %21 = phi i64 [ %3, %16 ], [ 1, %10 ]
  %22 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store ptr %19, ptr %22, align 8, !tbaa !78
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  %27 = load i64, ptr %0, align 8, !tbaa !79
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %32

31:                                               ; preds = %32, %23
  ret ptr %9

32:                                               ; preds = %29, %32
  %33 = phi i64 [ 0, %29 ], [ %37, %32 ]
  %34 = load ptr, ptr %30, align 8, !tbaa !80
  %35 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !79
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !162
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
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
  br i1 %17, label %18, label %6, !llvm.loop !52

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
  br i1 %44, label %45, label %31, !llvm.loop !163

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
  br i1 %58, label %59, label %50, !llvm.loop !164

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %23, %21 ], [ %29, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 %60
  store i8 0, ptr %61, align 1, !tbaa !19
  %62 = load ptr, ptr @stdout, align 8, !tbaa !17
  %63 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %62)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @stdout, align 8, !tbaa !17
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #28 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.22, i32 noundef 0) #54
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #55
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #29 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #54
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @stderr, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8) #56
  %10 = load ptr, ptr @stderr, align 8, !tbaa !17
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #57
  unreachable
}

; Function Attrs: cold nofree nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #30 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @stderr, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4) #56
  %6 = load ptr, ptr @stderr, align 8, !tbaa !17
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #60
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
  %20 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %19) #61
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %18, %15
  %23 = phi i64 [ %19, %18 ], [ %10, %15 ]
  %24 = phi ptr [ %20, %18 ], [ %11, %15 ]
  %25 = trunc i32 %14 to i8
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 %12
  store i8 %25, ptr %26, align 1, !tbaa !19
  br label %9, !llvm.loop !165

27:                                               ; preds = %18, %2
  tail call fastcc void @out_of_memory() #54
  unreachable

28:                                               ; preds = %9, %9
  %29 = icmp eq i32 %14, -1
  %30 = icmp eq i64 %12, 0
  %31 = and i1 %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @rt_fail(ptr noundef nonnull @.str.23, i32 noundef %1) #54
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
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull readonly align 1 %11, i64 %42, i1 false)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 %42
  store i8 0, ptr %45, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %11) #42
  ret ptr %44
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #32

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #33

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %18, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %6 = tail call ptr @__errno_location() #59
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10) #42
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %18, label %10

10:                                               ; preds = %4
  %11 = load i32, ptr %6, align 4, !tbaa !6
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %10
  %14 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.10) #58
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %4, %10, %13
  %19 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.24)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  br label %4

20:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  %3 = call i32 @stat(ptr noundef %0, ptr noundef nonnull %2) #42
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %7 = load i32, ptr %6, align 8, !tbaa !166
  %8 = and i32 %7, 61440
  %9 = icmp eq i32 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  ret i64 %18
}

; Function Attrs: nofree nounwind
declare noundef i32 @stat(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #60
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #61
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !169

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #54
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.27, i64 3)
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %34, i64 3, i64 0
  br label %36

36:                                               ; preds = %32, %29
  %37 = phi i64 [ 0, %29 ], [ %35, %32 ]
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %37
  %39 = sub i64 %12, %37
  %40 = add i64 %39, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr nonnull readonly align 1 %38, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %13) #42
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #58
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.28)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #54
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  %5 = call i32 @stat(ptr noundef readonly %0, ptr noundef nonnull %4) #42
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %9 = load i32, ptr %8, align 8, !tbaa !166
  %10 = and i32 %9, 61440
  %11 = icmp eq i32 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %20

17:                                               ; preds = %12
  %18 = tail call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  %19 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !75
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
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !75
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !20
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = load i64, ptr %14, align 8, !tbaa !79
  %19 = load i64, ptr %16, align 8, !tbaa !81
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %12
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %22 = load i64, ptr %14, align 8, !tbaa !79
  br label %23

23:                                               ; preds = %12, %21
  %24 = phi i64 [ %22, %21 ], [ %18, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %26

26:                                               ; preds = %41, %23
  %27 = phi i64 [ %24, %23 ], [ %42, %41 ]
  %28 = phi ptr [ %17, %23 ], [ %37, %41 ]
  %29 = ptrtoint ptr %28 to i64
  %30 = load ptr, ptr %25, align 8, !tbaa !80
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %14, align 8, !tbaa !79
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
  %38 = load i64, ptr %14, align 8, !tbaa !79
  %39 = load i64, ptr %16, align 8, !tbaa !81
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !170

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !79
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !15
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !79
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !20
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %99, label %56, !llvm.loop !171

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %99, label %58, !llvm.loop !171

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !79
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.29)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #54
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store <2 x i64> splat (i64 1), ptr %65, align 8, !tbaa !20
  %66 = load i64, ptr %13, align 8, !tbaa !79
  %67 = icmp sgt i64 %66, 0
  br i1 %67, label %68, label %70

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %82

70:                                               ; preds = %93, %63
  %71 = ptrtoint ptr %64 to i64
  %72 = load i64, ptr %5, align 8, !tbaa !79
  %73 = load i64, ptr %7, align 8, !tbaa !81
  %74 = icmp eq i64 %72, %73
  br i1 %74, label %75, label %77

75:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %76 = load i64, ptr %5, align 8, !tbaa !79
  br label %77

77:                                               ; preds = %70, %75
  %78 = phi i64 [ %76, %75 ], [ %72, %70 ]
  %79 = load ptr, ptr %11, align 8, !tbaa !80
  %80 = add nsw i64 %78, 1
  store i64 %80, ptr %5, align 8, !tbaa !79
  %81 = getelementptr inbounds i64, ptr %79, i64 %78
  store i64 %71, ptr %81, align 8, !tbaa !20
  br label %99

82:                                               ; preds = %68, %93
  %83 = phi i64 [ 0, %68 ], [ %96, %93 ]
  %84 = load ptr, ptr %69, align 8, !tbaa !80
  %85 = getelementptr inbounds nuw i64, ptr %84, i64 %83
  %86 = load i64, ptr %85, align 8, !tbaa !20
  %87 = load i64, ptr %14, align 8, !tbaa !79
  %88 = icmp slt i64 %83, %87
  br i1 %88, label %89, label %93

89:                                               ; preds = %82
  %90 = load ptr, ptr %25, align 8, !tbaa !80
  %91 = getelementptr inbounds nuw i64, ptr %90, i64 %83
  %92 = load i64, ptr %91, align 8, !tbaa !20
  br label %93

93:                                               ; preds = %82, %89
  %94 = phi i64 [ %92, %89 ], [ ptrtoint (ptr @.str.9 to i64), %82 ]
  %95 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %86)
  store i64 %94, ptr %95, align 8, !tbaa !20
  %96 = add nuw nsw i64 %83, 1
  %97 = load i64, ptr %13, align 8, !tbaa !79
  %98 = icmp slt i64 %96, %97
  br i1 %98, label %82, label %70, !llvm.loop !172

99:                                               ; preds = %56, %51, %77
  %100 = phi ptr [ %13, %77 ], [ %13, %51 ], [ %14, %56 ]
  %101 = load i8, ptr %48, align 1, !tbaa !19
  %102 = icmp eq i8 %101, 0
  br i1 %102, label %103, label %12

103:                                              ; preds = %99, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.77) #58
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
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef false)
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
  br label %25, !llvm.loop !173

37:                                               ; preds = %25, %29
  %38 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef false)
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
  br i1 %48, label %40, label %49, !llvm.loop !174

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.77) #58
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.30)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %8 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #54
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 1
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #54
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !75
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %12 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %38, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 16
  br label %19

16:                                               ; preds = %31
  %17 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %38, label %19, !llvm.loop !175

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = zext i8 %24 to i64
  %26 = load i64, ptr %9, align 8, !tbaa !79
  %27 = load i64, ptr %11, align 8, !tbaa !81
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %21
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %30 = load i64, ptr %9, align 8, !tbaa !79
  br label %31

31:                                               ; preds = %21, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %21 ]
  %33 = load ptr, ptr %15, align 8, !tbaa !80
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %9, align 8, !tbaa !79
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !176

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !79
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call noalias ptr @malloc(i64 noundef %5) #60
  %7 = icmp eq ptr %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %3
  %9 = icmp sgt i64 %4, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !80
  br label %18

13:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #54
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.30)
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  tail call void @free(ptr noundef nonnull %6) #42
  br label %42

18:                                               ; preds = %10, %29
  %19 = phi i64 [ 0, %10 ], [ %32, %29 ]
  %20 = getelementptr inbounds nuw i64, ptr %12, i64 %19
  %21 = load i64, ptr %20, align 8, !tbaa !20
  %22 = icmp ugt i64 %21, 255
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  tail call void @free(ptr noundef nonnull %6) #42
  %24 = tail call ptr @rt_int_text(i64 noundef %21)
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.33, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #54
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !19
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !177

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !79
  %36 = tail call i64 @fwrite(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15)
  %37 = load i64, ptr %1, align 8, !tbaa !79
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6) #42
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #54
  unreachable

44:                                               ; preds = %34
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0) #42
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1) #42
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i32 noundef 511) #42
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call ptr @__errno_location() #59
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !178
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %union.pthread_attr_t, align 8
  %5 = alloca i64, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #42
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #42
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #42
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #42
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #54
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @read(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #42
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !180

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @close(i32 noundef %20) #42
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @close(i32 noundef %22) #42
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @pipe(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #28 {
  tail call fastcc void @find_stack()
  tail call void %0() #42
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i64 @fwrite(ptr nonnull @.str.80, i64 8, i64 1, ptr %2)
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
  %14 = tail call i64 @write(i32 noundef %13, ptr noundef nonnull @.str.9, i64 noundef 1) #42
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #57
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @pause() #42
  br label %17
}

; Function Attrs: nofree
declare noundef i64 @read(i32 noundef, ptr noundef captures(none), i64 noundef) local_unnamed_addr #35

declare i32 @close(i32 noundef) local_unnamed_addr #36

; Function Attrs: nofree nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #9 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #42
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.34, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #42
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %union.pthread_attr_t, align 8
  %6 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  store ptr %2, ptr %4, align 8, !tbaa !181
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !183
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !184
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store <2 x i32> <i32 1, i32 0>, ptr %12, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #42
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #42
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #42
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !183
  %19 = load ptr, ptr %10, align 8, !tbaa !184
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #42
  br label %25

21:                                               ; preds = %3
  %22 = load i64, ptr %6, align 8, !tbaa !20
  %23 = call i32 @pthread_join(i64 noundef %22, ptr noundef null) #42
  %24 = load i32, ptr %12, align 8, !tbaa !185
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !181
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !183
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !184
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #42
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !185
  ret ptr null
}

declare i32 @pthread_join(i64 noundef, ptr noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = load i32, ptr @argument_count, align 4, !tbaa !6
  %2 = sext i32 %1 to i64
  %3 = add nsw i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl nsw i64 %2, 3
  %6 = add nsw i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !20
  br label %17

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !75
  %14 = icmp eq i32 %1, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef true)
  br label %17

17:                                               ; preds = %15, %9
  %18 = phi ptr [ %16, %15 ], [ %10, %9 ]
  %19 = phi i64 [ 8, %15 ], [ 24, %9 ]
  %20 = phi i64 [ %2, %15 ], [ 1, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %18, ptr %21, align 8, !tbaa !78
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
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !178
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !15
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #58
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull readonly align 1 %36, i64 %37, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !19
  %41 = ptrtoint ptr %39 to i64
  %42 = load i64, ptr %8, align 8, !tbaa !79
  %43 = load i64, ptr %29, align 8, !tbaa !81
  %44 = icmp eq i64 %42, %43
  br i1 %44, label %45, label %47

45:                                               ; preds = %32
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %46 = load i64, ptr %8, align 8, !tbaa !79
  br label %47

47:                                               ; preds = %32, %45
  %48 = phi i64 [ %46, %45 ], [ %42, %32 ]
  %49 = load ptr, ptr %30, align 8, !tbaa !80
  %50 = add nsw i64 %48, 1
  store i64 %50, ptr %8, align 8, !tbaa !79
  %51 = getelementptr inbounds i64, ptr %49, i64 %48
  store i64 %41, ptr %51, align 8, !tbaa !20
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !6
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !186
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
  %7 = load i64, ptr %0, align 8, !tbaa !79
  %8 = shl i64 %7, 3
  %9 = add i64 %8, 8
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  %11 = load i64, ptr %0, align 8, !tbaa !79
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %35

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !80
  %16 = icmp ult i64 %11, 4
  br i1 %16, label %33, label %17

17:                                               ; preds = %13
  %18 = and i64 %11, 9223372036854775804
  br label %19

19:                                               ; preds = %19, %17
  %20 = phi i64 [ 0, %17 ], [ %29, %19 ]
  %21 = getelementptr inbounds nuw i64, ptr %15, i64 %20
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load <2 x i64>, ptr %21, align 8, !tbaa !20
  %24 = load <2 x i64>, ptr %22, align 8, !tbaa !20
  %25 = inttoptr <2 x i64> %23 to <2 x ptr>
  %26 = inttoptr <2 x i64> %24 to <2 x ptr>
  %27 = getelementptr inbounds nuw ptr, ptr %10, i64 %20
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store <2 x ptr> %25, ptr %27, align 8, !tbaa !15
  store <2 x ptr> %26, ptr %28, align 8, !tbaa !15
  %29 = add nuw i64 %20, 4
  %30 = icmp eq i64 %29, %18
  br i1 %30, label %31, label %19, !llvm.loop !187

31:                                               ; preds = %19
  %32 = icmp eq i64 %11, %18
  br i1 %32, label %35, label %33

33:                                               ; preds = %13, %31
  %34 = phi i64 [ 0, %13 ], [ %18, %31 ]
  br label %38

35:                                               ; preds = %38, %31, %3
  %36 = tail call i32 @fork() #42
  %37 = icmp eq i32 %36, 0
  br i1 %37, label %46, label %65

38:                                               ; preds = %33, %38
  %39 = phi i64 [ %44, %38 ], [ %34, %33 ]
  %40 = getelementptr inbounds nuw i64, ptr %15, i64 %39
  %41 = load i64, ptr %40, align 8, !tbaa !20
  %42 = inttoptr i64 %41 to ptr
  %43 = getelementptr inbounds nuw ptr, ptr %10, i64 %39
  store ptr %42, ptr %43, align 8, !tbaa !15
  %44 = add nuw nsw i64 %39, 1
  %45 = icmp eq i64 %44, %11
  br i1 %45, label %35, label %38, !llvm.loop !188

46:                                               ; preds = %35
  %47 = icmp eq ptr %2, null
  br i1 %47, label %62, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %1, align 1, !tbaa !19
  %50 = icmp eq i8 %49, 0
  %51 = select i1 %50, ptr @.str.81, ptr %1
  %52 = load ptr, ptr @stdin, align 8, !tbaa !17
  %53 = tail call ptr @freopen(ptr noundef nonnull %51, ptr noundef nonnull @.str.25, ptr noundef %52) #42
  %54 = icmp eq ptr %53, null
  br i1 %54, label %59, label %55

55:                                               ; preds = %48
  %56 = load ptr, ptr @stdout, align 8, !tbaa !17
  %57 = tail call ptr @freopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.30, ptr noundef %56) #42
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55, %48
  tail call void @_exit(i32 noundef 127) #55
  unreachable

60:                                               ; preds = %55
  %61 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #42
  br label %62

62:                                               ; preds = %46, %60
  %63 = load ptr, ptr %10, align 8, !tbaa !15
  %64 = tail call i32 @execvp(ptr noundef %63, ptr noundef nonnull %10) #42
  tail call void @_exit(i32 noundef 127) #55
  unreachable

65:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  %66 = icmp slt i32 %36, 0
  br i1 %66, label %80, label %67

67:                                               ; preds = %65
  %68 = call i32 @waitpid(i32 noundef %36, ptr noundef nonnull %4, i32 noundef 0) #42
  %69 = icmp slt i32 %68, 0
  br i1 %69, label %80, label %70

70:                                               ; preds = %67
  %71 = load i32, ptr %4, align 4, !tbaa !6
  %72 = and i32 %71, 127
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %80

74:                                               ; preds = %70
  %75 = lshr i32 %71, 8
  %76 = and i32 %75, 255
  %77 = icmp eq i32 %76, 127
  %78 = select i1 %77, i32 -1, i32 %76
  %79 = sext i32 %78 to i64
  br label %80

80:                                               ; preds = %65, %67, %70, %74
  %81 = phi i64 [ %79, %74 ], [ -1, %70 ], [ -1, %67 ], [ -1, %65 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  ret i64 %81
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #42
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #42
  %6 = load i64, ptr %1, align 8, !tbaa !189
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !190
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #42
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
declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.35, i32 noundef %2) #54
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #42
  %17 = load i64, ptr %5, align 8, !tbaa !189
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !190
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #42
  %46 = load i64, ptr %4, align 8, !tbaa !189
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !190
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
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
  br i1 %62, label %63, label %41, !llvm.loop !191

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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #42
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #42
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !190
  %8 = load <2 x i32>, ptr %5, align 16, !tbaa !6
  %9 = add nsw <2 x i32> %8, <i32 1, i32 1900>
  %10 = shufflevector <2 x i32> %9, <2 x i32> poison, <2 x i32> <i32 1, i32 0>
  %11 = sext <2 x i32> %10 to <2 x i64>
  %12 = load <4 x i32>, ptr %2, align 16, !tbaa !6
  %13 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store ptr %14, ptr %15, align 8, !tbaa !78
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #42
  ret ptr %13
}

; Function Attrs: nounwind
declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #42
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [4 x i8], align 4
  %5 = alloca %struct.tm, align 8
  %6 = alloca i64, align 8
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.36) #58
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %111, label %9

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %10, label %55 [
    i8 0, label %73
    i8 47, label %108
  ]

11:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %12

12:                                               ; preds = %11, %66
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 47
  br i1 %14, label %108, label %15

15:                                               ; preds = %12
  %16 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #58
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %108

18:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  store i32 0, ptr %4, align 4
  %19 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %20 = add i64 %19, 1
  %21 = add i64 %19, 25
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %22, ptr noundef nonnull readonly align 1 dereferenceable(24) @.str.38, i64 24, i1 false)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull readonly align 1 %0, i64 %20, i1 false)
  %24 = tail call noalias ptr @fopen(ptr noundef nonnull %22, ptr noundef nonnull @.str.25)
  %25 = icmp eq ptr %24, null
  br i1 %25, label %33, label %26

26:                                               ; preds = %18
  %27 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %24)
  %28 = icmp eq i64 %27, 4
  %29 = load i32, ptr %4, align 4
  %30 = icmp eq i32 %29, 1718180436
  %31 = select i1 %28, i1 %30, i1 false
  %32 = tail call i32 @fclose(ptr noundef nonnull %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br i1 %31, label %73, label %34, !llvm.loop !192

33:                                               ; preds = %18
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %34

34:                                               ; preds = %33, %26
  %35 = load i8, ptr %0, align 1, !tbaa !19
  %36 = icmp eq i8 %35, 47
  br i1 %36, label %108, label %37

37:                                               ; preds = %34
  %38 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #58
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %108

40:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  store i32 0, ptr %4, align 4
  %41 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %42 = add i64 %41, 1
  %43 = add i64 %41, 15
  %44 = tail call fastcc ptr @rt_alloc(i64 noundef %43, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %44, ptr noundef nonnull readonly align 1 dereferenceable(14) @.str.39, i64 14, i1 false)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 14
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %45, ptr nonnull readonly align 1 %0, i64 %42, i1 false)
  %46 = tail call noalias ptr @fopen(ptr noundef nonnull %44, ptr noundef nonnull @.str.25)
  %47 = icmp eq ptr %46, null
  br i1 %47, label %107, label %48

48:                                               ; preds = %40
  %49 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %46)
  %50 = icmp eq i64 %49, 4
  %51 = load i32, ptr %4, align 4
  %52 = icmp eq i32 %51, 1718180436
  %53 = select i1 %50, i1 %52, i1 false
  %54 = tail call i32 @fclose(ptr noundef nonnull %46)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br i1 %53, label %73, label %108

55:                                               ; preds = %9
  %56 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #58
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %108

58:                                               ; preds = %55
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  store i32 0, ptr %4, align 4
  %59 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %60 = add i64 %59, 1
  %61 = add i64 %59, 21
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(20) %62, ptr noundef nonnull readonly align 1 dereferenceable(20) @.str.37, i64 20, i1 false)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %63, ptr nonnull readonly align 1 %0, i64 %60, i1 false)
  %64 = tail call noalias ptr @fopen(ptr noundef nonnull %62, ptr noundef nonnull @.str.25)
  %65 = icmp eq ptr %64, null
  br i1 %65, label %11, label %66

66:                                               ; preds = %58
  %67 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4, ptr noundef nonnull %64)
  %68 = icmp eq i64 %67, 4
  %69 = load i32, ptr %4, align 4
  %70 = icmp eq i32 %69, 1718180436
  %71 = select i1 %68, i1 %70, i1 false
  %72 = tail call i32 @fclose(ptr noundef nonnull %64)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br i1 %71, label %73, label %12, !llvm.loop !192

73:                                               ; preds = %66, %26, %9, %48
  %74 = tail call ptr @getenv(ptr noundef nonnull @.str.42) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  store i64 %1, ptr %6, align 8, !tbaa !20
  %75 = icmp eq ptr %74, null
  br i1 %75, label %81, label %76

76:                                               ; preds = %73
  %77 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %74) #58
  %78 = add i64 %77, 1
  %79 = tail call fastcc ptr @rt_alloc(i64 noundef %78, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %79, ptr nonnull readonly align 1 %74, i64 %77, i1 false)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %77
  store i8 0, ptr %80, align 1, !tbaa !19
  br label %81

81:                                               ; preds = %76, %73
  %82 = phi ptr [ %79, %76 ], [ null, %73 ]
  %83 = load i8, ptr %0, align 1, !tbaa !19
  %84 = icmp eq i8 %83, 0
  br i1 %84, label %92, label %85

85:                                               ; preds = %81
  %86 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #58
  %87 = add i64 %86, 1
  %88 = add i64 %86, 2
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef %88, i1 noundef false)
  store i8 58, ptr %89, align 1
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %90, ptr nonnull readonly align 1 %0, i64 %87, i1 false)
  %91 = tail call i32 @setenv(ptr noundef nonnull @.str.42, ptr noundef nonnull %89, i32 noundef 1) #42
  br label %92

92:                                               ; preds = %85, %81
  tail call void @tzset() #42
  %93 = call ptr @localtime_r(ptr noundef nonnull %6, ptr noundef nonnull %5) #42
  %94 = icmp eq ptr %93, null
  %95 = load i8, ptr %0, align 1, !tbaa !19
  %96 = icmp eq i8 %95, 0
  br i1 %96, label %104, label %97

97:                                               ; preds = %92
  %98 = icmp eq ptr %82, null
  br i1 %98, label %101, label %99

99:                                               ; preds = %97
  %100 = call i32 @setenv(ptr noundef nonnull @.str.42, ptr noundef nonnull %82, i32 noundef 1) #42
  br label %103

101:                                              ; preds = %97
  %102 = call i32 @unsetenv(ptr noundef nonnull @.str.42) #42
  br label %103

103:                                              ; preds = %101, %99
  call void @tzset() #42
  br label %104

104:                                              ; preds = %103, %92
  %105 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %106 = load i64, ptr %105, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  br i1 %94, label %108, label %111

107:                                              ; preds = %40
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %108

108:                                              ; preds = %107, %55, %12, %15, %34, %37, %9, %104, %48
  %109 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef nonnull %0)
  %110 = call ptr @rt_join(ptr noundef %109, ptr noundef nonnull @.str.45)
  call void @rt_fail(ptr noundef %110, i32 noundef %2) #54
  unreachable

111:                                              ; preds = %104, %3
  %112 = phi i64 [ 0, %3 ], [ %106, %104 ]
  ret i64 %112
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #37

; Function Attrs: nounwind
declare i32 @setenv(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare void @tzset() local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare noundef i32 @unsetenv(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.46, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #42, !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sqrt(double noundef) local_unnamed_addr #38

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.47, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #54
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #39 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #42, !tbaa !6
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @exp(double noundef %0) #42, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @exp(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @sin(double noundef %0) #42, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sin(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @cos(double noundef %0) #42, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @tan(double noundef %0) #42, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @tan(double noundef) local_unnamed_addr #38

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
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #42, !tbaa !6
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.48, i32 noundef %22, double noundef %0)
  %24 = call double @strtod(ptr noundef nonnull captures(none) %3, ptr noundef null) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #54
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.82)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #54
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal ptr @rt_environment(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @getenv(ptr noundef %0) #42
  %3 = icmp eq ptr %2, null
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #58
  %6 = add i64 %5, 1
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %5, i1 false)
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
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #54
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !189
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !190
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @nanosleep(ptr noundef nonnull %3, ptr noundef nonnull %3) #42
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = tail call ptr @__errno_location() #59
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !193

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret void
}

declare i32 @nanosleep(ptr noundef, ptr noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !194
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
  %17 = load i64, ptr %4, align 8, !tbaa !196
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !196
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !196
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !197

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
  %34 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !19
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !19
  %43 = add nuw nsw i64 %29, 1
  %44 = icmp eq i64 %43, 32
  br i1 %44, label %45, label %28, !llvm.loop !198

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %46, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #40 {
  %3 = alloca [72 x i8], align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !194
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(71) %7, i8 0, i64 71, i1 false)
  store i8 -128, ptr %3, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %9 = load i64, ptr %8, align 8, !tbaa !196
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
  store i64 %37, ptr %4, align 8, !tbaa !194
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
  %49 = load i64, ptr %8, align 8, !tbaa !196
  %50 = add i64 %49, %47
  store i64 %50, ptr %8, align 8, !tbaa !196
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 %47
  %52 = sub i64 %45, %47
  %53 = icmp eq i64 %50, 64
  br i1 %53, label %54, label %55

54:                                               ; preds = %42
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %41)
  store i64 0, ptr %8, align 8, !tbaa !196
  br label %55

55:                                               ; preds = %54, %42
  %56 = phi i64 [ 0, %54 ], [ %50, %42 ]
  %57 = icmp eq i64 %52, 0
  br i1 %57, label %39, label %42, !llvm.loop !197

58:                                               ; preds = %59
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  br i1 %73, label %58, label %59, !llvm.loop !199
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !194
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !194
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !196
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = tail call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %18, i64 %21, i1 false)
  %23 = load i64, ptr %13, align 8, !tbaa !196
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !196
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !196
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !197

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !194
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !194
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !196
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = tail call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %45, ptr align 1 %41, i64 %44, i1 false)
  %46 = load i64, ptr %36, align 8, !tbaa !196
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !196
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !196
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !197

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %72, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !19
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.83, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = add nuw nsw i64 %58, 1
  %73 = icmp eq i64 %72, 32
  br i1 %73, label %74, label %57, !llvm.loop !198

74:                                               ; preds = %57
  %75 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %75, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  %3 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.84, ptr noundef nonnull @.str.25)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.85, i32 noundef %0) #54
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 1
  %4 = alloca [32 x i8], align 1
  %5 = alloca [23 x i8], align 1
  %6 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  %7 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.84, ptr noundef nonnull @.str.25)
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
  %20 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %19
  %21 = extractelement <2 x i8> %17, i64 1
  %22 = zext nneg i8 %21 to i64
  %23 = getelementptr inbounds nuw i8, ptr @.str.50, i64 %22
  %24 = load i8, ptr %20, align 1, !tbaa !19
  %25 = load i8, ptr %23, align 1, !tbaa !19
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 %14
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 %14
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 1
  store i8 %24, ptr %26, align 1, !tbaa !19
  store i8 %25, ptr %28, align 1, !tbaa !19
  %29 = add nuw i64 %14, 2
  %30 = icmp eq i64 %29, 22
  br i1 %30, label %32, label %13, !llvm.loop !200

31:                                               ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.85, i32 noundef %1) #54
  unreachable

32:                                               ; preds = %13
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %33, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  %34 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.51, i32 noundef 600000, ptr noundef nonnull %5)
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
  %58 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %59, ptr %37, align 1, !tbaa !19
  %61 = lshr i32 %55, 12
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %37, i64 2
  store i8 %65, ptr %60, align 1, !tbaa !19
  %67 = lshr i32 %55, 6
  %68 = and i32 %67, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = getelementptr inbounds nuw i8, ptr %37, i64 3
  store i8 %71, ptr %66, align 1, !tbaa !19
  br i1 %48, label %73, label %80

73:                                               ; preds = %54
  %74 = and i32 %55, 63
  %75 = zext nneg i32 %74 to i64
  %76 = getelementptr inbounds nuw i8, ptr @.str.87, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 %77, ptr %72, align 1, !tbaa !19
  %79 = add nuw nsw i64 %38, 3
  br label %36

80:                                               ; preds = %54
  store i8 61, ptr %72, align 1, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 0, ptr %81, align 1, !tbaa !19
  %82 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #58
  %83 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %35) #58
  %84 = add i64 %83, 1
  %85 = add i64 %84, %82
  %86 = call fastcc ptr @rt_alloc(i64 noundef %85, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %86, ptr nonnull readonly align 1 %6, i64 %82, i1 false)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 %82
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %87, ptr nonnull readonly align 1 %35, i64 %84, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  ret ptr %86
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull captures(none) %3) unnamed_addr #41 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 4
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 4
  %11 = alloca [8 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #58
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !201
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #58
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !194
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !194
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !196
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !196
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = tail call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %30, ptr align 1 %26, i64 %29, i1 false)
  %31 = load i64, ptr %18, align 8, !tbaa !196
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !196
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !196
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !197

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !194
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !194
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.88, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = tail call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %54, ptr align 1 %50, i64 %53, i1 false)
  %55 = load i64, ptr %46, align 8, !tbaa !196
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !196
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !196
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !197

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #42
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !201
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !194
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !194
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !196
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = tail call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %77, ptr align 1 %73, i64 %76, i1 false)
  %78 = load i64, ptr %68, align 8, !tbaa !196
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !196
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !196
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !197

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 4 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #42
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
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  ret void

130:                                              ; preds = %93, %130
  %131 = phi i64 [ %228, %130 ], [ 1, %93 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #42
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
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #42
  %228 = add nuw nsw i64 %131, 1
  %229 = icmp eq i64 %228, %2
  br i1 %229, label %129, label %130, !llvm.loop !202
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 1
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.52, i64 noundef 14) #58
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
  %9 = call i64 @strtoll(ptr noundef nonnull %8, ptr noundef nonnull %3, i32 noundef 10) #42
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
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #58
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  %23 = ptrtoint ptr %20 to i64
  %24 = ptrtoint ptr %19 to i64
  %25 = sub i64 %23, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %25, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  store i8 0, ptr %28, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %27, i64 noundef %9, ptr noundef %4)
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef false)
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
  %77 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #58
  %78 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #58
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
  br i1 %97, label %83, label %86, !llvm.loop !203

98:                                               ; preds = %80, %83, %74
  %99 = phi i64 [ 0, %74 ], [ 1, %80 ], [ %85, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #42
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #21

; Function Attrs: nounwind
declare i32 @pthread_getattr_np(i64 noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i64 @pthread_self() local_unnamed_addr #20

; Function Attrs: nounwind
declare i32 @pthread_attr_getstack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @pthread_attr_destroy(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @sigaltstack(ptr noundef, ptr noundef) local_unnamed_addr #34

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
  tail call fastcc void @stack_full() #54
  unreachable

13:                                               ; preds = %8, %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #42
  ret void
}

; Function Attrs: nounwind
declare i32 @sigemptyset(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @sigaction(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @stack_full() unnamed_addr #5 {
  %1 = load ptr, ptr @test_name, align 8, !tbaa !15
  %2 = icmp eq ptr %1, null
  br i1 %2, label %4, label %3

3:                                                ; preds = %0
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.56, i32 noundef 0) #54
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @stderr, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.57, ptr noundef %7) #56
  %9 = load ptr, ptr @stderr, align 8, !tbaa !17
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.56, ptr noundef %9) #56
  %11 = load ptr, ptr @stderr, align 8, !tbaa !17
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11) #56
  tail call void @_Exit(i32 noundef 1) #57
  unreachable
}

; Function Attrs: nounwind
declare ptr @signal(i32 noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #42
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #42
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #42

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #43

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !20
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
  %15 = load i64, ptr %14, align 8, !tbaa !20
  tail call fastcc void @mark(i64 noundef %15)
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = icmp ugt ptr %16, %5
  br i1 %17, label %18, label %12, !llvm.loop !204

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !20
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !22
  %25 = load ptr, ptr %24, align 8, !tbaa !24
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !20
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !205

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !178
  %33 = add i64 %31, -1
  store i64 %33, ptr @pending_count, align 8, !tbaa !20
  %34 = getelementptr inbounds nuw ptr, ptr %32, i64 %33
  %35 = load ptr, ptr %34, align 8, !tbaa !15
  %36 = ptrtoint ptr %35 to i64
  %37 = load i64, ptr @lowest, align 8, !tbaa !20
  %38 = icmp ule i64 %37, %36
  %39 = load i64, ptr @highest, align 8
  %40 = icmp ugt i64 %39, %36
  tail call void @llvm.assume(i1 %38)
  tail call void @llvm.assume(i1 %40)
  %41 = lshr i64 %36, 16
  %42 = mul i64 %41, -7046029254386353131
  %43 = lshr i64 %42, 20
  %44 = load i64, ptr @table_size, align 8, !tbaa !20
  %45 = add i64 %44, -1
  %46 = load ptr, ptr @table, align 8, !tbaa !40
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !38, !nonnull !206, !noundef !206
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !38
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load i64, ptr %60, align 8, !tbaa !207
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
  %71 = load i64, ptr %70, align 8, !tbaa !20
  tail call fastcc void @mark(i64 noundef %71)
  %72 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %73 = icmp ugt ptr %72, %62
  br i1 %73, label %74, label %68, !llvm.loop !204

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !20
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !208

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr null, ptr @blocks, align 8, !tbaa !38
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(320) @free_cells, i8 0, i64 320, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %202, label %82

82:                                               ; preds = %79, %195
  %83 = phi i64 [ %197, %195 ], [ 0, %79 ]
  %84 = phi i64 [ %196, %195 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %195 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !39
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %88 = load i64, ptr %87, align 8, !tbaa !209
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %151, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 48
  %92 = load ptr, ptr %91, align 8, !tbaa !34
  %93 = icmp ult i64 %88, 8
  br i1 %93, label %136, label %94

94:                                               ; preds = %90
  %95 = icmp ult i64 %88, 32
  br i1 %95, label %119, label %96

96:                                               ; preds = %94
  %97 = and i64 %88, 24
  %98 = and i64 %88, -32
  br label %99

99:                                               ; preds = %99, %96
  %100 = phi i64 [ 0, %96 ], [ %111, %99 ]
  %101 = phi <16 x i64> [ zeroinitializer, %96 ], [ %109, %99 ]
  %102 = phi <16 x i64> [ zeroinitializer, %96 ], [ %110, %99 ]
  %103 = getelementptr inbounds nuw i8, ptr %92, i64 %100
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %105 = load <16 x i8>, ptr %103, align 1, !tbaa !19
  %106 = load <16 x i8>, ptr %104, align 1, !tbaa !19
  %107 = zext <16 x i8> %105 to <16 x i64>
  %108 = zext <16 x i8> %106 to <16 x i64>
  %109 = add <16 x i64> %101, %107
  %110 = add <16 x i64> %102, %108
  %111 = add nuw i64 %100, 32
  %112 = icmp eq i64 %111, %98
  br i1 %112, label %113, label %99, !llvm.loop !210

113:                                              ; preds = %99
  %114 = add <16 x i64> %110, %109
  %115 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %114)
  %116 = icmp eq i64 %88, %98
  br i1 %116, label %139, label %117

117:                                              ; preds = %113
  %118 = icmp eq i64 %97, 0
  br i1 %118, label %136, label %119, !prof !66

119:                                              ; preds = %94, %117
  %120 = phi i64 [ %98, %117 ], [ 0, %94 ]
  %121 = phi i64 [ %115, %117 ], [ 0, %94 ]
  %122 = and i64 %88, -8
  %123 = insertelement <8 x i64> <i64 poison, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0>, i64 %121, i64 0
  br label %124

124:                                              ; preds = %124, %119
  %125 = phi i64 [ %120, %119 ], [ %131, %124 ]
  %126 = phi <8 x i64> [ %123, %119 ], [ %130, %124 ]
  %127 = getelementptr inbounds nuw i8, ptr %92, i64 %125
  %128 = load <8 x i8>, ptr %127, align 1, !tbaa !19
  %129 = zext <8 x i8> %128 to <8 x i64>
  %130 = add <8 x i64> %126, %129
  %131 = add nuw i64 %125, 8
  %132 = icmp eq i64 %131, %122
  br i1 %132, label %133, label %124, !llvm.loop !211

133:                                              ; preds = %124
  %134 = tail call i64 @llvm.vector.reduce.add.v8i64(<8 x i64> %130)
  %135 = icmp eq i64 %88, %122
  br i1 %135, label %139, label %136

136:                                              ; preds = %90, %117, %133
  %137 = phi i64 [ 0, %90 ], [ %98, %117 ], [ %122, %133 ]
  %138 = phi i64 [ 0, %90 ], [ %115, %117 ], [ %134, %133 ]
  br label %142

139:                                              ; preds = %142, %133, %113
  %140 = phi i64 [ %134, %133 ], [ %115, %113 ], [ %148, %142 ]
  %141 = icmp eq i64 %140, 0
  br i1 %141, label %151, label %158

142:                                              ; preds = %136, %142
  %143 = phi i64 [ %149, %142 ], [ %137, %136 ]
  %144 = phi i64 [ %148, %142 ], [ %138, %136 ]
  %145 = getelementptr inbounds nuw i8, ptr %92, i64 %143
  %146 = load i8, ptr %145, align 1, !tbaa !19
  %147 = zext i8 %146 to i64
  %148 = add i64 %144, %147
  %149 = add nuw i64 %143, 1
  %150 = icmp eq i64 %149, %88
  br i1 %150, label %139, label %142, !llvm.loop !212

151:                                              ; preds = %139, %82
  %152 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %153 = load i64, ptr %152, align 8, !tbaa !213
  %154 = icmp ugt i64 %153, 1
  br i1 %154, label %155, label %156

155:                                              ; preds = %151
  tail call void @free(ptr noundef nonnull %85) #42
  br label %195, !llvm.loop !214

156:                                              ; preds = %151
  %157 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  store ptr %157, ptr %85, align 8, !tbaa !39
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !38
  br label %195, !llvm.loop !214

158:                                              ; preds = %139
  %159 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %160 = load i64, ptr %159, align 8, !tbaa !207
  %161 = mul i64 %160, %140
  %162 = add i64 %161, %83
  %163 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %164 = load i64, ptr %163, align 8, !tbaa !213
  %165 = add i64 %164, %84
  %166 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %166, ptr %85, align 8, !tbaa !39
  store ptr %85, ptr @blocks, align 8, !tbaa !38
  %167 = icmp ult i64 %160, 8257
  br i1 %167, label %168, label %194

168:                                              ; preds = %158
  %169 = lshr i64 %160, 3
  %170 = getelementptr inbounds nuw i8, ptr @class_of, i64 %169
  %171 = load i8, ptr %170, align 1, !tbaa !19
  %172 = zext i8 %171 to i64
  %173 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %172
  %174 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %175 = load i8, ptr %174, align 8, !tbaa !215, !range !216, !noundef !206
  %176 = zext nneg i8 %175 to i64
  %177 = getelementptr inbounds nuw ptr, ptr %173, i64 %176
  %178 = icmp ult i64 %140, %88
  br i1 %178, label %179, label %194

179:                                              ; preds = %168
  %180 = getelementptr inbounds nuw i8, ptr %85, i64 56
  br label %181

181:                                              ; preds = %179, %192
  %182 = phi i64 [ %88, %179 ], [ %183, %192 ]
  %183 = add i64 %182, -1
  %184 = getelementptr inbounds nuw i8, ptr %92, i64 %183
  %185 = load i8, ptr %184, align 1, !tbaa !19
  %186 = icmp eq i8 %185, 0
  br i1 %186, label %187, label %192

187:                                              ; preds = %181
  %188 = load ptr, ptr %180, align 8, !tbaa !37
  %189 = mul i64 %183, %160
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 %189
  %191 = load ptr, ptr %177, align 8, !tbaa !44
  store ptr %191, ptr %190, align 8, !tbaa !46
  store ptr %190, ptr %177, align 8, !tbaa !44
  br label %192

192:                                              ; preds = %187, %181
  %193 = icmp eq i64 %183, 0
  br i1 %193, label %194, label %181

194:                                              ; preds = %192, %168, %158
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %92, i8 0, i64 %88, i1 false)
  br label %195

195:                                              ; preds = %194, %156, %155
  %196 = phi i64 [ %165, %194 ], [ %84, %156 ], [ %84, %155 ]
  %197 = phi i64 [ %162, %194 ], [ %83, %156 ], [ %83, %155 ]
  %198 = icmp eq ptr %86, null
  br i1 %198, label %199, label %82

199:                                              ; preds = %195
  %200 = shl i64 %197, 1
  %201 = tail call i64 @llvm.umax.i64(i64 %200, i64 16777216)
  br label %202

202:                                              ; preds = %79, %199
  %203 = phi i64 [ 0, %79 ], [ %196, %199 ]
  %204 = phi i64 [ 16777216, %79 ], [ %201, %199 ]
  tail call fastcc void @table_rebuild(i64 noundef %203)
  store i64 0, ptr @allocated, align 8, !tbaa !20
  store i64 %204, ptr @next_collection, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @mark(i64 noundef %0) unnamed_addr #6 {
  %2 = load i64, ptr @lowest, align 8, !tbaa !20
  %3 = icmp uge i64 %0, %2
  %4 = load i64, ptr @highest, align 8
  %5 = icmp ult i64 %0, %4
  %6 = select i1 %3, i1 %5, i1 false
  br i1 %6, label %7, label %85

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !20
  %12 = add i64 %11, -1
  %13 = load ptr, ptr @table, align 8, !tbaa !40
  %14 = and i64 %12, %10
  %15 = shl nuw nsw i64 %14, 4
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %15
  %17 = load ptr, ptr %16, align 8, !tbaa !38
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
  %28 = load ptr, ptr %27, align 8, !tbaa !38
  %29 = icmp eq ptr %28, null
  br i1 %29, label %85, label %30, !llvm.loop !217

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !217

33:                                               ; preds = %30, %19
  %34 = phi i64 [ %15, %19 ], [ %26, %30 ]
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 %34
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !38
  %38 = icmp eq ptr %37, null
  br i1 %38, label %85, label %39

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 56
  %41 = load ptr, ptr %40, align 8, !tbaa !37
  %42 = ptrtoint ptr %41 to i64
  %43 = icmp ult i64 %0, %42
  br i1 %43, label %85, label %44

44:                                               ; preds = %39
  %45 = sub nuw i64 %0, %42
  %46 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !218
  %48 = mul i64 %47, %45
  %49 = lshr i64 %48, 32
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 24
  %51 = load i64, ptr %50, align 8, !tbaa !209
  %52 = icmp ult i64 %49, %51
  br i1 %52, label %53, label %85

53:                                               ; preds = %44
  %54 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %55 = load ptr, ptr %54, align 8, !tbaa !34
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 %49
  %57 = load i8, ptr %56, align 1, !tbaa !19
  %58 = icmp eq i8 %57, 0
  br i1 %58, label %59, label %85

59:                                               ; preds = %53
  store i8 1, ptr %56, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %61 = load i8, ptr %60, align 8, !tbaa !215, !range !216, !noundef !206
  %62 = trunc nuw i8 %61 to i1
  br i1 %62, label %63, label %85

63:                                               ; preds = %59
  %64 = load i64, ptr @pending_count, align 8, !tbaa !20
  %65 = load i64, ptr @pending_size, align 8, !tbaa !20
  %66 = icmp eq i64 %64, %65
  %67 = load ptr, ptr @pending, align 8, !tbaa !178
  br i1 %66, label %68, label %76

68:                                               ; preds = %63
  %69 = icmp eq i64 %64, 0
  %70 = shl i64 %64, 1
  %71 = select i1 %69, i64 4096, i64 %70
  store i64 %71, ptr @pending_size, align 8, !tbaa !20
  %72 = shl i64 %71, 3
  %73 = tail call ptr @realloc(ptr noundef %67, i64 noundef %72) #61
  store ptr %73, ptr @pending, align 8, !tbaa !178
  %74 = icmp eq ptr %73, null
  br i1 %74, label %75, label %76

75:                                               ; preds = %68
  tail call fastcc void @out_of_memory() #54
  unreachable

76:                                               ; preds = %68, %63
  %77 = phi ptr [ %73, %68 ], [ %67, %63 ]
  %78 = load ptr, ptr %40, align 8, !tbaa !37
  %79 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %80 = load i64, ptr %79, align 8, !tbaa !207
  %81 = mul i64 %80, %49
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 %81
  %83 = add i64 %64, 1
  store i64 %83, ptr @pending_count, align 8, !tbaa !20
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
  %4 = load i64, ptr @table_size, align 8, !tbaa !20
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %13

6:                                                ; preds = %1, %6
  %7 = phi i64 [ %10, %6 ], [ %4, %1 ]
  %8 = icmp eq i64 %7, 0
  %9 = shl i64 %7, 1
  %10 = select i1 %8, i64 1024, i64 %9
  %11 = icmp ult i64 %10, %3
  br i1 %11, label %6, label %12, !llvm.loop !219

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !20
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !40
  tail call void @free(ptr noundef %15) #42
  %16 = shl i64 %14, 1
  %17 = tail call noalias ptr @calloc(i64 noundef %16, i64 noundef 8) #62
  store ptr %17, ptr @table, align 8, !tbaa !40
  %18 = icmp eq ptr %17, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = load ptr, ptr @blocks, align 8, !tbaa !38
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %19
  %23 = load i64, ptr @highest, align 8
  %24 = load i64, ptr @lowest, align 8
  %25 = add i64 %14, -1
  br label %29

26:                                               ; preds = %13
  tail call fastcc void @out_of_memory() #54
  unreachable

27:                                               ; preds = %67, %19
  %28 = phi i64 [ 0, %19 ], [ %69, %67 ]
  store i64 %28, ptr @table_used, align 8, !tbaa !20
  ret void

29:                                               ; preds = %22, %67
  %30 = phi ptr [ %20, %22 ], [ %70, %67 ]
  %31 = phi i64 [ 0, %22 ], [ %69, %67 ]
  %32 = phi i64 [ %24, %22 ], [ %62, %67 ]
  %33 = phi i64 [ %23, %22 ], [ %68, %67 ]
  %34 = ptrtoint ptr %30 to i64
  %35 = lshr i64 %34, 16
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %37 = load i64, ptr %36, align 8, !tbaa !213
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
  %51 = load ptr, ptr %50, align 8, !tbaa !38
  %52 = icmp eq ptr %51, null
  %53 = add i64 %48, 1
  br i1 %52, label %54, label %46, !llvm.loop !42

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %56 = inttoptr i64 %43 to ptr
  store ptr %56, ptr %55, align 8, !tbaa !38
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %30, ptr %57, align 8, !tbaa !38
  %58 = add nuw i64 %42, 1
  %59 = icmp eq i64 %58, %37
  br i1 %59, label %39, label %41, !llvm.loop !43

60:                                               ; preds = %39
  store i64 %34, ptr @lowest, align 8, !tbaa !20
  br label %61

61:                                               ; preds = %60, %39
  %62 = phi i64 [ %34, %60 ], [ %32, %39 ]
  %63 = shl i64 %37, 16
  %64 = add i64 %63, %34
  %65 = icmp ugt i64 %64, %33
  br i1 %65, label %66, label %67

66:                                               ; preds = %61
  store i64 %64, ptr @highest, align 8, !tbaa !20
  br label %67

67:                                               ; preds = %61, %66
  %68 = phi i64 [ %33, %61 ], [ %64, %66 ]
  %69 = add i64 %37, %31
  %70 = load ptr, ptr %30, align 8, !tbaa !38
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !220
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #44

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @aligned_alloc(i64 allocalign noundef, i64 noundef) local_unnamed_addr #45

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #46

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr dead_on_return noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #46

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #42
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.62, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #54
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #28 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @write(i32 noundef %1, ptr noundef nonnull @.str.9, i64 noundef 1) #42
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #57
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @pause() #42
  br label %5
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #35

declare i32 @pause() local_unnamed_addr #36

; Function Attrs: nofree nounwind
declare i32 @fork() local_unnamed_addr #8

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #36

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #47

; Function Attrs: nounwind
declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #8

declare i32 @waitpid(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #36

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #40 {
  %3 = alloca [64 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #42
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
  br i1 %60, label %19, label %35, !llvm.loop !221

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #42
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
  br i1 %110, label %61, label %70, !llvm.loop !222
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #40 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #42
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !194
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
  %19 = load i64, ptr %9, align 8, !tbaa !196
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !196
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !196
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !197

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #42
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
  store i64 0, ptr %42, align 8, !tbaa !196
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
  store i64 0, ptr %58, align 8, !tbaa !196
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #42
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #48

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #50

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #51

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #50

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #50

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #50

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #49

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #49

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #49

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
attributes #17 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nosync nounwind willreturn memory(none) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { cold noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { cold nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { nofree "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { nofree nounwind memory(read) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { nounwind }
attributes #43 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #44 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #47 = { noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #48 = { nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #49 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #50 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #51 = { nofree nounwind }
attributes #52 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #53 = { nounwind returns_twice }
attributes #54 = { cold noreturn }
attributes #55 = { noreturn nounwind }
attributes #56 = { cold }
attributes #57 = { cold noreturn nounwind }
attributes #58 = { nounwind willreturn memory(read) }
attributes #59 = { nounwind willreturn memory(none) }
attributes #60 = { nounwind allocsize(0) }
attributes #61 = { nounwind allocsize(1) }
attributes #62 = { nounwind allocsize(0,1) }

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
!28 = !{!29, !29, i64 0}
!29 = !{!"short", !8, i64 0}
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = !{!33, !33, i64 0}
!33 = !{!"_Bool", !8, i64 0}
!34 = !{!35, !16, i64 48}
!35 = !{!"Block", !36, i64 0, !21, i64 8, !21, i64 16, !21, i64 24, !21, i64 32, !33, i64 40, !16, i64 48, !16, i64 56}
!36 = !{!"p1 _ZTS5Block", !12, i64 0}
!37 = !{!35, !16, i64 56}
!38 = !{!36, !36, i64 0}
!39 = !{!35, !36, i64 0}
!40 = !{!41, !41, i64 0}
!41 = !{!"p2 _ZTS5Block", !23, i64 0}
!42 = distinct !{!42, !31}
!43 = distinct !{!43, !31}
!44 = !{!45, !45, i64 0}
!45 = !{!"p1 _ZTS4Cell", !12, i64 0}
!46 = !{!47, !45, i64 0}
!47 = !{!"Cell", !45, i64 0}
!48 = distinct !{!48, !31, !49, !50}
!49 = !{!"llvm.loop.isvectorized", i32 1}
!50 = !{!"llvm.loop.unroll.runtime.disable"}
!51 = distinct !{!51, !31, !49}
!52 = distinct !{!52, !31}
!53 = distinct !{!53, !31, !49, !50}
!54 = distinct !{!54, !31, !50, !49}
!55 = !{i64 0, i64 8, !24, i64 8, i64 8, !24, i64 16, i64 8, !24, i64 24, i64 4, !6, i64 28, i64 4, !6}
!56 = distinct !{!56, !31}
!57 = distinct !{!57, !31}
!58 = distinct !{!58, !31, !49, !50}
!59 = distinct !{!59, !31, !50, !49}
!60 = distinct !{!60, !31}
!61 = distinct !{!61, !31}
!62 = distinct !{!62, !31}
!63 = distinct !{!63, !31}
!64 = distinct !{!64, !31}
!65 = distinct !{!65, !31, !49, !50}
!66 = !{!"branch_weights", i32 8, i32 24}
!67 = distinct !{!67, !31, !49, !50}
!68 = distinct !{!68, !31, !50, !49}
!69 = distinct !{!69, !31}
!70 = distinct !{!70, !31}
!71 = distinct !{!71, !31}
!72 = distinct !{!72, !31}
!73 = distinct !{!73, !31}
!74 = distinct !{!74, !31}
!75 = !{!76, !21, i64 24}
!76 = !{!"List", !21, i64 0, !21, i64 8, !77, i64 16, !21, i64 24}
!77 = !{!"p1 long", !12, i64 0}
!78 = !{!77, !77, i64 0}
!79 = !{!76, !21, i64 0}
!80 = !{!76, !77, i64 16}
!81 = !{!76, !21, i64 8}
!82 = distinct !{!82, !31}
!83 = distinct !{!83, !31}
!84 = distinct !{!84, !31}
!85 = distinct !{!85, !31}
!86 = distinct !{!86, !31}
!87 = distinct !{!87, !31}
!88 = distinct !{!88, !31, !89}
!89 = !{!"llvm.loop.peeled.count", i32 1}
!90 = distinct !{!90, !31, !89}
!91 = distinct !{!91, !31}
!92 = distinct !{!92, !31, !49, !50}
!93 = distinct !{!93, !31, !50, !49}
!94 = distinct !{!94, !31, !49, !50}
!95 = distinct !{!95, !31, !49}
!96 = distinct !{!96, !31}
!97 = distinct !{!97, !31}
!98 = distinct !{!98, !31}
!99 = distinct !{!99, !31}
!100 = distinct !{!100, !31}
!101 = distinct !{!101, !31}
!102 = distinct !{!102, !31}
!103 = distinct !{!103, !31}
!104 = distinct !{!104, !31}
!105 = distinct !{!105, !31}
!106 = distinct !{!106, !31}
!107 = !{!108, !21, i64 48}
!108 = !{!"Map", !21, i64 0, !21, i64 8, !21, i64 16, !109, i64 24, !110, i64 32, !21, i64 40, !21, i64 48, !21, i64 56}
!109 = !{!"p1 _ZTS5Entry", !12, i64 0}
!110 = !{!"p1 int", !12, i64 0}
!111 = !{!108, !21, i64 56}
!112 = distinct !{!112, !31}
!113 = !{!108, !21, i64 0}
!114 = !{!108, !110, i64 32}
!115 = !{!108, !21, i64 40}
!116 = !{!108, !109, i64 24}
!117 = !{!118, !21, i64 16}
!118 = !{!"Entry", !21, i64 0, !21, i64 8, !21, i64 16}
!119 = !{!118, !21, i64 0}
!120 = !{!108, !21, i64 8}
!121 = !{!108, !21, i64 16}
!122 = distinct !{!122, !31}
!123 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 8, !20}
!124 = distinct !{!124, !31}
!125 = distinct !{!125, !31}
!126 = distinct !{!126, !31}
!127 = distinct !{!127, !31}
!128 = !{!118, !21, i64 8}
!129 = distinct !{!129, !31}
!130 = distinct !{!130, !31}
!131 = distinct !{!131, !31}
!132 = distinct !{!132, !31}
!133 = distinct !{!133, !31}
!134 = distinct !{!134, !31}
!135 = distinct !{!135, !31}
!136 = distinct !{!136, !31}
!137 = distinct !{!137, !31}
!138 = distinct !{!138, !31}
!139 = distinct !{!139, !31, !49, !50}
!140 = !{!"branch_weights", i32 4, i32 28}
!141 = distinct !{!141, !31, !49, !50}
!142 = distinct !{!142, !31, !50, !49}
!143 = distinct !{!143, !31}
!144 = distinct !{!144, !31}
!145 = distinct !{!145, !31, !89}
!146 = distinct !{!146, !31}
!147 = distinct !{!147, !31}
!148 = distinct !{!148, !31, !49, !50}
!149 = distinct !{!149, !31, !50, !49}
!150 = !{!151, !21, i64 0}
!151 = !{!"Pair", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20}
!152 = !{!151, !21, i64 8}
!153 = !{!151, !7, i64 16}
!154 = !{!151, !7, i64 20}
!155 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 4, !6, i64 20, i64 4, !6}
!156 = distinct !{!156, !31}
!157 = distinct !{!157, !31}
!158 = distinct !{!158, !31}
!159 = distinct !{!159, !31}
!160 = distinct !{!160, !31}
!161 = distinct !{!161, !31}
!162 = distinct !{!162, !31}
!163 = distinct !{!163, !31, !49, !50}
!164 = distinct !{!164, !31, !50, !49}
!165 = distinct !{!165, !31}
!166 = !{!167, !7, i64 16}
!167 = !{!"stat", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !21, i64 32, !21, i64 40, !21, i64 48, !7, i64 56, !7, i64 60, !21, i64 64, !168, i64 72, !168, i64 88, !168, i64 104, !8, i64 120}
!168 = !{!"timespec", !21, i64 0, !21, i64 8}
!169 = distinct !{!169, !31}
!170 = distinct !{!170, !31}
!171 = distinct !{!171, !31}
!172 = distinct !{!172, !31}
!173 = distinct !{!173, !31}
!174 = distinct !{!174, !31}
!175 = distinct !{!175, !31}
!176 = distinct !{!176, !31}
!177 = distinct !{!177, !31}
!178 = !{!179, !179, i64 0}
!179 = !{!"p2 omnipotent char", !23, i64 0}
!180 = distinct !{!180, !31}
!181 = !{!182, !12, i64 0}
!182 = !{!"Launch", !12, i64 0, !7, i64 8, !179, i64 16, !7, i64 24}
!183 = !{!182, !7, i64 8}
!184 = !{!182, !179, i64 16}
!185 = !{!182, !7, i64 24}
!186 = distinct !{!186, !31}
!187 = distinct !{!187, !31, !49, !50}
!188 = distinct !{!188, !31, !50, !49}
!189 = !{!168, !21, i64 0}
!190 = !{!168, !21, i64 8}
!191 = distinct !{!191, !31}
!192 = distinct !{!192, !31}
!193 = distinct !{!193, !31}
!194 = !{!195, !21, i64 104}
!195 = !{!"Sha", !8, i64 0, !8, i64 32, !21, i64 96, !21, i64 104}
!196 = !{!195, !21, i64 96}
!197 = distinct !{!197, !31}
!198 = distinct !{!198, !31}
!199 = distinct !{!199, !31}
!200 = distinct !{!200, !31, !49, !50}
!201 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !20, i64 104, i64 8, !20}
!202 = distinct !{!202, !31}
!203 = distinct !{!203, !31}
!204 = distinct !{!204, !31}
!205 = distinct !{!205, !31}
!206 = !{}
!207 = !{!35, !21, i64 16}
!208 = distinct !{!208, !31}
!209 = !{!35, !21, i64 24}
!210 = distinct !{!210, !31, !49, !50}
!211 = distinct !{!211, !31, !49, !50}
!212 = distinct !{!212, !31, !50, !49}
!213 = !{!35, !21, i64 32}
!214 = distinct !{!214, !31}
!215 = !{!35, !33, i64 40}
!216 = !{i8 0, i8 2}
!217 = distinct !{!217, !31}
!218 = !{!35, !21, i64 8}
!219 = distinct !{!219, !31}
!220 = distinct !{!220, !31}
!221 = distinct !{!221, !31}
!222 = distinct !{!222, !31}

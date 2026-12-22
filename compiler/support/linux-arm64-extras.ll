; translated from runtime.c 323932544
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux5.10.0-gnu2.28.0"

%struct.pollfd = type { i32, i16, i16 }
%struct.Connection = type { i32, %struct.Buffer, %struct.Buffer, i64, i64, i8 }
%struct.Buffer = type { ptr, i64, i64 }
%struct.Try = type { ptr, [1 x %struct.__jmp_buf_tag] }
%struct.__jmp_buf_tag = type { [22 x i64], i32, %struct.__sigset_t }
%struct.__sigset_t = type { [16 x i64] }
%union.pthread_attr_t = type { i64, [56 x i8] }
%struct.__va_list = type { ptr, ptr, ptr, i32, i32 }
%struct.Entry = type { i64, i64, i64 }
%struct.stat = type { i64, i64, i32, i32, i32, i32, i64, i64, i64, i32, i32, i64, %struct.timespec, %struct.timespec, %struct.timespec, [2 x i32] }
%struct.timespec = type { i64, i64 }
%struct.Launch = type { ptr, i32, ptr, i32 }
%struct.tm = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i64, ptr }
%struct.Shape = type { ptr, i64, ptr }
%struct.Field = type { ptr, ptr, i8 }
%struct.Reader = type { ptr, ptr, ptr, i32, i32 }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { i32 }

@trying = internal unnamed_addr global ptr null, align 8
@problem = internal global ptr null, align 8
@file_names = internal unnamed_addr global ptr null, align 8
@.str = private unnamed_addr constant [47 x i8] c"the status in fail is a number from 400 to 599\00", align 1
@next_status = internal unnamed_addr global i32 500, align 4
@.str.1 = private unnamed_addr constant [32 x i8] c"this is nothing, so it has no \22\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"\22\00", align 1
@problem_line = internal unnamed_addr global i32 0, align 4
@problem_status = internal unnamed_addr global i32 0, align 4
@test_name = internal unnamed_addr global ptr null, align 8
@stdout = external local_unnamed_addr global ptr, align 8
@.str.3 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@stderr = external local_unnamed_addr global ptr, align 8
@.str.4 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.5 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.6 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.7 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 8
@.str.8 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.10 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@.str.11 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.12 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.13 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.14 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@rt_characters.single = internal global [128 x [2 x i8]] zeroinitializer, align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.16 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.17 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.18 = private unnamed_addr constant [17 x i8] c"there is no key \00", align 1
@.str.19 = private unnamed_addr constant [70 x i8] c" in this map; .get(key, other) gives another value when it is missing\00", align 1
@model_shapes = internal unnamed_addr global ptr null, align 8
@.str.20 = private unnamed_addr constant [28 x i8] c"the program ended with exit\00", align 1
@.str.21 = private unnamed_addr constant [43 x i8] c"the input ended before an answer was given\00", align 1
@.str.22 = private unnamed_addr constant [28 x i8] c"Please enter a whole number\00", align 1
@.str.23 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.24 = private unnamed_addr constant [13 x i8] c"cannot read \00", align 1
@.str.25 = private unnamed_addr constant [4 x i8] c"\EF\BB\BF\00", align 1
@.str.26 = private unnamed_addr constant [20 x i8] c" is not a text file\00", align 1
@.str.27 = private unnamed_addr constant [51 x i8] c" has a row with more values than there are columns\00", align 1
@.str.28 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.29 = private unnamed_addr constant [14 x i8] c"cannot write \00", align 1
@.str.30 = private unnamed_addr constant [39 x i8] c"a byte is a number from 0 to 255, not \00", align 1
@.str.31 = private unnamed_addr constant [14 x i8] c" at position \00", align 1
@argument_count = internal unnamed_addr global i32 0, align 4
@argument_values = internal unnamed_addr global ptr null, align 8
@stack_base = internal unnamed_addr global ptr null, align 8
@test_pipe = internal global [2 x i32] zeroinitializer, align 4
@.str.32 = private unnamed_addr constant [24 x i8] c"%ld passed, %ld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.33 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.34 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.35 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@set_default = internal unnamed_addr global ptr null, align 8
@shapes = internal unnamed_addr global ptr null, align 8
@shape_count = internal unnamed_addr global i64 0, align 8
@.str.36 = private unnamed_addr constant [9 x i8] c":memory:\00", align 1
@tables = internal unnamed_addr global ptr null, align 8
@sql_open_v2 = internal unnamed_addr global ptr null, align 8
@.str.37 = private unnamed_addr constant [26 x i8] c"cannot open the database \00", align 1
@sql_errmsg = internal unnamed_addr global ptr null, align 8
@sql_busy_timeout = internal unnamed_addr global ptr null, align 8
@.str.38 = private unnamed_addr constant [28 x i8] c"CREATE TABLE IF NOT EXISTS \00", align 1
@.str.39 = private unnamed_addr constant [3 x i8] c"id\00", align 1
@.str.40 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.41 = private unnamed_addr constant [3 x i8] c" (\00", align 1
@.str.42 = private unnamed_addr constant [35 x i8] c" INTEGER PRIMARY KEY AUTOINCREMENT\00", align 1
@.str.43 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.44 = private unnamed_addr constant [19 x i8] c"PRAGMA table_info(\00", align 1
@.str.45 = private unnamed_addr constant [24 x i8] c"cannot read the table: \00", align 1
@sql_column_text = internal unnamed_addr global ptr null, align 8
@.str.46 = private unnamed_addr constant [13 x i8] c"ALTER TABLE \00", align 1
@.str.47 = private unnamed_addr constant [13 x i8] c" ADD COLUMN \00", align 1
@.str.48 = private unnamed_addr constant [8 x i8] c"SELECT \00", align 1
@.str.49 = private unnamed_addr constant [7 x i8] c" FROM \00", align 1
@.str.50 = private unnamed_addr constant [9 x i8] c" WHERE (\00", align 1
@.str.51 = private unnamed_addr constant [13 x i8] c" ORDER BY id\00", align 1
@.str.52 = private unnamed_addr constant [32 x i8] c"this condition is not correct: \00", align 1
@sql_bind_parameter_count = internal unnamed_addr global ptr null, align 8
@sql_finalize = internal unnamed_addr global ptr null, align 8
@.str.53 = private unnamed_addr constant [56 x i8] c"this condition has %d question marks, but got %d values\00", align 1
@.str.54 = private unnamed_addr constant [13 x i8] c"INSERT INTO \00", align 1
@.str.55 = private unnamed_addr constant [4 x i8] c", ?\00", align 1
@.str.56 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.str.57 = private unnamed_addr constant [11 x i8] c") VALUES (\00", align 1
@.str.58 = private unnamed_addr constant [16 x i8] c" DEFAULT VALUES\00", align 1
@.str.59 = private unnamed_addr constant [26 x i8] c"cannot add to the table: \00", align 1
@sql_last_insert_rowid = internal unnamed_addr global ptr null, align 8
@.str.60 = private unnamed_addr constant [8 x i8] c"UPDATE \00", align 1
@.str.61 = private unnamed_addr constant [6 x i8] c" SET \00", align 1
@.str.62 = private unnamed_addr constant [5 x i8] c" = ?\00", align 1
@.str.63 = private unnamed_addr constant [14 x i8] c" WHERE id = ?\00", align 1
@.str.64 = private unnamed_addr constant [27 x i8] c"cannot save to the table: \00", align 1
@sql_bind_int64 = internal unnamed_addr global ptr null, align 8
@sql_changes = internal unnamed_addr global ptr null, align 8
@.str.65 = private unnamed_addr constant [13 x i8] c"DELETE FROM \00", align 1
@.str.66 = private unnamed_addr constant [26 x i8] c"cannot change the table: \00", align 1
@.str.67 = private unnamed_addr constant [22 x i8] c"SELECT COUNT(*) FROM \00", align 1
@sql_column_int64 = internal unnamed_addr global ptr null, align 8
@.str.68 = private unnamed_addr constant [15 x i8] c"SAVEPOINT kurz\00", align 1
@.str.69 = private unnamed_addr constant [13 x i8] c"RELEASE kurz\00", align 1
@.str.70 = private unnamed_addr constant [31 x i8] c"ROLLBACK TO kurz; RELEASE kurz\00", align 1
@.str.71 = private unnamed_addr constant [9 x i8] c"https://\00", align 1
@.str.72 = private unnamed_addr constant [8 x i8] c"http://\00", align 1
@.str.73 = private unnamed_addr constant [7 x i8] c" \22\\\09\0D\0A\00", align 1
@.str.74 = private unnamed_addr constant [63 x i8] c"\22 is not a web address; it must start with https:// or http://\00", align 1
@.str.75 = private unnamed_addr constant [42 x i8] c"this is not a method, such as GET or POST\00", align 1
@.str.76 = private unnamed_addr constant [4 x i8] c"GET\00", align 1
@.str.77 = private unnamed_addr constant [13 x i8] c"content-type\00", align 1
@.str.78 = private unnamed_addr constant [32 x i8] c"Content-Type: application/json\0A\00", align 1
@.str.79 = private unnamed_addr constant [41 x i8] c"Content-Type: text/plain; charset=utf-8\0A\00", align 1
@.str.80 = private unnamed_addr constant [6 x i8] c"/sent\00", align 1
@.str.81 = private unnamed_addr constant [9 x i8] c"/headers\00", align 1
@.str.82 = private unnamed_addr constant [8 x i8] c"/answer\00", align 1
@.str.83 = private unnamed_addr constant [16 x i8] c"/answer_headers\00", align 1
@.str.84 = private unnamed_addr constant [5 x i8] c"/log\00", align 1
@.str.85 = private unnamed_addr constant [5 x i8] c"curl\00", align 1
@.str.86 = private unnamed_addr constant [3 x i8] c"-q\00", align 1
@.str.87 = private unnamed_addr constant [4 x i8] c"-sS\00", align 1
@.str.88 = private unnamed_addr constant [10 x i8] c"--globoff\00", align 1
@.str.89 = private unnamed_addr constant [11 x i8] c"--max-time\00", align 1
@.str.90 = private unnamed_addr constant [3 x i8] c"60\00", align 1
@.str.91 = private unnamed_addr constant [8 x i8] c"--proto\00", align 1
@.str.92 = private unnamed_addr constant [12 x i8] c"=http,https\00", align 1
@.str.93 = private unnamed_addr constant [14 x i8] c"--proto-redir\00", align 1
@.str.94 = private unnamed_addr constant [3 x i8] c"-H\00", align 1
@.str.95 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.str.96 = private unnamed_addr constant [3 x i8] c"-D\00", align 1
@.str.97 = private unnamed_addr constant [3 x i8] c"-o\00", align 1
@.str.98 = private unnamed_addr constant [6 x i8] c"--url\00", align 1
@.str.99 = private unnamed_addr constant [5 x i8] c"HEAD\00", align 1
@.str.100 = private unnamed_addr constant [3 x i8] c"-I\00", align 1
@.str.101 = private unnamed_addr constant [3 x i8] c"-X\00", align 1
@.str.102 = private unnamed_addr constant [3 x i8] c"-L\00", align 1
@.str.103 = private unnamed_addr constant [14 x i8] c"--data-binary\00", align 1
@.str.104 = private unnamed_addr constant [62 x i8] c"the web needs the program curl, which is not on this computer\00", align 1
@.str.105 = private unnamed_addr constant [3 x i8] c") \00", align 1
@.str.106 = private unnamed_addr constant [14 x i8] c"cannot reach \00", align 1
@.str.107 = private unnamed_addr constant [21 x i8] c"something went wrong\00", align 1
@.str.108 = private unnamed_addr constant [26 x i8] c" did not answer with text\00", align 1
@.str.109 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1
@.str.110 = private unnamed_addr constant [6 x i8] c"HTTP/\00", align 1
@.str.111 = private unnamed_addr constant [2 x i8] c":\00", align 1
@.str.112 = private unnamed_addr constant [35 x i8] c"a port is a number from 1 to 65535\00", align 1
@.str.113 = private unnamed_addr constant [10 x i8] c"localhost\00", align 1
@.str.114 = private unnamed_addr constant [10 x i8] c"127.0.0.1\00", align 1
@.str.115 = private unnamed_addr constant [94 x i8] c"the address must be like \22127.0.0.1\22, or \220.0.0.0\22 for every computer that can reach this one\00", align 1
@listener = internal unnamed_addr global i32 -1, align 4
@.str.116 = private unnamed_addr constant [49 x i8] c"cannot use port %d; is another program using it?\00", align 1
@.str.117 = private unnamed_addr constant [48 x i8] c"Serving on http://%s:%d (press Ctrl+C to stop)\0A\00", align 1
@.str.118 = private unnamed_addr constant [8 x i8] c"0.0.0.0\00", align 1
@rt_next_request.waiting = internal global [1001 x %struct.pollfd] zeroinitializer, align 4
@asking = internal unnamed_addr global ptr null, align 8
@connection_count = internal unnamed_addr global i32 0, align 4
@next_turn = internal unnamed_addr global i32 0, align 4
@connections = internal global [1000 x %struct.Connection] zeroinitializer, align 8
@asking_head = internal unnamed_addr global i8 0, align 4
@route = internal unnamed_addr global ptr @.str.8, align 8
@.str.119 = private unnamed_addr constant [13 x i8] c"Content-Type\00", align 1
@.str.120 = private unnamed_addr constant [17 x i8] c"application/json\00", align 1
@.str.121 = private unnamed_addr constant [53 x i8] c"the status of a response is a number from 200 to 599\00", align 1
@.str.122 = private unnamed_addr constant [10 x i8] c"error in \00", align 1
@.str.123 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.124 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.125 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [19 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 192, i16 256, i16 384, i16 512, i16 768, i16 1024, i16 1536, i16 2048, i16 3072, i16 4096, i16 6144, i16 8192], align 2
@class_of = internal unnamed_addr global [1025 x i8] zeroinitializer, align 1
@.str.126 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 16777216, align 8
@free_cells = internal unnamed_addr global [19 x [2 x ptr]] zeroinitializer, align 8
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
@.str.127 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.128 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.129 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.130 = private unnamed_addr constant [36 x i8] c"there is no item %ld; there are %ld\00", align 1
@.str.131 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.132 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.133 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.134 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.135 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.136 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.137 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.138 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.139 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 8
@.str.140 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.141 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@stdin = external local_unnamed_addr global ptr, align 8
@.str.142 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.143 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.144 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.145 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.146 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@.str.147 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@.str.148 = private unnamed_addr constant [53 x i8] c"this is too deep for JSON; does a model hold itself?\00", align 1
@.str.149 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.150 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.151 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.152 = private unnamed_addr constant [5 x i8] c"text\00", align 1
@.str.153 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.154 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.155 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.156 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.157 = private unnamed_addr constant [3 x i8] c"\\n\00", align 1
@.str.158 = private unnamed_addr constant [3 x i8] c"\\t\00", align 1
@.str.159 = private unnamed_addr constant [3 x i8] c"\\r\00", align 1
@.str.160 = private unnamed_addr constant [7 x i8] c"\\u%04x\00", align 1
@.str.161 = private unnamed_addr constant [5 x i8] c"]}:?\00", align 1
@.str.162 = private unnamed_addr constant [13 x i8] c"needs a list\00", align 1
@.str.163 = private unnamed_addr constant [12 x i8] c"needs a map\00", align 1
@.str.164 = private unnamed_addr constant [52 x i8] c"is not a whole number, but the keys of this map are\00", align 1
@.str.165 = private unnamed_addr constant [11 x i8] c"needs text\00", align 1
@.str.166 = private unnamed_addr constant [20 x i8] c"needs true or false\00", align 1
@.str.167 = private unnamed_addr constant [21 x i8] c"needs a whole number\00", align 1
@.str.168 = private unnamed_addr constant [15 x i8] c"needs a number\00", align 1
@.str.169 = private unnamed_addr constant [13 x i8] c"is too large\00", align 1
@.str.170 = private unnamed_addr constant [3 x i8] c"\22 \00", align 1
@.str.171 = private unnamed_addr constant [8 x i8] c" (line \00", align 1
@.str.172 = private unnamed_addr constant [14 x i8] c" of the JSON)\00", align 1
@.str.173 = private unnamed_addr constant [21 x i8] c"the JSON is too deep\00", align 1
@.str.174 = private unnamed_addr constant [17 x i8] c"\22\22\\\\//b\08f\0Cn\0Ar\0Dt\09\00", align 1
@.str.175 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.176 = private unnamed_addr constant [9 x i8] c"needs a \00", align 1
@.str.177 = private unnamed_addr constant [11 x i8] c"is missing\00", align 1
@.str.178 = private unnamed_addr constant [24 x i8] c"the JSON ends too early\00", align 1
@.str.179 = private unnamed_addr constant [29 x i8] c"the JSON is not correct at: \00", align 1
@.str.180 = private unnamed_addr constant [16 x i8] c"libsqlite3.so.0\00", align 1
@.str.181 = private unnamed_addr constant [109 x i8] c"tables need SQLite, which is not on this computer; on Linux, install the package libsqlite3-0 or sqlite-libs\00", align 1
@.str.182 = private unnamed_addr constant [16 x i8] c"sqlite3_open_v2\00", align 1
@.str.183 = private unnamed_addr constant [13 x i8] c"sqlite3_exec\00", align 1
@sql_exec = internal unnamed_addr global ptr null, align 8
@.str.184 = private unnamed_addr constant [19 x i8] c"sqlite3_prepare_v2\00", align 1
@sql_prepare_v2 = internal unnamed_addr global ptr null, align 8
@.str.185 = private unnamed_addr constant [19 x i8] c"sqlite3_bind_int64\00", align 1
@.str.186 = private unnamed_addr constant [20 x i8] c"sqlite3_bind_double\00", align 1
@sql_bind_double = internal unnamed_addr global ptr null, align 8
@.str.187 = private unnamed_addr constant [18 x i8] c"sqlite3_bind_text\00", align 1
@sql_bind_text = internal unnamed_addr global ptr null, align 8
@.str.188 = private unnamed_addr constant [29 x i8] c"sqlite3_bind_parameter_count\00", align 1
@.str.189 = private unnamed_addr constant [13 x i8] c"sqlite3_step\00", align 1
@sql_step = internal unnamed_addr global ptr null, align 8
@.str.190 = private unnamed_addr constant [17 x i8] c"sqlite3_finalize\00", align 1
@.str.191 = private unnamed_addr constant [16 x i8] c"sqlite3_changes\00", align 1
@.str.192 = private unnamed_addr constant [21 x i8] c"sqlite3_busy_timeout\00", align 1
@.str.193 = private unnamed_addr constant [20 x i8] c"sqlite3_column_type\00", align 1
@sql_column_type = internal unnamed_addr global ptr null, align 8
@.str.194 = private unnamed_addr constant [21 x i8] c"sqlite3_column_int64\00", align 1
@.str.195 = private unnamed_addr constant [22 x i8] c"sqlite3_column_double\00", align 1
@sql_column_double = internal unnamed_addr global ptr null, align 8
@.str.196 = private unnamed_addr constant [20 x i8] c"sqlite3_column_text\00", align 1
@.str.197 = private unnamed_addr constant [26 x i8] c"sqlite3_last_insert_rowid\00", align 1
@.str.198 = private unnamed_addr constant [15 x i8] c"sqlite3_errmsg\00", align 1
@.str.199 = private unnamed_addr constant [6 x i8] c" TEXT\00", align 1
@.str.200 = private unnamed_addr constant [6 x i8] c" REAL\00", align 1
@.str.201 = private unnamed_addr constant [9 x i8] c" INTEGER\00", align 1
@.str.202 = private unnamed_addr constant [30 x i8] c"the database cannot do this: \00", align 1
@.str.203 = private unnamed_addr constant [13 x i8] c"there is no \00", align 1
@.str.204 = private unnamed_addr constant [14 x i8] c" with the id \00", align 1
@.str.205 = private unnamed_addr constant [78 x i8] c"!#$%&'*+-.^_`|~0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00", align 1
@.str.206 = private unnamed_addr constant [29 x i8] c"this header is not allowed: \00", align 1
@__const.temporary_folder.name = private unnamed_addr constant [16 x i8] c"/tmp/kurzXXXXXX\00", align 1
@.str.207 = private unnamed_addr constant [31 x i8] c"cannot make a temporary folder\00", align 1
@.str.208 = private unnamed_addr constant [5 x i8] c"\0D\0A\0D\0A\00", align 1
@.str.209 = private unnamed_addr constant [4 x i8] c" \0D\0A\00", align 1
@.str.210 = private unnamed_addr constant [11 x i8] c"HTTP/1.0\0D\0A\00", align 1
@.str.211 = private unnamed_addr constant [11 x i8] c"HTTP/1.1\0D\0A\00", align 1
@.str.212 = private unnamed_addr constant [18 x i8] c"transfer-encoding\00", align 1
@.str.213 = private unnamed_addr constant [15 x i8] c"content-length\00", align 1
@.str.214 = private unnamed_addr constant [7 x i8] c"expect\00", align 1
@.str.215 = private unnamed_addr constant [13 x i8] c"100-continue\00", align 1
@.str.216 = private unnamed_addr constant [26 x i8] c"HTTP/1.1 100 Continue\0D\0A\0D\0A\00", align 1
@.str.217 = private unnamed_addr constant [11 x i8] c"connection\00", align 1
@.str.218 = private unnamed_addr constant [6 x i8] c"close\00", align 1
@.str.219 = private unnamed_addr constant [3 x i8] c"/:\00", align 1
@.str.220 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.221 = private unnamed_addr constant [13 x i8] c"HTTP/1.1 %d \00", align 1
@.str.222 = private unnamed_addr constant [42 x i8] c"Content-Type: text/plain; charset=utf-8\0D\0A\00", align 1
@.str.223 = private unnamed_addr constant [34 x i8] c"X-Content-Type-Options: nosniff\0D\0A\00", align 1
@.str.224 = private unnamed_addr constant [23 x i8] c"Content-Length: %llu\0D\0A\00", align 1
@.str.225 = private unnamed_addr constant [22 x i8] c"Connection: close\0D\0A\0D\0A\00", align 1
@.str.226 = private unnamed_addr constant [3 x i8] c"OK\00", align 1
@.str.227 = private unnamed_addr constant [8 x i8] c"Created\00", align 1
@.str.228 = private unnamed_addr constant [11 x i8] c"No Content\00", align 1
@.str.229 = private unnamed_addr constant [18 x i8] c"Moved Permanently\00", align 1
@.str.230 = private unnamed_addr constant [6 x i8] c"Found\00", align 1
@.str.231 = private unnamed_addr constant [10 x i8] c"See Other\00", align 1
@.str.232 = private unnamed_addr constant [13 x i8] c"Not Modified\00", align 1
@.str.233 = private unnamed_addr constant [12 x i8] c"Bad Request\00", align 1
@.str.234 = private unnamed_addr constant [13 x i8] c"Unauthorized\00", align 1
@.str.235 = private unnamed_addr constant [10 x i8] c"Forbidden\00", align 1
@.str.236 = private unnamed_addr constant [10 x i8] c"Not Found\00", align 1
@.str.237 = private unnamed_addr constant [19 x i8] c"Method Not Allowed\00", align 1
@.str.238 = private unnamed_addr constant [9 x i8] c"Conflict\00", align 1
@.str.239 = private unnamed_addr constant [18 x i8] c"Content Too Large\00", align 1
@.str.240 = private unnamed_addr constant [22 x i8] c"Unprocessable Content\00", align 1
@.str.241 = private unnamed_addr constant [18 x i8] c"Too Many Requests\00", align 1
@.str.242 = private unnamed_addr constant [32 x i8] c"Request Header Fields Too Large\00", align 1
@.str.243 = private unnamed_addr constant [22 x i8] c"Internal Server Error\00", align 1
@.str.244 = private unnamed_addr constant [16 x i8] c"Not Implemented\00", align 1
@.str.245 = private unnamed_addr constant [20 x i8] c"Service Unavailable\00", align 1
@.str.246 = private unnamed_addr constant [7 x i8] c"Status\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #59
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #47
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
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
  %8 = trunc nuw nsw i64 %0 to i32
  store i32 %8, ptr @next_status, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #60
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 1
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  %5 = icmp eq ptr %4, null
  br i1 %5, label %11, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !15
  store i32 %1, ptr @problem_line, align 4, !tbaa !6
  %8 = load i32, ptr @next_status, align 4, !tbaa !6
  store i32 %8, ptr @problem_status, align 4, !tbaa !6
  store i32 500, ptr @next_status, align 4, !tbaa !6
  %9 = load ptr, ptr @trying, align 8, !tbaa !10
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  tail call void @_longjmp(ptr noundef nonnull %10, i32 noundef 1) #61
  unreachable

11:                                               ; preds = %2
  %12 = load ptr, ptr @test_name, align 8, !tbaa !15
  %13 = icmp eq ptr %12, null
  br i1 %13, label %15, label %14

14:                                               ; preds = %11
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #60
  unreachable

15:                                               ; preds = %11
  %16 = load ptr, ptr @stdout, align 8, !tbaa !17
  %17 = tail call i32 @fflush(ptr noundef %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %18 = load ptr, ptr @stderr, align 8, !tbaa !17
  %19 = tail call i32 @fputs(ptr noundef nonnull @.str.3, ptr noundef %18) #62
  %20 = load ptr, ptr @stderr, align 8, !tbaa !17
  %21 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %20) #62
  %22 = load ptr, ptr @stderr, align 8, !tbaa !17
  %23 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %22) #62
  %24 = load ptr, ptr @stderr, align 8, !tbaa !17
  %25 = tail call i32 @fputs(ptr noundef %0, ptr noundef %24) #62
  %26 = load ptr, ptr @stderr, align 8, !tbaa !17
  %27 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %26) #62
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
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull align 1 %0, i64 %3, i1 false)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr nonnull align 1 %1, i64 %5, i1 false)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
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
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.143, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @bcmp(ptr noundef nonnull dereferenceable(4) %3, ptr noundef nonnull dereferenceable(4) @.str.144, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.40, ptr @.str.17
  %14 = load ptr, ptr @stdout, align 8, !tbaa !17
  %15 = tail call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = select i1 %12, i64 4, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 %16
  %18 = load ptr, ptr @stdout, align 8, !tbaa !17
  %19 = call i32 @fputs(ptr noundef nonnull %17, ptr noundef %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  br label %20

20:                                               ; preds = %10, %2
  %21 = load ptr, ptr @stdout, align 8, !tbaa !17
  %22 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %21)
  %23 = load ptr, ptr @stdout, align 8, !tbaa !17
  %24 = tail call i32 @fputs(ptr noundef %0, ptr noundef %23)
  %25 = load ptr, ptr @stdout, align 8, !tbaa !17
  %26 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %25)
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
  %10 = phi ptr [ %11, %18 ], [ @.str.8, %5 ]
  %11 = phi ptr [ %22, %18 ], [ %3, %5 ]
  %12 = phi i32 [ %16, %18 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #64
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i64 @strtol(ptr noundef nonnull captures(none) %14, ptr noundef null, i32 noundef 10) #47
  %16 = trunc i64 %15 to i32
  %17 = icmp sgt i32 %1, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %8
  %19 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.123) #64
  %20 = trunc i64 %19 to i32
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #64
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %8

25:                                               ; preds = %8, %18, %5
  %26 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %16, %18 ]
  %27 = phi ptr [ @.str.8, %5 ], [ %10, %8 ], [ %11, %18 ]
  %28 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %20, %18 ]
  %29 = icmp eq i32 %26, 0
  br i1 %29, label %33, label %30

30:                                               ; preds = %25
  %31 = sub nsw i32 %1, %26
  %32 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.124, i32 noundef %28, ptr noundef nonnull %27, i32 noundef %31)
  br label %35

33:                                               ; preds = %2, %25
  %34 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.125, i32 noundef %1)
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
  %1 = alloca %union.pthread_attr_t, align 8
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %4 = tail call i64 @pthread_self() #65
  %5 = call i32 @pthread_getattr_np(i64 noundef %4, ptr noundef nonnull %1) #47
  %6 = call i32 @pthread_attr_getstack(ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #47
  %7 = call i32 @pthread_attr_destroy(ptr noundef nonnull %1) #47
  %8 = load ptr, ptr %2, align 8, !tbaa !22
  %9 = load i64, ptr %3, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9
  store ptr %10, ptr @stack_base, align 8, !tbaa !15
  br label %11

11:                                               ; preds = %11, %0
  %12 = phi i64 [ 0, %0 ], [ %20, %11 ]
  %13 = phi i64 [ 0, %0 ], [ %23, %11 ]
  %14 = shl nuw nsw i64 %13, 3
  %15 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %12
  %16 = load i16, ptr %15, align 2, !tbaa !23
  %17 = zext i16 %16 to i64
  %18 = icmp samesign ugt i64 %14, %17
  %19 = zext i1 %18 to i64
  %20 = add i64 %12, %19
  %21 = trunc i64 %20 to i8
  %22 = getelementptr inbounds nuw i8, ptr @class_of, i64 %13
  store i8 %21, ptr %22, align 1, !tbaa !19
  %23 = add nuw nsw i64 %13, 1
  %24 = icmp eq i64 %23, 1025
  br i1 %24, label %25, label %11, !llvm.loop !25

25:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #47
  %26 = load i64, ptr @root_count, align 8, !tbaa !20
  %27 = icmp eq i64 %26, 4096
  br i1 %27, label %28, label %29

28:                                               ; preds = %25
  call fastcc void @out_of_memory() #60
  unreachable

29:                                               ; preds = %25
  %30 = add i64 %26, 1
  store i64 %30, ptr @root_count, align 8, !tbaa !20
  %31 = getelementptr inbounds nuw ptr, ptr @roots, i64 %26
  store ptr @problem, ptr %31, align 8, !tbaa !27
  ret void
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
  store ptr %0, ptr %7, align 8, !tbaa !27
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
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.126, ptr noundef %3) #62
  tail call void @_Exit(i32 noundef 1) #63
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
  %9 = icmp ugt i64 %3, 8192
  br i1 %9, label %10, label %75

10:                                               ; preds = %8
  %11 = add i64 %0, 65624
  %12 = lshr i64 %11, 16
  %13 = and i64 %11, -65536
  %14 = tail call noalias align 65536 ptr @aligned_alloc(i64 noundef 65536, i64 noundef range(i64 0, -65535) %13) #66
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #60
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 %3, ptr %19, align 8, !tbaa !20
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 1, ptr %20, align 16, !tbaa !20
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 %12, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i8 %18, ptr %22, align 32, !tbaa !29
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 33
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %23, i8 0, i64 7, i1 false)
  store ptr %26, ptr %24, align 8, !tbaa !31
  store i8 0, ptr %26, align 8, !tbaa !19
  %27 = ptrtoint ptr %26 to i64
  %28 = and i64 %27, -65488
  %29 = add nuw nsw i64 %28, 16
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr %25, align 16, !tbaa !34
  %31 = load ptr, ptr @blocks, align 8, !tbaa !35
  store ptr %31, ptr %14, align 65536, !tbaa !36
  store ptr %14, ptr @blocks, align 8, !tbaa !35
  %32 = load i64, ptr @table_used, align 8, !tbaa !20
  %33 = add i64 %32, %12
  %34 = shl i64 %33, 1
  %35 = load i64, ptr @table_size, align 8, !tbaa !20
  %36 = icmp ugt i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %33)
  %38 = load ptr, ptr %25, align 16, !tbaa !34
  br label %207

39:                                               ; preds = %17
  %40 = ptrtoint ptr %14 to i64
  %41 = lshr exact i64 %40, 16
  %42 = icmp eq i64 %12, 0
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = add i64 %35, -1
  %45 = load ptr, ptr @table, align 8, !tbaa !37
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
  %59 = load ptr, ptr %58, align 8, !tbaa !35
  %60 = icmp eq ptr %59, null
  %61 = add i64 %56, 1
  br i1 %60, label %62, label %54, !llvm.loop !39

62:                                               ; preds = %54
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %64 = inttoptr i64 %51 to ptr
  store ptr %64, ptr %63, align 8, !tbaa !35
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  store ptr %14, ptr %65, align 8, !tbaa !35
  %66 = add nuw nsw i64 %50, 1
  %67 = icmp eq i64 %66, %12
  br i1 %67, label %46, label %49, !llvm.loop !40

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
  br label %207

75:                                               ; preds = %8
  %76 = add nsw i64 %0, 8
  %77 = lshr i64 %76, 3
  %78 = getelementptr inbounds nuw i8, ptr @class_of, i64 %77
  %79 = load i8, ptr %78, align 1, !tbaa !19
  %80 = zext i8 %79 to i64
  %81 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %80
  %82 = zext i1 %1 to i64
  %83 = getelementptr inbounds nuw ptr, ptr %81, i64 %82
  %84 = load ptr, ptr %83, align 8, !tbaa !41
  %85 = icmp eq ptr %84, null
  br i1 %85, label %90, label %86

86:                                               ; preds = %75
  %87 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %88 = load i16, ptr %87, align 2, !tbaa !23
  %89 = zext i16 %88 to i64
  br label %203

90:                                               ; preds = %75
  %91 = zext i1 %1 to i8
  %92 = load ptr, ptr @spare_blocks, align 8, !tbaa !35
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = load ptr, ptr %92, align 8, !tbaa !36
  br label %116

96:                                               ; preds = %90
  %97 = tail call noalias align 65536 dereferenceable_or_null(1048576) ptr @aligned_alloc(i64 noundef 65536, i64 noundef 1048576) #66
  %98 = icmp eq ptr %97, null
  br i1 %98, label %115, label %99

99:                                               ; preds = %96
  store ptr null, ptr %97, align 65536, !tbaa !36
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 65536
  store ptr %97, ptr %100, align 65536, !tbaa !36
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 131072
  store ptr %100, ptr %101, align 65536, !tbaa !36
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 196608
  store ptr %101, ptr %102, align 65536, !tbaa !36
  %103 = getelementptr inbounds nuw i8, ptr %97, i64 262144
  store ptr %102, ptr %103, align 65536, !tbaa !36
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 327680
  store ptr %103, ptr %104, align 65536, !tbaa !36
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 393216
  store ptr %104, ptr %105, align 65536, !tbaa !36
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 458752
  store ptr %105, ptr %106, align 65536, !tbaa !36
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 524288
  store ptr %106, ptr %107, align 65536, !tbaa !36
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 589824
  store ptr %107, ptr %108, align 65536, !tbaa !36
  %109 = getelementptr inbounds nuw i8, ptr %97, i64 655360
  store ptr %108, ptr %109, align 65536, !tbaa !36
  %110 = getelementptr inbounds nuw i8, ptr %97, i64 720896
  store ptr %109, ptr %110, align 65536, !tbaa !36
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 786432
  store ptr %110, ptr %111, align 65536, !tbaa !36
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 851968
  store ptr %111, ptr %112, align 65536, !tbaa !36
  %113 = getelementptr inbounds nuw i8, ptr %97, i64 917504
  store ptr %112, ptr %113, align 65536, !tbaa !36
  %114 = getelementptr inbounds nuw i8, ptr %97, i64 983040
  store ptr %113, ptr %114, align 65536, !tbaa !36
  br label %116

115:                                              ; preds = %96
  tail call fastcc void @out_of_memory() #60
  unreachable

116:                                              ; preds = %99, %94
  %117 = phi ptr [ %113, %99 ], [ %95, %94 ]
  %118 = phi ptr [ %114, %99 ], [ %92, %94 ]
  store ptr %117, ptr @spare_blocks, align 8, !tbaa !35
  %119 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %120 = load i16, ptr %119, align 2, !tbaa !23
  %121 = zext i16 %120 to i64
  %122 = zext i16 %120 to i32
  %123 = add nuw nsw i32 %122, 1
  %124 = udiv i32 65464, %123
  %125 = zext nneg i32 %124 to i64
  store ptr null, ptr %118, align 8, !tbaa !35
  %126 = getelementptr inbounds nuw i8, ptr %118, i64 8
  store i64 %121, ptr %126, align 8, !tbaa !20
  %127 = getelementptr inbounds nuw i8, ptr %118, i64 16
  store i64 %125, ptr %127, align 8, !tbaa !20
  %128 = getelementptr inbounds nuw i8, ptr %118, i64 24
  store i64 1, ptr %128, align 8, !tbaa !20
  %129 = getelementptr inbounds nuw i8, ptr %118, i64 32
  store i8 %91, ptr %129, align 8, !tbaa !29
  %130 = getelementptr inbounds nuw i8, ptr %118, i64 33
  %131 = getelementptr inbounds nuw i8, ptr %118, i64 40
  %132 = getelementptr inbounds nuw i8, ptr %118, i64 48
  %133 = getelementptr inbounds nuw i8, ptr %118, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %130, i8 0, i64 7, i1 false)
  store ptr %133, ptr %131, align 8, !tbaa !31
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %133, i8 0, i64 %125, i1 false)
  %134 = ptrtoint ptr %133 to i64
  %135 = add i64 %134, 15
  %136 = add i64 %135, %125
  %137 = and i64 %136, -16
  %138 = inttoptr i64 %137 to ptr
  store ptr %138, ptr %132, align 8, !tbaa !34
  %139 = load ptr, ptr @blocks, align 8, !tbaa !35
  store ptr %139, ptr %118, align 8, !tbaa !36
  store ptr %118, ptr @blocks, align 8, !tbaa !35
  %140 = load i64, ptr @table_used, align 8, !tbaa !20
  %141 = add i64 %140, 1
  %142 = shl i64 %141, 1
  %143 = load i64, ptr @table_size, align 8, !tbaa !20
  %144 = icmp ugt i64 %142, %143
  br i1 %144, label %145, label %148

145:                                              ; preds = %116
  tail call fastcc void @table_rebuild(i64 noundef %141)
  %146 = load ptr, ptr %132, align 8, !tbaa !34
  %147 = load ptr, ptr %83, align 8, !tbaa !41
  br label %176

148:                                              ; preds = %116
  %149 = ptrtoint ptr %118 to i64
  %150 = lshr i64 %149, 16
  %151 = add i64 %143, -1
  %152 = load ptr, ptr @table, align 8, !tbaa !37
  %153 = mul i64 %150, -7046029254386353131
  %154 = lshr i64 %153, 20
  br label %155

155:                                              ; preds = %155, %148
  %156 = phi i64 [ %154, %148 ], [ %162, %155 ]
  %157 = and i64 %156, %151
  %158 = shl i64 %157, 4
  %159 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %160 = load ptr, ptr %159, align 8, !tbaa !35
  %161 = icmp eq ptr %160, null
  %162 = add i64 %157, 1
  br i1 %161, label %163, label %155, !llvm.loop !39

163:                                              ; preds = %155
  %164 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %165 = inttoptr i64 %150 to ptr
  store ptr %165, ptr %164, align 8, !tbaa !35
  %166 = getelementptr inbounds nuw i8, ptr %164, i64 8
  store ptr %118, ptr %166, align 8, !tbaa !35
  %167 = load i64, ptr @lowest, align 8, !tbaa !20
  %168 = icmp ugt i64 %167, %149
  br i1 %168, label %169, label %170

169:                                              ; preds = %163
  store i64 %149, ptr @lowest, align 8, !tbaa !20
  br label %170

170:                                              ; preds = %169, %163
  %171 = add i64 %149, 65536
  %172 = load i64, ptr @highest, align 8, !tbaa !20
  %173 = icmp ugt i64 %171, %172
  br i1 %173, label %174, label %175

174:                                              ; preds = %170
  store i64 %171, ptr @highest, align 8, !tbaa !20
  br label %175

175:                                              ; preds = %174, %170
  store i64 %141, ptr @table_used, align 8, !tbaa !20
  br label %176

176:                                              ; preds = %145, %175
  %177 = phi ptr [ null, %175 ], [ %147, %145 ]
  %178 = phi ptr [ %138, %175 ], [ %146, %145 ]
  %179 = and i64 %125, 65534
  %180 = and i64 %125, 1
  br label %181

181:                                              ; preds = %181, %176
  %182 = phi i64 [ 0, %176 ], [ %191, %181 ]
  %183 = phi ptr [ %177, %176 ], [ %190, %181 ]
  %184 = sub i64 %125, %182
  %185 = add i64 %184, -1
  %186 = add i64 %184, -2
  %187 = mul i64 %185, %121
  %188 = mul i64 %186, %121
  %189 = getelementptr inbounds nuw i8, ptr %178, i64 %187
  %190 = getelementptr inbounds nuw i8, ptr %178, i64 %188
  store ptr %183, ptr %189, align 8, !tbaa !43
  store ptr %189, ptr %190, align 8, !tbaa !43
  %191 = add nuw i64 %182, 2
  %192 = icmp eq i64 %191, %179
  br i1 %192, label %193, label %181, !llvm.loop !45

193:                                              ; preds = %181
  %194 = icmp eq i64 %179, %125
  br i1 %194, label %202, label %195

195:                                              ; preds = %193, %195
  %196 = phi ptr [ %200, %195 ], [ %190, %193 ]
  %197 = phi i64 [ %198, %195 ], [ %180, %193 ]
  %198 = add i64 %197, -1
  %199 = mul i64 %198, %121
  %200 = getelementptr inbounds nuw i8, ptr %178, i64 %199
  store ptr %196, ptr %200, align 8, !tbaa !43
  %201 = icmp eq i64 %198, 0
  br i1 %201, label %202, label %195, !llvm.loop !48

202:                                              ; preds = %195, %193
  store ptr %178, ptr %83, align 8, !tbaa !41
  br label %203

203:                                              ; preds = %86, %202
  %204 = phi i64 [ %89, %86 ], [ %121, %202 ]
  %205 = phi ptr [ %84, %86 ], [ %178, %202 ]
  %206 = load ptr, ptr %205, align 8, !tbaa !43
  store ptr %206, ptr %83, align 8, !tbaa !41
  br label %207

207:                                              ; preds = %74, %37, %203
  %208 = phi i64 [ %204, %203 ], [ %3, %37 ], [ %3, %74 ]
  %209 = phi ptr [ %205, %203 ], [ %38, %37 ], [ %30, %74 ]
  %210 = load i64, ptr @allocated, align 8, !tbaa !20
  %211 = add i64 %210, %208
  store i64 %211, ptr @allocated, align 8, !tbaa !20
  br i1 %1, label %212, label %213

212:                                              ; preds = %207
  tail call void @llvm.memset.p0.i64(ptr align 1 %209, i8 0, i64 %208, i1 false)
  br label %213

213:                                              ; preds = %212, %207
  ret ptr %209
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal fastcc ptr @copy_part(ptr noundef readonly captures(none) %0, i64 noundef %1) unnamed_addr #6 {
  %3 = add i64 %1, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr align 1 %0, i64 %1, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %1
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 1
  %3 = alloca [32 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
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
  br i1 %17, label %18, label %6, !llvm.loop !49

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
  br i1 %44, label %45, label %31, !llvm.loop !50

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
  br i1 %58, label %59, label %50, !llvm.loop !51

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %23, %21 ], [ %29, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  %61 = add i64 %60, 1
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %62, ptr nonnull readonly align 4 %3, i64 %60, i1 false)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 %60
  store i8 0, ptr %63, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret ptr %62
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #64
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 1 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  ret ptr %5
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #9 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.127, i32 noundef 15, double noundef %1)
  %4 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #47
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.127, i32 noundef 16, double noundef %1)
  %8 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #47
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.127, i32 noundef 17, double noundef %1)
  %12 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #47
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.128) #64
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.129, i64 3, i1 false)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  call void @llvm.va_start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef nonnull align 8 dereferenceable(32) %4, i64 32, i1 false), !tbaa.struct !52
  %6 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull %5) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret i32 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [20 x i8], align 1
  %5 = alloca [512 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #64
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !53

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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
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
  br i1 %52, label %53, label %41, !llvm.loop !49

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
  br i1 %79, label %80, label %66, !llvm.loop !54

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
  br i1 %93, label %94, label %85, !llvm.loop !55

94:                                               ; preds = %85, %80, %56
  %95 = phi i64 [ %57, %56 ], [ %63, %80 ], [ %91, %85 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  br label %103

96:                                               ; preds = %32
  %97 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %97)
  %98 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #64
  br label %103

99:                                               ; preds = %32
  %100 = load i64, ptr %37, align 8, !tbaa !20
  %101 = inttoptr i64 %100 to ptr
  %102 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %101) #64
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %101, i64 %102, i1 false)
  br label %103

103:                                              ; preds = %94, %99, %96
  %104 = phi i64 [ %95, %94 ], [ %102, %99 ], [ %98, %96 ]
  %105 = getelementptr inbounds nuw i8, ptr %34, i64 %104
  %106 = add nuw nsw i64 %33, 1
  %107 = icmp eq i64 %106, %0
  br i1 %107, label %30, label %32, !llvm.loop !56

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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  ret ptr %117
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %23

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
  br i1 %22, label %15, label %17, !llvm.loop !57

23:                                               ; preds = %2, %15
  %24 = phi ptr [ %14, %15 ], [ @.str.8, %2 ]
  ret ptr %24
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = sext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal i64 @rt_text_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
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
  br i1 %13, label %14, label %4, !llvm.loop !58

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
  br i1 %15, label %16, label %6, !llvm.loop !58

16:                                               ; preds = %6
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %12, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %12
  br i1 %20, label %23, label %21

21:                                               ; preds = %3, %16
  %22 = phi i64 [ %12, %16 ], [ 0, %3 ]
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #60
  unreachable

23:                                               ; preds = %16
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %29, label %40

25:                                               ; preds = %33
  %26 = icmp ult i64 %31, 2
  %27 = icmp eq i8 %36, 0
  %28 = or i1 %26, %27
  br i1 %28, label %38, label %29, !llvm.loop !59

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
  br i1 %37, label %33, label %25, !llvm.loop !60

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
  br i1 %46, label %42, label %47, !llvm.loop !60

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
  br i1 %15, label %16, label %6, !llvm.loop !58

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
  br i1 %34, label %35, label %46, !llvm.loop !59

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
  br i1 %45, label %41, label %33, !llvm.loop !60

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !59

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
  br i1 %62, label %58, label %50, !llvm.loop !60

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
  %72 = phi ptr [ %69, %63 ], [ @.str.8, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #64
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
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

; Function Attrs: nofree norecurse nounwind memory(argmem: read) uwtable
define internal i64 @rt_find(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = ptrtoint ptr %0 to i64
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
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
  br i1 %32, label %33, label %17, !llvm.loop !61

33:                                               ; preds = %17
  %34 = add <16 x i64> %30, %29
  %35 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %34)
  %36 = icmp eq i64 %10, %16
  br i1 %36, label %71, label %37

37:                                               ; preds = %33
  %38 = getelementptr i8, ptr %0, i64 %16
  %39 = icmp eq i64 %15, 0
  br i1 %39, label %59, label %40, !prof !62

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
  br i1 %55, label %56, label %46, !llvm.loop !63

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
  br i1 %70, label %71, label %62, !llvm.loop !64

71:                                               ; preds = %62, %33, %56, %7, %2
  %72 = phi i64 [ -1, %2 ], [ 0, %7 ], [ %57, %56 ], [ %35, %33 ], [ %68, %62 ]
  ret i64 %72
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #64
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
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
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #64
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !65

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %32, %19
  %29 = phi ptr [ %0, %19 ], [ %41, %32 ]
  %30 = phi ptr [ %25, %19 ], [ %40, %32 ]
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29) #47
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
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #64
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !66

44:                                               ; preds = %7, %10, %3, %28
  %45 = phi ptr [ %25, %28 ], [ %0, %3 ], [ %0, %10 ], [ %0, %7 ]
  ret ptr %45
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #18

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
  br label %2, !llvm.loop !67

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
  br i1 %17, label %18, label %10, !llvm.loop !68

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
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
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
  br i1 %18, label %19, label %8, !llvm.loop !69

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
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
  br i1 %18, label %19, label %8, !llvm.loop !69

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #64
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
  br i1 %35, label %8, label %9, !llvm.loop !70
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %4 = tail call ptr @__errno_location() #65
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10) #47
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4, !tbaa !6
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %8
  %12 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.9) #64
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %19, label %16

16:                                               ; preds = %11, %8, %2
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %18 = tail call ptr @rt_join(ptr noundef %17, ptr noundef nonnull @.str.10)
  tail call void @rt_fail(ptr noundef %18, i32 noundef %1) #60
  unreachable

19:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret i64 %5
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #19

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #47
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.9) #64
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #60
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret double %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #20

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %1) #60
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
  store i64 %1, ptr %13, align 8, !tbaa !71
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
  store ptr %19, ptr %22, align 8, !tbaa !74
  br label %23

23:                                               ; preds = %18, %12
  %24 = phi i64 [ 8, %12 ], [ %20, %18 ]
  %25 = phi i64 [ %0, %12 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #21 {
  %2 = load i64, ptr %0, align 8, !tbaa !75
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !76
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !20
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp ult i64 %1, %4
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = icmp slt i64 %1, 0
  %8 = select i1 %7, i64 %4, i64 0
  %9 = add nsw i64 %8, %1
  %10 = icmp ult i64 %9, %4
  br i1 %10, label %12, label %11

11:                                               ; preds = %6
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #60
  unreachable

12:                                               ; preds = %6, %3
  %13 = phi i64 [ %1, %3 ], [ %9, %6 ]
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !76
  %16 = getelementptr inbounds i64, ptr %15, i64 %13
  %17 = load i64, ptr %16, align 8, !tbaa !20
  ret i64 %17
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = load i64, ptr %0, align 8, !tbaa !75
  %6 = icmp ult i64 %1, %5
  br i1 %6, label %13, label %7

7:                                                ; preds = %4
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %5, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %5
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #60
  unreachable

13:                                               ; preds = %7, %4
  %14 = phi i64 [ %1, %4 ], [ %10, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !76
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !75
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !77
  %6 = icmp eq i64 %3, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %8 = load i64, ptr %0, align 8, !tbaa !75
  br label %9

9:                                                ; preds = %7, %2
  %10 = phi i64 [ %8, %7 ], [ %3, %2 ]
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !76
  %13 = add nsw i64 %10, 1
  store i64 %13, ptr %0, align 8, !tbaa !75
  %14 = getelementptr inbounds i64, ptr %12, i64 %10
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(none) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !77
  %4 = icmp eq i64 %3, 0
  %5 = shl nsw i64 %3, 1
  %6 = select i1 %4, i64 4, i64 %5
  %7 = shl i64 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !71
  %10 = icmp ne i64 %9, 0
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef %10)
  %12 = load i64, ptr %0, align 8, !tbaa !75
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !76
  %17 = shl i64 %12, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %16, i64 %17, i1 false)
  br label %18

18:                                               ; preds = %14, %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr %11, ptr %19, align 8, !tbaa !76
  store i64 %6, ptr %2, align 8, !tbaa !77
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %1, align 8, !tbaa !75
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
  %12 = load ptr, ptr %6, align 8, !tbaa !76
  %13 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = load i64, ptr %0, align 8, !tbaa !75
  %16 = load i64, ptr %7, align 8, !tbaa !77
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %19 = load i64, ptr %0, align 8, !tbaa !75
  br label %20

20:                                               ; preds = %10, %18
  %21 = phi i64 [ %19, %18 ], [ %15, %10 ]
  %22 = load ptr, ptr %8, align 8, !tbaa !76
  %23 = add nsw i64 %21, 1
  store i64 %23, ptr %0, align 8, !tbaa !75
  %24 = getelementptr inbounds i64, ptr %22, i64 %21
  store i64 %14, ptr %24, align 8, !tbaa !20
  %25 = add nuw nsw i64 %11, 1
  %26 = icmp eq i64 %25, %3
  br i1 %26, label %9, label %10, !llvm.loop !78
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !77
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %3
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %0, align 8, !tbaa !75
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
  %19 = load ptr, ptr %18, align 8, !tbaa !76
  %20 = add nsw i64 %11, 1
  store i64 %20, ptr %0, align 8, !tbaa !75
  %21 = getelementptr inbounds i64, ptr %19, i64 %11
  store i64 %2, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !75
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %23, ptr align 8 %22, i64 %27, i1 false)
  %28 = load ptr, ptr %18, align 8, !tbaa !76
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #60
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !76
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !75
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %13, ptr nonnull align 8 %16, i64 %18, i1 false)
  %19 = load ptr, ptr %11, align 8, !tbaa !76
  %20 = load i64, ptr %0, align 8, !tbaa !75
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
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
  %21 = load i64, ptr %20, align 8, !tbaa !71
  %22 = add i64 %19, -1
  %23 = icmp ult i64 %22, 8
  %24 = shl i64 %19, 3
  %25 = add i64 %24, 32
  %26 = select i1 %23, i64 %25, i64 32
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !71
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !74
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !20
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !20
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !20
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !74
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !20
  br i1 %17, label %40, label %47

40:                                               ; preds = %30, %35
  %41 = phi ptr [ %32, %30 ], [ %36, %35 ]
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !76
  %44 = getelementptr inbounds i64, ptr %43, i64 %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %41, ptr align 8 %44, i64 %24, i1 false)
  br label %47

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %46, align 8, !tbaa !20
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !75
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #23 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %33

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !76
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
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #64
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
  br i1 %32, label %33, label %11, !llvm.loop !79

33:                                               ; preds = %27, %30, %3
  %34 = phi i64 [ -1, %3 ], [ -1, %30 ], [ %12, %27 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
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
  %16 = load i64, ptr %15, align 8, !tbaa !71
  %17 = add nsw i64 %14, -1
  %18 = icmp ult i64 %17, 8
  %19 = shl i64 %14, 3
  %20 = add i64 %19, 32
  %21 = select i1 %18, i64 %20, i64 32
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef true)
  br i1 %18, label %30, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %24, align 8, !tbaa !71
  br i1 %12, label %25, label %40

25:                                               ; preds = %23
  %26 = icmp ne i64 %16, 0
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef %26)
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %27, ptr %28, align 8, !tbaa !74
  %29 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %13, ptr %29, align 8, !tbaa !20
  br label %35

30:                                               ; preds = %3
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 32
  store i64 0, ptr %22, align 8, !tbaa !20
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %14, ptr %32, align 8, !tbaa !20
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %31, ptr %33, align 8, !tbaa !74
  %34 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %34, align 8, !tbaa !20
  br i1 %12, label %35, label %42

35:                                               ; preds = %30, %25
  %36 = phi ptr [ %27, %25 ], [ %31, %30 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !76
  %39 = getelementptr inbounds i64, ptr %38, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %36, ptr align 8 %39, i64 %19, i1 false)
  br label %42

40:                                               ; preds = %23
  %41 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 0, ptr %41, align 8, !tbaa !20
  br label %42

42:                                               ; preds = %30, %35, %40
  store i64 %14, ptr %22, align 8, !tbaa !75
  %43 = load i64, ptr %1, align 8, !tbaa !75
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
  %54 = load i64, ptr %53, align 8, !tbaa !71
  %55 = add i64 %52, -1
  %56 = icmp ult i64 %55, 8
  %57 = shl i64 %52, 3
  %58 = add i64 %57, 32
  %59 = select i1 %56, i64 %58, i64 32
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef true)
  br i1 %56, label %68, label %61

61:                                               ; preds = %42
  %62 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %62, align 8, !tbaa !71
  br i1 %50, label %63, label %78

63:                                               ; preds = %61
  %64 = icmp ne i64 %54, 0
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef %64)
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %65, ptr %66, align 8, !tbaa !74
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %51, ptr %67, align 8, !tbaa !20
  br label %73

68:                                               ; preds = %42
  %69 = getelementptr inbounds nuw i8, ptr %60, i64 32
  store i64 0, ptr %60, align 8, !tbaa !20
  %70 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %52, ptr %70, align 8, !tbaa !20
  %71 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %69, ptr %71, align 8, !tbaa !74
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %72, align 8, !tbaa !20
  br i1 %50, label %73, label %80

73:                                               ; preds = %68, %63
  %74 = phi ptr [ %65, %63 ], [ %69, %68 ]
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !76
  %77 = getelementptr inbounds i64, ptr %76, i64 %44
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %74, ptr align 8 %77, i64 %57, i1 false)
  br label %80

78:                                               ; preds = %61
  %79 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 0, ptr %79, align 8, !tbaa !20
  br label %80

80:                                               ; preds = %68, %73, %78
  store i64 %52, ptr %60, align 8, !tbaa !75
  %81 = load i64, ptr %15, align 8, !tbaa !71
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
  store i64 %81, ptr %92, align 8, !tbaa !71
  %93 = icmp eq i64 %4, 0
  br i1 %93, label %94, label %101

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 0, ptr %95, align 8, !tbaa !20
  %96 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %97 = load i64, ptr %96, align 8, !tbaa !71
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 24
  store i64 %97, ptr %99, align 8, !tbaa !71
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
  store ptr %105, ptr %108, align 8, !tbaa !74
  %109 = getelementptr inbounds nuw i8, ptr %87, i64 %106
  store i64 %107, ptr %109, align 8, !tbaa !20
  %110 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %111 = load i64, ptr %110, align 8, !tbaa !71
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
  store i64 %111, ptr %117, align 8, !tbaa !71
  %118 = icmp ne i64 %111, 0
  %119 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef %118)
  br label %120

120:                                              ; preds = %113, %116
  %121 = phi ptr [ %119, %116 ], [ %114, %113 ]
  %122 = phi i64 [ 8, %116 ], [ 24, %113 ]
  %123 = phi i64 [ %4, %116 ], [ %111, %113 ]
  %124 = getelementptr inbounds nuw i8, ptr %112, i64 16
  store ptr %121, ptr %124, align 8, !tbaa !74
  %125 = getelementptr inbounds nuw i8, ptr %112, i64 %122
  store i64 %123, ptr %125, align 8, !tbaa !20
  %126 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !76
  %128 = icmp sgt i64 %4, 1
  br i1 %128, label %129, label %211

129:                                              ; preds = %120
  %130 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !76
  %132 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %133 = load ptr, ptr %132, align 8, !tbaa !76
  %134 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !76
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
  br i1 %146, label %136, label %143, !llvm.loop !80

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
  br i1 %160, label %147, label %145, !llvm.loop !81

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
  %177 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %175, ptr noundef nonnull dereferenceable(1) %176) #64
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
  br i1 %209, label %158, label %162, !llvm.loop !82

210:                                              ; preds = %143
  store i64 %4, ptr %87, align 8, !tbaa !75
  br label %211

211:                                              ; preds = %94, %120, %143, %210
  %212 = phi ptr [ %87, %210 ], [ %22, %143 ], [ %22, %120 ], [ %22, %94 ]
  ret ptr %212
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !75
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !71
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
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i64, ptr %0, align 8, !tbaa !75
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %31, label %36

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !76
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !76
  br label %38

36:                                               ; preds = %38, %25
  %37 = phi i64 [ %29, %25 ], [ %47, %38 ]
  store i64 %37, ptr %10, align 8, !tbaa !75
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
  %47 = load i64, ptr %0, align 8, !tbaa !75
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !83
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !76
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #64
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef false)
  %17 = load i64, ptr %0, align 8, !tbaa !75
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !76
  %22 = load i64, ptr %21, align 8, !tbaa !20
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #64
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr nonnull align 1 %23, i64 %24, i1 false)
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !75
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !20
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #64
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !84

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !19
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr nonnull align 1 %1, i64 %3, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !76
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !20
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #64
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull align 1 %48, i64 %49, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 %49
  %51 = add nuw nsw i64 %42, 1
  %52 = load i64, ptr %0, align 8, !tbaa !75
  %53 = icmp slt i64 %51, %52
  br i1 %53, label %41, label %39, !llvm.loop !86
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_top(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = or i64 %1, 4
  %5 = tail call ptr @rt_list_sort(ptr noundef %0, ptr noundef %0, i64 noundef %4)
  %6 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %7 = load i64, ptr %5, align 8, !tbaa !75
  %8 = tail call i64 @llvm.smin.i64(i64 %7, i64 0)
  %9 = tail call i64 @llvm.smin.i64(i64 %6, i64 %7)
  %10 = icmp sgt i64 %9, 0
  %11 = sub nsw i64 %9, %8
  %12 = select i1 %10, i64 %11, i64 0
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !71
  %15 = add i64 %12, -1
  %16 = icmp ult i64 %15, 8
  %17 = shl i64 %12, 3
  %18 = add i64 %17, 32
  %19 = select i1 %16, i64 %18, i64 32
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef true)
  br i1 %16, label %28, label %21

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %22, align 8, !tbaa !71
  br i1 %10, label %23, label %38

23:                                               ; preds = %21
  %24 = icmp ne i64 %14, 0
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %17, i1 noundef %24)
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !74
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %11, ptr %27, align 8, !tbaa !20
  br label %33

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 32
  store i64 0, ptr %20, align 8, !tbaa !20
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %12, ptr %30, align 8, !tbaa !20
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %29, ptr %31, align 8, !tbaa !74
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %32, align 8, !tbaa !20
  br i1 %10, label %33, label %40

33:                                               ; preds = %28, %23
  %34 = phi ptr [ %25, %23 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !76
  %37 = getelementptr inbounds i64, ptr %36, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %34, ptr align 8 %37, i64 %17, i1 false)
  br label %40

38:                                               ; preds = %21
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 0, ptr %39, align 8, !tbaa !20
  br label %40

40:                                               ; preds = %28, %33, %38
  store i64 %12, ptr %20, align 8, !tbaa !75
  ret ptr %20
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_best(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = load i64, ptr %0, align 8, !tbaa !75
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = icmp sgt i64 %6, 1
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !76
  br label %20

13:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.12, i32 noundef %4) #60
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !76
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
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #64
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
  br i1 %48, label %14, label %20, !llvm.loop !87
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = load i64, ptr %0, align 8, !tbaa !75
  %3 = icmp sgt i64 %2, 0
  br i1 %3, label %4, label %29

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !76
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
  br i1 %21, label %22, label %10, !llvm.loop !88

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
  br i1 %38, label %29, label %31, !llvm.loop !89
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %4) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %4) #60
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
  store i64 0, ptr %41, align 8, !tbaa !71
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
  store ptr %48, ptr %51, align 8, !tbaa !74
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
  br i1 %66, label %67, label %56, !llvm.loop !90

67:                                               ; preds = %56
  %68 = icmp eq i64 %30, %55
  br i1 %68, label %71, label %69

69:                                               ; preds = %47, %67
  %70 = phi i64 [ 0, %47 ], [ %55, %67 ]
  br label %72

71:                                               ; preds = %72, %67, %43
  store i64 %30, ptr %36, align 8, !tbaa !75
  ret ptr %36

72:                                               ; preds = %69, %72
  %73 = phi i64 [ %77, %72 ], [ %70, %69 ]
  %74 = mul nsw i64 %73, %2
  %75 = add nsw i64 %74, %0
  %76 = getelementptr inbounds nuw i64, ptr %48, i64 %73
  store i64 %75, ptr %76, align 8, !tbaa !20
  %77 = add nuw nsw i64 %73, 1
  %78 = icmp eq i64 %77, %30
  br i1 %78, label %71, label %72, !llvm.loop !91
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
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
  store i64 1, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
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
  br i1 %38, label %34, label %39, !llvm.loop !60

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
  %53 = load i64, ptr %8, align 8, !tbaa !75
  %54 = load i64, ptr %29, align 8, !tbaa !77
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 %42, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = ptrtoint ptr %58 to i64
  %61 = load i64, ptr %8, align 8, !tbaa !75
  %62 = load i64, ptr %29, align 8, !tbaa !77
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %67

64:                                               ; preds = %56, %46
  %65 = phi i64 [ %52, %46 ], [ %60, %56 ]
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %66 = load i64, ptr %8, align 8, !tbaa !75
  br label %67

67:                                               ; preds = %64, %56, %46
  %68 = phi i64 [ %53, %46 ], [ %61, %56 ], [ %66, %64 ]
  %69 = phi i64 [ %52, %46 ], [ %60, %56 ], [ %65, %64 ]
  %70 = load ptr, ptr %30, align 8, !tbaa !76
  %71 = add nsw i64 %68, 1
  store i64 %71, ptr %8, align 8, !tbaa !75
  %72 = getelementptr inbounds i64, ptr %70, i64 %68
  store i64 %69, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !92

76:                                               ; preds = %67, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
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
  store i64 0, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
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
  %35 = load i64, ptr %8, align 8, !tbaa !75
  %36 = load i64, ptr %29, align 8, !tbaa !77
  %37 = icmp eq i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %31
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %39 = load i64, ptr %8, align 8, !tbaa !75
  br label %40

40:                                               ; preds = %31, %38
  %41 = phi i64 [ %39, %38 ], [ %35, %31 ]
  %42 = load ptr, ptr %30, align 8, !tbaa !76
  %43 = add nsw i64 %41, 1
  store i64 %43, ptr %8, align 8, !tbaa !75
  %44 = getelementptr inbounds i64, ptr %42, i64 %41
  store i64 %34, ptr %44, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !19
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !93

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !71
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #64
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %33

15:                                               ; preds = %48, %7
  %16 = phi ptr [ %0, %7 ], [ %53, %48 ]
  %17 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %16) #64
  %18 = add i64 %17, 1
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %18, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %16, i64 %17, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 %17
  store i8 0, ptr %20, align 1, !tbaa !19
  %21 = load i64, ptr %8, align 8, !tbaa !75
  %22 = load i64, ptr %10, align 8, !tbaa !77
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %24, label %26

24:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %25 = load i64, ptr %8, align 8, !tbaa !75
  br label %26

26:                                               ; preds = %15, %24
  %27 = phi i64 [ %25, %24 ], [ %21, %15 ]
  %28 = ptrtoint ptr %19 to i64
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !76
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %8, align 8, !tbaa !75
  %32 = getelementptr inbounds i64, ptr %30, i64 %27
  store i64 %28, ptr %32, align 8, !tbaa !20
  ret ptr %8

33:                                               ; preds = %13, %48
  %34 = phi ptr [ %11, %13 ], [ %54, %48 ]
  %35 = phi ptr [ %0, %13 ], [ %53, %48 ]
  %36 = ptrtoint ptr %34 to i64
  %37 = ptrtoint ptr %35 to i64
  %38 = sub i64 %36, %37
  %39 = add i64 %38, 1
  %40 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr nonnull readonly align 1 %35, i64 %38, i1 false)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 %38
  store i8 0, ptr %41, align 1, !tbaa !19
  %42 = ptrtoint ptr %40 to i64
  %43 = load i64, ptr %8, align 8, !tbaa !75
  %44 = load i64, ptr %10, align 8, !tbaa !77
  %45 = icmp eq i64 %43, %44
  br i1 %45, label %46, label %48

46:                                               ; preds = %33
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %47 = load i64, ptr %8, align 8, !tbaa !75
  br label %48

48:                                               ; preds = %33, %46
  %49 = phi i64 [ %47, %46 ], [ %43, %33 ]
  %50 = load ptr, ptr %14, align 8, !tbaa !76
  %51 = add nsw i64 %49, 1
  store i64 %51, ptr %8, align 8, !tbaa !75
  %52 = getelementptr inbounds i64, ptr %50, i64 %49
  store i64 %42, ptr %52, align 8, !tbaa !20
  %53 = getelementptr inbounds nuw i8, ptr %34, i64 %4
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %53, ptr noundef nonnull dereferenceable(1) %1) #64
  %55 = icmp eq ptr %54, null
  br i1 %55, label %15, label %33, !llvm.loop !94
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !71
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
  br label %9, !llvm.loop !95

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
  br label %18, !llvm.loop !96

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
  %34 = load i64, ptr %2, align 8, !tbaa !75
  %35 = load i64, ptr %4, align 8, !tbaa !77
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %2, align 8, !tbaa !75
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %8, align 8, !tbaa !76
  %42 = add nsw i64 %40, 1
  store i64 %42, ptr %2, align 8, !tbaa !75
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
  store i64 1, ptr %3, align 8, !tbaa !71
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
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.5) #64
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
  %26 = load i64, ptr %2, align 8, !tbaa !75
  %27 = load i64, ptr %4, align 8, !tbaa !77
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %2, align 8, !tbaa !75
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !76
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %2, align 8, !tbaa !75
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !97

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
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !71
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = load i64, ptr %7, align 8, !tbaa !75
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
  %22 = load ptr, ptr %14, align 8, !tbaa !76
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
  br i1 %37, label %38, label %28, !llvm.loop !58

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
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #64
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %19, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #64
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #64
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %48, i64 %50, i1 false)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %50
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %55, ptr nonnull readonly align 1 %25, i64 %52, i1 false)
  br label %68

56:                                               ; preds = %41
  %57 = ptrtoint ptr %19 to i64
  %58 = load i64, ptr %8, align 8, !tbaa !75
  %59 = load i64, ptr %10, align 8, !tbaa !77
  %60 = icmp eq i64 %58, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %56
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %62 = load i64, ptr %8, align 8, !tbaa !75
  br label %63

63:                                               ; preds = %56, %61
  %64 = phi i64 [ %62, %61 ], [ %58, %56 ]
  %65 = load ptr, ptr %15, align 8, !tbaa !76
  %66 = add nsw i64 %64, 1
  store i64 %66, ptr %8, align 8, !tbaa !75
  %67 = getelementptr inbounds i64, ptr %65, i64 %64
  store i64 %57, ptr %67, align 8, !tbaa !20
  br label %68

68:                                               ; preds = %63, %38, %45
  %69 = phi i64 [ %43, %45 ], [ %39, %38 ], [ %39, %63 ]
  %70 = phi ptr [ %54, %45 ], [ %25, %38 ], [ %25, %63 ]
  %71 = add nuw nsw i64 %21, 1
  %72 = load i64, ptr %7, align 8, !tbaa !75
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %18, label %16, !llvm.loop !98

74:                                               ; preds = %16
  %75 = ptrtoint ptr %70 to i64
  %76 = load i64, ptr %8, align 8, !tbaa !75
  %77 = load i64, ptr %10, align 8, !tbaa !77
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %80 = load i64, ptr %8, align 8, !tbaa !75
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !76
  %85 = add nsw i64 %82, 1
  store i64 %85, ptr %8, align 8, !tbaa !75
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
  store i64 1, ptr %3, align 8, !tbaa !71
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
  br label %9, !llvm.loop !99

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
  br label %32, !llvm.loop !100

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
  %74 = load i64, ptr %2, align 8, !tbaa !75
  %75 = load i64, ptr %4, align 8, !tbaa !77
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %2, align 8, !tbaa !75
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %8, align 8, !tbaa !76
  %82 = add nsw i64 %80, 1
  store i64 %82, ptr %2, align 8, !tbaa !75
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
  store i64 %0, ptr %4, align 8, !tbaa !101
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !105
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !101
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
  br i1 %19, label %22, label %10, !llvm.loop !106

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !107
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %72, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !108
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !109
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %72, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !110
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = sext i32 %46 to i64
  %49 = getelementptr %struct.Entry, ptr %43, i64 %48
  %50 = getelementptr i8, ptr %49, i64 -8
  %51 = load i64, ptr %50, align 8, !tbaa !111
  %52 = icmp eq i64 %51, %27
  br i1 %52, label %53, label %62

53:                                               ; preds = %45
  %54 = getelementptr i8, ptr %49, i64 -24
  %55 = load i64, ptr %54, align 8, !tbaa !113
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %53
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #64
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
  %74 = load i64, ptr %73, align 8, !tbaa !114
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !115
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %83, label %78

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !110
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %82 = load ptr, ptr %81, align 8, !tbaa !108
  br label %146

83:                                               ; preds = %72
  %84 = shl nsw i64 %28, 1
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 8, %83 ], [ %88, %85 ]
  %87 = icmp slt i64 %86, %84
  %88 = shl i64 %86, 1
  br i1 %87, label %85, label %89, !llvm.loop !116

89:                                               ; preds = %85
  %90 = mul i64 %86, 24
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %92 = load i64, ptr %91, align 8, !tbaa !105
  %93 = icmp ne i64 %92, 0
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !110
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef false)
  tail call void @llvm.memset.p0.i64(ptr align 4 %98, i8 0, i64 %97, i1 false)
  %99 = load i64, ptr %73, align 8, !tbaa !114
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %110, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !110
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !108
  store i64 %86, ptr %75, align 8, !tbaa !115
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !109
  store i64 0, ptr %73, align 8, !tbaa !114
  br label %146

104:                                              ; preds = %122
  store ptr %94, ptr %95, align 8, !tbaa !110
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !108
  store i64 %86, ptr %75, align 8, !tbaa !115
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !109
  store i64 %124, ptr %73, align 8, !tbaa !114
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
  %116 = load i64, ptr %115, align 8, !tbaa !111
  %117 = icmp eq i64 %116, 0
  br i1 %117, label %122, label %118

118:                                              ; preds = %110
  %119 = add nsw i64 %113, 1
  %120 = getelementptr inbounds %struct.Entry, ptr %94, i64 %113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %120, ptr noundef nonnull align 8 dereferenceable(24) %114, i64 24, i1 false), !tbaa.struct !117
  %121 = load i64, ptr %73, align 8, !tbaa !114
  br label %122

122:                                              ; preds = %118, %110
  %123 = phi i64 [ %121, %118 ], [ %111, %110 ]
  %124 = phi i64 [ %119, %118 ], [ %113, %110 ]
  %125 = add nuw nsw i64 %112, 1
  %126 = icmp slt i64 %125, %123
  br i1 %126, label %110, label %104, !llvm.loop !118

127:                                              ; preds = %140, %108
  %128 = phi i64 [ 0, %108 ], [ %144, %140 ]
  %129 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %128
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 16
  %131 = load i64, ptr %130, align 8, !tbaa !111
  %132 = lshr i64 %131, 1
  br label %133

133:                                              ; preds = %133, %127
  %134 = phi i64 [ %132, %127 ], [ %139, %133 ]
  %135 = and i64 %134, %109
  %136 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %137 = load i32, ptr %136, align 4, !tbaa !6
  %138 = icmp eq i32 %137, 0
  %139 = add i64 %134, 1
  br i1 %138, label %140, label %133, !llvm.loop !119

140:                                              ; preds = %133
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %135
  %142 = trunc i64 %128 to i32
  %143 = add i32 %142, 1
  store i32 %143, ptr %141, align 4, !tbaa !6
  %144 = add nuw nsw i64 %128, 1
  %145 = icmp eq i64 %144, %124
  br i1 %145, label %146, label %127, !llvm.loop !120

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
  %153 = load i64, ptr %73, align 8, !tbaa !114
  %154 = add nsw i64 %153, 1
  store i64 %154, ptr %73, align 8, !tbaa !114
  %155 = getelementptr inbounds %struct.Entry, ptr %149, i64 %153
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load i64, ptr %156, align 8, !tbaa !111
  %158 = lshr i64 %157, 1
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %160 = load i64, ptr %159, align 8, !tbaa !109
  %161 = add nsw i64 %160, -1
  br label %162

162:                                              ; preds = %162, %146
  %163 = phi i64 [ %158, %146 ], [ %168, %162 ]
  %164 = and i64 %163, %161
  %165 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %166 = load i32, ptr %165, align 4, !tbaa !6
  %167 = icmp eq i32 %166, 0
  %168 = add i64 %163, 1
  br i1 %167, label %169, label %162, !llvm.loop !119

169:                                              ; preds = %162
  %170 = getelementptr inbounds nuw i32, ptr %147, i64 %164
  %171 = trunc i64 %153 to i32
  %172 = add i32 %171, 1
  store i32 %172, ptr %170, align 4, !tbaa !6
  %173 = load i64, ptr %0, align 8, !tbaa !107
  %174 = add nsw i64 %173, 1
  store i64 %174, ptr %0, align 8, !tbaa !107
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
  store i64 %2, ptr %9, align 8, !tbaa !71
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
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !20
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !101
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
  br i1 %19, label %22, label %10, !llvm.loop !106

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !107
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %68, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !108
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !109
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %68, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !110
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = add nsw i32 %46, -1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.Entry, ptr %43, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load i64, ptr %51, align 8, !tbaa !111
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %54, label %62

54:                                               ; preds = %45
  %55 = load i64, ptr %50, align 8, !tbaa !113
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %54
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #64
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
  %8 = load i64, ptr %7, align 8, !tbaa !101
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
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.18, ptr noundef %17)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.19)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #60
  unreachable

20:                                               ; preds = %3
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load ptr, ptr %21, align 8, !tbaa !110
  %23 = getelementptr inbounds nuw %struct.Entry, ptr %22, i64 %4
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !121
  ret i64 %25
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #23 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !110
  %9 = getelementptr inbounds nuw %struct.Entry, ptr %8, i64 %4
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !121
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
  %7 = load ptr, ptr %6, align 8, !tbaa !110
  %8 = getelementptr inbounds nuw %struct.Entry, ptr %7, i64 %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %9 = load i64, ptr %0, align 8, !tbaa !107
  %10 = add nsw i64 %9, -1
  store i64 %10, ptr %0, align 8, !tbaa !107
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
  %3 = load i64, ptr %2, align 8, !tbaa !101
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %5 = load i64, ptr %4, align 8, !tbaa !105
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 48
  store i64 %3, ptr %7, align 8, !tbaa !101
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 56
  store i64 %5, ptr %8, align 8, !tbaa !105
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !114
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
  %18 = load ptr, ptr %13, align 8, !tbaa !110
  %19 = getelementptr inbounds nuw %struct.Entry, ptr %18, i64 %17
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !111
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %29, label %23

23:                                               ; preds = %15
  %24 = load i64, ptr %19, align 8, !tbaa !113
  %25 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !121
  %27 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef %24)
  store i64 %26, ptr %27, align 8, !tbaa !20
  %28 = load i64, ptr %9, align 8, !tbaa !114
  br label %29

29:                                               ; preds = %15, %23
  %30 = phi i64 [ %16, %15 ], [ %28, %23 ]
  %31 = add nuw nsw i64 %17, 1
  %32 = icmp slt i64 %31, %30
  br i1 %32, label %15, label %14, !llvm.loop !122
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #21 {
  %2 = load i64, ptr %0, align 8, !tbaa !107
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !114
  %5 = icmp slt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !110
  br label %9

9:                                                ; preds = %6, %15
  %10 = phi i64 [ %1, %6 ], [ %16, %15 ]
  %11 = getelementptr inbounds %struct.Entry, ptr %8, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !111
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %9
  %16 = add i64 %10, 1
  %17 = icmp eq i64 %16, %4
  br i1 %17, label %18, label %9, !llvm.loop !123

18:                                               ; preds = %9, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %10, %9 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !110
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !113
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !110
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !121
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !107
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !101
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
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !114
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
  %39 = load ptr, ptr %33, align 8, !tbaa !110
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !111
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !123

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %59, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = load i64, ptr %42, align 8, !tbaa !113
  %54 = load i64, ptr %10, align 8, !tbaa !75
  %55 = load i64, ptr %34, align 8, !tbaa !77
  %56 = icmp eq i64 %54, %55
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %58 = load i64, ptr %10, align 8, !tbaa !75
  br label %59

59:                                               ; preds = %52, %57
  %60 = phi i64 [ %58, %57 ], [ %54, %52 ]
  %61 = load ptr, ptr %35, align 8, !tbaa !76
  %62 = add nsw i64 %60, 1
  store i64 %62, ptr %10, align 8, !tbaa !75
  %63 = getelementptr inbounds i64, ptr %61, i64 %60
  store i64 %53, ptr %63, align 8, !tbaa !20
  %64 = add nuw nsw i64 %41, 1
  %65 = load i64, ptr %29, align 8, !tbaa !114
  %66 = icmp slt i64 %64, %65
  br i1 %66, label %36, label %51, !llvm.loop !124
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !107
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %4 = load i64, ptr %3, align 8, !tbaa !105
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
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !114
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
  %39 = load ptr, ptr %33, align 8, !tbaa !110
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !111
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !123

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %60, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !121
  %55 = load i64, ptr %10, align 8, !tbaa !75
  %56 = load i64, ptr %34, align 8, !tbaa !77
  %57 = icmp eq i64 %55, %56
  br i1 %57, label %58, label %60

58:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %59 = load i64, ptr %10, align 8, !tbaa !75
  br label %60

60:                                               ; preds = %52, %58
  %61 = phi i64 [ %59, %58 ], [ %55, %52 ]
  %62 = load ptr, ptr %35, align 8, !tbaa !76
  %63 = add nsw i64 %61, 1
  store i64 %63, ptr %10, align 8, !tbaa !75
  %64 = getelementptr inbounds i64, ptr %62, i64 %61
  store i64 %54, ptr %64, align 8, !tbaa !20
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !114
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !125
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %1, ptr %4, align 8, !tbaa !101
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !105
  %6 = load i64, ptr %0, align 8, !tbaa !75
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %11

10:                                               ; preds = %11, %2
  ret ptr %3

11:                                               ; preds = %8, %11
  %12 = phi i64 [ 0, %8 ], [ %19, %11 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !76
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !20
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !75
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !126
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store i64 %2, ptr %5, align 8, !tbaa !101
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 56
  store i64 1, ptr %6, align 8, !tbaa !105
  %7 = load i64, ptr %1, align 8, !tbaa !75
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
  %16 = load ptr, ptr %10, align 8, !tbaa !76
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !20
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !71
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !71
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !20
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !20
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !76
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load i64, ptr %30, align 8, !tbaa !75
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !77
  %37 = icmp eq i64 %34, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %30)
  %39 = load i64, ptr %30, align 8, !tbaa !75
  br label %40

40:                                               ; preds = %28, %38
  %41 = phi i64 [ %39, %38 ], [ %34, %28 ]
  %42 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !76
  %44 = add nsw i64 %41, 1
  store i64 %44, ptr %30, align 8, !tbaa !75
  %45 = getelementptr inbounds i64, ptr %43, i64 %41
  store i64 %33, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %15, 1
  %47 = load i64, ptr %1, align 8, !tbaa !75
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %14, label %13, !llvm.loop !127
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !71
  %9 = icmp ne i64 %8, 0
  %10 = zext i1 %9 to i64
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i64 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 48
  store i64 %4, ptr %14, align 8, !tbaa !101
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 56
  store i64 %12, ptr %15, align 8, !tbaa !105
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !114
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
  %26 = load ptr, ptr %20, align 8, !tbaa !110
  br label %27

27:                                               ; preds = %33, %22
  %28 = phi i64 [ %24, %22 ], [ %34, %33 ]
  %29 = getelementptr inbounds %struct.Entry, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8, !tbaa !111
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %27
  %34 = add i64 %28, 1
  %35 = icmp eq i64 %34, %23
  br i1 %35, label %38, label %27, !llvm.loop !123

36:                                               ; preds = %27
  %37 = icmp sgt i64 %28, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %39, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load i64, ptr %29, align 8, !tbaa !113
  %41 = load ptr, ptr %21, align 8, !tbaa !76
  %42 = add nuw nsw i64 %25, 1
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %25
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %28, 1
  %47 = load i64, ptr %16, align 8, !tbaa !114
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %22, label %38, !llvm.loop !128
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
  %15 = load i64, ptr %14, align 8, !tbaa !101
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %17 = load i64, ptr %16, align 8, !tbaa !105
  %18 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 48
  store i64 %15, ptr %19, align 8, !tbaa !101
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 56
  store i64 %17, ptr %20, align 8, !tbaa !105
  %21 = load i64, ptr %13, align 8, !tbaa !75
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
  %31 = load ptr, ptr %26, align 8, !tbaa !76
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %30
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load ptr, ptr %27, align 8, !tbaa !110
  %35 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %33)
  %36 = getelementptr inbounds %struct.Entry, ptr %34, i64 %35
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !121
  %39 = tail call ptr @rt_map_place(ptr noundef nonnull %18, i64 noundef %33)
  store i64 %38, ptr %39, align 8, !tbaa !20
  %40 = add nuw nsw i64 %30, 1
  %41 = load i64, ptr %13, align 8, !tbaa !75
  %42 = icmp slt i64 %40, %41
  %43 = icmp slt i64 %40, %3
  %44 = and i1 %43, %42
  br i1 %44, label %29, label %28, !llvm.loop !129
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #64
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !71
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %6, align 8, !tbaa !20
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.8)
  ret ptr %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #13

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
  br i1 %24, label %11, label %26, !llvm.loop !130

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = load i64, ptr %0, align 8, !tbaa !75
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !77
  %32 = icmp eq i64 %29, %31
  br i1 %32, label %33, label %35

33:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %34 = load i64, ptr %0, align 8, !tbaa !75
  br label %35

35:                                               ; preds = %28, %33
  %36 = phi i64 [ %34, %33 ], [ %29, %28 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !76
  %39 = add nsw i64 %36, 1
  store i64 %39, ptr %0, align 8, !tbaa !75
  %40 = getelementptr inbounds i64, ptr %38, i64 %36
  store i64 ptrtoint (ptr @.str.138 to i64), ptr %40, align 8, !tbaa !20
  br label %608

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.139) #64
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
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.139) #64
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
  %74 = load i64, ptr %0, align 8, !tbaa !75
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !77
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %79 = load i64, ptr %0, align 8, !tbaa !75
  br label %80

80:                                               ; preds = %70, %78
  %81 = phi i64 [ %79, %78 ], [ %74, %70 ]
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !76
  %84 = add nsw i64 %81, 1
  store i64 %84, ptr %0, align 8, !tbaa !75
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
  br i1 %112, label %113, label %99, !llvm.loop !131

113:                                              ; preds = %99
  %114 = or <16 x i1> %110, %109
  %115 = bitcast <16 x i1> %114 to i16
  %116 = icmp ne i16 %115, 0
  %117 = icmp eq i64 %96, %90
  br i1 %117, label %143, label %118

118:                                              ; preds = %113
  %119 = icmp eq i64 %95, 0
  br i1 %119, label %140, label %120, !prof !132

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
  br i1 %135, label %136, label %127, !llvm.loop !133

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
  br i1 %157, label %143, label %149, !llvm.loop !134

158:                                              ; preds = %143
  %159 = load i64, ptr %0, align 8, !tbaa !75
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %161 = load i64, ptr %160, align 8, !tbaa !77
  %162 = icmp eq i64 %159, %161
  br i1 %162, label %163, label %165

163:                                              ; preds = %158
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %164 = load i64, ptr %0, align 8, !tbaa !75
  br label %165

165:                                              ; preds = %158, %163
  %166 = phi i64 [ %164, %163 ], [ %159, %158 ]
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !76
  %169 = add nsw i64 %166, 1
  store i64 %169, ptr %0, align 8, !tbaa !75
  %170 = getelementptr inbounds i64, ptr %168, i64 %166
  store i64 ptrtoint (ptr @.str.140 to i64), ptr %170, align 8, !tbaa !20
  br label %608

171:                                              ; preds = %143
  %172 = add nsw i32 %87, 1
  store i32 %172, ptr @model_depth, align 4, !tbaa !6
  %173 = sext i32 %87 to i64
  %174 = getelementptr inbounds i64, ptr @model_stack, i64 %173
  store i64 %1, ptr %174, align 8, !tbaa !20
  %175 = load i64, ptr %0, align 8, !tbaa !75
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %177 = load i64, ptr %176, align 8, !tbaa !77
  %178 = icmp eq i64 %175, %177
  br i1 %178, label %179, label %181

179:                                              ; preds = %171
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %180 = load i64, ptr %0, align 8, !tbaa !75
  br label %181

181:                                              ; preds = %171, %179
  %182 = phi i64 [ %180, %179 ], [ %175, %171 ]
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !76
  %185 = add nsw i64 %182, 1
  store i64 %185, ptr %0, align 8, !tbaa !75
  %186 = getelementptr inbounds i64, ptr %184, i64 %182
  store i64 ptrtoint (ptr @.str.141 to i64), ptr %186, align 8, !tbaa !20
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
  %195 = load i64, ptr %0, align 8, !tbaa !75
  %196 = load i64, ptr %176, align 8, !tbaa !77
  %197 = icmp eq i64 %195, %196
  br i1 %197, label %198, label %200

198:                                              ; preds = %194
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %199 = load i64, ptr %0, align 8, !tbaa !75
  br label %200

200:                                              ; preds = %194, %198
  %201 = phi i64 [ %199, %198 ], [ %195, %194 ]
  %202 = load ptr, ptr %183, align 8, !tbaa !76
  %203 = add nsw i64 %201, 1
  store i64 %203, ptr %0, align 8, !tbaa !75
  %204 = getelementptr inbounds i64, ptr %202, i64 %201
  store i64 ptrtoint (ptr @.str.43 to i64), ptr %204, align 8, !tbaa !20
  %205 = load i32, ptr @model_depth, align 4, !tbaa !6
  %206 = add nsw i32 %205, -1
  store i32 %206, ptr @model_depth, align 4, !tbaa !6
  br label %608

207:                                              ; preds = %190
  %208 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %191, i32 noundef 9) #64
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
  br label %210, !llvm.loop !135

215:                                              ; preds = %210, %210, %210
  %216 = icmp eq i64 %192, 0
  br i1 %216, label %228, label %217

217:                                              ; preds = %215
  %218 = load i64, ptr %0, align 8, !tbaa !75
  %219 = load i64, ptr %176, align 8, !tbaa !77
  %220 = icmp eq i64 %218, %219
  br i1 %220, label %221, label %223

221:                                              ; preds = %217
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %222 = load i64, ptr %0, align 8, !tbaa !75
  br label %223

223:                                              ; preds = %217, %221
  %224 = phi i64 [ %222, %221 ], [ %218, %217 ]
  %225 = load ptr, ptr %183, align 8, !tbaa !76
  %226 = add nsw i64 %224, 1
  store i64 %226, ptr %0, align 8, !tbaa !75
  %227 = getelementptr inbounds i64, ptr %225, i64 %224
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %227, align 8, !tbaa !20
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
  %236 = load i64, ptr %0, align 8, !tbaa !75
  %237 = load i64, ptr %176, align 8, !tbaa !77
  %238 = icmp eq i64 %236, %237
  br i1 %238, label %239, label %241

239:                                              ; preds = %228
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %240 = load i64, ptr %0, align 8, !tbaa !75
  br label %241

241:                                              ; preds = %228, %239
  %242 = phi i64 [ %240, %239 ], [ %236, %228 ]
  %243 = load ptr, ptr %183, align 8, !tbaa !76
  %244 = add nsw i64 %242, 1
  store i64 %244, ptr %0, align 8, !tbaa !75
  %245 = getelementptr inbounds i64, ptr %243, i64 %242
  store i64 %235, ptr %245, align 8, !tbaa !20
  %246 = load i64, ptr %0, align 8, !tbaa !75
  %247 = load i64, ptr %176, align 8, !tbaa !77
  %248 = icmp eq i64 %246, %247
  br i1 %248, label %249, label %252

249:                                              ; preds = %241
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %250 = load i64, ptr %0, align 8, !tbaa !75
  %251 = load ptr, ptr %183, align 8, !tbaa !76
  br label %252

252:                                              ; preds = %241, %249
  %253 = phi ptr [ %251, %249 ], [ %243, %241 ]
  %254 = phi i64 [ %250, %249 ], [ %246, %241 ]
  %255 = add nsw i64 %254, 1
  store i64 %255, ptr %0, align 8, !tbaa !75
  %256 = getelementptr inbounds i64, ptr %253, i64 %254
  store i64 ptrtoint (ptr @.str.134 to i64), ptr %256, align 8, !tbaa !20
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
  br label %190, !llvm.loop !136

272:                                              ; preds = %3
  %273 = inttoptr i64 %1 to ptr
  %274 = load i64, ptr %0, align 8, !tbaa !75
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %276 = load i64, ptr %275, align 8, !tbaa !77
  %277 = icmp eq i64 %274, %276
  br i1 %277, label %278, label %280

278:                                              ; preds = %272
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %279 = load i64, ptr %0, align 8, !tbaa !75
  br label %280

280:                                              ; preds = %272, %278
  %281 = phi i64 [ %279, %278 ], [ %274, %272 ]
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !76
  %284 = add nsw i64 %281, 1
  store i64 %284, ptr %0, align 8, !tbaa !75
  %285 = getelementptr inbounds i64, ptr %283, i64 %281
  store i64 ptrtoint (ptr @.str.131 to i64), ptr %285, align 8, !tbaa !20
  %286 = load i64, ptr %273, align 8, !tbaa !75
  %287 = icmp sgt i64 %286, 0
  br i1 %287, label %288, label %295

288:                                              ; preds = %280
  %289 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %290 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %291 = load ptr, ptr %289, align 8, !tbaa !76
  %292 = load i64, ptr %291, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %292, ptr noundef nonnull %290)
  %293 = load i64, ptr %273, align 8, !tbaa !75
  %294 = icmp sgt i64 %293, 1
  br i1 %294, label %306, label %295

295:                                              ; preds = %313, %288, %280
  %296 = load i64, ptr %0, align 8, !tbaa !75
  %297 = load i64, ptr %275, align 8, !tbaa !77
  %298 = icmp eq i64 %296, %297
  br i1 %298, label %299, label %301

299:                                              ; preds = %295
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %300 = load i64, ptr %0, align 8, !tbaa !75
  br label %301

301:                                              ; preds = %295, %299
  %302 = phi i64 [ %300, %299 ], [ %296, %295 ]
  %303 = load ptr, ptr %282, align 8, !tbaa !76
  %304 = add nsw i64 %302, 1
  store i64 %304, ptr %0, align 8, !tbaa !75
  %305 = getelementptr inbounds i64, ptr %303, i64 %302
  store i64 ptrtoint (ptr @.str.132 to i64), ptr %305, align 8, !tbaa !20
  br label %608

306:                                              ; preds = %288, %313
  %307 = phi i64 [ %321, %313 ], [ 1, %288 ]
  %308 = load i64, ptr %0, align 8, !tbaa !75
  %309 = load i64, ptr %275, align 8, !tbaa !77
  %310 = icmp eq i64 %308, %309
  br i1 %310, label %311, label %313

311:                                              ; preds = %306
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %312 = load i64, ptr %0, align 8, !tbaa !75
  br label %313

313:                                              ; preds = %311, %306
  %314 = phi i64 [ %312, %311 ], [ %308, %306 ]
  %315 = load ptr, ptr %282, align 8, !tbaa !76
  %316 = add nsw i64 %314, 1
  store i64 %316, ptr %0, align 8, !tbaa !75
  %317 = getelementptr inbounds i64, ptr %315, i64 %314
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %317, align 8, !tbaa !20
  %318 = load ptr, ptr %289, align 8, !tbaa !76
  %319 = getelementptr inbounds nuw i64, ptr %318, i64 %307
  %320 = load i64, ptr %319, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %320, ptr noundef nonnull %290)
  %321 = add nuw nsw i64 %307, 1
  %322 = load i64, ptr %273, align 8, !tbaa !75
  %323 = icmp slt i64 %321, %322
  br i1 %323, label %306, label %295, !llvm.loop !137

324:                                              ; preds = %3
  %325 = inttoptr i64 %1 to ptr
  %326 = load i64, ptr %0, align 8, !tbaa !75
  %327 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %328 = load i64, ptr %327, align 8, !tbaa !77
  %329 = icmp eq i64 %326, %328
  br i1 %329, label %330, label %332

330:                                              ; preds = %324
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %331 = load i64, ptr %0, align 8, !tbaa !75
  br label %332

332:                                              ; preds = %324, %330
  %333 = phi i64 [ %331, %330 ], [ %326, %324 ]
  %334 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !76
  %336 = add nsw i64 %333, 1
  store i64 %336, ptr %0, align 8, !tbaa !75
  %337 = getelementptr inbounds i64, ptr %335, i64 %333
  store i64 ptrtoint (ptr @.str.133 to i64), ptr %337, align 8, !tbaa !20
  %338 = getelementptr inbounds nuw i8, ptr %325, i64 8
  %339 = load i64, ptr %338, align 8, !tbaa !114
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
  %348 = load ptr, ptr %342, align 8, !tbaa !110
  br label %349

349:                                              ; preds = %355, %344
  %350 = phi i64 [ %346, %344 ], [ %356, %355 ]
  %351 = getelementptr inbounds %struct.Entry, ptr %348, i64 %350
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 16
  %353 = load i64, ptr %352, align 8, !tbaa !111
  %354 = icmp eq i64 %353, 0
  br i1 %354, label %355, label %358

355:                                              ; preds = %349
  %356 = add i64 %350, 1
  %357 = icmp eq i64 %356, %345
  br i1 %357, label %360, label %349, !llvm.loop !123

358:                                              ; preds = %349
  %359 = icmp sgt i64 %350, -1
  br i1 %359, label %371, label %360

360:                                              ; preds = %358, %461, %355, %332
  %361 = load i64, ptr %0, align 8, !tbaa !75
  %362 = load i64, ptr %327, align 8, !tbaa !77
  %363 = icmp eq i64 %361, %362
  br i1 %363, label %364, label %366

364:                                              ; preds = %360
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %365 = load i64, ptr %0, align 8, !tbaa !75
  br label %366

366:                                              ; preds = %360, %364
  %367 = phi i64 [ %365, %364 ], [ %361, %360 ]
  %368 = load ptr, ptr %334, align 8, !tbaa !76
  %369 = add nsw i64 %367, 1
  store i64 %369, ptr %0, align 8, !tbaa !75
  %370 = getelementptr inbounds i64, ptr %368, i64 %367
  store i64 ptrtoint (ptr @.str.135 to i64), ptr %370, align 8, !tbaa !20
  br label %608

371:                                              ; preds = %358
  br i1 %347, label %385, label %372

372:                                              ; preds = %371
  %373 = load i64, ptr %0, align 8, !tbaa !75
  %374 = load i64, ptr %327, align 8, !tbaa !77
  %375 = icmp eq i64 %373, %374
  br i1 %375, label %376, label %379

376:                                              ; preds = %372
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %377 = load i64, ptr %0, align 8, !tbaa !75
  %378 = load ptr, ptr %342, align 8, !tbaa !110
  br label %379

379:                                              ; preds = %372, %376
  %380 = phi ptr [ %378, %376 ], [ %348, %372 ]
  %381 = phi i64 [ %377, %376 ], [ %373, %372 ]
  %382 = load ptr, ptr %334, align 8, !tbaa !76
  %383 = add nsw i64 %381, 1
  store i64 %383, ptr %0, align 8, !tbaa !75
  %384 = getelementptr inbounds i64, ptr %382, i64 %381
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %384, align 8, !tbaa !20
  br label %385

385:                                              ; preds = %379, %371
  %386 = phi ptr [ %380, %379 ], [ %348, %371 ]
  %387 = getelementptr inbounds nuw %struct.Entry, ptr %386, i64 %350
  %388 = load i64, ptr %387, align 8, !tbaa !113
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
  br i1 %412, label %398, label %425, !llvm.loop !138

414:                                              ; preds = %398
  %415 = load i64, ptr %0, align 8, !tbaa !75
  %416 = load i64, ptr %327, align 8, !tbaa !77
  %417 = icmp eq i64 %415, %416
  br i1 %417, label %418, label %420

418:                                              ; preds = %414
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %419 = load i64, ptr %0, align 8, !tbaa !75
  br label %420

420:                                              ; preds = %414, %418
  %421 = phi i64 [ %419, %418 ], [ %415, %414 ]
  %422 = load ptr, ptr %334, align 8, !tbaa !76
  %423 = add nsw i64 %421, 1
  store i64 %423, ptr %0, align 8, !tbaa !75
  %424 = getelementptr inbounds i64, ptr %422, i64 %421
  store i64 %388, ptr %424, align 8, !tbaa !20
  br label %426

425:                                              ; preds = %402, %391, %385
  tail call fastcc void @show(ptr noundef %0, i64 noundef %388, ptr noundef nonnull %343)
  br label %426

426:                                              ; preds = %425, %420
  %427 = load i64, ptr %0, align 8, !tbaa !75
  %428 = load i64, ptr %327, align 8, !tbaa !77
  %429 = icmp eq i64 %427, %428
  br i1 %429, label %430, label %432

430:                                              ; preds = %426
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %431 = load i64, ptr %0, align 8, !tbaa !75
  br label %432

432:                                              ; preds = %426, %430
  %433 = phi i64 [ %431, %430 ], [ %427, %426 ]
  %434 = load ptr, ptr %334, align 8, !tbaa !76
  %435 = add nsw i64 %433, 1
  store i64 %435, ptr %0, align 8, !tbaa !75
  %436 = getelementptr inbounds i64, ptr %434, i64 %433
  store i64 ptrtoint (ptr @.str.134 to i64), ptr %436, align 8, !tbaa !20
  %437 = load ptr, ptr %342, align 8, !tbaa !110
  %438 = getelementptr inbounds nuw %struct.Entry, ptr %437, i64 %350
  %439 = getelementptr inbounds nuw i8, ptr %438, i64 8
  %440 = load i64, ptr %439, align 8, !tbaa !121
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
  %464 = load i64, ptr %338, align 8, !tbaa !114
  %465 = icmp slt i64 %463, %464
  br i1 %465, label %344, label %360, !llvm.loop !139

466:                                              ; preds = %3
  %467 = load i64, ptr %0, align 8, !tbaa !75
  %468 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %469 = load i64, ptr %468, align 8, !tbaa !77
  %470 = icmp eq i64 %467, %469
  br i1 %470, label %471, label %473

471:                                              ; preds = %466
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %472 = load i64, ptr %0, align 8, !tbaa !75
  br label %473

473:                                              ; preds = %466, %471
  %474 = phi i64 [ %472, %471 ], [ %467, %466 ]
  %475 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %476 = load ptr, ptr %475, align 8, !tbaa !76
  %477 = add nsw i64 %474, 1
  store i64 %477, ptr %0, align 8, !tbaa !75
  %478 = getelementptr inbounds i64, ptr %476, i64 %474
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %478, align 8, !tbaa !20
  %479 = load i64, ptr %0, align 8, !tbaa !75
  %480 = load i64, ptr %468, align 8, !tbaa !77
  %481 = icmp eq i64 %479, %480
  br i1 %481, label %482, label %485

482:                                              ; preds = %473
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %483 = load i64, ptr %0, align 8, !tbaa !75
  %484 = load ptr, ptr %475, align 8, !tbaa !76
  br label %485

485:                                              ; preds = %473, %482
  %486 = phi ptr [ %484, %482 ], [ %476, %473 ]
  %487 = phi i64 [ %483, %482 ], [ %479, %473 ]
  %488 = add nsw i64 %487, 1
  store i64 %488, ptr %0, align 8, !tbaa !75
  %489 = getelementptr inbounds i64, ptr %486, i64 %487
  store i64 %1, ptr %489, align 8, !tbaa !20
  %490 = load i64, ptr %0, align 8, !tbaa !75
  %491 = load i64, ptr %468, align 8, !tbaa !77
  %492 = icmp eq i64 %490, %491
  br i1 %492, label %493, label %496

493:                                              ; preds = %485
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %494 = load i64, ptr %0, align 8, !tbaa !75
  %495 = load ptr, ptr %475, align 8, !tbaa !76
  br label %496

496:                                              ; preds = %485, %493
  %497 = phi ptr [ %495, %493 ], [ %486, %485 ]
  %498 = phi i64 [ %494, %493 ], [ %490, %485 ]
  %499 = add nsw i64 %498, 1
  store i64 %499, ptr %0, align 8, !tbaa !75
  %500 = getelementptr inbounds i64, ptr %497, i64 %498
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %500, align 8, !tbaa !20
  br label %608

501:                                              ; preds = %3
  %502 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %502)
  %503 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #64
  %504 = add i64 %503, 1
  %505 = call fastcc ptr @rt_alloc(i64 noundef %504, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %505, ptr nonnull readonly align 1 %6, i64 %503, i1 false)
  %506 = getelementptr inbounds nuw i8, ptr %505, i64 %503
  store i8 0, ptr %506, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  %507 = ptrtoint ptr %505 to i64
  %508 = load i64, ptr %0, align 8, !tbaa !75
  %509 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %510 = load i64, ptr %509, align 8, !tbaa !77
  %511 = icmp eq i64 %508, %510
  br i1 %511, label %512, label %514

512:                                              ; preds = %501
  call fastcc void @grow(ptr noundef nonnull %0)
  %513 = load i64, ptr %0, align 8, !tbaa !75
  br label %514

514:                                              ; preds = %501, %512
  %515 = phi i64 [ %513, %512 ], [ %508, %501 ]
  %516 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %517 = load ptr, ptr %516, align 8, !tbaa !76
  %518 = add nsw i64 %515, 1
  store i64 %518, ptr %0, align 8, !tbaa !75
  %519 = getelementptr inbounds i64, ptr %517, i64 %515
  store i64 %507, ptr %519, align 8, !tbaa !20
  br label %608

520:                                              ; preds = %3
  %521 = icmp eq i64 %1, 0
  %522 = select i1 %521, i64 ptrtoint (ptr @.str.137 to i64), i64 ptrtoint (ptr @.str.136 to i64)
  %523 = load i64, ptr %0, align 8, !tbaa !75
  %524 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %525 = load i64, ptr %524, align 8, !tbaa !77
  %526 = icmp eq i64 %523, %525
  br i1 %526, label %527, label %529

527:                                              ; preds = %520
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %528 = load i64, ptr %0, align 8, !tbaa !75
  br label %529

529:                                              ; preds = %520, %527
  %530 = phi i64 [ %528, %527 ], [ %523, %520 ]
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %532 = load ptr, ptr %531, align 8, !tbaa !76
  %533 = add nsw i64 %530, 1
  store i64 %533, ptr %0, align 8, !tbaa !75
  %534 = getelementptr inbounds i64, ptr %532, i64 %530
  store i64 %522, ptr %534, align 8, !tbaa !20
  br label %608

535:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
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
  br i1 %548, label %549, label %537, !llvm.loop !49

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
  br i1 %575, label %576, label %562, !llvm.loop !140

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
  br i1 %589, label %590, label %581, !llvm.loop !141

590:                                              ; preds = %581, %576, %552
  %591 = phi i64 [ %554, %552 ], [ %560, %576 ], [ %587, %581 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  %592 = add i64 %591, 1
  %593 = tail call fastcc ptr @rt_alloc(i64 noundef %592, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %593, ptr nonnull readonly align 4 %5, i64 %591, i1 false)
  %594 = getelementptr inbounds nuw i8, ptr %593, i64 %591
  store i8 0, ptr %594, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  %595 = ptrtoint ptr %593 to i64
  %596 = load i64, ptr %0, align 8, !tbaa !75
  %597 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %598 = load i64, ptr %597, align 8, !tbaa !77
  %599 = icmp eq i64 %596, %598
  br i1 %599, label %600, label %602

600:                                              ; preds = %590
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %601 = load i64, ptr %0, align 8, !tbaa !75
  br label %602

602:                                              ; preds = %590, %600
  %603 = phi i64 [ %601, %600 ], [ %596, %590 ]
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %605 = load ptr, ptr %604, align 8, !tbaa !76
  %606 = add nsw i64 %603, 1
  store i64 %606, ptr %0, align 8, !tbaa !75
  %607 = getelementptr inbounds i64, ptr %605, i64 %603
  store i64 %595, ptr %607, align 8, !tbaa !20
  br label %608

608:                                              ; preds = %200, %165, %35, %301, %496, %529, %602, %514, %366
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !75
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
  store i64 1, ptr %14, align 8, !tbaa !71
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
  store ptr %19, ptr %22, align 8, !tbaa !74
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  %27 = load i64, ptr %0, align 8, !tbaa !75
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %32

31:                                               ; preds = %32, %23
  ret ptr %9

32:                                               ; preds = %29, %32
  %33 = phi i64 [ 0, %29 ], [ %37, %32 ]
  %34 = load ptr, ptr %30, align 8, !tbaa !76
  %35 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !75
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !142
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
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
  br i1 %17, label %18, label %6, !llvm.loop !49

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
  br i1 %44, label %45, label %31, !llvm.loop !143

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
  br i1 %58, label %59, label %50, !llvm.loop !144

59:                                               ; preds = %50, %45, %21
  %60 = phi i64 [ %23, %21 ], [ %29, %45 ], [ %56, %50 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 %60
  store i8 0, ptr %61, align 1, !tbaa !19
  %62 = load ptr, ptr @stdout, align 8, !tbaa !17
  %63 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %62)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @stdout, align 8, !tbaa !17
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #27 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.20, i32 noundef 0) #60
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #61
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #28 {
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
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #29 {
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
  %3 = tail call noalias dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #67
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
  %20 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %19) #66
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %18, %15
  %23 = phi i64 [ %19, %18 ], [ %10, %15 ]
  %24 = phi ptr [ %20, %18 ], [ %11, %15 ]
  %25 = trunc i32 %14 to i8
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 %12
  store i8 %25, ptr %26, align 1, !tbaa !19
  br label %9, !llvm.loop !145

27:                                               ; preds = %18, %2
  tail call fastcc void @out_of_memory() #60
  unreachable

28:                                               ; preds = %9, %9
  %29 = icmp eq i32 %14, -1
  %30 = icmp eq i64 %12, 0
  %31 = and i1 %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @rt_fail(ptr noundef nonnull @.str.21, i32 noundef %1) #60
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
  tail call void @free(ptr noundef nonnull %11) #47
  ret ptr %44
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #32

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %18, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %6 = tail call ptr @__errno_location() #65
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10) #47
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %18, label %10

10:                                               ; preds = %4
  %11 = load i32, ptr %6, align 4, !tbaa !6
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %10
  %14 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.9) #64
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %4, %10, %13
  %19 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.22)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  br label %4

20:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  %3 = call i32 @stat(ptr noundef %0, ptr noundef nonnull %2) #47
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %7 = load i32, ptr %6, align 8, !tbaa !146
  %8 = and i32 %7, 61440
  %9 = icmp eq i32 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.23)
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  ret i64 %18
}

; Function Attrs: nofree nounwind
declare noundef i32 @stat(ptr noundef readonly captures(none), ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.23)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.24, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #67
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #66
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !149

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #60
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.25, i64 3)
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
  tail call void @free(ptr noundef nonnull %13) #47
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #64
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.26)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #60
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !71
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
  store i64 1, ptr %15, align 8, !tbaa !71
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !20
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = load i64, ptr %14, align 8, !tbaa !75
  %19 = load i64, ptr %16, align 8, !tbaa !77
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %12
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %22 = load i64, ptr %14, align 8, !tbaa !75
  br label %23

23:                                               ; preds = %12, %21
  %24 = phi i64 [ %22, %21 ], [ %18, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %26

26:                                               ; preds = %41, %23
  %27 = phi i64 [ %24, %23 ], [ %42, %41 ]
  %28 = phi ptr [ %17, %23 ], [ %37, %41 ]
  %29 = ptrtoint ptr %28 to i64
  %30 = load ptr, ptr %25, align 8, !tbaa !76
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %14, align 8, !tbaa !75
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
  %38 = load i64, ptr %14, align 8, !tbaa !75
  %39 = load i64, ptr %16, align 8, !tbaa !77
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !150

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !75
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !15
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !75
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !20
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %99, label %56, !llvm.loop !151

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %99, label %58, !llvm.loop !151

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !75
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.27)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #60
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store <2 x i64> splat (i64 1), ptr %65, align 8, !tbaa !20
  %66 = load i64, ptr %13, align 8, !tbaa !75
  %67 = icmp sgt i64 %66, 0
  br i1 %67, label %68, label %70

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %82

70:                                               ; preds = %93, %63
  %71 = ptrtoint ptr %64 to i64
  %72 = load i64, ptr %5, align 8, !tbaa !75
  %73 = load i64, ptr %7, align 8, !tbaa !77
  %74 = icmp eq i64 %72, %73
  br i1 %74, label %75, label %77

75:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %76 = load i64, ptr %5, align 8, !tbaa !75
  br label %77

77:                                               ; preds = %70, %75
  %78 = phi i64 [ %76, %75 ], [ %72, %70 ]
  %79 = load ptr, ptr %11, align 8, !tbaa !76
  %80 = add nsw i64 %78, 1
  store i64 %80, ptr %5, align 8, !tbaa !75
  %81 = getelementptr inbounds i64, ptr %79, i64 %78
  store i64 %71, ptr %81, align 8, !tbaa !20
  br label %99

82:                                               ; preds = %68, %93
  %83 = phi i64 [ 0, %68 ], [ %96, %93 ]
  %84 = load ptr, ptr %69, align 8, !tbaa !76
  %85 = getelementptr inbounds nuw i64, ptr %84, i64 %83
  %86 = load i64, ptr %85, align 8, !tbaa !20
  %87 = load i64, ptr %14, align 8, !tbaa !75
  %88 = icmp slt i64 %83, %87
  br i1 %88, label %89, label %93

89:                                               ; preds = %82
  %90 = load ptr, ptr %25, align 8, !tbaa !76
  %91 = getelementptr inbounds nuw i64, ptr %90, i64 %83
  %92 = load i64, ptr %91, align 8, !tbaa !20
  br label %93

93:                                               ; preds = %82, %89
  %94 = phi i64 [ %92, %89 ], [ ptrtoint (ptr @.str.8 to i64), %82 ]
  %95 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %86)
  store i64 %94, ptr %95, align 8, !tbaa !20
  %96 = add nuw nsw i64 %83, 1
  %97 = load i64, ptr %13, align 8, !tbaa !75
  %98 = icmp slt i64 %96, %97
  br i1 %98, label %82, label %70, !llvm.loop !152

99:                                               ; preds = %56, %51, %77
  %100 = phi ptr [ %13, %77 ], [ %13, %51 ], [ %14, %56 ]
  %101 = load i8, ptr %48, align 1, !tbaa !19
  %102 = icmp eq i8 %101, 0
  br i1 %102, label %103, label %12

103:                                              ; preds = %99, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.142) #64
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
  br label %25, !llvm.loop !153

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
  br i1 %48, label %40, label %49, !llvm.loop !154

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.142) #64
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %8 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #60
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 1
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.23)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.24, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #60
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !71
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %12 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %38, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 16
  br label %19

16:                                               ; preds = %31
  %17 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %38, label %19, !llvm.loop !155

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = zext i8 %24 to i64
  %26 = load i64, ptr %9, align 8, !tbaa !75
  %27 = load i64, ptr %11, align 8, !tbaa !77
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %21
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %30 = load i64, ptr %9, align 8, !tbaa !75
  br label %31

31:                                               ; preds = %21, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %21 ]
  %33 = load ptr, ptr %15, align 8, !tbaa !76
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %9, align 8, !tbaa !75
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !156

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !75
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call noalias ptr @malloc(i64 noundef %5) #67
  %7 = icmp eq ptr %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %3
  %9 = icmp sgt i64 %4, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !76
  br label %18

13:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #60
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  tail call void @free(ptr noundef nonnull %6) #47
  br label %42

18:                                               ; preds = %10, %29
  %19 = phi i64 [ 0, %10 ], [ %32, %29 ]
  %20 = getelementptr inbounds nuw i64, ptr %12, i64 %19
  %21 = load i64, ptr %20, align 8, !tbaa !20
  %22 = icmp ugt i64 %21, 255
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  tail call void @free(ptr noundef nonnull %6) #47
  %24 = tail call ptr @rt_int_text(i64 noundef %21)
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.30, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #60
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !19
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !157

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !75
  %36 = tail call i64 @fwrite(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15)
  %37 = load i64, ptr %1, align 8, !tbaa !75
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6) #47
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #60
  unreachable

44:                                               ; preds = %34
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0) #47
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1) #47
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i32 noundef 511) #47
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !158
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %union.pthread_attr_t, align 8
  %5 = alloca i64, align 8
  %6 = load ptr, ptr @stack_base, align 8, !tbaa !15
  store ptr %0, ptr @test_name, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #47
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #47
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #47
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #47
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #60
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @read(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #47
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !160

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @close(i32 noundef %20) #47
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @close(i32 noundef %22) #47
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @pipe(ptr noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #27 {
  %2 = alloca %union.pthread_attr_t, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %5 = tail call i64 @pthread_self() #65
  %6 = call i32 @pthread_getattr_np(i64 noundef %5, ptr noundef nonnull %2) #47
  %7 = call i32 @pthread_attr_getstack(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #47
  %8 = call i32 @pthread_attr_destroy(ptr noundef nonnull %2) #47
  %9 = load ptr, ptr %3, align 8, !tbaa !22
  %10 = load i64, ptr %4, align 8, !tbaa !20
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  store ptr %11, ptr @stack_base, align 8, !tbaa !15
  br label %12

12:                                               ; preds = %12, %1
  %13 = phi i64 [ 0, %1 ], [ %21, %12 ]
  %14 = phi i64 [ 0, %1 ], [ %24, %12 ]
  %15 = shl nuw nsw i64 %14, 3
  %16 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %13
  %17 = load i16, ptr %16, align 2, !tbaa !23
  %18 = zext i16 %17 to i64
  %19 = icmp samesign ugt i64 %15, %18
  %20 = zext i1 %19 to i64
  %21 = add i64 %13, %20
  %22 = trunc i64 %21 to i8
  %23 = getelementptr inbounds nuw i8, ptr @class_of, i64 %14
  store i8 %22, ptr %23, align 1, !tbaa !19
  %24 = add nuw nsw i64 %14, 1
  %25 = icmp eq i64 %24, 1025
  br i1 %25, label %26, label %12, !llvm.loop !25

26:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  call void %0() #47
  %27 = load ptr, ptr @stdout, align 8, !tbaa !17
  %28 = call i64 @fwrite(ptr nonnull @.str.145, i64 8, i64 1, ptr %27)
  %29 = load ptr, ptr @test_name, align 8, !tbaa !15
  %30 = load ptr, ptr @stdout, align 8, !tbaa !17
  %31 = call i32 @fputs(ptr noundef %29, ptr noundef %30)
  %32 = load ptr, ptr @stdout, align 8, !tbaa !17
  %33 = call i32 @fputc(i32 10, ptr %32)
  %34 = load ptr, ptr @stdout, align 8, !tbaa !17
  %35 = call i32 @fflush(ptr noundef %34)
  %36 = load i64, ptr @passed, align 8, !tbaa !20
  %37 = add nsw i64 %36, 1
  store i64 %37, ptr @passed, align 8, !tbaa !20
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %39 = call i64 @write(i32 noundef %38, ptr noundef nonnull @.str.8, i64 noundef 1) #47
  %40 = icmp eq i64 %39, 1
  br i1 %40, label %42, label %41

41:                                               ; preds = %26
  call void @_Exit(i32 noundef 1) #63
  unreachable

42:                                               ; preds = %26, %42
  %43 = call i32 @pause() #47
  br label %42
}

; Function Attrs: nofree
declare noundef i64 @read(i32 noundef, ptr noundef captures(none), i64 noundef) local_unnamed_addr #34

declare i32 @close(i32 noundef) local_unnamed_addr #35

; Function Attrs: nofree nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #9 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #47
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.32, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #47
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %union.pthread_attr_t, align 8
  %6 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  store ptr %2, ptr %4, align 8, !tbaa !161
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !163
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !164
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store <2 x i32> <i32 1, i32 0>, ptr %12, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #47
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #47
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #47
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !163
  %19 = load ptr, ptr %10, align 8, !tbaa !164
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #47
  br label %25

21:                                               ; preds = %3
  %22 = load i64, ptr %6, align 8, !tbaa !20
  %23 = call i32 @pthread_join(i64 noundef %22, ptr noundef null) #47
  %24 = load i32, ptr %12, align 8, !tbaa !165
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !161
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !163
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !164
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #47
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !165
  ret ptr null
}

declare i32 @pthread_join(i64 noundef, ptr noundef) local_unnamed_addr #35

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
  store i64 1, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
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
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !158
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !15
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #64
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull readonly align 1 %36, i64 %37, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !19
  %41 = ptrtoint ptr %39 to i64
  %42 = load i64, ptr %8, align 8, !tbaa !75
  %43 = load i64, ptr %29, align 8, !tbaa !77
  %44 = icmp eq i64 %42, %43
  br i1 %44, label %45, label %47

45:                                               ; preds = %32
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %46 = load i64, ptr %8, align 8, !tbaa !75
  br label %47

47:                                               ; preds = %32, %45
  %48 = phi i64 [ %46, %45 ], [ %42, %32 ]
  %49 = load ptr, ptr %30, align 8, !tbaa !76
  %50 = add nsw i64 %48, 1
  store i64 %50, ptr %8, align 8, !tbaa !75
  %51 = getelementptr inbounds i64, ptr %49, i64 %48
  store i64 %41, ptr %51, align 8, !tbaa !20
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !6
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !166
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
  %7 = load i64, ptr %0, align 8, !tbaa !75
  %8 = shl i64 %7, 3
  %9 = add i64 %8, 8
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef true)
  %11 = load i64, ptr %0, align 8, !tbaa !75
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %35

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !76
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
  br i1 %30, label %31, label %19, !llvm.loop !167

31:                                               ; preds = %19
  %32 = icmp eq i64 %11, %18
  br i1 %32, label %35, label %33

33:                                               ; preds = %13, %31
  %34 = phi i64 [ 0, %13 ], [ %18, %31 ]
  br label %38

35:                                               ; preds = %38, %31, %3
  %36 = tail call i32 @fork() #47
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
  br i1 %45, label %35, label %38, !llvm.loop !168

46:                                               ; preds = %35
  %47 = icmp eq ptr %2, null
  br i1 %47, label %62, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %1, align 1, !tbaa !19
  %50 = icmp eq i8 %49, 0
  %51 = select i1 %50, ptr @.str.146, ptr %1
  %52 = load ptr, ptr @stdin, align 8, !tbaa !17
  %53 = tail call ptr @freopen(ptr noundef nonnull %51, ptr noundef nonnull @.str.23, ptr noundef %52) #47
  %54 = icmp eq ptr %53, null
  br i1 %54, label %59, label %55

55:                                               ; preds = %48
  %56 = load ptr, ptr @stdout, align 8, !tbaa !17
  %57 = tail call ptr @freopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.28, ptr noundef %56) #47
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55, %48
  tail call void @_exit(i32 noundef 127) #61
  unreachable

60:                                               ; preds = %55
  %61 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #47
  br label %62

62:                                               ; preds = %46, %60
  %63 = load ptr, ptr %10, align 8, !tbaa !15
  %64 = tail call i32 @execvp(ptr noundef %63, ptr noundef nonnull %10) #47
  tail call void @_exit(i32 noundef 127) #61
  unreachable

65:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %66 = icmp slt i32 %36, 0
  br i1 %66, label %80, label %67

67:                                               ; preds = %65
  %68 = call i32 @waitpid(i32 noundef %36, ptr noundef nonnull %4, i32 noundef 0) #47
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #47
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #47
  %6 = load i64, ptr %1, align 8, !tbaa !169
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !170
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #47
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
declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #33

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.33, i32 noundef %2) #60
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #47
  %17 = load i64, ptr %5, align 8, !tbaa !169
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !170
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #47
  %46 = load i64, ptr %4, align 8, !tbaa !169
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !170
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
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
  br i1 %62, label %63, label %41, !llvm.loop !171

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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #47
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #47
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !170
  %8 = load <2 x i32>, ptr %5, align 16, !tbaa !6
  %9 = add nsw <2 x i32> %8, <i32 1, i32 1900>
  %10 = shufflevector <2 x i32> %9, <2 x i32> poison, <2 x i32> <i32 1, i32 0>
  %11 = sext <2 x i32> %10 to <2 x i64>
  %12 = load <4 x i32>, ptr %2, align 16, !tbaa !6
  %13 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store ptr %14, ptr %15, align 8, !tbaa !74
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #47
  ret ptr %13
}

; Function Attrs: nounwind
declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.34, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #47, !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sqrt(double noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.35, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #37 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #47, !tbaa !6
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #36

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @exp(double noundef %0) #47, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @exp(double noundef) local_unnamed_addr #36

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @sin(double noundef %0) #47, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sin(double noundef) local_unnamed_addr #36

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @cos(double noundef %0) #47, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #36

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #37 {
  %2 = tail call double @tan(double noundef %0) #47, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @tan(double noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal i64 @rt_round(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.round.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.147)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #11

; Function Attrs: nounwind uwtable
define internal i64 @rt_floor(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.floor.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.147)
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.147)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: minsize nounwind uwtable
define internal void @rt_models(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #38 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %4 = add i64 %3, 1
  %5 = tail call noalias ptr @malloc(i64 noundef %4) #67
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #60
  unreachable

8:                                                ; preds = %2
  %9 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %0) #47
  store ptr %1, ptr @set_default, align 8, !tbaa !22
  %10 = load ptr, ptr @shapes, align 8
  %11 = load i64, ptr @shape_count, align 8
  br label %12

12:                                               ; preds = %52, %8
  %13 = phi i64 [ %11, %8 ], [ %43, %52 ]
  %14 = phi ptr [ %10, %8 ], [ %28, %52 ]
  %15 = phi ptr [ %5, %8 ], [ %53, %52 ]
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %68, label %18

18:                                               ; preds = %12
  %19 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 10) #64
  store i8 0, ptr %19, align 1, !tbaa !19
  br label %20

20:                                               ; preds = %36, %18
  %21 = phi ptr [ %15, %18 ], [ %40, %36 ]
  %22 = phi i64 [ 0, %18 ], [ %39, %36 ]
  %23 = load i8, ptr %21, align 1, !tbaa !19
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %36

25:                                               ; preds = %20
  %26 = mul i64 %13, 24
  %27 = add i64 %26, 24
  %28 = tail call ptr @realloc(ptr noundef %14, i64 noundef %27) #66
  store ptr %28, ptr @shapes, align 8, !tbaa !172
  %29 = udiv i64 %22, 3
  %30 = mul i64 %29, 24
  %31 = add i64 %30, 24
  %32 = tail call noalias ptr @malloc(i64 noundef %31) #67
  %33 = icmp ne ptr %28, null
  %34 = icmp ne ptr %32, null
  %35 = and i1 %33, %34
  br i1 %35, label %42, label %41

36:                                               ; preds = %20
  %37 = icmp eq i8 %23, 9
  %38 = zext i1 %37 to i64
  %39 = add nuw nsw i64 %22, %38
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 1
  br label %20, !llvm.loop !174

41:                                               ; preds = %25
  tail call fastcc void @out_of_memory() #60
  unreachable

42:                                               ; preds = %25
  %43 = add nsw i64 %13, 1
  store i64 %43, ptr @shape_count, align 8, !tbaa !20
  %44 = getelementptr inbounds %struct.Shape, ptr %28, i64 %13
  store ptr %15, ptr %44, align 8, !tbaa !15
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  store i64 %29, ptr %45, align 8, !tbaa !20
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 16
  store ptr %32, ptr %46, align 8, !tbaa !175
  %47 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 9) #64
  br label %48

48:                                               ; preds = %54, %42
  %49 = phi ptr [ %47, %42 ], [ %66, %54 ]
  %50 = phi i64 [ 0, %42 ], [ %67, %54 ]
  %51 = icmp eq i64 %50, %29
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %19, i64 1
  br label %12, !llvm.loop !177

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %49, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %50
  store ptr %55, ptr %56, align 8, !tbaa !178
  %57 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %55, i32 noundef 9) #64
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %57, align 1, !tbaa !19
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  store ptr %58, ptr %59, align 8, !tbaa !180
  %60 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %58, i32 noundef 9) #64
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %60, align 1, !tbaa !19
  %62 = load i8, ptr %61, align 1, !tbaa !19
  %63 = icmp eq i8 %62, 49
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %65 = zext i1 %63 to i8
  store i8 %65, ptr %64, align 8, !tbaa !181
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2
  %67 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !182

68:                                               ; preds = %12
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_to_json(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_json(ptr noundef %4, i64 noundef %0, ptr noundef %1, i32 noundef 0, i32 noundef %2)
  %5 = call fastcc ptr @take_text(ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json(ptr noundef nonnull %0, i64 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) unnamed_addr #38 {
  %6 = alloca [20 x i8], align 1
  %7 = alloca [40 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #47
  %8 = icmp sgt i32 %3, 500
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = load ptr, ptr %0, align 8, !tbaa !183
  tail call void @free(ptr noundef %10) #47
  tail call void @rt_fail(ptr noundef nonnull @.str.148, i32 noundef %4) #60
  unreachable

11:                                               ; preds = %5
  %12 = load i8, ptr %2, align 1, !tbaa !19
  switch i8 %12, label %66 [
    i8 91, label %13
    i8 123, label %32
  ]

13:                                               ; preds = %11
  %14 = inttoptr i64 %1 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %17 = add nsw i32 %3, 1
  br label %18

18:                                               ; preds = %25, %13
  %19 = phi i64 [ 0, %13 ], [ %31, %25 ]
  %20 = load i64, ptr %14, align 8, !tbaa !75
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = icmp eq i64 %20, 0
  %24 = select i1 %23, ptr @.str.150, ptr @.str.132
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %24)
  br label %147

25:                                               ; preds = %18
  %26 = icmp eq i64 %19, 0
  %27 = select i1 %26, ptr @.str.131, ptr @.str.149
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %27, i64 noundef 1)
  %28 = load ptr, ptr %15, align 8, !tbaa !76
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !20
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %30, ptr noundef nonnull %16, i32 noundef %17, i32 noundef %4)
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !185

32:                                               ; preds = %11
  %33 = inttoptr i64 %1 to ptr
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %37 = add nsw i32 %3, 1
  br label %38

38:                                               ; preds = %58, %32
  %39 = phi i64 [ -1, %32 ], [ %42, %58 ]
  %40 = phi ptr [ @.str.133, %32 ], [ @.str.149, %58 ]
  %41 = add nsw i64 %39, 1
  %42 = tail call i64 @rt_map_next(ptr noundef %33, i64 noundef %41)
  %43 = icmp sgt i64 %42, -1
  br i1 %43, label %48, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %33, align 8, !tbaa !107
  %46 = icmp eq i64 %45, 0
  %47 = select i1 %46, ptr @.str.151, ptr @.str.135
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %47)
  br label %147

48:                                               ; preds = %38
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %40, i64 noundef 1)
  %49 = load i64, ptr %34, align 8, !tbaa !101
  %50 = icmp eq i64 %49, 0
  %51 = load ptr, ptr %35, align 8, !tbaa !110
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %42
  %53 = load i64, ptr %52, align 8, !tbaa !113
  br i1 %50, label %56, label %54

54:                                               ; preds = %48
  %55 = inttoptr i64 %53 to ptr
  br label %58

56:                                               ; preds = %48
  %57 = tail call ptr @rt_int_text(i64 noundef %53)
  br label %58

58:                                               ; preds = %56, %54
  %59 = phi ptr [ %55, %54 ], [ %57, %56 ]
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %59)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.111, i64 noundef 1)
  %60 = load ptr, ptr %35, align 8, !tbaa !110
  %61 = getelementptr inbounds nuw %struct.Entry, ptr %60, i64 %42
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !121
  %64 = tail call fastcc ptr @after_type(ptr noundef nonnull %36)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %63, ptr noundef nonnull %65, i32 noundef %37, i32 noundef %4)
  br label %38, !llvm.loop !186

66:                                               ; preds = %11
  %67 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.152)
  br i1 %67, label %68, label %70

68:                                               ; preds = %66
  %69 = inttoptr i64 %1 to ptr
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %69)
  br label %147

70:                                               ; preds = %66
  %71 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.153)
  br i1 %71, label %72, label %103

72:                                               ; preds = %70
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  %73 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %74

74:                                               ; preds = %74, %72
  %75 = phi i64 [ 0, %72 ], [ %83, %74 ]
  %76 = phi i64 [ %73, %72 ], [ %78, %74 ]
  %77 = freeze i64 %76
  %78 = udiv i64 %77, 10
  %79 = mul i64 %78, 10
  %80 = sub i64 %77, %79
  %81 = trunc nuw nsw i64 %80 to i8
  %82 = or disjoint i8 %81, 48
  %83 = add i64 %75, 1
  %84 = getelementptr inbounds nuw i8, ptr %6, i64 %75
  store i8 %82, ptr %84, align 1, !tbaa !19
  %85 = icmp ult i64 %76, 10
  br i1 %85, label %86, label %74, !llvm.loop !49

86:                                               ; preds = %74
  %87 = icmp slt i64 %1, 0
  br i1 %87, label %88, label %89

88:                                               ; preds = %86
  store i8 45, ptr %7, align 4, !tbaa !19
  br label %89

89:                                               ; preds = %88, %86
  %90 = phi i64 [ 1, %88 ], [ 0, %86 ]
  %91 = icmp eq i64 %83, 0
  br i1 %91, label %101, label %92

92:                                               ; preds = %89, %92
  %93 = phi i64 [ %98, %92 ], [ %90, %89 ]
  %94 = phi i64 [ %95, %92 ], [ %83, %89 ]
  %95 = add i64 %94, -1
  %96 = getelementptr inbounds nuw i8, ptr %6, i64 %95
  %97 = load i8, ptr %96, align 1, !tbaa !19
  %98 = add i64 %93, 1
  %99 = getelementptr inbounds nuw i8, ptr %7, i64 %93
  store i8 %97, ptr %99, align 1, !tbaa !19
  %100 = icmp eq i64 %95, 0
  br i1 %100, label %101, label %92, !llvm.loop !187

101:                                              ; preds = %92, %89
  %102 = phi i64 [ %90, %89 ], [ %98, %92 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %102)
  br label %147

103:                                              ; preds = %70
  %104 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.154)
  br i1 %104, label %105, label %109

105:                                              ; preds = %103
  %106 = and i64 %1, 1
  %107 = icmp eq i64 %106, 0
  %108 = select i1 %107, ptr @.str.137, ptr @.str.136
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %108)
  br label %147

109:                                              ; preds = %103
  %110 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.155)
  br i1 %110, label %111, label %118

111:                                              ; preds = %109
  %112 = bitcast i64 %1 to double
  %113 = tail call double @llvm.fabs.f64(double %112)
  %114 = fcmp ueq double %113, 0x7FF0000000000000
  br i1 %114, label %116, label %115

115:                                              ; preds = %111
  call fastcc void @write_dec(ptr noundef nonnull %7, double noundef %112)
  br label %116

116:                                              ; preds = %115, %111
  %117 = phi ptr [ %7, %115 ], [ @.str.156, %111 ]
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %117)
  br label %147

118:                                              ; preds = %109
  %119 = icmp eq i64 %1, 0
  br i1 %119, label %120, label %121

120:                                              ; preds = %118
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull @.str.156)
  br label %147

121:                                              ; preds = %118
  %122 = tail call fastcc ptr @find_shape(ptr noundef nonnull %2)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 8
  %124 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %125 = inttoptr i64 %1 to ptr
  %126 = add nsw i32 %3, 1
  br label %127

127:                                              ; preds = %134, %121
  %128 = phi i64 [ 0, %121 ], [ %146, %134 ]
  %129 = load i64, ptr %123, align 8, !tbaa !188
  %130 = icmp slt i64 %128, %129
  br i1 %130, label %134, label %131

131:                                              ; preds = %127
  %132 = icmp eq i64 %129, 0
  %133 = select i1 %132, ptr @.str.151, ptr @.str.135
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %133)
  br label %147

134:                                              ; preds = %127
  %135 = icmp eq i64 %128, 0
  %136 = select i1 %135, ptr @.str.133, ptr @.str.149
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %136, i64 noundef 1)
  %137 = load ptr, ptr %124, align 8, !tbaa !190
  %138 = getelementptr inbounds nuw %struct.Field, ptr %137, i64 %128
  %139 = load ptr, ptr %138, align 8, !tbaa !178
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %139)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.111, i64 noundef 1)
  %140 = getelementptr inbounds nuw i64, ptr %125, i64 %128
  %141 = load i64, ptr %140, align 8, !tbaa !20
  %142 = load ptr, ptr %124, align 8, !tbaa !190
  %143 = getelementptr inbounds nuw %struct.Field, ptr %142, i64 %128
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %145 = load ptr, ptr %144, align 8, !tbaa !180
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %141, ptr noundef %145, i32 noundef %126, i32 noundef %4)
  %146 = add nuw nsw i64 %128, 1
  br label %127, !llvm.loop !191

147:                                              ; preds = %44, %101, %116, %131, %120, %105, %68, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #47
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @take_text(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #38 {
  %2 = load ptr, ptr %0, align 8, !tbaa !183
  %3 = icmp eq ptr %2, null
  %4 = select i1 %3, ptr @.str.8, ptr %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !192
  %7 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef %6)
  %8 = load ptr, ptr %0, align 8, !tbaa !183
  tail call void @free(ptr noundef %8) #47
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_from_json(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca %struct.Reader, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  store ptr %0, ptr %4, align 8, !tbaa !193
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %0, ptr %5, align 8, !tbaa !195
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr @.str.8, ptr %6, align 8, !tbaa !196
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 %2, ptr %7, align 8, !tbaa !197
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %8, align 4, !tbaa !198
  %9 = call fastcc i64 @json_value(ptr noundef %4, ptr noundef %1)
  %10 = call fastcc i8 @json_next(ptr noundef %4)
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  call fastcc void @json_broken(ptr noundef %4) #60
  unreachable

13:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret i64 %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %1) unnamed_addr #38 {
  %3 = alloca ptr, align 8
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

7:                                                ; preds = %2
  %8 = load i8, ptr %1, align 1, !tbaa !19
  switch i8 %8, label %88 [
    i8 91, label %9
    i8 123, label %34
  ]

9:                                                ; preds = %7
  %10 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 91)
  br i1 %10, label %12, label %11

11:                                               ; preds = %9
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.162) #60
  unreachable

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %14 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.153)
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.155)
  br i1 %16, label %21, label %17

17:                                               ; preds = %15
  %18 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.154)
  %19 = xor i1 %18, true
  %20 = zext i1 %19 to i64
  br label %21

21:                                               ; preds = %17, %15, %12
  %22 = phi i64 [ 0, %15 ], [ 0, %12 ], [ %20, %17 ]
  %23 = tail call ptr @rt_list(i64 noundef 0, i64 noundef %22)
  tail call fastcc void @json_enter(ptr noundef %0)
  %24 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %24, label %25, label %29

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %27 = load i32, ptr %26, align 4, !tbaa !198
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %26, align 4, !tbaa !198
  br label %32

29:                                               ; preds = %21, %29
  %30 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %13)
  tail call void @rt_list_add(ptr noundef %23, i64 noundef %30)
  %31 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %31, label %29, label %32, !llvm.loop !199

32:                                               ; preds = %29, %25
  %33 = ptrtoint ptr %23 to i64
  br label %228

34:                                               ; preds = %7
  %35 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 123)
  br i1 %35, label %37, label %36

36:                                               ; preds = %34
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.163) #60
  unreachable

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %39 = tail call fastcc i1 @is_type(ptr noundef nonnull %38, ptr noundef nonnull @.str.152)
  %40 = zext i1 %39 to i64
  %41 = tail call ptr @rt_map(i64 noundef %40, i64 noundef 1)
  %42 = tail call fastcc ptr @after_type(ptr noundef nonnull %38)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !196
  tail call fastcc void @json_enter(ptr noundef %0)
  %46 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %46, label %49, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 48
  br label %53

49:                                               ; preds = %37
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %51 = load i32, ptr %50, align 4, !tbaa !198
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %50, align 4, !tbaa !198
  br label %86

53:                                               ; preds = %47, %78
  %54 = tail call fastcc i8 @json_next(ptr noundef %0)
  %55 = tail call fastcc ptr @json_text(ptr noundef %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  store ptr @.str.8, ptr %3, align 8, !tbaa !15
  store ptr %55, ptr %44, align 8, !tbaa !196
  %56 = tail call ptr @__errno_location() #65
  store i32 0, ptr %56, align 4, !tbaa !6
  %57 = load i64, ptr %48, align 8, !tbaa !101
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %74

59:                                               ; preds = %53
  %60 = call i64 @strtoll(ptr noundef %55, ptr noundef nonnull %3, i32 noundef 10) #47
  %61 = load i64, ptr %48, align 8, !tbaa !101
  %62 = icmp eq i64 %61, 0
  br i1 %62, label %63, label %74

63:                                               ; preds = %59
  %64 = load i8, ptr %55, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %73, label %66

66:                                               ; preds = %63
  %67 = load ptr, ptr %3, align 8, !tbaa !15
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %66
  %71 = load i32, ptr %56, align 4, !tbaa !6
  %72 = icmp eq i32 %71, 0
  br i1 %72, label %74, label %73

73:                                               ; preds = %70, %66, %63
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.164) #60
  unreachable

74:                                               ; preds = %53, %70, %59
  %75 = phi i64 [ %60, %59 ], [ %60, %70 ], [ 0, %53 ]
  %76 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %76, label %78, label %77

77:                                               ; preds = %74
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

78:                                               ; preds = %74
  %79 = load i64, ptr %48, align 8, !tbaa !101
  %80 = icmp eq i64 %79, 0
  %81 = ptrtoint ptr %55 to i64
  %82 = select i1 %80, i64 %75, i64 %81
  %83 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %43)
  %84 = tail call ptr @rt_map_place(ptr noundef nonnull %41, i64 noundef %82)
  store i64 %83, ptr %84, align 8, !tbaa !20
  store ptr %45, ptr %44, align 8, !tbaa !196
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  %85 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %85, label %53, label %86, !llvm.loop !200

86:                                               ; preds = %78, %49
  %87 = ptrtoint ptr %41 to i64
  br label %228

88:                                               ; preds = %7
  %89 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.152)
  br i1 %89, label %90, label %96

90:                                               ; preds = %88
  %91 = icmp eq i8 %4, 34
  br i1 %91, label %93, label %92

92:                                               ; preds = %90
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.165) #60
  unreachable

93:                                               ; preds = %90
  %94 = tail call fastcc ptr @json_text(ptr noundef %0)
  %95 = ptrtoint ptr %94 to i64
  br label %228

96:                                               ; preds = %88
  %97 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.154)
  br i1 %97, label %98, label %103

98:                                               ; preds = %96
  %99 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.136)
  br i1 %99, label %228, label %100

100:                                              ; preds = %98
  %101 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.137)
  br i1 %101, label %228, label %102

102:                                              ; preds = %100
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.166) #60
  unreachable

103:                                              ; preds = %96
  %104 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.153)
  br i1 %104, label %107, label %105

105:                                              ; preds = %103
  %106 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.155)
  br i1 %106, label %107, label %129

107:                                              ; preds = %105, %103
  %108 = icmp ne i8 %4, 45
  %109 = add i8 %4, -58
  %110 = icmp ult i8 %109, -10
  %111 = and i1 %108, %110
  br i1 %111, label %112, label %114

112:                                              ; preds = %107
  %113 = select i1 %104, ptr @.str.167, ptr @.str.168
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %113) #60
  unreachable

114:                                              ; preds = %107
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %116 = load ptr, ptr %115, align 8, !tbaa !195
  %117 = tail call fastcc i1 @json_number(ptr noundef %0)
  %118 = tail call ptr @__errno_location() #65
  store i32 0, ptr %118, align 4, !tbaa !6
  br i1 %104, label %119, label %126

119:                                              ; preds = %114
  %120 = tail call i64 @strtoll(ptr noundef captures(none) %116, ptr noundef null, i32 noundef 10) #47
  br i1 %117, label %121, label %124

121:                                              ; preds = %119
  %122 = load i32, ptr %118, align 4, !tbaa !6
  %123 = icmp eq i32 %122, 0
  br i1 %123, label %228, label %124

124:                                              ; preds = %121, %119
  %125 = phi ptr [ @.str.169, %121 ], [ @.str.167, %119 ]
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %125) #60
  unreachable

126:                                              ; preds = %114
  %127 = tail call double @strtod(ptr noundef captures(none) %116, ptr noundef null) #47
  %128 = bitcast double %127 to i64
  br label %228

129:                                              ; preds = %105
  %130 = tail call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @.str.161) #64
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 %130
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = icmp eq i8 %132, 63
  br i1 %133, label %134, label %136

134:                                              ; preds = %129
  %135 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.156)
  br i1 %135, label %228, label %136

136:                                              ; preds = %134, %129
  %137 = tail call fastcc ptr @find_shape(ptr noundef nonnull %1)
  %138 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 123)
  br i1 %138, label %142, label %139

139:                                              ; preds = %136
  %140 = load ptr, ptr %137, align 8, !tbaa !201
  %141 = tail call ptr @rt_join(ptr noundef nonnull @.str.176, ptr noundef %140)
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef %141) #60
  unreachable

142:                                              ; preds = %136
  %143 = getelementptr inbounds nuw i8, ptr %137, i64 8
  %144 = load i64, ptr %143, align 8, !tbaa !188
  %145 = icmp eq i64 %144, 0
  %146 = shl i64 %144, 3
  %147 = select i1 %145, i64 8, i64 %146
  %148 = tail call fastcc ptr @rt_alloc(i64 noundef %147, i1 noundef true)
  %149 = load i64, ptr %143, align 8, !tbaa !188
  %150 = add i64 %149, 1
  %151 = tail call fastcc ptr @rt_alloc(i64 noundef %150, i1 noundef false)
  %152 = load i64, ptr %143, align 8, !tbaa !188
  %153 = add i64 %152, 1
  tail call void @llvm.memset.p0.i64(ptr align 1 %151, i8 0, i64 %153, i1 false)
  %154 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %155 = load ptr, ptr %154, align 8, !tbaa !196
  tail call fastcc void @json_enter(ptr noundef nonnull %0)
  %156 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %156, label %159, label %157

157:                                              ; preds = %142
  %158 = getelementptr inbounds nuw i8, ptr %137, i64 16
  br label %163

159:                                              ; preds = %142
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %161 = load i32, ptr %160, align 4, !tbaa !198
  %162 = add nsw i32 %161, -1
  store i32 %162, ptr %160, align 4, !tbaa !198
  br label %198

163:                                              ; preds = %157, %196
  %164 = tail call fastcc i8 @json_next(ptr noundef nonnull %0)
  %165 = tail call fastcc ptr @json_text(ptr noundef nonnull %0)
  %166 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 58)
  br i1 %166, label %167, label %170

167:                                              ; preds = %163
  %168 = load i64, ptr %143, align 8, !tbaa !188
  %169 = tail call i64 @llvm.smax.i64(i64 %168, i64 0)
  br label %171

170:                                              ; preds = %163
  tail call fastcc void @json_broken(ptr noundef nonnull %0) #60
  unreachable

171:                                              ; preds = %167, %180
  %172 = phi i64 [ %181, %180 ], [ 0, %167 ]
  %173 = icmp eq i64 %172, %169
  br i1 %173, label %182, label %174

174:                                              ; preds = %171
  %175 = load ptr, ptr %158, align 8, !tbaa !190
  %176 = getelementptr inbounds nuw %struct.Field, ptr %175, i64 %172
  %177 = load ptr, ptr %176, align 8, !tbaa !178
  %178 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %177, ptr noundef nonnull dereferenceable(1) %165) #64
  %179 = icmp eq i32 %178, 0
  br i1 %179, label %182, label %180

180:                                              ; preds = %174
  %181 = add nuw i64 %172, 1
  br label %171, !llvm.loop !202

182:                                              ; preds = %174, %171
  %183 = phi i64 [ %172, %174 ], [ %169, %171 ]
  %184 = icmp eq i64 %183, %168
  br i1 %184, label %185, label %186

185:                                              ; preds = %182
  tail call fastcc void @json_skip(ptr noundef nonnull %0)
  br label %196

186:                                              ; preds = %182
  %187 = tail call fastcc i1 @json_word(ptr noundef nonnull %0, ptr noundef nonnull @.str.156)
  br i1 %187, label %196, label %188

188:                                              ; preds = %186
  store ptr %165, ptr %154, align 8, !tbaa !196
  %189 = load ptr, ptr %158, align 8, !tbaa !190
  %190 = getelementptr inbounds nuw %struct.Field, ptr %189, i64 %183
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 8
  %192 = load ptr, ptr %191, align 8, !tbaa !180
  %193 = tail call fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %192)
  %194 = getelementptr inbounds nuw i64, ptr %148, i64 %183
  store i64 %193, ptr %194, align 8, !tbaa !20
  %195 = getelementptr inbounds nuw i8, ptr %151, i64 %183
  store i8 1, ptr %195, align 1, !tbaa !29
  br label %196

196:                                              ; preds = %188, %186, %185
  store ptr %155, ptr %154, align 8, !tbaa !196
  %197 = tail call fastcc i1 @json_more(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %197, label %163, label %198, !llvm.loop !203

198:                                              ; preds = %196, %159
  %199 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %200 = ptrtoint ptr %137 to i64
  br label %201

201:                                              ; preds = %224, %198
  %202 = phi i64 [ 0, %198 ], [ %225, %224 ]
  %203 = load i64, ptr %143, align 8, !tbaa !188
  %204 = icmp slt i64 %202, %203
  br i1 %204, label %205, label %226

205:                                              ; preds = %201
  %206 = getelementptr inbounds nuw i8, ptr %151, i64 %202
  %207 = load i8, ptr %206, align 1, !tbaa !29, !range !204, !noundef !205
  %208 = trunc nuw i8 %207 to i1
  br i1 %208, label %224, label %209

209:                                              ; preds = %205
  %210 = load ptr, ptr %199, align 8, !tbaa !190
  %211 = getelementptr inbounds nuw %struct.Field, ptr %210, i64 %202
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 16
  %213 = load i8, ptr %212, align 8, !tbaa !181, !range !204, !noundef !205
  %214 = trunc nuw i8 %213 to i1
  br i1 %214, label %217, label %215

215:                                              ; preds = %209
  %216 = load ptr, ptr %211, align 8, !tbaa !178
  store ptr %216, ptr %154, align 8, !tbaa !196
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull @.str.177) #60
  unreachable

217:                                              ; preds = %209
  %218 = load ptr, ptr @set_default, align 8, !tbaa !22
  %219 = load ptr, ptr @shapes, align 8, !tbaa !172
  %220 = ptrtoint ptr %219 to i64
  %221 = sub i64 %200, %220
  %222 = sdiv exact i64 %221, 24
  %223 = getelementptr inbounds nuw i64, ptr %148, i64 %202
  tail call void %218(i64 noundef %222, i64 noundef %202, ptr noundef %223) #47
  br label %224

224:                                              ; preds = %217, %205
  %225 = add nuw nsw i64 %202, 1
  br label %201, !llvm.loop !206

226:                                              ; preds = %201
  %227 = ptrtoint ptr %148 to i64
  br label %228

228:                                              ; preds = %134, %126, %121, %100, %98, %226, %93, %86, %32
  %229 = phi i64 [ %33, %32 ], [ %87, %86 ], [ %95, %93 ], [ %227, %226 ], [ 1, %98 ], [ 0, %100 ], [ %120, %121 ], [ %128, %126 ], [ 0, %134 ]
  ret i64 %229
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i8 14, 9) i8 @json_next(ptr noundef nonnull captures(none) %0) unnamed_addr #39 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !195
  br label %4

4:                                                ; preds = %7, %1
  %5 = phi ptr [ %8, %7 ], [ %3, %1 ]
  %6 = load i8, ptr %5, align 1, !tbaa !19
  switch i8 %6, label %9 [
    i8 32, label %7
    i8 13, label %7
    i8 12, label %7
    i8 11, label %7
    i8 10, label %7
    i8 9, label %7
  ]

7:                                                ; preds = %4, %4, %4, %4, %4, %4
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %8, ptr %2, align 8, !tbaa !195
  br label %4, !llvm.loop !207

9:                                                ; preds = %4
  ret i8 %6
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_broken(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #40 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr @.str.8, ptr %2, align 8, !tbaa !196
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !195
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.178) #60
  unreachable

8:                                                ; preds = %1
  %9 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef 1)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.179, ptr noundef %9)
  %11 = tail call ptr @rt_join(ptr noundef %10, ptr noundef nonnull @.str.8)
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef %11) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca ptr, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca %struct.Buffer, align 8
  %7 = load ptr, ptr @sql_errmsg, align 8, !tbaa !22
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %31

9:                                                ; preds = %3
  %10 = tail call ptr @dlopen(ptr noundef nonnull @.str.180, i32 noundef 2) #47
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @rt_fail(ptr noundef nonnull @.str.181, i32 noundef %2) #60
  unreachable

13:                                               ; preds = %9
  %14 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.182) #47
  store ptr %14, ptr @sql_open_v2, align 8, !tbaa !22
  %15 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.183) #47
  store ptr %15, ptr @sql_exec, align 8, !tbaa !22
  %16 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.184) #47
  store ptr %16, ptr @sql_prepare_v2, align 8, !tbaa !22
  %17 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.185) #47
  store ptr %17, ptr @sql_bind_int64, align 8, !tbaa !22
  %18 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.186) #47
  store ptr %18, ptr @sql_bind_double, align 8, !tbaa !22
  %19 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.187) #47
  store ptr %19, ptr @sql_bind_text, align 8, !tbaa !22
  %20 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.188) #47
  store ptr %20, ptr @sql_bind_parameter_count, align 8, !tbaa !22
  %21 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.189) #47
  store ptr %21, ptr @sql_step, align 8, !tbaa !22
  %22 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.190) #47
  store ptr %22, ptr @sql_finalize, align 8, !tbaa !22
  %23 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.191) #47
  store ptr %23, ptr @sql_changes, align 8, !tbaa !22
  %24 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.192) #47
  store ptr %24, ptr @sql_busy_timeout, align 8, !tbaa !22
  %25 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.193) #47
  store ptr %25, ptr @sql_column_type, align 8, !tbaa !22
  %26 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.194) #47
  store ptr %26, ptr @sql_column_int64, align 8, !tbaa !22
  %27 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.195) #47
  store ptr %27, ptr @sql_column_double, align 8, !tbaa !22
  %28 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.196) #47
  store ptr %28, ptr @sql_column_text, align 8, !tbaa !22
  %29 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.197) #47
  store ptr %29, ptr @sql_last_insert_rowid, align 8, !tbaa !22
  %30 = tail call ptr @dlsym(ptr noundef nonnull %10, ptr noundef nonnull @.str.198) #47
  store ptr %30, ptr @sql_errmsg, align 8, !tbaa !22
  br label %31

31:                                               ; preds = %3, %13
  %32 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(9) @.str.36) #64
  %33 = freeze i32 %32
  %34 = icmp eq i32 %33, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  store ptr null, ptr %4, align 8, !tbaa !22
  br i1 %34, label %57, label %35

35:                                               ; preds = %31, %47
  %36 = phi ptr [ %49, %47 ], [ null, %31 ]
  %37 = phi ptr [ %40, %47 ], [ @tables, %31 ]
  br label %38

38:                                               ; preds = %35, %42
  %39 = phi ptr [ %40, %42 ], [ %37, %35 ]
  %40 = load ptr, ptr %39, align 8, !tbaa !208
  %41 = icmp eq ptr %40, null
  br i1 %41, label %55, label %42

42:                                               ; preds = %38
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %44 = load ptr, ptr %43, align 8, !tbaa !210
  %45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %44, ptr noundef nonnull dereferenceable(1) %0) #64
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %38, !llvm.loop !212

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !213
  store ptr %49, ptr %4, align 8, !tbaa !22
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 24
  %51 = load ptr, ptr %50, align 8, !tbaa !214
  %52 = load ptr, ptr %51, align 8, !tbaa !201
  %53 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %52, ptr noundef nonnull dereferenceable(1) %1) #64
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %178, label %35, !llvm.loop !212

55:                                               ; preds = %38
  %56 = icmp eq ptr %36, null
  br i1 %56, label %57, label %73

57:                                               ; preds = %31, %55
  %58 = load ptr, ptr @sql_open_v2, align 8, !tbaa !22
  %59 = call i32 %58(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef 6, ptr noundef null) #47
  %60 = icmp eq i32 %59, 0
  br i1 %60, label %69, label %61

61:                                               ; preds = %57
  %62 = call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef nonnull %0)
  %63 = load ptr, ptr @sql_errmsg, align 8, !tbaa !22
  %64 = load ptr, ptr %4, align 8, !tbaa !22
  %65 = call ptr %63(ptr noundef %64) #47
  %66 = call ptr @rt_copy(ptr noundef %65)
  %67 = call ptr @rt_join(ptr noundef nonnull @.str.4, ptr noundef %66)
  %68 = call ptr @rt_join(ptr noundef %62, ptr noundef %67)
  call void @rt_fail(ptr noundef %68, i32 noundef %2) #60
  unreachable

69:                                               ; preds = %57
  %70 = load ptr, ptr @sql_busy_timeout, align 8, !tbaa !22
  %71 = load ptr, ptr %4, align 8, !tbaa !22
  %72 = call i32 %70(ptr noundef %71, i32 noundef 5000) #47
  br label %73

73:                                               ; preds = %69, %55
  %74 = call fastcc ptr @find_shape(ptr noundef %1)
  %75 = call noalias dereferenceable_or_null(48) ptr @calloc(i64 noundef 1, i64 noundef 48) #68
  %76 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #64
  %77 = add i64 %76, 1
  %78 = call noalias ptr @malloc(i64 noundef %77) #67
  %79 = icmp ne ptr %75, null
  %80 = icmp ne ptr %78, null
  %81 = and i1 %79, %80
  br i1 %81, label %83, label %82

82:                                               ; preds = %73
  call fastcc void @out_of_memory() #60
  unreachable

83:                                               ; preds = %73
  %84 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %0) #47
  %85 = load ptr, ptr @tables, align 8, !tbaa !208
  %86 = load ptr, ptr %4, align 8, !tbaa !22
  store ptr %85, ptr %75, align 8, !tbaa !208
  %87 = getelementptr inbounds nuw i8, ptr %75, i64 8
  store ptr %78, ptr %87, align 8, !tbaa !15
  %88 = getelementptr inbounds nuw i8, ptr %75, i64 16
  store ptr %86, ptr %88, align 8, !tbaa !22
  %89 = getelementptr inbounds nuw i8, ptr %75, i64 24
  store ptr %74, ptr %89, align 8, !tbaa !172
  %90 = getelementptr inbounds nuw i8, ptr %75, i64 32
  %91 = getelementptr inbounds nuw i8, ptr %75, i64 40
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.38)
  %92 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %92)
  %93 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %94 = getelementptr inbounds nuw i8, ptr %74, i64 16
  br label %95

95:                                               ; preds = %137, %83
  %96 = phi i64 [ 0, %83 ], [ %140, %137 ]
  %97 = load i64, ptr %93, align 8, !tbaa !188
  %98 = icmp slt i64 %96, %97
  br i1 %98, label %108, label %99

99:                                               ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.43)
  %100 = load ptr, ptr %6, align 8, !tbaa !183
  store ptr %100, ptr %91, align 8, !tbaa !215
  %101 = load ptr, ptr %4, align 8, !tbaa !22
  %102 = call fastcc ptr @take_text(ptr noundef %5)
  call fastcc void @run_sql(ptr noundef %101, ptr noundef %102, i32 noundef %2)
  %103 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %104 = call fastcc ptr @quoted(ptr noundef %1)
  %105 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef %104)
  %106 = call ptr @rt_join(ptr noundef %105, ptr noundef nonnull @.str.43)
  %107 = call fastcc ptr @prepare(ptr noundef nonnull %75, ptr noundef %106, ptr noundef nonnull @.str.45, i32 noundef %2)
  br label %141

108:                                              ; preds = %95
  %109 = load ptr, ptr %94, align 8, !tbaa !190
  %110 = getelementptr inbounds nuw %struct.Field, ptr %109, i64 %96
  %111 = load ptr, ptr %110, align 8, !tbaa !178
  %112 = call fastcc ptr @quoted(ptr noundef %111)
  %113 = load ptr, ptr %94, align 8, !tbaa !190
  %114 = getelementptr inbounds nuw %struct.Field, ptr %113, i64 %96
  %115 = load ptr, ptr %114, align 8, !tbaa !178
  %116 = load i8, ptr %115, align 1
  %117 = icmp eq i8 %116, 105
  br i1 %117, label %118, label %127

118:                                              ; preds = %108
  %119 = getelementptr inbounds nuw i8, ptr %115, i64 1
  %120 = load i8, ptr %119, align 1
  %121 = icmp eq i8 %120, 100
  br i1 %121, label %122, label %127

122:                                              ; preds = %118
  %123 = getelementptr inbounds nuw i8, ptr %115, i64 2
  %124 = load i8, ptr %123, align 1
  %125 = icmp eq i8 %124, 0
  br i1 %125, label %126, label %127

126:                                              ; preds = %122
  store i64 %96, ptr %90, align 8, !tbaa !216
  br label %127

127:                                              ; preds = %118, %108, %126, %122
  %128 = phi i1 [ false, %122 ], [ true, %126 ], [ false, %108 ], [ false, %118 ]
  %129 = icmp eq i64 %96, 0
  %130 = select i1 %129, ptr @.str.41, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %130)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %112)
  br i1 %128, label %137, label %131

131:                                              ; preds = %127
  %132 = load ptr, ptr %94, align 8, !tbaa !190
  %133 = getelementptr inbounds nuw %struct.Field, ptr %132, i64 %96
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 8
  %135 = load ptr, ptr %134, align 8, !tbaa !180
  %136 = call fastcc ptr @column_type(ptr noundef %135)
  br label %137

137:                                              ; preds = %127, %131
  %138 = phi ptr [ %136, %131 ], [ @.str.42, %127 ]
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %138)
  %139 = select i1 %129, ptr @.str.8, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %139)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %112)
  %140 = add nuw nsw i64 %96, 1
  br label %95, !llvm.loop !217

141:                                              ; preds = %143, %99
  %142 = call fastcc i1 @step(ptr noundef nonnull %75, ptr noundef %107, i32 noundef %2)
  br i1 %142, label %143, label %148

143:                                              ; preds = %141
  %144 = load ptr, ptr @sql_column_text, align 8, !tbaa !22
  %145 = call ptr %144(ptr noundef %107, i32 noundef 1) #47
  %146 = call ptr @rt_copy(ptr noundef %145)
  %147 = ptrtoint ptr %146 to i64
  call void @rt_list_add(ptr noundef %103, i64 noundef %147)
  br label %141, !llvm.loop !218

148:                                              ; preds = %141, %176
  %149 = phi i64 [ %177, %176 ], [ 0, %141 ]
  %150 = load i64, ptr %93, align 8, !tbaa !188
  %151 = icmp slt i64 %149, %150
  br i1 %151, label %153, label %152

152:                                              ; preds = %148
  store ptr %75, ptr @tables, align 8, !tbaa !208
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  br label %178

153:                                              ; preds = %148
  %154 = load ptr, ptr %94, align 8, !tbaa !190
  %155 = getelementptr inbounds nuw %struct.Field, ptr %154, i64 %149
  %156 = load ptr, ptr %155, align 8, !tbaa !178
  %157 = ptrtoint ptr %156 to i64
  %158 = call i64 @rt_list_find(ptr noundef %103, i64 noundef %157, i64 noundef 2)
  %159 = icmp sgt i64 %158, -1
  br i1 %159, label %176, label %160

160:                                              ; preds = %153
  %161 = call fastcc ptr @quoted(ptr noundef %1)
  %162 = call ptr @rt_join(ptr noundef nonnull @.str.46, ptr noundef %161)
  %163 = call ptr @rt_join(ptr noundef %162, ptr noundef nonnull @.str.47)
  %164 = load ptr, ptr %4, align 8, !tbaa !22
  %165 = load ptr, ptr %94, align 8, !tbaa !190
  %166 = getelementptr inbounds nuw %struct.Field, ptr %165, i64 %149
  %167 = load ptr, ptr %166, align 8, !tbaa !178
  %168 = call fastcc ptr @quoted(ptr noundef %167)
  %169 = call ptr @rt_join(ptr noundef %163, ptr noundef %168)
  %170 = load ptr, ptr %94, align 8, !tbaa !190
  %171 = getelementptr inbounds nuw %struct.Field, ptr %170, i64 %149
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %173 = load ptr, ptr %172, align 8, !tbaa !180
  %174 = call fastcc ptr @column_type(ptr noundef %173)
  %175 = call ptr @rt_join(ptr noundef %169, ptr noundef nonnull %174)
  call fastcc void @run_sql(ptr noundef %164, ptr noundef %175, i32 noundef %2)
  br label %176

176:                                              ; preds = %153, %160
  %177 = add nuw nsw i64 %149, 1
  br label %148, !llvm.loop !219

178:                                              ; preds = %47, %152
  %179 = phi ptr [ %75, %152 ], [ %40, %47 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret ptr %179
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @find_shape(ptr noundef readonly captures(none) %0) unnamed_addr #41 {
  %2 = load i64, ptr @shape_count, align 8, !tbaa !20
  %3 = load ptr, ptr @shapes, align 8
  %4 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  br label %5

5:                                                ; preds = %8, %1
  %6 = phi i64 [ 0, %1 ], [ %12, %8 ]
  %7 = icmp eq i64 %6, %4
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw %struct.Shape, ptr %3, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !201
  %11 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef %10)
  %12 = add nuw i64 %6, 1
  br i1 %11, label %13, label %5, !llvm.loop !220

13:                                               ; preds = %5, %8
  %14 = phi ptr [ %9, %8 ], [ null, %5 ]
  ret ptr %14
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #42

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_text(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #38 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  tail call fastcc void @put(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @quoted(ptr noundef readonly captures(none) %0) unnamed_addr #38 {
  %2 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %3 = tail call ptr @rt_join(ptr noundef %2, ptr noundef nonnull @.str.2)
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc nonnull ptr @column_type(ptr noundef readonly captures(none) %0) unnamed_addr #43 {
  %2 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.152)
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.155)
  %5 = select i1 %4, ptr @.str.200, ptr @.str.201
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @.str.199, %1 ]
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @run_sql(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #38 {
  %4 = load ptr, ptr @sql_exec, align 8, !tbaa !22
  %5 = tail call i32 %4(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null) #47
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  tail call fastcc void @database_problem(ptr noundef %0, ptr noundef nonnull @.str.202, i32 noundef %2) #60
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @prepare(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3) unnamed_addr #38 {
  %5 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  store ptr null, ptr %5, align 8, !tbaa !22
  %6 = load ptr, ptr @sql_prepare_v2, align 8, !tbaa !22
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !213
  %9 = call i32 %6(ptr noundef %8, ptr noundef %1, i32 noundef -1, ptr noundef nonnull %5, ptr noundef null) #47
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8, !tbaa !213
  call fastcc void @database_problem(ptr noundef %12, ptr noundef %2, i32 noundef %3) #60
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  ret ptr %14
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @step(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #38 {
  %4 = load ptr, ptr @sql_step, align 8, !tbaa !22
  %5 = tail call i32 %4(ptr noundef %1) #47
  %6 = icmp eq i32 %5, 100
  br i1 %6, label %21, label %7

7:                                                ; preds = %3
  %8 = icmp eq i32 %5, 101
  br i1 %8, label %18, label %9

9:                                                ; preds = %7
  %10 = load ptr, ptr @sql_errmsg, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !213
  %13 = tail call ptr %10(ptr noundef %12) #47
  %14 = tail call ptr @rt_copy(ptr noundef %13)
  %15 = load ptr, ptr @sql_finalize, align 8, !tbaa !22
  %16 = tail call i32 %15(ptr noundef %1) #47
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.202, ptr noundef %14)
  tail call void @rt_fail(ptr noundef %17, i32 noundef %2) #60
  unreachable

18:                                               ; preds = %7
  %19 = load ptr, ptr @sql_finalize, align 8, !tbaa !22
  %20 = tail call i32 %19(ptr noundef %1) #47
  br label %21

21:                                               ; preds = %3, %18
  ret i1 %6
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_table_where(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #38 {
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.48)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %9 = load ptr, ptr %8, align 8, !tbaa !215
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %9)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.49)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !214
  %12 = load ptr, ptr %11, align 8, !tbaa !201
  %13 = tail call fastcc ptr @quoted(ptr noundef %12)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %13)
  %14 = load i8, ptr %1, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %17, label %16

16:                                               ; preds = %5
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.50)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %1)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.43)
  br label %17

17:                                               ; preds = %16, %5
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.51)
  %18 = call fastcc ptr @take_text(ptr noundef %6)
  %19 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %18, ptr noundef nonnull @.str.52, i32 noundef %4)
  %20 = load ptr, ptr @sql_bind_parameter_count, align 8, !tbaa !22
  %21 = tail call i32 %20(ptr noundef %19) #47
  %22 = sext i32 %21 to i64
  %23 = load i64, ptr %2, align 8, !tbaa !75
  %24 = icmp eq i64 %23, %22
  br i1 %24, label %25, label %29

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %27 = tail call i32 @llvm.smax.i32(i32 %21, i32 0)
  %28 = zext nneg i32 %27 to i64
  br label %35

29:                                               ; preds = %17
  %30 = load ptr, ptr @sql_finalize, align 8, !tbaa !22
  %31 = tail call i32 %30(ptr noundef %19) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #47
  %32 = load i64, ptr %2, align 8, !tbaa !75
  %33 = trunc i64 %32 to i32
  %34 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 96, ptr noundef nonnull @.str.53, i32 noundef %21, i32 noundef %33)
  call void @rt_fail(ptr noundef nonnull %7, i32 noundef %4) #60
  unreachable

35:                                               ; preds = %25, %41
  %36 = phi i64 [ 0, %25 ], [ %42, %41 ]
  %37 = phi ptr [ %3, %25 ], [ %48, %41 ]
  %38 = icmp eq i64 %36, %28
  br i1 %38, label %39, label %41

39:                                               ; preds = %35
  %40 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %49

41:                                               ; preds = %35
  %42 = add nuw nsw i64 %36, 1
  %43 = load ptr, ptr %26, align 8, !tbaa !76
  %44 = getelementptr inbounds nuw i64, ptr %43, i64 %36
  %45 = load i64, ptr %44, align 8, !tbaa !20
  %46 = trunc nuw i64 %42 to i32
  tail call fastcc void @bind_value(ptr noundef %19, i32 noundef %46, i64 noundef %45, ptr noundef %37)
  %47 = tail call fastcc ptr @after_type(ptr noundef %37)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 1
  br label %35, !llvm.loop !221

49:                                               ; preds = %51, %39
  %50 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %19, i32 noundef %4)
  br i1 %50, label %51, label %54

51:                                               ; preds = %49
  %52 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %19)
  %53 = ptrtoint ptr %52 to i64
  tail call void @rt_list_add(ptr noundef %40, i64 noundef %53)
  br label %49, !llvm.loop !222

54:                                               ; preds = %49
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  ret ptr %40
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @bind_value(ptr noundef %0, i32 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) unnamed_addr #38 {
  %5 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.152)
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = load ptr, ptr @sql_bind_text, align 8, !tbaa !22
  %8 = inttoptr i64 %2 to ptr
  %9 = tail call i32 %7(ptr noundef %0, i32 noundef %1, ptr noundef %8, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #47
  br label %22

10:                                               ; preds = %4
  %11 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.155)
  br i1 %11, label %12, label %16

12:                                               ; preds = %10
  %13 = load ptr, ptr @sql_bind_double, align 8, !tbaa !22
  %14 = bitcast i64 %2 to double
  %15 = tail call i32 %13(ptr noundef %0, i32 noundef %1, double noundef %14) #47
  br label %22

16:                                               ; preds = %10
  %17 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !22
  %18 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.154)
  %19 = and i64 %2, 1
  %20 = select i1 %18, i64 %19, i64 %2
  %21 = tail call i32 %17(ptr noundef %0, i32 noundef %1, i64 noundef %20) #47
  br label %22

22:                                               ; preds = %12, %16, %6
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc noundef nonnull ptr @after_type(ptr noundef readonly captures(ret: address, provenance) %0) unnamed_addr #16 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  br label %3

3:                                                ; preds = %20, %1
  %4 = phi i8 [ %2, %1 ], [ %16, %20 ]
  %5 = phi ptr [ %0, %1 ], [ %15, %20 ]
  %6 = phi i32 [ 0, %1 ], [ %14, %20 ]
  switch i8 %4, label %9 [
    i8 91, label %7
    i8 123, label %7
  ]

7:                                                ; preds = %3, %3
  %8 = add nsw i32 %6, 1
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi i32 [ %8, %7 ], [ %6, %3 ]
  switch i8 %4, label %13 [
    i8 93, label %11
    i8 125, label %11
  ]

11:                                               ; preds = %9, %9
  %12 = add nsw i32 %10, -1
  br label %13

13:                                               ; preds = %9, %11
  %14 = phi i32 [ %12, %11 ], [ %10, %9 ]
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %13
  %19 = icmp eq i32 %14, 0
  br i1 %19, label %21, label %20

20:                                               ; preds = %18, %21
  br label %3

21:                                               ; preds = %18
  switch i8 %16, label %20 [
    i8 58, label %22
    i8 93, label %22
    i8 125, label %22
  ]

22:                                               ; preds = %21, %21, %21, %13
  ret ptr %15
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @read_row(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !214
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !188
  %7 = shl i64 %6, 3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = ptrtoint ptr %4 to i64
  br label %11

11:                                               ; preds = %59, %2
  %12 = phi i64 [ %60, %59 ], [ 0, %2 ]
  %13 = load i64, ptr %5, align 8, !tbaa !188
  %14 = icmp sgt i64 %13, %12
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  ret ptr %8

16:                                               ; preds = %11
  %17 = load ptr, ptr %9, align 8, !tbaa !190
  %18 = getelementptr inbounds nuw %struct.Field, ptr %17, i64 %12
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %20 = load ptr, ptr %19, align 8, !tbaa !180
  %21 = load ptr, ptr @sql_column_type, align 8, !tbaa !22
  %22 = trunc nuw nsw i64 %12 to i32
  %23 = tail call i32 %21(ptr noundef %1, i32 noundef %22) #47
  %24 = icmp eq i32 %23, 5
  br i1 %24, label %25, label %42

25:                                               ; preds = %16
  %26 = load ptr, ptr %9, align 8, !tbaa !190
  %27 = getelementptr inbounds nuw %struct.Field, ptr %26, i64 %12
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load i8, ptr %28, align 8, !tbaa !181, !range !204, !noundef !205
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %31, label %38

31:                                               ; preds = %25
  %32 = load ptr, ptr @set_default, align 8, !tbaa !22
  %33 = load ptr, ptr @shapes, align 8, !tbaa !172
  %34 = ptrtoint ptr %33 to i64
  %35 = sub i64 %10, %34
  %36 = sdiv exact i64 %35, 24
  %37 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  tail call void %32(i64 noundef %36, i64 noundef %12, ptr noundef %37) #47
  br label %59

38:                                               ; preds = %25
  %39 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.152)
  br i1 %39, label %40, label %59

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 ptrtoint (ptr @.str.8 to i64), ptr %41, align 8, !tbaa !20
  br label %59

42:                                               ; preds = %16
  %43 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.152)
  br i1 %43, label %44, label %50

44:                                               ; preds = %42
  %45 = load ptr, ptr @sql_column_text, align 8, !tbaa !22
  %46 = tail call ptr %45(ptr noundef %1, i32 noundef %22) #47
  %47 = tail call ptr @rt_copy(ptr noundef %46)
  %48 = ptrtoint ptr %47 to i64
  %49 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %48, ptr %49, align 8, !tbaa !20
  br label %59

50:                                               ; preds = %42
  %51 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.155)
  %52 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  br i1 %51, label %53, label %56

53:                                               ; preds = %50
  %54 = load ptr, ptr @sql_column_double, align 8, !tbaa !22
  %55 = tail call double %54(ptr noundef %1, i32 noundef %22) #47
  store double %55, ptr %52, align 8
  br label %59

56:                                               ; preds = %50
  %57 = load ptr, ptr @sql_column_int64, align 8, !tbaa !22
  %58 = tail call i64 %57(ptr noundef %1, i32 noundef %22) #47
  store i64 %58, ptr %52, align 8, !tbaa !20
  br label %59

59:                                               ; preds = %44, %56, %53, %31, %40, %38
  %60 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !223
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @no_row(ptr noundef %0, i64 noundef %1, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @find_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #38 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load ptr, ptr %4, align 8, !tbaa !215
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.48, ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.49)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load ptr, ptr %8, align 8, !tbaa !214
  %10 = load ptr, ptr %9, align 8, !tbaa !201
  %11 = tail call fastcc ptr @quoted(ptr noundef %10)
  %12 = tail call ptr @rt_join(ptr noundef %11, ptr noundef nonnull @.str.63)
  %13 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %12)
  %14 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %13, ptr noundef nonnull @.str.45, i32 noundef %2)
  %15 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !22
  %16 = tail call i32 %15(ptr noundef %14, i32 noundef 1, i64 noundef %1) #47
  %17 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %14, i32 noundef %2)
  br i1 %17, label %18, label %22

18:                                               ; preds = %3
  %19 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %14)
  %20 = load ptr, ptr @sql_finalize, align 8, !tbaa !22
  %21 = tail call i32 %20(ptr noundef %14) #47
  br label %22

22:                                               ; preds = %3, %18
  %23 = phi ptr [ %19, %18 ], [ null, %3 ]
  ret ptr %23
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #40 {
  store i32 404, ptr @next_status, align 4, !tbaa !6
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !214
  %6 = load ptr, ptr %5, align 8, !tbaa !201
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.203, ptr noundef %6)
  %8 = tail call ptr @rt_int_text(i64 noundef %1)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.204, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %9)
  tail call void @rt_fail(ptr noundef %10, i32 noundef %2) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_has(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp ne ptr %4, null
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_add(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !214
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !216
  %10 = getelementptr inbounds i64, ptr %1, i64 %9
  %11 = load i64, ptr %10, align 8, !tbaa !20
  %12 = icmp eq i64 %11, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.54)
  %13 = load ptr, ptr %7, align 8, !tbaa !201
  %14 = tail call fastcc ptr @quoted(ptr noundef %13)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %14)
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 16
  br label %18

18:                                               ; preds = %38, %3
  %19 = phi i64 [ 0, %3 ], [ %39, %38 ]
  %20 = load i64, ptr %15, align 8, !tbaa !188
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = load i64, ptr %16, align 8, !tbaa !192
  %24 = icmp eq i64 %23, 0
  br i1 %24, label %42, label %40

25:                                               ; preds = %18
  %26 = load i64, ptr %8, align 8, !tbaa !216
  %27 = icmp eq i64 %19, %26
  %28 = select i1 %27, i1 %12, i1 false
  br i1 %28, label %38, label %29

29:                                               ; preds = %25
  %30 = load i64, ptr %16, align 8, !tbaa !192
  %31 = icmp eq i64 %30, 0
  %32 = select i1 %31, ptr @.str.41, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %32)
  %33 = load ptr, ptr %17, align 8, !tbaa !190
  %34 = getelementptr inbounds nuw %struct.Field, ptr %33, i64 %19
  %35 = load ptr, ptr %34, align 8, !tbaa !178
  %36 = tail call fastcc ptr @quoted(ptr noundef %35)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %36)
  %37 = select i1 %31, ptr @.str.56, ptr @.str.55
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %37)
  br label %38

38:                                               ; preds = %25, %29
  %39 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !224

40:                                               ; preds = %22
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.57)
  %41 = load ptr, ptr %5, align 8, !tbaa !183
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %41)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.43)
  br label %44

42:                                               ; preds = %22
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.58)
  %43 = load ptr, ptr %5, align 8, !tbaa !183
  br label %44

44:                                               ; preds = %42, %40
  %45 = phi ptr [ %43, %42 ], [ %41, %40 ]
  tail call void @free(ptr noundef %45) #47
  %46 = call fastcc ptr @take_text(ptr noundef %4)
  %47 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %46, ptr noundef nonnull @.str.59, i32 noundef %2)
  br label %48

48:                                               ; preds = %67, %44
  %49 = phi i32 [ 1, %44 ], [ %68, %67 ]
  %50 = phi i64 [ 0, %44 ], [ %69, %67 ]
  %51 = load i64, ptr %15, align 8, !tbaa !188
  %52 = icmp slt i64 %50, %51
  br i1 %52, label %55, label %53

53:                                               ; preds = %48
  %54 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %47, i32 noundef %2)
  br i1 %12, label %70, label %77

55:                                               ; preds = %48
  %56 = load i64, ptr %8, align 8, !tbaa !216
  %57 = icmp eq i64 %50, %56
  %58 = select i1 %57, i1 %12, i1 false
  br i1 %58, label %67, label %59

59:                                               ; preds = %55
  %60 = add nsw i32 %49, 1
  %61 = getelementptr inbounds nuw i64, ptr %1, i64 %50
  %62 = load i64, ptr %61, align 8, !tbaa !20
  %63 = load ptr, ptr %17, align 8, !tbaa !190
  %64 = getelementptr inbounds nuw %struct.Field, ptr %63, i64 %50
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %66 = load ptr, ptr %65, align 8, !tbaa !180
  tail call fastcc void @bind_value(ptr noundef %47, i32 noundef %49, i64 noundef %62, ptr noundef %66)
  br label %67

67:                                               ; preds = %59, %55
  %68 = phi i32 [ %49, %55 ], [ %60, %59 ]
  %69 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !225

70:                                               ; preds = %53
  %71 = load ptr, ptr @sql_last_insert_rowid, align 8, !tbaa !22
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !213
  %74 = tail call i64 %71(ptr noundef %73) #47
  %75 = load i64, ptr %8, align 8, !tbaa !216
  %76 = getelementptr inbounds i64, ptr %1, i64 %75
  store i64 %74, ptr %76, align 8, !tbaa !20
  br label %77

77:                                               ; preds = %70, %53
  %78 = load i64, ptr %8, align 8, !tbaa !216
  %79 = getelementptr inbounds i64, ptr %1, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret i64 %80
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_save(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca %struct.Buffer, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load ptr, ptr %5, align 8, !tbaa !214
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.60)
  %7 = load ptr, ptr %6, align 8, !tbaa !201
  %8 = tail call fastcc ptr @quoted(ptr noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %8)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 16
  br label %11

11:                                               ; preds = %18, %3
  %12 = phi i64 [ 0, %3 ], [ %25, %18 ]
  %13 = load i64, ptr %9, align 8, !tbaa !188
  %14 = icmp slt i64 %12, %13
  br i1 %14, label %18, label %15

15:                                               ; preds = %11
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.63)
  %16 = call fastcc ptr @take_text(ptr noundef %4)
  %17 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %16, ptr noundef nonnull @.str.64, i32 noundef %2)
  br label %26

18:                                               ; preds = %11
  %19 = icmp eq i64 %12, 0
  %20 = select i1 %19, ptr @.str.61, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %20)
  %21 = load ptr, ptr %10, align 8, !tbaa !190
  %22 = getelementptr inbounds nuw %struct.Field, ptr %21, i64 %12
  %23 = load ptr, ptr %22, align 8, !tbaa !178
  %24 = tail call fastcc ptr @quoted(ptr noundef %23)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %24)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.62)
  %25 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !226

26:                                               ; preds = %45, %15
  %27 = phi i64 [ %46, %45 ], [ 0, %15 ]
  %28 = load i64, ptr %9, align 8, !tbaa !188
  %29 = icmp sgt i64 %28, %27
  br i1 %29, label %45, label %30

30:                                               ; preds = %26
  %31 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !22
  %32 = trunc i64 %28 to i32
  %33 = add nsw i32 %32, 1
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %35 = load i64, ptr %34, align 8, !tbaa !216
  %36 = getelementptr inbounds i64, ptr %1, i64 %35
  %37 = load i64, ptr %36, align 8, !tbaa !20
  %38 = tail call i32 %31(ptr noundef %17, i32 noundef %33, i64 noundef %37) #47
  %39 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %17, i32 noundef %2)
  %40 = load ptr, ptr @sql_changes, align 8, !tbaa !22
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %42 = load ptr, ptr %41, align 8, !tbaa !213
  %43 = tail call i32 %40(ptr noundef %42) #47
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %54, label %58

45:                                               ; preds = %26
  %46 = add nuw nsw i64 %27, 1
  %47 = getelementptr inbounds nuw i64, ptr %1, i64 %27
  %48 = load i64, ptr %47, align 8, !tbaa !20
  %49 = load ptr, ptr %10, align 8, !tbaa !190
  %50 = getelementptr inbounds nuw %struct.Field, ptr %49, i64 %27
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %52 = load ptr, ptr %51, align 8, !tbaa !180
  %53 = trunc nuw i64 %46 to i32
  tail call fastcc void @bind_value(ptr noundef %17, i32 noundef %53, i64 noundef %48, ptr noundef %52)
  br label %26, !llvm.loop !227

54:                                               ; preds = %30
  %55 = load i64, ptr %34, align 8, !tbaa !216
  %56 = getelementptr inbounds i64, ptr %1, i64 %55
  %57 = load i64, ptr %56, align 8, !tbaa !20
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %57, i32 noundef %2) #60
  unreachable

58:                                               ; preds = %30
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_remove(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !214
  %6 = load ptr, ptr %5, align 8, !tbaa !201
  %7 = tail call fastcc ptr @quoted(ptr noundef %6)
  %8 = tail call ptr @rt_join(ptr noundef nonnull @.str.65, ptr noundef %7)
  %9 = tail call ptr @rt_join(ptr noundef %8, ptr noundef nonnull @.str.63)
  %10 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %9, ptr noundef nonnull @.str.66, i32 noundef %2)
  %11 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !22
  %12 = tail call i32 %11(ptr noundef %10, i32 noundef 1, i64 noundef %1) #47
  %13 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %10, i32 noundef %2)
  %14 = load ptr, ptr @sql_changes, align 8, !tbaa !22
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !213
  %17 = tail call i32 %14(ptr noundef %16) #47
  %18 = icmp sgt i32 %17, 0
  %19 = zext i1 %18 to i64
  ret i64 %19
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_count(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !214
  %5 = load ptr, ptr %4, align 8, !tbaa !201
  %6 = tail call fastcc ptr @quoted(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.67, ptr noundef %6)
  %8 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %7, ptr noundef nonnull @.str.45, i32 noundef %1)
  %9 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %8, i32 noundef %1)
  %10 = load ptr, ptr @sql_column_int64, align 8, !tbaa !22
  %11 = tail call i64 %10(ptr noundef %8, i32 noundef 0) #47
  %12 = load ptr, ptr @sql_finalize, align 8, !tbaa !22
  %13 = tail call i32 %12(ptr noundef %8) #47
  ret i64 %11
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !213
  tail call fastcc void @run_sql(ptr noundef %4, ptr noundef nonnull @.str.68, i32 noundef %1)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_keep(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !213
  tail call fastcc void @run_sql(ptr noundef %4, ptr noundef nonnull @.str.69, i32 noundef %1)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_undo(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #38 {
  %3 = load ptr, ptr @problem, align 8, !tbaa !15
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !213
  tail call fastcc void @run_sql(ptr noundef %5, ptr noundef nonnull @.str.70, i32 noundef %1)
  store ptr %3, ptr @problem, align 8, !tbaa !15
  ret void
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_again() local_unnamed_addr #40 {
  %1 = load i32, ptr @problem_status, align 4, !tbaa !6
  store i32 %1, ptr @next_status, align 4, !tbaa !6
  %2 = load ptr, ptr @problem, align 8, !tbaa !15
  %3 = load i32, ptr @problem_line, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %2, i32 noundef %3) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_send(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #38 {
  %6 = alloca [16 x i8], align 1
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca [18 x ptr], align 8
  %9 = alloca [5 x ptr], align 8
  %10 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(9) @.str.71, i64 noundef 8) #64
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %5
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.72, i64 noundef 7) #64
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %12, %5
  %16 = tail call ptr @strpbrk(ptr noundef nonnull %1, ptr noundef nonnull @.str.73) #64
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %15, %12
  %19 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %1)
  %20 = tail call ptr @rt_join(ptr noundef %19, ptr noundef nonnull @.str.74)
  tail call void @rt_fail(ptr noundef %20, i32 noundef %4) #60
  unreachable

21:                                               ; preds = %15
  %22 = tail call fastcc i1 @is_token(ptr noundef %0)
  br i1 %22, label %24, label %23

23:                                               ; preds = %21
  tail call void @rt_fail(ptr noundef nonnull @.str.75, i32 noundef %4) #60
  unreachable

24:                                               ; preds = %21
  tail call fastcc void @check_headers(ptr noundef %3, i32 noundef %4)
  %25 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.76) #64
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 24
  br label %27

27:                                               ; preds = %36, %24
  %28 = phi i64 [ -1, %24 ], [ %30, %36 ]
  %29 = add nsw i64 %28, 1
  %30 = tail call i64 @rt_map_next(ptr noundef %3, i64 noundef %29)
  %31 = icmp sgt i64 %30, -1
  br i1 %31, label %36, label %32

32:                                               ; preds = %27
  %33 = icmp eq i32 %25, 0
  %34 = load i8, ptr %2, align 1, !tbaa !19
  %35 = icmp eq i8 %34, 0
  br i1 %35, label %53, label %46

36:                                               ; preds = %27
  %37 = load ptr, ptr %26, align 8, !tbaa !110
  %38 = getelementptr inbounds nuw %struct.Entry, ptr %37, i64 %30
  %39 = load i64, ptr %38, align 8, !tbaa !113
  %40 = inttoptr i64 %39 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %40)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.4)
  %41 = load ptr, ptr %26, align 8, !tbaa !110
  %42 = getelementptr inbounds nuw %struct.Entry, ptr %41, i64 %30
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !121
  %45 = inttoptr i64 %44 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %45)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.5)
  br label %27, !llvm.loop !228

46:                                               ; preds = %32
  %47 = tail call fastcc i1 @has_header(ptr noundef %3)
  br i1 %47, label %53, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %2, align 1, !tbaa !19
  %50 = and i8 %49, -33
  %51 = icmp eq i8 %50, 91
  %52 = select i1 %51, ptr @.str.78, ptr @.str.79
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %52)
  br label %53

53:                                               ; preds = %48, %46, %32
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %6, ptr noundef nonnull align 1 dereferenceable(16) @__const.temporary_folder.name, i64 16, i1 false)
  %54 = call ptr @mkdtemp(ptr noundef nonnull %6) #47
  %55 = icmp eq ptr %54, null
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  call void @rt_fail(ptr noundef nonnull @.str.207, i32 noundef %4) #60
  unreachable

57:                                               ; preds = %53
  %58 = call ptr @rt_copy(ptr noundef nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  %59 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.80)
  %60 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.81)
  %61 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.82)
  %62 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.83)
  %63 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.84)
  %64 = call fastcc i1 @write_file(ptr noundef %59, ptr noundef nonnull %2)
  br i1 %64, label %65, label %70

65:                                               ; preds = %57
  %66 = call fastcc ptr @take_text(ptr noundef %7)
  %67 = call fastcc i1 @write_file(ptr noundef %60, ptr noundef %66)
  br i1 %67, label %68, label %70

68:                                               ; preds = %65
  %69 = call fastcc i1 @write_file(ptr noundef %61, ptr noundef nonnull @.str.8)
  br label %70

70:                                               ; preds = %68, %65, %57
  %71 = phi i1 [ false, %65 ], [ false, %57 ], [ %69, %68 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #47
  store ptr @.str.85, ptr %8, align 8, !tbaa !15
  %72 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr @.str.86, ptr %72, align 8, !tbaa !15
  %73 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr @.str.87, ptr %73, align 8, !tbaa !15
  %74 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr @.str.88, ptr %74, align 8, !tbaa !15
  %75 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr @.str.89, ptr %75, align 8, !tbaa !15
  %76 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr @.str.90, ptr %76, align 8, !tbaa !15
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 48
  store ptr @.str.91, ptr %77, align 8, !tbaa !15
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 56
  store ptr @.str.92, ptr %78, align 8, !tbaa !15
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 64
  store ptr @.str.93, ptr %79, align 8, !tbaa !15
  %80 = getelementptr inbounds nuw i8, ptr %8, i64 72
  store ptr @.str.92, ptr %80, align 8, !tbaa !15
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 80
  store ptr @.str.94, ptr %81, align 8, !tbaa !15
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 88
  %83 = call ptr @rt_join(ptr noundef nonnull @.str.95, ptr noundef %60)
  store ptr %83, ptr %82, align 8, !tbaa !15
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 96
  store ptr @.str.96, ptr %84, align 8, !tbaa !15
  %85 = getelementptr inbounds nuw i8, ptr %8, i64 104
  store ptr %62, ptr %85, align 8, !tbaa !15
  %86 = getelementptr inbounds nuw i8, ptr %8, i64 112
  store ptr @.str.97, ptr %86, align 8, !tbaa !15
  %87 = getelementptr inbounds nuw i8, ptr %8, i64 120
  store ptr %61, ptr %87, align 8, !tbaa !15
  %88 = getelementptr inbounds nuw i8, ptr %8, i64 128
  store ptr @.str.98, ptr %88, align 8, !tbaa !15
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 136
  store ptr %1, ptr %89, align 8, !tbaa !15
  %90 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %91

91:                                               ; preds = %97, %70
  %92 = phi i64 [ 0, %70 ], [ %101, %97 ]
  %93 = icmp eq i64 %92, 18
  br i1 %93, label %94, label %97

94:                                               ; preds = %91
  %95 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(5) @.str.99) #64
  %96 = icmp eq i32 %95, 0
  br i1 %96, label %108, label %102

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw ptr, ptr %8, i64 %92
  %99 = load ptr, ptr %98, align 8, !tbaa !15
  %100 = ptrtoint ptr %99 to i64
  call void @rt_list_add(ptr noundef %90, i64 noundef %100)
  %101 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !229

102:                                              ; preds = %94
  br i1 %33, label %103, label %106

103:                                              ; preds = %102
  %104 = load i8, ptr %2, align 1, !tbaa !19
  %105 = icmp eq i8 %104, 0
  br i1 %105, label %110, label %106

106:                                              ; preds = %103, %102
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.101 to i64))
  %107 = ptrtoint ptr %0 to i64
  br label %108

108:                                              ; preds = %94, %106
  %109 = phi i64 [ %107, %106 ], [ ptrtoint (ptr @.str.100 to i64), %94 ]
  call void @rt_list_add(ptr noundef %90, i64 noundef %109)
  br i1 %33, label %110, label %111

110:                                              ; preds = %103, %108
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.102 to i64))
  br label %111

111:                                              ; preds = %110, %108
  %112 = load i8, ptr %2, align 1, !tbaa !19
  %113 = icmp eq i8 %112, 0
  br i1 %113, label %117, label %114

114:                                              ; preds = %111
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.103 to i64))
  %115 = call ptr @rt_join(ptr noundef nonnull @.str.95, ptr noundef %59)
  %116 = ptrtoint ptr %115 to i64
  call void @rt_list_add(ptr noundef %90, i64 noundef %116)
  br label %117

117:                                              ; preds = %114, %111
  br i1 %71, label %118, label %120

118:                                              ; preds = %117
  %119 = call fastcc i64 @run_program(ptr noundef %90, ptr noundef nonnull @.str.8, ptr noundef %63)
  br label %120

120:                                              ; preds = %117, %118
  %121 = phi i64 [ %119, %118 ], [ 1, %117 ]
  %122 = call fastcc ptr @read_file(ptr noundef %61)
  %123 = call fastcc ptr @read_file(ptr noundef %62)
  %124 = call fastcc ptr @read_file(ptr noundef %63)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #47
  store ptr %59, ptr %9, align 8, !tbaa !15
  %125 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store ptr %60, ptr %125, align 8, !tbaa !15
  %126 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store ptr %61, ptr %126, align 8, !tbaa !15
  %127 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store ptr %62, ptr %127, align 8, !tbaa !15
  %128 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store ptr %63, ptr %128, align 8, !tbaa !15
  br label %129

129:                                              ; preds = %134, %120
  %130 = phi i64 [ %138, %134 ], [ 0, %120 ]
  %131 = icmp eq i64 %130, 5
  br i1 %131, label %132, label %134

132:                                              ; preds = %129
  %133 = call i32 @rmdir(ptr noundef %58) #47
  switch i64 %121, label %140 [
    i64 -1, label %139
    i64 127, label %139
    i64 0, label %155
  ]

134:                                              ; preds = %129
  %135 = getelementptr inbounds nuw ptr, ptr %9, i64 %130
  %136 = load ptr, ptr %135, align 8, !tbaa !15
  %137 = call i64 @rt_delete_file(ptr noundef %136)
  %138 = add nuw nsw i64 %130, 1
  br label %129, !llvm.loop !230

139:                                              ; preds = %132, %132
  call void @rt_fail(ptr noundef nonnull @.str.104, i32 noundef %4) #60
  unreachable

140:                                              ; preds = %132
  %141 = icmp eq ptr %124, null
  br i1 %141, label %144, label %142

142:                                              ; preds = %140
  %143 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %124, ptr noundef nonnull dereferenceable(1) @.str.105) #64
  br label %144

144:                                              ; preds = %140, %142
  %145 = phi ptr [ %143, %142 ], [ null, %140 ]
  %146 = call ptr @rt_join(ptr noundef nonnull @.str.106, ptr noundef nonnull %1)
  %147 = icmp eq ptr %145, null
  br i1 %147, label %151, label %148

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 2
  %150 = call ptr @rt_trim(ptr noundef nonnull %149)
  br label %151

151:                                              ; preds = %144, %148
  %152 = phi ptr [ %150, %148 ], [ @.str.107, %144 ]
  %153 = call ptr @rt_join(ptr noundef nonnull @.str.4, ptr noundef %152)
  %154 = call ptr @rt_join(ptr noundef %146, ptr noundef %153)
  call void @rt_fail(ptr noundef %154, i32 noundef %4) #60
  unreachable

155:                                              ; preds = %132
  %156 = icmp eq ptr %122, null
  br i1 %156, label %157, label %159

157:                                              ; preds = %155
  %158 = call ptr @rt_join(ptr noundef nonnull %1, ptr noundef nonnull @.str.108)
  call void @rt_fail(ptr noundef %158, i32 noundef %4) #60
  unreachable

159:                                              ; preds = %155
  %160 = call fastcc ptr @rt_alloc(i64 noundef 24, i1 noundef true)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  store ptr %122, ptr %161, align 8, !tbaa !231
  %162 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %163 = getelementptr inbounds nuw i8, ptr %160, i64 16
  store ptr %162, ptr %163, align 8, !tbaa !234
  %164 = icmp eq ptr %123, null
  %165 = select i1 %164, ptr @.str.8, ptr %123
  br label %166

166:                                              ; preds = %197, %159
  %167 = phi ptr [ %165, %159 ], [ %200, %197 ]
  %168 = load i8, ptr %167, align 1, !tbaa !19
  %169 = icmp eq i8 %168, 0
  br i1 %169, label %170, label %171

170:                                              ; preds = %166
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #47
  ret ptr %160

171:                                              ; preds = %166
  %172 = call i64 @strcspn(ptr noundef nonnull %167, ptr noundef nonnull @.str.109) #64
  %173 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %167, ptr noundef nonnull dereferenceable(6) @.str.110, i64 noundef 5) #64
  %174 = icmp eq i32 %173, 0
  br i1 %174, label %175, label %180

175:                                              ; preds = %171
  %176 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  store ptr %176, ptr %163, align 8, !tbaa !234
  %177 = call i64 @strcspn(ptr noundef nonnull %167, ptr noundef nonnull @.str.17) #64
  %178 = getelementptr inbounds nuw i8, ptr %167, i64 %177
  %179 = call i64 @strtoll(ptr noundef nonnull captures(none) %178, ptr noundef null, i32 noundef 10) #47
  store i64 %179, ptr %160, align 8, !tbaa !235
  br label %197

180:                                              ; preds = %171
  %181 = call ptr @memchr(ptr noundef nonnull %167, i32 noundef 58, i64 noundef %172) #64
  %182 = icmp eq ptr %181, null
  br i1 %182, label %197, label %183

183:                                              ; preds = %180
  %184 = call i64 @strcspn(ptr noundef nonnull %167, ptr noundef nonnull @.str.111) #64
  %185 = getelementptr inbounds nuw i8, ptr %167, i64 %184
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 1
  %187 = xor i64 %184, -1
  %188 = add i64 %172, %187
  %189 = call fastcc ptr @copy_part(ptr noundef nonnull %186, i64 noundef %188)
  %190 = call ptr @rt_trim(ptr noundef %189)
  %191 = load ptr, ptr %163, align 8, !tbaa !234
  %192 = call fastcc ptr @copy_part(ptr noundef nonnull %167, i64 noundef %184)
  %193 = call ptr @rt_lower(ptr noundef %192)
  %194 = ptrtoint ptr %193 to i64
  %195 = ptrtoint ptr %190 to i64
  %196 = call ptr @rt_map_place(ptr noundef %191, i64 noundef %194)
  store i64 %195, ptr %196, align 8, !tbaa !20
  br label %197

197:                                              ; preds = %180, %183, %175
  %198 = getelementptr inbounds nuw i8, ptr %167, i64 %172
  %199 = call i64 @strspn(ptr noundef nonnull %198, ptr noundef nonnull @.str.109) #64
  %200 = getelementptr inbounds nuw i8, ptr %198, i64 %199
  br label %166, !llvm.loop !236
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i1 @is_token(ptr noundef readonly captures(none) %0) unnamed_addr #43 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strspn(ptr noundef nonnull %0, ptr noundef nonnull @.str.205) #64
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i1 [ false, %1 ], [ %8, %4 ]
  ret i1 %10
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @check_headers(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %4

4:                                                ; preds = %16, %2
  %5 = phi i64 [ -1, %2 ], [ %7, %16 ]
  %6 = add nsw i64 %5, 1
  %7 = tail call i64 @rt_map_next(ptr noundef %0, i64 noundef %6)
  %8 = icmp sgt i64 %7, -1
  br i1 %8, label %10, label %9

9:                                                ; preds = %4
  ret void

10:                                               ; preds = %4
  %11 = load ptr, ptr %3, align 8, !tbaa !110
  %12 = getelementptr inbounds nuw %struct.Entry, ptr %11, i64 %7
  %13 = load i64, ptr %12, align 8, !tbaa !113
  %14 = inttoptr i64 %13 to ptr
  %15 = tail call fastcc i1 @is_token(ptr noundef %14)
  br i1 %15, label %16, label %22

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !121
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call ptr @strpbrk(ptr noundef %19, ptr noundef nonnull @.str.109) #64
  %21 = icmp eq ptr %20, null
  br i1 %21, label %4, label %22, !llvm.loop !237

22:                                               ; preds = %16, %10
  %23 = tail call ptr @rt_join(ptr noundef nonnull @.str.206, ptr noundef %14)
  tail call void @rt_fail(ptr noundef %23, i32 noundef %1) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @has_header(ptr noundef readonly captures(none) %0) unnamed_addr #38 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %3

3:                                                ; preds = %8, %1
  %4 = phi i64 [ -1, %1 ], [ %6, %8 ]
  %5 = add nsw i64 %4, 1
  %6 = tail call i64 @rt_map_next(ptr noundef %0, i64 noundef %5)
  %7 = icmp sgt i64 %6, -1
  br i1 %7, label %8, label %16

8:                                                ; preds = %3
  %9 = load ptr, ptr %2, align 8, !tbaa !110
  %10 = getelementptr inbounds nuw %struct.Entry, ptr %9, i64 %6
  %11 = load i64, ptr %10, align 8, !tbaa !113
  %12 = inttoptr i64 %11 to ptr
  %13 = tail call ptr @rt_lower(ptr noundef %12)
  %14 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(13) @.str.77) #64
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %3, !llvm.loop !238

16:                                               ; preds = %3, %8
  ret i1 %7
}

; Function Attrs: minsize nofree nounwind uwtable
define internal fastcc noundef i1 @write_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #44 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.28)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %7 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %6, ptr noundef nonnull %3)
  %8 = icmp eq i64 %7, %6
  %9 = tail call i32 @fclose(ptr noundef nonnull %3)
  %10 = icmp eq i32 %9, 0
  %11 = and i1 %8, %10
  br label %12

12:                                               ; preds = %2, %5
  %13 = phi i1 [ %11, %5 ], [ false, %2 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @read_file(ptr noundef readonly captures(none) %0) unnamed_addr #38 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4096 x i8], align 1
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.23)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %19, label %6

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  br label %7

7:                                                ; preds = %10, %6
  %8 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %7
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %3, i64 noundef %8)
  br label %7, !llvm.loop !239

11:                                               ; preds = %7
  %12 = tail call i32 @fclose(ptr noundef nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !192
  %15 = call fastcc ptr @take_text(ptr noundef %2)
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %15) #64
  %17 = icmp eq i64 %16, %14
  %18 = select i1 %17, ptr %15, ptr null
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  br label %19

19:                                               ; preds = %1, %11
  %20 = phi ptr [ %18, %11 ], [ null, %1 ]
  ret ptr %20
}

; Function Attrs: nofree nounwind
declare noundef i32 @rmdir(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @memchr(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: minsize nounwind uwtable
define internal void @rt_open(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #38 {
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = alloca i32, align 4
  %6 = alloca [128 x i8], align 1
  %7 = add i64 %0, -65536
  %8 = icmp ult i64 %7, -65535
  br i1 %8, label %9, label %10

9:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.112, i32 noundef %2) #60
  unreachable

10:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %11, i8 0, i64 12, i1 false)
  store i16 2, ptr %4, align 4, !tbaa !19
  %12 = trunc nuw i64 %0 to i16
  %13 = tail call noundef i16 @llvm.bswap.i16(i16 range(i16 1, 0) %12)
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %13, ptr %14, align 2, !tbaa !19
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(10) @.str.113) #64
  %16 = icmp eq i32 %15, 0
  %17 = select i1 %16, ptr @.str.114, ptr %1
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %19 = call i32 @inet_pton(i32 noundef 2, ptr noundef nonnull %17, ptr noundef nonnull %18) #47
  %20 = icmp eq i32 %19, 1
  br i1 %20, label %22, label %21

21:                                               ; preds = %10
  call void @rt_fail(ptr noundef nonnull @.str.115, i32 noundef %2) #60
  unreachable

22:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  store i32 1, ptr %5, align 4, !tbaa !6
  %23 = call i32 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 0) #47
  store i32 %23, ptr @listener, align 4, !tbaa !6
  %24 = call i32 @setsockopt(i32 noundef %23, i32 noundef 1, i32 noundef 2, ptr noundef nonnull %5, i32 noundef 4) #47
  %25 = load i32, ptr @listener, align 4, !tbaa !6
  %26 = call i32 (i32, i32, ...) @fcntl(i32 noundef %25, i32 noundef 2, i32 noundef 1) #47
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #47
  %27 = load i32, ptr @listener, align 4, !tbaa !6
  %28 = icmp eq i32 %27, -1
  br i1 %28, label %36, label %29

29:                                               ; preds = %22
  %30 = call i32 @bind(i32 noundef %27, ptr nonnull %4, i32 noundef 16) #47
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = load i32, ptr @listener, align 4, !tbaa !6
  %34 = call i32 @listen(i32 noundef %33, i32 noundef 128) #47
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %32, %29, %22
  %37 = trunc nuw nsw i64 %0 to i32
  %38 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.116, i32 noundef %37)
  call void @rt_fail(ptr noundef nonnull %6, i32 noundef %2) #60
  unreachable

39:                                               ; preds = %32
  %40 = load i32, ptr @listener, align 4, !tbaa !6
  call fastcc void @never_wait(i32 noundef %40)
  %41 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.118) #64
  %42 = icmp eq i32 %41, 0
  %43 = select i1 %42, ptr @.str.113, ptr %1
  %44 = trunc nuw nsw i64 %0 to i32
  %45 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.117, ptr noundef nonnull %43, i32 noundef %44)
  %46 = load ptr, ptr @stdout, align 8, !tbaa !17
  %47 = call i32 @fputs(ptr noundef nonnull %6, ptr noundef %46)
  %48 = load ptr, ptr @stdout, align 8, !tbaa !17
  %49 = call i32 @fflush(ptr noundef %48)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  ret void
}

; Function Attrs: nounwind
declare i32 @inet_pton(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @socket(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @setsockopt(i32 noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #33

declare i32 @fcntl(i32 noundef, i32 noundef, ...) local_unnamed_addr #35

; Function Attrs: nounwind
declare i32 @bind(i32 noundef, ptr, i32 noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @listen(i32 noundef, i32 noundef) local_unnamed_addr #33

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @never_wait(i32 noundef %0) unnamed_addr #38 {
  %2 = tail call i32 (i32, i32, ...) @fcntl(i32 noundef %0, i32 noundef 3, i32 noundef 0) #47
  %3 = or i32 %2, 2048
  %4 = tail call i32 (i32, i32, ...) @fcntl(i32 noundef %0, i32 noundef 4, i32 noundef %3) #47
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_next_request(ptr noundef readonly captures(none) %0) local_unnamed_addr #38 {
  %2 = alloca i32, align 4
  %3 = alloca [16384 x i8], align 1
  %4 = alloca ptr, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %6

6:                                                ; preds = %451, %1
  store ptr null, ptr @asking, align 8, !tbaa !240
  br label %7

7:                                                ; preds = %379, %6
  %8 = phi i32 [ 0, %6 ], [ %380, %379 ]
  %9 = load i32, ptr @connection_count, align 4, !tbaa !6
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %381

11:                                               ; preds = %7
  %12 = load i32, ptr @next_turn, align 4, !tbaa !6
  %13 = add nsw i32 %12, %8
  %14 = srem i32 %13, %9
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %15
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 40
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 72
  %21 = add nsw i32 %14, 1
  br label %22

22:                                               ; preds = %376, %11
  %23 = load i64, ptr %17, align 8, !tbaa !242
  %24 = icmp eq i64 %23, 0
  br i1 %24, label %25, label %379

25:                                               ; preds = %22
  %26 = load i64, ptr %19, align 8, !tbaa !244
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %379, label %28

28:                                               ; preds = %25
  %29 = load i8, ptr %20, align 8, !tbaa !245, !range !204, !noundef !205
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %254, label %31

31:                                               ; preds = %28
  %32 = load ptr, ptr %18, align 8, !tbaa !246
  %33 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %32, ptr noundef nonnull dereferenceable(1) @.str.208) #64
  %34 = icmp eq ptr %33, null
  br i1 %34, label %35, label %42

35:                                               ; preds = %31
  %36 = icmp ugt i64 %26, 65536
  br i1 %36, label %37, label %38

37:                                               ; preds = %35
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 431)
  br label %254

38:                                               ; preds = %35
  %39 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %32) #64
  %40 = icmp eq i64 %39, %26
  br i1 %40, label %254, label %41

41:                                               ; preds = %38
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

42:                                               ; preds = %31
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 4
  %44 = ptrtoint ptr %43 to i64
  %45 = ptrtoint ptr %32 to i64
  %46 = sub i64 %44, %45
  %47 = icmp ugt i64 %46, 65536
  br i1 %47, label %48, label %49

48:                                               ; preds = %42
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 431)
  br label %254

49:                                               ; preds = %42
  %50 = add nsw i64 %46, -2
  %51 = call fastcc ptr @copy_part(ptr noundef nonnull %32, i64 noundef %50)
  %52 = call i64 @strcspn(ptr noundef %51, ptr noundef nonnull @.str.209) #64
  %53 = icmp eq i64 %52, 0
  br i1 %53, label %58, label %54

54:                                               ; preds = %49
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 %52
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = icmp eq i8 %56, 32
  br i1 %57, label %59, label %58

58:                                               ; preds = %54, %49
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 1
  %61 = call i64 @strcspn(ptr noundef nonnull %60, ptr noundef nonnull @.str.209) #64
  %62 = load i8, ptr %60, align 1, !tbaa !19
  %63 = icmp eq i8 %62, 47
  br i1 %63, label %64, label %68

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 %61
  %66 = load i8, ptr %65, align 1, !tbaa !19
  %67 = icmp eq i8 %66, 32
  br i1 %67, label %69, label %68

68:                                               ; preds = %64, %59
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

69:                                               ; preds = %64
  %70 = getelementptr inbounds nuw i8, ptr %65, i64 1
  %71 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %70, ptr noundef nonnull dereferenceable(11) @.str.210, i64 noundef 10) #64
  %72 = icmp eq i32 %71, 0
  br i1 %72, label %77, label %73

73:                                               ; preds = %69
  %74 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %70, ptr noundef nonnull dereferenceable(11) @.str.211, i64 noundef 10) #64
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %77, label %76

76:                                               ; preds = %73
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

77:                                               ; preds = %73, %69
  %78 = call fastcc ptr @rt_alloc(i64 noundef 56, i1 noundef true)
  %79 = call fastcc ptr @copy_part(ptr noundef nonnull %51, i64 noundef %52)
  store ptr %79, ptr %78, align 8, !tbaa !247
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 16
  store ptr @.str.8, ptr %80, align 8, !tbaa !249
  %81 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 24
  store ptr %81, ptr %82, align 8, !tbaa !250
  %83 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %84 = getelementptr inbounds nuw i8, ptr %78, i64 32
  store ptr %83, ptr %84, align 8, !tbaa !251
  %85 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %86 = getelementptr inbounds nuw i8, ptr %78, i64 40
  store ptr %85, ptr %86, align 8, !tbaa !252
  br label %87

87:                                               ; preds = %94, %77
  %88 = phi i64 [ 0, %77 ], [ %95, %94 ]
  %89 = icmp eq i64 %88, %61
  br i1 %89, label %96, label %90

90:                                               ; preds = %87
  %91 = getelementptr inbounds nuw i8, ptr %60, i64 %88
  %92 = load i8, ptr %91, align 1, !tbaa !19
  %93 = icmp eq i8 %92, 63
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = add i64 %88, 1
  br label %87, !llvm.loop !253

96:                                               ; preds = %90, %87
  %97 = phi i64 [ %61, %87 ], [ %88, %90 ]
  %98 = call fastcc ptr @copy_part(ptr noundef nonnull %60, i64 noundef %97)
  %99 = getelementptr inbounds nuw i8, ptr %78, i64 8
  store ptr %98, ptr %99, align 8, !tbaa !254
  %100 = add i64 %97, 1
  br label %101

101:                                              ; preds = %147, %96
  %102 = phi i64 [ %100, %96 ], [ %149, %147 ]
  %103 = icmp ult i64 %102, %61
  br i1 %103, label %104, label %151

104:                                              ; preds = %101, %112
  %105 = phi i64 [ %113, %112 ], [ 0, %101 ]
  %106 = add nuw i64 %105, %102
  %107 = icmp ult i64 %106, %61
  br i1 %107, label %108, label %114

108:                                              ; preds = %104
  %109 = getelementptr inbounds nuw i8, ptr %60, i64 %106
  %110 = load i8, ptr %109, align 1, !tbaa !19
  %111 = icmp eq i8 %110, 38
  br i1 %111, label %114, label %112

112:                                              ; preds = %108
  %113 = add nuw i64 %105, 1
  br label %104, !llvm.loop !255

114:                                              ; preds = %108, %104
  %115 = getelementptr i8, ptr %60, i64 %102
  br label %116

116:                                              ; preds = %123, %114
  %117 = phi i64 [ 0, %114 ], [ %124, %123 ]
  %118 = icmp eq i64 %117, %105
  br i1 %118, label %125, label %119

119:                                              ; preds = %116
  %120 = getelementptr i8, ptr %115, i64 %117
  %121 = load i8, ptr %120, align 1, !tbaa !19
  %122 = icmp eq i8 %121, 61
  br i1 %122, label %125, label %123

123:                                              ; preds = %119
  %124 = add i64 %117, 1
  br label %116, !llvm.loop !256

125:                                              ; preds = %119, %116
  %126 = phi i64 [ %117, %119 ], [ %105, %116 ]
  %127 = icmp ult i64 %126, %105
  %128 = call fastcc ptr @decoded(ptr noundef nonnull %115, i64 noundef %126, i1 noundef true)
  br i1 %127, label %129, label %135

129:                                              ; preds = %125
  %130 = getelementptr inbounds nuw i8, ptr %115, i64 %126
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %132 = xor i64 %126, -1
  %133 = add i64 %105, %132
  %134 = call fastcc ptr @decoded(ptr noundef nonnull %131, i64 noundef %133, i1 noundef true)
  br label %135

135:                                              ; preds = %129, %125
  %136 = phi ptr [ %134, %129 ], [ @.str.8, %125 ]
  %137 = icmp ne ptr %128, null
  %138 = icmp ne ptr %136, null
  %139 = select i1 %137, i1 %138, i1 false
  br i1 %139, label %140, label %150

140:                                              ; preds = %135
  %141 = icmp eq i64 %105, 0
  br i1 %141, label %147, label %142

142:                                              ; preds = %140
  %143 = load ptr, ptr %84, align 8, !tbaa !251
  %144 = ptrtoint ptr %128 to i64
  %145 = ptrtoint ptr %136 to i64
  %146 = call ptr @rt_map_place(ptr noundef %143, i64 noundef %144)
  store i64 %145, ptr %146, align 8, !tbaa !20
  br label %147

147:                                              ; preds = %142, %140
  %148 = add i64 %102, 1
  %149 = add i64 %148, %105
  br label %101

150:                                              ; preds = %135
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

151:                                              ; preds = %101
  %152 = getelementptr inbounds nuw i8, ptr %65, i64 11
  br label %153

153:                                              ; preds = %212, %151
  %154 = phi i1 [ false, %151 ], [ %213, %212 ]
  %155 = phi i64 [ 0, %151 ], [ %214, %212 ]
  %156 = phi ptr [ %152, %151 ], [ %219, %212 ]
  %157 = load i8, ptr %156, align 1, !tbaa !19
  %158 = icmp eq i8 %157, 0
  br i1 %158, label %220, label %159

159:                                              ; preds = %153
  %160 = call i64 @strcspn(ptr noundef nonnull %156, ptr noundef nonnull @.str.109) #64
  br label %161

161:                                              ; preds = %168, %159
  %162 = phi i64 [ 0, %159 ], [ %169, %168 ]
  %163 = icmp eq i64 %162, %160
  br i1 %163, label %179, label %164

164:                                              ; preds = %161
  %165 = getelementptr inbounds nuw i8, ptr %156, i64 %162
  %166 = load i8, ptr %165, align 1, !tbaa !19
  %167 = icmp eq i8 %166, 58
  br i1 %167, label %170, label %168

168:                                              ; preds = %164
  %169 = add i64 %162, 1
  br label %161, !llvm.loop !257

170:                                              ; preds = %164
  %171 = getelementptr inbounds nuw i8, ptr %156, i64 %162
  %172 = getelementptr inbounds nuw i8, ptr %156, i64 %160
  %173 = load i8, ptr %172, align 1
  %174 = icmp eq i8 %173, 13
  br i1 %174, label %175, label %179

175:                                              ; preds = %170
  %176 = getelementptr inbounds nuw i8, ptr %172, i64 1
  %177 = load i8, ptr %176, align 1
  %178 = icmp eq i8 %177, 10
  br i1 %178, label %180, label %179

179:                                              ; preds = %175, %170, %161
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

180:                                              ; preds = %175
  %181 = call fastcc ptr @copy_part(ptr noundef nonnull %156, i64 noundef %162)
  %182 = call ptr @rt_lower(ptr noundef %181)
  %183 = getelementptr inbounds nuw i8, ptr %171, i64 1
  %184 = xor i64 %162, -1
  %185 = add i64 %160, %184
  %186 = call fastcc ptr @copy_part(ptr noundef nonnull %183, i64 noundef %185)
  %187 = call ptr @rt_trim(ptr noundef %186)
  %188 = call fastcc i1 @is_token(ptr noundef %182)
  br i1 %188, label %190, label %189

189:                                              ; preds = %180
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

190:                                              ; preds = %180
  %191 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %182, ptr noundef nonnull dereferenceable(18) @.str.212) #64
  %192 = icmp eq i32 %191, 0
  br i1 %192, label %193, label %194

193:                                              ; preds = %190
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 501)
  br label %254

194:                                              ; preds = %190
  %195 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %182, ptr noundef nonnull dereferenceable(15) @.str.213) #64
  %196 = icmp eq i32 %195, 0
  br i1 %196, label %197, label %212

197:                                              ; preds = %194
  br i1 %154, label %206, label %198

198:                                              ; preds = %197
  %199 = load i8, ptr %187, align 1, !tbaa !19
  %200 = icmp eq i8 %199, 0
  br i1 %200, label %206, label %201

201:                                              ; preds = %198
  %202 = call i64 @strspn(ptr noundef nonnull %187, ptr noundef nonnull @.str.175) #64
  %203 = getelementptr inbounds nuw i8, ptr %187, i64 %202
  %204 = load i8, ptr %203, align 1, !tbaa !19
  %205 = icmp eq i8 %204, 0
  br i1 %205, label %207, label %206

206:                                              ; preds = %201, %198, %197
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

207:                                              ; preds = %201
  %208 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %187) #64
  %209 = icmp ugt i64 %208, 9
  br i1 %209, label %212, label %210

210:                                              ; preds = %207
  %211 = call i64 @strtoull(ptr noundef nonnull captures(none) %187, ptr noundef null, i32 noundef 10) #47
  br label %212

212:                                              ; preds = %210, %207, %194
  %213 = phi i1 [ %154, %194 ], [ true, %207 ], [ true, %210 ]
  %214 = phi i64 [ %155, %194 ], [ 10485761, %207 ], [ %211, %210 ]
  %215 = load ptr, ptr %86, align 8, !tbaa !252
  %216 = ptrtoint ptr %182 to i64
  %217 = ptrtoint ptr %187 to i64
  %218 = call ptr @rt_map_place(ptr noundef %215, i64 noundef %216)
  store i64 %217, ptr %218, align 8, !tbaa !20
  %219 = getelementptr i8, ptr %172, i64 2
  br label %153, !llvm.loop !258

220:                                              ; preds = %153
  %221 = icmp ugt i64 %155, 10485760
  br i1 %221, label %222, label %223

222:                                              ; preds = %220
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 413)
  br label %254

223:                                              ; preds = %220
  %224 = load i64, ptr %19, align 8, !tbaa !244
  %225 = add nuw nsw i64 %155, %46
  %226 = icmp ult i64 %224, %225
  br i1 %226, label %227, label %240

227:                                              ; preds = %223
  %228 = load ptr, ptr %86, align 8, !tbaa !252
  %229 = call i64 @rt_map_get_or(ptr noundef %228, i64 noundef ptrtoint (ptr @.str.214 to i64), i64 noundef ptrtoint (ptr @.str.8 to i64))
  %230 = inttoptr i64 %229 to ptr
  %231 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %230, ptr noundef nonnull dereferenceable(13) @.str.215) #64
  %232 = icmp eq i32 %231, 0
  %233 = icmp eq i64 %224, %46
  %234 = and i1 %233, %232
  br i1 %234, label %235, label %254

235:                                              ; preds = %227
  %236 = load i64, ptr %17, align 8, !tbaa !242
  %237 = icmp eq i64 %236, 0
  br i1 %237, label %238, label %257

238:                                              ; preds = %235
  %239 = getelementptr inbounds nuw i8, ptr %16, i64 32
  call fastcc void @put_text(ptr noundef nonnull %239, ptr noundef nonnull @.str.216)
  br label %254

240:                                              ; preds = %223
  %241 = getelementptr inbounds nuw i8, ptr %32, i64 %46
  %242 = call fastcc ptr @copy_part(ptr noundef nonnull %241, i64 noundef %155)
  store ptr %242, ptr %80, align 8, !tbaa !249
  %243 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %242) #64
  %244 = icmp eq i64 %243, %155
  br i1 %244, label %246, label %245

245:                                              ; preds = %240
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %254

246:                                              ; preds = %240
  %247 = load ptr, ptr %86, align 8, !tbaa !252
  %248 = call i64 @rt_map_get_or(ptr noundef %247, i64 noundef ptrtoint (ptr @.str.217 to i64), i64 noundef ptrtoint (ptr @.str.8 to i64))
  %249 = inttoptr i64 %248 to ptr
  %250 = call ptr @rt_lower(ptr noundef %249)
  br i1 %72, label %258, label %251

251:                                              ; preds = %246
  %252 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %250, ptr noundef nonnull dereferenceable(1) @.str.218) #64
  %253 = icmp ne ptr %252, null
  br label %258

254:                                              ; preds = %28, %41, %37, %38, %48, %58, %68, %76, %150, %222, %227, %245, %238, %179, %206, %193, %189
  %255 = load i64, ptr %17, align 8, !tbaa !242
  %256 = icmp eq i64 %255, 0
  br i1 %256, label %379, label %257

257:                                              ; preds = %235, %254
  call fastcc void @send_out(ptr noundef nonnull %16)
  br label %379

258:                                              ; preds = %251, %246
  %259 = phi i1 [ true, %246 ], [ %253, %251 ]
  %260 = zext i1 %259 to i8
  store i8 %260, ptr %20, align 8, !tbaa !245
  %261 = getelementptr inbounds nuw i8, ptr %241, i64 %155
  %262 = load i64, ptr %19, align 8, !tbaa !244
  %263 = sub i64 %262, %225
  %264 = add i64 %263, 1
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %32, ptr nonnull align 1 %261, i64 %264, i1 false)
  %265 = load i64, ptr %19, align 8, !tbaa !244
  %266 = sub i64 %265, %225
  store i64 %266, ptr %19, align 8, !tbaa !244
  store ptr %16, ptr @asking, align 8, !tbaa !240
  %267 = load ptr, ptr %78, align 8, !tbaa !247
  %268 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %267, ptr noundef nonnull dereferenceable(5) @.str.99) #64
  %269 = icmp eq i32 %268, 0
  %270 = zext i1 %269 to i8
  store i8 %270, ptr @asking_head, align 4, !tbaa !29
  store i32 %21, ptr @next_turn, align 4, !tbaa !6
  br label %271

271:                                              ; preds = %374, %258
  %272 = phi i32 [ 0, %258 ], [ %375, %374 ]
  %273 = phi i32 [ 404, %258 ], [ %277, %374 ]
  %274 = icmp eq i32 %272, 2
  br i1 %274, label %376, label %275

275:                                              ; preds = %271, %371
  %276 = phi i64 [ %373, %371 ], [ 0, %271 ]
  %277 = phi i32 [ %372, %371 ], [ %273, %271 ]
  %278 = load i64, ptr %0, align 8, !tbaa !75
  %279 = icmp slt i64 %276, %278
  br i1 %279, label %280, label %374

280:                                              ; preds = %275
  %281 = load ptr, ptr %5, align 8, !tbaa !76
  %282 = getelementptr inbounds nuw i64, ptr %281, i64 %276
  %283 = load i64, ptr %282, align 8, !tbaa !20
  %284 = inttoptr i64 %283 to ptr
  %285 = call i64 @strcspn(ptr noundef %284, ptr noundef nonnull @.str.17) #64
  %286 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %284, ptr noundef nonnull dereferenceable(1) @.str.219) #64
  %287 = icmp ne ptr %286, null
  %288 = zext i1 %287 to i32
  %289 = icmp eq i32 %272, %288
  br i1 %289, label %290, label %371

290:                                              ; preds = %280
  %291 = getelementptr inbounds nuw i8, ptr %284, i64 %285
  %292 = load i8, ptr %291, align 1, !tbaa !19
  %293 = icmp eq i8 %292, 0
  br i1 %293, label %371, label %294

294:                                              ; preds = %290
  %295 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %296 = load ptr, ptr %99, align 8, !tbaa !254
  br label %297

297:                                              ; preds = %325, %294
  %298 = phi ptr [ %296, %294 ], [ %333, %325 ]
  %299 = phi ptr [ %291, %294 ], [ %326, %325 ]
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 1
  %301 = call i64 @strcspn(ptr noundef nonnull %300, ptr noundef nonnull @.str.220) #64
  %302 = call i64 @strcspn(ptr noundef %298, ptr noundef nonnull @.str.220) #64
  %303 = call fastcc ptr @decoded(ptr noundef %298, i64 noundef %302, i1 noundef false)
  %304 = icmp eq ptr %303, null
  br i1 %304, label %371, label %305

305:                                              ; preds = %297
  %306 = icmp ugt i64 %301, 1
  br i1 %306, label %307, label %319

307:                                              ; preds = %305
  %308 = load i8, ptr %300, align 1, !tbaa !19
  %309 = icmp eq i8 %308, 58
  br i1 %309, label %310, label %319

310:                                              ; preds = %307
  %311 = icmp eq i64 %302, 0
  br i1 %311, label %371, label %312

312:                                              ; preds = %310
  %313 = getelementptr inbounds nuw i8, ptr %299, i64 2
  %314 = add i64 %301, -1
  %315 = call fastcc ptr @copy_part(ptr noundef nonnull %313, i64 noundef %314)
  %316 = ptrtoint ptr %315 to i64
  %317 = ptrtoint ptr %303 to i64
  %318 = call ptr @rt_map_place(ptr noundef %295, i64 noundef %316)
  store i64 %317, ptr %318, align 8, !tbaa !20
  br label %325

319:                                              ; preds = %307, %305
  %320 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %303) #64
  %321 = icmp eq i64 %320, %301
  br i1 %321, label %322, label %371

322:                                              ; preds = %319
  %323 = call i32 @strncmp(ptr noundef nonnull %303, ptr noundef nonnull %300, i64 noundef %301) #64
  %324 = icmp eq i32 %323, 0
  br i1 %324, label %325, label %371

325:                                              ; preds = %322, %312
  %326 = getelementptr inbounds nuw i8, ptr %300, i64 %301
  %327 = getelementptr inbounds nuw i8, ptr %298, i64 %302
  %328 = load i8, ptr %326, align 1, !tbaa !19
  %329 = icmp eq i8 %328, 0
  %330 = load i8, ptr %327, align 1, !tbaa !19
  %331 = icmp eq i8 %330, 0
  %332 = select i1 %329, i1 true, i1 %331
  %333 = getelementptr inbounds nuw i8, ptr %327, i64 1
  br i1 %332, label %334, label %297

334:                                              ; preds = %325
  %335 = icmp eq i8 %328, %330
  br i1 %335, label %336, label %371

336:                                              ; preds = %334
  %337 = load i8, ptr @asking_head, align 4, !tbaa !29, !range !204, !noundef !205
  %338 = trunc nuw i8 %337 to i1
  br i1 %338, label %341, label %339

339:                                              ; preds = %336
  %340 = load ptr, ptr %78, align 8, !tbaa !247
  br label %341

341:                                              ; preds = %339, %336
  %342 = phi ptr [ %340, %339 ], [ @.str.76, %336 ]
  %343 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %342) #64
  %344 = icmp eq i64 %343, %285
  br i1 %344, label %345, label %371

345:                                              ; preds = %341
  %346 = call i32 @strncmp(ptr noundef nonnull %342, ptr noundef nonnull %284, i64 noundef %285) #64
  %347 = icmp eq i32 %346, 0
  br i1 %347, label %348, label %371

348:                                              ; preds = %345
  %349 = getelementptr inbounds nuw i8, ptr %78, i64 24
  store ptr %295, ptr %349, align 8, !tbaa !250
  %350 = call i64 @rt_map_find(ptr noundef %295, i64 noundef ptrtoint (ptr @.str.39 to i64))
  %351 = icmp sgt i64 %350, -1
  br i1 %351, label %352, label %505

352:                                              ; preds = %348
  %353 = getelementptr inbounds nuw i8, ptr %295, i64 24
  %354 = load ptr, ptr %353, align 8, !tbaa !110
  %355 = getelementptr inbounds nuw %struct.Entry, ptr %354, i64 %350
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %357 = load i64, ptr %356, align 8, !tbaa !121
  %358 = inttoptr i64 %357 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %359 = call i64 @strtoll(ptr noundef %358, ptr noundef nonnull %4, i32 noundef 10) #47
  %360 = load i8, ptr %358, align 1, !tbaa !19
  %361 = add i8 %360, -48
  %362 = icmp ult i8 %361, 10
  br i1 %362, label %363, label %368

363:                                              ; preds = %352
  %364 = load ptr, ptr %4, align 8, !tbaa !15
  %365 = load i8, ptr %364, align 1, !tbaa !19
  %366 = icmp eq i8 %365, 0
  %367 = select i1 %366, i64 %359, i64 0
  br label %368

368:                                              ; preds = %363, %352
  %369 = phi i64 [ 0, %352 ], [ %367, %363 ]
  %370 = getelementptr inbounds nuw i8, ptr %78, i64 48
  store i64 %369, ptr %370, align 8, !tbaa !259
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #47
  br label %505

371:                                              ; preds = %322, %319, %310, %297, %345, %341, %334, %290, %280
  %372 = phi i32 [ %277, %280 ], [ 405, %345 ], [ 405, %341 ], [ %277, %334 ], [ %277, %290 ], [ %277, %297 ], [ %277, %310 ], [ %277, %319 ], [ %277, %322 ]
  %373 = add nuw nsw i64 %276, 1
  br label %275, !llvm.loop !260

374:                                              ; preds = %275
  %375 = add nuw nsw i32 %272, 1
  br label %271, !llvm.loop !261

376:                                              ; preds = %271
  %377 = zext nneg i32 %273 to i64
  %378 = call fastcc ptr @reason(i64 noundef %377)
  call fastcc void @answer(ptr noundef nonnull %16, i64 noundef %377, ptr noundef nonnull %378, ptr noundef null)
  store ptr null, ptr @asking, align 8, !tbaa !240
  call fastcc void @send_out(ptr noundef nonnull %16)
  br label %22

379:                                              ; preds = %25, %22, %254, %257
  %380 = add nuw nsw i32 %8, 1
  br label %7, !llvm.loop !262

381:                                              ; preds = %7
  %382 = call i64 @time(ptr noundef null) #47
  %383 = load i32, ptr @connection_count, align 4, !tbaa !6
  %384 = zext i32 %383 to i64
  br label %385

385:                                              ; preds = %413, %381
  %386 = phi i32 [ %421, %413 ], [ %383, %381 ]
  %387 = phi i64 [ %390, %413 ], [ %384, %381 ]
  br label %388

388:                                              ; preds = %385, %408
  %389 = phi i64 [ %390, %408 ], [ %387, %385 ]
  %390 = add nsw i64 %389, -1
  %391 = trunc nuw i64 %389 to i32
  %392 = icmp sgt i32 %391, 0
  br i1 %392, label %399, label %393

393:                                              ; preds = %388
  %394 = load i32, ptr @listener, align 4, !tbaa !6
  store i32 %394, ptr @rt_next_request.waiting, align 4, !tbaa !263
  %395 = icmp slt i32 %386, 1000
  %396 = zext i1 %395 to i16
  store i16 %396, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 4), align 4, !tbaa !265
  %397 = call i32 @llvm.smax.i32(i32 %386, i32 0)
  %398 = zext nneg i32 %397 to i64
  br label %424

399:                                              ; preds = %388
  %400 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %390
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 72
  %402 = load i8, ptr %401, align 8, !tbaa !245, !range !204, !noundef !205
  %403 = trunc nuw i8 %402 to i1
  br i1 %403, label %404, label %408

404:                                              ; preds = %399
  %405 = getelementptr inbounds nuw i8, ptr %400, i64 40
  %406 = load i64, ptr %405, align 8, !tbaa !242
  %407 = icmp eq i64 %406, 0
  br i1 %407, label %413, label %408

408:                                              ; preds = %404, %399
  %409 = getelementptr inbounds nuw i8, ptr %400, i64 64
  %410 = load i64, ptr %409, align 8, !tbaa !266
  %411 = sub nsw i64 %382, %410
  %412 = icmp sgt i64 %411, 30
  br i1 %412, label %413, label %388, !llvm.loop !267

413:                                              ; preds = %408, %404
  %414 = load i32, ptr %400, align 8, !tbaa !268
  %415 = call i32 @close(i32 noundef %414) #47
  %416 = getelementptr inbounds nuw i8, ptr %400, i64 8
  %417 = load ptr, ptr %416, align 8, !tbaa !246
  call void @free(ptr noundef %417) #47
  %418 = getelementptr inbounds nuw i8, ptr %400, i64 32
  %419 = load ptr, ptr %418, align 8, !tbaa !269
  call void @free(ptr noundef %419) #47
  %420 = load i32, ptr @connection_count, align 4, !tbaa !6
  %421 = add nsw i32 %420, -1
  store i32 %421, ptr @connection_count, align 4, !tbaa !6
  %422 = sext i32 %421 to i64
  %423 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %422
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(80) %400, ptr noundef nonnull align 8 dereferenceable(80) %423, i64 80, i1 false), !tbaa.struct !270
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(80) %423, i8 0, i64 80, i1 false)
  br label %385, !llvm.loop !267

424:                                              ; preds = %432, %393
  %425 = phi i64 [ %435, %432 ], [ 0, %393 ]
  %426 = icmp eq i64 %425, %398
  br i1 %426, label %427, label %432

427:                                              ; preds = %424
  %428 = add nsw i32 %386, 1
  %429 = sext i32 %428 to i64
  %430 = call i32 @poll(ptr noundef nonnull @rt_next_request.waiting, i64 noundef %429, i32 noundef 1000) #47
  %431 = icmp slt i32 %430, 1
  br i1 %431, label %451, label %442

432:                                              ; preds = %424
  %433 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %425
  %434 = load i32, ptr %433, align 8, !tbaa !268
  %435 = add nuw nsw i64 %425, 1
  %436 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %435
  store i32 %434, ptr %436, align 4, !tbaa !263
  %437 = getelementptr inbounds nuw i8, ptr %433, i64 40
  %438 = load i64, ptr %437, align 8, !tbaa !242
  %439 = icmp eq i64 %438, 0
  %440 = select i1 %439, i16 1, i16 4
  %441 = getelementptr inbounds nuw i8, ptr %436, i64 4
  store i16 %440, ptr %441, align 4, !tbaa !265
  br label %424, !llvm.loop !271

442:                                              ; preds = %427, %464
  %443 = phi i64 [ %453, %464 ], [ 0, %427 ]
  %444 = icmp eq i64 %443, %398
  br i1 %444, label %445, label %452

445:                                              ; preds = %442
  %446 = load i16, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 6), align 2, !tbaa !272
  %447 = icmp ne i16 %446, 0
  %448 = load i32, ptr @connection_count, align 4
  %449 = icmp slt i32 %448, 1000
  %450 = select i1 %447, i1 %449, i1 false
  br i1 %450, label %488, label %451

451:                                              ; preds = %488, %492, %445, %427
  br label %6

452:                                              ; preds = %442
  %453 = add nuw nsw i64 %443, 1
  %454 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %453
  %455 = getelementptr inbounds nuw i8, ptr %454, i64 6
  %456 = load i16, ptr %455, align 2, !tbaa !272
  %457 = icmp eq i16 %456, 0
  br i1 %457, label %464, label %458

458:                                              ; preds = %452
  %459 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %443
  %460 = getelementptr inbounds nuw i8, ptr %459, i64 40
  %461 = load i64, ptr %460, align 8, !tbaa !242
  %462 = icmp eq i64 %461, 0
  br i1 %462, label %465, label %463

463:                                              ; preds = %458
  call fastcc void @send_out(ptr noundef nonnull %459)
  br label %464

464:                                              ; preds = %463, %487, %452
  br label %442, !llvm.loop !273

465:                                              ; preds = %458
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  %466 = getelementptr inbounds nuw i8, ptr %459, i64 8
  %467 = getelementptr inbounds nuw i8, ptr %459, i64 16
  %468 = getelementptr inbounds nuw i8, ptr %459, i64 64
  br label %469

469:                                              ; preds = %477, %465
  %470 = load i64, ptr %467, align 8, !tbaa !244
  %471 = icmp ult i64 %470, 10551297
  br i1 %471, label %472, label %487

472:                                              ; preds = %469
  %473 = load i32, ptr %459, align 8, !tbaa !268
  %474 = call i64 @recv(i32 noundef %473, ptr noundef nonnull %3, i64 noundef 16384, i32 noundef 0) #47
  %475 = trunc i64 %474 to i32
  %476 = icmp sgt i32 %475, 0
  br i1 %476, label %477, label %481

477:                                              ; preds = %472
  %478 = and i64 %474, 2147483647
  call fastcc void @put(ptr noundef nonnull %466, ptr noundef nonnull %3, i64 noundef %478)
  %479 = call i64 @time(ptr noundef null) #47
  store i64 %479, ptr %468, align 8, !tbaa !266
  %480 = icmp samesign ugt i32 %475, 16383
  br i1 %480, label %469, label %487, !llvm.loop !274

481:                                              ; preds = %472
  %482 = icmp eq i32 %475, 0
  br i1 %482, label %485, label %483

483:                                              ; preds = %481
  %484 = call fastcc i1 @would_wait()
  br i1 %484, label %487, label %485

485:                                              ; preds = %483, %481
  %486 = getelementptr inbounds nuw i8, ptr %459, i64 72
  store i8 1, ptr %486, align 8, !tbaa !245
  store i64 0, ptr %467, align 8, !tbaa !244
  br label %487

487:                                              ; preds = %469, %477, %483, %485
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  br label %464

488:                                              ; preds = %445, %492
  %489 = load i32, ptr @listener, align 4, !tbaa !6
  %490 = call i32 @accept(i32 noundef %489, ptr null, ptr noundef null) #47
  %491 = icmp eq i32 %490, -1
  br i1 %491, label %451, label %492

492:                                              ; preds = %488
  call fastcc void @never_wait(i32 noundef %490)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  store i32 1, ptr %2, align 4, !tbaa !6
  %493 = call i32 @setsockopt(i32 noundef %490, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4) #47
  %494 = call i32 (i32, i32, ...) @fcntl(i32 noundef %490, i32 noundef 2, i32 noundef 1) #47
  %495 = load i32, ptr @connection_count, align 4, !tbaa !6
  %496 = sext i32 %495 to i64
  %497 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %496
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(80) %497, i8 0, i64 80, i1 false)
  store i32 %490, ptr %497, align 8, !tbaa !268
  %498 = call i64 @time(ptr noundef null) #47
  %499 = load i32, ptr @connection_count, align 4, !tbaa !6
  %500 = add nsw i32 %499, 1
  store i32 %500, ptr @connection_count, align 4, !tbaa !6
  %501 = sext i32 %499 to i64
  %502 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %501
  %503 = getelementptr inbounds nuw i8, ptr %502, i64 64
  store i64 %498, ptr %503, align 8, !tbaa !266
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  %504 = icmp slt i32 %499, 999
  br i1 %504, label %488, label %451

505:                                              ; preds = %368, %348
  store ptr %284, ptr @route, align 8, !tbaa !15
  ret ptr %78
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @send_out(ptr noundef captures(none) %0) unnamed_addr #38 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %6

6:                                                ; preds = %23, %1
  %7 = load i64, ptr %2, align 8, !tbaa !275
  %8 = load i64, ptr %3, align 8, !tbaa !242
  %9 = icmp ult i64 %7, %8
  br i1 %9, label %10, label %28

10:                                               ; preds = %6
  %11 = sub nuw i64 %8, %7
  %12 = load i32, ptr %0, align 8, !tbaa !268
  %13 = load ptr, ptr %4, align 8, !tbaa !269
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %7
  %15 = tail call i64 @llvm.umin.i64(i64 %11, i64 1048576)
  %16 = tail call i64 @send(i32 noundef %12, ptr noundef %14, i64 noundef %15, i32 noundef 16384) #47
  %17 = trunc i64 %16 to i32
  %18 = icmp slt i32 %17, 1
  br i1 %18, label %19, label %23

19:                                               ; preds = %10
  %20 = tail call fastcc i1 @would_wait()
  br i1 %20, label %29, label %21

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %22, align 8, !tbaa !245
  br label %28

23:                                               ; preds = %10
  %24 = and i64 %16, 2147483647
  %25 = load i64, ptr %2, align 8, !tbaa !275
  %26 = add i64 %25, %24
  store i64 %26, ptr %2, align 8, !tbaa !275
  %27 = tail call i64 @time(ptr noundef null) #47
  store i64 %27, ptr %5, align 8, !tbaa !266
  br label %6

28:                                               ; preds = %6, %21
  store i64 0, ptr %2, align 8, !tbaa !275
  store i64 0, ptr %3, align 8, !tbaa !242
  br label %29

29:                                               ; preds = %19, %28
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer(ptr noundef captures(address) %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(address_is_null) %3) unnamed_addr #38 {
  %5 = alloca [128 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #47
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = trunc nsw i64 %1 to i32
  %8 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 128, ptr noundef nonnull @.str.221, i32 noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %5)
  %9 = tail call fastcc ptr @reason(i64 noundef %1)
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %9)
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.109)
  %10 = icmp eq ptr %3, null
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 24
  br i1 %10, label %17, label %12

12:                                               ; preds = %4, %26
  %13 = phi i64 [ %15, %26 ], [ -1, %4 ]
  %14 = add nsw i64 %13, 1
  %15 = tail call i64 @rt_map_next(ptr noundef nonnull %3, i64 noundef %14)
  %16 = icmp sgt i64 %15, -1
  br i1 %16, label %18, label %17

17:                                               ; preds = %12, %4
  switch i64 %1, label %43 [
    i64 304, label %47
    i64 204, label %47
  ]

18:                                               ; preds = %12
  %19 = load ptr, ptr %11, align 8, !tbaa !110
  %20 = getelementptr inbounds nuw %struct.Entry, ptr %19, i64 %15
  %21 = load i64, ptr %20, align 8, !tbaa !113
  %22 = inttoptr i64 %21 to ptr
  %23 = tail call ptr @rt_lower(ptr noundef %22)
  %24 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(15) @.str.213) #64
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %18, %27, %30, %33
  br label %12, !llvm.loop !276

27:                                               ; preds = %18
  %28 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(11) @.str.217) #64
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %26, label %30

30:                                               ; preds = %27
  %31 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(18) @.str.212) #64
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %26, label %33

33:                                               ; preds = %30
  %34 = load ptr, ptr %11, align 8, !tbaa !110
  %35 = getelementptr inbounds nuw %struct.Entry, ptr %34, i64 %15
  %36 = load i64, ptr %35, align 8, !tbaa !113
  %37 = inttoptr i64 %36 to ptr
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %37)
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.4)
  %38 = load ptr, ptr %11, align 8, !tbaa !110
  %39 = getelementptr inbounds nuw %struct.Entry, ptr %38, i64 %15
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !121
  %42 = inttoptr i64 %41 to ptr
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %42)
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.109)
  br label %26

43:                                               ; preds = %17
  br i1 %10, label %46, label %44

44:                                               ; preds = %43
  %45 = tail call fastcc i1 @has_header(ptr noundef nonnull %3)
  br i1 %45, label %47, label %46

46:                                               ; preds = %44, %43
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.222)
  br label %47

47:                                               ; preds = %17, %17, %46, %44
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.223)
  switch i64 %1, label %48 [
    i64 304, label %51
    i64 204, label %51
  ]

48:                                               ; preds = %47
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #64
  %50 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 128, ptr noundef nonnull @.str.224, i64 noundef %49)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %5)
  br label %51

51:                                               ; preds = %47, %47, %48
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %53 = load i8, ptr %52, align 8, !tbaa !245, !range !204, !noundef !205
  %54 = trunc nuw i8 %53 to i1
  %55 = select i1 %54, ptr @.str.225, ptr @.str.109
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %55)
  switch i64 %1, label %56 [
    i64 304, label %63
    i64 204, label %63
  ]

56:                                               ; preds = %51
  %57 = load ptr, ptr @asking, align 8, !tbaa !240
  %58 = icmp eq ptr %0, %57
  %59 = load i8, ptr @asking_head, align 4, !range !204
  %60 = trunc nuw i8 %59 to i1
  %61 = select i1 %58, i1 %60, i1 false
  br i1 %61, label %63, label %62

62:                                               ; preds = %56
  tail call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %2)
  br label %63

63:                                               ; preds = %51, %51, %56, %62
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #47
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc noundef nonnull ptr @reason(i64 noundef range(i64 -2147483648, 2147483648) %0) unnamed_addr #45 {
  switch i64 %0, label %21 [
    i64 200, label %22
    i64 201, label %2
    i64 204, label %3
    i64 301, label %4
    i64 302, label %5
    i64 303, label %6
    i64 304, label %7
    i64 400, label %8
    i64 401, label %9
    i64 403, label %10
    i64 404, label %11
    i64 405, label %12
    i64 409, label %13
    i64 413, label %14
    i64 422, label %15
    i64 429, label %16
    i64 431, label %17
    i64 500, label %18
    i64 501, label %19
    i64 503, label %20
  ]

2:                                                ; preds = %1
  br label %22

3:                                                ; preds = %1
  br label %22

4:                                                ; preds = %1
  br label %22

5:                                                ; preds = %1
  br label %22

6:                                                ; preds = %1
  br label %22

7:                                                ; preds = %1
  br label %22

8:                                                ; preds = %1
  br label %22

9:                                                ; preds = %1
  br label %22

10:                                               ; preds = %1
  br label %22

11:                                               ; preds = %1
  br label %22

12:                                               ; preds = %1
  br label %22

13:                                               ; preds = %1
  br label %22

14:                                               ; preds = %1
  br label %22

15:                                               ; preds = %1
  br label %22

16:                                               ; preds = %1
  br label %22

17:                                               ; preds = %1
  br label %22

18:                                               ; preds = %1
  br label %22

19:                                               ; preds = %1
  br label %22

20:                                               ; preds = %1
  br label %22

21:                                               ; preds = %1
  br label %22

22:                                               ; preds = %1, %21, %20, %19, %18, %17, %16, %15, %14, %13, %12, %11, %10, %9, %8, %7, %6, %5, %4, %3, %2
  %23 = phi ptr [ @.str.246, %21 ], [ @.str.245, %20 ], [ @.str.227, %2 ], [ @.str.228, %3 ], [ @.str.229, %4 ], [ @.str.230, %5 ], [ @.str.231, %6 ], [ @.str.232, %7 ], [ @.str.233, %8 ], [ @.str.234, %9 ], [ @.str.235, %10 ], [ @.str.236, %11 ], [ @.str.237, %12 ], [ @.str.238, %13 ], [ @.str.239, %14 ], [ @.str.240, %15 ], [ @.str.241, %16 ], [ @.str.242, %17 ], [ @.str.243, %18 ], [ @.str.244, %19 ], [ @.str.226, %1 ]
  ret ptr %23
}

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #33

declare i32 @poll(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #35

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_route() local_unnamed_addr #46 {
  %1 = load ptr, ptr @route, align 8, !tbaa !15
  ret ptr %1
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_reply(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #38 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 24, i1 noundef true)
  store i64 %0, ptr %4, align 8, !tbaa !235
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %5, align 8, !tbaa !231
  %6 = tail call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %6, ptr %7, align 8, !tbaa !234
  %8 = icmp eq i64 %2, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %3
  %10 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef ptrtoint (ptr @.str.119 to i64))
  store i64 ptrtoint (ptr @.str.120 to i64), ptr %10, align 8, !tbaa !20
  br label %11

11:                                               ; preds = %9, %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !234
  tail call fastcc void @check_headers(ptr noundef %4, i32 noundef %1)
  %5 = load i64, ptr %0, align 8, !tbaa !235
  %6 = add i64 %5, -600
  %7 = icmp ult i64 %6, -400
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.121, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr @asking, align 8, !tbaa !240
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %12 = load ptr, ptr %11, align 8, !tbaa !231
  %13 = load ptr, ptr %3, align 8, !tbaa !234
  tail call fastcc void @answer(ptr noundef %10, i64 noundef %5, ptr noundef %12, ptr noundef %13)
  %14 = load ptr, ptr @asking, align 8, !tbaa !240
  tail call fastcc void @send_out(ptr noundef %14)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer_problem() local_unnamed_addr #38 {
  %1 = alloca [300 x i8], align 1
  %2 = load i32, ptr @problem_status, align 4, !tbaa !6
  %3 = icmp eq i32 %2, 500
  br i1 %3, label %4, label %13

4:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #47
  %5 = load i32, ptr @problem_line, align 4, !tbaa !6
  call fastcc void @write_place(ptr noundef %1, i32 noundef %5)
  %6 = load ptr, ptr @route, align 8, !tbaa !15
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.122, ptr noundef %6)
  %8 = call ptr @rt_join(ptr noundef %7, ptr noundef nonnull %1)
  %9 = tail call ptr @rt_join(ptr noundef %8, ptr noundef nonnull @.str.4)
  %10 = load ptr, ptr @problem, align 8, !tbaa !15
  %11 = tail call ptr @rt_join(ptr noundef %9, ptr noundef %10)
  tail call void @rt_warn(ptr noundef %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #47
  %12 = tail call fastcc ptr @reason(i64 noundef 500)
  br label %16

13:                                               ; preds = %0
  %14 = zext nneg i32 %2 to i64
  %15 = load ptr, ptr @problem, align 8, !tbaa !15
  br label %16

16:                                               ; preds = %13, %4
  %17 = phi i64 [ 500, %4 ], [ %14, %13 ]
  %18 = phi ptr [ %12, %4 ], [ %15, %13 ]
  %19 = load ptr, ptr @asking, align 8, !tbaa !240
  tail call fastcc void @answer(ptr noundef %19, i64 noundef %17, ptr noundef %18, ptr noundef null)
  %20 = load ptr, ptr @asking, align 8, !tbaa !240
  tail call fastcc void @send_out(ptr noundef %20)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #20

; Function Attrs: nounwind
declare i32 @pthread_getattr_np(i64 noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i64 @pthread_self() local_unnamed_addr #19

; Function Attrs: nounwind
declare i32 @pthread_attr_getstack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare i32 @pthread_attr_destroy(ptr noundef) local_unnamed_addr #33

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #47
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #47
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #47

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #48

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
  br i1 %17, label %18, label %12, !llvm.loop !277

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !20
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !27
  %25 = load ptr, ptr %24, align 8, !tbaa !22
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !20
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !278

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !158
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
  %46 = load ptr, ptr @table, align 8, !tbaa !37
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !35, !nonnull !205, !noundef !205
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !35
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %61 = load i64, ptr %60, align 8, !tbaa !279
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
  br i1 %73, label %74, label %68, !llvm.loop !277

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !20
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !280

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !35
  store ptr null, ptr @blocks, align 8, !tbaa !35
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(304) @free_cells, i8 0, i64 304, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %202, label %82

82:                                               ; preds = %79, %195
  %83 = phi i64 [ %197, %195 ], [ 0, %79 ]
  %84 = phi i64 [ %196, %195 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %195 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !36
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %88 = load i64, ptr %87, align 8, !tbaa !281
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %151, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %92 = load ptr, ptr %91, align 8, !tbaa !31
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
  br i1 %112, label %113, label %99, !llvm.loop !282

113:                                              ; preds = %99
  %114 = add <16 x i64> %110, %109
  %115 = tail call i64 @llvm.vector.reduce.add.v16i64(<16 x i64> %114)
  %116 = icmp eq i64 %88, %98
  br i1 %116, label %139, label %117

117:                                              ; preds = %113
  %118 = icmp eq i64 %97, 0
  br i1 %118, label %136, label %119, !prof !62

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
  br i1 %132, label %133, label %124, !llvm.loop !283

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
  br i1 %150, label %139, label %142, !llvm.loop !284

151:                                              ; preds = %139, %82
  %152 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %153 = load i64, ptr %152, align 8, !tbaa !285
  %154 = icmp ugt i64 %153, 1
  br i1 %154, label %155, label %156

155:                                              ; preds = %151
  tail call void @free(ptr noundef nonnull %85) #47
  br label %195, !llvm.loop !286

156:                                              ; preds = %151
  %157 = load ptr, ptr @spare_blocks, align 8, !tbaa !35
  store ptr %157, ptr %85, align 8, !tbaa !36
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !35
  br label %195, !llvm.loop !286

158:                                              ; preds = %139
  %159 = getelementptr inbounds nuw i8, ptr %85, i64 8
  %160 = load i64, ptr %159, align 8, !tbaa !279
  %161 = mul i64 %160, %140
  %162 = add i64 %161, %83
  %163 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %164 = load i64, ptr %163, align 8, !tbaa !285
  %165 = add i64 %164, %84
  %166 = load ptr, ptr @blocks, align 8, !tbaa !35
  store ptr %166, ptr %85, align 8, !tbaa !36
  store ptr %85, ptr @blocks, align 8, !tbaa !35
  %167 = icmp ult i64 %160, 8193
  br i1 %167, label %168, label %194

168:                                              ; preds = %158
  %169 = lshr i64 %160, 3
  %170 = getelementptr inbounds nuw i8, ptr @class_of, i64 %169
  %171 = load i8, ptr %170, align 1, !tbaa !19
  %172 = zext i8 %171 to i64
  %173 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %172
  %174 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %175 = load i8, ptr %174, align 8, !tbaa !287, !range !204, !noundef !205
  %176 = zext nneg i8 %175 to i64
  %177 = getelementptr inbounds nuw ptr, ptr %173, i64 %176
  %178 = icmp ult i64 %140, %88
  br i1 %178, label %179, label %194

179:                                              ; preds = %168
  %180 = getelementptr inbounds nuw i8, ptr %85, i64 48
  br label %181

181:                                              ; preds = %179, %192
  %182 = phi i64 [ %88, %179 ], [ %183, %192 ]
  %183 = add i64 %182, -1
  %184 = getelementptr inbounds nuw i8, ptr %92, i64 %183
  %185 = load i8, ptr %184, align 1, !tbaa !19
  %186 = icmp eq i8 %185, 0
  br i1 %186, label %187, label %192

187:                                              ; preds = %181
  %188 = load ptr, ptr %180, align 8, !tbaa !34
  %189 = mul i64 %183, %160
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 %189
  %191 = load ptr, ptr %177, align 8, !tbaa !41
  store ptr %191, ptr %190, align 8, !tbaa !43
  store ptr %190, ptr %177, align 8, !tbaa !41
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
  br i1 %6, label %7, label %83

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !20
  %12 = add i64 %11, -1
  %13 = load ptr, ptr @table, align 8, !tbaa !37
  %14 = and i64 %12, %10
  %15 = shl nuw nsw i64 %14, 4
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %15
  %17 = load ptr, ptr %16, align 8, !tbaa !35
  %18 = icmp eq ptr %17, null
  br i1 %18, label %83, label %19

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
  %28 = load ptr, ptr %27, align 8, !tbaa !35
  %29 = icmp eq ptr %28, null
  br i1 %29, label %83, label %30, !llvm.loop !288

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !288

33:                                               ; preds = %30, %19
  %34 = phi i64 [ %15, %19 ], [ %26, %30 ]
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 %34
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !35
  %38 = icmp eq ptr %37, null
  br i1 %38, label %83, label %39

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %41 = load ptr, ptr %40, align 8, !tbaa !34
  %42 = ptrtoint ptr %41 to i64
  %43 = icmp ult i64 %0, %42
  br i1 %43, label %83, label %44

44:                                               ; preds = %39
  %45 = sub nuw i64 %0, %42
  %46 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !279
  %48 = udiv i64 %45, %47
  %49 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %50 = load i64, ptr %49, align 8, !tbaa !281
  %51 = icmp ult i64 %48, %50
  br i1 %51, label %52, label %83

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %54 = load ptr, ptr %53, align 8, !tbaa !31
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %48
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = icmp eq i8 %56, 0
  br i1 %57, label %58, label %83

58:                                               ; preds = %52
  store i8 1, ptr %55, align 1, !tbaa !19
  %59 = getelementptr inbounds nuw i8, ptr %37, i64 32
  %60 = load i8, ptr %59, align 8, !tbaa !287, !range !204, !noundef !205
  %61 = trunc nuw i8 %60 to i1
  br i1 %61, label %62, label %83

62:                                               ; preds = %58
  %63 = load i64, ptr @pending_count, align 8, !tbaa !20
  %64 = load i64, ptr @pending_size, align 8, !tbaa !20
  %65 = icmp eq i64 %63, %64
  %66 = load ptr, ptr @pending, align 8, !tbaa !158
  br i1 %65, label %67, label %75

67:                                               ; preds = %62
  %68 = icmp eq i64 %63, 0
  %69 = shl i64 %63, 1
  %70 = select i1 %68, i64 4096, i64 %69
  store i64 %70, ptr @pending_size, align 8, !tbaa !20
  %71 = shl i64 %70, 3
  %72 = tail call ptr @realloc(ptr noundef %66, i64 noundef %71) #66
  store ptr %72, ptr @pending, align 8, !tbaa !158
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #60
  unreachable

75:                                               ; preds = %67, %62
  %76 = phi ptr [ %72, %67 ], [ %66, %62 ]
  %77 = load ptr, ptr %40, align 8, !tbaa !34
  %78 = load i64, ptr %46, align 8, !tbaa !279
  %79 = mul i64 %78, %48
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %79
  %81 = add i64 %63, 1
  store i64 %81, ptr @pending_count, align 8, !tbaa !20
  %82 = getelementptr inbounds nuw ptr, ptr %76, i64 %63
  store ptr %80, ptr %82, align 8, !tbaa !15
  br label %83

83:                                               ; preds = %22, %7, %1, %75, %52, %44, %58, %33, %39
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
  br i1 %11, label %6, label %12, !llvm.loop !289

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !20
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !37
  tail call void @free(ptr noundef %15) #47
  %16 = shl i64 %14, 1
  %17 = tail call noalias ptr @calloc(i64 noundef %16, i64 noundef 8) #68
  store ptr %17, ptr @table, align 8, !tbaa !37
  %18 = icmp eq ptr %17, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = load ptr, ptr @blocks, align 8, !tbaa !35
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %19
  %23 = load i64, ptr @highest, align 8
  %24 = load i64, ptr @lowest, align 8
  %25 = add i64 %14, -1
  br label %29

26:                                               ; preds = %13
  tail call fastcc void @out_of_memory() #60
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
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 24
  %37 = load i64, ptr %36, align 8, !tbaa !285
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
  %51 = load ptr, ptr %50, align 8, !tbaa !35
  %52 = icmp eq ptr %51, null
  %53 = add i64 %48, 1
  br i1 %52, label %54, label %46, !llvm.loop !39

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %56 = inttoptr i64 %43 to ptr
  store ptr %56, ptr %55, align 8, !tbaa !35
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %30, ptr %57, align 8, !tbaa !35
  %58 = add nuw i64 %42, 1
  %59 = icmp eq i64 %58, %37
  br i1 %59, label %39, label %41, !llvm.loop !40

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
  %70 = load ptr, ptr %30, align 8, !tbaa !35
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !290
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @aligned_alloc(i64 allocalign noundef, i64 noundef) local_unnamed_addr #49

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #50

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr dead_on_return noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #50

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #47
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.130, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #60
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #27 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @write(i32 noundef %1, ptr noundef nonnull @.str.8, i64 noundef 1) #47
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #63
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @pause() #47
  br label %5
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #34

declare i32 @pause() local_unnamed_addr #35

; Function Attrs: nofree nounwind
declare i32 @fork() local_unnamed_addr #8

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #35

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #51

; Function Attrs: nounwind
declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #33

; Function Attrs: nofree nounwind
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #8

declare i32 @waitpid(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #35

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) unnamed_addr #38 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !192
  %6 = add i64 %2, 1
  %7 = add i64 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !291
  %10 = icmp ugt i64 %7, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !183
  br i1 %10, label %12, label %19

12:                                               ; preds = %3
  %13 = shl i64 %7, 1
  store i64 %13, ptr %8, align 8, !tbaa !291
  %14 = tail call ptr @realloc(ptr noundef %11, i64 noundef %13) #66
  store ptr %14, ptr %0, align 8, !tbaa !183
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = load i64, ptr %4, align 8, !tbaa !192
  br label %19

18:                                               ; preds = %12
  tail call fastcc void @out_of_memory() #60
  unreachable

19:                                               ; preds = %16, %3
  %20 = phi i64 [ %17, %16 ], [ %5, %3 ]
  %21 = phi ptr [ %14, %16 ], [ %11, %3 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr align 1 %1, i64 %2, i1 false)
  %23 = load i64, ptr %4, align 8, !tbaa !192
  %24 = add i64 %23, %2
  store i64 %24, ptr %4, align 8, !tbaa !192
  %25 = load ptr, ptr %0, align 8, !tbaa !183
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %24
  store i8 0, ptr %26, align 1, !tbaa !19
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json_text(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #38 {
  %3 = alloca [8 x i8], align 4
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 1
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 2
  br label %6

6:                                                ; preds = %31, %2
  %7 = phi ptr [ %1, %2 ], [ %32, %31 ]
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %33, label %10

10:                                               ; preds = %6, %15
  %11 = phi i8 [ %18, %15 ], [ %8, %6 ]
  %12 = phi i64 [ %16, %15 ], [ 0, %6 ]
  switch i8 %11, label %13 [
    i8 0, label %19
    i8 34, label %19
    i8 92, label %19
  ]

13:                                               ; preds = %10
  %14 = icmp ugt i8 %11, 31
  br i1 %14, label %15, label %19

15:                                               ; preds = %13
  %16 = add i64 %12, 1
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 %16
  %18 = load i8, ptr %17, align 1, !tbaa !19
  br label %10, !llvm.loop !292

19:                                               ; preds = %10, %10, %10, %13
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 %12
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %12)
  %21 = load i8, ptr %20, align 1, !tbaa !19
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %33, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #47
  switch i8 %21, label %28 [
    i8 10, label %24
    i8 9, label %25
    i8 13, label %26
    i8 34, label %27
    i8 92, label %27
  ]

24:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.157, i64 3, i1 false) #47
  br label %31

25:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.158, i64 3, i1 false) #47
  br label %31

26:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.159, i64 3, i1 false) #47
  br label %31

27:                                               ; preds = %23, %23
  store i8 92, ptr %3, align 4, !tbaa !19
  store i8 %21, ptr %4, align 1, !tbaa !19
  store i8 0, ptr %5, align 2, !tbaa !19
  br label %31

28:                                               ; preds = %23
  %29 = zext i8 %21 to i32
  %30 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 8, ptr noundef nonnull @.str.160, i32 noundef %29)
  br label %31

31:                                               ; preds = %24, %26, %28, %27, %25
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #47
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 1
  br label %6, !llvm.loop !293

33:                                               ; preds = %19, %6
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i1 @is_type(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #43 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #64
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %12

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = zext i8 %8 to i32
  %10 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.161, i32 %9, i64 5)
  %11 = icmp ne ptr %10, null
  br label %12

12:                                               ; preds = %6, %2
  %13 = phi i1 [ false, %2 ], [ %11, %6 ]
  ret i1 %13
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef i1 @json_accept(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 34, 126) %1) unnamed_addr #39 {
  %3 = tail call fastcc i8 @json_next(ptr noundef %0)
  %4 = icmp eq i8 %3, %1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !195
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !195
  br label %9

9:                                                ; preds = %2, %5
  ret i1 %4
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_problem(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #40 {
  %3 = load ptr, ptr %0, align 8, !tbaa !193
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !195
  br label %6

6:                                                ; preds = %15, %2
  %7 = phi ptr [ %3, %2 ], [ %20, %15 ]
  %8 = phi i32 [ 1, %2 ], [ %19, %15 ]
  %9 = icmp ult ptr %7, %5
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !196
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %24, label %21

15:                                               ; preds = %6
  %16 = load i8, ptr %7, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 10
  %18 = zext i1 %17 to i32
  %19 = add nuw nsw i32 %8, %18
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1
  br label %6, !llvm.loop !294

21:                                               ; preds = %10
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %12)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.170)
  br label %24

24:                                               ; preds = %10, %21
  %25 = phi ptr [ %23, %21 ], [ @.str.8, %10 ]
  store i32 400, ptr @next_status, align 4, !tbaa !6
  %26 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %1)
  %27 = zext nneg i32 %8 to i64
  %28 = tail call ptr @rt_int_text(i64 noundef %27)
  %29 = tail call ptr @rt_join(ptr noundef %28, ptr noundef nonnull @.str.172)
  %30 = tail call ptr @rt_join(ptr noundef nonnull @.str.171, ptr noundef %29)
  %31 = tail call ptr @rt_join(ptr noundef %26, ptr noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !197
  tail call void @rt_fail(ptr noundef %31, i32 noundef %33) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_enter(ptr noundef nonnull captures(none) %0) unnamed_addr #38 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i32, ptr %2, align 4, !tbaa !198
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %2, align 4, !tbaa !198
  %5 = icmp sgt i32 %3, 499
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.173) #60
  unreachable

7:                                                ; preds = %1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @json_more(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 93, 126) %1) unnamed_addr #38 {
  %3 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 44)
  br i1 %3, label %11, label %4

4:                                                ; preds = %2
  %5 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef %1)
  br i1 %5, label %7, label %6

6:                                                ; preds = %4
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %9 = load i32, ptr %8, align 4, !tbaa !198
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %8, align 4, !tbaa !198
  br label %11

11:                                               ; preds = %2, %7
  ret i1 %3
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @json_text(ptr noundef nonnull captures(none) %0) unnamed_addr #38 {
  %2 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 34)
  br i1 %2, label %4, label %3

3:                                                ; preds = %1
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !195
  br label %7

7:                                                ; preds = %15, %4
  %8 = phi ptr [ %6, %4 ], [ %17, %15 ]
  %9 = load i8, ptr %8, align 1, !tbaa !19
  switch i8 %9, label %15 [
    i8 0, label %18
    i8 34, label %18
    i8 92, label %10
  ]

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  %14 = select i1 %13, i64 1, i64 2
  br label %15

15:                                               ; preds = %7, %10
  %16 = phi i64 [ 1, %7 ], [ %14, %10 ]
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 %16
  br label %7, !llvm.loop !295

18:                                               ; preds = %7, %7
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %6 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
  br label %24

24:                                               ; preds = %40, %18
  %25 = phi ptr [ %23, %18 ], [ %41, %40 ]
  %26 = load ptr, ptr %5, align 8, !tbaa !195
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %121, label %29

29:                                               ; preds = %24
  %30 = icmp ult i8 %27, 32
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

32:                                               ; preds = %29
  %33 = icmp eq i8 %27, 92
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 1
  br i1 %33, label %42, label %35

35:                                               ; preds = %32
  store ptr %34, ptr %5, align 8, !tbaa !195
  %36 = load i8, ptr %26, align 1, !tbaa !19
  br label %37

37:                                               ; preds = %35, %93, %58
  %38 = phi i8 [ %59, %58 ], [ %94, %93 ], [ %36, %35 ]
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 1
  store i8 %38, ptr %25, align 1, !tbaa !19
  br label %40

40:                                               ; preds = %109, %37
  %41 = phi ptr [ %39, %37 ], [ %112, %109 ]
  br label %24, !llvm.loop !296

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 2
  store ptr %43, ptr %5, align 8, !tbaa !195
  %44 = load i8, ptr %34, align 1, !tbaa !19
  br label %45

45:                                               ; preds = %51, %42
  %46 = phi i64 [ %57, %51 ], [ 0, %42 ]
  %47 = phi ptr [ %56, %51 ], [ null, %42 ]
  %48 = icmp eq i64 %46, 16
  br i1 %48, label %49, label %51

49:                                               ; preds = %45
  %50 = icmp eq ptr %47, null
  br i1 %50, label %60, label %58

51:                                               ; preds = %45
  %52 = getelementptr inbounds nuw i8, ptr @.str.174, i64 %46
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = icmp eq i8 %53, %44
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 1
  %56 = select i1 %54, ptr %55, ptr %47
  %57 = add nuw nsw i64 %46, 2
  br label %45, !llvm.loop !297

58:                                               ; preds = %49
  %59 = load i8, ptr %47, align 1, !tbaa !19
  br label %37, !llvm.loop !296

60:                                               ; preds = %49
  store ptr %34, ptr %5, align 8, !tbaa !195
  %61 = icmp eq i8 %44, 117
  br i1 %61, label %63, label %62

62:                                               ; preds = %60
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

63:                                               ; preds = %60
  store ptr %43, ptr %5, align 8, !tbaa !195
  %64 = tail call fastcc i32 @json_code(ptr noundef %0)
  %65 = and i32 %64, -1024
  %66 = icmp eq i32 %65, 55296
  br i1 %66, label %67, label %86

67:                                               ; preds = %63
  %68 = load ptr, ptr %5, align 8, !tbaa !195
  %69 = load i8, ptr %68, align 1, !tbaa !19
  %70 = icmp eq i8 %69, 92
  br i1 %70, label %71, label %75

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 1
  %73 = load i8, ptr %72, align 1, !tbaa !19
  %74 = icmp eq i8 %73, 117
  br i1 %74, label %76, label %75

75:                                               ; preds = %71, %67
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %68, i64 2
  store ptr %77, ptr %5, align 8, !tbaa !195
  %78 = tail call fastcc i32 @json_code(ptr noundef %0)
  %79 = add i32 %78, -57344
  %80 = icmp ult i32 %79, -1024
  br i1 %80, label %81, label %82

81:                                               ; preds = %76
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

82:                                               ; preds = %76
  %83 = shl nuw nsw i32 %64, 10
  %84 = add nsw i32 %83, -56613888
  %85 = add nuw nsw i32 %84, %78
  br label %95

86:                                               ; preds = %63
  %87 = icmp eq i32 %64, 0
  %88 = icmp eq i32 %65, 56320
  %89 = or i1 %87, %88
  br i1 %89, label %90, label %91

90:                                               ; preds = %86
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

91:                                               ; preds = %86
  %92 = icmp ult i32 %64, 128
  br i1 %92, label %93, label %95

93:                                               ; preds = %91
  %94 = trunc nuw nsw i32 %64 to i8
  br label %37

95:                                               ; preds = %82, %91
  %96 = phi i32 [ %85, %82 ], [ %64, %91 ]
  %97 = icmp ugt i32 %96, 2047
  %98 = icmp ult i32 %96, 65536
  %99 = select i1 %98, i32 2, i32 3
  %100 = select i1 %97, i32 %99, i32 1
  %101 = add i32 %96, -2048
  %102 = icmp ult i32 %101, 63488
  %103 = select i1 %102, i32 224, i32 240
  %104 = select i1 %97, i32 %103, i32 192
  %105 = mul nuw nsw i32 %100, 6
  %106 = lshr i32 %96, %105
  %107 = or i32 %106, %104
  %108 = trunc i32 %107 to i8
  store i8 %108, ptr %25, align 1, !tbaa !19
  br label %109

109:                                              ; preds = %114, %95
  %110 = phi ptr [ %25, %95 ], [ %112, %114 ]
  %111 = phi i32 [ %100, %95 ], [ %115, %114 ]
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 1
  %113 = icmp eq i32 %111, 0
  br i1 %113, label %40, label %114, !llvm.loop !296

114:                                              ; preds = %109
  %115 = add nsw i32 %111, -1
  %116 = mul nuw nsw i32 %115, 6
  %117 = lshr i32 %96, %116
  %118 = trunc i32 %117 to i8
  %119 = and i8 %118, 63
  %120 = or disjoint i8 %119, -128
  store i8 %120, ptr %112, align 1, !tbaa !19
  br label %109, !llvm.loop !298

121:                                              ; preds = %24
  %122 = getelementptr inbounds nuw i8, ptr %26, i64 1
  store ptr %122, ptr %5, align 8, !tbaa !195
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %23
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef i1 @json_word(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #52 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #64
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !195
  %7 = tail call i32 @strncmp(ptr noundef %6, ptr noundef nonnull %1, i64 noundef %3) #64
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 %3
  store ptr %10, ptr %5, align 8, !tbaa !195
  br label %11

11:                                               ; preds = %2, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @json_number(ptr noundef nonnull captures(none) %0) unnamed_addr #38 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !195
  %4 = load i8, ptr %3, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 45
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store ptr %7, ptr %2, align 8, !tbaa !195
  br label %8

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %3, %1 ]
  %10 = tail call i64 @strspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.175) #64
  switch i64 %10, label %11 [
    i64 0, label %14
    i64 1, label %15
  ]

11:                                               ; preds = %8
  %12 = load i8, ptr %9, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 48
  br i1 %13, label %14, label %15

14:                                               ; preds = %8, %11
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

15:                                               ; preds = %8, %11
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  store ptr %16, ptr %2, align 8, !tbaa !195
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp ne i8 %17, 46
  br i1 %18, label %27, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 1
  store ptr %20, ptr %2, align 8, !tbaa !195
  %21 = tail call i64 @strspn(ptr noundef nonnull %20, ptr noundef nonnull @.str.175) #64
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  store ptr %25, ptr %2, align 8, !tbaa !195
  %26 = load i8, ptr %25, align 1, !tbaa !19
  br label %27

27:                                               ; preds = %24, %15
  %28 = phi i8 [ %26, %24 ], [ %17, %15 ]
  %29 = phi ptr [ %25, %24 ], [ %16, %15 ]
  switch i8 %28, label %42 [
    i8 101, label %30
    i8 69, label %30
  ]

30:                                               ; preds = %27, %27
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !195
  %32 = load i8, ptr %31, align 1, !tbaa !19
  switch i8 %32, label %35 [
    i8 43, label %33
    i8 45, label %33
  ]

33:                                               ; preds = %30, %30
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store ptr %34, ptr %2, align 8, !tbaa !195
  br label %35

35:                                               ; preds = %30, %33
  %36 = phi ptr [ %31, %30 ], [ %34, %33 ]
  %37 = tail call i64 @strspn(ptr noundef nonnull %36, ptr noundef nonnull @.str.175) #64
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 %37
  store ptr %41, ptr %2, align 8, !tbaa !195
  br label %42

42:                                               ; preds = %27, %40
  %43 = phi i1 [ false, %40 ], [ %18, %27 ]
  ret i1 %43
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i32 @json_code(ptr noundef nonnull captures(none) %0) unnamed_addr #38 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !195
  br label %4

4:                                                ; preds = %27, %1
  %5 = phi ptr [ %3, %1 ], [ %31, %27 ]
  %6 = phi i32 [ 0, %1 ], [ %32, %27 ]
  %7 = phi i32 [ 0, %1 ], [ %30, %27 ]
  %8 = icmp eq i32 %6, 4
  br i1 %8, label %9, label %10

9:                                                ; preds = %4
  ret i32 %7

10:                                               ; preds = %4
  %11 = load i8, ptr %5, align 1, !tbaa !19
  %12 = zext i8 %11 to i32
  %13 = add i8 %11, -48
  %14 = icmp ult i8 %13, 10
  br i1 %14, label %15, label %17

15:                                               ; preds = %10
  %16 = add nsw i32 %12, -48
  br label %27

17:                                               ; preds = %10
  %18 = add i8 %11, -97
  %19 = icmp ult i8 %18, 6
  br i1 %19, label %20, label %22

20:                                               ; preds = %17
  %21 = add nsw i32 %12, -87
  br label %27

22:                                               ; preds = %17
  %23 = add nsw i32 %12, -55
  %24 = add i8 %11, -71
  %25 = icmp ult i8 %24, -6
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

27:                                               ; preds = %22, %20, %15
  %28 = phi i32 [ %23, %22 ], [ %21, %20 ], [ %16, %15 ]
  %29 = shl i32 %7, 4
  %30 = add i32 %28, %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !195
  %32 = add nuw nsw i32 %6, 1
  br label %4, !llvm.loop !299
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_skip(ptr noundef nonnull %0) unnamed_addr #38 {
  %2 = tail call fastcc i8 @json_next(ptr noundef %0)
  switch i8 %2, label %32 [
    i8 34, label %3
    i8 91, label %5
    i8 123, label %16
    i8 45, label %35
  ]

3:                                                ; preds = %1
  %4 = tail call fastcc ptr @json_text(ptr noundef %0)
  br label %44

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !195
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !195
  tail call fastcc void @json_enter(ptr noundef %0)
  %9 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %12 = load i32, ptr %11, align 4, !tbaa !198
  %13 = add nsw i32 %12, -1
  store i32 %13, ptr %11, align 4, !tbaa !198
  br label %44

14:                                               ; preds = %5, %14
  tail call fastcc void @json_skip(ptr noundef %0)
  %15 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %15, label %14, label %44, !llvm.loop !300

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !195
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store ptr %19, ptr %17, align 8, !tbaa !195
  tail call fastcc void @json_enter(ptr noundef %0)
  %20 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %20, label %21, label %25

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %23 = load i32, ptr %22, align 4, !tbaa !198
  %24 = add nsw i32 %23, -1
  store i32 %24, ptr %22, align 4, !tbaa !198
  br label %44

25:                                               ; preds = %16, %30
  %26 = tail call fastcc i8 @json_next(ptr noundef %0)
  %27 = tail call fastcc ptr @json_text(ptr noundef %0)
  %28 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %28, label %30, label %29

29:                                               ; preds = %25
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

30:                                               ; preds = %25
  tail call fastcc void @json_skip(ptr noundef %0)
  %31 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %31, label %25, label %44, !llvm.loop !301

32:                                               ; preds = %1
  %33 = add i8 %2, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %37

35:                                               ; preds = %1, %32
  %36 = tail call fastcc i1 @json_number(ptr noundef %0)
  br label %44

37:                                               ; preds = %32
  %38 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.136)
  br i1 %38, label %44, label %39

39:                                               ; preds = %37
  %40 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.137)
  br i1 %40, label %44, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.156)
  br i1 %42, label %44, label %43

43:                                               ; preds = %41
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

44:                                               ; preds = %30, %14, %3, %37, %39, %41, %35, %21, %10
  ret void
}

; Function Attrs: nounwind
declare ptr @dlopen(ptr noundef, i32 noundef) local_unnamed_addr #33

; Function Attrs: nounwind
declare ptr @dlsym(ptr noundef, ptr noundef) local_unnamed_addr #33

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @database_problem(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) unnamed_addr #40 {
  %4 = load ptr, ptr @sql_errmsg, align 8, !tbaa !22
  %5 = tail call ptr %4(ptr noundef %0) #47
  %6 = tail call ptr @rt_copy(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %1, ptr noundef %6)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #60
  unreachable
}

; Function Attrs: nounwind
declare ptr @mkdtemp(ptr noundef) local_unnamed_addr #33

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @refused(ptr noundef captures(address) initializes((72, 73)) %0, i32 noundef range(i32 400, 502) %1) unnamed_addr #38 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %3, align 8, !tbaa !245
  %4 = zext nneg i32 %1 to i64
  %5 = tail call fastcc ptr @reason(i64 noundef %4)
  tail call fastcc void @answer(ptr noundef %0, i64 noundef %4, ptr noundef nonnull %5, ptr noundef null)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @decoded(ptr noundef readonly captures(address) %0, i64 noundef %1, i1 noundef %2) unnamed_addr #38 {
  %4 = add i64 %1, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %1
  br label %7

7:                                                ; preds = %49, %3
  %8 = phi ptr [ %0, %3 ], [ %52, %49 ]
  %9 = phi ptr [ %5, %3 ], [ %51, %49 ]
  %10 = icmp ult ptr %8, %6
  br i1 %10, label %11, label %53

11:                                               ; preds = %7
  %12 = load i8, ptr %8, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 37
  br i1 %13, label %18, label %14

14:                                               ; preds = %11
  %15 = icmp eq i8 %12, 43
  %16 = and i1 %2, %15
  %17 = select i1 %16, i8 32, i8 %12
  store i8 %17, ptr %9, align 1, !tbaa !19
  br label %49

18:                                               ; preds = %11, %39
  %19 = phi i64 [ %43, %39 ], [ 1, %11 ]
  %20 = phi i32 [ %42, %39 ], [ 0, %11 ]
  %21 = icmp eq i64 %19, 3
  br i1 %21, label %44, label %22

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 %19
  %24 = icmp ult ptr %23, %6
  br i1 %24, label %25, label %54

25:                                               ; preds = %22
  %26 = load i8, ptr %23, align 1, !tbaa !19
  %27 = zext i8 %26 to i32
  %28 = add nsw i32 %27, -48
  %29 = icmp ult i32 %28, 10
  br i1 %29, label %39, label %30

30:                                               ; preds = %25
  %31 = add i8 %26, -97
  %32 = icmp ult i8 %31, 6
  br i1 %32, label %33, label %35

33:                                               ; preds = %30
  %34 = add nsw i32 %27, -87
  br label %39

35:                                               ; preds = %30
  %36 = add nsw i32 %27, -55
  %37 = add i8 %26, -65
  %38 = icmp ult i8 %37, 6
  br i1 %38, label %39, label %54

39:                                               ; preds = %35, %25, %33
  %40 = phi i32 [ %36, %35 ], [ %28, %25 ], [ %34, %33 ]
  %41 = shl nsw i32 %20, 4
  %42 = add nuw nsw i32 %40, %41
  %43 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !302

44:                                               ; preds = %18
  %45 = icmp eq i32 %20, 0
  br i1 %45, label %54, label %46

46:                                               ; preds = %44
  %47 = trunc i32 %20 to i8
  store i8 %47, ptr %9, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 2
  br label %49

49:                                               ; preds = %46, %14
  %50 = phi ptr [ %8, %14 ], [ %48, %46 ]
  %51 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 1
  br label %7, !llvm.loop !303

53:                                               ; preds = %7
  store i8 0, ptr %9, align 1, !tbaa !19
  br label %54

54:                                               ; preds = %44, %22, %35, %53
  %55 = phi ptr [ %5, %53 ], [ null, %22 ], [ null, %35 ], [ null, %44 ]
  ret ptr %55
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoull(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #20

declare i64 @send(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #35

; Function Attrs: minsize mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i1 @would_wait() unnamed_addr #53 {
  %1 = tail call ptr @__errno_location() #65
  %2 = load i32, ptr %1, align 4, !tbaa !6
  %3 = icmp eq i32 %2, 11
  %4 = icmp eq i32 %2, 4
  %5 = or i1 %3, %4
  ret i1 %5
}

declare i64 @recv(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #35

declare i32 @accept(i32 noundef, ptr, ptr noundef) local_unnamed_addr #35

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #54

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #55

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #56

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #57

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.bswap.i16(i16) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #56

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #58

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #56

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #55

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #55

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
attributes #15 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nosync nounwind willreturn memory(none) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #27 = { noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { cold noreturn nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { cold nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { nounwind "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { nofree "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { minsize nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { cold minsize noinline noreturn nounwind optsize uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { minsize nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #47 = { nounwind }
attributes #48 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #49 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #50 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #51 = { noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #52 = { minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #53 = { minsize mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #54 = { nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #55 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #56 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #57 = { nofree nounwind }
attributes #58 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #59 = { nounwind returns_twice }
attributes #60 = { cold noreturn }
attributes #61 = { noreturn nounwind }
attributes #62 = { cold }
attributes #63 = { cold noreturn nounwind }
attributes #64 = { nounwind willreturn memory(read) }
attributes #65 = { nounwind willreturn memory(none) }
attributes #66 = { nounwind allocsize(1) }
attributes #67 = { nounwind allocsize(0) }
attributes #68 = { nounwind allocsize(0,1) }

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
!22 = !{!12, !12, i64 0}
!23 = !{!24, !24, i64 0}
!24 = !{!"short", !8, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!28, !28, i64 0}
!28 = !{!"any p2 pointer", !12, i64 0}
!29 = !{!30, !30, i64 0}
!30 = !{!"_Bool", !8, i64 0}
!31 = !{!32, !16, i64 40}
!32 = !{!"Block", !33, i64 0, !21, i64 8, !21, i64 16, !21, i64 24, !30, i64 32, !16, i64 40, !16, i64 48}
!33 = !{!"p1 _ZTS5Block", !12, i64 0}
!34 = !{!32, !16, i64 48}
!35 = !{!33, !33, i64 0}
!36 = !{!32, !33, i64 0}
!37 = !{!38, !38, i64 0}
!38 = !{!"p2 _ZTS5Block", !28, i64 0}
!39 = distinct !{!39, !26}
!40 = distinct !{!40, !26}
!41 = !{!42, !42, i64 0}
!42 = !{!"p1 _ZTS4Cell", !12, i64 0}
!43 = !{!44, !42, i64 0}
!44 = !{!"Cell", !42, i64 0}
!45 = distinct !{!45, !26, !46, !47}
!46 = !{!"llvm.loop.isvectorized", i32 1}
!47 = !{!"llvm.loop.unroll.runtime.disable"}
!48 = distinct !{!48, !26, !46}
!49 = distinct !{!49, !26}
!50 = distinct !{!50, !26, !46, !47}
!51 = distinct !{!51, !26, !47, !46}
!52 = !{i64 0, i64 8, !22, i64 8, i64 8, !22, i64 16, i64 8, !22, i64 24, i64 4, !6, i64 28, i64 4, !6}
!53 = distinct !{!53, !26}
!54 = distinct !{!54, !26, !46, !47}
!55 = distinct !{!55, !26, !47, !46}
!56 = distinct !{!56, !26}
!57 = distinct !{!57, !26}
!58 = distinct !{!58, !26}
!59 = distinct !{!59, !26}
!60 = distinct !{!60, !26}
!61 = distinct !{!61, !26, !46, !47}
!62 = !{!"branch_weights", i32 8, i32 24}
!63 = distinct !{!63, !26, !46, !47}
!64 = distinct !{!64, !26, !47, !46}
!65 = distinct !{!65, !26}
!66 = distinct !{!66, !26}
!67 = distinct !{!67, !26}
!68 = distinct !{!68, !26}
!69 = distinct !{!69, !26}
!70 = distinct !{!70, !26}
!71 = !{!72, !21, i64 24}
!72 = !{!"List", !21, i64 0, !21, i64 8, !73, i64 16, !21, i64 24}
!73 = !{!"p1 long", !12, i64 0}
!74 = !{!73, !73, i64 0}
!75 = !{!72, !21, i64 0}
!76 = !{!72, !73, i64 16}
!77 = !{!72, !21, i64 8}
!78 = distinct !{!78, !26}
!79 = distinct !{!79, !26}
!80 = distinct !{!80, !26}
!81 = distinct !{!81, !26}
!82 = distinct !{!82, !26}
!83 = distinct !{!83, !26}
!84 = distinct !{!84, !26, !85}
!85 = !{!"llvm.loop.peeled.count", i32 1}
!86 = distinct !{!86, !26, !85}
!87 = distinct !{!87, !26}
!88 = distinct !{!88, !26, !46, !47}
!89 = distinct !{!89, !26, !47, !46}
!90 = distinct !{!90, !26, !46, !47}
!91 = distinct !{!91, !26, !46}
!92 = distinct !{!92, !26}
!93 = distinct !{!93, !26}
!94 = distinct !{!94, !26}
!95 = distinct !{!95, !26}
!96 = distinct !{!96, !26}
!97 = distinct !{!97, !26}
!98 = distinct !{!98, !26}
!99 = distinct !{!99, !26}
!100 = distinct !{!100, !26}
!101 = !{!102, !21, i64 48}
!102 = !{!"Map", !21, i64 0, !21, i64 8, !21, i64 16, !103, i64 24, !104, i64 32, !21, i64 40, !21, i64 48, !21, i64 56}
!103 = !{!"p1 _ZTS5Entry", !12, i64 0}
!104 = !{!"p1 int", !12, i64 0}
!105 = !{!102, !21, i64 56}
!106 = distinct !{!106, !26}
!107 = !{!102, !21, i64 0}
!108 = !{!102, !104, i64 32}
!109 = !{!102, !21, i64 40}
!110 = !{!102, !103, i64 24}
!111 = !{!112, !21, i64 16}
!112 = !{!"Entry", !21, i64 0, !21, i64 8, !21, i64 16}
!113 = !{!112, !21, i64 0}
!114 = !{!102, !21, i64 8}
!115 = !{!102, !21, i64 16}
!116 = distinct !{!116, !26}
!117 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 8, !20}
!118 = distinct !{!118, !26}
!119 = distinct !{!119, !26}
!120 = distinct !{!120, !26}
!121 = !{!112, !21, i64 8}
!122 = distinct !{!122, !26}
!123 = distinct !{!123, !26}
!124 = distinct !{!124, !26}
!125 = distinct !{!125, !26}
!126 = distinct !{!126, !26}
!127 = distinct !{!127, !26}
!128 = distinct !{!128, !26}
!129 = distinct !{!129, !26}
!130 = distinct !{!130, !26}
!131 = distinct !{!131, !26, !46, !47}
!132 = !{!"branch_weights", i32 4, i32 28}
!133 = distinct !{!133, !26, !46, !47}
!134 = distinct !{!134, !26, !47, !46}
!135 = distinct !{!135, !26}
!136 = distinct !{!136, !26}
!137 = distinct !{!137, !26, !85}
!138 = distinct !{!138, !26}
!139 = distinct !{!139, !26}
!140 = distinct !{!140, !26, !46, !47}
!141 = distinct !{!141, !26, !47, !46}
!142 = distinct !{!142, !26}
!143 = distinct !{!143, !26, !46, !47}
!144 = distinct !{!144, !26, !47, !46}
!145 = distinct !{!145, !26}
!146 = !{!147, !7, i64 16}
!147 = !{!"stat", !21, i64 0, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !21, i64 32, !21, i64 40, !21, i64 48, !7, i64 56, !7, i64 60, !21, i64 64, !148, i64 72, !148, i64 88, !148, i64 104, !8, i64 120}
!148 = !{!"timespec", !21, i64 0, !21, i64 8}
!149 = distinct !{!149, !26}
!150 = distinct !{!150, !26}
!151 = distinct !{!151, !26}
!152 = distinct !{!152, !26}
!153 = distinct !{!153, !26}
!154 = distinct !{!154, !26}
!155 = distinct !{!155, !26}
!156 = distinct !{!156, !26}
!157 = distinct !{!157, !26}
!158 = !{!159, !159, i64 0}
!159 = !{!"p2 omnipotent char", !28, i64 0}
!160 = distinct !{!160, !26}
!161 = !{!162, !12, i64 0}
!162 = !{!"Launch", !12, i64 0, !7, i64 8, !159, i64 16, !7, i64 24}
!163 = !{!162, !7, i64 8}
!164 = !{!162, !159, i64 16}
!165 = !{!162, !7, i64 24}
!166 = distinct !{!166, !26}
!167 = distinct !{!167, !26, !46, !47}
!168 = distinct !{!168, !26, !47, !46}
!169 = !{!148, !21, i64 0}
!170 = !{!148, !21, i64 8}
!171 = distinct !{!171, !26}
!172 = !{!173, !173, i64 0}
!173 = !{!"p1 _ZTS5Shape", !12, i64 0}
!174 = distinct !{!174, !26}
!175 = !{!176, !176, i64 0}
!176 = !{!"p1 _ZTS5Field", !12, i64 0}
!177 = distinct !{!177, !26}
!178 = !{!179, !16, i64 0}
!179 = !{!"Field", !16, i64 0, !16, i64 8, !30, i64 16}
!180 = !{!179, !16, i64 8}
!181 = !{!179, !30, i64 16}
!182 = distinct !{!182, !26}
!183 = !{!184, !16, i64 0}
!184 = !{!"Buffer", !16, i64 0, !21, i64 8, !21, i64 16}
!185 = distinct !{!185, !26}
!186 = distinct !{!186, !26}
!187 = distinct !{!187, !26}
!188 = !{!189, !21, i64 8}
!189 = !{!"Shape", !16, i64 0, !21, i64 8, !176, i64 16}
!190 = !{!189, !176, i64 16}
!191 = distinct !{!191, !26}
!192 = !{!184, !21, i64 8}
!193 = !{!194, !16, i64 0}
!194 = !{!"Reader", !16, i64 0, !16, i64 8, !16, i64 16, !7, i64 24, !7, i64 28}
!195 = !{!194, !16, i64 8}
!196 = !{!194, !16, i64 16}
!197 = !{!194, !7, i64 24}
!198 = !{!194, !7, i64 28}
!199 = distinct !{!199, !26}
!200 = distinct !{!200, !26}
!201 = !{!189, !16, i64 0}
!202 = distinct !{!202, !26}
!203 = distinct !{!203, !26}
!204 = !{i8 0, i8 2}
!205 = !{}
!206 = distinct !{!206, !26}
!207 = distinct !{!207, !26}
!208 = !{!209, !209, i64 0}
!209 = !{!"p1 _ZTS5Table", !12, i64 0}
!210 = !{!211, !16, i64 8}
!211 = !{!"Table", !209, i64 0, !16, i64 8, !12, i64 16, !173, i64 24, !21, i64 32, !16, i64 40}
!212 = distinct !{!212, !26}
!213 = !{!211, !12, i64 16}
!214 = !{!211, !173, i64 24}
!215 = !{!211, !16, i64 40}
!216 = !{!211, !21, i64 32}
!217 = distinct !{!217, !26}
!218 = distinct !{!218, !26}
!219 = distinct !{!219, !26}
!220 = distinct !{!220, !26}
!221 = distinct !{!221, !26}
!222 = distinct !{!222, !26}
!223 = distinct !{!223, !26}
!224 = distinct !{!224, !26}
!225 = distinct !{!225, !26}
!226 = distinct !{!226, !26}
!227 = distinct !{!227, !26}
!228 = distinct !{!228, !26}
!229 = distinct !{!229, !26}
!230 = distinct !{!230, !26}
!231 = !{!232, !16, i64 8}
!232 = !{!"Response", !21, i64 0, !16, i64 8, !233, i64 16}
!233 = !{!"p1 _ZTS3Map", !12, i64 0}
!234 = !{!232, !233, i64 16}
!235 = !{!232, !21, i64 0}
!236 = distinct !{!236, !26}
!237 = distinct !{!237, !26}
!238 = distinct !{!238, !26}
!239 = distinct !{!239, !26}
!240 = !{!241, !241, i64 0}
!241 = !{!"p1 _ZTS10Connection", !12, i64 0}
!242 = !{!243, !21, i64 40}
!243 = !{!"Connection", !7, i64 0, !184, i64 8, !184, i64 32, !21, i64 56, !21, i64 64, !30, i64 72}
!244 = !{!243, !21, i64 16}
!245 = !{!243, !30, i64 72}
!246 = !{!243, !16, i64 8}
!247 = !{!248, !16, i64 0}
!248 = !{!"Request", !16, i64 0, !16, i64 8, !16, i64 16, !233, i64 24, !233, i64 32, !233, i64 40, !21, i64 48}
!249 = !{!248, !16, i64 16}
!250 = !{!248, !233, i64 24}
!251 = !{!248, !233, i64 32}
!252 = !{!248, !233, i64 40}
!253 = distinct !{!253, !26}
!254 = !{!248, !16, i64 8}
!255 = distinct !{!255, !26}
!256 = distinct !{!256, !26}
!257 = distinct !{!257, !26}
!258 = distinct !{!258, !26}
!259 = !{!248, !21, i64 48}
!260 = distinct !{!260, !26}
!261 = distinct !{!261, !26}
!262 = distinct !{!262, !26}
!263 = !{!264, !7, i64 0}
!264 = !{!"pollfd", !7, i64 0, !24, i64 4, !24, i64 6}
!265 = !{!264, !24, i64 4}
!266 = !{!243, !21, i64 64}
!267 = distinct !{!267, !26}
!268 = !{!243, !7, i64 0}
!269 = !{!243, !16, i64 32}
!270 = !{i64 0, i64 4, !6, i64 8, i64 8, !15, i64 16, i64 8, !20, i64 24, i64 8, !20, i64 32, i64 8, !15, i64 40, i64 8, !20, i64 48, i64 8, !20, i64 56, i64 8, !20, i64 64, i64 8, !20, i64 72, i64 1, !29}
!271 = distinct !{!271, !26}
!272 = !{!264, !24, i64 6}
!273 = distinct !{!273, !26}
!274 = distinct !{!274, !26}
!275 = !{!243, !21, i64 56}
!276 = distinct !{!276, !26}
!277 = distinct !{!277, !26}
!278 = distinct !{!278, !26}
!279 = !{!32, !21, i64 8}
!280 = distinct !{!280, !26}
!281 = !{!32, !21, i64 16}
!282 = distinct !{!282, !26, !46, !47}
!283 = distinct !{!283, !26, !46, !47}
!284 = distinct !{!284, !26, !47, !46}
!285 = !{!32, !21, i64 24}
!286 = distinct !{!286, !26}
!287 = !{!32, !30, i64 32}
!288 = distinct !{!288, !26}
!289 = distinct !{!289, !26}
!290 = distinct !{!290, !26}
!291 = !{!184, !21, i64 16}
!292 = distinct !{!292, !26}
!293 = distinct !{!293, !26}
!294 = distinct !{!294, !26}
!295 = distinct !{!295, !26}
!296 = distinct !{!296, !26}
!297 = distinct !{!297, !26}
!298 = distinct !{!298, !26}
!299 = distinct !{!299, !26}
!300 = distinct !{!300, !26}
!301 = distinct !{!301, !26}
!302 = distinct !{!302, !26}
!303 = distinct !{!303, !26}

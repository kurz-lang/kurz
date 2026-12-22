; translated from runtime.c 323932544
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-windows-gnu"

%struct.pollfd = type { i64, i16, i16 }
%struct.Connection = type { i64, %struct.Buffer, %struct.Buffer, i64, i64, i8 }
%struct.Buffer = type { ptr, i64, i64 }
%struct.Try = type { ptr, [8 x i8], [16 x %struct._SETJMP_FLOAT128] }
%struct._SETJMP_FLOAT128 = type { [2 x i64] }
%struct.Entry = type { i64, i64, i64 }
%struct._STARTUPINFOW = type { i32, ptr, ptr, ptr, i32, i32, i32, i32, i32, i32, i32, i32, i16, i16, ptr, ptr, ptr, ptr }
%struct._PROCESS_INFORMATION = type { ptr, ptr, i32, i32 }
%struct._SECURITY_ATTRIBUTES = type { i32, ptr, i32 }
%struct.timespec = type { i64, i32 }
%struct._SYSTEMTIME = type { i16, i16, i16, i16, i16, i16, i16, i16 }
%struct.Shape = type { ptr, i64, ptr }
%struct.Field = type { ptr, ptr, i8 }
%struct.Reader = type { ptr, ptr, ptr, i32, i32 }
%struct.WSAData = type { i16, i16, i16, i16, ptr, [257 x i8], [129 x i8] }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { %union.anon }
%union.anon = type { i32 }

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
@.str.3 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@.str.4 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.5 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.6 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.7 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 16
@.str.8 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.10 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@.str.11 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.12 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.13 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.14 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@rt_characters.single = internal global [128 x [2 x i8]] zeroinitializer, align 16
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
@.str.32 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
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
@.str.86 = private unnamed_addr constant [10 x i8] c"\\curl.exe\00", align 1
@.str.87 = private unnamed_addr constant [3 x i8] c"-q\00", align 1
@.str.88 = private unnamed_addr constant [4 x i8] c"-sS\00", align 1
@.str.89 = private unnamed_addr constant [10 x i8] c"--globoff\00", align 1
@.str.90 = private unnamed_addr constant [11 x i8] c"--max-time\00", align 1
@.str.91 = private unnamed_addr constant [3 x i8] c"60\00", align 1
@.str.92 = private unnamed_addr constant [8 x i8] c"--proto\00", align 1
@.str.93 = private unnamed_addr constant [12 x i8] c"=http,https\00", align 1
@.str.94 = private unnamed_addr constant [14 x i8] c"--proto-redir\00", align 1
@.str.95 = private unnamed_addr constant [3 x i8] c"-H\00", align 1
@.str.96 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.str.97 = private unnamed_addr constant [3 x i8] c"-D\00", align 1
@.str.98 = private unnamed_addr constant [3 x i8] c"-o\00", align 1
@.str.99 = private unnamed_addr constant [6 x i8] c"--url\00", align 1
@.str.100 = private unnamed_addr constant [5 x i8] c"HEAD\00", align 1
@.str.101 = private unnamed_addr constant [3 x i8] c"-I\00", align 1
@.str.102 = private unnamed_addr constant [3 x i8] c"-X\00", align 1
@.str.103 = private unnamed_addr constant [3 x i8] c"-L\00", align 1
@.str.104 = private unnamed_addr constant [14 x i8] c"--data-binary\00", align 1
@.str.105 = private unnamed_addr constant [62 x i8] c"the web needs the program curl, which is not on this computer\00", align 1
@.str.106 = private unnamed_addr constant [3 x i8] c") \00", align 1
@.str.107 = private unnamed_addr constant [14 x i8] c"cannot reach \00", align 1
@.str.108 = private unnamed_addr constant [21 x i8] c"something went wrong\00", align 1
@.str.109 = private unnamed_addr constant [26 x i8] c" did not answer with text\00", align 1
@.str.110 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1
@.str.111 = private unnamed_addr constant [6 x i8] c"HTTP/\00", align 1
@.str.112 = private unnamed_addr constant [2 x i8] c":\00", align 1
@.str.113 = private unnamed_addr constant [35 x i8] c"a port is a number from 1 to 65535\00", align 1
@.str.114 = private unnamed_addr constant [10 x i8] c"localhost\00", align 1
@.str.115 = private unnamed_addr constant [10 x i8] c"127.0.0.1\00", align 1
@.str.116 = private unnamed_addr constant [94 x i8] c"the address must be like \22127.0.0.1\22, or \220.0.0.0\22 for every computer that can reach this one\00", align 1
@listener = internal unnamed_addr global i64 -1, align 8
@.str.117 = private unnamed_addr constant [49 x i8] c"cannot use port %d; is another program using it?\00", align 1
@.str.118 = private unnamed_addr constant [48 x i8] c"Serving on http://%s:%d (press Ctrl+C to stop)\0A\00", align 1
@.str.119 = private unnamed_addr constant [8 x i8] c"0.0.0.0\00", align 1
@rt_next_request.waiting = internal global [1001 x %struct.pollfd] zeroinitializer, align 16
@asking = internal unnamed_addr global ptr null, align 8
@connection_count = internal unnamed_addr global i32 0, align 4
@next_turn = internal unnamed_addr global i32 0, align 4
@connections = internal global [1000 x %struct.Connection] zeroinitializer, align 16
@asking_head = internal unnamed_addr global i8 0, align 1
@route = internal unnamed_addr global ptr @.str.8, align 8
@.str.120 = private unnamed_addr constant [13 x i8] c"Content-Type\00", align 1
@.str.121 = private unnamed_addr constant [17 x i8] c"application/json\00", align 1
@.str.122 = private unnamed_addr constant [53 x i8] c"the status of a response is a number from 200 to 599\00", align 1
@.str.123 = private unnamed_addr constant [10 x i8] c"error in \00", align 1
@.str.124 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.125 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.126 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [19 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 192, i16 256, i16 384, i16 512, i16 768, i16 1024, i16 1536, i16 2048, i16 3072, i16 4096, i16 6144, i16 8192], align 16
@class_of = internal unnamed_addr global [1025 x i8] zeroinitializer, align 16
@.str.127 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 16777216, align 8
@free_cells = internal unnamed_addr global [19 x [2 x ptr]] zeroinitializer, align 16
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
@.str.128 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.129 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.130 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.131 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@.str.132 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.133 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.134 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.135 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.136 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.137 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.138 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.139 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.140 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 16
@.str.141 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.142 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.143 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.144 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.146 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.147 = private unnamed_addr constant [4 x i8] c" \09\22\00", align 1
@.str.148 = private unnamed_addr constant [3 x i8] c"\\\22\00", align 1
@__const.run_program.shared = private unnamed_addr constant { i32, [4 x i8], ptr, i32, [4 x i8] } { i32 24, [4 x i8] zeroinitializer, ptr null, i32 1, [4 x i8] zeroinitializer }, align 8
@.str.149 = private unnamed_addr constant [4 x i8] c"NUL\00", align 1
@.str.150 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@.str.151 = private unnamed_addr constant [53 x i8] c"this is too deep for JSON; does a model hold itself?\00", align 1
@.str.152 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.153 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.154 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.155 = private unnamed_addr constant [5 x i8] c"text\00", align 1
@.str.156 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.157 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.158 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.159 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.160 = private unnamed_addr constant [3 x i8] c"\\n\00", align 1
@.str.161 = private unnamed_addr constant [3 x i8] c"\\t\00", align 1
@.str.162 = private unnamed_addr constant [3 x i8] c"\\r\00", align 1
@.str.163 = private unnamed_addr constant [7 x i8] c"\\u%04x\00", align 1
@.str.164 = private unnamed_addr constant [5 x i8] c"]}:?\00", align 1
@.str.165 = private unnamed_addr constant [13 x i8] c"needs a list\00", align 1
@.str.166 = private unnamed_addr constant [12 x i8] c"needs a map\00", align 1
@.str.167 = private unnamed_addr constant [52 x i8] c"is not a whole number, but the keys of this map are\00", align 1
@.str.168 = private unnamed_addr constant [11 x i8] c"needs text\00", align 1
@.str.169 = private unnamed_addr constant [20 x i8] c"needs true or false\00", align 1
@.str.170 = private unnamed_addr constant [21 x i8] c"needs a whole number\00", align 1
@.str.171 = private unnamed_addr constant [15 x i8] c"needs a number\00", align 1
@.str.172 = private unnamed_addr constant [13 x i8] c"is too large\00", align 1
@.str.173 = private unnamed_addr constant [3 x i8] c"\22 \00", align 1
@.str.174 = private unnamed_addr constant [8 x i8] c" (line \00", align 1
@.str.175 = private unnamed_addr constant [14 x i8] c" of the JSON)\00", align 1
@.str.176 = private unnamed_addr constant [21 x i8] c"the JSON is too deep\00", align 1
@.str.177 = private unnamed_addr constant [17 x i8] c"\22\22\\\\//b\08f\0Cn\0Ar\0Dt\09\00", align 1
@.str.178 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.179 = private unnamed_addr constant [9 x i8] c"needs a \00", align 1
@.str.180 = private unnamed_addr constant [11 x i8] c"is missing\00", align 1
@.str.181 = private unnamed_addr constant [24 x i8] c"the JSON ends too early\00", align 1
@.str.182 = private unnamed_addr constant [29 x i8] c"the JSON is not correct at: \00", align 1
@.str.183 = private unnamed_addr constant [15 x i16] [i16 119, i16 105, i16 110, i16 115, i16 113, i16 108, i16 105, i16 116, i16 101, i16 51, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.184 = private unnamed_addr constant [109 x i8] c"tables need SQLite, which is not on this computer; on Linux, install the package libsqlite3-0 or sqlite-libs\00", align 1
@.str.185 = private unnamed_addr constant [16 x i8] c"sqlite3_open_v2\00", align 1
@.str.186 = private unnamed_addr constant [13 x i8] c"sqlite3_exec\00", align 1
@sql_exec = internal unnamed_addr global ptr null, align 8
@.str.187 = private unnamed_addr constant [19 x i8] c"sqlite3_prepare_v2\00", align 1
@sql_prepare_v2 = internal unnamed_addr global ptr null, align 8
@.str.188 = private unnamed_addr constant [19 x i8] c"sqlite3_bind_int64\00", align 1
@.str.189 = private unnamed_addr constant [20 x i8] c"sqlite3_bind_double\00", align 1
@sql_bind_double = internal unnamed_addr global ptr null, align 8
@.str.190 = private unnamed_addr constant [18 x i8] c"sqlite3_bind_text\00", align 1
@sql_bind_text = internal unnamed_addr global ptr null, align 8
@.str.191 = private unnamed_addr constant [29 x i8] c"sqlite3_bind_parameter_count\00", align 1
@.str.192 = private unnamed_addr constant [13 x i8] c"sqlite3_step\00", align 1
@sql_step = internal unnamed_addr global ptr null, align 8
@.str.193 = private unnamed_addr constant [17 x i8] c"sqlite3_finalize\00", align 1
@.str.194 = private unnamed_addr constant [16 x i8] c"sqlite3_changes\00", align 1
@.str.195 = private unnamed_addr constant [21 x i8] c"sqlite3_busy_timeout\00", align 1
@.str.196 = private unnamed_addr constant [20 x i8] c"sqlite3_column_type\00", align 1
@sql_column_type = internal unnamed_addr global ptr null, align 8
@.str.197 = private unnamed_addr constant [21 x i8] c"sqlite3_column_int64\00", align 1
@.str.198 = private unnamed_addr constant [22 x i8] c"sqlite3_column_double\00", align 1
@sql_column_double = internal unnamed_addr global ptr null, align 8
@.str.199 = private unnamed_addr constant [20 x i8] c"sqlite3_column_text\00", align 1
@.str.200 = private unnamed_addr constant [26 x i8] c"sqlite3_last_insert_rowid\00", align 1
@.str.201 = private unnamed_addr constant [15 x i8] c"sqlite3_errmsg\00", align 1
@.str.202 = private unnamed_addr constant [6 x i8] c" TEXT\00", align 1
@.str.203 = private unnamed_addr constant [6 x i8] c" REAL\00", align 1
@.str.204 = private unnamed_addr constant [9 x i8] c" INTEGER\00", align 1
@.str.205 = private unnamed_addr constant [30 x i8] c"the database cannot do this: \00", align 1
@.str.206 = private unnamed_addr constant [13 x i8] c"there is no \00", align 1
@.str.207 = private unnamed_addr constant [14 x i8] c" with the id \00", align 1
@.str.208 = private unnamed_addr constant [78 x i8] c"!#$%&'*+-.^_`|~0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00", align 1
@.str.209 = private unnamed_addr constant [29 x i8] c"this header is not allowed: \00", align 1
@.str.210 = private unnamed_addr constant [12 x i8] c"kurz%016llx\00", align 1
@.str.211 = private unnamed_addr constant [31 x i8] c"cannot make a temporary folder\00", align 1
@.str.212 = private unnamed_addr constant [5 x i8] c"\0D\0A\0D\0A\00", align 1
@.str.213 = private unnamed_addr constant [4 x i8] c" \0D\0A\00", align 1
@.str.214 = private unnamed_addr constant [11 x i8] c"HTTP/1.0\0D\0A\00", align 1
@.str.215 = private unnamed_addr constant [11 x i8] c"HTTP/1.1\0D\0A\00", align 1
@.str.216 = private unnamed_addr constant [18 x i8] c"transfer-encoding\00", align 1
@.str.217 = private unnamed_addr constant [15 x i8] c"content-length\00", align 1
@.str.218 = private unnamed_addr constant [7 x i8] c"expect\00", align 1
@.str.219 = private unnamed_addr constant [13 x i8] c"100-continue\00", align 1
@.str.220 = private unnamed_addr constant [26 x i8] c"HTTP/1.1 100 Continue\0D\0A\0D\0A\00", align 1
@.str.221 = private unnamed_addr constant [11 x i8] c"connection\00", align 1
@.str.222 = private unnamed_addr constant [6 x i8] c"close\00", align 1
@.str.223 = private unnamed_addr constant [3 x i8] c"/:\00", align 1
@.str.224 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.225 = private unnamed_addr constant [13 x i8] c"HTTP/1.1 %d \00", align 1
@.str.226 = private unnamed_addr constant [42 x i8] c"Content-Type: text/plain; charset=utf-8\0D\0A\00", align 1
@.str.227 = private unnamed_addr constant [34 x i8] c"X-Content-Type-Options: nosniff\0D\0A\00", align 1
@.str.228 = private unnamed_addr constant [23 x i8] c"Content-Length: %llu\0D\0A\00", align 1
@.str.229 = private unnamed_addr constant [22 x i8] c"Connection: close\0D\0A\0D\0A\00", align 1
@.str.230 = private unnamed_addr constant [3 x i8] c"OK\00", align 1
@.str.231 = private unnamed_addr constant [8 x i8] c"Created\00", align 1
@.str.232 = private unnamed_addr constant [11 x i8] c"No Content\00", align 1
@.str.233 = private unnamed_addr constant [18 x i8] c"Moved Permanently\00", align 1
@.str.234 = private unnamed_addr constant [6 x i8] c"Found\00", align 1
@.str.235 = private unnamed_addr constant [10 x i8] c"See Other\00", align 1
@.str.236 = private unnamed_addr constant [13 x i8] c"Not Modified\00", align 1
@.str.237 = private unnamed_addr constant [12 x i8] c"Bad Request\00", align 1
@.str.238 = private unnamed_addr constant [13 x i8] c"Unauthorized\00", align 1
@.str.239 = private unnamed_addr constant [10 x i8] c"Forbidden\00", align 1
@.str.240 = private unnamed_addr constant [10 x i8] c"Not Found\00", align 1
@.str.241 = private unnamed_addr constant [19 x i8] c"Method Not Allowed\00", align 1
@.str.242 = private unnamed_addr constant [9 x i8] c"Conflict\00", align 1
@.str.243 = private unnamed_addr constant [18 x i8] c"Content Too Large\00", align 1
@.str.244 = private unnamed_addr constant [22 x i8] c"Unprocessable Content\00", align 1
@.str.245 = private unnamed_addr constant [18 x i8] c"Too Many Requests\00", align 1
@.str.246 = private unnamed_addr constant [32 x i8] c"Request Header Fields Too Large\00", align 1
@.str.247 = private unnamed_addr constant [22 x i8] c"Internal Server Error\00", align 1
@.str.248 = private unnamed_addr constant [16 x i8] c"Not Implemented\00", align 1
@.str.249 = private unnamed_addr constant [20 x i8] c"Service Unavailable\00", align 1
@.str.250 = private unnamed_addr constant [7 x i8] c"Status\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = load ptr, ptr @trying, align 8, !tbaa !14
  store ptr %4, ptr %3, align 16, !tbaa !17
  store ptr %3, ptr @trying, align 8, !tbaa !14
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %6 = call i32 @_setjmp(ptr noundef nonnull %5, ptr noundef null) #50
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #41
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 16, !tbaa !17
  store ptr %12, ptr @trying, align 8, !tbaa !14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #51
  unreachable

7:                                                ; preds = %3
  %8 = trunc nuw nsw i64 %0 to i32
  store i32 %8, ptr @next_status, align 4, !tbaa !10
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #51
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = load ptr, ptr @trying, align 8, !tbaa !14
  %5 = icmp eq ptr %4, null
  br i1 %5, label %11, label %6

6:                                                ; preds = %2
  %7 = tail call ptr @rt_copy(ptr noundef %0)
  store ptr %7, ptr @problem, align 8, !tbaa !19
  store i32 %1, ptr @problem_line, align 4, !tbaa !10
  %8 = load i32, ptr @next_status, align 4, !tbaa !10
  store i32 %8, ptr @problem_status, align 4, !tbaa !10
  store i32 500, ptr @next_status, align 4, !tbaa !10
  %9 = load ptr, ptr @trying, align 8, !tbaa !14
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  tail call void @longjmp(ptr noundef nonnull %10, i32 noundef 1) #52
  unreachable

11:                                               ; preds = %2
  %12 = load ptr, ptr @test_name, align 8, !tbaa !19
  %13 = icmp eq ptr %12, null
  br i1 %13, label %15, label %14

14:                                               ; preds = %11
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #51
  unreachable

15:                                               ; preds = %11
  %16 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %17 = tail call i32 @fflush(ptr noundef %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %18 = call ptr @__acrt_iob_func(i32 noundef 2) #41
  %19 = call i32 @fputs(ptr noundef nonnull @.str.3, ptr noundef %18)
  %20 = call ptr @__acrt_iob_func(i32 noundef 2) #41
  %21 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %20)
  %22 = call ptr @__acrt_iob_func(i32 noundef 2) #41
  %23 = call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %22)
  %24 = call ptr @__acrt_iob_func(i32 noundef 2) #41
  %25 = call i32 @fputs(ptr noundef %0, ptr noundef %24)
  %26 = call ptr @__acrt_iob_func(i32 noundef 2) #41
  %27 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %26)
  call void @_Exit(i32 noundef 1) #53
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #51
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull align 1 %0, i64 %3, i1 false)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr nonnull align 1 %1, i64 %5, i1 false)
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !21
  ret ptr %4
}

; Function Attrs: noreturn nounwind
declare dllimport void @longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.144, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !19
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = load i32, ptr %3, align 16
  %12 = icmp eq i32 %11, 544108320
  %13 = select i1 %12, ptr @.str.40, ptr @.str.17
  %14 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %15 = call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = load i32, ptr %3, align 16
  %17 = icmp eq i32 %16, 544108320
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %21 = call i32 @fputs(ptr noundef nonnull %19, ptr noundef %20)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %22

22:                                               ; preds = %10, %2
  %23 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %24 = call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %23)
  %25 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %26 = call i32 @fputs(ptr noundef %0, ptr noundef %25)
  %27 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %28 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %27)
  %29 = call ptr @__acrt_iob_func(i32 noundef 1) #41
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
  %10 = phi ptr [ %11, %17 ], [ @.str.8, %5 ]
  %11 = phi ptr [ %21, %17 ], [ %3, %5 ]
  %12 = phi i32 [ %15, %17 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #41
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.124)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #41
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !21
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %24, label %8

24:                                               ; preds = %8, %17, %5
  %25 = phi i32 [ 0, %5 ], [ %12, %8 ], [ %15, %17 ]
  %26 = phi ptr [ @.str.8, %5 ], [ %10, %8 ], [ %11, %17 ]
  %27 = phi i32 [ 0, %5 ], [ %9, %8 ], [ %19, %17 ]
  %28 = icmp eq i32 %25, 0
  br i1 %28, label %32, label %29

29:                                               ; preds = %24
  %30 = sub nsw i32 %1, %25
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.125, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.126, i32 noundef %1)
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
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @GetCurrentThreadStackLimits(ptr noundef nonnull %1, ptr noundef nonnull %2) #41
  %3 = load i64, ptr %2, align 8, !tbaa !22
  %4 = inttoptr i64 %3 to ptr
  store ptr %4, ptr @stack_base, align 8, !tbaa !19
  br label %5

5:                                                ; preds = %18, %0
  %6 = phi i64 [ 0, %0 ], [ %26, %18 ]
  %7 = phi i64 [ 0, %0 ], [ %29, %18 ]
  %8 = shl nuw nsw i64 %7, 3
  %9 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %6
  %10 = load i16, ptr %9, align 2, !tbaa !24
  %11 = zext i16 %10 to i64
  %12 = icmp samesign ugt i64 %8, %11
  %13 = zext i1 %12 to i64
  %14 = add i64 %6, %13
  %15 = trunc i64 %14 to i8
  %16 = getelementptr inbounds nuw i8, ptr @class_of, i64 %7
  store i8 %15, ptr %16, align 2, !tbaa !21
  %17 = icmp eq i64 %7, 1024
  br i1 %17, label %30, label %18, !llvm.loop !26

18:                                               ; preds = %5
  %19 = or disjoint i64 %7, 1
  %20 = shl nuw nsw i64 %19, 3
  %21 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %14
  %22 = load i16, ptr %21, align 2, !tbaa !24
  %23 = zext i16 %22 to i64
  %24 = icmp samesign ugt i64 %20, %23
  %25 = zext i1 %24 to i64
  %26 = add i64 %14, %25
  %27 = trunc i64 %26 to i8
  %28 = getelementptr inbounds nuw i8, ptr @class_of, i64 %19
  store i8 %27, ptr %28, align 1, !tbaa !21
  %29 = add nuw nsw i64 %7, 2
  br label %5

30:                                               ; preds = %5
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  %31 = load i64, ptr @root_count, align 8, !tbaa !22
  %32 = icmp eq i64 %31, 4096
  br i1 %32, label %33, label %34

33:                                               ; preds = %30
  call fastcc void @out_of_memory() #51
  unreachable

34:                                               ; preds = %30
  %35 = add i64 %31, 1
  store i64 %35, ptr @root_count, align 8, !tbaa !22
  %36 = getelementptr inbounds nuw ptr, ptr @roots, i64 %31
  store ptr @problem, ptr %36, align 8, !tbaa !28
  %37 = call i32 @SetConsoleOutputCP(i32 noundef 65001) #41
  %38 = call i32 @SetConsoleCP(i32 noundef 65001) #41
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #51
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !22
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !28
  ret void
}

declare dllimport i32 @SetConsoleOutputCP(i32 noundef) local_unnamed_addr #9

declare dllimport i32 @SetConsoleCP(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal void @rt_end() local_unnamed_addr #6 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %2 = tail call i32 @fflush(ptr noundef %1)
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_add(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #51
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %2) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #51
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #5 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = tail call ptr @__acrt_iob_func(i32 noundef 2) #41
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.127, ptr noundef %3)
  tail call void @_Exit(i32 noundef 1) #53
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
  %9 = icmp ugt i64 %3, 8192
  br i1 %9, label %10, label %75

10:                                               ; preds = %8
  %11 = add i64 %0, 65624
  %12 = lshr i64 %11, 16
  %13 = and i64 %11, -65536
  %14 = tail call ptr @VirtualAlloc(ptr noundef null, i64 noundef range(i64 0, -65535) %13, i32 noundef 12288, i32 noundef 4) #41
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #51
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  store ptr null, ptr %14, align 8, !tbaa !30
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 %3, ptr %19, align 8, !tbaa !22
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 1, ptr %20, align 8, !tbaa !22
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 %12, ptr %21, align 8, !tbaa !22
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i8 %18, ptr %22, align 8, !tbaa !32
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 33
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %23, i8 0, i64 7, i1 false)
  store ptr %26, ptr %24, align 8, !tbaa !34
  store i8 0, ptr %26, align 8, !tbaa !21
  %27 = ptrtoint ptr %26 to i64
  %28 = and i64 %27, -16
  %29 = add i64 %28, 16
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr %25, align 8, !tbaa !36
  %31 = load ptr, ptr @blocks, align 8, !tbaa !30
  store ptr %31, ptr %14, align 8, !tbaa !37
  store ptr %14, ptr @blocks, align 8, !tbaa !30
  %32 = load i64, ptr @table_used, align 8, !tbaa !22
  %33 = add i64 %32, %12
  %34 = shl i64 %33, 1
  %35 = load i64, ptr @table_size, align 8, !tbaa !22
  %36 = icmp ugt i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %33)
  %38 = load ptr, ptr %25, align 8, !tbaa !36
  br label %216

39:                                               ; preds = %17
  %40 = ptrtoint ptr %14 to i64
  %41 = lshr i64 %40, 16
  %42 = icmp eq i64 %12, 0
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = add i64 %35, -1
  %45 = load ptr, ptr @table, align 8, !tbaa !38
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
  %59 = load ptr, ptr %58, align 8, !tbaa !30
  %60 = icmp eq ptr %59, null
  %61 = add i64 %56, 1
  br i1 %60, label %62, label %54, !llvm.loop !40

62:                                               ; preds = %54
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %64 = inttoptr i64 %51 to ptr
  store ptr %64, ptr %63, align 8, !tbaa !30
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  store ptr %14, ptr %65, align 8, !tbaa !30
  %66 = add nuw nsw i64 %50, 1
  %67 = icmp eq i64 %66, %12
  br i1 %67, label %46, label %49, !llvm.loop !41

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
  %79 = load i8, ptr %78, align 1, !tbaa !21
  %80 = zext i8 %79 to i64
  %81 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %80
  %82 = zext i1 %1 to i64
  %83 = getelementptr inbounds nuw ptr, ptr %81, i64 %82
  %84 = load ptr, ptr %83, align 8, !tbaa !42
  %85 = icmp eq ptr %84, null
  br i1 %85, label %90, label %86

86:                                               ; preds = %75
  %87 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %88 = load i16, ptr %87, align 2, !tbaa !24
  %89 = zext i16 %88 to i64
  br label %212

90:                                               ; preds = %75
  %91 = zext i1 %1 to i8
  %92 = load ptr, ptr @spare_blocks, align 8, !tbaa !30
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = load ptr, ptr %92, align 8, !tbaa !37
  br label %117

96:                                               ; preds = %90
  %97 = tail call ptr @VirtualAlloc(ptr noundef null, i64 noundef 1048576, i32 noundef 12288, i32 noundef 4) #41
  %98 = icmp eq ptr %97, null
  br i1 %98, label %116, label %99

99:                                               ; preds = %96
  %100 = load ptr, ptr @spare_blocks, align 8, !tbaa !30
  store ptr %100, ptr %97, align 8, !tbaa !37
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 65536
  store ptr %97, ptr %101, align 8, !tbaa !37
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 131072
  store ptr %101, ptr %102, align 8, !tbaa !37
  %103 = getelementptr inbounds nuw i8, ptr %97, i64 196608
  store ptr %102, ptr %103, align 8, !tbaa !37
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 262144
  store ptr %103, ptr %104, align 8, !tbaa !37
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 327680
  store ptr %104, ptr %105, align 8, !tbaa !37
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 393216
  store ptr %105, ptr %106, align 8, !tbaa !37
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 458752
  store ptr %106, ptr %107, align 8, !tbaa !37
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 524288
  store ptr %107, ptr %108, align 8, !tbaa !37
  %109 = getelementptr inbounds nuw i8, ptr %97, i64 589824
  store ptr %108, ptr %109, align 8, !tbaa !37
  %110 = getelementptr inbounds nuw i8, ptr %97, i64 655360
  store ptr %109, ptr %110, align 8, !tbaa !37
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 720896
  store ptr %110, ptr %111, align 8, !tbaa !37
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 786432
  store ptr %111, ptr %112, align 8, !tbaa !37
  %113 = getelementptr inbounds nuw i8, ptr %97, i64 851968
  store ptr %112, ptr %113, align 8, !tbaa !37
  %114 = getelementptr inbounds nuw i8, ptr %97, i64 917504
  store ptr %113, ptr %114, align 8, !tbaa !37
  %115 = getelementptr inbounds nuw i8, ptr %97, i64 983040
  store ptr %114, ptr %115, align 8, !tbaa !37
  br label %117

116:                                              ; preds = %96
  tail call fastcc void @out_of_memory() #51
  unreachable

117:                                              ; preds = %99, %94
  %118 = phi ptr [ %114, %99 ], [ %95, %94 ]
  %119 = phi ptr [ %115, %99 ], [ %92, %94 ]
  store ptr %118, ptr @spare_blocks, align 8, !tbaa !30
  %120 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %121 = load i16, ptr %120, align 2, !tbaa !24
  %122 = zext i16 %121 to i64
  %123 = zext i16 %121 to i32
  %124 = add nuw nsw i32 %123, 1
  %125 = udiv i32 65464, %124
  %126 = zext nneg i32 %125 to i64
  store ptr null, ptr %119, align 8, !tbaa !30
  %127 = getelementptr inbounds nuw i8, ptr %119, i64 8
  store i64 %122, ptr %127, align 8, !tbaa !22
  %128 = getelementptr inbounds nuw i8, ptr %119, i64 16
  store i64 %126, ptr %128, align 8, !tbaa !22
  %129 = getelementptr inbounds nuw i8, ptr %119, i64 24
  store i64 1, ptr %129, align 8, !tbaa !22
  %130 = getelementptr inbounds nuw i8, ptr %119, i64 32
  store i8 %91, ptr %130, align 8, !tbaa !32
  %131 = getelementptr inbounds nuw i8, ptr %119, i64 33
  %132 = getelementptr inbounds nuw i8, ptr %119, i64 40
  %133 = getelementptr inbounds nuw i8, ptr %119, i64 48
  %134 = getelementptr inbounds nuw i8, ptr %119, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %131, i8 0, i64 7, i1 false)
  store ptr %134, ptr %132, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %134, i8 0, i64 %126, i1 false)
  %135 = ptrtoint ptr %134 to i64
  %136 = add i64 %135, 15
  %137 = add i64 %136, %126
  %138 = and i64 %137, -16
  %139 = inttoptr i64 %138 to ptr
  store ptr %139, ptr %133, align 8, !tbaa !36
  %140 = load ptr, ptr @blocks, align 8, !tbaa !30
  store ptr %140, ptr %119, align 8, !tbaa !37
  store ptr %119, ptr @blocks, align 8, !tbaa !30
  %141 = load i64, ptr @table_used, align 8, !tbaa !22
  %142 = add i64 %141, 1
  %143 = shl i64 %142, 1
  %144 = load i64, ptr @table_size, align 8, !tbaa !22
  %145 = icmp ugt i64 %143, %144
  br i1 %145, label %146, label %148

146:                                              ; preds = %117
  tail call fastcc void @table_rebuild(i64 noundef %142)
  %147 = load ptr, ptr %133, align 8, !tbaa !36
  br label %176

148:                                              ; preds = %117
  %149 = ptrtoint ptr %119 to i64
  %150 = lshr i64 %149, 16
  %151 = add i64 %144, -1
  %152 = load ptr, ptr @table, align 8, !tbaa !38
  %153 = mul i64 %150, -7046029254386353131
  %154 = lshr i64 %153, 20
  br label %155

155:                                              ; preds = %155, %148
  %156 = phi i64 [ %154, %148 ], [ %162, %155 ]
  %157 = and i64 %156, %151
  %158 = shl i64 %157, 4
  %159 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %160 = load ptr, ptr %159, align 8, !tbaa !30
  %161 = icmp eq ptr %160, null
  %162 = add i64 %157, 1
  br i1 %161, label %163, label %155, !llvm.loop !40

163:                                              ; preds = %155
  %164 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %165 = inttoptr i64 %150 to ptr
  store ptr %165, ptr %164, align 8, !tbaa !30
  %166 = getelementptr inbounds nuw i8, ptr %164, i64 8
  store ptr %119, ptr %166, align 8, !tbaa !30
  %167 = load i64, ptr @lowest, align 8, !tbaa !22
  %168 = icmp ugt i64 %167, %149
  br i1 %168, label %169, label %170

169:                                              ; preds = %163
  store i64 %149, ptr @lowest, align 8, !tbaa !22
  br label %170

170:                                              ; preds = %169, %163
  %171 = add i64 %149, 65536
  %172 = load i64, ptr @highest, align 8, !tbaa !22
  %173 = icmp ugt i64 %171, %172
  br i1 %173, label %174, label %175

174:                                              ; preds = %170
  store i64 %171, ptr @highest, align 8, !tbaa !22
  br label %175

175:                                              ; preds = %174, %170
  store i64 %142, ptr @table_used, align 8, !tbaa !22
  br label %176

176:                                              ; preds = %175, %146
  %177 = phi ptr [ %139, %175 ], [ %147, %146 ]
  %178 = load ptr, ptr %83, align 8, !tbaa !42
  %179 = and i64 %126, 3
  %180 = icmp eq i64 %179, 0
  br i1 %180, label %190, label %181

181:                                              ; preds = %176, %181
  %182 = phi ptr [ %187, %181 ], [ %178, %176 ]
  %183 = phi i64 [ %185, %181 ], [ %126, %176 ]
  %184 = phi i64 [ %188, %181 ], [ 0, %176 ]
  %185 = add i64 %183, -1
  %186 = mul i64 %185, %122
  %187 = getelementptr inbounds nuw i8, ptr %177, i64 %186
  store ptr %182, ptr %187, align 8, !tbaa !44
  %188 = add i64 %184, 1
  %189 = icmp eq i64 %188, %179
  br i1 %189, label %190, label %181, !llvm.loop !46

190:                                              ; preds = %181, %176
  %191 = phi ptr [ %178, %176 ], [ %187, %181 ]
  %192 = phi i64 [ %126, %176 ], [ %185, %181 ]
  %193 = add nsw i32 %125, -1
  %194 = icmp ult i32 %193, 3
  br i1 %194, label %211, label %195

195:                                              ; preds = %190, %195
  %196 = phi ptr [ %209, %195 ], [ %191, %190 ]
  %197 = phi i64 [ %207, %195 ], [ %192, %190 ]
  %198 = add i64 %197, -1
  %199 = mul i64 %198, %122
  %200 = getelementptr inbounds nuw i8, ptr %177, i64 %199
  store ptr %196, ptr %200, align 8, !tbaa !44
  %201 = add i64 %197, -2
  %202 = mul i64 %201, %122
  %203 = getelementptr inbounds nuw i8, ptr %177, i64 %202
  store ptr %200, ptr %203, align 8, !tbaa !44
  %204 = add i64 %197, -3
  %205 = mul i64 %204, %122
  %206 = getelementptr inbounds nuw i8, ptr %177, i64 %205
  store ptr %203, ptr %206, align 8, !tbaa !44
  %207 = add i64 %197, -4
  %208 = mul i64 %207, %122
  %209 = getelementptr inbounds nuw i8, ptr %177, i64 %208
  store ptr %206, ptr %209, align 8, !tbaa !44
  %210 = icmp eq i64 %207, 0
  br i1 %210, label %211, label %195, !llvm.loop !48

211:                                              ; preds = %195, %190
  store ptr %177, ptr %83, align 8, !tbaa !42
  br label %212

212:                                              ; preds = %86, %211
  %213 = phi i64 [ %89, %86 ], [ %122, %211 ]
  %214 = phi ptr [ %84, %86 ], [ %177, %211 ]
  %215 = load ptr, ptr %214, align 8, !tbaa !44
  store ptr %215, ptr %83, align 8, !tbaa !42
  br label %216

216:                                              ; preds = %74, %37, %212
  %217 = phi i64 [ %213, %212 ], [ %3, %37 ], [ %3, %74 ]
  %218 = phi ptr [ %214, %212 ], [ %38, %37 ], [ %30, %74 ]
  %219 = load i64, ptr @allocated, align 8, !tbaa !22
  %220 = add i64 %219, %217
  store i64 %220, ptr @allocated, align 8, !tbaa !22
  br i1 %1, label %221, label %222

221:                                              ; preds = %216
  tail call void @llvm.memset.p0.i64(ptr align 1 %218, i8 0, i64 %217, i1 false)
  br label %222

222:                                              ; preds = %221, %216
  ret ptr %218
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define internal fastcc ptr @copy_part(ptr noundef readonly captures(none) %0, i64 noundef %1) unnamed_addr #6 {
  %3 = add i64 %1, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr align 1 %0, i64 %1, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %1
  store i8 0, ptr %5, align 1, !tbaa !21
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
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
  br i1 %15, label %16, label %6, !llvm.loop !49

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
  %53 = load i8, ptr %52, align 1, !tbaa !21
  %54 = add i64 %49, 1
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 %49
  store i8 %53, ptr %55, align 1, !tbaa !21
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %57, label %48, !llvm.loop !53

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %59 = add i64 %58, 1
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr nonnull readonly align 16 %3, i64 %58, i1 false)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %58
  store i8 0, ptr %61, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #41
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 16 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.128, i32 noundef 15, double noundef %1)
  %4 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #41
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.128, i32 noundef 16, double noundef %1)
  %8 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #41
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.128, i32 noundef 17, double noundef %1)
  %12 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #41
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.129) #41
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.130, i64 3, i1 false)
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

; Function Attrs: nounwind uwtable
define internal i32 @write_text(ptr noundef %0, i64 noundef range(i64 -2147483647, 2147484754) %1, ptr noundef %2, ...) unnamed_addr #6 {
  %4 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  %6 = call i32 @__stdio_common_vsprintf(i64 noundef 2, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %5) #41
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i32 %6
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %6 = icmp sgt i64 %0, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %3
  store i8 0, ptr %5, align 16, !tbaa !21
  br label %106

8:                                                ; preds = %21
  %9 = icmp ult i64 %23, 513
  br i1 %9, label %28, label %26

10:                                               ; preds = %3, %21
  %11 = phi i64 [ %23, %21 ], [ 1, %3 ]
  %12 = phi i64 [ %24, %21 ], [ 0, %3 ]
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !21
  %15 = icmp eq i8 %14, 116
  br i1 %15, label %16, label %21

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i64, ptr %2, i64 %12
  %18 = load i64, ptr %17, align 8, !tbaa !22
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #41
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !54

26:                                               ; preds = %8
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %23, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %8, %26
  %29 = phi ptr [ %27, %26 ], [ %5, %8 ]
  br label %32

30:                                               ; preds = %101
  store i8 0, ptr %103, align 1, !tbaa !21
  %31 = icmp eq ptr %29, %5
  br i1 %31, label %106, label %114

32:                                               ; preds = %28, %101
  %33 = phi i64 [ %104, %101 ], [ 0, %28 ]
  %34 = phi ptr [ %103, %101 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 %33
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = getelementptr inbounds nuw i64, ptr %2, i64 %33
  switch i8 %36, label %97 [
    i8 105, label %38
    i8 102, label %94
  ]

38:                                               ; preds = %32
  %39 = load i64, ptr %37, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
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
  store i8 %46, ptr %48, align 1, !tbaa !21
  %49 = udiv i64 %43, 10
  %50 = icmp ult i64 %43, 10
  br i1 %50, label %51, label %41, !llvm.loop !49

51:                                               ; preds = %41
  %52 = icmp slt i64 %39, 0
  br i1 %52, label %53, label %54

53:                                               ; preds = %51
  store i8 45, ptr %34, align 1, !tbaa !21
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
  %70 = load <16 x i8>, ptr %68, align 1, !tbaa !21
  %71 = load <16 x i8>, ptr %69, align 1, !tbaa !21
  %72 = shufflevector <16 x i8> %70, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %73 = shufflevector <16 x i8> %71, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %74 = getelementptr inbounds nuw i8, ptr %63, i64 %65
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  store <16 x i8> %72, ptr %74, align 1, !tbaa !21
  store <16 x i8> %73, ptr %75, align 1, !tbaa !21
  %76 = add nuw i64 %65, 32
  %77 = icmp eq i64 %76, %60
  br i1 %77, label %78, label %64, !llvm.loop !55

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
  %88 = load i8, ptr %87, align 1, !tbaa !21
  %89 = add i64 %84, 1
  %90 = getelementptr inbounds nuw i8, ptr %34, i64 %84
  store i8 %88, ptr %90, align 1, !tbaa !21
  %91 = icmp eq i64 %86, 0
  br i1 %91, label %92, label %83, !llvm.loop !56

92:                                               ; preds = %83, %78, %54
  %93 = phi i64 [ %55, %54 ], [ %61, %78 ], [ %89, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %101

94:                                               ; preds = %32
  %95 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %95)
  %96 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #41
  br label %101

97:                                               ; preds = %32
  %98 = load i64, ptr %37, align 8, !tbaa !22
  %99 = inttoptr i64 %98 to ptr
  %100 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %99) #41
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %99, i64 %100, i1 false)
  br label %101

101:                                              ; preds = %92, %97, %94
  %102 = phi i64 [ %93, %92 ], [ %100, %97 ], [ %96, %94 ]
  %103 = getelementptr inbounds nuw i8, ptr %34, i64 %102
  %104 = add nuw nsw i64 %33, 1
  %105 = icmp eq i64 %104, %0
  br i1 %105, label %30, label %32, !llvm.loop !57

106:                                              ; preds = %7, %30
  %107 = phi ptr [ %5, %7 ], [ %103, %30 ]
  %108 = ptrtoint ptr %107 to i64
  %109 = ptrtoint ptr %5 to i64
  %110 = sub i64 %108, %109
  %111 = add i64 %110, 1
  %112 = call fastcc ptr @rt_alloc(i64 noundef %111, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %112, ptr nonnull readonly align 16 %5, i64 %110, i1 false)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 %110
  store i8 0, ptr %113, align 1, !tbaa !21
  br label %114

114:                                              ; preds = %30, %106
  %115 = phi ptr [ %112, %106 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret ptr %115
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %51

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #51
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
  br i1 %31, label %32, label %24, !llvm.loop !58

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
  br i1 %50, label %19, label %34, !llvm.loop !59

51:                                               ; preds = %2, %32
  %52 = phi ptr [ %14, %32 ], [ @.str.8, %2 ]
  ret ptr %52
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = sext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal i64 @rt_text_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #15 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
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
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %14, label %4, !llvm.loop !60

14:                                               ; preds = %4, %1
  %15 = phi i64 [ 0, %1 ], [ %10, %4 ]
  ret i64 %15
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_get(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !21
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
  %14 = load i8, ptr %13, align 1, !tbaa !21
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %6, !llvm.loop !60

16:                                               ; preds = %6
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %12, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %12
  br i1 %20, label %23, label %21

21:                                               ; preds = %3, %16
  %22 = phi i64 [ %12, %16 ], [ 0, %3 ]
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #51
  unreachable

23:                                               ; preds = %16
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %29, label %40

25:                                               ; preds = %33
  %26 = icmp ult i64 %31, 2
  %27 = icmp eq i8 %36, 0
  %28 = or i1 %26, %27
  br i1 %28, label %38, label %29, !llvm.loop !61

29:                                               ; preds = %23, %25
  %30 = phi ptr [ %35, %25 ], [ %0, %23 ]
  %31 = phi i64 [ %32, %25 ], [ %19, %23 ]
  %32 = add nsw i64 %31, -1
  br label %33

33:                                               ; preds = %29, %33
  %34 = phi ptr [ %35, %33 ], [ %30, %29 ]
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = icmp slt i8 %36, -64
  br i1 %37, label %33, label %25, !llvm.loop !62

38:                                               ; preds = %25
  %39 = icmp eq i8 %36, 0
  br i1 %39, label %47, label %40

40:                                               ; preds = %23, %38
  %41 = phi ptr [ %35, %38 ], [ %0, %23 ]
  br label %42

42:                                               ; preds = %40, %42
  %43 = phi ptr [ %44, %42 ], [ %41, %40 ]
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 1
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = icmp slt i8 %45, -64
  br i1 %46, label %42, label %47, !llvm.loop !62

47:                                               ; preds = %42, %38
  %48 = phi ptr [ %35, %38 ], [ %41, %42 ]
  %49 = phi ptr [ %35, %38 ], [ %44, %42 ]
  %50 = ptrtoint ptr %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = sub i64 %50, %51
  %53 = add i64 %52, 1
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %48, i64 %52, i1 false)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %52
  store i8 0, ptr %55, align 1, !tbaa !21
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_text_slice(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !21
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
  %14 = load i8, ptr %13, align 1, !tbaa !21
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %16, label %6, !llvm.loop !60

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
  br i1 %34, label %35, label %46, !llvm.loop !61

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
  %44 = load i8, ptr %43, align 1, !tbaa !21
  %45 = icmp slt i8 %44, -64
  br i1 %45, label %41, label %33, !llvm.loop !62

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !61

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
  %61 = load i8, ptr %60, align 1, !tbaa !21
  %62 = icmp slt i8 %61, -64
  br i1 %62, label %58, label %50, !llvm.loop !62

63:                                               ; preds = %50, %52
  %64 = phi ptr [ %55, %52 ], [ %60, %50 ]
  %65 = ptrtoint ptr %64 to i64
  %66 = ptrtoint ptr %48 to i64
  %67 = sub i64 %65, %66
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @rt_alloc(i64 noundef %68, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %69, ptr nonnull readonly align 1 %48, i64 %67, i1 false)
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 %67
  store i8 0, ptr %70, align 1, !tbaa !21
  br label %71

71:                                               ; preds = %16, %63
  %72 = phi ptr [ %69, %63 ], [ @.str.8, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #41
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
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

; Function Attrs: nofree norecurse nounwind memory(argmem: read) uwtable
define internal i64 @rt_find(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = ptrtoint ptr %0 to i64
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = ptrtoint ptr %4 to i64
  %6 = icmp eq ptr %4, null
  br i1 %6, label %47, label %7

7:                                                ; preds = %2
  %8 = icmp ult ptr %0, %4
  br i1 %8, label %9, label %47

9:                                                ; preds = %7
  %10 = sub i64 %5, %3
  %11 = icmp ult i64 %10, 4
  br i1 %11, label %35, label %12

12:                                               ; preds = %9
  %13 = and i64 %10, -4
  %14 = getelementptr i8, ptr %0, i64 %13
  br label %15

15:                                               ; preds = %15, %12
  %16 = phi i64 [ 0, %12 ], [ %29, %15 ]
  %17 = phi <2 x i64> [ zeroinitializer, %12 ], [ %27, %15 ]
  %18 = phi <2 x i64> [ zeroinitializer, %12 ], [ %28, %15 ]
  %19 = getelementptr i8, ptr %0, i64 %16
  %20 = getelementptr i8, ptr %19, i64 2
  %21 = load <2 x i8>, ptr %19, align 1, !tbaa !21
  %22 = load <2 x i8>, ptr %20, align 1, !tbaa !21
  %23 = icmp sgt <2 x i8> %21, splat (i8 -65)
  %24 = icmp sgt <2 x i8> %22, splat (i8 -65)
  %25 = zext <2 x i1> %23 to <2 x i64>
  %26 = zext <2 x i1> %24 to <2 x i64>
  %27 = add <2 x i64> %17, %25
  %28 = add <2 x i64> %18, %26
  %29 = add nuw i64 %16, 4
  %30 = icmp eq i64 %29, %13
  br i1 %30, label %31, label %15, !llvm.loop !63

31:                                               ; preds = %15
  %32 = add <2 x i64> %28, %27
  %33 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %32)
  %34 = icmp eq i64 %10, %13
  br i1 %34, label %47, label %35

35:                                               ; preds = %9, %31
  %36 = phi i64 [ 0, %9 ], [ %33, %31 ]
  %37 = phi ptr [ %0, %9 ], [ %14, %31 ]
  br label %38

38:                                               ; preds = %35, %38
  %39 = phi i64 [ %44, %38 ], [ %36, %35 ]
  %40 = phi ptr [ %45, %38 ], [ %37, %35 ]
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = icmp sgt i8 %41, -65
  %43 = zext i1 %42 to i64
  %44 = add nuw nsw i64 %39, %43
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 1
  %46 = icmp eq ptr %45, %4
  br i1 %46, label %47, label %38, !llvm.loop !64

47:                                               ; preds = %38, %31, %7, %2
  %48 = phi i64 [ -1, %2 ], [ 0, %7 ], [ %33, %31 ], [ %44, %38 ]
  ret i64 %48
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #41
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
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
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #41
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !65

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %32, %19
  %29 = phi ptr [ %0, %19 ], [ %41, %32 ]
  %30 = phi ptr [ %25, %19 ], [ %40, %32 ]
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29) #41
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
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #41
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !66

44:                                               ; preds = %7, %10, %3, %28
  %45 = phi ptr [ %25, %28 ], [ %0, %3 ], [ %0, %10 ], [ %0, %7 ]
  ret ptr %45
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #17

; Function Attrs: nounwind uwtable
define internal ptr @rt_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %6, %5 ]
  %4 = load i8, ptr %3, align 1, !tbaa !21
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
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #41
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %18, label %10

10:                                               ; preds = %7, %15
  %11 = phi i64 [ %16, %15 ], [ %8, %7 ]
  %12 = getelementptr i8, ptr %3, i64 %11
  %13 = getelementptr i8, ptr %12, i64 -1
  %14 = load i8, ptr %13, align 1, !tbaa !21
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
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr nonnull readonly align 1 %3, i64 %19, i1 false)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !21
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !21
  %6 = load i8, ptr %4, align 1, !tbaa !21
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
  store i8 %14, ptr %10, align 1, !tbaa !21
  br label %15

15:                                               ; preds = %13, %8
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %19, label %8, !llvm.loop !69

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !21
  %6 = load i8, ptr %4, align 1, !tbaa !21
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
  store i8 %14, ptr %10, align 1, !tbaa !21
  br label %15

15:                                               ; preds = %13, %8
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 1
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %19, label %8, !llvm.loop !69

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #41
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr nonnull readonly align 1 %0, i64 %2, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !21
  %6 = load i8, ptr %4, align 1, !tbaa !21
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
  store i8 %24, ptr %12, align 1, !tbaa !21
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
  %34 = load i8, ptr %33, align 1, !tbaa !21
  %35 = icmp eq i8 %34, 0
  br i1 %35, label %8, label %9, !llvm.loop !70
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = tail call ptr @_errno() #41
  store i32 0, ptr %4, align 4, !tbaa !10
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10)
  %6 = load ptr, ptr %3, align 8, !tbaa !19
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = tail call ptr @_errno() #41
  %10 = load i32, ptr %9, align 4, !tbaa !10
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %8
  %13 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.9) #41
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %12, %8, %2
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.10)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %1) #51
  unreachable

20:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %5
}

declare dllimport ptr @_errno() local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #41
  %5 = load ptr, ptr %3, align 8, !tbaa !19
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.9) #41
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #51
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret double %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #18

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.6, i32 noundef %1) #51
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
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %0, ptr %11, align 8, !tbaa !22
  br label %18

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %1, ptr %13, align 8, !tbaa !71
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
  store ptr %19, ptr %22, align 8, !tbaa !74
  br label %23

23:                                               ; preds = %18, %12
  %24 = phi i64 [ 8, %12 ], [ %20, %18 ]
  %25 = phi i64 [ %0, %12 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !22
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !75
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !76
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !22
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #51
  unreachable

12:                                               ; preds = %6, %3
  %13 = phi i64 [ %1, %3 ], [ %9, %6 ]
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !76
  %16 = getelementptr inbounds i64, ptr %15, i64 %13
  %17 = load i64, ptr %16, align 8, !tbaa !22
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #51
  unreachable

13:                                               ; preds = %7, %4
  %14 = phi i64 [ %1, %4 ], [ %10, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !76
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !22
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
  store i64 %1, ptr %14, align 8, !tbaa !22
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
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %10)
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
  %14 = load i64, ptr %13, align 8, !tbaa !22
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
  store i64 %14, ptr %24, align 8, !tbaa !22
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
  store i64 %2, ptr %21, align 8, !tbaa !22
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !75
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %23, ptr align 8 %22, i64 %27, i1 false)
  %28 = load ptr, ptr %18, align 8, !tbaa !76
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !22
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #51
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !76
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !22
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !75
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %13, ptr nonnull align 8 %16, i64 %18, i1 false)
  %19 = load ptr, ptr %11, align 8, !tbaa !76
  %20 = load i64, ptr %0, align 8, !tbaa !75
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !22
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
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !71
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !74
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !22
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !22
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !22
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !74
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !22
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
  store i64 0, ptr %46, align 8, !tbaa !22
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !75
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #21 {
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
  %14 = load i64, ptr %13, align 8, !tbaa !22
  switch i64 %2, label %25 [
    i64 2, label %15
    i64 1, label %18
  ]

15:                                               ; preds = %11
  %16 = inttoptr i64 %14 to ptr
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #41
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
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext true)
  br i1 %18, label %30, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %24, align 8, !tbaa !71
  br i1 %12, label %25, label %40

25:                                               ; preds = %23
  %26 = icmp ne i64 %16, 0
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef zeroext %26)
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %27, ptr %28, align 8, !tbaa !74
  %29 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %13, ptr %29, align 8, !tbaa !22
  br label %35

30:                                               ; preds = %3
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 32
  store i64 0, ptr %22, align 8, !tbaa !22
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %14, ptr %32, align 8, !tbaa !22
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %31, ptr %33, align 8, !tbaa !74
  %34 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %34, align 8, !tbaa !22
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
  store i64 0, ptr %41, align 8, !tbaa !22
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
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext true)
  br i1 %56, label %68, label %61

61:                                               ; preds = %42
  %62 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %62, align 8, !tbaa !71
  br i1 %50, label %63, label %78

63:                                               ; preds = %61
  %64 = icmp ne i64 %54, 0
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext %64)
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %65, ptr %66, align 8, !tbaa !74
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %51, ptr %67, align 8, !tbaa !22
  br label %73

68:                                               ; preds = %42
  %69 = getelementptr inbounds nuw i8, ptr %60, i64 32
  store i64 0, ptr %60, align 8, !tbaa !22
  %70 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %52, ptr %70, align 8, !tbaa !22
  %71 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %69, ptr %71, align 8, !tbaa !74
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %72, align 8, !tbaa !22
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
  store i64 0, ptr %79, align 8, !tbaa !22
  br label %80

80:                                               ; preds = %68, %73, %78
  store i64 %52, ptr %60, align 8, !tbaa !75
  %81 = load i64, ptr %15, align 8, !tbaa !71
  %82 = add i64 %4, -1
  %83 = icmp ult i64 %82, 8
  %84 = shl i64 %4, 3
  %85 = add i64 %84, 32
  %86 = select i1 %83, i64 %85, i64 32
  %87 = tail call fastcc ptr @rt_alloc(i64 noundef %86, i1 noundef zeroext true)
  br i1 %83, label %88, label %91

88:                                               ; preds = %80
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 32
  store i64 0, ptr %87, align 8, !tbaa !22
  %90 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 %4, ptr %90, align 8, !tbaa !22
  br label %104

91:                                               ; preds = %80
  %92 = getelementptr inbounds nuw i8, ptr %87, i64 24
  store i64 %81, ptr %92, align 8, !tbaa !71
  %93 = icmp eq i64 %4, 0
  br i1 %93, label %94, label %101

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 0, ptr %95, align 8, !tbaa !22
  %96 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %97 = load i64, ptr %96, align 8, !tbaa !71
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 24
  store i64 %97, ptr %99, align 8, !tbaa !71
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 8
  store i64 0, ptr %100, align 8, !tbaa !22
  br label %211

101:                                              ; preds = %91
  %102 = icmp ne i64 %81, 0
  %103 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef zeroext %102)
  br label %104

104:                                              ; preds = %88, %101
  %105 = phi ptr [ %103, %101 ], [ %89, %88 ]
  %106 = phi i64 [ 8, %101 ], [ 24, %88 ]
  %107 = phi i64 [ %4, %101 ], [ %81, %88 ]
  %108 = getelementptr inbounds nuw i8, ptr %87, i64 16
  store ptr %105, ptr %108, align 8, !tbaa !74
  %109 = getelementptr inbounds nuw i8, ptr %87, i64 %106
  store i64 %107, ptr %109, align 8, !tbaa !22
  %110 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %111 = load i64, ptr %110, align 8, !tbaa !71
  %112 = tail call fastcc ptr @rt_alloc(i64 noundef %86, i1 noundef zeroext true)
  br i1 %83, label %113, label %116

113:                                              ; preds = %104
  %114 = getelementptr inbounds nuw i8, ptr %112, i64 32
  store i64 0, ptr %112, align 8, !tbaa !22
  %115 = getelementptr inbounds nuw i8, ptr %112, i64 8
  store i64 %4, ptr %115, align 8, !tbaa !22
  br label %120

116:                                              ; preds = %104
  %117 = getelementptr inbounds nuw i8, ptr %112, i64 24
  store i64 %111, ptr %117, align 8, !tbaa !71
  %118 = icmp ne i64 %111, 0
  %119 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef zeroext %118)
  br label %120

120:                                              ; preds = %113, %116
  %121 = phi ptr [ %119, %116 ], [ %114, %113 ]
  %122 = phi i64 [ 8, %116 ], [ 24, %113 ]
  %123 = phi i64 [ %4, %116 ], [ %111, %113 ]
  %124 = getelementptr inbounds nuw i8, ptr %112, i64 16
  store ptr %121, ptr %124, align 8, !tbaa !74
  %125 = getelementptr inbounds nuw i8, ptr %112, i64 %122
  store i64 %123, ptr %125, align 8, !tbaa !22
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
  %171 = load i64, ptr %170, align 8, !tbaa !22
  %172 = getelementptr inbounds i64, ptr %138, i64 %164
  %173 = load i64, ptr %172, align 8, !tbaa !22
  switch i64 %7, label %186 [
    i64 2, label %174
    i64 1, label %178
  ]

174:                                              ; preds = %169
  %175 = inttoptr i64 %171 to ptr
  %176 = inttoptr i64 %173 to ptr
  %177 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %175, ptr noundef nonnull dereferenceable(1) %176) #41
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
  %203 = load i64, ptr %202, align 8, !tbaa !22
  %204 = getelementptr inbounds i64, ptr %141, i64 %163
  store i64 %203, ptr %204, align 8, !tbaa !22
  %205 = getelementptr inbounds i64, ptr %138, i64 %201
  %206 = load i64, ptr %205, align 8, !tbaa !22
  %207 = getelementptr inbounds i64, ptr %140, i64 %163
  store i64 %206, ptr %207, align 8, !tbaa !22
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
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !22
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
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
  %44 = load i64, ptr %43, align 8, !tbaa !22
  %45 = getelementptr inbounds nuw i64, ptr %35, i64 %40
  store i64 %44, ptr %45, align 8, !tbaa !22
  %46 = add nuw nsw i64 %40, 1
  %47 = load i64, ptr %0, align 8, !tbaa !75
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !83
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = load i64, ptr %0, align 8, !tbaa !75
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !76
  %9 = load i64, ptr %8, align 8, !tbaa !22
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #41
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext false)
  %17 = load i64, ptr %0, align 8, !tbaa !75
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !76
  %22 = load i64, ptr %21, align 8, !tbaa !22
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr nonnull align 1 %23, i64 %24, i1 false)
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !75
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !22
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #41
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !84

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !21
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr nonnull align 1 %1, i64 %3, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !76
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !22
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #41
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
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef zeroext true)
  br i1 %16, label %28, label %21

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %22, align 8, !tbaa !71
  br i1 %10, label %23, label %38

23:                                               ; preds = %21
  %24 = icmp ne i64 %14, 0
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %17, i1 noundef zeroext %24)
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !74
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %11, ptr %27, align 8, !tbaa !22
  br label %33

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 32
  store i64 0, ptr %20, align 8, !tbaa !22
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %12, ptr %30, align 8, !tbaa !22
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %29, ptr %31, align 8, !tbaa !74
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %32, align 8, !tbaa !22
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
  store i64 0, ptr %39, align 8, !tbaa !22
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
  tail call void @rt_fail(ptr noundef nonnull @.str.12, i32 noundef %4) #51
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !76
  %18 = getelementptr inbounds nuw i64, ptr %17, i64 %15
  %19 = load i64, ptr %18, align 8, !tbaa !22
  ret i64 %19

20:                                               ; preds = %10, %41
  %21 = phi i64 [ 1, %10 ], [ %47, %41 ]
  %22 = phi i64 [ 0, %10 ], [ %46, %41 ]
  %23 = getelementptr inbounds nuw i64, ptr %12, i64 %21
  %24 = load i64, ptr %23, align 8, !tbaa !22
  %25 = getelementptr inbounds nuw i64, ptr %12, i64 %22
  %26 = load i64, ptr %25, align 8, !tbaa !22
  switch i64 %2, label %39 [
    i64 2, label %27
    i64 1, label %31
  ]

27:                                               ; preds = %20
  %28 = inttoptr i64 %24 to ptr
  %29 = inttoptr i64 %26 to ptr
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #41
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
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %2) #51
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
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
  %16 = load <2 x i64>, ptr %14, align 8, !tbaa !22
  %17 = load <2 x i64>, ptr %15, align 8, !tbaa !22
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
  %35 = load i64, ptr %34, align 8, !tbaa !22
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
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %4) #51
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
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %4) #51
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
  tail call fastcc void @out_of_memory() #51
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
  store i64 %30, ptr %39, align 8, !tbaa !22
  br label %47

40:                                               ; preds = %29
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 24
  store i64 0, ptr %41, align 8, !tbaa !71
  %42 = icmp eq i64 %30, 0
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 0, ptr %44, align 8, !tbaa !22
  br label %77

45:                                               ; preds = %40
  %46 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  br label %47

47:                                               ; preds = %45, %37
  %48 = phi ptr [ %46, %45 ], [ %38, %37 ]
  %49 = phi i64 [ 8, %45 ], [ 24, %37 ]
  %50 = phi i64 [ %30, %45 ], [ 0, %37 ]
  %51 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store ptr %48, ptr %51, align 8, !tbaa !74
  %52 = getelementptr inbounds nuw i8, ptr %36, i64 %49
  store i64 %50, ptr %52, align 8, !tbaa !22
  %53 = icmp samesign ult i64 %30, 4
  br i1 %53, label %75, label %54

54:                                               ; preds = %47
  %55 = and i64 %30, 576460752303423484
  %56 = insertelement <2 x i64> poison, i64 %2, i64 0
  %57 = shufflevector <2 x i64> %56, <2 x i64> poison, <2 x i32> zeroinitializer
  %58 = insertelement <2 x i64> poison, i64 %0, i64 0
  %59 = shufflevector <2 x i64> %58, <2 x i64> poison, <2 x i32> zeroinitializer
  br label %60

60:                                               ; preds = %60, %54
  %61 = phi i64 [ 0, %54 ], [ %70, %60 ]
  %62 = phi <2 x i64> [ <i64 0, i64 1>, %54 ], [ %71, %60 ]
  %63 = add <2 x i64> %62, splat (i64 2)
  %64 = mul nsw <2 x i64> %62, %57
  %65 = mul nsw <2 x i64> %63, %57
  %66 = add nsw <2 x i64> %64, %59
  %67 = add nsw <2 x i64> %65, %59
  %68 = getelementptr inbounds nuw i64, ptr %48, i64 %61
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 16
  store <2 x i64> %66, ptr %68, align 8, !tbaa !22
  store <2 x i64> %67, ptr %69, align 8, !tbaa !22
  %70 = add nuw i64 %61, 4
  %71 = add <2 x i64> %62, splat (i64 4)
  %72 = icmp eq i64 %70, %55
  br i1 %72, label %73, label %60, !llvm.loop !90

73:                                               ; preds = %60
  %74 = icmp eq i64 %30, %55
  br i1 %74, label %77, label %75

75:                                               ; preds = %47, %73
  %76 = phi i64 [ 0, %47 ], [ %55, %73 ]
  br label %78

77:                                               ; preds = %78, %73, %43
  store i64 %30, ptr %36, align 8, !tbaa !75
  ret ptr %36

78:                                               ; preds = %75, %78
  %79 = phi i64 [ %83, %78 ], [ %76, %75 ]
  %80 = mul nsw i64 %79, %2
  %81 = add nsw i64 %80, %0
  %82 = getelementptr inbounds nuw i64, ptr %48, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !22
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %30
  br i1 %84, label %77, label %78, !llvm.loop !91
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !22
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !22
  %26 = load i8, ptr %0, align 1, !tbaa !21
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
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = icmp slt i8 %37, -64
  br i1 %38, label %34, label %39, !llvm.loop !62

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
  store i8 %32, ptr %48, align 2, !tbaa !21
  %49 = load i8, ptr %33, align 1, !tbaa !21
  %50 = sext i8 %49 to i64
  %51 = getelementptr inbounds [2 x i8], ptr @rt_characters.single, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = load i64, ptr %8, align 8, !tbaa !75
  %54 = load i64, ptr %29, align 8, !tbaa !77
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 %42, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !21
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
  store i64 %69, ptr %72, align 8, !tbaa !22
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !21
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !92

76:                                               ; preds = %67, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %3 = add i64 %2, -1
  %4 = icmp ult i64 %3, 8
  %5 = shl i64 %2, 3
  %6 = add i64 %5, 32
  %7 = select i1 %4, i64 %6, i64 32
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  br i1 %4, label %9, label %12

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !22
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 0, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !22
  %26 = load i8, ptr %0, align 1, !tbaa !21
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
  store i64 %34, ptr %44, align 8, !tbaa !22
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !21
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !93

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %2) #51
  unreachable

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !71
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !22
  %11 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #41
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %33

15:                                               ; preds = %48, %7
  %16 = phi ptr [ %0, %7 ], [ %53, %48 ]
  %17 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %16) #41
  %18 = add i64 %17, 1
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %18, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %16, i64 %17, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 %17
  store i8 0, ptr %20, align 1, !tbaa !21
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
  store i64 %28, ptr %32, align 8, !tbaa !22
  ret ptr %8

33:                                               ; preds = %13, %48
  %34 = phi ptr [ %11, %13 ], [ %54, %48 ]
  %35 = phi ptr [ %0, %13 ], [ %53, %48 ]
  %36 = ptrtoint ptr %34 to i64
  %37 = ptrtoint ptr %35 to i64
  %38 = sub i64 %36, %37
  %39 = add i64 %38, 1
  %40 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr nonnull readonly align 1 %35, i64 %38, i1 false)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 %38
  store i8 0, ptr %41, align 1, !tbaa !21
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
  store i64 %42, ptr %52, align 8, !tbaa !22
  %53 = getelementptr inbounds nuw i8, ptr %34, i64 %4
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %53, ptr noundef nonnull dereferenceable(1) %1) #41
  %55 = icmp eq ptr %54, null
  br i1 %55, label %15, label %33, !llvm.loop !94
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !71
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !22
  %5 = load i8, ptr %0, align 1, !tbaa !21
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
  %14 = load i8, ptr %13, align 1, !tbaa !21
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
  %23 = load i8, ptr %22, align 1, !tbaa !21
  br label %18, !llvm.loop !96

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
  store i8 0, ptr %32, align 1, !tbaa !21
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
  store i64 %33, ptr %43, align 8, !tbaa !22
  %44 = load i8, ptr %20, align 1, !tbaa !21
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
  store i64 1, ptr %3, align 8, !tbaa !71
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !22
  %5 = load i8, ptr %0, align 1, !tbaa !21
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %43, label %7

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
  br label %9

9:                                                ; preds = %7, %31
  %10 = phi ptr [ %0, %7 ], [ %40, %31 ]
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.5)
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %20, label %13

13:                                               ; preds = %9
  %14 = getelementptr i8, ptr %10, i64 %11
  %15 = getelementptr i8, ptr %14, i64 -1
  %16 = load i8, ptr %15, align 1, !tbaa !21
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
  store i8 0, ptr %24, align 1, !tbaa !21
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
  store i64 %25, ptr %35, align 8, !tbaa !22
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !97

43:                                               ; preds = %31, %1
  ret ptr %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_wrap(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %1, 1
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #51
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !71
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !22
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
  %24 = load i64, ptr %23, align 8, !tbaa !22
  %25 = inttoptr i64 %24 to ptr
  %26 = load i8, ptr %25, align 1, !tbaa !21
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
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = icmp eq i8 %36, 0
  br i1 %37, label %38, label %28, !llvm.loop !60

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
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #41
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %19, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #41
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #41
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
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
  store i64 %57, ptr %67, align 8, !tbaa !22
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
  store i64 %75, ptr %86, align 8, !tbaa !22
  br label %87

87:                                               ; preds = %6, %81, %16
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_words(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !71
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %4, align 8, !tbaa !22
  %5 = load i8, ptr %0, align 1, !tbaa !21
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
  %24 = load i8, ptr %23, align 1, !tbaa !21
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
  %51 = load i8, ptr %50, align 1, !tbaa !21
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
  %64 = load i8, ptr %63, align 1, !tbaa !21
  br label %32, !llvm.loop !100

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
  store i8 0, ptr %72, align 1, !tbaa !21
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
  store i64 %73, ptr %83, align 8, !tbaa !22
  %84 = load i8, ptr %34, align 1, !tbaa !21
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
  %8 = load i8, ptr %7, align 1, !tbaa !21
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
  %18 = load i8, ptr %17, align 1, !tbaa !21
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
  %39 = load i32, ptr %38, align 4, !tbaa !10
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
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #41
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %68, label %62

62:                                               ; preds = %58, %57, %45
  %63 = add i64 %47, 1
  %64 = and i64 %63, %36
  %65 = getelementptr inbounds nuw i32, ptr %33, i64 %64
  %66 = load i32, ptr %65, align 4, !tbaa !10
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %72, label %45

68:                                               ; preds = %53, %58
  %69 = icmp sgt i32 %46, 0
  br i1 %69, label %70, label %72

70:                                               ; preds = %68
  %71 = getelementptr i8, ptr %49, i64 -16
  br label %217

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
  br label %188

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
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef zeroext %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !110
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef zeroext false)
  tail call void @llvm.memset.p0.i64(ptr align 4 %98, i8 0, i64 %97, i1 false)
  %99 = load i64, ptr %73, align 8, !tbaa !114
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %114, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !110
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !108
  store i64 %86, ptr %75, align 8, !tbaa !115
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !109
  store i64 0, ptr %73, align 8, !tbaa !114
  br label %188

104:                                              ; preds = %126
  store ptr %94, ptr %95, align 8, !tbaa !110
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !108
  store i64 %86, ptr %75, align 8, !tbaa !115
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !109
  store i64 %128, ptr %73, align 8, !tbaa !114
  %107 = icmp sgt i64 %128, 0
  br i1 %107, label %108, label %188

108:                                              ; preds = %104
  %109 = add nsw i64 %88, -1
  %110 = and i64 %128, 1
  %111 = icmp eq i64 %128, 1
  br i1 %111, label %170, label %112

112:                                              ; preds = %108
  %113 = and i64 %128, 9223372036854775806
  br label %131

114:                                              ; preds = %89, %126
  %115 = phi i64 [ %127, %126 ], [ %99, %89 ]
  %116 = phi i64 [ %129, %126 ], [ 0, %89 ]
  %117 = phi i64 [ %128, %126 ], [ 0, %89 ]
  %118 = getelementptr inbounds nuw %struct.Entry, ptr %96, i64 %116
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 16
  %120 = load i64, ptr %119, align 8, !tbaa !111
  %121 = icmp eq i64 %120, 0
  br i1 %121, label %126, label %122

122:                                              ; preds = %114
  %123 = add nsw i64 %117, 1
  %124 = getelementptr inbounds %struct.Entry, ptr %94, i64 %117
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %124, ptr noundef nonnull align 8 dereferenceable(24) %118, i64 24, i1 false), !tbaa.struct !117
  %125 = load i64, ptr %73, align 8, !tbaa !114
  br label %126

126:                                              ; preds = %122, %114
  %127 = phi i64 [ %125, %122 ], [ %115, %114 ]
  %128 = phi i64 [ %123, %122 ], [ %117, %114 ]
  %129 = add nuw nsw i64 %116, 1
  %130 = icmp slt i64 %129, %127
  br i1 %130, label %114, label %104, !llvm.loop !118

131:                                              ; preds = %161, %112
  %132 = phi i64 [ 0, %112 ], [ %165, %161 ]
  %133 = phi i64 [ 0, %112 ], [ %166, %161 ]
  %134 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %132
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 16
  %136 = load i64, ptr %135, align 8, !tbaa !111
  %137 = lshr i64 %136, 1
  br label %138

138:                                              ; preds = %138, %131
  %139 = phi i64 [ %137, %131 ], [ %144, %138 ]
  %140 = and i64 %139, %109
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %142 = load i32, ptr %141, align 4, !tbaa !10
  %143 = icmp eq i32 %142, 0
  %144 = add i64 %139, 1
  br i1 %143, label %145, label %138, !llvm.loop !119

145:                                              ; preds = %138
  %146 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %147 = trunc i64 %132 to i32
  %148 = or disjoint i32 %147, 1
  store i32 %148, ptr %146, align 4, !tbaa !10
  %149 = or disjoint i64 %132, 1
  %150 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %149
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load i64, ptr %151, align 8, !tbaa !111
  %153 = lshr i64 %152, 1
  br label %154

154:                                              ; preds = %154, %145
  %155 = phi i64 [ %153, %145 ], [ %160, %154 ]
  %156 = and i64 %155, %109
  %157 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %158 = load i32, ptr %157, align 4, !tbaa !10
  %159 = icmp eq i32 %158, 0
  %160 = add i64 %155, 1
  br i1 %159, label %161, label %154, !llvm.loop !119

161:                                              ; preds = %154
  %162 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %163 = trunc i64 %149 to i32
  %164 = add i32 %163, 1
  store i32 %164, ptr %162, align 4, !tbaa !10
  %165 = add nuw nsw i64 %132, 2
  %166 = add i64 %133, 2
  %167 = icmp eq i64 %166, %113
  br i1 %167, label %168, label %131, !llvm.loop !120

168:                                              ; preds = %161
  %169 = icmp eq i64 %110, 0
  br i1 %169, label %188, label %170

170:                                              ; preds = %168, %108
  %171 = phi i64 [ 0, %108 ], [ %165, %168 ]
  %172 = icmp ne i64 %110, 0
  tail call void @llvm.assume(i1 %172)
  %173 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %171
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  %175 = load i64, ptr %174, align 8, !tbaa !111
  %176 = lshr i64 %175, 1
  br label %177

177:                                              ; preds = %177, %170
  %178 = phi i64 [ %176, %170 ], [ %183, %177 ]
  %179 = and i64 %178, %109
  %180 = getelementptr inbounds nuw i32, ptr %98, i64 %179
  %181 = load i32, ptr %180, align 4, !tbaa !10
  %182 = icmp eq i32 %181, 0
  %183 = add i64 %178, 1
  br i1 %182, label %184, label %177, !llvm.loop !119

184:                                              ; preds = %177
  %185 = getelementptr inbounds nuw i32, ptr %98, i64 %179
  %186 = trunc i64 %171 to i32
  %187 = add i32 %186, 1
  store i32 %187, ptr %185, align 4, !tbaa !10
  br label %188

188:                                              ; preds = %184, %168, %78, %104, %101
  %189 = phi ptr [ %82, %78 ], [ %98, %101 ], [ %98, %104 ], [ %98, %168 ], [ %98, %184 ]
  %190 = phi i64 [ %74, %78 ], [ 0, %101 ], [ %128, %104 ], [ %128, %168 ], [ %128, %184 ]
  %191 = phi ptr [ %80, %78 ], [ %94, %101 ], [ %94, %104 ], [ %94, %168 ], [ %94, %184 ]
  %192 = getelementptr inbounds %struct.Entry, ptr %191, i64 %190
  store i64 %1, ptr %192, align 8, !tbaa !22
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 8
  store i64 0, ptr %193, align 8, !tbaa !22
  %194 = getelementptr inbounds nuw i8, ptr %192, i64 16
  store i64 %27, ptr %194, align 8, !tbaa !22
  %195 = load i64, ptr %73, align 8, !tbaa !114
  %196 = add nsw i64 %195, 1
  store i64 %196, ptr %73, align 8, !tbaa !114
  %197 = getelementptr inbounds %struct.Entry, ptr %191, i64 %195
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 16
  %199 = load i64, ptr %198, align 8, !tbaa !111
  %200 = lshr i64 %199, 1
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %202 = load i64, ptr %201, align 8, !tbaa !109
  %203 = add nsw i64 %202, -1
  br label %204

204:                                              ; preds = %204, %188
  %205 = phi i64 [ %200, %188 ], [ %210, %204 ]
  %206 = and i64 %205, %203
  %207 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %208 = load i32, ptr %207, align 4, !tbaa !10
  %209 = icmp eq i32 %208, 0
  %210 = add i64 %205, 1
  br i1 %209, label %211, label %204, !llvm.loop !119

211:                                              ; preds = %204
  %212 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %213 = trunc i64 %195 to i32
  %214 = add i32 %213, 1
  store i32 %214, ptr %212, align 4, !tbaa !10
  %215 = load i64, ptr %0, align 8, !tbaa !107
  %216 = add nsw i64 %215, 1
  store i64 %216, ptr %0, align 8, !tbaa !107
  br label %217

217:                                              ; preds = %211, %70
  %218 = phi ptr [ %71, %70 ], [ %193, %211 ]
  ret ptr %218
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_list(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %5 = load i64, ptr %4, align 8, !tbaa !22
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %13

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 %2, ptr %9, align 8, !tbaa !71
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !22
  %11 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %12 = ptrtoint ptr %8 to i64
  store i64 %12, ptr %11, align 8, !tbaa !22
  br label %13

13:                                               ; preds = %7, %3
  %14 = phi i64 [ %5, %3 ], [ %12, %7 ]
  %15 = inttoptr i64 %14 to ptr
  ret ptr %15
}

; Function Attrs: nounwind uwtable
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !22
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !101
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %20, label %6

6:                                                ; preds = %2
  %7 = inttoptr i64 %1 to ptr
  %8 = load i8, ptr %7, align 1, !tbaa !21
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
  %18 = load i8, ptr %17, align 1, !tbaa !21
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
  %39 = load i32, ptr %38, align 4, !tbaa !10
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
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #41
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %68, label %62

62:                                               ; preds = %58, %57, %45
  %63 = add i64 %47, 1
  %64 = and i64 %63, %36
  %65 = getelementptr inbounds nuw i32, ptr %33, i64 %64
  %66 = load i32, ptr %65, align 4, !tbaa !10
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
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #51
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
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #21 {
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
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #24

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load <2 x i64>, ptr %2, align 8, !tbaa !22
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store <2 x i64> %3, ptr %5, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !114
  %8 = icmp sgt i64 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %12

11:                                               ; preds = %26, %1
  ret ptr %4

12:                                               ; preds = %9, %26
  %13 = phi i64 [ %7, %9 ], [ %27, %26 ]
  %14 = phi i64 [ 0, %9 ], [ %28, %26 ]
  %15 = load ptr, ptr %10, align 8, !tbaa !110
  %16 = getelementptr inbounds nuw %struct.Entry, ptr %15, i64 %14
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load i64, ptr %17, align 8, !tbaa !111
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %26, label %20

20:                                               ; preds = %12
  %21 = load i64, ptr %16, align 8, !tbaa !113
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !121
  %24 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %21)
  store i64 %23, ptr %24, align 8, !tbaa !22
  %25 = load i64, ptr %6, align 8, !tbaa !114
  br label %26

26:                                               ; preds = %12, %20
  %27 = phi i64 [ %13, %12 ], [ %25, %20 ]
  %28 = add nuw nsw i64 %14, 1
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %12, label %11, !llvm.loop !122
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !107
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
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
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !110
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !113
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #20 {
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
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !22
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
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
  store i64 %53, ptr %63, align 8, !tbaa !22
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
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  br i1 %6, label %11, label %14

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 32
  store i64 0, ptr %10, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !22
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !71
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
  store ptr %21, ptr %24, align 8, !tbaa !74
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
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
  store i64 %54, ptr %64, align 8, !tbaa !22
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !114
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !125
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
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
  %15 = load i64, ptr %14, align 8, !tbaa !22
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !22
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !22
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !75
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !126
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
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
  %18 = load i64, ptr %17, align 8, !tbaa !22
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !22
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !71
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !71
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !22
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !22
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !76
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !22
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
  store i64 %33, ptr %45, align 8, !tbaa !22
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
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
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
  %44 = load i64, ptr %43, align 8, !tbaa !22
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !22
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
  %15 = load <2 x i64>, ptr %14, align 8, !tbaa !22
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 48
  store <2 x i64> %15, ptr %17, align 8, !tbaa !22
  %18 = load i64, ptr %13, align 8, !tbaa !75
  %19 = icmp sgt i64 %18, 0
  %20 = icmp sgt i64 %3, 0
  %21 = and i1 %20, %19
  br i1 %21, label %22, label %25

22:                                               ; preds = %9
  %23 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %26

25:                                               ; preds = %26, %9
  ret ptr %16

26:                                               ; preds = %22, %26
  %27 = phi i64 [ 0, %22 ], [ %37, %26 ]
  %28 = load ptr, ptr %23, align 8, !tbaa !76
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %27
  %30 = load i64, ptr %29, align 8, !tbaa !22
  %31 = load ptr, ptr %24, align 8, !tbaa !110
  %32 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %30)
  %33 = getelementptr inbounds %struct.Entry, ptr %31, i64 %32
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %35 = load i64, ptr %34, align 8, !tbaa !121
  %36 = tail call ptr @rt_map_place(ptr noundef nonnull %16, i64 noundef %30)
  store i64 %35, ptr %36, align 8, !tbaa !22
  %37 = add nuw nsw i64 %27, 1
  %38 = load i64, ptr %13, align 8, !tbaa !75
  %39 = icmp slt i64 %37, %38
  %40 = icmp slt i64 %37, %3
  %41 = and i1 %40, %39
  br i1 %41, label %26, label %25, !llvm.loop !129
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #41
  store ptr %3, ptr @model_shapes, align 8, !tbaa !19
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !71
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %6, align 8, !tbaa !22
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.8)
  ret ptr %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [32 x i8], align 16
  %6 = alloca [40 x i8], align 16
  %7 = load i8, ptr %2, align 1, !tbaa !21
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 1
  switch i8 %7, label %510 [
    i8 64, label %9
    i8 91, label %247
    i8 123, label %299
    i8 116, label %441
    i8 102, label %476
    i8 98, label %495
  ]

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %25, %11 ]
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !21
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
  store i64 ptrtoint (ptr @.str.139 to i64), ptr %40, align 8, !tbaa !22
  br label %581

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.140) #41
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
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.140) #41
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %47

60:                                               ; preds = %52, %57, %44, %41
  %61 = phi ptr [ null, %41 ], [ null, %44 ], [ null, %57 ], [ %48, %52 ]
  %62 = icmp ugt i64 %12, 2
  br i1 %62, label %63, label %70

63:                                               ; preds = %60
  %64 = load i8, ptr %10, align 1, !tbaa !21
  %65 = icmp eq i8 %64, 95
  br i1 %65, label %66, label %70

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 2
  %68 = load i8, ptr %67, align 1, !tbaa !21
  %69 = icmp eq i8 %68, 95
  br i1 %69, label %86, label %70

70:                                               ; preds = %66, %63, %60
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %25, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %71, ptr nonnull readonly align 1 %10, i64 %12, i1 false)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %12
  store i8 0, ptr %72, align 1, !tbaa !21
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
  store i64 %73, ptr %85, align 8, !tbaa !22
  br label %86

86:                                               ; preds = %80, %66
  %87 = load i32, ptr @model_depth, align 4, !tbaa !10
  %88 = icmp sgt i32 %87, 0
  br i1 %88, label %89, label %118

89:                                               ; preds = %86
  %90 = zext nneg i32 %87 to i64
  %91 = icmp ult i32 %87, 4
  br i1 %91, label %115, label %92

92:                                               ; preds = %89
  %93 = and i64 %90, 2147483644
  %94 = insertelement <2 x i64> poison, i64 %1, i64 0
  %95 = shufflevector <2 x i64> %94, <2 x i64> poison, <2 x i32> zeroinitializer
  br label %96

96:                                               ; preds = %96, %92
  %97 = phi i64 [ 0, %92 ], [ %108, %96 ]
  %98 = phi <2 x i1> [ zeroinitializer, %92 ], [ %106, %96 ]
  %99 = phi <2 x i1> [ zeroinitializer, %92 ], [ %107, %96 ]
  %100 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %97
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load <2 x i64>, ptr %100, align 16, !tbaa !22
  %103 = load <2 x i64>, ptr %101, align 16, !tbaa !22
  %104 = icmp eq <2 x i64> %102, %95
  %105 = icmp eq <2 x i64> %103, %95
  %106 = or <2 x i1> %98, %104
  %107 = or <2 x i1> %99, %105
  %108 = add nuw i64 %97, 4
  %109 = icmp eq i64 %108, %93
  br i1 %109, label %110, label %96, !llvm.loop !131

110:                                              ; preds = %96
  %111 = or <2 x i1> %107, %106
  %112 = bitcast <2 x i1> %111 to i2
  %113 = icmp ne i2 %112, 0
  %114 = icmp eq i64 %93, %90
  br i1 %114, label %118, label %115

115:                                              ; preds = %89, %110
  %116 = phi i64 [ 0, %89 ], [ %93, %110 ]
  %117 = phi i1 [ false, %89 ], [ %113, %110 ]
  br label %124

118:                                              ; preds = %124, %110, %86
  %119 = phi i1 [ false, %86 ], [ %113, %110 ], [ %130, %124 ]
  %120 = icmp eq ptr %61, null
  %121 = select i1 %120, i1 true, i1 %119
  %122 = icmp sgt i32 %87, 8
  %123 = or i1 %121, %122
  br i1 %123, label %133, label %146

124:                                              ; preds = %115, %124
  %125 = phi i64 [ %131, %124 ], [ %116, %115 ]
  %126 = phi i1 [ %130, %124 ], [ %117, %115 ]
  %127 = getelementptr inbounds nuw i64, ptr @model_stack, i64 %125
  %128 = load i64, ptr %127, align 8, !tbaa !22
  %129 = icmp eq i64 %128, %1
  %130 = or i1 %126, %129
  %131 = add nuw nsw i64 %125, 1
  %132 = icmp eq i64 %131, %90
  br i1 %132, label %118, label %124, !llvm.loop !132

133:                                              ; preds = %118
  %134 = load i64, ptr %0, align 8, !tbaa !75
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %136 = load i64, ptr %135, align 8, !tbaa !77
  %137 = icmp eq i64 %134, %136
  br i1 %137, label %138, label %140

138:                                              ; preds = %133
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %139 = load i64, ptr %0, align 8, !tbaa !75
  br label %140

140:                                              ; preds = %133, %138
  %141 = phi i64 [ %139, %138 ], [ %134, %133 ]
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !76
  %144 = add nsw i64 %141, 1
  store i64 %144, ptr %0, align 8, !tbaa !75
  %145 = getelementptr inbounds i64, ptr %143, i64 %141
  store i64 ptrtoint (ptr @.str.141 to i64), ptr %145, align 8, !tbaa !22
  br label %581

146:                                              ; preds = %118
  %147 = add nsw i32 %87, 1
  store i32 %147, ptr @model_depth, align 4, !tbaa !10
  %148 = sext i32 %87 to i64
  %149 = getelementptr inbounds i64, ptr @model_stack, i64 %148
  store i64 %1, ptr %149, align 8, !tbaa !22
  %150 = load i64, ptr %0, align 8, !tbaa !75
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %152 = load i64, ptr %151, align 8, !tbaa !77
  %153 = icmp eq i64 %150, %152
  br i1 %153, label %154, label %156

154:                                              ; preds = %146
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %155 = load i64, ptr %0, align 8, !tbaa !75
  br label %156

156:                                              ; preds = %146, %154
  %157 = phi i64 [ %155, %154 ], [ %150, %146 ]
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %159 = load ptr, ptr %158, align 8, !tbaa !76
  %160 = add nsw i64 %157, 1
  store i64 %160, ptr %0, align 8, !tbaa !75
  %161 = getelementptr inbounds i64, ptr %159, i64 %157
  store i64 ptrtoint (ptr @.str.142 to i64), ptr %161, align 8, !tbaa !22
  %162 = getelementptr inbounds nuw i8, ptr %61, i64 3
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 %12
  %164 = inttoptr i64 %1 to ptr
  br label %165

165:                                              ; preds = %240, %156
  %166 = phi ptr [ %163, %156 ], [ %245, %240 ]
  %167 = phi i64 [ 0, %156 ], [ %246, %240 ]
  %168 = load i8, ptr %166, align 1, !tbaa !21
  switch i8 %168, label %182 [
    i8 0, label %169
    i8 10, label %169
  ]

169:                                              ; preds = %165, %165
  %170 = load i64, ptr %0, align 8, !tbaa !75
  %171 = load i64, ptr %151, align 8, !tbaa !77
  %172 = icmp eq i64 %170, %171
  br i1 %172, label %173, label %175

173:                                              ; preds = %169
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %174 = load i64, ptr %0, align 8, !tbaa !75
  br label %175

175:                                              ; preds = %169, %173
  %176 = phi i64 [ %174, %173 ], [ %170, %169 ]
  %177 = load ptr, ptr %158, align 8, !tbaa !76
  %178 = add nsw i64 %176, 1
  store i64 %178, ptr %0, align 8, !tbaa !75
  %179 = getelementptr inbounds i64, ptr %177, i64 %176
  store i64 ptrtoint (ptr @.str.43 to i64), ptr %179, align 8, !tbaa !22
  %180 = load i32, ptr @model_depth, align 4, !tbaa !10
  %181 = add nsw i32 %180, -1
  store i32 %181, ptr @model_depth, align 4, !tbaa !10
  br label %581

182:                                              ; preds = %165
  %183 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %166, i32 noundef 9) #41
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 1
  br label %185

185:                                              ; preds = %188, %182
  %186 = phi ptr [ %184, %182 ], [ %189, %188 ]
  %187 = load i8, ptr %186, align 1, !tbaa !21
  switch i8 %187, label %188 [
    i8 0, label %190
    i8 9, label %190
    i8 10, label %190
  ]

188:                                              ; preds = %185
  %189 = getelementptr inbounds nuw i8, ptr %186, i64 1
  br label %185, !llvm.loop !133

190:                                              ; preds = %185, %185, %185
  %191 = icmp eq i64 %167, 0
  br i1 %191, label %203, label %192

192:                                              ; preds = %190
  %193 = load i64, ptr %0, align 8, !tbaa !75
  %194 = load i64, ptr %151, align 8, !tbaa !77
  %195 = icmp eq i64 %193, %194
  br i1 %195, label %196, label %198

196:                                              ; preds = %192
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %197 = load i64, ptr %0, align 8, !tbaa !75
  br label %198

198:                                              ; preds = %192, %196
  %199 = phi i64 [ %197, %196 ], [ %193, %192 ]
  %200 = load ptr, ptr %158, align 8, !tbaa !76
  %201 = add nsw i64 %199, 1
  store i64 %201, ptr %0, align 8, !tbaa !75
  %202 = getelementptr inbounds i64, ptr %200, i64 %199
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %202, align 8, !tbaa !22
  br label %203

203:                                              ; preds = %198, %190
  %204 = ptrtoint ptr %183 to i64
  %205 = ptrtoint ptr %166 to i64
  %206 = sub i64 %204, %205
  %207 = add i64 %206, 1
  %208 = tail call fastcc ptr @rt_alloc(i64 noundef %207, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %208, ptr nonnull readonly align 1 %166, i64 %206, i1 false)
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 %206
  store i8 0, ptr %209, align 1, !tbaa !21
  %210 = ptrtoint ptr %208 to i64
  %211 = load i64, ptr %0, align 8, !tbaa !75
  %212 = load i64, ptr %151, align 8, !tbaa !77
  %213 = icmp eq i64 %211, %212
  br i1 %213, label %214, label %216

214:                                              ; preds = %203
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %215 = load i64, ptr %0, align 8, !tbaa !75
  br label %216

216:                                              ; preds = %203, %214
  %217 = phi i64 [ %215, %214 ], [ %211, %203 ]
  %218 = load ptr, ptr %158, align 8, !tbaa !76
  %219 = add nsw i64 %217, 1
  store i64 %219, ptr %0, align 8, !tbaa !75
  %220 = getelementptr inbounds i64, ptr %218, i64 %217
  store i64 %210, ptr %220, align 8, !tbaa !22
  %221 = load i64, ptr %0, align 8, !tbaa !75
  %222 = load i64, ptr %151, align 8, !tbaa !77
  %223 = icmp eq i64 %221, %222
  br i1 %223, label %224, label %227

224:                                              ; preds = %216
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %225 = load i64, ptr %0, align 8, !tbaa !75
  %226 = load ptr, ptr %158, align 8, !tbaa !76
  br label %227

227:                                              ; preds = %216, %224
  %228 = phi ptr [ %226, %224 ], [ %218, %216 ]
  %229 = phi i64 [ %225, %224 ], [ %221, %216 ]
  %230 = add nsw i64 %229, 1
  store i64 %230, ptr %0, align 8, !tbaa !75
  %231 = getelementptr inbounds i64, ptr %228, i64 %229
  store i64 ptrtoint (ptr @.str.135 to i64), ptr %231, align 8, !tbaa !22
  %232 = load i8, ptr %184, align 1, !tbaa !21
  %233 = icmp eq i8 %232, 98
  %234 = getelementptr inbounds nuw i64, ptr %164, i64 %167
  br i1 %233, label %235, label %238

235:                                              ; preds = %227
  %236 = load i8, ptr %234, align 1, !tbaa !21
  %237 = zext i8 %236 to i64
  br label %240

238:                                              ; preds = %227
  %239 = load i64, ptr %234, align 8, !tbaa !22
  br label %240

240:                                              ; preds = %238, %235
  %241 = phi i64 [ %237, %235 ], [ %239, %238 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %241, ptr noundef nonnull %184)
  %242 = load i8, ptr %186, align 1, !tbaa !21
  %243 = icmp eq i8 %242, 9
  %244 = zext i1 %243 to i64
  %245 = getelementptr inbounds nuw i8, ptr %186, i64 %244
  %246 = add nuw nsw i64 %167, 1
  br label %165, !llvm.loop !134

247:                                              ; preds = %3
  %248 = inttoptr i64 %1 to ptr
  %249 = load i64, ptr %0, align 8, !tbaa !75
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !77
  %252 = icmp eq i64 %249, %251
  br i1 %252, label %253, label %255

253:                                              ; preds = %247
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %254 = load i64, ptr %0, align 8, !tbaa !75
  br label %255

255:                                              ; preds = %247, %253
  %256 = phi i64 [ %254, %253 ], [ %249, %247 ]
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %258 = load ptr, ptr %257, align 8, !tbaa !76
  %259 = add nsw i64 %256, 1
  store i64 %259, ptr %0, align 8, !tbaa !75
  %260 = getelementptr inbounds i64, ptr %258, i64 %256
  store i64 ptrtoint (ptr @.str.132 to i64), ptr %260, align 8, !tbaa !22
  %261 = load i64, ptr %248, align 8, !tbaa !75
  %262 = icmp sgt i64 %261, 0
  br i1 %262, label %263, label %270

263:                                              ; preds = %255
  %264 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %265 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %266 = load ptr, ptr %264, align 8, !tbaa !76
  %267 = load i64, ptr %266, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %267, ptr noundef nonnull %265)
  %268 = load i64, ptr %248, align 8, !tbaa !75
  %269 = icmp sgt i64 %268, 1
  br i1 %269, label %281, label %270

270:                                              ; preds = %288, %263, %255
  %271 = load i64, ptr %0, align 8, !tbaa !75
  %272 = load i64, ptr %250, align 8, !tbaa !77
  %273 = icmp eq i64 %271, %272
  br i1 %273, label %274, label %276

274:                                              ; preds = %270
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %275 = load i64, ptr %0, align 8, !tbaa !75
  br label %276

276:                                              ; preds = %270, %274
  %277 = phi i64 [ %275, %274 ], [ %271, %270 ]
  %278 = load ptr, ptr %257, align 8, !tbaa !76
  %279 = add nsw i64 %277, 1
  store i64 %279, ptr %0, align 8, !tbaa !75
  %280 = getelementptr inbounds i64, ptr %278, i64 %277
  store i64 ptrtoint (ptr @.str.133 to i64), ptr %280, align 8, !tbaa !22
  br label %581

281:                                              ; preds = %263, %288
  %282 = phi i64 [ %296, %288 ], [ 1, %263 ]
  %283 = load i64, ptr %0, align 8, !tbaa !75
  %284 = load i64, ptr %250, align 8, !tbaa !77
  %285 = icmp eq i64 %283, %284
  br i1 %285, label %286, label %288

286:                                              ; preds = %281
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %287 = load i64, ptr %0, align 8, !tbaa !75
  br label %288

288:                                              ; preds = %286, %281
  %289 = phi i64 [ %287, %286 ], [ %283, %281 ]
  %290 = load ptr, ptr %257, align 8, !tbaa !76
  %291 = add nsw i64 %289, 1
  store i64 %291, ptr %0, align 8, !tbaa !75
  %292 = getelementptr inbounds i64, ptr %290, i64 %289
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %292, align 8, !tbaa !22
  %293 = load ptr, ptr %264, align 8, !tbaa !76
  %294 = getelementptr inbounds nuw i64, ptr %293, i64 %282
  %295 = load i64, ptr %294, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %295, ptr noundef nonnull %265)
  %296 = add nuw nsw i64 %282, 1
  %297 = load i64, ptr %248, align 8, !tbaa !75
  %298 = icmp slt i64 %296, %297
  br i1 %298, label %281, label %270, !llvm.loop !135

299:                                              ; preds = %3
  %300 = inttoptr i64 %1 to ptr
  %301 = load i64, ptr %0, align 8, !tbaa !75
  %302 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %303 = load i64, ptr %302, align 8, !tbaa !77
  %304 = icmp eq i64 %301, %303
  br i1 %304, label %305, label %307

305:                                              ; preds = %299
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %306 = load i64, ptr %0, align 8, !tbaa !75
  br label %307

307:                                              ; preds = %299, %305
  %308 = phi i64 [ %306, %305 ], [ %301, %299 ]
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %310 = load ptr, ptr %309, align 8, !tbaa !76
  %311 = add nsw i64 %308, 1
  store i64 %311, ptr %0, align 8, !tbaa !75
  %312 = getelementptr inbounds i64, ptr %310, i64 %308
  store i64 ptrtoint (ptr @.str.134 to i64), ptr %312, align 8, !tbaa !22
  %313 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %314 = load i64, ptr %313, align 8, !tbaa !114
  %315 = icmp sgt i64 %314, 0
  br i1 %315, label %316, label %335

316:                                              ; preds = %307
  %317 = getelementptr inbounds nuw i8, ptr %300, i64 24
  %318 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %319

319:                                              ; preds = %316, %436
  %320 = phi i64 [ %314, %316 ], [ %439, %436 ]
  %321 = phi i64 [ 0, %316 ], [ %438, %436 ]
  %322 = phi i1 [ true, %316 ], [ false, %436 ]
  %323 = load ptr, ptr %317, align 8, !tbaa !110
  br label %324

324:                                              ; preds = %330, %319
  %325 = phi i64 [ %321, %319 ], [ %331, %330 ]
  %326 = getelementptr inbounds %struct.Entry, ptr %323, i64 %325
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load i64, ptr %327, align 8, !tbaa !111
  %329 = icmp eq i64 %328, 0
  br i1 %329, label %330, label %333

330:                                              ; preds = %324
  %331 = add i64 %325, 1
  %332 = icmp eq i64 %331, %320
  br i1 %332, label %335, label %324, !llvm.loop !123

333:                                              ; preds = %324
  %334 = icmp sgt i64 %325, -1
  br i1 %334, label %346, label %335

335:                                              ; preds = %333, %436, %330, %307
  %336 = load i64, ptr %0, align 8, !tbaa !75
  %337 = load i64, ptr %302, align 8, !tbaa !77
  %338 = icmp eq i64 %336, %337
  br i1 %338, label %339, label %341

339:                                              ; preds = %335
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %340 = load i64, ptr %0, align 8, !tbaa !75
  br label %341

341:                                              ; preds = %335, %339
  %342 = phi i64 [ %340, %339 ], [ %336, %335 ]
  %343 = load ptr, ptr %309, align 8, !tbaa !76
  %344 = add nsw i64 %342, 1
  store i64 %344, ptr %0, align 8, !tbaa !75
  %345 = getelementptr inbounds i64, ptr %343, i64 %342
  store i64 ptrtoint (ptr @.str.136 to i64), ptr %345, align 8, !tbaa !22
  br label %581

346:                                              ; preds = %333
  br i1 %322, label %360, label %347

347:                                              ; preds = %346
  %348 = load i64, ptr %0, align 8, !tbaa !75
  %349 = load i64, ptr %302, align 8, !tbaa !77
  %350 = icmp eq i64 %348, %349
  br i1 %350, label %351, label %354

351:                                              ; preds = %347
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %352 = load i64, ptr %0, align 8, !tbaa !75
  %353 = load ptr, ptr %317, align 8, !tbaa !110
  br label %354

354:                                              ; preds = %347, %351
  %355 = phi ptr [ %353, %351 ], [ %323, %347 ]
  %356 = phi i64 [ %352, %351 ], [ %348, %347 ]
  %357 = load ptr, ptr %309, align 8, !tbaa !76
  %358 = add nsw i64 %356, 1
  store i64 %358, ptr %0, align 8, !tbaa !75
  %359 = getelementptr inbounds i64, ptr %357, i64 %356
  store i64 ptrtoint (ptr @.str.40 to i64), ptr %359, align 8, !tbaa !22
  br label %360

360:                                              ; preds = %354, %346
  %361 = phi ptr [ %355, %354 ], [ %323, %346 ]
  %362 = getelementptr inbounds nuw %struct.Entry, ptr %361, i64 %325
  %363 = load i64, ptr %362, align 8, !tbaa !113
  %364 = load i8, ptr %318, align 1, !tbaa !21
  %365 = icmp eq i8 %364, 116
  br i1 %365, label %366, label %400

366:                                              ; preds = %360
  %367 = inttoptr i64 %363 to ptr
  %368 = load i8, ptr %367, align 1, !tbaa !21
  %369 = icmp ne i8 %368, 0
  %370 = add i8 %368, -58
  %371 = icmp ult i8 %370, -10
  %372 = and i1 %369, %371
  br i1 %372, label %373, label %400

373:                                              ; preds = %366, %377
  %374 = phi ptr [ %388, %377 ], [ %367, %366 ]
  %375 = load i8, ptr %374, align 1, !tbaa !21
  %376 = icmp eq i8 %375, 0
  br i1 %376, label %389, label %377

377:                                              ; preds = %373
  %378 = icmp eq i8 %375, 95
  %379 = and i8 %375, -33
  %380 = add i8 %379, -65
  %381 = icmp ult i8 %380, 26
  %382 = or i1 %378, %381
  %383 = add i8 %375, -48
  %384 = icmp ult i8 %383, 10
  %385 = or i1 %384, %382
  %386 = icmp slt i8 %375, 0
  %387 = or i1 %386, %385
  %388 = getelementptr inbounds nuw i8, ptr %374, i64 1
  br i1 %387, label %373, label %400, !llvm.loop !136

389:                                              ; preds = %373
  %390 = load i64, ptr %0, align 8, !tbaa !75
  %391 = load i64, ptr %302, align 8, !tbaa !77
  %392 = icmp eq i64 %390, %391
  br i1 %392, label %393, label %395

393:                                              ; preds = %389
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %394 = load i64, ptr %0, align 8, !tbaa !75
  br label %395

395:                                              ; preds = %389, %393
  %396 = phi i64 [ %394, %393 ], [ %390, %389 ]
  %397 = load ptr, ptr %309, align 8, !tbaa !76
  %398 = add nsw i64 %396, 1
  store i64 %398, ptr %0, align 8, !tbaa !75
  %399 = getelementptr inbounds i64, ptr %397, i64 %396
  store i64 %363, ptr %399, align 8, !tbaa !22
  br label %401

400:                                              ; preds = %377, %366, %360
  tail call fastcc void @show(ptr noundef %0, i64 noundef %363, ptr noundef nonnull %318)
  br label %401

401:                                              ; preds = %400, %395
  %402 = load i64, ptr %0, align 8, !tbaa !75
  %403 = load i64, ptr %302, align 8, !tbaa !77
  %404 = icmp eq i64 %402, %403
  br i1 %404, label %405, label %407

405:                                              ; preds = %401
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %406 = load i64, ptr %0, align 8, !tbaa !75
  br label %407

407:                                              ; preds = %401, %405
  %408 = phi i64 [ %406, %405 ], [ %402, %401 ]
  %409 = load ptr, ptr %309, align 8, !tbaa !76
  %410 = add nsw i64 %408, 1
  store i64 %410, ptr %0, align 8, !tbaa !75
  %411 = getelementptr inbounds i64, ptr %409, i64 %408
  store i64 ptrtoint (ptr @.str.135 to i64), ptr %411, align 8, !tbaa !22
  %412 = load ptr, ptr %317, align 8, !tbaa !110
  %413 = getelementptr inbounds nuw %struct.Entry, ptr %412, i64 %325
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 8
  %415 = load i64, ptr %414, align 8, !tbaa !121
  %416 = load i8, ptr %318, align 1, !tbaa !21
  br label %417

417:                                              ; preds = %435, %407
  %418 = phi i8 [ %416, %407 ], [ %430, %435 ]
  %419 = phi ptr [ %318, %407 ], [ %429, %435 ]
  %420 = phi i32 [ 0, %407 ], [ %428, %435 ]
  switch i8 %418, label %423 [
    i8 91, label %421
    i8 123, label %421
  ]

421:                                              ; preds = %417, %417
  %422 = add nsw i32 %420, 1
  br label %423

423:                                              ; preds = %421, %417
  %424 = phi i32 [ %422, %421 ], [ %420, %417 ]
  switch i8 %418, label %427 [
    i8 93, label %425
    i8 125, label %425
  ]

425:                                              ; preds = %423, %423
  %426 = add nsw i32 %424, -1
  br label %427

427:                                              ; preds = %425, %423
  %428 = phi i32 [ %426, %425 ], [ %424, %423 ]
  %429 = getelementptr inbounds nuw i8, ptr %419, i64 1
  %430 = load i8, ptr %429, align 1, !tbaa !21
  %431 = icmp eq i8 %430, 0
  br i1 %431, label %436, label %432

432:                                              ; preds = %427
  %433 = icmp eq i32 %428, 0
  br i1 %433, label %434, label %435

434:                                              ; preds = %432
  switch i8 %430, label %435 [
    i8 58, label %436
    i8 93, label %436
    i8 125, label %436
  ]

435:                                              ; preds = %434, %432
  br label %417

436:                                              ; preds = %427, %434, %434, %434
  %437 = getelementptr inbounds nuw i8, ptr %419, i64 3
  tail call fastcc void @show(ptr noundef %0, i64 noundef %415, ptr noundef nonnull %437)
  %438 = add nuw nsw i64 %325, 1
  %439 = load i64, ptr %313, align 8, !tbaa !114
  %440 = icmp slt i64 %438, %439
  br i1 %440, label %319, label %335, !llvm.loop !137

441:                                              ; preds = %3
  %442 = load i64, ptr %0, align 8, !tbaa !75
  %443 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %444 = load i64, ptr %443, align 8, !tbaa !77
  %445 = icmp eq i64 %442, %444
  br i1 %445, label %446, label %448

446:                                              ; preds = %441
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %447 = load i64, ptr %0, align 8, !tbaa !75
  br label %448

448:                                              ; preds = %441, %446
  %449 = phi i64 [ %447, %446 ], [ %442, %441 ]
  %450 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %451 = load ptr, ptr %450, align 8, !tbaa !76
  %452 = add nsw i64 %449, 1
  store i64 %452, ptr %0, align 8, !tbaa !75
  %453 = getelementptr inbounds i64, ptr %451, i64 %449
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %453, align 8, !tbaa !22
  %454 = load i64, ptr %0, align 8, !tbaa !75
  %455 = load i64, ptr %443, align 8, !tbaa !77
  %456 = icmp eq i64 %454, %455
  br i1 %456, label %457, label %460

457:                                              ; preds = %448
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %458 = load i64, ptr %0, align 8, !tbaa !75
  %459 = load ptr, ptr %450, align 8, !tbaa !76
  br label %460

460:                                              ; preds = %448, %457
  %461 = phi ptr [ %459, %457 ], [ %451, %448 ]
  %462 = phi i64 [ %458, %457 ], [ %454, %448 ]
  %463 = add nsw i64 %462, 1
  store i64 %463, ptr %0, align 8, !tbaa !75
  %464 = getelementptr inbounds i64, ptr %461, i64 %462
  store i64 %1, ptr %464, align 8, !tbaa !22
  %465 = load i64, ptr %0, align 8, !tbaa !75
  %466 = load i64, ptr %443, align 8, !tbaa !77
  %467 = icmp eq i64 %465, %466
  br i1 %467, label %468, label %471

468:                                              ; preds = %460
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %469 = load i64, ptr %0, align 8, !tbaa !75
  %470 = load ptr, ptr %450, align 8, !tbaa !76
  br label %471

471:                                              ; preds = %460, %468
  %472 = phi ptr [ %470, %468 ], [ %461, %460 ]
  %473 = phi i64 [ %469, %468 ], [ %465, %460 ]
  %474 = add nsw i64 %473, 1
  store i64 %474, ptr %0, align 8, !tbaa !75
  %475 = getelementptr inbounds i64, ptr %472, i64 %473
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %475, align 8, !tbaa !22
  br label %581

476:                                              ; preds = %3
  %477 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %477)
  %478 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #41
  %479 = add i64 %478, 1
  %480 = call fastcc ptr @rt_alloc(i64 noundef %479, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %480, ptr nonnull readonly align 16 %6, i64 %478, i1 false)
  %481 = getelementptr inbounds nuw i8, ptr %480, i64 %478
  store i8 0, ptr %481, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  %482 = ptrtoint ptr %480 to i64
  %483 = load i64, ptr %0, align 8, !tbaa !75
  %484 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %485 = load i64, ptr %484, align 8, !tbaa !77
  %486 = icmp eq i64 %483, %485
  br i1 %486, label %487, label %489

487:                                              ; preds = %476
  call fastcc void @grow(ptr noundef nonnull %0)
  %488 = load i64, ptr %0, align 8, !tbaa !75
  br label %489

489:                                              ; preds = %476, %487
  %490 = phi i64 [ %488, %487 ], [ %483, %476 ]
  %491 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %492 = load ptr, ptr %491, align 8, !tbaa !76
  %493 = add nsw i64 %490, 1
  store i64 %493, ptr %0, align 8, !tbaa !75
  %494 = getelementptr inbounds i64, ptr %492, i64 %490
  store i64 %482, ptr %494, align 8, !tbaa !22
  br label %581

495:                                              ; preds = %3
  %496 = icmp eq i64 %1, 0
  %497 = select i1 %496, i64 ptrtoint (ptr @.str.138 to i64), i64 ptrtoint (ptr @.str.137 to i64)
  %498 = load i64, ptr %0, align 8, !tbaa !75
  %499 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %500 = load i64, ptr %499, align 8, !tbaa !77
  %501 = icmp eq i64 %498, %500
  br i1 %501, label %502, label %504

502:                                              ; preds = %495
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %503 = load i64, ptr %0, align 8, !tbaa !75
  br label %504

504:                                              ; preds = %495, %502
  %505 = phi i64 [ %503, %502 ], [ %498, %495 ]
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %507 = load ptr, ptr %506, align 8, !tbaa !76
  %508 = add nsw i64 %505, 1
  store i64 %508, ptr %0, align 8, !tbaa !75
  %509 = getelementptr inbounds i64, ptr %507, i64 %505
  store i64 %497, ptr %509, align 8, !tbaa !22
  br label %581

510:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %511 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %512

512:                                              ; preds = %512, %510
  %513 = phi i64 [ 0, %510 ], [ %518, %512 ]
  %514 = phi i64 [ %511, %510 ], [ %520, %512 ]
  %515 = urem i64 %514, 10
  %516 = trunc nuw nsw i64 %515 to i8
  %517 = or disjoint i8 %516, 48
  %518 = add i64 %513, 1
  %519 = getelementptr inbounds nuw i8, ptr %4, i64 %513
  store i8 %517, ptr %519, align 1, !tbaa !21
  %520 = udiv i64 %514, 10
  %521 = icmp ult i64 %514, 10
  br i1 %521, label %522, label %512, !llvm.loop !49

522:                                              ; preds = %512
  %523 = icmp slt i64 %1, 0
  br i1 %523, label %524, label %525

524:                                              ; preds = %522
  store i8 45, ptr %5, align 16, !tbaa !21
  br label %525

525:                                              ; preds = %524, %522
  %526 = phi ptr [ %8, %524 ], [ %5, %522 ]
  %527 = phi i64 [ 1, %524 ], [ 0, %522 ]
  %528 = icmp eq i64 %518, 0
  br i1 %528, label %563, label %529

529:                                              ; preds = %525
  %530 = icmp ult i64 %518, 32
  br i1 %530, label %551, label %531

531:                                              ; preds = %529
  %532 = and i64 %518, -32
  %533 = or disjoint i64 %527, %532
  %534 = and i64 %518, 31
  br label %535

535:                                              ; preds = %535, %531
  %536 = phi i64 [ 0, %531 ], [ %547, %535 ]
  %537 = sub i64 %513, %536
  %538 = getelementptr inbounds nuw i8, ptr %4, i64 %537
  %539 = getelementptr inbounds i8, ptr %538, i64 -15
  %540 = getelementptr inbounds i8, ptr %538, i64 -31
  %541 = load <16 x i8>, ptr %539, align 1, !tbaa !21
  %542 = load <16 x i8>, ptr %540, align 1, !tbaa !21
  %543 = shufflevector <16 x i8> %541, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %544 = shufflevector <16 x i8> %542, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %545 = getelementptr inbounds nuw i8, ptr %526, i64 %536
  %546 = getelementptr inbounds nuw i8, ptr %545, i64 16
  store <16 x i8> %543, ptr %545, align 1, !tbaa !21
  store <16 x i8> %544, ptr %546, align 1, !tbaa !21
  %547 = add nuw i64 %536, 32
  %548 = icmp eq i64 %547, %532
  br i1 %548, label %549, label %535, !llvm.loop !138

549:                                              ; preds = %535
  %550 = icmp eq i64 %518, %532
  br i1 %550, label %563, label %551

551:                                              ; preds = %529, %549
  %552 = phi i64 [ %527, %529 ], [ %533, %549 ]
  %553 = phi i64 [ %518, %529 ], [ %534, %549 ]
  br label %554

554:                                              ; preds = %551, %554
  %555 = phi i64 [ %560, %554 ], [ %552, %551 ]
  %556 = phi i64 [ %557, %554 ], [ %553, %551 ]
  %557 = add i64 %556, -1
  %558 = getelementptr inbounds nuw i8, ptr %4, i64 %557
  %559 = load i8, ptr %558, align 1, !tbaa !21
  %560 = add i64 %555, 1
  %561 = getelementptr inbounds nuw i8, ptr %5, i64 %555
  store i8 %559, ptr %561, align 1, !tbaa !21
  %562 = icmp eq i64 %557, 0
  br i1 %562, label %563, label %554, !llvm.loop !139

563:                                              ; preds = %554, %549, %525
  %564 = phi i64 [ %527, %525 ], [ %533, %549 ], [ %560, %554 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  %565 = add i64 %564, 1
  %566 = tail call fastcc ptr @rt_alloc(i64 noundef %565, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %566, ptr nonnull readonly align 16 %5, i64 %564, i1 false)
  %567 = getelementptr inbounds nuw i8, ptr %566, i64 %564
  store i8 0, ptr %567, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  %568 = ptrtoint ptr %566 to i64
  %569 = load i64, ptr %0, align 8, !tbaa !75
  %570 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %571 = load i64, ptr %570, align 8, !tbaa !77
  %572 = icmp eq i64 %569, %571
  br i1 %572, label %573, label %575

573:                                              ; preds = %563
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %574 = load i64, ptr %0, align 8, !tbaa !75
  br label %575

575:                                              ; preds = %563, %573
  %576 = phi i64 [ %574, %573 ], [ %569, %563 ]
  %577 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %578 = load ptr, ptr %577, align 8, !tbaa !76
  %579 = add nsw i64 %576, 1
  store i64 %579, ptr %0, align 8, !tbaa !75
  %580 = getelementptr inbounds i64, ptr %578, i64 %576
  store i64 %568, ptr %580, align 8, !tbaa !22
  br label %581

581:                                              ; preds = %175, %140, %35, %276, %471, %504, %575, %489, %341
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
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef %8, i1 noundef zeroext true)
  br i1 %5, label %10, label %13

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store i64 0, ptr %9, align 8, !tbaa !22
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 %3, ptr %12, align 8, !tbaa !22
  br label %18

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %14, align 8, !tbaa !71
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
  store ptr %19, ptr %22, align 8, !tbaa !74
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !22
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
  %36 = load i64, ptr %35, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !75
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !140
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %3 = tail call i32 @fputs(ptr noundef %0, ptr noundef %2)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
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
  br i1 %15, label %16, label %6, !llvm.loop !49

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
  br i1 %42, label %43, label %29, !llvm.loop !141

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
  br i1 %56, label %57, label %48, !llvm.loop !142

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  store i8 0, ptr %59, align 1, !tbaa !21
  %60 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %61 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %60)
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
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %9 = tail call i32 @fputs(ptr noundef %6, ptr noundef %8)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #25 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.20, i32 noundef 0) #51
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #52
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #26 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #51
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 2) #41
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8)
  %10 = tail call ptr @__acrt_iob_func(i32 noundef 2) #41
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #53
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #41
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 2) #41
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #54
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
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
  %19 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %18) #55
  %20 = icmp eq ptr %19, null
  br i1 %20, label %26, label %21

21:                                               ; preds = %17, %14
  %22 = phi i64 [ %18, %17 ], [ %10, %14 ]
  %23 = phi ptr [ %19, %17 ], [ %11, %14 ]
  %24 = trunc i32 %13 to i8
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %12
  store i8 %24, ptr %25, align 1, !tbaa !21
  br label %9, !llvm.loop !143

26:                                               ; preds = %17, %2
  tail call fastcc void @out_of_memory() #51
  unreachable

27:                                               ; preds = %9, %9
  %28 = icmp eq i32 %13, -1
  %29 = icmp eq i64 %12, 0
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @rt_fail(ptr noundef nonnull @.str.21, i32 noundef %1) #51
  unreachable

32:                                               ; preds = %27
  br i1 %29, label %40, label %33

33:                                               ; preds = %32
  %34 = getelementptr i8, ptr %11, i64 %12
  %35 = getelementptr i8, ptr %34, i64 -1
  %36 = load i8, ptr %35, align 1, !tbaa !21
  %37 = icmp eq i8 %36, 13
  %38 = sext i1 %37 to i64
  %39 = add i64 %12, %38
  br label %40

40:                                               ; preds = %33, %32
  %41 = phi i64 [ 0, %32 ], [ %39, %33 ]
  %42 = add i64 %41, 1
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %42, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr nonnull readonly align 1 %11, i64 %41, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %41
  store i8 0, ptr %44, align 1, !tbaa !21
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %43
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #28

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #29

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %6 = tail call ptr @_errno() #41
  store i32 0, ptr %6, align 4, !tbaa !10
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !19
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @_errno() #41
  %12 = load i32, ptr %11, align 4, !tbaa !10
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.9) #41
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.22)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.23)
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
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #41
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #41
  %13 = tail call ptr @_wfopen(ptr noundef %6, ptr noundef %11) #41
  ret ptr %13
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.23)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.24, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #51
  unreachable

7:                                                ; preds = %2
  %8 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #54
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #55
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !144

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #51
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.25, i64 noundef 3)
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
  store i8 0, ptr %42, align 1, !tbaa !21
  tail call void @free(ptr noundef nonnull %13)
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #41
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.26)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #51
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !19
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !71
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %7, align 8, !tbaa !22
  %8 = load i8, ptr %4, align 1, !tbaa !21
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %104, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %12

12:                                               ; preds = %10, %100
  %13 = phi ptr [ null, %10 ], [ %101, %100 ]
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !71
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !22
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
  store i64 %29, ptr %32, align 8, !tbaa !22
  %33 = load ptr, ptr %3, align 8, !tbaa !19
  %34 = load i8, ptr %33, align 1, !tbaa !21
  switch i8 %34, label %45 [
    i8 44, label %35
    i8 0, label %47
  ]

35:                                               ; preds = %26
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %36, ptr %3, align 8, !tbaa !19
  %37 = call fastcc ptr @csv_cell(ptr noundef %3)
  %38 = load i64, ptr %14, align 8, !tbaa !75
  %39 = load i64, ptr %16, align 8, !tbaa !77
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !145

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !75
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !19
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !75
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !22
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !21
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %100, label %56, !llvm.loop !146

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %100, label %58, !llvm.loop !146

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !75
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.27)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #51
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store i64 1, ptr %65, align 8, !tbaa !101
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 56
  store i64 1, ptr %66, align 8, !tbaa !105
  %67 = load i64, ptr %13, align 8, !tbaa !75
  %68 = icmp sgt i64 %67, 0
  br i1 %68, label %69, label %71

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %83

71:                                               ; preds = %94, %63
  %72 = ptrtoint ptr %64 to i64
  %73 = load i64, ptr %5, align 8, !tbaa !75
  %74 = load i64, ptr %7, align 8, !tbaa !77
  %75 = icmp eq i64 %73, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %71
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %77 = load i64, ptr %5, align 8, !tbaa !75
  br label %78

78:                                               ; preds = %71, %76
  %79 = phi i64 [ %77, %76 ], [ %73, %71 ]
  %80 = load ptr, ptr %11, align 8, !tbaa !76
  %81 = add nsw i64 %79, 1
  store i64 %81, ptr %5, align 8, !tbaa !75
  %82 = getelementptr inbounds i64, ptr %80, i64 %79
  store i64 %72, ptr %82, align 8, !tbaa !22
  br label %100

83:                                               ; preds = %69, %94
  %84 = phi i64 [ 0, %69 ], [ %97, %94 ]
  %85 = load ptr, ptr %70, align 8, !tbaa !76
  %86 = getelementptr inbounds nuw i64, ptr %85, i64 %84
  %87 = load i64, ptr %86, align 8, !tbaa !22
  %88 = load i64, ptr %14, align 8, !tbaa !75
  %89 = icmp slt i64 %84, %88
  br i1 %89, label %90, label %94

90:                                               ; preds = %83
  %91 = load ptr, ptr %25, align 8, !tbaa !76
  %92 = getelementptr inbounds nuw i64, ptr %91, i64 %84
  %93 = load i64, ptr %92, align 8, !tbaa !22
  br label %94

94:                                               ; preds = %83, %90
  %95 = phi i64 [ %93, %90 ], [ ptrtoint (ptr @.str.8 to i64), %83 ]
  %96 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %87)
  store i64 %95, ptr %96, align 8, !tbaa !22
  %97 = add nuw nsw i64 %84, 1
  %98 = load i64, ptr %13, align 8, !tbaa !75
  %99 = icmp slt i64 %97, %98
  br i1 %99, label %83, label %71, !llvm.loop !147

100:                                              ; preds = %56, %51, %78
  %101 = phi ptr [ %13, %78 ], [ %13, %51 ], [ %14, %56 ]
  %102 = load i8, ptr %48, align 1, !tbaa !21
  %103 = icmp eq i8 %102, 0
  br i1 %103, label %104, label %12

104:                                              ; preds = %100, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !19
  %3 = load i8, ptr %2, align 1, !tbaa !21
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.143)
  %7 = getelementptr i8, ptr %2, i64 %6
  store ptr %7, ptr %0, align 8, !tbaa !19
  %8 = icmp eq i64 %6, 0
  br i1 %8, label %18, label %9

9:                                                ; preds = %5
  %10 = load i8, ptr %7, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 44
  br i1 %11, label %18, label %12

12:                                               ; preds = %9
  %13 = getelementptr i8, ptr %7, i64 -1
  %14 = load i8, ptr %13, align 1, !tbaa !21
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
  store i8 0, ptr %22, align 1, !tbaa !21
  br label %53

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 1
  br label %25

25:                                               ; preds = %33, %23
  %26 = phi i64 [ 1, %23 ], [ %36, %33 ]
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 %26
  %28 = load i8, ptr %27, align 1, !tbaa !21
  switch i8 %28, label %33 [
    i8 0, label %37
    i8 34, label %29
  ]

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 1
  %31 = load i8, ptr %30, align 1, !tbaa !21
  %32 = icmp eq i8 %31, 34
  br i1 %32, label %33, label %37

33:                                               ; preds = %25, %29
  %34 = icmp eq i8 %28, 34
  %35 = select i1 %34, i64 2, i64 1
  %36 = add nuw nsw i64 %26, %35
  br label %25, !llvm.loop !148

37:                                               ; preds = %25, %29
  %38 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  %39 = icmp samesign ugt i64 %26, 1
  br i1 %39, label %40, label %49

40:                                               ; preds = %37, %40
  %41 = phi ptr [ %44, %40 ], [ %38, %37 ]
  %42 = phi ptr [ %47, %40 ], [ %24, %37 ]
  %43 = load i8, ptr %42, align 1, !tbaa !21
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 1
  store i8 %43, ptr %41, align 1, !tbaa !21
  %45 = icmp eq i8 %43, 34
  %46 = select i1 %45, i64 2, i64 1
  %47 = getelementptr inbounds nuw i8, ptr %42, i64 %46
  %48 = icmp ult ptr %47, %27
  br i1 %48, label %40, label %49, !llvm.loop !149

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !21
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.143)
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !19
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.28)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %8 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #51
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 16
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.23)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.24, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #51
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !71
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %12 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %38, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 16
  br label %19

16:                                               ; preds = %31
  %17 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %38, label %19, !llvm.loop !150

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !21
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
  store i64 %25, ptr %35, align 8, !tbaa !22
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !151

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !75
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call ptr @malloc(i64 noundef %5) #54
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
  tail call fastcc void @out_of_memory() #51
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.28)
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  tail call void @free(ptr noundef nonnull %6)
  br label %42

18:                                               ; preds = %10, %29
  %19 = phi i64 [ 0, %10 ], [ %32, %29 ]
  %20 = getelementptr inbounds nuw i64, ptr %12, i64 %19
  %21 = load i64, ptr %20, align 8, !tbaa !22
  %22 = icmp ugt i64 %21, 255
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  tail call void @free(ptr noundef nonnull %6)
  %24 = tail call ptr @rt_int_text(i64 noundef %21)
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.30, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #51
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !21
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !152

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !75
  %36 = tail call i64 @fwrite(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15)
  %37 = load i64, ptr %1, align 8, !tbaa !75
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6)
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.29, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #51
  unreachable

44:                                               ; preds = %34
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #41
  %7 = tail call i32 @DeleteFileW(ptr noundef %5) #41
  %8 = icmp ne i32 %7, 0
  %9 = zext i1 %8 to i64
  ret i64 %9
}

declare dllimport i32 @DeleteFileW(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @wide(ptr noundef %0) unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #41
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #41
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #41
  %13 = tail call i32 @MoveFileExW(ptr noundef %6, ptr noundef %11, i32 noundef 1) #41
  %14 = icmp ne i32 %13, 0
  %15 = zext i1 %14 to i64
  ret i64 %15
}

declare dllimport i32 @MoveFileExW(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #41
  %7 = tail call i32 @CreateDirectoryW(ptr noundef %5, ptr noundef null) #41
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %13

9:                                                ; preds = %1
  %10 = tail call i32 @GetLastError() #41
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !153
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr @stack_base, align 8, !tbaa !19
  store ptr %0, ptr @test_name, align 8, !tbaa !19
  %4 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 67108864, ptr noundef nonnull @start_test, ptr noundef %1, i32 noundef 65536, ptr noundef null) #41
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #51
  unreachable

7:                                                ; preds = %2
  %8 = tail call i32 @WaitForSingleObject(ptr noundef nonnull %4, i32 noundef -1) #41
  %9 = tail call i32 @CloseHandle(ptr noundef nonnull %4) #41
  store ptr null, ptr @test_name, align 8, !tbaa !19
  store ptr null, ptr @trying, align 8, !tbaa !14
  store ptr %3, ptr @stack_base, align 8, !tbaa !19
  ret void
}

declare dllimport ptr @CreateThread(ptr noundef, i64 noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal noundef i32 @start_test(ptr noundef readonly captures(none) %0) #25 {
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  call void @GetCurrentThreadStackLimits(ptr noundef nonnull %2, ptr noundef nonnull %3) #41
  %4 = load i64, ptr %3, align 8, !tbaa !22
  %5 = inttoptr i64 %4 to ptr
  store ptr %5, ptr @stack_base, align 8, !tbaa !19
  br label %6

6:                                                ; preds = %19, %1
  %7 = phi i64 [ 0, %1 ], [ %27, %19 ]
  %8 = phi i64 [ 0, %1 ], [ %30, %19 ]
  %9 = shl nuw nsw i64 %8, 3
  %10 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %7
  %11 = load i16, ptr %10, align 2, !tbaa !24
  %12 = zext i16 %11 to i64
  %13 = icmp samesign ugt i64 %9, %12
  %14 = zext i1 %13 to i64
  %15 = add i64 %7, %14
  %16 = trunc i64 %15 to i8
  %17 = getelementptr inbounds nuw i8, ptr @class_of, i64 %8
  store i8 %16, ptr %17, align 2, !tbaa !21
  %18 = icmp eq i64 %8, 1024
  br i1 %18, label %31, label %19, !llvm.loop !26

19:                                               ; preds = %6
  %20 = or disjoint i64 %8, 1
  %21 = shl nuw nsw i64 %20, 3
  %22 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %15
  %23 = load i16, ptr %22, align 2, !tbaa !24
  %24 = zext i16 %23 to i64
  %25 = icmp samesign ugt i64 %21, %24
  %26 = zext i1 %25 to i64
  %27 = add i64 %15, %26
  %28 = trunc i64 %27 to i8
  %29 = getelementptr inbounds nuw i8, ptr @class_of, i64 %20
  store i8 %28, ptr %29, align 1, !tbaa !21
  %30 = add nuw nsw i64 %8, 2
  br label %6

31:                                               ; preds = %6
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void %0() #41
  %32 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %33 = call i64 @fwrite(ptr nonnull @.str.146, i64 8, i64 1, ptr %32)
  %34 = load ptr, ptr @test_name, align 8, !tbaa !19
  %35 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %36 = call i32 @fputs(ptr noundef %34, ptr noundef %35)
  %37 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %38 = call i32 @fputc(i32 10, ptr %37)
  %39 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %40 = call i32 @fflush(ptr noundef %39)
  %41 = load i64, ptr @passed, align 8, !tbaa !22
  %42 = add nsw i64 %41, 1
  store i64 %42, ptr @passed, align 8, !tbaa !22
  call void @ExitThread(i32 noundef 0) #52
  unreachable
}

declare dllimport i32 @WaitForSingleObject(ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @CloseHandle(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %2 = load i64, ptr @passed, align 8, !tbaa !22
  %3 = load i64, ptr @failed, align 8, !tbaa !22
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.32, i64 noundef %2, i64 noundef %3)
  %5 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !22
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  store i32 %0, ptr %4, align 4, !tbaa !10
  %5 = tail call ptr @GetCommandLineW() #41
  %6 = call ptr @CommandLineToArgvW(ptr noundef %5, ptr noundef nonnull %4) #41
  %7 = load i32, ptr %4, align 4, !tbaa !10
  %8 = sext i32 %7 to i64
  %9 = shl nsw i64 %8, 3
  %10 = call ptr @malloc(i64 noundef %9) #54
  %11 = icmp sgt i32 %7, 0
  br i1 %11, label %17, label %12

12:                                               ; preds = %17, %3
  %13 = phi i32 [ %7, %3 ], [ %28, %17 ]
  %14 = add nsw i32 %13, -1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %16 = call i32 %2(i32 noundef %14, ptr noundef nonnull %15) #41
  ret i32 %16

17:                                               ; preds = %3, %17
  %18 = phi i64 [ %27, %17 ], [ 0, %3 ]
  %19 = getelementptr inbounds nuw ptr, ptr %6, i64 %18
  %20 = load ptr, ptr %19, align 8, !tbaa !155
  %21 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %20, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #41
  %22 = sext i32 %21 to i64
  %23 = call ptr @malloc(i64 noundef %22) #54
  %24 = getelementptr inbounds nuw ptr, ptr %10, i64 %18
  store ptr %23, ptr %24, align 8, !tbaa !19
  %25 = load ptr, ptr %19, align 8, !tbaa !155
  %26 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %25, i32 noundef -1, ptr noundef %23, i32 noundef %21, ptr noundef null, ptr noundef null) #41
  %27 = add nuw nsw i64 %18, 1
  %28 = load i32, ptr %4, align 4, !tbaa !10
  %29 = sext i32 %28 to i64
  %30 = icmp slt i64 %27, %29
  br i1 %30, label %17, label %12, !llvm.loop !157
}

declare dllimport ptr @CommandLineToArgvW(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport ptr @GetCommandLineW() local_unnamed_addr #9

declare dllimport i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal ptr @rt_arguments() local_unnamed_addr #6 {
  %1 = load i32, ptr @argument_count, align 4, !tbaa !10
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
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !22
  br label %17

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !71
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
  store ptr %18, ptr %21, align 8, !tbaa !74
  br label %22

22:                                               ; preds = %12, %17
  %23 = phi i64 [ 8, %12 ], [ %19, %17 ]
  %24 = phi i64 [ 0, %12 ], [ %20, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 %23
  store i64 %24, ptr %25, align 8, !tbaa !22
  %26 = load i32, ptr @argument_count, align 4, !tbaa !10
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
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !153
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !19
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #41
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull readonly align 1 %36, i64 %37, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !21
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
  store i64 %41, ptr %51, align 8, !tbaa !22
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !10
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !158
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
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #41
  %9 = tail call i32 @fflush(ptr noundef %8)
  %10 = load i64, ptr %0, align 8, !tbaa !75
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %17

14:                                               ; preds = %40, %3
  %15 = phi ptr [ @.str.8, %3 ], [ %53, %40 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(104) %4, i8 0, i64 104, i1 false)
  store i32 104, ptr %4, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %16 = icmp eq ptr %2, null
  br i1 %16, label %78, label %58

17:                                               ; preds = %12, %40
  %18 = phi i64 [ 0, %12 ], [ %55, %40 ]
  %19 = phi ptr [ @.str.8, %12 ], [ %53, %40 ]
  %20 = load ptr, ptr %13, align 8, !tbaa !76
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %18
  %22 = load i64, ptr %21, align 8, !tbaa !22
  %23 = inttoptr i64 %22 to ptr
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = icmp eq i8 %24, 0
  br i1 %25, label %29, label %26

26:                                               ; preds = %17
  %27 = tail call ptr @strpbrk(ptr noundef nonnull %23, ptr noundef nonnull @.str.147) #41
  %28 = icmp eq ptr %27, null
  br i1 %28, label %40, label %29

29:                                               ; preds = %26, %17
  %30 = tail call ptr @rt_replace(ptr noundef nonnull %23, ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.148)
  %31 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %30) #41
  %32 = add i64 %31, 1
  %33 = add i64 %31, 2
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  store i8 34, ptr %34, align 1
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %35, ptr nonnull readonly align 1 %30, i64 %32, i1 false)
  %36 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %34) #41
  %37 = add i64 %36, 2
  %38 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %38, ptr nonnull readonly align 1 %34, i64 %36, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 %36
  store i16 34, ptr %39, align 1
  br label %40

40:                                               ; preds = %29, %26
  %41 = phi ptr [ %38, %29 ], [ %23, %26 ]
  %42 = icmp eq i64 %18, 0
  %43 = select i1 %42, ptr @.str.8, ptr @.str.17
  %44 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #41
  %45 = select i1 %42, i64 1, i64 2
  %46 = add i64 %44, %45
  %47 = tail call fastcc ptr @rt_alloc(i64 noundef %46, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %47, ptr nonnull readonly align 1 %19, i64 %44, i1 false)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 %44
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %48, ptr noundef nonnull readonly align 1 dereferenceable(1) %43, i64 %45, i1 false)
  %49 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %47) #41
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %41) #41
  %51 = add i64 %50, 1
  %52 = add i64 %51, %49
  %53 = tail call fastcc ptr @rt_alloc(i64 noundef %52, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %53, ptr nonnull readonly align 1 %47, i64 %49, i1 false)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 %49
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %41, i64 %51, i1 false)
  %55 = add nuw nsw i64 %18, 1
  %56 = load i64, ptr %0, align 8, !tbaa !75
  %57 = icmp slt i64 %55, %56
  br i1 %57, label %17, label %14, !llvm.loop !159

58:                                               ; preds = %14
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) @__const.run_program.shared, i64 24, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 60
  store i32 256, ptr %59, align 4, !tbaa !160
  %60 = load i8, ptr %1, align 1, !tbaa !21
  %61 = icmp eq i8 %60, 0
  %62 = select i1 %61, ptr @.str.149, ptr %1
  %63 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %62, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %64 = sext i32 %63 to i64
  %65 = shl nsw i64 %64, 1
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef zeroext false)
  %67 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %62, i32 noundef -1, ptr noundef %66, i32 noundef %63) #41
  %68 = call ptr @CreateFileW(ptr noundef %66, i32 noundef -2147483648, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 3, i32 noundef 0, ptr noundef null) #41
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 80
  store ptr %68, ptr %69, align 8, !tbaa !163
  %70 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %71 = sext i32 %70 to i64
  %72 = shl nsw i64 %71, 1
  %73 = call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef zeroext false)
  %74 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef %73, i32 noundef %70) #41
  %75 = call ptr @CreateFileW(ptr noundef %73, i32 noundef 1073741824, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0, ptr noundef null) #41
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 96
  store ptr %75, ptr %76, align 8, !tbaa !164
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 88
  store ptr %75, ptr %77, align 8, !tbaa !165
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  br label %78

78:                                               ; preds = %58, %14
  %79 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %15, i32 noundef -1, ptr noundef null, i32 noundef 0) #41
  %80 = sext i32 %79 to i64
  %81 = shl nsw i64 %80, 1
  %82 = call fastcc ptr @rt_alloc(i64 noundef %81, i1 noundef zeroext false)
  %83 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %15, i32 noundef -1, ptr noundef %82, i32 noundef %79) #41
  %84 = call i32 @CreateProcessW(ptr noundef null, ptr noundef %82, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %5) #41
  %85 = icmp eq i32 %84, 0
  br i1 %16, label %93, label %86

86:                                               ; preds = %78
  %87 = getelementptr inbounds nuw i8, ptr %4, i64 80
  %88 = load ptr, ptr %87, align 8, !tbaa !163
  %89 = call i32 @CloseHandle(ptr noundef %88) #41
  %90 = getelementptr inbounds nuw i8, ptr %4, i64 88
  %91 = load ptr, ptr %90, align 8, !tbaa !165
  %92 = call i32 @CloseHandle(ptr noundef %91) #41
  br label %93

93:                                               ; preds = %86, %78
  br i1 %85, label %106, label %94

94:                                               ; preds = %93
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  store i32 1, ptr %7, align 4, !tbaa !166
  %95 = load ptr, ptr %5, align 8, !tbaa !167
  %96 = call i32 @WaitForSingleObject(ptr noundef %95, i32 noundef -1) #41
  %97 = load ptr, ptr %5, align 8, !tbaa !167
  %98 = call i32 @GetExitCodeProcess(ptr noundef %97, ptr noundef nonnull %7) #41
  %99 = load ptr, ptr %5, align 8, !tbaa !167
  %100 = call i32 @CloseHandle(ptr noundef %99) #41
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %102 = load ptr, ptr %101, align 8, !tbaa !169
  %103 = call i32 @CloseHandle(ptr noundef %102) #41
  %104 = load i32, ptr %7, align 4, !tbaa !166
  %105 = zext i32 %104 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  br label %106

106:                                              ; preds = %93, %94
  %107 = phi i64 [ %105, %94 ], [ -1, %93 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i64 %107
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %5 = call i32 @_timespec64_get(ptr noundef nonnull %1, i32 noundef 1) #41
  %6 = load i64, ptr %1, align 8, !tbaa !170
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !172
  %10 = sext i32 %9 to i64
  %11 = ptrtoint ptr %1 to i64
  %12 = xor i64 %7, %11
  %13 = xor i64 %12, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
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
  tail call void @rt_fail(ptr noundef nonnull @.str.33, i32 noundef %2) #51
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %16 = call i32 @_timespec64_get(ptr noundef nonnull %5, i32 noundef 1) #41
  %17 = load i64, ptr %5, align 8, !tbaa !170
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i32, ptr %19, align 8, !tbaa !172
  %21 = sext i32 %20 to i64
  %22 = ptrtoint ptr %5 to i64
  %23 = xor i64 %18, %22
  %24 = xor i64 %23, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %46 = call i32 @_timespec64_get(ptr noundef nonnull %4, i32 noundef 1) #41
  %47 = load i64, ptr %4, align 8, !tbaa !170
  %48 = shl i64 %47, 30
  %49 = load i32, ptr %39, align 8, !tbaa !172
  %50 = sext i32 %49 to i64
  %51 = xor i64 %48, %40
  %52 = xor i64 %51, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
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
  br i1 %64, label %65, label %42, !llvm.loop !173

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
  %1 = alloca %struct._SYSTEMTIME, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  call void @GetLocalTime(ptr noundef nonnull %1) #41
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %5 = load i16, ptr %4, align 2, !tbaa !174
  %6 = load <2 x i16>, ptr %1, align 4, !tbaa !24
  %7 = zext <2 x i16> %6 to <2 x i64>
  %8 = load <2 x i16>, ptr %2, align 2, !tbaa !24
  %9 = zext <2 x i16> %8 to <2 x i64>
  %10 = load <2 x i16>, ptr %3, align 2, !tbaa !24
  %11 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 7, ptr %13, align 8, !tbaa !22
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store ptr %12, ptr %14, align 8, !tbaa !74
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store i64 0, ptr %15, align 8, !tbaa !22
  store <2 x i64> %7, ptr %12, align 8, !tbaa !22
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 48
  store <2 x i64> %9, ptr %16, align 8, !tbaa !22
  %17 = getelementptr inbounds nuw i8, ptr %11, i64 64
  %18 = zext <2 x i16> %10 to <2 x i64>
  store <2 x i64> %18, ptr %17, align 8, !tbaa !22
  %19 = zext i16 %5 to i64
  store i64 7, ptr %11, align 8, !tbaa !75
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 80
  store i64 %19, ptr %20, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  ret ptr %11
}

declare dllimport void @GetLocalTime(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.34, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #51
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #41, !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sqrt(double noundef) local_unnamed_addr #30

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.35, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #51
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #31 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #41, !tbaa !10
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @pow(double noundef, double noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @exp(double noundef %0) #41, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @exp(double noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @sin(double noundef %0) #41, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sin(double noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @cos(double noundef %0) #41, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @cos(double noundef) local_unnamed_addr #30

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @tan(double noundef %0) #41, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @tan(double noundef) local_unnamed_addr #30

; Function Attrs: nounwind uwtable
define internal i64 @rt_round(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.round.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.150)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #51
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.150)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #51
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.150)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #51
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: minsize nounwind uwtable
define internal void @rt_models(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #32 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %4 = add i64 %3, 1
  %5 = tail call ptr @malloc(i64 noundef %4) #54
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #51
  unreachable

8:                                                ; preds = %2
  %9 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %0) #41
  store ptr %1, ptr @set_default, align 8, !tbaa !176
  %10 = load ptr, ptr @shapes, align 8
  %11 = load i64, ptr @shape_count, align 8
  br label %12

12:                                               ; preds = %52, %8
  %13 = phi i64 [ %11, %8 ], [ %43, %52 ]
  %14 = phi ptr [ %10, %8 ], [ %28, %52 ]
  %15 = phi ptr [ %5, %8 ], [ %53, %52 ]
  %16 = load i8, ptr %15, align 1, !tbaa !21
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %68, label %18

18:                                               ; preds = %12
  %19 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 10) #41
  store i8 0, ptr %19, align 1, !tbaa !21
  br label %20

20:                                               ; preds = %36, %18
  %21 = phi ptr [ %15, %18 ], [ %40, %36 ]
  %22 = phi i64 [ 0, %18 ], [ %39, %36 ]
  %23 = load i8, ptr %21, align 1, !tbaa !21
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %36

25:                                               ; preds = %20
  %26 = mul i64 %13, 24
  %27 = add i64 %26, 24
  %28 = tail call ptr @realloc(ptr noundef %14, i64 noundef %27) #55
  store ptr %28, ptr @shapes, align 8, !tbaa !177
  %29 = udiv i64 %22, 3
  %30 = mul i64 %29, 24
  %31 = add i64 %30, 24
  %32 = tail call ptr @malloc(i64 noundef %31) #54
  %33 = icmp ne ptr %28, null
  %34 = icmp ne ptr %32, null
  %35 = and i1 %33, %34
  br i1 %35, label %42, label %41

36:                                               ; preds = %20
  %37 = icmp eq i8 %23, 9
  %38 = zext i1 %37 to i64
  %39 = add nuw nsw i64 %22, %38
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 1
  br label %20, !llvm.loop !179

41:                                               ; preds = %25
  tail call fastcc void @out_of_memory() #51
  unreachable

42:                                               ; preds = %25
  %43 = add nsw i64 %13, 1
  store i64 %43, ptr @shape_count, align 8, !tbaa !22
  %44 = getelementptr inbounds %struct.Shape, ptr %28, i64 %13
  store ptr %15, ptr %44, align 8, !tbaa !19
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  store i64 %29, ptr %45, align 8, !tbaa !22
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 16
  store ptr %32, ptr %46, align 8, !tbaa !180
  %47 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 9) #41
  br label %48

48:                                               ; preds = %54, %42
  %49 = phi ptr [ %47, %42 ], [ %66, %54 ]
  %50 = phi i64 [ 0, %42 ], [ %67, %54 ]
  %51 = icmp eq i64 %50, %29
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %19, i64 1
  br label %12, !llvm.loop !182

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %49, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %50
  store ptr %55, ptr %56, align 8, !tbaa !183
  %57 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %55, i32 noundef 9) #41
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %57, align 1, !tbaa !21
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  store ptr %58, ptr %59, align 8, !tbaa !185
  %60 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %58, i32 noundef 9) #41
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %60, align 1, !tbaa !21
  %62 = load i8, ptr %61, align 1, !tbaa !21
  %63 = icmp eq i8 %62, 49
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %65 = zext i1 %63 to i8
  store i8 %65, ptr %64, align 8, !tbaa !186
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2
  %67 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !187

68:                                               ; preds = %12
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_to_json(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_json(ptr noundef %4, i64 noundef %0, ptr noundef %1, i32 noundef 0, i32 noundef %2)
  %5 = call fastcc ptr @take_text(ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json(ptr noundef nonnull %0, i64 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) unnamed_addr #32 {
  %6 = alloca [20 x i8], align 16
  %7 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  %8 = icmp sgt i32 %3, 500
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = load ptr, ptr %0, align 8, !tbaa !188
  tail call void @free(ptr noundef %10)
  tail call void @rt_fail(ptr noundef nonnull @.str.151, i32 noundef %4) #51
  unreachable

11:                                               ; preds = %5
  %12 = load i8, ptr %2, align 1, !tbaa !21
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
  %24 = select i1 %23, ptr @.str.153, ptr @.str.133
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %24)
  br label %145

25:                                               ; preds = %18
  %26 = icmp eq i64 %19, 0
  %27 = select i1 %26, ptr @.str.132, ptr @.str.152
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %27, i64 noundef 1)
  %28 = load ptr, ptr %15, align 8, !tbaa !76
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !22
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %30, ptr noundef nonnull %16, i32 noundef %17, i32 noundef %4)
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !190

32:                                               ; preds = %11
  %33 = inttoptr i64 %1 to ptr
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %37 = add nsw i32 %3, 1
  br label %38

38:                                               ; preds = %58, %32
  %39 = phi i64 [ -1, %32 ], [ %42, %58 ]
  %40 = phi ptr [ @.str.134, %32 ], [ @.str.152, %58 ]
  %41 = add nsw i64 %39, 1
  %42 = tail call i64 @rt_map_next(ptr noundef %33, i64 noundef %41)
  %43 = icmp sgt i64 %42, -1
  br i1 %43, label %48, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %33, align 8, !tbaa !107
  %46 = icmp eq i64 %45, 0
  %47 = select i1 %46, ptr @.str.154, ptr @.str.136
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %47)
  br label %145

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
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.112, i64 noundef 1)
  %60 = load ptr, ptr %35, align 8, !tbaa !110
  %61 = getelementptr inbounds nuw %struct.Entry, ptr %60, i64 %42
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !121
  %64 = tail call fastcc ptr @after_type(ptr noundef nonnull %36)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %63, ptr noundef nonnull %65, i32 noundef %37, i32 noundef %4)
  br label %38, !llvm.loop !191

66:                                               ; preds = %11
  %67 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.155)
  br i1 %67, label %68, label %70

68:                                               ; preds = %66
  %69 = inttoptr i64 %1 to ptr
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %69)
  br label %145

70:                                               ; preds = %66
  %71 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.156)
  br i1 %71, label %72, label %101

72:                                               ; preds = %70
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  %73 = tail call i64 @llvm.abs.i64(i64 %1, i1 false)
  br label %74

74:                                               ; preds = %74, %72
  %75 = phi i64 [ 0, %72 ], [ %80, %74 ]
  %76 = phi i64 [ %73, %72 ], [ %82, %74 ]
  %77 = urem i64 %76, 10
  %78 = trunc nuw nsw i64 %77 to i8
  %79 = or disjoint i8 %78, 48
  %80 = add i64 %75, 1
  %81 = getelementptr inbounds nuw i8, ptr %6, i64 %75
  store i8 %79, ptr %81, align 1, !tbaa !21
  %82 = udiv i64 %76, 10
  %83 = icmp ult i64 %76, 10
  br i1 %83, label %84, label %74, !llvm.loop !49

84:                                               ; preds = %74
  %85 = icmp slt i64 %1, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %84
  store i8 45, ptr %7, align 16, !tbaa !21
  br label %87

87:                                               ; preds = %86, %84
  %88 = phi i64 [ 1, %86 ], [ 0, %84 ]
  %89 = icmp eq i64 %80, 0
  br i1 %89, label %99, label %90

90:                                               ; preds = %87, %90
  %91 = phi i64 [ %96, %90 ], [ %88, %87 ]
  %92 = phi i64 [ %93, %90 ], [ %80, %87 ]
  %93 = add i64 %92, -1
  %94 = getelementptr inbounds nuw i8, ptr %6, i64 %93
  %95 = load i8, ptr %94, align 1, !tbaa !21
  %96 = add i64 %91, 1
  %97 = getelementptr inbounds nuw i8, ptr %7, i64 %91
  store i8 %95, ptr %97, align 1, !tbaa !21
  %98 = icmp eq i64 %93, 0
  br i1 %98, label %99, label %90, !llvm.loop !192

99:                                               ; preds = %90, %87
  %100 = phi i64 [ %88, %87 ], [ %96, %90 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %100)
  br label %145

101:                                              ; preds = %70
  %102 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.157)
  br i1 %102, label %103, label %107

103:                                              ; preds = %101
  %104 = and i64 %1, 1
  %105 = icmp eq i64 %104, 0
  %106 = select i1 %105, ptr @.str.138, ptr @.str.137
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %106)
  br label %145

107:                                              ; preds = %101
  %108 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.158)
  br i1 %108, label %109, label %116

109:                                              ; preds = %107
  %110 = bitcast i64 %1 to double
  %111 = tail call double @llvm.fabs.f64(double %110)
  %112 = fcmp ueq double %111, 0x7FF0000000000000
  br i1 %112, label %114, label %113

113:                                              ; preds = %109
  call fastcc void @write_dec(ptr noundef nonnull %7, double noundef %110)
  br label %114

114:                                              ; preds = %113, %109
  %115 = phi ptr [ %7, %113 ], [ @.str.159, %109 ]
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %115)
  br label %145

116:                                              ; preds = %107
  %117 = icmp eq i64 %1, 0
  br i1 %117, label %118, label %119

118:                                              ; preds = %116
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull @.str.159)
  br label %145

119:                                              ; preds = %116
  %120 = tail call fastcc ptr @find_shape(ptr noundef nonnull %2)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 8
  %122 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %123 = inttoptr i64 %1 to ptr
  %124 = add nsw i32 %3, 1
  br label %125

125:                                              ; preds = %132, %119
  %126 = phi i64 [ 0, %119 ], [ %144, %132 ]
  %127 = load i64, ptr %121, align 8, !tbaa !193
  %128 = icmp slt i64 %126, %127
  br i1 %128, label %132, label %129

129:                                              ; preds = %125
  %130 = icmp eq i64 %127, 0
  %131 = select i1 %130, ptr @.str.154, ptr @.str.136
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %131)
  br label %145

132:                                              ; preds = %125
  %133 = icmp eq i64 %126, 0
  %134 = select i1 %133, ptr @.str.134, ptr @.str.152
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %134, i64 noundef 1)
  %135 = load ptr, ptr %122, align 8, !tbaa !195
  %136 = getelementptr inbounds nuw %struct.Field, ptr %135, i64 %126
  %137 = load ptr, ptr %136, align 8, !tbaa !183
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %137)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.112, i64 noundef 1)
  %138 = getelementptr inbounds nuw i64, ptr %123, i64 %126
  %139 = load i64, ptr %138, align 8, !tbaa !22
  %140 = load ptr, ptr %122, align 8, !tbaa !195
  %141 = getelementptr inbounds nuw %struct.Field, ptr %140, i64 %126
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 8
  %143 = load ptr, ptr %142, align 8, !tbaa !185
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %139, ptr noundef %143, i32 noundef %124, i32 noundef %4)
  %144 = add nuw nsw i64 %126, 1
  br label %125, !llvm.loop !196

145:                                              ; preds = %44, %99, %114, %129, %118, %103, %68, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @take_text(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #32 {
  %2 = load ptr, ptr %0, align 8, !tbaa !188
  %3 = icmp eq ptr %2, null
  %4 = select i1 %3, ptr @.str.8, ptr %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !197
  %7 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef %6)
  %8 = load ptr, ptr %0, align 8, !tbaa !188
  tail call void @free(ptr noundef %8)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_from_json(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca %struct.Reader, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store ptr %0, ptr %4, align 8, !tbaa !198
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %0, ptr %5, align 8, !tbaa !200
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr @.str.8, ptr %6, align 8, !tbaa !201
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 %2, ptr %7, align 8, !tbaa !202
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %8, align 4, !tbaa !203
  %9 = call fastcc i64 @json_value(ptr noundef %4, ptr noundef %1)
  %10 = call fastcc i8 @json_next(ptr noundef %4)
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  call fastcc void @json_broken(ptr noundef %4) #51
  unreachable

13:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i64 %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %1) unnamed_addr #32 {
  %3 = alloca ptr, align 8
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

7:                                                ; preds = %2
  %8 = load i8, ptr %1, align 1, !tbaa !21
  switch i8 %8, label %89 [
    i8 91, label %9
    i8 123, label %34
  ]

9:                                                ; preds = %7
  %10 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 91)
  br i1 %10, label %12, label %11

11:                                               ; preds = %9
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.165) #51
  unreachable

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %14 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.156)
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.158)
  br i1 %16, label %21, label %17

17:                                               ; preds = %15
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.157)
  %19 = xor i1 %18, true
  %20 = zext i1 %19 to i64
  br label %21

21:                                               ; preds = %17, %15, %12
  %22 = phi i64 [ 0, %15 ], [ 0, %12 ], [ %20, %17 ]
  %23 = tail call ptr @rt_list(i64 noundef 0, i64 noundef %22)
  tail call fastcc void @json_enter(ptr noundef %0)
  %24 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %24, label %25, label %29

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %27 = load i32, ptr %26, align 4, !tbaa !203
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %26, align 4, !tbaa !203
  br label %32

29:                                               ; preds = %21, %29
  %30 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %13)
  tail call void @rt_list_add(ptr noundef %23, i64 noundef %30)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %31, label %29, label %32, !llvm.loop !204

32:                                               ; preds = %29, %25
  %33 = ptrtoint ptr %23 to i64
  br label %230

34:                                               ; preds = %7
  %35 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 123)
  br i1 %35, label %37, label %36

36:                                               ; preds = %34
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.166) #51
  unreachable

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %39 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %38, ptr noundef nonnull @.str.155)
  %40 = zext i1 %39 to i64
  %41 = tail call ptr @rt_map(i64 noundef %40, i64 noundef 1)
  %42 = tail call fastcc ptr @after_type(ptr noundef nonnull %38)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !201
  tail call fastcc void @json_enter(ptr noundef %0)
  %46 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %46, label %49, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 48
  br label %53

49:                                               ; preds = %37
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %51 = load i32, ptr %50, align 4, !tbaa !203
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %50, align 4, !tbaa !203
  br label %87

53:                                               ; preds = %47, %79
  %54 = tail call fastcc i8 @json_next(ptr noundef %0)
  %55 = tail call fastcc ptr @json_text(ptr noundef %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  store ptr @.str.8, ptr %3, align 8, !tbaa !19
  store ptr %55, ptr %44, align 8, !tbaa !201
  %56 = tail call ptr @_errno() #41
  store i32 0, ptr %56, align 4, !tbaa !10
  %57 = load i64, ptr %48, align 8, !tbaa !101
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %75

59:                                               ; preds = %53
  %60 = call i64 @strtoll(ptr noundef %55, ptr noundef nonnull %3, i32 noundef 10)
  %61 = load i64, ptr %48, align 8, !tbaa !101
  %62 = icmp eq i64 %61, 0
  br i1 %62, label %63, label %75

63:                                               ; preds = %59
  %64 = load i8, ptr %55, align 1, !tbaa !21
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %74, label %66

66:                                               ; preds = %63
  %67 = load ptr, ptr %3, align 8, !tbaa !19
  %68 = load i8, ptr %67, align 1, !tbaa !21
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %70, label %74

70:                                               ; preds = %66
  %71 = tail call ptr @_errno() #41
  %72 = load i32, ptr %71, align 4, !tbaa !10
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %75, label %74

74:                                               ; preds = %70, %66, %63
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.167) #51
  unreachable

75:                                               ; preds = %53, %70, %59
  %76 = phi i64 [ %60, %59 ], [ %60, %70 ], [ 0, %53 ]
  %77 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %77, label %79, label %78

78:                                               ; preds = %75
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

79:                                               ; preds = %75
  %80 = load i64, ptr %48, align 8, !tbaa !101
  %81 = icmp eq i64 %80, 0
  %82 = ptrtoint ptr %55 to i64
  %83 = select i1 %81, i64 %76, i64 %82
  %84 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %43)
  %85 = tail call ptr @rt_map_place(ptr noundef nonnull %41, i64 noundef %83)
  store i64 %84, ptr %85, align 8, !tbaa !22
  store ptr %45, ptr %44, align 8, !tbaa !201
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  %86 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %86, label %53, label %87, !llvm.loop !205

87:                                               ; preds = %79, %49
  %88 = ptrtoint ptr %41 to i64
  br label %230

89:                                               ; preds = %7
  %90 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.155)
  br i1 %90, label %91, label %97

91:                                               ; preds = %89
  %92 = icmp eq i8 %4, 34
  br i1 %92, label %94, label %93

93:                                               ; preds = %91
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.168) #51
  unreachable

94:                                               ; preds = %91
  %95 = tail call fastcc ptr @json_text(ptr noundef %0)
  %96 = ptrtoint ptr %95 to i64
  br label %230

97:                                               ; preds = %89
  %98 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.157)
  br i1 %98, label %99, label %104

99:                                               ; preds = %97
  %100 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.137)
  br i1 %100, label %230, label %101

101:                                              ; preds = %99
  %102 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.138)
  br i1 %102, label %230, label %103

103:                                              ; preds = %101
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.169) #51
  unreachable

104:                                              ; preds = %97
  %105 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.156)
  br i1 %105, label %108, label %106

106:                                              ; preds = %104
  %107 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.158)
  br i1 %107, label %108, label %131

108:                                              ; preds = %106, %104
  %109 = icmp ne i8 %4, 45
  %110 = add i8 %4, -58
  %111 = icmp ult i8 %110, -10
  %112 = and i1 %109, %111
  br i1 %112, label %113, label %115

113:                                              ; preds = %108
  %114 = select i1 %105, ptr @.str.170, ptr @.str.171
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %114) #51
  unreachable

115:                                              ; preds = %108
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %117 = load ptr, ptr %116, align 8, !tbaa !200
  %118 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  %119 = tail call ptr @_errno() #41
  store i32 0, ptr %119, align 4, !tbaa !10
  br i1 %105, label %120, label %128

120:                                              ; preds = %115
  %121 = tail call i64 @strtoll(ptr noundef captures(none) %117, ptr noundef null, i32 noundef 10)
  br i1 %118, label %122, label %126

122:                                              ; preds = %120
  %123 = tail call ptr @_errno() #41
  %124 = load i32, ptr %123, align 4, !tbaa !10
  %125 = icmp eq i32 %124, 0
  br i1 %125, label %230, label %126

126:                                              ; preds = %122, %120
  %127 = phi ptr [ @.str.172, %122 ], [ @.str.170, %120 ]
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %127) #51
  unreachable

128:                                              ; preds = %115
  %129 = tail call double @strtod(ptr noundef captures(none) %117, ptr noundef null) #41
  %130 = bitcast double %129 to i64
  br label %230

131:                                              ; preds = %106
  %132 = tail call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @.str.164)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 %132
  %134 = load i8, ptr %133, align 1, !tbaa !21
  %135 = icmp eq i8 %134, 63
  br i1 %135, label %136, label %138

136:                                              ; preds = %131
  %137 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.159)
  br i1 %137, label %230, label %138

138:                                              ; preds = %136, %131
  %139 = tail call fastcc ptr @find_shape(ptr noundef nonnull %1)
  %140 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 123)
  br i1 %140, label %144, label %141

141:                                              ; preds = %138
  %142 = load ptr, ptr %139, align 8, !tbaa !206
  %143 = tail call ptr @rt_join(ptr noundef nonnull @.str.179, ptr noundef %142)
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef %143) #51
  unreachable

144:                                              ; preds = %138
  %145 = getelementptr inbounds nuw i8, ptr %139, i64 8
  %146 = load i64, ptr %145, align 8, !tbaa !193
  %147 = icmp eq i64 %146, 0
  %148 = shl i64 %146, 3
  %149 = select i1 %147, i64 8, i64 %148
  %150 = tail call fastcc ptr @rt_alloc(i64 noundef %149, i1 noundef zeroext true)
  %151 = load i64, ptr %145, align 8, !tbaa !193
  %152 = add i64 %151, 1
  %153 = tail call fastcc ptr @rt_alloc(i64 noundef %152, i1 noundef zeroext false)
  %154 = load i64, ptr %145, align 8, !tbaa !193
  %155 = add i64 %154, 1
  tail call void @llvm.memset.p0.i64(ptr align 1 %153, i8 0, i64 %155, i1 false)
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %157 = load ptr, ptr %156, align 8, !tbaa !201
  tail call fastcc void @json_enter(ptr noundef nonnull %0)
  %158 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %158, label %161, label %159

159:                                              ; preds = %144
  %160 = getelementptr inbounds nuw i8, ptr %139, i64 16
  br label %165

161:                                              ; preds = %144
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %163 = load i32, ptr %162, align 4, !tbaa !203
  %164 = add nsw i32 %163, -1
  store i32 %164, ptr %162, align 4, !tbaa !203
  br label %200

165:                                              ; preds = %159, %198
  %166 = tail call fastcc i8 @json_next(ptr noundef nonnull %0)
  %167 = tail call fastcc ptr @json_text(ptr noundef nonnull %0)
  %168 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 58)
  br i1 %168, label %169, label %172

169:                                              ; preds = %165
  %170 = load i64, ptr %145, align 8, !tbaa !193
  %171 = tail call i64 @llvm.smax.i64(i64 %170, i64 0)
  br label %173

172:                                              ; preds = %165
  tail call fastcc void @json_broken(ptr noundef nonnull %0) #51
  unreachable

173:                                              ; preds = %169, %182
  %174 = phi i64 [ %183, %182 ], [ 0, %169 ]
  %175 = icmp eq i64 %174, %171
  br i1 %175, label %184, label %176

176:                                              ; preds = %173
  %177 = load ptr, ptr %160, align 8, !tbaa !195
  %178 = getelementptr inbounds nuw %struct.Field, ptr %177, i64 %174
  %179 = load ptr, ptr %178, align 8, !tbaa !183
  %180 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %179, ptr noundef nonnull dereferenceable(1) %167) #41
  %181 = icmp eq i32 %180, 0
  br i1 %181, label %184, label %182

182:                                              ; preds = %176
  %183 = add nuw i64 %174, 1
  br label %173, !llvm.loop !207

184:                                              ; preds = %176, %173
  %185 = phi i64 [ %174, %176 ], [ %171, %173 ]
  %186 = icmp eq i64 %185, %170
  br i1 %186, label %187, label %188

187:                                              ; preds = %184
  tail call fastcc void @json_skip(ptr noundef nonnull %0)
  br label %198

188:                                              ; preds = %184
  %189 = tail call fastcc zeroext i1 @json_word(ptr noundef nonnull %0, ptr noundef nonnull @.str.159)
  br i1 %189, label %198, label %190

190:                                              ; preds = %188
  store ptr %167, ptr %156, align 8, !tbaa !201
  %191 = load ptr, ptr %160, align 8, !tbaa !195
  %192 = getelementptr inbounds nuw %struct.Field, ptr %191, i64 %185
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 8
  %194 = load ptr, ptr %193, align 8, !tbaa !185
  %195 = tail call fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %194)
  %196 = getelementptr inbounds nuw i64, ptr %150, i64 %185
  store i64 %195, ptr %196, align 8, !tbaa !22
  %197 = getelementptr inbounds nuw i8, ptr %153, i64 %185
  store i8 1, ptr %197, align 1, !tbaa !32
  br label %198

198:                                              ; preds = %190, %188, %187
  store ptr %157, ptr %156, align 8, !tbaa !201
  %199 = tail call fastcc zeroext i1 @json_more(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %199, label %165, label %200, !llvm.loop !208

200:                                              ; preds = %198, %161
  %201 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %202 = ptrtoint ptr %139 to i64
  br label %203

203:                                              ; preds = %226, %200
  %204 = phi i64 [ 0, %200 ], [ %227, %226 ]
  %205 = load i64, ptr %145, align 8, !tbaa !193
  %206 = icmp slt i64 %204, %205
  br i1 %206, label %207, label %228

207:                                              ; preds = %203
  %208 = getelementptr inbounds nuw i8, ptr %153, i64 %204
  %209 = load i8, ptr %208, align 1, !tbaa !32, !range !209, !noundef !210
  %210 = trunc nuw i8 %209 to i1
  br i1 %210, label %226, label %211

211:                                              ; preds = %207
  %212 = load ptr, ptr %201, align 8, !tbaa !195
  %213 = getelementptr inbounds nuw %struct.Field, ptr %212, i64 %204
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 16
  %215 = load i8, ptr %214, align 8, !tbaa !186, !range !209, !noundef !210
  %216 = trunc nuw i8 %215 to i1
  br i1 %216, label %219, label %217

217:                                              ; preds = %211
  %218 = load ptr, ptr %213, align 8, !tbaa !183
  store ptr %218, ptr %156, align 8, !tbaa !201
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull @.str.180) #51
  unreachable

219:                                              ; preds = %211
  %220 = load ptr, ptr @set_default, align 8, !tbaa !176
  %221 = load ptr, ptr @shapes, align 8, !tbaa !177
  %222 = ptrtoint ptr %221 to i64
  %223 = sub i64 %202, %222
  %224 = sdiv exact i64 %223, 24
  %225 = getelementptr inbounds nuw i64, ptr %150, i64 %204
  tail call void %220(i64 noundef %224, i64 noundef %204, ptr noundef %225) #41
  br label %226

226:                                              ; preds = %219, %207
  %227 = add nuw nsw i64 %204, 1
  br label %203, !llvm.loop !211

228:                                              ; preds = %203
  %229 = ptrtoint ptr %150 to i64
  br label %230

230:                                              ; preds = %136, %128, %122, %101, %99, %228, %94, %87, %32
  %231 = phi i64 [ %33, %32 ], [ %88, %87 ], [ %96, %94 ], [ %229, %228 ], [ 1, %99 ], [ 0, %101 ], [ %121, %122 ], [ %130, %128 ], [ 0, %136 ]
  ret i64 %231
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i8 14, 9) i8 @json_next(ptr noundef nonnull captures(none) %0) unnamed_addr #33 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !200
  br label %4

4:                                                ; preds = %7, %1
  %5 = phi ptr [ %8, %7 ], [ %3, %1 ]
  %6 = load i8, ptr %5, align 1, !tbaa !21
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
  store ptr %8, ptr %2, align 8, !tbaa !200
  br label %4, !llvm.loop !212

9:                                                ; preds = %4
  ret i8 %6
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_broken(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #34 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr @.str.8, ptr %2, align 8, !tbaa !201
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !200
  %5 = load i8, ptr %4, align 1, !tbaa !21
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.181) #51
  unreachable

8:                                                ; preds = %1
  %9 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef 1)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.182, ptr noundef %9)
  %11 = tail call ptr @rt_join(ptr noundef %10, ptr noundef nonnull @.str.8)
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef %11) #51
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca ptr, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca %struct.Buffer, align 8
  %7 = load ptr, ptr @sql_errmsg, align 8, !tbaa !176
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %31

9:                                                ; preds = %3
  %10 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.183, ptr noundef null, i32 noundef 2048) #41
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @rt_fail(ptr noundef nonnull @.str.184, i32 noundef %2) #51
  unreachable

13:                                               ; preds = %9
  %14 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.185) #41
  store ptr %14, ptr @sql_open_v2, align 8, !tbaa !176
  %15 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.186) #41
  store ptr %15, ptr @sql_exec, align 8, !tbaa !176
  %16 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.187) #41
  store ptr %16, ptr @sql_prepare_v2, align 8, !tbaa !176
  %17 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.188) #41
  store ptr %17, ptr @sql_bind_int64, align 8, !tbaa !176
  %18 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.189) #41
  store ptr %18, ptr @sql_bind_double, align 8, !tbaa !176
  %19 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.190) #41
  store ptr %19, ptr @sql_bind_text, align 8, !tbaa !176
  %20 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.191) #41
  store ptr %20, ptr @sql_bind_parameter_count, align 8, !tbaa !176
  %21 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.192) #41
  store ptr %21, ptr @sql_step, align 8, !tbaa !176
  %22 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.193) #41
  store ptr %22, ptr @sql_finalize, align 8, !tbaa !176
  %23 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.194) #41
  store ptr %23, ptr @sql_changes, align 8, !tbaa !176
  %24 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.195) #41
  store ptr %24, ptr @sql_busy_timeout, align 8, !tbaa !176
  %25 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.196) #41
  store ptr %25, ptr @sql_column_type, align 8, !tbaa !176
  %26 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.197) #41
  store ptr %26, ptr @sql_column_int64, align 8, !tbaa !176
  %27 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.198) #41
  store ptr %27, ptr @sql_column_double, align 8, !tbaa !176
  %28 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.199) #41
  store ptr %28, ptr @sql_column_text, align 8, !tbaa !176
  %29 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.200) #41
  store ptr %29, ptr @sql_last_insert_rowid, align 8, !tbaa !176
  %30 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.201) #41
  store ptr %30, ptr @sql_errmsg, align 8, !tbaa !176
  br label %31

31:                                               ; preds = %3, %13
  %32 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(9) @.str.36) #41
  %33 = freeze i32 %32
  %34 = icmp eq i32 %33, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  store ptr null, ptr %4, align 8, !tbaa !176
  br i1 %34, label %57, label %35

35:                                               ; preds = %31, %47
  %36 = phi ptr [ %49, %47 ], [ null, %31 ]
  %37 = phi ptr [ %40, %47 ], [ @tables, %31 ]
  br label %38

38:                                               ; preds = %35, %42
  %39 = phi ptr [ %40, %42 ], [ %37, %35 ]
  %40 = load ptr, ptr %39, align 8, !tbaa !213
  %41 = icmp eq ptr %40, null
  br i1 %41, label %55, label %42

42:                                               ; preds = %38
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %44 = load ptr, ptr %43, align 8, !tbaa !215
  %45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %44, ptr noundef nonnull dereferenceable(1) %0) #41
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %38, !llvm.loop !217

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !218
  store ptr %49, ptr %4, align 8, !tbaa !176
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 24
  %51 = load ptr, ptr %50, align 8, !tbaa !219
  %52 = load ptr, ptr %51, align 8, !tbaa !206
  %53 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %52, ptr noundef nonnull dereferenceable(1) %1) #41
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %178, label %35, !llvm.loop !217

55:                                               ; preds = %38
  %56 = icmp eq ptr %36, null
  br i1 %56, label %57, label %73

57:                                               ; preds = %31, %55
  %58 = load ptr, ptr @sql_open_v2, align 8, !tbaa !176
  %59 = call i32 %58(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef 6, ptr noundef null) #41
  %60 = icmp eq i32 %59, 0
  br i1 %60, label %69, label %61

61:                                               ; preds = %57
  %62 = call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef nonnull %0)
  %63 = load ptr, ptr @sql_errmsg, align 8, !tbaa !176
  %64 = load ptr, ptr %4, align 8, !tbaa !176
  %65 = call ptr %63(ptr noundef %64) #41
  %66 = call ptr @rt_copy(ptr noundef %65)
  %67 = call ptr @rt_join(ptr noundef nonnull @.str.4, ptr noundef %66)
  %68 = call ptr @rt_join(ptr noundef %62, ptr noundef %67)
  call void @rt_fail(ptr noundef %68, i32 noundef %2) #51
  unreachable

69:                                               ; preds = %57
  %70 = load ptr, ptr @sql_busy_timeout, align 8, !tbaa !176
  %71 = load ptr, ptr %4, align 8, !tbaa !176
  %72 = call i32 %70(ptr noundef %71, i32 noundef 5000) #41
  br label %73

73:                                               ; preds = %69, %55
  %74 = call fastcc ptr @find_shape(ptr noundef %1)
  %75 = call dereferenceable_or_null(48) ptr @calloc(i64 noundef 1, i64 noundef 48) #56
  %76 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #41
  %77 = add i64 %76, 1
  %78 = call ptr @malloc(i64 noundef %77) #54
  %79 = icmp ne ptr %75, null
  %80 = icmp ne ptr %78, null
  %81 = and i1 %79, %80
  br i1 %81, label %83, label %82

82:                                               ; preds = %73
  call fastcc void @out_of_memory() #51
  unreachable

83:                                               ; preds = %73
  %84 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %0) #41
  %85 = load ptr, ptr @tables, align 8, !tbaa !213
  %86 = load ptr, ptr %4, align 8, !tbaa !176
  store ptr %85, ptr %75, align 8, !tbaa !213
  %87 = getelementptr inbounds nuw i8, ptr %75, i64 8
  store ptr %78, ptr %87, align 8, !tbaa !19
  %88 = getelementptr inbounds nuw i8, ptr %75, i64 16
  store ptr %86, ptr %88, align 8, !tbaa !176
  %89 = getelementptr inbounds nuw i8, ptr %75, i64 24
  store ptr %74, ptr %89, align 8, !tbaa !177
  %90 = getelementptr inbounds nuw i8, ptr %75, i64 32
  %91 = getelementptr inbounds nuw i8, ptr %75, i64 40
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.38)
  %92 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %92)
  %93 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %94 = getelementptr inbounds nuw i8, ptr %74, i64 16
  br label %95

95:                                               ; preds = %137, %83
  %96 = phi i64 [ 0, %83 ], [ %140, %137 ]
  %97 = load i64, ptr %93, align 8, !tbaa !193
  %98 = icmp slt i64 %96, %97
  br i1 %98, label %108, label %99

99:                                               ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.43)
  %100 = load ptr, ptr %6, align 8, !tbaa !188
  store ptr %100, ptr %91, align 8, !tbaa !220
  %101 = load ptr, ptr %4, align 8, !tbaa !176
  %102 = call fastcc ptr @take_text(ptr noundef %5)
  call fastcc void @run_sql(ptr noundef %101, ptr noundef %102, i32 noundef %2)
  %103 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %104 = call fastcc ptr @quoted(ptr noundef %1)
  %105 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef %104)
  %106 = call ptr @rt_join(ptr noundef %105, ptr noundef nonnull @.str.43)
  %107 = call fastcc ptr @prepare(ptr noundef nonnull %75, ptr noundef %106, ptr noundef nonnull @.str.45, i32 noundef %2)
  br label %141

108:                                              ; preds = %95
  %109 = load ptr, ptr %94, align 8, !tbaa !195
  %110 = getelementptr inbounds nuw %struct.Field, ptr %109, i64 %96
  %111 = load ptr, ptr %110, align 8, !tbaa !183
  %112 = call fastcc ptr @quoted(ptr noundef %111)
  %113 = load ptr, ptr %94, align 8, !tbaa !195
  %114 = getelementptr inbounds nuw %struct.Field, ptr %113, i64 %96
  %115 = load ptr, ptr %114, align 8, !tbaa !183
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
  store i64 %96, ptr %90, align 8, !tbaa !221
  br label %127

127:                                              ; preds = %118, %108, %126, %122
  %128 = phi i1 [ false, %122 ], [ true, %126 ], [ false, %108 ], [ false, %118 ]
  %129 = icmp eq i64 %96, 0
  %130 = select i1 %129, ptr @.str.41, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %130)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %112)
  br i1 %128, label %137, label %131

131:                                              ; preds = %127
  %132 = load ptr, ptr %94, align 8, !tbaa !195
  %133 = getelementptr inbounds nuw %struct.Field, ptr %132, i64 %96
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 8
  %135 = load ptr, ptr %134, align 8, !tbaa !185
  %136 = call fastcc ptr @column_type(ptr noundef %135)
  br label %137

137:                                              ; preds = %127, %131
  %138 = phi ptr [ %136, %131 ], [ @.str.42, %127 ]
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %138)
  %139 = select i1 %129, ptr @.str.8, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %139)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %112)
  %140 = add nuw nsw i64 %96, 1
  br label %95, !llvm.loop !222

141:                                              ; preds = %143, %99
  %142 = call fastcc zeroext i1 @step(ptr noundef nonnull %75, ptr noundef %107, i32 noundef %2)
  br i1 %142, label %143, label %148

143:                                              ; preds = %141
  %144 = load ptr, ptr @sql_column_text, align 8, !tbaa !176
  %145 = call ptr %144(ptr noundef %107, i32 noundef 1) #41
  %146 = call ptr @rt_copy(ptr noundef %145)
  %147 = ptrtoint ptr %146 to i64
  call void @rt_list_add(ptr noundef %103, i64 noundef %147)
  br label %141, !llvm.loop !223

148:                                              ; preds = %141, %176
  %149 = phi i64 [ %177, %176 ], [ 0, %141 ]
  %150 = load i64, ptr %93, align 8, !tbaa !193
  %151 = icmp slt i64 %149, %150
  br i1 %151, label %153, label %152

152:                                              ; preds = %148
  store ptr %75, ptr @tables, align 8, !tbaa !213
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  br label %178

153:                                              ; preds = %148
  %154 = load ptr, ptr %94, align 8, !tbaa !195
  %155 = getelementptr inbounds nuw %struct.Field, ptr %154, i64 %149
  %156 = load ptr, ptr %155, align 8, !tbaa !183
  %157 = ptrtoint ptr %156 to i64
  %158 = call i64 @rt_list_find(ptr noundef %103, i64 noundef %157, i64 noundef 2)
  %159 = icmp sgt i64 %158, -1
  br i1 %159, label %176, label %160

160:                                              ; preds = %153
  %161 = call fastcc ptr @quoted(ptr noundef %1)
  %162 = call ptr @rt_join(ptr noundef nonnull @.str.46, ptr noundef %161)
  %163 = call ptr @rt_join(ptr noundef %162, ptr noundef nonnull @.str.47)
  %164 = load ptr, ptr %4, align 8, !tbaa !176
  %165 = load ptr, ptr %94, align 8, !tbaa !195
  %166 = getelementptr inbounds nuw %struct.Field, ptr %165, i64 %149
  %167 = load ptr, ptr %166, align 8, !tbaa !183
  %168 = call fastcc ptr @quoted(ptr noundef %167)
  %169 = call ptr @rt_join(ptr noundef %163, ptr noundef %168)
  %170 = load ptr, ptr %94, align 8, !tbaa !195
  %171 = getelementptr inbounds nuw %struct.Field, ptr %170, i64 %149
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %173 = load ptr, ptr %172, align 8, !tbaa !185
  %174 = call fastcc ptr @column_type(ptr noundef %173)
  %175 = call ptr @rt_join(ptr noundef %169, ptr noundef nonnull %174)
  call fastcc void @run_sql(ptr noundef %164, ptr noundef %175, i32 noundef %2)
  br label %176

176:                                              ; preds = %153, %160
  %177 = add nuw nsw i64 %149, 1
  br label %148, !llvm.loop !224

178:                                              ; preds = %47, %152
  %179 = phi ptr [ %75, %152 ], [ %40, %47 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret ptr %179
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @find_shape(ptr noundef readonly captures(none) %0) unnamed_addr #35 {
  %2 = load i64, ptr @shape_count, align 8, !tbaa !22
  %3 = load ptr, ptr @shapes, align 8
  %4 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  br label %5

5:                                                ; preds = %8, %1
  %6 = phi i64 [ 0, %1 ], [ %12, %8 ]
  %7 = icmp eq i64 %6, %4
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw %struct.Shape, ptr %3, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !206
  %11 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef %10)
  %12 = add nuw i64 %6, 1
  br i1 %11, label %13, label %5, !llvm.loop !225

13:                                               ; preds = %5, %8
  %14 = phi ptr [ %9, %8 ], [ null, %5 ]
  ret ptr %14
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #36

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_text(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #32 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  tail call fastcc void @put(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @quoted(ptr noundef readonly captures(none) %0) unnamed_addr #32 {
  %2 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %3 = tail call ptr @rt_join(ptr noundef %2, ptr noundef nonnull @.str.2)
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc nonnull ptr @column_type(ptr noundef readonly captures(none) %0) unnamed_addr #37 {
  %2 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.155)
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.158)
  %5 = select i1 %4, ptr @.str.203, ptr @.str.204
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @.str.202, %1 ]
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @run_sql(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #32 {
  %4 = load ptr, ptr @sql_exec, align 8, !tbaa !176
  %5 = tail call i32 %4(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null) #41
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  tail call fastcc void @database_problem(ptr noundef %0, ptr noundef nonnull @.str.205, i32 noundef %2) #51
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @prepare(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3) unnamed_addr #32 {
  %5 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  store ptr null, ptr %5, align 8, !tbaa !176
  %6 = load ptr, ptr @sql_prepare_v2, align 8, !tbaa !176
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !218
  %9 = call i32 %6(ptr noundef %8, ptr noundef %1, i32 noundef -1, ptr noundef nonnull %5, ptr noundef null) #41
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8, !tbaa !218
  call fastcc void @database_problem(ptr noundef %12, ptr noundef %2, i32 noundef %3) #51
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8, !tbaa !176
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret ptr %14
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @step(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #32 {
  %4 = load ptr, ptr @sql_step, align 8, !tbaa !176
  %5 = tail call i32 %4(ptr noundef %1) #41
  %6 = icmp eq i32 %5, 100
  br i1 %6, label %21, label %7

7:                                                ; preds = %3
  %8 = icmp eq i32 %5, 101
  br i1 %8, label %18, label %9

9:                                                ; preds = %7
  %10 = load ptr, ptr @sql_errmsg, align 8, !tbaa !176
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !218
  %13 = tail call ptr %10(ptr noundef %12) #41
  %14 = tail call ptr @rt_copy(ptr noundef %13)
  %15 = load ptr, ptr @sql_finalize, align 8, !tbaa !176
  %16 = tail call i32 %15(ptr noundef %1) #41
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.205, ptr noundef %14)
  tail call void @rt_fail(ptr noundef %17, i32 noundef %2) #51
  unreachable

18:                                               ; preds = %7
  %19 = load ptr, ptr @sql_finalize, align 8, !tbaa !176
  %20 = tail call i32 %19(ptr noundef %1) #41
  br label %21

21:                                               ; preds = %3, %18
  ret i1 %6
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_table_where(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #32 {
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.48)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %9 = load ptr, ptr %8, align 8, !tbaa !220
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %9)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.49)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !219
  %12 = load ptr, ptr %11, align 8, !tbaa !206
  %13 = tail call fastcc ptr @quoted(ptr noundef %12)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %13)
  %14 = load i8, ptr %1, align 1, !tbaa !21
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
  %20 = load ptr, ptr @sql_bind_parameter_count, align 8, !tbaa !176
  %21 = tail call i32 %20(ptr noundef %19) #41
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
  %30 = load ptr, ptr @sql_finalize, align 8, !tbaa !176
  %31 = tail call i32 %30(ptr noundef %19) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  %32 = load i64, ptr %2, align 8, !tbaa !75
  %33 = trunc i64 %32 to i32
  %34 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 96, ptr noundef nonnull @.str.53, i32 noundef %21, i32 noundef %33)
  call void @rt_fail(ptr noundef nonnull %7, i32 noundef %4) #51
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
  %45 = load i64, ptr %44, align 8, !tbaa !22
  %46 = trunc nuw i64 %42 to i32
  tail call fastcc void @bind_value(ptr noundef %19, i32 noundef %46, i64 noundef %45, ptr noundef %37)
  %47 = tail call fastcc ptr @after_type(ptr noundef %37)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 1
  br label %35, !llvm.loop !226

49:                                               ; preds = %51, %39
  %50 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %19, i32 noundef %4)
  br i1 %50, label %51, label %54

51:                                               ; preds = %49
  %52 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %19)
  %53 = ptrtoint ptr %52 to i64
  tail call void @rt_list_add(ptr noundef %40, i64 noundef %53)
  br label %49, !llvm.loop !227

54:                                               ; preds = %49
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  ret ptr %40
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @bind_value(ptr noundef %0, i32 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) unnamed_addr #32 {
  %5 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.155)
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = load ptr, ptr @sql_bind_text, align 8, !tbaa !176
  %8 = inttoptr i64 %2 to ptr
  %9 = tail call i32 %7(ptr noundef %0, i32 noundef %1, ptr noundef %8, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #41
  br label %22

10:                                               ; preds = %4
  %11 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.158)
  br i1 %11, label %12, label %16

12:                                               ; preds = %10
  %13 = load ptr, ptr @sql_bind_double, align 8, !tbaa !176
  %14 = bitcast i64 %2 to double
  %15 = tail call i32 %13(ptr noundef %0, i32 noundef %1, double noundef %14) #41
  br label %22

16:                                               ; preds = %10
  %17 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !176
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.157)
  %19 = and i64 %2, 1
  %20 = select i1 %18, i64 %19, i64 %2
  %21 = tail call i32 %17(ptr noundef %0, i32 noundef %1, i64 noundef %20) #41
  br label %22

22:                                               ; preds = %12, %16, %6
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc noundef nonnull ptr @after_type(ptr noundef readonly captures(ret: address, provenance) %0) unnamed_addr #15 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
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
  %16 = load i8, ptr %15, align 1, !tbaa !21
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
define internal fastcc ptr @read_row(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !219
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !193
  %7 = shl i64 %6, 3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = ptrtoint ptr %4 to i64
  br label %11

11:                                               ; preds = %59, %2
  %12 = phi i64 [ %60, %59 ], [ 0, %2 ]
  %13 = load i64, ptr %5, align 8, !tbaa !193
  %14 = icmp sgt i64 %13, %12
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  ret ptr %8

16:                                               ; preds = %11
  %17 = load ptr, ptr %9, align 8, !tbaa !195
  %18 = getelementptr inbounds nuw %struct.Field, ptr %17, i64 %12
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %20 = load ptr, ptr %19, align 8, !tbaa !185
  %21 = load ptr, ptr @sql_column_type, align 8, !tbaa !176
  %22 = trunc nuw nsw i64 %12 to i32
  %23 = tail call i32 %21(ptr noundef %1, i32 noundef %22) #41
  %24 = icmp eq i32 %23, 5
  br i1 %24, label %25, label %42

25:                                               ; preds = %16
  %26 = load ptr, ptr %9, align 8, !tbaa !195
  %27 = getelementptr inbounds nuw %struct.Field, ptr %26, i64 %12
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load i8, ptr %28, align 8, !tbaa !186, !range !209, !noundef !210
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %31, label %38

31:                                               ; preds = %25
  %32 = load ptr, ptr @set_default, align 8, !tbaa !176
  %33 = load ptr, ptr @shapes, align 8, !tbaa !177
  %34 = ptrtoint ptr %33 to i64
  %35 = sub i64 %10, %34
  %36 = sdiv exact i64 %35, 24
  %37 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  tail call void %32(i64 noundef %36, i64 noundef %12, ptr noundef %37) #41
  br label %59

38:                                               ; preds = %25
  %39 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.155)
  br i1 %39, label %40, label %59

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 ptrtoint (ptr @.str.8 to i64), ptr %41, align 8, !tbaa !22
  br label %59

42:                                               ; preds = %16
  %43 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.155)
  br i1 %43, label %44, label %50

44:                                               ; preds = %42
  %45 = load ptr, ptr @sql_column_text, align 8, !tbaa !176
  %46 = tail call ptr %45(ptr noundef %1, i32 noundef %22) #41
  %47 = tail call ptr @rt_copy(ptr noundef %46)
  %48 = ptrtoint ptr %47 to i64
  %49 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %48, ptr %49, align 8, !tbaa !22
  br label %59

50:                                               ; preds = %42
  %51 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.158)
  %52 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  br i1 %51, label %53, label %56

53:                                               ; preds = %50
  %54 = load ptr, ptr @sql_column_double, align 8, !tbaa !176
  %55 = tail call double %54(ptr noundef %1, i32 noundef %22) #41
  store double %55, ptr %52, align 8
  br label %59

56:                                               ; preds = %50
  %57 = load ptr, ptr @sql_column_int64, align 8, !tbaa !176
  %58 = tail call i64 %57(ptr noundef %1, i32 noundef %22) #41
  store i64 %58, ptr %52, align 8, !tbaa !22
  br label %59

59:                                               ; preds = %44, %56, %53, %31, %40, %38
  %60 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !228
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @no_row(ptr noundef %0, i64 noundef %1, i32 noundef %2) #51
  unreachable

7:                                                ; preds = %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @find_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #32 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load ptr, ptr %4, align 8, !tbaa !220
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.48, ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.49)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load ptr, ptr %8, align 8, !tbaa !219
  %10 = load ptr, ptr %9, align 8, !tbaa !206
  %11 = tail call fastcc ptr @quoted(ptr noundef %10)
  %12 = tail call ptr @rt_join(ptr noundef %11, ptr noundef nonnull @.str.63)
  %13 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %12)
  %14 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %13, ptr noundef nonnull @.str.45, i32 noundef %2)
  %15 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !176
  %16 = tail call i32 %15(ptr noundef %14, i32 noundef 1, i64 noundef %1) #41
  %17 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %14, i32 noundef %2)
  br i1 %17, label %18, label %22

18:                                               ; preds = %3
  %19 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %14)
  %20 = load ptr, ptr @sql_finalize, align 8, !tbaa !176
  %21 = tail call i32 %20(ptr noundef %14) #41
  br label %22

22:                                               ; preds = %3, %18
  %23 = phi ptr [ %19, %18 ], [ null, %3 ]
  ret ptr %23
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #34 {
  store i32 404, ptr @next_status, align 4, !tbaa !10
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !219
  %6 = load ptr, ptr %5, align 8, !tbaa !206
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.206, ptr noundef %6)
  %8 = tail call ptr @rt_int_text(i64 noundef %1)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.207, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %9)
  tail call void @rt_fail(ptr noundef %10, i32 noundef %2) #51
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_has(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp ne ptr %4, null
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_add(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !219
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !221
  %10 = getelementptr inbounds i64, ptr %1, i64 %9
  %11 = load i64, ptr %10, align 8, !tbaa !22
  %12 = icmp eq i64 %11, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.54)
  %13 = load ptr, ptr %7, align 8, !tbaa !206
  %14 = tail call fastcc ptr @quoted(ptr noundef %13)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %14)
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 16
  br label %18

18:                                               ; preds = %38, %3
  %19 = phi i64 [ 0, %3 ], [ %39, %38 ]
  %20 = load i64, ptr %15, align 8, !tbaa !193
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = load i64, ptr %16, align 8, !tbaa !197
  %24 = icmp eq i64 %23, 0
  br i1 %24, label %42, label %40

25:                                               ; preds = %18
  %26 = load i64, ptr %8, align 8, !tbaa !221
  %27 = icmp eq i64 %19, %26
  %28 = select i1 %27, i1 %12, i1 false
  br i1 %28, label %38, label %29

29:                                               ; preds = %25
  %30 = load i64, ptr %16, align 8, !tbaa !197
  %31 = icmp eq i64 %30, 0
  %32 = select i1 %31, ptr @.str.41, ptr @.str.40
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %32)
  %33 = load ptr, ptr %17, align 8, !tbaa !195
  %34 = getelementptr inbounds nuw %struct.Field, ptr %33, i64 %19
  %35 = load ptr, ptr %34, align 8, !tbaa !183
  %36 = tail call fastcc ptr @quoted(ptr noundef %35)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %36)
  %37 = select i1 %31, ptr @.str.56, ptr @.str.55
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %37)
  br label %38

38:                                               ; preds = %25, %29
  %39 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !229

40:                                               ; preds = %22
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.57)
  %41 = load ptr, ptr %5, align 8, !tbaa !188
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %41)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.43)
  br label %44

42:                                               ; preds = %22
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.58)
  %43 = load ptr, ptr %5, align 8, !tbaa !188
  br label %44

44:                                               ; preds = %42, %40
  %45 = phi ptr [ %43, %42 ], [ %41, %40 ]
  tail call void @free(ptr noundef %45)
  %46 = call fastcc ptr @take_text(ptr noundef %4)
  %47 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %46, ptr noundef nonnull @.str.59, i32 noundef %2)
  br label %48

48:                                               ; preds = %67, %44
  %49 = phi i32 [ 1, %44 ], [ %68, %67 ]
  %50 = phi i64 [ 0, %44 ], [ %69, %67 ]
  %51 = load i64, ptr %15, align 8, !tbaa !193
  %52 = icmp slt i64 %50, %51
  br i1 %52, label %55, label %53

53:                                               ; preds = %48
  %54 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %47, i32 noundef %2)
  br i1 %12, label %70, label %77

55:                                               ; preds = %48
  %56 = load i64, ptr %8, align 8, !tbaa !221
  %57 = icmp eq i64 %50, %56
  %58 = select i1 %57, i1 %12, i1 false
  br i1 %58, label %67, label %59

59:                                               ; preds = %55
  %60 = add nsw i32 %49, 1
  %61 = getelementptr inbounds nuw i64, ptr %1, i64 %50
  %62 = load i64, ptr %61, align 8, !tbaa !22
  %63 = load ptr, ptr %17, align 8, !tbaa !195
  %64 = getelementptr inbounds nuw %struct.Field, ptr %63, i64 %50
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %66 = load ptr, ptr %65, align 8, !tbaa !185
  tail call fastcc void @bind_value(ptr noundef %47, i32 noundef %49, i64 noundef %62, ptr noundef %66)
  br label %67

67:                                               ; preds = %59, %55
  %68 = phi i32 [ %49, %55 ], [ %60, %59 ]
  %69 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !230

70:                                               ; preds = %53
  %71 = load ptr, ptr @sql_last_insert_rowid, align 8, !tbaa !176
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !218
  %74 = tail call i64 %71(ptr noundef %73) #41
  %75 = load i64, ptr %8, align 8, !tbaa !221
  %76 = getelementptr inbounds i64, ptr %1, i64 %75
  store i64 %74, ptr %76, align 8, !tbaa !22
  br label %77

77:                                               ; preds = %70, %53
  %78 = load i64, ptr %8, align 8, !tbaa !221
  %79 = getelementptr inbounds i64, ptr %1, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret i64 %80
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_save(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca %struct.Buffer, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load ptr, ptr %5, align 8, !tbaa !219
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.60)
  %7 = load ptr, ptr %6, align 8, !tbaa !206
  %8 = tail call fastcc ptr @quoted(ptr noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %8)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 16
  br label %11

11:                                               ; preds = %18, %3
  %12 = phi i64 [ 0, %3 ], [ %25, %18 ]
  %13 = load i64, ptr %9, align 8, !tbaa !193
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
  %21 = load ptr, ptr %10, align 8, !tbaa !195
  %22 = getelementptr inbounds nuw %struct.Field, ptr %21, i64 %12
  %23 = load ptr, ptr %22, align 8, !tbaa !183
  %24 = tail call fastcc ptr @quoted(ptr noundef %23)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %24)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.62)
  %25 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !231

26:                                               ; preds = %45, %15
  %27 = phi i64 [ %46, %45 ], [ 0, %15 ]
  %28 = load i64, ptr %9, align 8, !tbaa !193
  %29 = icmp sgt i64 %28, %27
  br i1 %29, label %45, label %30

30:                                               ; preds = %26
  %31 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !176
  %32 = trunc i64 %28 to i32
  %33 = add nsw i32 %32, 1
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %35 = load i64, ptr %34, align 8, !tbaa !221
  %36 = getelementptr inbounds i64, ptr %1, i64 %35
  %37 = load i64, ptr %36, align 8, !tbaa !22
  %38 = tail call i32 %31(ptr noundef %17, i32 noundef %33, i64 noundef %37) #41
  %39 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %17, i32 noundef %2)
  %40 = load ptr, ptr @sql_changes, align 8, !tbaa !176
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %42 = load ptr, ptr %41, align 8, !tbaa !218
  %43 = tail call i32 %40(ptr noundef %42) #41
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %54, label %58

45:                                               ; preds = %26
  %46 = add nuw nsw i64 %27, 1
  %47 = getelementptr inbounds nuw i64, ptr %1, i64 %27
  %48 = load i64, ptr %47, align 8, !tbaa !22
  %49 = load ptr, ptr %10, align 8, !tbaa !195
  %50 = getelementptr inbounds nuw %struct.Field, ptr %49, i64 %27
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %52 = load ptr, ptr %51, align 8, !tbaa !185
  %53 = trunc nuw i64 %46 to i32
  tail call fastcc void @bind_value(ptr noundef %17, i32 noundef %53, i64 noundef %48, ptr noundef %52)
  br label %26, !llvm.loop !232

54:                                               ; preds = %30
  %55 = load i64, ptr %34, align 8, !tbaa !221
  %56 = getelementptr inbounds i64, ptr %1, i64 %55
  %57 = load i64, ptr %56, align 8, !tbaa !22
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %57, i32 noundef %2) #51
  unreachable

58:                                               ; preds = %30
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_remove(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !219
  %6 = load ptr, ptr %5, align 8, !tbaa !206
  %7 = tail call fastcc ptr @quoted(ptr noundef %6)
  %8 = tail call ptr @rt_join(ptr noundef nonnull @.str.65, ptr noundef %7)
  %9 = tail call ptr @rt_join(ptr noundef %8, ptr noundef nonnull @.str.63)
  %10 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %9, ptr noundef nonnull @.str.66, i32 noundef %2)
  %11 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !176
  %12 = tail call i32 %11(ptr noundef %10, i32 noundef 1, i64 noundef %1) #41
  %13 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %10, i32 noundef %2)
  %14 = load ptr, ptr @sql_changes, align 8, !tbaa !176
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !218
  %17 = tail call i32 %14(ptr noundef %16) #41
  %18 = icmp sgt i32 %17, 0
  %19 = zext i1 %18 to i64
  ret i64 %19
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_count(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !219
  %5 = load ptr, ptr %4, align 8, !tbaa !206
  %6 = tail call fastcc ptr @quoted(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.67, ptr noundef %6)
  %8 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %7, ptr noundef nonnull @.str.45, i32 noundef %1)
  %9 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %8, i32 noundef %1)
  %10 = load ptr, ptr @sql_column_int64, align 8, !tbaa !176
  %11 = tail call i64 %10(ptr noundef %8, i32 noundef 0) #41
  %12 = load ptr, ptr @sql_finalize, align 8, !tbaa !176
  %13 = tail call i32 %12(ptr noundef %8) #41
  ret i64 %11
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !218
  tail call fastcc void @run_sql(ptr noundef %4, ptr noundef nonnull @.str.68, i32 noundef %1)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_keep(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !218
  tail call fastcc void @run_sql(ptr noundef %4, ptr noundef nonnull @.str.69, i32 noundef %1)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_undo(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #32 {
  %3 = load ptr, ptr @problem, align 8, !tbaa !19
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !218
  tail call fastcc void @run_sql(ptr noundef %5, ptr noundef nonnull @.str.70, i32 noundef %1)
  store ptr %3, ptr @problem, align 8, !tbaa !19
  ret void
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_again() local_unnamed_addr #34 {
  %1 = load i32, ptr @problem_status, align 4, !tbaa !10
  store i32 %1, ptr @next_status, align 4, !tbaa !10
  %2 = load ptr, ptr @problem, align 8, !tbaa !19
  %3 = load i32, ptr @problem_line, align 4, !tbaa !10
  tail call void @rt_fail(ptr noundef %2, i32 noundef %3) #51
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_send(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #32 {
  %6 = alloca [261 x i16], align 16
  %7 = alloca [1104 x i8], align 16
  %8 = alloca %struct.Buffer, align 8
  %9 = alloca [260 x i16], align 16
  %10 = alloca [1040 x i8], align 16
  %11 = alloca [18 x ptr], align 16
  %12 = alloca [5 x ptr], align 16
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(9) @.str.71, i64 noundef 8) #41
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %18, label %15

15:                                               ; preds = %5
  %16 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.72, i64 noundef 7) #41
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %18, label %21

18:                                               ; preds = %15, %5
  %19 = tail call ptr @strpbrk(ptr noundef nonnull %1, ptr noundef nonnull @.str.73) #41
  %20 = icmp eq ptr %19, null
  br i1 %20, label %24, label %21

21:                                               ; preds = %18, %15
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %1)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.74)
  tail call void @rt_fail(ptr noundef %23, i32 noundef %4) #51
  unreachable

24:                                               ; preds = %18
  %25 = tail call fastcc zeroext i1 @is_token(ptr noundef %0)
  br i1 %25, label %27, label %26

26:                                               ; preds = %24
  tail call void @rt_fail(ptr noundef nonnull @.str.75, i32 noundef %4) #51
  unreachable

27:                                               ; preds = %24
  tail call fastcc void @check_headers(ptr noundef %3, i32 noundef %4)
  %28 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.76) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 24
  br label %30

30:                                               ; preds = %39, %27
  %31 = phi i64 [ -1, %27 ], [ %33, %39 ]
  %32 = add nsw i64 %31, 1
  %33 = tail call i64 @rt_map_next(ptr noundef %3, i64 noundef %32)
  %34 = icmp sgt i64 %33, -1
  br i1 %34, label %39, label %35

35:                                               ; preds = %30
  %36 = icmp eq i32 %28, 0
  %37 = load i8, ptr %2, align 1, !tbaa !21
  %38 = icmp eq i8 %37, 0
  br i1 %38, label %56, label %49

39:                                               ; preds = %30
  %40 = load ptr, ptr %29, align 8, !tbaa !110
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %33
  %42 = load i64, ptr %41, align 8, !tbaa !113
  %43 = inttoptr i64 %42 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %43)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.4)
  %44 = load ptr, ptr %29, align 8, !tbaa !110
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %33
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !121
  %48 = inttoptr i64 %47 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %48)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.5)
  br label %30, !llvm.loop !233

49:                                               ; preds = %35
  %50 = tail call fastcc zeroext i1 @has_header(ptr noundef %3)
  br i1 %50, label %56, label %51

51:                                               ; preds = %49
  %52 = load i8, ptr %2, align 1, !tbaa !21
  %53 = and i8 %52, -33
  %54 = icmp eq i8 %53, 91
  %55 = select i1 %54, ptr @.str.78, ptr @.str.79
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %55)
  br label %56

56:                                               ; preds = %51, %49, %35
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  %57 = call i32 @GetTempPathW(i32 noundef 261, ptr noundef nonnull %6) #41
  %58 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %6, i32 noundef -1, ptr noundef nonnull %7, i32 noundef 1104, ptr noundef null, ptr noundef null) #41
  %59 = sext i32 %58 to i64
  %60 = getelementptr i8, ptr %7, i64 %59
  %61 = getelementptr i8, ptr %60, i64 -1
  %62 = sub nsw i64 1105, %59
  %63 = call i64 @rt_random_bits()
  %64 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %61, i64 noundef %62, ptr noundef nonnull @.str.210, i64 noundef %63)
  %65 = call fastcc ptr @wide(ptr noundef nonnull %7)
  %66 = call i32 @CreateDirectoryW(ptr noundef %65, ptr noundef null) #41
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %68, label %69

68:                                               ; preds = %56
  call void @rt_fail(ptr noundef nonnull @.str.211, i32 noundef %4) #51
  unreachable

69:                                               ; preds = %56
  %70 = call ptr @rt_copy(ptr noundef nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  %71 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.80)
  %72 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.81)
  %73 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.82)
  %74 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.83)
  %75 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.84)
  %76 = call fastcc zeroext i1 @write_file(ptr noundef %71, ptr noundef nonnull %2)
  br i1 %76, label %77, label %82

77:                                               ; preds = %69
  %78 = call fastcc ptr @take_text(ptr noundef %8)
  %79 = call fastcc zeroext i1 @write_file(ptr noundef %72, ptr noundef %78)
  br i1 %79, label %80, label %82

80:                                               ; preds = %77
  %81 = call fastcc zeroext i1 @write_file(ptr noundef %73, ptr noundef nonnull @.str.8)
  br label %82

82:                                               ; preds = %80, %77, %69
  %83 = phi i1 [ false, %77 ], [ false, %69 ], [ %81, %80 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #41
  %84 = call i32 @GetSystemDirectoryW(ptr noundef nonnull %9, i32 noundef 260) #41
  %85 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %9, i32 noundef -1, ptr noundef nonnull %10, i32 noundef 1040, ptr noundef null, ptr noundef null) #41
  %86 = call ptr @rt_join(ptr noundef nonnull %10, ptr noundef nonnull @.str.86)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #41
  store ptr %86, ptr %11, align 16, !tbaa !19
  %87 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store ptr @.str.87, ptr %87, align 8, !tbaa !19
  %88 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store ptr @.str.88, ptr %88, align 16, !tbaa !19
  %89 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store ptr @.str.89, ptr %89, align 8, !tbaa !19
  %90 = getelementptr inbounds nuw i8, ptr %11, i64 32
  store ptr @.str.90, ptr %90, align 16, !tbaa !19
  %91 = getelementptr inbounds nuw i8, ptr %11, i64 40
  store ptr @.str.91, ptr %91, align 8, !tbaa !19
  %92 = getelementptr inbounds nuw i8, ptr %11, i64 48
  store ptr @.str.92, ptr %92, align 16, !tbaa !19
  %93 = getelementptr inbounds nuw i8, ptr %11, i64 56
  store ptr @.str.93, ptr %93, align 8, !tbaa !19
  %94 = getelementptr inbounds nuw i8, ptr %11, i64 64
  store ptr @.str.94, ptr %94, align 16, !tbaa !19
  %95 = getelementptr inbounds nuw i8, ptr %11, i64 72
  store ptr @.str.93, ptr %95, align 8, !tbaa !19
  %96 = getelementptr inbounds nuw i8, ptr %11, i64 80
  store ptr @.str.95, ptr %96, align 16, !tbaa !19
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 88
  %98 = call ptr @rt_join(ptr noundef nonnull @.str.96, ptr noundef %72)
  store ptr %98, ptr %97, align 8, !tbaa !19
  %99 = getelementptr inbounds nuw i8, ptr %11, i64 96
  store ptr @.str.97, ptr %99, align 16, !tbaa !19
  %100 = getelementptr inbounds nuw i8, ptr %11, i64 104
  store ptr %74, ptr %100, align 8, !tbaa !19
  %101 = getelementptr inbounds nuw i8, ptr %11, i64 112
  store ptr @.str.98, ptr %101, align 16, !tbaa !19
  %102 = getelementptr inbounds nuw i8, ptr %11, i64 120
  store ptr %73, ptr %102, align 8, !tbaa !19
  %103 = getelementptr inbounds nuw i8, ptr %11, i64 128
  store ptr @.str.99, ptr %103, align 16, !tbaa !19
  %104 = getelementptr inbounds nuw i8, ptr %11, i64 136
  store ptr %1, ptr %104, align 8, !tbaa !19
  %105 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %106

106:                                              ; preds = %112, %82
  %107 = phi i64 [ 0, %82 ], [ %116, %112 ]
  %108 = icmp eq i64 %107, 18
  br i1 %108, label %109, label %112

109:                                              ; preds = %106
  %110 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(5) @.str.100) #41
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %123, label %117

112:                                              ; preds = %106
  %113 = getelementptr inbounds nuw ptr, ptr %11, i64 %107
  %114 = load ptr, ptr %113, align 8, !tbaa !19
  %115 = ptrtoint ptr %114 to i64
  call void @rt_list_add(ptr noundef %105, i64 noundef %115)
  %116 = add nuw nsw i64 %107, 1
  br label %106, !llvm.loop !234

117:                                              ; preds = %109
  br i1 %36, label %118, label %121

118:                                              ; preds = %117
  %119 = load i8, ptr %2, align 1, !tbaa !21
  %120 = icmp eq i8 %119, 0
  br i1 %120, label %125, label %121

121:                                              ; preds = %118, %117
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.102 to i64))
  %122 = ptrtoint ptr %0 to i64
  br label %123

123:                                              ; preds = %109, %121
  %124 = phi i64 [ %122, %121 ], [ ptrtoint (ptr @.str.101 to i64), %109 ]
  call void @rt_list_add(ptr noundef %105, i64 noundef %124)
  br i1 %36, label %125, label %126

125:                                              ; preds = %118, %123
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.103 to i64))
  br label %126

126:                                              ; preds = %125, %123
  %127 = load i8, ptr %2, align 1, !tbaa !21
  %128 = icmp eq i8 %127, 0
  br i1 %128, label %132, label %129

129:                                              ; preds = %126
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.104 to i64))
  %130 = call ptr @rt_join(ptr noundef nonnull @.str.96, ptr noundef %71)
  %131 = ptrtoint ptr %130 to i64
  call void @rt_list_add(ptr noundef %105, i64 noundef %131)
  br label %132

132:                                              ; preds = %129, %126
  br i1 %83, label %133, label %135

133:                                              ; preds = %132
  %134 = call fastcc i64 @run_program(ptr noundef %105, ptr noundef nonnull @.str.8, ptr noundef %75)
  br label %135

135:                                              ; preds = %132, %133
  %136 = phi i64 [ %134, %133 ], [ 1, %132 ]
  %137 = call fastcc ptr @read_file(ptr noundef %73)
  %138 = call fastcc ptr @read_file(ptr noundef %74)
  %139 = call fastcc ptr @read_file(ptr noundef %75)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #41
  store ptr %71, ptr %12, align 16, !tbaa !19
  %140 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %72, ptr %140, align 8, !tbaa !19
  %141 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store ptr %73, ptr %141, align 16, !tbaa !19
  %142 = getelementptr inbounds nuw i8, ptr %12, i64 24
  store ptr %74, ptr %142, align 8, !tbaa !19
  %143 = getelementptr inbounds nuw i8, ptr %12, i64 32
  store ptr %75, ptr %143, align 16, !tbaa !19
  br label %144

144:                                              ; preds = %150, %135
  %145 = phi i64 [ %154, %150 ], [ 0, %135 ]
  %146 = icmp eq i64 %145, 5
  br i1 %146, label %147, label %150

147:                                              ; preds = %144
  %148 = call fastcc ptr @wide(ptr noundef %70)
  %149 = call i32 @RemoveDirectoryW(ptr noundef %148) #41
  switch i64 %136, label %156 [
    i64 -1, label %155
    i64 127, label %155
    i64 0, label %171
  ]

150:                                              ; preds = %144
  %151 = getelementptr inbounds nuw ptr, ptr %12, i64 %145
  %152 = load ptr, ptr %151, align 8, !tbaa !19
  %153 = call i64 @rt_delete_file(ptr noundef %152)
  %154 = add nuw nsw i64 %145, 1
  br label %144, !llvm.loop !235

155:                                              ; preds = %147, %147
  call void @rt_fail(ptr noundef nonnull @.str.105, i32 noundef %4) #51
  unreachable

156:                                              ; preds = %147
  %157 = icmp eq ptr %139, null
  br i1 %157, label %160, label %158

158:                                              ; preds = %156
  %159 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %139, ptr noundef nonnull dereferenceable(1) @.str.106) #41
  br label %160

160:                                              ; preds = %156, %158
  %161 = phi ptr [ %159, %158 ], [ null, %156 ]
  %162 = call ptr @rt_join(ptr noundef nonnull @.str.107, ptr noundef nonnull %1)
  %163 = icmp eq ptr %161, null
  br i1 %163, label %167, label %164

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr %161, i64 2
  %166 = call ptr @rt_trim(ptr noundef nonnull %165)
  br label %167

167:                                              ; preds = %160, %164
  %168 = phi ptr [ %166, %164 ], [ @.str.108, %160 ]
  %169 = call ptr @rt_join(ptr noundef nonnull @.str.4, ptr noundef %168)
  %170 = call ptr @rt_join(ptr noundef %162, ptr noundef %169)
  call void @rt_fail(ptr noundef %170, i32 noundef %4) #51
  unreachable

171:                                              ; preds = %147
  %172 = icmp eq ptr %137, null
  br i1 %172, label %173, label %175

173:                                              ; preds = %171
  %174 = call ptr @rt_join(ptr noundef nonnull %1, ptr noundef nonnull @.str.109)
  call void @rt_fail(ptr noundef %174, i32 noundef %4) #51
  unreachable

175:                                              ; preds = %171
  %176 = call fastcc ptr @rt_alloc(i64 noundef 24, i1 noundef zeroext true)
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 8
  store ptr %137, ptr %177, align 8, !tbaa !236
  %178 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %179 = getelementptr inbounds nuw i8, ptr %176, i64 16
  store ptr %178, ptr %179, align 8, !tbaa !239
  %180 = icmp eq ptr %138, null
  %181 = select i1 %180, ptr @.str.8, ptr %138
  br label %182

182:                                              ; preds = %213, %175
  %183 = phi ptr [ %181, %175 ], [ %216, %213 ]
  %184 = load i8, ptr %183, align 1, !tbaa !21
  %185 = icmp eq i8 %184, 0
  br i1 %185, label %186, label %187

186:                                              ; preds = %182
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #41
  ret ptr %176

187:                                              ; preds = %182
  %188 = call i64 @strcspn(ptr noundef nonnull %183, ptr noundef nonnull @.str.110)
  %189 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %183, ptr noundef nonnull dereferenceable(6) @.str.111, i64 noundef 5) #41
  %190 = icmp eq i32 %189, 0
  br i1 %190, label %191, label %196

191:                                              ; preds = %187
  %192 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  store ptr %192, ptr %179, align 8, !tbaa !239
  %193 = call i64 @strcspn(ptr noundef nonnull %183, ptr noundef nonnull @.str.17)
  %194 = getelementptr inbounds nuw i8, ptr %183, i64 %193
  %195 = call i64 @strtoll(ptr noundef nonnull captures(none) %194, ptr noundef null, i32 noundef 10)
  store i64 %195, ptr %176, align 8, !tbaa !240
  br label %213

196:                                              ; preds = %187
  %197 = call ptr @memchr(ptr noundef nonnull %183, i32 noundef 58, i64 noundef %188) #41
  %198 = icmp eq ptr %197, null
  br i1 %198, label %213, label %199

199:                                              ; preds = %196
  %200 = call i64 @strcspn(ptr noundef nonnull %183, ptr noundef nonnull @.str.112)
  %201 = getelementptr inbounds nuw i8, ptr %183, i64 %200
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 1
  %203 = xor i64 %200, -1
  %204 = add i64 %188, %203
  %205 = call fastcc ptr @copy_part(ptr noundef nonnull %202, i64 noundef %204)
  %206 = call ptr @rt_trim(ptr noundef %205)
  %207 = load ptr, ptr %179, align 8, !tbaa !239
  %208 = call fastcc ptr @copy_part(ptr noundef nonnull %183, i64 noundef %200)
  %209 = call ptr @rt_lower(ptr noundef %208)
  %210 = ptrtoint ptr %209 to i64
  %211 = ptrtoint ptr %206 to i64
  %212 = call ptr @rt_map_place(ptr noundef %207, i64 noundef %210)
  store i64 %211, ptr %212, align 8, !tbaa !22
  br label %213

213:                                              ; preds = %196, %199, %191
  %214 = getelementptr inbounds nuw i8, ptr %183, i64 %188
  %215 = call i64 @strspn(ptr noundef nonnull %214, ptr noundef nonnull @.str.110) #41
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 %215
  br label %182, !llvm.loop !241
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc zeroext i1 @is_token(ptr noundef readonly captures(none) %0) unnamed_addr #37 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strspn(ptr noundef nonnull %0, ptr noundef nonnull @.str.208) #41
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !21
  %8 = icmp eq i8 %7, 0
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i1 [ false, %1 ], [ %8, %4 ]
  ret i1 %10
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @check_headers(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #32 {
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
  %15 = tail call fastcc zeroext i1 @is_token(ptr noundef %14)
  br i1 %15, label %16, label %22

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !121
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call ptr @strpbrk(ptr noundef %19, ptr noundef nonnull @.str.110) #41
  %21 = icmp eq ptr %20, null
  br i1 %21, label %4, label %22, !llvm.loop !242

22:                                               ; preds = %16, %10
  %23 = tail call ptr @rt_join(ptr noundef nonnull @.str.209, ptr noundef %14)
  tail call void @rt_fail(ptr noundef %23, i32 noundef %1) #51
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @has_header(ptr noundef readonly captures(none) %0) unnamed_addr #32 {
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
  %14 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(13) @.str.77) #41
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %3, !llvm.loop !243

16:                                               ; preds = %3, %8
  ret i1 %7
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @write_file(ptr noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #32 {
  %3 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.28)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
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

declare dllimport i32 @GetSystemDirectoryW(ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @read_file(ptr noundef %0) unnamed_addr #32 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4096 x i8], align 16
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.23)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %19, label %6

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  br label %7

7:                                                ; preds = %10, %6
  %8 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %7
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %3, i64 noundef %8)
  br label %7, !llvm.loop !244

11:                                               ; preds = %7
  %12 = tail call i32 @fclose(ptr noundef nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !197
  %15 = call fastcc ptr @take_text(ptr noundef %2)
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %15) #41
  %17 = icmp eq i64 %16, %14
  %18 = select i1 %17, ptr %15, ptr null
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  br label %19

19:                                               ; preds = %1, %11
  %20 = phi ptr [ %18, %11 ], [ null, %1 ]
  ret ptr %20
}

declare dllimport i32 @RemoveDirectoryW(ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @memchr(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #12

; Function Attrs: minsize nounwind uwtable
define internal void @rt_open(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #32 {
  %4 = alloca %struct.WSAData, align 8
  %5 = alloca %struct.sockaddr_in, align 4
  %6 = alloca i32, align 4
  %7 = alloca [128 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %8 = call i32 @WSAStartup(i16 noundef 514, ptr noundef nonnull %4) #41
  %9 = add i64 %0, -65536
  %10 = icmp ult i64 %9, -65535
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @rt_fail(ptr noundef nonnull @.str.113, i32 noundef %2) #51
  unreachable

12:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %13, i8 0, i64 12, i1 false)
  store i16 2, ptr %5, align 4, !tbaa !245
  %14 = trunc nuw i64 %0 to i16
  %15 = call i16 @htons(i16 noundef %14) #41
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 2
  store i16 %15, ptr %16, align 2, !tbaa !248
  %17 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(10) @.str.114) #41
  %18 = icmp eq i32 %17, 0
  %19 = select i1 %18, ptr @.str.115, ptr %1
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %21 = call i32 @inet_pton(i32 noundef 2, ptr noundef nonnull %19, ptr noundef nonnull %20) #41
  %22 = icmp eq i32 %21, 1
  br i1 %22, label %24, label %23

23:                                               ; preds = %12
  call void @rt_fail(ptr noundef nonnull @.str.116, i32 noundef %2) #51
  unreachable

24:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #41
  store i32 1, ptr %6, align 4, !tbaa !10
  %25 = call i64 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 0) #41
  store i64 %25, ptr @listener, align 8, !tbaa !22
  %26 = call i32 @setsockopt(i64 noundef %25, i32 noundef 65535, i32 noundef -5, ptr noundef nonnull %6, i32 noundef 4) #41
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #41
  %27 = load i64, ptr @listener, align 8, !tbaa !22
  %28 = icmp eq i64 %27, -1
  br i1 %28, label %36, label %29

29:                                               ; preds = %24
  %30 = call i32 @bind(i64 noundef %27, ptr noundef nonnull %5, i32 noundef 16) #41
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = load i64, ptr @listener, align 8, !tbaa !22
  %34 = call i32 @listen(i64 noundef %33, i32 noundef 128) #41
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %32, %29, %24
  %37 = trunc nuw nsw i64 %0 to i32
  %38 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 128, ptr noundef nonnull @.str.117, i32 noundef %37)
  call void @rt_fail(ptr noundef nonnull %7, i32 noundef %2) #51
  unreachable

39:                                               ; preds = %32
  %40 = load i64, ptr @listener, align 8, !tbaa !22
  call fastcc void @never_wait(i64 noundef %40)
  %41 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.119) #41
  %42 = icmp eq i32 %41, 0
  %43 = select i1 %42, ptr @.str.114, ptr %1
  %44 = trunc nuw nsw i64 %0 to i32
  %45 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 128, ptr noundef nonnull @.str.118, ptr noundef nonnull %43, i32 noundef %44)
  %46 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %47 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %46)
  %48 = call ptr @__acrt_iob_func(i32 noundef 1) #41
  %49 = call i32 @fflush(ptr noundef %48)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  ret void
}

declare dllimport i32 @WSAStartup(i16 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i16 @htons(i16 noundef) local_unnamed_addr #9

declare dllimport i32 @inet_pton(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i64 @socket(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @setsockopt(i64 noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @bind(i64 noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @listen(i64 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @never_wait(i64 noundef %0) unnamed_addr #32 {
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  store i32 1, ptr %2, align 4, !tbaa !166
  %3 = call i32 @ioctlsocket(i64 noundef %0, i32 noundef -2147195266, ptr noundef nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_next_request(ptr noundef readonly captures(none) %0) local_unnamed_addr #32 {
  %2 = alloca i32, align 4
  %3 = alloca [16384 x i8], align 16
  %4 = alloca ptr, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %6

6:                                                ; preds = %450, %1
  store ptr null, ptr @asking, align 8, !tbaa !249
  br label %7

7:                                                ; preds = %379, %6
  %8 = phi i32 [ 0, %6 ], [ %380, %379 ]
  %9 = load i32, ptr @connection_count, align 4, !tbaa !10
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %381

11:                                               ; preds = %7
  %12 = load i32, ptr @next_turn, align 4, !tbaa !10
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
  %23 = load i64, ptr %17, align 8, !tbaa !251
  %24 = icmp eq i64 %23, 0
  br i1 %24, label %25, label %379

25:                                               ; preds = %22
  %26 = load i64, ptr %19, align 16, !tbaa !253
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %379, label %28

28:                                               ; preds = %25
  %29 = load i8, ptr %20, align 8, !tbaa !254, !range !209, !noundef !210
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %255, label %31

31:                                               ; preds = %28
  %32 = load ptr, ptr %18, align 8, !tbaa !255
  %33 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %32, ptr noundef nonnull dereferenceable(1) @.str.212) #41
  %34 = icmp eq ptr %33, null
  br i1 %34, label %35, label %42

35:                                               ; preds = %31
  %36 = icmp ugt i64 %26, 65536
  br i1 %36, label %37, label %38

37:                                               ; preds = %35
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 431)
  br label %255

38:                                               ; preds = %35
  %39 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %32) #41
  %40 = icmp eq i64 %39, %26
  br i1 %40, label %255, label %41

41:                                               ; preds = %38
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

42:                                               ; preds = %31
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 4
  %44 = ptrtoint ptr %43 to i64
  %45 = ptrtoint ptr %32 to i64
  %46 = sub i64 %44, %45
  %47 = icmp ugt i64 %46, 65536
  br i1 %47, label %48, label %49

48:                                               ; preds = %42
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 431)
  br label %255

49:                                               ; preds = %42
  %50 = add nsw i64 %46, -2
  %51 = call fastcc ptr @copy_part(ptr noundef nonnull %32, i64 noundef %50)
  %52 = call i64 @strcspn(ptr noundef %51, ptr noundef nonnull @.str.213)
  %53 = icmp eq i64 %52, 0
  br i1 %53, label %58, label %54

54:                                               ; preds = %49
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 %52
  %56 = load i8, ptr %55, align 1, !tbaa !21
  %57 = icmp eq i8 %56, 32
  br i1 %57, label %59, label %58

58:                                               ; preds = %54, %49
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 1
  %61 = call i64 @strcspn(ptr noundef nonnull %60, ptr noundef nonnull @.str.213)
  %62 = load i8, ptr %60, align 1, !tbaa !21
  %63 = icmp eq i8 %62, 47
  br i1 %63, label %64, label %68

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 %61
  %66 = load i8, ptr %65, align 1, !tbaa !21
  %67 = icmp eq i8 %66, 32
  br i1 %67, label %69, label %68

68:                                               ; preds = %64, %59
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

69:                                               ; preds = %64
  %70 = getelementptr inbounds nuw i8, ptr %65, i64 1
  %71 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %70, ptr noundef nonnull dereferenceable(11) @.str.214, i64 noundef 10) #41
  %72 = icmp eq i32 %71, 0
  br i1 %72, label %77, label %73

73:                                               ; preds = %69
  %74 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %70, ptr noundef nonnull dereferenceable(11) @.str.215, i64 noundef 10) #41
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %77, label %76

76:                                               ; preds = %73
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

77:                                               ; preds = %73, %69
  %78 = call fastcc ptr @rt_alloc(i64 noundef 56, i1 noundef zeroext true)
  %79 = call fastcc ptr @copy_part(ptr noundef nonnull %51, i64 noundef %52)
  store ptr %79, ptr %78, align 8, !tbaa !256
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 16
  store ptr @.str.8, ptr %80, align 8, !tbaa !258
  %81 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 24
  store ptr %81, ptr %82, align 8, !tbaa !259
  %83 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %84 = getelementptr inbounds nuw i8, ptr %78, i64 32
  store ptr %83, ptr %84, align 8, !tbaa !260
  %85 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %86 = getelementptr inbounds nuw i8, ptr %78, i64 40
  store ptr %85, ptr %86, align 8, !tbaa !261
  br label %87

87:                                               ; preds = %94, %77
  %88 = phi i64 [ 0, %77 ], [ %95, %94 ]
  %89 = icmp eq i64 %88, %61
  br i1 %89, label %96, label %90

90:                                               ; preds = %87
  %91 = getelementptr inbounds nuw i8, ptr %60, i64 %88
  %92 = load i8, ptr %91, align 1, !tbaa !21
  %93 = icmp eq i8 %92, 63
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = add i64 %88, 1
  br label %87, !llvm.loop !262

96:                                               ; preds = %90, %87
  %97 = phi i64 [ %61, %87 ], [ %88, %90 ]
  %98 = call fastcc ptr @copy_part(ptr noundef nonnull %60, i64 noundef %97)
  %99 = getelementptr inbounds nuw i8, ptr %78, i64 8
  store ptr %98, ptr %99, align 8, !tbaa !263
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
  %110 = load i8, ptr %109, align 1, !tbaa !21
  %111 = icmp eq i8 %110, 38
  br i1 %111, label %114, label %112

112:                                              ; preds = %108
  %113 = add nuw i64 %105, 1
  br label %104, !llvm.loop !264

114:                                              ; preds = %108, %104
  %115 = getelementptr i8, ptr %60, i64 %102
  br label %116

116:                                              ; preds = %123, %114
  %117 = phi i64 [ 0, %114 ], [ %124, %123 ]
  %118 = icmp eq i64 %117, %105
  br i1 %118, label %125, label %119

119:                                              ; preds = %116
  %120 = getelementptr i8, ptr %115, i64 %117
  %121 = load i8, ptr %120, align 1, !tbaa !21
  %122 = icmp eq i8 %121, 61
  br i1 %122, label %125, label %123

123:                                              ; preds = %119
  %124 = add i64 %117, 1
  br label %116, !llvm.loop !265

125:                                              ; preds = %119, %116
  %126 = phi i64 [ %117, %119 ], [ %105, %116 ]
  %127 = icmp ult i64 %126, %105
  %128 = call fastcc ptr @decoded(ptr noundef nonnull %115, i64 noundef %126, i1 noundef zeroext true)
  br i1 %127, label %129, label %135

129:                                              ; preds = %125
  %130 = getelementptr inbounds nuw i8, ptr %115, i64 %126
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %132 = xor i64 %126, -1
  %133 = add i64 %105, %132
  %134 = call fastcc ptr @decoded(ptr noundef nonnull %131, i64 noundef %133, i1 noundef zeroext true)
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
  %143 = load ptr, ptr %84, align 8, !tbaa !260
  %144 = ptrtoint ptr %128 to i64
  %145 = ptrtoint ptr %136 to i64
  %146 = call ptr @rt_map_place(ptr noundef %143, i64 noundef %144)
  store i64 %145, ptr %146, align 8, !tbaa !22
  br label %147

147:                                              ; preds = %142, %140
  %148 = add i64 %102, 1
  %149 = add i64 %148, %105
  br label %101

150:                                              ; preds = %135
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

151:                                              ; preds = %101
  %152 = getelementptr inbounds nuw i8, ptr %65, i64 11
  br label %153

153:                                              ; preds = %212, %151
  %154 = phi i1 [ false, %151 ], [ %213, %212 ]
  %155 = phi i64 [ 0, %151 ], [ %214, %212 ]
  %156 = phi ptr [ %152, %151 ], [ %219, %212 ]
  %157 = load i8, ptr %156, align 1, !tbaa !21
  %158 = icmp eq i8 %157, 0
  br i1 %158, label %220, label %159

159:                                              ; preds = %153
  %160 = call i64 @strcspn(ptr noundef nonnull %156, ptr noundef nonnull @.str.110)
  br label %161

161:                                              ; preds = %168, %159
  %162 = phi i64 [ 0, %159 ], [ %169, %168 ]
  %163 = icmp eq i64 %162, %160
  br i1 %163, label %179, label %164

164:                                              ; preds = %161
  %165 = getelementptr inbounds nuw i8, ptr %156, i64 %162
  %166 = load i8, ptr %165, align 1, !tbaa !21
  %167 = icmp eq i8 %166, 58
  br i1 %167, label %170, label %168

168:                                              ; preds = %164
  %169 = add i64 %162, 1
  br label %161, !llvm.loop !266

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
  br label %255

180:                                              ; preds = %175
  %181 = call fastcc ptr @copy_part(ptr noundef nonnull %156, i64 noundef %162)
  %182 = call ptr @rt_lower(ptr noundef %181)
  %183 = getelementptr inbounds nuw i8, ptr %171, i64 1
  %184 = xor i64 %162, -1
  %185 = add i64 %160, %184
  %186 = call fastcc ptr @copy_part(ptr noundef nonnull %183, i64 noundef %185)
  %187 = call ptr @rt_trim(ptr noundef %186)
  %188 = call fastcc zeroext i1 @is_token(ptr noundef %182)
  br i1 %188, label %190, label %189

189:                                              ; preds = %180
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

190:                                              ; preds = %180
  %191 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %182, ptr noundef nonnull dereferenceable(18) @.str.216) #41
  %192 = icmp eq i32 %191, 0
  br i1 %192, label %193, label %194

193:                                              ; preds = %190
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 501)
  br label %255

194:                                              ; preds = %190
  %195 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %182, ptr noundef nonnull dereferenceable(15) @.str.217) #41
  %196 = icmp eq i32 %195, 0
  br i1 %196, label %197, label %212

197:                                              ; preds = %194
  br i1 %154, label %206, label %198

198:                                              ; preds = %197
  %199 = load i8, ptr %187, align 1, !tbaa !21
  %200 = icmp eq i8 %199, 0
  br i1 %200, label %206, label %201

201:                                              ; preds = %198
  %202 = call i64 @strspn(ptr noundef nonnull %187, ptr noundef nonnull @.str.178) #41
  %203 = getelementptr inbounds nuw i8, ptr %187, i64 %202
  %204 = load i8, ptr %203, align 1, !tbaa !21
  %205 = icmp eq i8 %204, 0
  br i1 %205, label %207, label %206

206:                                              ; preds = %201, %198, %197
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

207:                                              ; preds = %201
  %208 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %187) #41
  %209 = icmp ugt i64 %208, 9
  br i1 %209, label %212, label %210

210:                                              ; preds = %207
  %211 = call i64 @strtoull(ptr noundef nonnull captures(none) %187, ptr noundef null, i32 noundef 10)
  br label %212

212:                                              ; preds = %210, %207, %194
  %213 = phi i1 [ %154, %194 ], [ true, %207 ], [ true, %210 ]
  %214 = phi i64 [ %155, %194 ], [ 10485761, %207 ], [ %211, %210 ]
  %215 = load ptr, ptr %86, align 8, !tbaa !261
  %216 = ptrtoint ptr %182 to i64
  %217 = ptrtoint ptr %187 to i64
  %218 = call ptr @rt_map_place(ptr noundef %215, i64 noundef %216)
  store i64 %217, ptr %218, align 8, !tbaa !22
  %219 = getelementptr i8, ptr %172, i64 2
  br label %153, !llvm.loop !267

220:                                              ; preds = %153
  %221 = icmp ugt i64 %155, 10485760
  br i1 %221, label %222, label %223

222:                                              ; preds = %220
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 413)
  br label %255

223:                                              ; preds = %220
  %224 = load i64, ptr %19, align 16, !tbaa !253
  %225 = add nuw nsw i64 %155, %46
  %226 = icmp ult i64 %224, %225
  br i1 %226, label %227, label %240

227:                                              ; preds = %223
  %228 = load ptr, ptr %86, align 8, !tbaa !261
  %229 = call i64 @rt_map_get_or(ptr noundef %228, i64 noundef ptrtoint (ptr @.str.218 to i64), i64 noundef ptrtoint (ptr @.str.8 to i64))
  %230 = inttoptr i64 %229 to ptr
  %231 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %230, ptr noundef nonnull dereferenceable(13) @.str.219) #41
  %232 = icmp eq i32 %231, 0
  %233 = icmp eq i64 %224, %46
  %234 = and i1 %233, %232
  br i1 %234, label %235, label %255

235:                                              ; preds = %227
  %236 = load i64, ptr %17, align 8, !tbaa !251
  %237 = icmp eq i64 %236, 0
  br i1 %237, label %238, label %258

238:                                              ; preds = %235
  %239 = getelementptr inbounds nuw i8, ptr %16, i64 32
  call fastcc void @put_text(ptr noundef nonnull %239, ptr noundef nonnull @.str.220)
  br label %255

240:                                              ; preds = %223
  %241 = getelementptr inbounds nuw i8, ptr %32, i64 %46
  %242 = call fastcc ptr @copy_part(ptr noundef nonnull %241, i64 noundef %155)
  store ptr %242, ptr %80, align 8, !tbaa !258
  %243 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %242) #41
  %244 = icmp eq i64 %243, %155
  br i1 %244, label %246, label %245

245:                                              ; preds = %240
  call fastcc void @refused(ptr noundef nonnull %16, i32 noundef 400)
  br label %255

246:                                              ; preds = %240
  %247 = load ptr, ptr %86, align 8, !tbaa !261
  %248 = call i64 @rt_map_get_or(ptr noundef %247, i64 noundef ptrtoint (ptr @.str.221 to i64), i64 noundef ptrtoint (ptr @.str.8 to i64))
  %249 = inttoptr i64 %248 to ptr
  %250 = call ptr @rt_lower(ptr noundef %249)
  br i1 %72, label %259, label %251

251:                                              ; preds = %246
  %252 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %250, ptr noundef nonnull dereferenceable(1) @.str.222) #41
  %253 = icmp ne ptr %252, null
  %254 = zext i1 %253 to i8
  br label %259

255:                                              ; preds = %28, %41, %37, %38, %48, %58, %68, %76, %150, %222, %227, %245, %238, %179, %206, %193, %189
  %256 = load i64, ptr %17, align 8, !tbaa !251
  %257 = icmp eq i64 %256, 0
  br i1 %257, label %379, label %258

258:                                              ; preds = %235, %255
  call fastcc void @send_out(ptr noundef nonnull %16)
  br label %379

259:                                              ; preds = %251, %246
  %260 = phi i8 [ 1, %246 ], [ %254, %251 ]
  store i8 %260, ptr %20, align 8, !tbaa !254
  %261 = getelementptr inbounds nuw i8, ptr %241, i64 %155
  %262 = load i64, ptr %19, align 16, !tbaa !253
  %263 = sub i64 %262, %225
  %264 = add i64 %263, 1
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %32, ptr nonnull align 1 %261, i64 %264, i1 false)
  %265 = load i64, ptr %19, align 16, !tbaa !253
  %266 = sub i64 %265, %225
  store i64 %266, ptr %19, align 16, !tbaa !253
  store ptr %16, ptr @asking, align 8, !tbaa !249
  %267 = load ptr, ptr %78, align 8, !tbaa !256
  %268 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %267, ptr noundef nonnull dereferenceable(5) @.str.100) #41
  %269 = icmp eq i32 %268, 0
  %270 = zext i1 %269 to i8
  store i8 %270, ptr @asking_head, align 1, !tbaa !32
  store i32 %21, ptr @next_turn, align 4, !tbaa !10
  br label %271

271:                                              ; preds = %374, %259
  %272 = phi i32 [ 0, %259 ], [ %375, %374 ]
  %273 = phi i32 [ 404, %259 ], [ %277, %374 ]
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
  %283 = load i64, ptr %282, align 8, !tbaa !22
  %284 = inttoptr i64 %283 to ptr
  %285 = call i64 @strcspn(ptr noundef %284, ptr noundef nonnull @.str.17)
  %286 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %284, ptr noundef nonnull dereferenceable(1) @.str.223) #41
  %287 = icmp ne ptr %286, null
  %288 = zext i1 %287 to i32
  %289 = icmp eq i32 %272, %288
  br i1 %289, label %290, label %371

290:                                              ; preds = %280
  %291 = getelementptr inbounds nuw i8, ptr %284, i64 %285
  %292 = load i8, ptr %291, align 1, !tbaa !21
  %293 = icmp eq i8 %292, 0
  br i1 %293, label %371, label %294

294:                                              ; preds = %290
  %295 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %296 = load ptr, ptr %99, align 8, !tbaa !263
  br label %297

297:                                              ; preds = %325, %294
  %298 = phi ptr [ %296, %294 ], [ %333, %325 ]
  %299 = phi ptr [ %291, %294 ], [ %326, %325 ]
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 1
  %301 = call i64 @strcspn(ptr noundef nonnull %300, ptr noundef nonnull @.str.224)
  %302 = call i64 @strcspn(ptr noundef %298, ptr noundef nonnull @.str.224)
  %303 = call fastcc ptr @decoded(ptr noundef %298, i64 noundef %302, i1 noundef zeroext false)
  %304 = icmp eq ptr %303, null
  br i1 %304, label %371, label %305

305:                                              ; preds = %297
  %306 = icmp ugt i64 %301, 1
  br i1 %306, label %307, label %319

307:                                              ; preds = %305
  %308 = load i8, ptr %300, align 1, !tbaa !21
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
  store i64 %317, ptr %318, align 8, !tbaa !22
  br label %325

319:                                              ; preds = %307, %305
  %320 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %303) #41
  %321 = icmp eq i64 %320, %301
  br i1 %321, label %322, label %371

322:                                              ; preds = %319
  %323 = call i32 @strncmp(ptr noundef nonnull %303, ptr noundef nonnull %300, i64 noundef %301) #41
  %324 = icmp eq i32 %323, 0
  br i1 %324, label %325, label %371

325:                                              ; preds = %322, %312
  %326 = getelementptr inbounds nuw i8, ptr %300, i64 %301
  %327 = getelementptr inbounds nuw i8, ptr %298, i64 %302
  %328 = load i8, ptr %326, align 1, !tbaa !21
  %329 = icmp eq i8 %328, 0
  %330 = load i8, ptr %327, align 1, !tbaa !21
  %331 = icmp eq i8 %330, 0
  %332 = select i1 %329, i1 true, i1 %331
  %333 = getelementptr inbounds nuw i8, ptr %327, i64 1
  br i1 %332, label %334, label %297

334:                                              ; preds = %325
  %335 = icmp eq i8 %328, %330
  br i1 %335, label %336, label %371

336:                                              ; preds = %334
  %337 = load i8, ptr @asking_head, align 1, !tbaa !32, !range !209, !noundef !210
  %338 = trunc nuw i8 %337 to i1
  br i1 %338, label %341, label %339

339:                                              ; preds = %336
  %340 = load ptr, ptr %78, align 8, !tbaa !256
  br label %341

341:                                              ; preds = %339, %336
  %342 = phi ptr [ %340, %339 ], [ @.str.76, %336 ]
  %343 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %342) #41
  %344 = icmp eq i64 %343, %285
  br i1 %344, label %345, label %371

345:                                              ; preds = %341
  %346 = call i32 @strncmp(ptr noundef nonnull %342, ptr noundef nonnull %284, i64 noundef %285) #41
  %347 = icmp eq i32 %346, 0
  br i1 %347, label %348, label %371

348:                                              ; preds = %345
  %349 = getelementptr inbounds nuw i8, ptr %78, i64 24
  store ptr %295, ptr %349, align 8, !tbaa !259
  %350 = call i64 @rt_map_find(ptr noundef %295, i64 noundef ptrtoint (ptr @.str.39 to i64))
  %351 = icmp sgt i64 %350, -1
  br i1 %351, label %352, label %502

352:                                              ; preds = %348
  %353 = getelementptr inbounds nuw i8, ptr %295, i64 24
  %354 = load ptr, ptr %353, align 8, !tbaa !110
  %355 = getelementptr inbounds nuw %struct.Entry, ptr %354, i64 %350
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %357 = load i64, ptr %356, align 8, !tbaa !121
  %358 = inttoptr i64 %357 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %359 = call i64 @strtoll(ptr noundef %358, ptr noundef nonnull %4, i32 noundef 10)
  %360 = load i8, ptr %358, align 1, !tbaa !21
  %361 = add i8 %360, -48
  %362 = icmp ult i8 %361, 10
  br i1 %362, label %363, label %368

363:                                              ; preds = %352
  %364 = load ptr, ptr %4, align 8, !tbaa !19
  %365 = load i8, ptr %364, align 1, !tbaa !21
  %366 = icmp eq i8 %365, 0
  %367 = select i1 %366, i64 %359, i64 0
  br label %368

368:                                              ; preds = %363, %352
  %369 = phi i64 [ 0, %352 ], [ %367, %363 ]
  %370 = getelementptr inbounds nuw i8, ptr %78, i64 48
  store i64 %369, ptr %370, align 8, !tbaa !268
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #41
  br label %502

371:                                              ; preds = %322, %319, %310, %297, %345, %341, %334, %290, %280
  %372 = phi i32 [ %277, %280 ], [ 405, %345 ], [ 405, %341 ], [ %277, %334 ], [ %277, %290 ], [ %277, %297 ], [ %277, %310 ], [ %277, %319 ], [ %277, %322 ]
  %373 = add nuw nsw i64 %276, 1
  br label %275, !llvm.loop !269

374:                                              ; preds = %275
  %375 = add nuw nsw i32 %272, 1
  br label %271, !llvm.loop !270

376:                                              ; preds = %271
  %377 = zext nneg i32 %273 to i64
  %378 = call fastcc ptr @reason(i64 noundef %377)
  call fastcc void @answer(ptr noundef nonnull %16, i64 noundef %377, ptr noundef nonnull %378, ptr noundef null)
  store ptr null, ptr @asking, align 8, !tbaa !249
  call fastcc void @send_out(ptr noundef nonnull %16)
  br label %22

379:                                              ; preds = %25, %22, %255, %258
  %380 = add nuw nsw i32 %8, 1
  br label %7, !llvm.loop !271

381:                                              ; preds = %7
  %382 = call i64 @_time64(ptr noundef null) #41
  %383 = load i32, ptr @connection_count, align 4, !tbaa !10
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
  %394 = load i64, ptr @listener, align 8, !tbaa !22
  store i64 %394, ptr @rt_next_request.waiting, align 16, !tbaa !272
  %395 = icmp slt i32 %386, 1000
  %396 = select i1 %395, i16 768, i16 0
  store i16 %396, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 8), align 8, !tbaa !274
  %397 = call i32 @llvm.smax.i32(i32 %386, i32 0)
  %398 = zext nneg i32 %397 to i64
  br label %424

399:                                              ; preds = %388
  %400 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %390
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 72
  %402 = load i8, ptr %401, align 8, !tbaa !254, !range !209, !noundef !210
  %403 = trunc nuw i8 %402 to i1
  br i1 %403, label %404, label %408

404:                                              ; preds = %399
  %405 = getelementptr inbounds nuw i8, ptr %400, i64 40
  %406 = load i64, ptr %405, align 8, !tbaa !251
  %407 = icmp eq i64 %406, 0
  br i1 %407, label %413, label %408

408:                                              ; preds = %404, %399
  %409 = getelementptr inbounds nuw i8, ptr %400, i64 64
  %410 = load i64, ptr %409, align 16, !tbaa !275
  %411 = sub nsw i64 %382, %410
  %412 = icmp sgt i64 %411, 30
  br i1 %412, label %413, label %388, !llvm.loop !276

413:                                              ; preds = %408, %404
  %414 = load i64, ptr %400, align 16, !tbaa !277
  %415 = call i32 @closesocket(i64 noundef %414) #41
  %416 = getelementptr inbounds nuw i8, ptr %400, i64 8
  %417 = load ptr, ptr %416, align 8, !tbaa !255
  call void @free(ptr noundef %417)
  %418 = getelementptr inbounds nuw i8, ptr %400, i64 32
  %419 = load ptr, ptr %418, align 16, !tbaa !278
  call void @free(ptr noundef %419)
  %420 = load i32, ptr @connection_count, align 4, !tbaa !10
  %421 = add nsw i32 %420, -1
  store i32 %421, ptr @connection_count, align 4, !tbaa !10
  %422 = sext i32 %421 to i64
  %423 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %422
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %400, ptr noundef nonnull align 16 dereferenceable(80) %423, i64 80, i1 false), !tbaa.struct !279
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %423, i8 0, i64 80, i1 false)
  br label %385, !llvm.loop !276

424:                                              ; preds = %431, %393
  %425 = phi i64 [ %434, %431 ], [ 0, %393 ]
  %426 = icmp eq i64 %425, %398
  br i1 %426, label %427, label %431

427:                                              ; preds = %424
  %428 = add nsw i32 %386, 1
  %429 = call i32 @WSAPoll(ptr noundef nonnull @rt_next_request.waiting, i32 noundef %428, i32 noundef 1000) #41
  %430 = icmp slt i32 %429, 1
  br i1 %430, label %450, label %441

431:                                              ; preds = %424
  %432 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %425
  %433 = load i64, ptr %432, align 16, !tbaa !277
  %434 = add nuw nsw i64 %425, 1
  %435 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %434
  store i64 %433, ptr %435, align 16, !tbaa !272
  %436 = getelementptr inbounds nuw i8, ptr %432, i64 40
  %437 = load i64, ptr %436, align 8, !tbaa !251
  %438 = icmp eq i64 %437, 0
  %439 = select i1 %438, i16 768, i16 16
  %440 = getelementptr inbounds nuw i8, ptr %435, i64 8
  store i16 %439, ptr %440, align 8, !tbaa !274
  br label %424, !llvm.loop !280

441:                                              ; preds = %427, %463
  %442 = phi i64 [ %452, %463 ], [ 0, %427 ]
  %443 = icmp eq i64 %442, %398
  br i1 %443, label %444, label %451

444:                                              ; preds = %441
  %445 = load i16, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 10), align 2, !tbaa !281
  %446 = icmp ne i16 %445, 0
  %447 = load i32, ptr @connection_count, align 4
  %448 = icmp slt i32 %447, 1000
  %449 = select i1 %446, i1 %448, i1 false
  br i1 %449, label %486, label %450

450:                                              ; preds = %486, %490, %444, %427
  br label %6

451:                                              ; preds = %441
  %452 = add nuw nsw i64 %442, 1
  %453 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %452
  %454 = getelementptr inbounds nuw i8, ptr %453, i64 10
  %455 = load i16, ptr %454, align 2, !tbaa !281
  %456 = icmp eq i16 %455, 0
  br i1 %456, label %463, label %457

457:                                              ; preds = %451
  %458 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %442
  %459 = getelementptr inbounds nuw i8, ptr %458, i64 40
  %460 = load i64, ptr %459, align 8, !tbaa !251
  %461 = icmp eq i64 %460, 0
  br i1 %461, label %464, label %462

462:                                              ; preds = %457
  call fastcc void @send_out(ptr noundef nonnull %458)
  br label %463

463:                                              ; preds = %462, %485, %451
  br label %441, !llvm.loop !282

464:                                              ; preds = %457
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  %465 = getelementptr inbounds nuw i8, ptr %458, i64 8
  %466 = getelementptr inbounds nuw i8, ptr %458, i64 16
  %467 = getelementptr inbounds nuw i8, ptr %458, i64 64
  br label %468

468:                                              ; preds = %475, %464
  %469 = load i64, ptr %466, align 16, !tbaa !253
  %470 = icmp ult i64 %469, 10551297
  br i1 %470, label %471, label %485

471:                                              ; preds = %468
  %472 = load i64, ptr %458, align 16, !tbaa !277
  %473 = call i32 @recv(i64 noundef %472, ptr noundef nonnull %3, i32 noundef 16384, i32 noundef 0) #41
  %474 = icmp sgt i32 %473, 0
  br i1 %474, label %475, label %479

475:                                              ; preds = %471
  %476 = zext nneg i32 %473 to i64
  call fastcc void @put(ptr noundef nonnull %465, ptr noundef nonnull %3, i64 noundef %476)
  %477 = call i64 @_time64(ptr noundef null) #41
  store i64 %477, ptr %467, align 16, !tbaa !275
  %478 = icmp samesign ugt i32 %473, 16383
  br i1 %478, label %468, label %485, !llvm.loop !283

479:                                              ; preds = %471
  %480 = icmp eq i32 %473, 0
  br i1 %480, label %483, label %481

481:                                              ; preds = %479
  %482 = call fastcc zeroext i1 @would_wait()
  br i1 %482, label %485, label %483

483:                                              ; preds = %481, %479
  %484 = getelementptr inbounds nuw i8, ptr %458, i64 72
  store i8 1, ptr %484, align 8, !tbaa !254
  store i64 0, ptr %466, align 16, !tbaa !253
  br label %485

485:                                              ; preds = %468, %475, %481, %483
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  br label %463

486:                                              ; preds = %444, %490
  %487 = load i64, ptr @listener, align 8, !tbaa !22
  %488 = call i64 @accept(i64 noundef %487, ptr noundef null, ptr noundef null) #41
  %489 = icmp eq i64 %488, -1
  br i1 %489, label %450, label %490

490:                                              ; preds = %486
  call fastcc void @never_wait(i64 noundef %488)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  store i32 1, ptr %2, align 4, !tbaa !10
  %491 = call i32 @setsockopt(i64 noundef %488, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4) #41
  %492 = load i32, ptr @connection_count, align 4, !tbaa !10
  %493 = sext i32 %492 to i64
  %494 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %493
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %494, i8 0, i64 80, i1 false)
  store i64 %488, ptr %494, align 16, !tbaa !277
  %495 = call i64 @_time64(ptr noundef null) #41
  %496 = load i32, ptr @connection_count, align 4, !tbaa !10
  %497 = add nsw i32 %496, 1
  store i32 %497, ptr @connection_count, align 4, !tbaa !10
  %498 = sext i32 %496 to i64
  %499 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %498
  %500 = getelementptr inbounds nuw i8, ptr %499, i64 64
  store i64 %495, ptr %500, align 16, !tbaa !275
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  %501 = icmp slt i32 %496, 999
  br i1 %501, label %486, label %450

502:                                              ; preds = %368, %348
  store ptr %284, ptr @route, align 8, !tbaa !19
  ret ptr %78
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @send_out(ptr noundef captures(none) %0) unnamed_addr #32 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %6

6:                                                ; preds = %23, %1
  %7 = load i64, ptr %2, align 8, !tbaa !284
  %8 = load i64, ptr %3, align 8, !tbaa !251
  %9 = icmp ult i64 %7, %8
  br i1 %9, label %10, label %28

10:                                               ; preds = %6
  %11 = sub nuw i64 %8, %7
  %12 = load i64, ptr %0, align 8, !tbaa !277
  %13 = load ptr, ptr %4, align 8, !tbaa !278
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %7
  %15 = tail call i64 @llvm.umin.i64(i64 %11, i64 1048576)
  %16 = trunc nuw nsw i64 %15 to i32
  %17 = tail call i32 @send(i64 noundef %12, ptr noundef %14, i32 noundef %16, i32 noundef 0) #41
  %18 = icmp slt i32 %17, 1
  br i1 %18, label %19, label %23

19:                                               ; preds = %10
  %20 = tail call fastcc zeroext i1 @would_wait()
  br i1 %20, label %29, label %21

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %22, align 8, !tbaa !254
  br label %28

23:                                               ; preds = %10
  %24 = zext nneg i32 %17 to i64
  %25 = load i64, ptr %2, align 8, !tbaa !284
  %26 = add i64 %25, %24
  store i64 %26, ptr %2, align 8, !tbaa !284
  %27 = tail call i64 @_time64(ptr noundef null) #41
  store i64 %27, ptr %5, align 8, !tbaa !275
  br label %6

28:                                               ; preds = %6, %21
  store i64 0, ptr %2, align 8, !tbaa !284
  store i64 0, ptr %3, align 8, !tbaa !251
  br label %29

29:                                               ; preds = %19, %28
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer(ptr noundef captures(address) %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(address_is_null) %3) unnamed_addr #32 {
  %5 = alloca [128 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #41
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = trunc nsw i64 %1 to i32
  %8 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 128, ptr noundef nonnull @.str.225, i32 noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %5)
  %9 = call fastcc ptr @reason(i64 noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %9)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.110)
  %10 = icmp eq ptr %3, null
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 24
  br i1 %10, label %17, label %12

12:                                               ; preds = %4, %26
  %13 = phi i64 [ %15, %26 ], [ -1, %4 ]
  %14 = add nsw i64 %13, 1
  %15 = call i64 @rt_map_next(ptr noundef nonnull %3, i64 noundef %14)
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
  %23 = call ptr @rt_lower(ptr noundef %22)
  %24 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(15) @.str.217) #41
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %18, %27, %30, %33
  br label %12, !llvm.loop !285

27:                                               ; preds = %18
  %28 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(11) @.str.221) #41
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %26, label %30

30:                                               ; preds = %27
  %31 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %23, ptr noundef nonnull dereferenceable(18) @.str.216) #41
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %26, label %33

33:                                               ; preds = %30
  %34 = load ptr, ptr %11, align 8, !tbaa !110
  %35 = getelementptr inbounds nuw %struct.Entry, ptr %34, i64 %15
  %36 = load i64, ptr %35, align 8, !tbaa !113
  %37 = inttoptr i64 %36 to ptr
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %37)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.4)
  %38 = load ptr, ptr %11, align 8, !tbaa !110
  %39 = getelementptr inbounds nuw %struct.Entry, ptr %38, i64 %15
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !121
  %42 = inttoptr i64 %41 to ptr
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %42)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.110)
  br label %26

43:                                               ; preds = %17
  br i1 %10, label %46, label %44

44:                                               ; preds = %43
  %45 = call fastcc zeroext i1 @has_header(ptr noundef nonnull %3)
  br i1 %45, label %47, label %46

46:                                               ; preds = %44, %43
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.226)
  br label %47

47:                                               ; preds = %17, %17, %46, %44
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.227)
  switch i64 %1, label %48 [
    i64 304, label %51
    i64 204, label %51
  ]

48:                                               ; preds = %47
  %49 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #41
  %50 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 128, ptr noundef nonnull @.str.228, i64 noundef %49)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %5)
  br label %51

51:                                               ; preds = %47, %47, %48
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %53 = load i8, ptr %52, align 8, !tbaa !254, !range !209, !noundef !210
  %54 = trunc nuw i8 %53 to i1
  %55 = select i1 %54, ptr @.str.229, ptr @.str.110
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %55)
  switch i64 %1, label %56 [
    i64 304, label %63
    i64 204, label %63
  ]

56:                                               ; preds = %51
  %57 = load ptr, ptr @asking, align 8, !tbaa !249
  %58 = icmp eq ptr %0, %57
  %59 = load i8, ptr @asking_head, align 1, !range !209
  %60 = trunc nuw i8 %59 to i1
  %61 = select i1 %58, i1 %60, i1 false
  br i1 %61, label %63, label %62

62:                                               ; preds = %56
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %2)
  br label %63

63:                                               ; preds = %51, %51, %56, %62
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #41
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc noundef nonnull ptr @reason(i64 noundef range(i64 -2147483648, 2147483648) %0) unnamed_addr #38 {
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
  %23 = phi ptr [ @.str.250, %21 ], [ @.str.249, %20 ], [ @.str.231, %2 ], [ @.str.232, %3 ], [ @.str.233, %4 ], [ @.str.234, %5 ], [ @.str.235, %6 ], [ @.str.236, %7 ], [ @.str.237, %8 ], [ @.str.238, %9 ], [ @.str.239, %10 ], [ @.str.240, %11 ], [ @.str.241, %12 ], [ @.str.242, %13 ], [ @.str.243, %14 ], [ @.str.244, %15 ], [ @.str.245, %16 ], [ @.str.246, %17 ], [ @.str.247, %18 ], [ @.str.248, %19 ], [ @.str.230, %1 ]
  ret ptr %23
}

declare dso_local i64 @_time64(ptr noundef) local_unnamed_addr #9

declare dso_local i32 @WSAPoll(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_route() local_unnamed_addr #39 {
  %1 = load ptr, ptr @route, align 8, !tbaa !19
  ret ptr %1
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_reply(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #32 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 24, i1 noundef zeroext true)
  store i64 %0, ptr %4, align 8, !tbaa !240
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %5, align 8, !tbaa !236
  %6 = tail call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %6, ptr %7, align 8, !tbaa !239
  %8 = icmp eq i64 %2, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %3
  %10 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef ptrtoint (ptr @.str.120 to i64))
  store i64 ptrtoint (ptr @.str.121 to i64), ptr %10, align 8, !tbaa !22
  br label %11

11:                                               ; preds = %9, %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !239
  tail call fastcc void @check_headers(ptr noundef %4, i32 noundef %1)
  %5 = load i64, ptr %0, align 8, !tbaa !240
  %6 = add i64 %5, -600
  %7 = icmp ult i64 %6, -400
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.122, i32 noundef %1) #51
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr @asking, align 8, !tbaa !249
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %12 = load ptr, ptr %11, align 8, !tbaa !236
  %13 = load ptr, ptr %3, align 8, !tbaa !239
  tail call fastcc void @answer(ptr noundef %10, i64 noundef %5, ptr noundef %12, ptr noundef %13)
  %14 = load ptr, ptr @asking, align 8, !tbaa !249
  tail call fastcc void @send_out(ptr noundef %14)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer_problem() local_unnamed_addr #32 {
  %1 = alloca [300 x i8], align 16
  %2 = load i32, ptr @problem_status, align 4, !tbaa !10
  %3 = icmp eq i32 %2, 500
  br i1 %3, label %4, label %13

4:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #41
  %5 = load i32, ptr @problem_line, align 4, !tbaa !10
  call fastcc void @write_place(ptr noundef %1, i32 noundef %5)
  %6 = load ptr, ptr @route, align 8, !tbaa !19
  %7 = call ptr @rt_join(ptr noundef nonnull @.str.123, ptr noundef %6)
  %8 = call ptr @rt_join(ptr noundef %7, ptr noundef nonnull %1)
  %9 = call ptr @rt_join(ptr noundef %8, ptr noundef nonnull @.str.4)
  %10 = load ptr, ptr @problem, align 8, !tbaa !19
  %11 = call ptr @rt_join(ptr noundef %9, ptr noundef %10)
  call void @rt_warn(ptr noundef %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #41
  %12 = call fastcc ptr @reason(i64 noundef 500)
  br label %16

13:                                               ; preds = %0
  %14 = zext nneg i32 %2 to i64
  %15 = load ptr, ptr @problem, align 8, !tbaa !19
  br label %16

16:                                               ; preds = %13, %4
  %17 = phi i64 [ 500, %4 ], [ %14, %13 ]
  %18 = phi ptr [ %12, %4 ], [ %15, %13 ]
  %19 = load ptr, ptr @asking, align 8, !tbaa !249
  call fastcc void @answer(ptr noundef %19, i64 noundef %17, ptr noundef %18, ptr noundef null)
  %20 = load ptr, ptr @asking, align 8, !tbaa !249
  call fastcc void @send_out(ptr noundef %20)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare dso_local i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #40

declare dllimport void @GetCurrentThreadStackLimits(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #41
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !19
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !19
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #41
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #41

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #42

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 0
  br i1 %3, label %4, label %21

4:                                                ; preds = %21, %1
  %5 = load ptr, ptr @stack_base, align 8, !tbaa !19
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
  br i1 %17, label %18, label %12, !llvm.loop !286

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !22
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !28
  %25 = load ptr, ptr %24, align 8, !tbaa !176
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !22
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !287

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !153
  %33 = add i64 %31, -1
  store i64 %33, ptr @pending_count, align 8, !tbaa !22
  %34 = getelementptr inbounds nuw ptr, ptr %32, i64 %33
  %35 = load ptr, ptr %34, align 8, !tbaa !19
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
  %46 = load ptr, ptr @table, align 8, !tbaa !38
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !30, !nonnull !210, !noundef !210
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !30
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %61 = load i64, ptr %60, align 8, !tbaa !288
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
  br i1 %73, label %74, label %68, !llvm.loop !286

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !22
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !289

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !30
  store ptr null, ptr @blocks, align 8, !tbaa !30
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(304) @free_cells, i8 0, i64 304, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %240, label %82

82:                                               ; preds = %79, %233
  %83 = phi i64 [ %235, %233 ], [ 0, %79 ]
  %84 = phi i64 [ %234, %233 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %233 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !37
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %88 = load i64, ptr %87, align 8, !tbaa !290
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %163, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %92 = load ptr, ptr %91, align 8, !tbaa !34
  %93 = and i64 %88, 7
  %94 = icmp ult i64 %88, 8
  br i1 %94, label %99, label %95

95:                                               ; preds = %90
  %96 = and i64 %88, -8
  br label %117

97:                                               ; preds = %117
  %98 = icmp eq i64 %93, 0
  br i1 %98, label %114, label %99

99:                                               ; preds = %97, %90
  %100 = phi i64 [ 0, %90 ], [ %160, %97 ]
  %101 = phi i64 [ 0, %90 ], [ %159, %97 ]
  %102 = icmp ne i64 %93, 0
  tail call void @llvm.assume(i1 %102)
  br label %103

103:                                              ; preds = %103, %99
  %104 = phi i64 [ %100, %99 ], [ %111, %103 ]
  %105 = phi i64 [ %101, %99 ], [ %110, %103 ]
  %106 = phi i64 [ 0, %99 ], [ %112, %103 ]
  %107 = getelementptr inbounds nuw i8, ptr %92, i64 %104
  %108 = load i8, ptr %107, align 1, !tbaa !21
  %109 = zext i8 %108 to i64
  %110 = add i64 %105, %109
  %111 = add nuw i64 %104, 1
  %112 = add i64 %106, 1
  %113 = icmp eq i64 %112, %93
  br i1 %113, label %114, label %103, !llvm.loop !291

114:                                              ; preds = %103, %97
  %115 = phi i64 [ %159, %97 ], [ %110, %103 ]
  %116 = icmp eq i64 %115, 0
  br i1 %116, label %163, label %171

117:                                              ; preds = %117, %95
  %118 = phi i64 [ 0, %95 ], [ %160, %117 ]
  %119 = phi i64 [ 0, %95 ], [ %159, %117 ]
  %120 = phi i64 [ 0, %95 ], [ %161, %117 ]
  %121 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %122 = load i8, ptr %121, align 1, !tbaa !21
  %123 = zext i8 %122 to i64
  %124 = add i64 %119, %123
  %125 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 1
  %127 = load i8, ptr %126, align 1, !tbaa !21
  %128 = zext i8 %127 to i64
  %129 = add i64 %124, %128
  %130 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 2
  %132 = load i8, ptr %131, align 1, !tbaa !21
  %133 = zext i8 %132 to i64
  %134 = add i64 %129, %133
  %135 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 3
  %137 = load i8, ptr %136, align 1, !tbaa !21
  %138 = zext i8 %137 to i64
  %139 = add i64 %134, %138
  %140 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 4
  %142 = load i8, ptr %141, align 1, !tbaa !21
  %143 = zext i8 %142 to i64
  %144 = add i64 %139, %143
  %145 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 5
  %147 = load i8, ptr %146, align 1, !tbaa !21
  %148 = zext i8 %147 to i64
  %149 = add i64 %144, %148
  %150 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 6
  %152 = load i8, ptr %151, align 1, !tbaa !21
  %153 = zext i8 %152 to i64
  %154 = add i64 %149, %153
  %155 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 7
  %157 = load i8, ptr %156, align 1, !tbaa !21
  %158 = zext i8 %157 to i64
  %159 = add i64 %154, %158
  %160 = add nuw i64 %118, 8
  %161 = add i64 %120, 8
  %162 = icmp eq i64 %161, %96
  br i1 %162, label %97, label %117, !llvm.loop !292

163:                                              ; preds = %114, %82
  %164 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !293
  %166 = icmp ugt i64 %165, 1
  br i1 %166, label %167, label %169

167:                                              ; preds = %163
  %168 = tail call i32 @VirtualFree(ptr noundef nonnull %85, i64 noundef 0, i32 noundef 32768) #41
  br label %233, !llvm.loop !294

169:                                              ; preds = %163
  %170 = load ptr, ptr @spare_blocks, align 8, !tbaa !30
  store ptr %170, ptr %85, align 8, !tbaa !37
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !30
  br label %233, !llvm.loop !294

171:                                              ; preds = %114
  %172 = getelementptr inbounds nuw i8, ptr %85, i64 8
  %173 = load i64, ptr %172, align 8, !tbaa !288
  %174 = mul i64 %173, %115
  %175 = add i64 %174, %83
  %176 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %177 = load i64, ptr %176, align 8, !tbaa !293
  %178 = add i64 %177, %84
  %179 = load ptr, ptr @blocks, align 8, !tbaa !30
  store ptr %179, ptr %85, align 8, !tbaa !37
  store ptr %85, ptr @blocks, align 8, !tbaa !30
  %180 = icmp ult i64 %173, 8193
  br i1 %180, label %181, label %232

181:                                              ; preds = %171
  %182 = lshr i64 %173, 3
  %183 = getelementptr inbounds nuw i8, ptr @class_of, i64 %182
  %184 = load i8, ptr %183, align 1, !tbaa !21
  %185 = zext i8 %184 to i64
  %186 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %185
  %187 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %188 = load i8, ptr %187, align 8, !tbaa !295, !range !209, !noundef !210
  %189 = zext nneg i8 %188 to i64
  %190 = getelementptr inbounds nuw ptr, ptr %186, i64 %189
  %191 = icmp ult i64 %115, %88
  br i1 %191, label %192, label %232

192:                                              ; preds = %181
  %193 = getelementptr inbounds nuw i8, ptr %85, i64 48
  %194 = and i64 %88, 1
  %195 = icmp eq i64 %194, 0
  br i1 %195, label %206, label %196

196:                                              ; preds = %192
  %197 = add nsw i64 %88, -1
  %198 = getelementptr inbounds nuw i8, ptr %92, i64 %197
  %199 = load i8, ptr %198, align 1, !tbaa !21
  %200 = icmp eq i8 %199, 0
  br i1 %200, label %201, label %206

201:                                              ; preds = %196
  %202 = load ptr, ptr %193, align 8, !tbaa !36
  %203 = mul i64 %197, %173
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 %203
  %205 = load ptr, ptr %190, align 8, !tbaa !42
  store ptr %205, ptr %204, align 8, !tbaa !44
  store ptr %204, ptr %190, align 8, !tbaa !42
  br label %206

206:                                              ; preds = %196, %201, %192
  %207 = phi i64 [ %88, %192 ], [ %197, %201 ], [ %197, %196 ]
  %208 = icmp eq i64 %88, 1
  br i1 %208, label %232, label %209

209:                                              ; preds = %206, %230
  %210 = phi i64 [ %221, %230 ], [ %207, %206 ]
  %211 = add i64 %210, -1
  %212 = getelementptr inbounds nuw i8, ptr %92, i64 %211
  %213 = load i8, ptr %212, align 1, !tbaa !21
  %214 = icmp eq i8 %213, 0
  br i1 %214, label %215, label %220

215:                                              ; preds = %209
  %216 = load ptr, ptr %193, align 8, !tbaa !36
  %217 = mul i64 %211, %173
  %218 = getelementptr inbounds nuw i8, ptr %216, i64 %217
  %219 = load ptr, ptr %190, align 8, !tbaa !42
  store ptr %219, ptr %218, align 8, !tbaa !44
  store ptr %218, ptr %190, align 8, !tbaa !42
  br label %220

220:                                              ; preds = %215, %209
  %221 = add i64 %210, -2
  %222 = getelementptr inbounds nuw i8, ptr %92, i64 %221
  %223 = load i8, ptr %222, align 1, !tbaa !21
  %224 = icmp eq i8 %223, 0
  br i1 %224, label %225, label %230

225:                                              ; preds = %220
  %226 = load ptr, ptr %193, align 8, !tbaa !36
  %227 = mul i64 %221, %173
  %228 = getelementptr inbounds nuw i8, ptr %226, i64 %227
  %229 = load ptr, ptr %190, align 8, !tbaa !42
  store ptr %229, ptr %228, align 8, !tbaa !44
  store ptr %228, ptr %190, align 8, !tbaa !42
  br label %230

230:                                              ; preds = %225, %220
  %231 = icmp eq i64 %221, 0
  br i1 %231, label %232, label %209

232:                                              ; preds = %206, %230, %181, %171
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %92, i8 0, i64 %88, i1 false)
  br label %233

233:                                              ; preds = %232, %169, %167
  %234 = phi i64 [ %178, %232 ], [ %84, %169 ], [ %84, %167 ]
  %235 = phi i64 [ %175, %232 ], [ %83, %169 ], [ %83, %167 ]
  %236 = icmp eq ptr %86, null
  br i1 %236, label %237, label %82

237:                                              ; preds = %233
  %238 = shl i64 %235, 1
  %239 = tail call i64 @llvm.umax.i64(i64 %238, i64 16777216)
  br label %240

240:                                              ; preds = %79, %237
  %241 = phi i64 [ 0, %79 ], [ %234, %237 ]
  %242 = phi i64 [ 16777216, %79 ], [ %239, %237 ]
  tail call fastcc void @table_rebuild(i64 noundef %241)
  store i64 0, ptr @allocated, align 8, !tbaa !22
  store i64 %242, ptr @next_collection, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @mark(i64 noundef %0) unnamed_addr #6 {
  %2 = load i64, ptr @lowest, align 8, !tbaa !22
  %3 = icmp uge i64 %0, %2
  %4 = load i64, ptr @highest, align 8
  %5 = icmp ult i64 %0, %4
  %6 = select i1 %3, i1 %5, i1 false
  br i1 %6, label %7, label %83

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !22
  %12 = add i64 %11, -1
  %13 = load ptr, ptr @table, align 8, !tbaa !38
  %14 = and i64 %12, %10
  %15 = shl nuw nsw i64 %14, 4
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %15
  %17 = load ptr, ptr %16, align 8, !tbaa !30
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
  %28 = load ptr, ptr %27, align 8, !tbaa !30
  %29 = icmp eq ptr %28, null
  br i1 %29, label %83, label %30, !llvm.loop !296

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !296

33:                                               ; preds = %30, %19
  %34 = phi i64 [ %15, %19 ], [ %26, %30 ]
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 %34
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !30
  %38 = icmp eq ptr %37, null
  br i1 %38, label %83, label %39

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %41 = load ptr, ptr %40, align 8, !tbaa !36
  %42 = ptrtoint ptr %41 to i64
  %43 = icmp ult i64 %0, %42
  br i1 %43, label %83, label %44

44:                                               ; preds = %39
  %45 = sub nuw i64 %0, %42
  %46 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !288
  %48 = udiv i64 %45, %47
  %49 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %50 = load i64, ptr %49, align 8, !tbaa !290
  %51 = icmp ult i64 %48, %50
  br i1 %51, label %52, label %83

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %54 = load ptr, ptr %53, align 8, !tbaa !34
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %48
  %56 = load i8, ptr %55, align 1, !tbaa !21
  %57 = icmp eq i8 %56, 0
  br i1 %57, label %58, label %83

58:                                               ; preds = %52
  store i8 1, ptr %55, align 1, !tbaa !21
  %59 = getelementptr inbounds nuw i8, ptr %37, i64 32
  %60 = load i8, ptr %59, align 8, !tbaa !295, !range !209, !noundef !210
  %61 = trunc nuw i8 %60 to i1
  br i1 %61, label %62, label %83

62:                                               ; preds = %58
  %63 = load i64, ptr @pending_count, align 8, !tbaa !22
  %64 = load i64, ptr @pending_size, align 8, !tbaa !22
  %65 = icmp eq i64 %63, %64
  %66 = load ptr, ptr @pending, align 8, !tbaa !153
  br i1 %65, label %67, label %75

67:                                               ; preds = %62
  %68 = icmp eq i64 %63, 0
  %69 = shl i64 %63, 1
  %70 = select i1 %68, i64 4096, i64 %69
  store i64 %70, ptr @pending_size, align 8, !tbaa !22
  %71 = shl i64 %70, 3
  %72 = tail call ptr @realloc(ptr noundef %66, i64 noundef %71) #55
  store ptr %72, ptr @pending, align 8, !tbaa !153
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #51
  unreachable

75:                                               ; preds = %67, %62
  %76 = phi ptr [ %72, %67 ], [ %66, %62 ]
  %77 = load ptr, ptr %40, align 8, !tbaa !36
  %78 = load i64, ptr %46, align 8, !tbaa !288
  %79 = mul i64 %78, %48
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %79
  %81 = add i64 %63, 1
  store i64 %81, ptr @pending_count, align 8, !tbaa !22
  %82 = getelementptr inbounds nuw ptr, ptr %76, i64 %63
  store ptr %80, ptr %82, align 8, !tbaa !19
  br label %83

83:                                               ; preds = %22, %7, %1, %75, %52, %44, %58, %33, %39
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
  br i1 %11, label %6, label %12, !llvm.loop !297

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !22
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !38
  tail call void @free(ptr noundef %15)
  %16 = shl i64 %14, 1
  %17 = tail call ptr @calloc(i64 noundef %16, i64 noundef 8) #56
  store ptr %17, ptr @table, align 8, !tbaa !38
  %18 = icmp eq ptr %17, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = load ptr, ptr @blocks, align 8, !tbaa !30
  %21 = icmp eq ptr %20, null
  br i1 %21, label %27, label %22

22:                                               ; preds = %19
  %23 = load i64, ptr @highest, align 8
  %24 = load i64, ptr @lowest, align 8
  %25 = add i64 %14, -1
  br label %29

26:                                               ; preds = %13
  tail call fastcc void @out_of_memory() #51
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
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 24
  %37 = load i64, ptr %36, align 8, !tbaa !293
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
  %51 = load ptr, ptr %50, align 8, !tbaa !30
  %52 = icmp eq ptr %51, null
  %53 = add i64 %48, 1
  br i1 %52, label %54, label %46, !llvm.loop !40

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %56 = inttoptr i64 %43 to ptr
  store ptr %56, ptr %55, align 8, !tbaa !30
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %30, ptr %57, align 8, !tbaa !30
  %58 = add nuw i64 %42, 1
  %59 = icmp eq i64 %58, %37
  br i1 %59, label %39, label %41, !llvm.loop !41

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
  %70 = load ptr, ptr %30, align 8, !tbaa !30
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !298
}

declare dllimport i32 @VirtualFree(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #9

declare dllimport ptr @VirtualAlloc(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #43

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #43

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #41
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.131, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #51
  unreachable
}

declare dllimport ptr @_wfopen(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @MultiByteToWideChar(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #25 {
  tail call void @ExitThread(i32 noundef 0) #52
  unreachable
}

; Function Attrs: noreturn
declare dllimport void @ExitThread(i32 noundef) local_unnamed_addr #44

declare dllimport ptr @CreateFileW(ptr noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @CreateProcessW(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @GetExitCodeProcess(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) unnamed_addr #32 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !197
  %6 = add i64 %2, 1
  %7 = add i64 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !299
  %10 = icmp ugt i64 %7, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !188
  br i1 %10, label %12, label %19

12:                                               ; preds = %3
  %13 = shl i64 %7, 1
  store i64 %13, ptr %8, align 8, !tbaa !299
  %14 = tail call ptr @realloc(ptr noundef %11, i64 noundef %13) #55
  store ptr %14, ptr %0, align 8, !tbaa !188
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = load i64, ptr %4, align 8, !tbaa !197
  br label %19

18:                                               ; preds = %12
  tail call fastcc void @out_of_memory() #51
  unreachable

19:                                               ; preds = %16, %3
  %20 = phi i64 [ %17, %16 ], [ %5, %3 ]
  %21 = phi ptr [ %14, %16 ], [ %11, %3 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr align 1 %1, i64 %2, i1 false)
  %23 = load i64, ptr %4, align 8, !tbaa !197
  %24 = add i64 %23, %2
  store i64 %24, ptr %4, align 8, !tbaa !197
  %25 = load ptr, ptr %0, align 8, !tbaa !188
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %24
  store i8 0, ptr %26, align 1, !tbaa !21
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json_text(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #32 {
  %3 = alloca [8 x i8], align 1
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 1
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 2
  br label %6

6:                                                ; preds = %31, %2
  %7 = phi ptr [ %1, %2 ], [ %32, %31 ]
  %8 = load i8, ptr %7, align 1, !tbaa !21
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
  %18 = load i8, ptr %17, align 1, !tbaa !21
  br label %10, !llvm.loop !300

19:                                               ; preds = %10, %10, %10, %13
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 %12
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %12)
  %21 = load i8, ptr %20, align 1, !tbaa !21
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %33, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #41
  switch i8 %21, label %28 [
    i8 10, label %24
    i8 9, label %25
    i8 13, label %26
    i8 34, label %27
    i8 92, label %27
  ]

24:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.160, i64 3, i1 false) #41
  br label %31

25:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.161, i64 3, i1 false) #41
  br label %31

26:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.162, i64 3, i1 false) #41
  br label %31

27:                                               ; preds = %23, %23
  store i8 92, ptr %3, align 1, !tbaa !21
  store i8 %21, ptr %4, align 1, !tbaa !21
  store i8 0, ptr %5, align 1, !tbaa !21
  br label %31

28:                                               ; preds = %23
  %29 = sext i8 %21 to i32
  %30 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 8, ptr noundef nonnull @.str.163, i32 noundef %29)
  br label %31

31:                                               ; preds = %24, %26, %28, %27, %25
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #41
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 1
  br label %6, !llvm.loop !301

33:                                               ; preds = %19, %6
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc zeroext i1 @is_type(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #37 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #41
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %12

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = load i8, ptr %7, align 1, !tbaa !21
  %9 = sext i8 %8 to i32
  %10 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.164, i32 %9, i64 5)
  %11 = icmp ne ptr %10, null
  br label %12

12:                                               ; preds = %6, %2
  %13 = phi i1 [ false, %2 ], [ %11, %6 ]
  ret i1 %13
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_accept(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 34, 126) %1) unnamed_addr #33 {
  %3 = tail call fastcc i8 @json_next(ptr noundef %0)
  %4 = icmp eq i8 %3, %1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !200
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !200
  br label %9

9:                                                ; preds = %2, %5
  ret i1 %4
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_problem(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #34 {
  %3 = load ptr, ptr %0, align 8, !tbaa !198
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !200
  br label %6

6:                                                ; preds = %15, %2
  %7 = phi ptr [ %3, %2 ], [ %20, %15 ]
  %8 = phi i32 [ 1, %2 ], [ %19, %15 ]
  %9 = icmp ult ptr %7, %5
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !201
  %13 = load i8, ptr %12, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %24, label %21

15:                                               ; preds = %6
  %16 = load i8, ptr %7, align 1, !tbaa !21
  %17 = icmp eq i8 %16, 10
  %18 = zext i1 %17 to i32
  %19 = add nuw nsw i32 %8, %18
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1
  br label %6, !llvm.loop !302

21:                                               ; preds = %10
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %12)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.173)
  br label %24

24:                                               ; preds = %10, %21
  %25 = phi ptr [ %23, %21 ], [ @.str.8, %10 ]
  store i32 400, ptr @next_status, align 4, !tbaa !10
  %26 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %1)
  %27 = zext nneg i32 %8 to i64
  %28 = tail call ptr @rt_int_text(i64 noundef %27)
  %29 = tail call ptr @rt_join(ptr noundef %28, ptr noundef nonnull @.str.175)
  %30 = tail call ptr @rt_join(ptr noundef nonnull @.str.174, ptr noundef %29)
  %31 = tail call ptr @rt_join(ptr noundef %26, ptr noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !202
  tail call void @rt_fail(ptr noundef %31, i32 noundef %33) #51
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_enter(ptr noundef nonnull captures(none) %0) unnamed_addr #32 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i32, ptr %2, align 4, !tbaa !203
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %2, align 4, !tbaa !203
  %5 = icmp sgt i32 %3, 499
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.176) #51
  unreachable

7:                                                ; preds = %1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_more(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 93, 126) %1) unnamed_addr #32 {
  %3 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 44)
  br i1 %3, label %11, label %4

4:                                                ; preds = %2
  %5 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef %1)
  br i1 %5, label %7, label %6

6:                                                ; preds = %4
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %9 = load i32, ptr %8, align 4, !tbaa !203
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %8, align 4, !tbaa !203
  br label %11

11:                                               ; preds = %2, %7
  ret i1 %3
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @json_text(ptr noundef nonnull captures(none) %0) unnamed_addr #32 {
  %2 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 34)
  br i1 %2, label %4, label %3

3:                                                ; preds = %1
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !200
  br label %7

7:                                                ; preds = %15, %4
  %8 = phi ptr [ %6, %4 ], [ %17, %15 ]
  %9 = load i8, ptr %8, align 1, !tbaa !21
  switch i8 %9, label %15 [
    i8 0, label %18
    i8 34, label %18
    i8 92, label %10
  ]

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 0
  %14 = select i1 %13, i64 1, i64 2
  br label %15

15:                                               ; preds = %7, %10
  %16 = phi i64 [ 1, %7 ], [ %14, %10 ]
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 %16
  br label %7, !llvm.loop !303

18:                                               ; preds = %7, %7
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %6 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  br label %24

24:                                               ; preds = %40, %18
  %25 = phi ptr [ %23, %18 ], [ %41, %40 ]
  %26 = load ptr, ptr %5, align 8, !tbaa !200
  %27 = load i8, ptr %26, align 1, !tbaa !21
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %121, label %29

29:                                               ; preds = %24
  %30 = icmp ult i8 %27, 32
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

32:                                               ; preds = %29
  %33 = icmp eq i8 %27, 92
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 1
  br i1 %33, label %42, label %35

35:                                               ; preds = %32
  store ptr %34, ptr %5, align 8, !tbaa !200
  %36 = load i8, ptr %26, align 1, !tbaa !21
  br label %37

37:                                               ; preds = %35, %93, %58
  %38 = phi i8 [ %59, %58 ], [ %94, %93 ], [ %36, %35 ]
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 1
  store i8 %38, ptr %25, align 1, !tbaa !21
  br label %40

40:                                               ; preds = %109, %37
  %41 = phi ptr [ %39, %37 ], [ %112, %109 ]
  br label %24, !llvm.loop !304

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 2
  store ptr %43, ptr %5, align 8, !tbaa !200
  %44 = load i8, ptr %34, align 1, !tbaa !21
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.177, i64 %46
  %53 = load i8, ptr %52, align 1, !tbaa !21
  %54 = icmp eq i8 %53, %44
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 1
  %56 = select i1 %54, ptr %55, ptr %47
  %57 = add nuw nsw i64 %46, 2
  br label %45, !llvm.loop !305

58:                                               ; preds = %49
  %59 = load i8, ptr %47, align 1, !tbaa !21
  br label %37, !llvm.loop !304

60:                                               ; preds = %49
  store ptr %34, ptr %5, align 8, !tbaa !200
  %61 = icmp eq i8 %44, 117
  br i1 %61, label %63, label %62

62:                                               ; preds = %60
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

63:                                               ; preds = %60
  store ptr %43, ptr %5, align 8, !tbaa !200
  %64 = tail call fastcc i32 @json_code(ptr noundef %0)
  %65 = and i32 %64, -1024
  %66 = icmp eq i32 %65, 55296
  br i1 %66, label %67, label %86

67:                                               ; preds = %63
  %68 = load ptr, ptr %5, align 8, !tbaa !200
  %69 = load i8, ptr %68, align 1, !tbaa !21
  %70 = icmp eq i8 %69, 92
  br i1 %70, label %71, label %75

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 1
  %73 = load i8, ptr %72, align 1, !tbaa !21
  %74 = icmp eq i8 %73, 117
  br i1 %74, label %76, label %75

75:                                               ; preds = %71, %67
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %68, i64 2
  store ptr %77, ptr %5, align 8, !tbaa !200
  %78 = tail call fastcc i32 @json_code(ptr noundef %0)
  %79 = add i32 %78, -57344
  %80 = icmp ult i32 %79, -1024
  br i1 %80, label %81, label %82

81:                                               ; preds = %76
  tail call fastcc void @json_broken(ptr noundef %0) #51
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
  tail call fastcc void @json_broken(ptr noundef %0) #51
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
  store i8 %108, ptr %25, align 1, !tbaa !21
  br label %109

109:                                              ; preds = %114, %95
  %110 = phi ptr [ %25, %95 ], [ %112, %114 ]
  %111 = phi i32 [ %100, %95 ], [ %115, %114 ]
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 1
  %113 = icmp eq i32 %111, 0
  br i1 %113, label %40, label %114, !llvm.loop !304

114:                                              ; preds = %109
  %115 = add nsw i32 %111, -1
  %116 = mul nuw nsw i32 %115, 6
  %117 = lshr i32 %96, %116
  %118 = trunc i32 %117 to i8
  %119 = and i8 %118, 63
  %120 = or disjoint i8 %119, -128
  store i8 %120, ptr %112, align 1, !tbaa !21
  br label %109, !llvm.loop !306

121:                                              ; preds = %24
  %122 = getelementptr inbounds nuw i8, ptr %26, i64 1
  store ptr %122, ptr %5, align 8, !tbaa !200
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %23
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_word(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #45 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #41
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !200
  %7 = tail call i32 @strncmp(ptr noundef %6, ptr noundef nonnull %1, i64 noundef %3) #41
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 %3
  store ptr %10, ptr %5, align 8, !tbaa !200
  br label %11

11:                                               ; preds = %2, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_number(ptr noundef nonnull captures(none) %0) unnamed_addr #32 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !200
  %4 = load i8, ptr %3, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 45
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store ptr %7, ptr %2, align 8, !tbaa !200
  br label %8

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %3, %1 ]
  %10 = tail call i64 @strspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.178) #41
  switch i64 %10, label %11 [
    i64 0, label %14
    i64 1, label %15
  ]

11:                                               ; preds = %8
  %12 = load i8, ptr %9, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 48
  br i1 %13, label %14, label %15

14:                                               ; preds = %8, %11
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

15:                                               ; preds = %8, %11
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  store ptr %16, ptr %2, align 8, !tbaa !200
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp ne i8 %17, 46
  br i1 %18, label %27, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 1
  store ptr %20, ptr %2, align 8, !tbaa !200
  %21 = tail call i64 @strspn(ptr noundef nonnull %20, ptr noundef nonnull @.str.178) #41
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  store ptr %25, ptr %2, align 8, !tbaa !200
  %26 = load i8, ptr %25, align 1, !tbaa !21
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
  store ptr %31, ptr %2, align 8, !tbaa !200
  %32 = load i8, ptr %31, align 1, !tbaa !21
  switch i8 %32, label %35 [
    i8 43, label %33
    i8 45, label %33
  ]

33:                                               ; preds = %30, %30
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store ptr %34, ptr %2, align 8, !tbaa !200
  br label %35

35:                                               ; preds = %30, %33
  %36 = phi ptr [ %31, %30 ], [ %34, %33 ]
  %37 = tail call i64 @strspn(ptr noundef nonnull %36, ptr noundef nonnull @.str.178) #41
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 %37
  store ptr %41, ptr %2, align 8, !tbaa !200
  br label %42

42:                                               ; preds = %27, %40
  %43 = phi i1 [ false, %40 ], [ %18, %27 ]
  ret i1 %43
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i32 @json_code(ptr noundef nonnull captures(none) %0) unnamed_addr #32 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !200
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
  %11 = load i8, ptr %5, align 1, !tbaa !21
  %12 = sext i8 %11 to i32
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
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

27:                                               ; preds = %22, %20, %15
  %28 = phi i32 [ %23, %22 ], [ %21, %20 ], [ %16, %15 ]
  %29 = shl i32 %7, 4
  %30 = add i32 %28, %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !200
  %32 = add nuw nsw i32 %6, 1
  br label %4, !llvm.loop !307
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_skip(ptr noundef nonnull %0) unnamed_addr #32 {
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
  %7 = load ptr, ptr %6, align 8, !tbaa !200
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !200
  tail call fastcc void @json_enter(ptr noundef %0)
  %9 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %12 = load i32, ptr %11, align 4, !tbaa !203
  %13 = add nsw i32 %12, -1
  store i32 %13, ptr %11, align 4, !tbaa !203
  br label %44

14:                                               ; preds = %5, %14
  tail call fastcc void @json_skip(ptr noundef %0)
  %15 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %15, label %14, label %44, !llvm.loop !308

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !200
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store ptr %19, ptr %17, align 8, !tbaa !200
  tail call fastcc void @json_enter(ptr noundef %0)
  %20 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %20, label %21, label %25

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %23 = load i32, ptr %22, align 4, !tbaa !203
  %24 = add nsw i32 %23, -1
  store i32 %24, ptr %22, align 4, !tbaa !203
  br label %44

25:                                               ; preds = %16, %30
  %26 = tail call fastcc i8 @json_next(ptr noundef %0)
  %27 = tail call fastcc ptr @json_text(ptr noundef %0)
  %28 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %28, label %30, label %29

29:                                               ; preds = %25
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

30:                                               ; preds = %25
  tail call fastcc void @json_skip(ptr noundef %0)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %31, label %25, label %44, !llvm.loop !309

32:                                               ; preds = %1
  %33 = add i8 %2, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %37

35:                                               ; preds = %1, %32
  %36 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  br label %44

37:                                               ; preds = %32
  %38 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.137)
  br i1 %38, label %44, label %39

39:                                               ; preds = %37
  %40 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.138)
  br i1 %40, label %44, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.159)
  br i1 %42, label %44, label %43

43:                                               ; preds = %41
  tail call fastcc void @json_broken(ptr noundef %0) #51
  unreachable

44:                                               ; preds = %30, %14, %3, %37, %39, %41, %35, %21, %10
  ret void
}

declare dllimport ptr @LoadLibraryExW(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport ptr @GetProcAddress(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @database_problem(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) unnamed_addr #34 {
  %4 = load ptr, ptr @sql_errmsg, align 8, !tbaa !176
  %5 = tail call ptr %4(ptr noundef %0) #41
  %6 = tail call ptr @rt_copy(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %1, ptr noundef %6)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #51
  unreachable
}

declare dllimport i32 @GetTempPathW(i32 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @ioctlsocket(i64 noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @refused(ptr noundef captures(address) initializes((72, 73)) %0, i32 noundef range(i32 400, 502) %1) unnamed_addr #32 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %3, align 8, !tbaa !254
  %4 = zext nneg i32 %1 to i64
  %5 = tail call fastcc ptr @reason(i64 noundef %4)
  tail call fastcc void @answer(ptr noundef %0, i64 noundef %4, ptr noundef nonnull %5, ptr noundef null)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @decoded(ptr noundef readonly captures(address) %0, i64 noundef %1, i1 noundef zeroext %2) unnamed_addr #32 {
  %4 = add i64 %1, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %1
  br label %7

7:                                                ; preds = %51, %3
  %8 = phi ptr [ %0, %3 ], [ %54, %51 ]
  %9 = phi ptr [ %5, %3 ], [ %53, %51 ]
  %10 = icmp ult ptr %8, %6
  br i1 %10, label %11, label %55

11:                                               ; preds = %7
  %12 = load i8, ptr %8, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 37
  br i1 %13, label %18, label %14

14:                                               ; preds = %11
  %15 = icmp eq i8 %12, 43
  %16 = and i1 %2, %15
  %17 = select i1 %16, i8 32, i8 %12
  store i8 %17, ptr %9, align 1, !tbaa !21
  br label %51

18:                                               ; preds = %11, %41
  %19 = phi i64 [ %45, %41 ], [ 1, %11 ]
  %20 = phi i32 [ %44, %41 ], [ 0, %11 ]
  %21 = icmp eq i64 %19, 3
  br i1 %21, label %46, label %22

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 %19
  %24 = icmp ult ptr %23, %6
  br i1 %24, label %25, label %56

25:                                               ; preds = %22
  %26 = load i8, ptr %23, align 1, !tbaa !21
  %27 = sext i8 %26 to i32
  %28 = add nsw i32 %27, -48
  %29 = icmp ult i32 %28, 10
  br i1 %29, label %41, label %30

30:                                               ; preds = %25
  %31 = add nsw i32 %27, -97
  %32 = icmp ult i32 %31, 6
  br i1 %32, label %33, label %35

33:                                               ; preds = %30
  %34 = add nsw i32 %27, -87
  br label %41

35:                                               ; preds = %30
  %36 = add nsw i32 %27, -65
  %37 = icmp ult i32 %36, 6
  %38 = add nsw i32 %27, -55
  %39 = icmp sgt i8 %26, 54
  %40 = and i1 %37, %39
  br i1 %40, label %41, label %56

41:                                               ; preds = %35, %25, %33
  %42 = phi i32 [ %38, %35 ], [ %28, %25 ], [ %34, %33 ]
  %43 = shl nsw i32 %20, 4
  %44 = add nuw nsw i32 %42, %43
  %45 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !310

46:                                               ; preds = %18
  %47 = icmp eq i32 %20, 0
  br i1 %47, label %56, label %48

48:                                               ; preds = %46
  %49 = trunc i32 %20 to i8
  store i8 %49, ptr %9, align 1, !tbaa !21
  %50 = getelementptr inbounds nuw i8, ptr %8, i64 2
  br label %51

51:                                               ; preds = %48, %14
  %52 = phi ptr [ %8, %14 ], [ %50, %48 ]
  %53 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %54 = getelementptr inbounds nuw i8, ptr %52, i64 1
  br label %7, !llvm.loop !311

55:                                               ; preds = %7
  store i8 0, ptr %9, align 1, !tbaa !21
  br label %56

56:                                               ; preds = %46, %22, %35, %55
  %57 = phi ptr [ %5, %55 ], [ null, %22 ], [ null, %35 ], [ null, %46 ]
  ret ptr %57
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local i64 @strtoull(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #18

declare dllimport i32 @send(i64 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @would_wait() unnamed_addr #32 {
  %1 = tail call i32 @WSAGetLastError() #41
  %2 = icmp eq i32 %1, 10035
  ret i1 %2
}

declare dllimport i32 @WSAGetLastError() local_unnamed_addr #9

declare dllimport i32 @closesocket(i64 noundef) local_unnamed_addr #9

declare dllimport i32 @recv(i64 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i64 @accept(i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #46

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #47

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #48

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #47

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #47

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #49

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #47

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #46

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
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #25 = { noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { cold noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { minsize nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { cold minsize noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { nounwind }
attributes #42 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #43 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #44 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #47 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #48 = { nofree nounwind }
attributes #49 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #50 = { nounwind returns_twice }
attributes #51 = { cold noreturn }
attributes #52 = { noreturn nounwind }
attributes #53 = { cold noreturn nounwind }
attributes #54 = { allocsize(0) }
attributes #55 = { allocsize(1) }
attributes #56 = { allocsize(0,1) }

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
!25 = !{!"short", !12, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!29, !29, i64 0}
!29 = !{!"any p2 pointer", !16, i64 0}
!30 = !{!31, !31, i64 0}
!31 = !{!"p1 _ZTS5Block", !16, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"_Bool", !12, i64 0}
!34 = !{!35, !20, i64 40}
!35 = !{!"Block", !31, i64 0, !23, i64 8, !23, i64 16, !23, i64 24, !33, i64 32, !20, i64 40, !20, i64 48}
!36 = !{!35, !20, i64 48}
!37 = !{!35, !31, i64 0}
!38 = !{!39, !39, i64 0}
!39 = !{!"p2 _ZTS5Block", !29, i64 0}
!40 = distinct !{!40, !27}
!41 = distinct !{!41, !27}
!42 = !{!43, !43, i64 0}
!43 = !{!"p1 _ZTS4Cell", !16, i64 0}
!44 = !{!45, !43, i64 0}
!45 = !{!"Cell", !43, i64 0}
!46 = distinct !{!46, !47}
!47 = !{!"llvm.loop.unroll.disable"}
!48 = distinct !{!48, !27}
!49 = distinct !{!49, !27}
!50 = distinct !{!50, !27, !51, !52}
!51 = !{!"llvm.loop.isvectorized", i32 1}
!52 = !{!"llvm.loop.unroll.runtime.disable"}
!53 = distinct !{!53, !27, !52, !51}
!54 = distinct !{!54, !27}
!55 = distinct !{!55, !27, !51, !52}
!56 = distinct !{!56, !27, !52, !51}
!57 = distinct !{!57, !27}
!58 = distinct !{!58, !47}
!59 = distinct !{!59, !27}
!60 = distinct !{!60, !27}
!61 = distinct !{!61, !27}
!62 = distinct !{!62, !27}
!63 = distinct !{!63, !27, !51, !52}
!64 = distinct !{!64, !27, !52, !51}
!65 = distinct !{!65, !27}
!66 = distinct !{!66, !27}
!67 = distinct !{!67, !27}
!68 = distinct !{!68, !27}
!69 = distinct !{!69, !27}
!70 = distinct !{!70, !27}
!71 = !{!72, !23, i64 24}
!72 = !{!"List", !23, i64 0, !23, i64 8, !73, i64 16, !23, i64 24}
!73 = !{!"p1 long long", !16, i64 0}
!74 = !{!73, !73, i64 0}
!75 = !{!72, !23, i64 0}
!76 = !{!72, !73, i64 16}
!77 = !{!72, !23, i64 8}
!78 = distinct !{!78, !27}
!79 = distinct !{!79, !27}
!80 = distinct !{!80, !27}
!81 = distinct !{!81, !27}
!82 = distinct !{!82, !27}
!83 = distinct !{!83, !27}
!84 = distinct !{!84, !27, !85}
!85 = !{!"llvm.loop.peeled.count", i32 1}
!86 = distinct !{!86, !27, !85}
!87 = distinct !{!87, !27}
!88 = distinct !{!88, !27, !51, !52}
!89 = distinct !{!89, !27, !52, !51}
!90 = distinct !{!90, !27, !51, !52}
!91 = distinct !{!91, !27, !52, !51}
!92 = distinct !{!92, !27}
!93 = distinct !{!93, !27}
!94 = distinct !{!94, !27}
!95 = distinct !{!95, !27}
!96 = distinct !{!96, !27}
!97 = distinct !{!97, !27}
!98 = distinct !{!98, !27}
!99 = distinct !{!99, !27}
!100 = distinct !{!100, !27}
!101 = !{!102, !23, i64 48}
!102 = !{!"Map", !23, i64 0, !23, i64 8, !23, i64 16, !103, i64 24, !104, i64 32, !23, i64 40, !23, i64 48, !23, i64 56}
!103 = !{!"p1 _ZTS5Entry", !16, i64 0}
!104 = !{!"p1 int", !16, i64 0}
!105 = !{!102, !23, i64 56}
!106 = distinct !{!106, !27}
!107 = !{!102, !23, i64 0}
!108 = !{!102, !104, i64 32}
!109 = !{!102, !23, i64 40}
!110 = !{!102, !103, i64 24}
!111 = !{!112, !23, i64 16}
!112 = !{!"Entry", !23, i64 0, !23, i64 8, !23, i64 16}
!113 = !{!112, !23, i64 0}
!114 = !{!102, !23, i64 8}
!115 = !{!102, !23, i64 16}
!116 = distinct !{!116, !27}
!117 = !{i64 0, i64 8, !22, i64 8, i64 8, !22, i64 16, i64 8, !22}
!118 = distinct !{!118, !27}
!119 = distinct !{!119, !27}
!120 = distinct !{!120, !27}
!121 = !{!112, !23, i64 8}
!122 = distinct !{!122, !27}
!123 = distinct !{!123, !27}
!124 = distinct !{!124, !27}
!125 = distinct !{!125, !27}
!126 = distinct !{!126, !27}
!127 = distinct !{!127, !27}
!128 = distinct !{!128, !27}
!129 = distinct !{!129, !27}
!130 = distinct !{!130, !27}
!131 = distinct !{!131, !27, !51, !52}
!132 = distinct !{!132, !27, !52, !51}
!133 = distinct !{!133, !27}
!134 = distinct !{!134, !27}
!135 = distinct !{!135, !27, !85}
!136 = distinct !{!136, !27}
!137 = distinct !{!137, !27}
!138 = distinct !{!138, !27, !51, !52}
!139 = distinct !{!139, !27, !52, !51}
!140 = distinct !{!140, !27}
!141 = distinct !{!141, !27, !51, !52}
!142 = distinct !{!142, !27, !52, !51}
!143 = distinct !{!143, !27}
!144 = distinct !{!144, !27}
!145 = distinct !{!145, !27}
!146 = distinct !{!146, !27}
!147 = distinct !{!147, !27}
!148 = distinct !{!148, !27}
!149 = distinct !{!149, !27}
!150 = distinct !{!150, !27}
!151 = distinct !{!151, !27}
!152 = distinct !{!152, !27}
!153 = !{!154, !154, i64 0}
!154 = !{!"p2 omnipotent char", !29, i64 0}
!155 = !{!156, !156, i64 0}
!156 = !{!"p1 short", !16, i64 0}
!157 = distinct !{!157, !27}
!158 = distinct !{!158, !27}
!159 = distinct !{!159, !27}
!160 = !{!161, !162, i64 60}
!161 = !{!"_STARTUPINFOW", !162, i64 0, !156, i64 8, !156, i64 16, !156, i64 24, !162, i64 32, !162, i64 36, !162, i64 40, !162, i64 44, !162, i64 48, !162, i64 52, !162, i64 56, !162, i64 60, !25, i64 64, !25, i64 66, !20, i64 72, !16, i64 80, !16, i64 88, !16, i64 96}
!162 = !{!"long", !12, i64 0}
!163 = !{!161, !16, i64 80}
!164 = !{!161, !16, i64 96}
!165 = !{!161, !16, i64 88}
!166 = !{!162, !162, i64 0}
!167 = !{!168, !16, i64 0}
!168 = !{!"_PROCESS_INFORMATION", !16, i64 0, !16, i64 8, !162, i64 16, !162, i64 20}
!169 = !{!168, !16, i64 8}
!170 = !{!171, !23, i64 0}
!171 = !{!"timespec", !23, i64 0, !162, i64 8}
!172 = !{!171, !162, i64 8}
!173 = distinct !{!173, !27}
!174 = !{!175, !25, i64 14}
!175 = !{!"_SYSTEMTIME", !25, i64 0, !25, i64 2, !25, i64 4, !25, i64 6, !25, i64 8, !25, i64 10, !25, i64 12, !25, i64 14}
!176 = !{!16, !16, i64 0}
!177 = !{!178, !178, i64 0}
!178 = !{!"p1 _ZTS5Shape", !16, i64 0}
!179 = distinct !{!179, !27}
!180 = !{!181, !181, i64 0}
!181 = !{!"p1 _ZTS5Field", !16, i64 0}
!182 = distinct !{!182, !27}
!183 = !{!184, !20, i64 0}
!184 = !{!"Field", !20, i64 0, !20, i64 8, !33, i64 16}
!185 = !{!184, !20, i64 8}
!186 = !{!184, !33, i64 16}
!187 = distinct !{!187, !27}
!188 = !{!189, !20, i64 0}
!189 = !{!"Buffer", !20, i64 0, !23, i64 8, !23, i64 16}
!190 = distinct !{!190, !27}
!191 = distinct !{!191, !27}
!192 = distinct !{!192, !27}
!193 = !{!194, !23, i64 8}
!194 = !{!"Shape", !20, i64 0, !23, i64 8, !181, i64 16}
!195 = !{!194, !181, i64 16}
!196 = distinct !{!196, !27}
!197 = !{!189, !23, i64 8}
!198 = !{!199, !20, i64 0}
!199 = !{!"Reader", !20, i64 0, !20, i64 8, !20, i64 16, !11, i64 24, !11, i64 28}
!200 = !{!199, !20, i64 8}
!201 = !{!199, !20, i64 16}
!202 = !{!199, !11, i64 24}
!203 = !{!199, !11, i64 28}
!204 = distinct !{!204, !27}
!205 = distinct !{!205, !27}
!206 = !{!194, !20, i64 0}
!207 = distinct !{!207, !27}
!208 = distinct !{!208, !27}
!209 = !{i8 0, i8 2}
!210 = !{}
!211 = distinct !{!211, !27}
!212 = distinct !{!212, !27}
!213 = !{!214, !214, i64 0}
!214 = !{!"p1 _ZTS5Table", !16, i64 0}
!215 = !{!216, !20, i64 8}
!216 = !{!"Table", !214, i64 0, !20, i64 8, !16, i64 16, !178, i64 24, !23, i64 32, !20, i64 40}
!217 = distinct !{!217, !27}
!218 = !{!216, !16, i64 16}
!219 = !{!216, !178, i64 24}
!220 = !{!216, !20, i64 40}
!221 = !{!216, !23, i64 32}
!222 = distinct !{!222, !27}
!223 = distinct !{!223, !27}
!224 = distinct !{!224, !27}
!225 = distinct !{!225, !27}
!226 = distinct !{!226, !27}
!227 = distinct !{!227, !27}
!228 = distinct !{!228, !27}
!229 = distinct !{!229, !27}
!230 = distinct !{!230, !27}
!231 = distinct !{!231, !27}
!232 = distinct !{!232, !27}
!233 = distinct !{!233, !27}
!234 = distinct !{!234, !27}
!235 = distinct !{!235, !27}
!236 = !{!237, !20, i64 8}
!237 = !{!"Response", !23, i64 0, !20, i64 8, !238, i64 16}
!238 = !{!"p1 _ZTS3Map", !16, i64 0}
!239 = !{!237, !238, i64 16}
!240 = !{!237, !23, i64 0}
!241 = distinct !{!241, !27}
!242 = distinct !{!242, !27}
!243 = distinct !{!243, !27}
!244 = distinct !{!244, !27}
!245 = !{!246, !25, i64 0}
!246 = !{!"sockaddr_in", !25, i64 0, !25, i64 2, !247, i64 4, !12, i64 8}
!247 = !{!"in_addr", !12, i64 0}
!248 = !{!246, !25, i64 2}
!249 = !{!250, !250, i64 0}
!250 = !{!"p1 _ZTS10Connection", !16, i64 0}
!251 = !{!252, !23, i64 40}
!252 = !{!"Connection", !23, i64 0, !189, i64 8, !189, i64 32, !23, i64 56, !23, i64 64, !33, i64 72}
!253 = !{!252, !23, i64 16}
!254 = !{!252, !33, i64 72}
!255 = !{!252, !20, i64 8}
!256 = !{!257, !20, i64 0}
!257 = !{!"Request", !20, i64 0, !20, i64 8, !20, i64 16, !238, i64 24, !238, i64 32, !238, i64 40, !23, i64 48}
!258 = !{!257, !20, i64 16}
!259 = !{!257, !238, i64 24}
!260 = !{!257, !238, i64 32}
!261 = !{!257, !238, i64 40}
!262 = distinct !{!262, !27}
!263 = !{!257, !20, i64 8}
!264 = distinct !{!264, !27}
!265 = distinct !{!265, !27}
!266 = distinct !{!266, !27}
!267 = distinct !{!267, !27}
!268 = !{!257, !23, i64 48}
!269 = distinct !{!269, !27}
!270 = distinct !{!270, !27}
!271 = distinct !{!271, !27}
!272 = !{!273, !23, i64 0}
!273 = !{!"pollfd", !23, i64 0, !25, i64 8, !25, i64 10}
!274 = !{!273, !25, i64 8}
!275 = !{!252, !23, i64 64}
!276 = distinct !{!276, !27}
!277 = !{!252, !23, i64 0}
!278 = !{!252, !20, i64 32}
!279 = !{i64 0, i64 8, !22, i64 8, i64 8, !19, i64 16, i64 8, !22, i64 24, i64 8, !22, i64 32, i64 8, !19, i64 40, i64 8, !22, i64 48, i64 8, !22, i64 56, i64 8, !22, i64 64, i64 8, !22, i64 72, i64 1, !32}
!280 = distinct !{!280, !27}
!281 = !{!273, !25, i64 10}
!282 = distinct !{!282, !27}
!283 = distinct !{!283, !27}
!284 = !{!252, !23, i64 56}
!285 = distinct !{!285, !27}
!286 = distinct !{!286, !27}
!287 = distinct !{!287, !27}
!288 = !{!35, !23, i64 8}
!289 = distinct !{!289, !27}
!290 = !{!35, !23, i64 16}
!291 = distinct !{!291, !47}
!292 = distinct !{!292, !27}
!293 = !{!35, !23, i64 24}
!294 = distinct !{!294, !27}
!295 = !{!35, !33, i64 32}
!296 = distinct !{!296, !27}
!297 = distinct !{!297, !27}
!298 = distinct !{!298, !27}
!299 = !{!189, !23, i64 16}
!300 = distinct !{!300, !27}
!301 = distinct !{!301, !27}
!302 = distinct !{!302, !27}
!303 = distinct !{!303, !27}
!304 = distinct !{!304, !27}
!305 = distinct !{!305, !27}
!306 = distinct !{!306, !27}
!307 = distinct !{!307, !27}
!308 = distinct !{!308, !27}
!309 = distinct !{!309, !27}
!310 = distinct !{!310, !27}
!311 = distinct !{!311, !27}

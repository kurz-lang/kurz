; translated from runtime.c 156440276
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux5.10.0-gnu2.28.0"

%struct.pollfd = type { i32, i16, i16 }
%struct.Connection = type { i32, %struct.Buffer, %struct.Buffer, i64, i64, i8, ptr, i8, i8 }
%struct.Buffer = type { ptr, i64, i64 }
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
%struct.Shape = type { ptr, i64, ptr }
%struct.Field = type { ptr, ptr, i8 }
%struct.Reader = type { ptr, ptr, ptr, i32, i32 }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { i32 }
%struct.Job = type { ptr, i64, i64 }

@trying = internal unnamed_addr global ptr null, align 8
@problem = internal global ptr null, align 8
@file_names = internal unnamed_addr global ptr null, align 8
@.str = private unnamed_addr constant [47 x i8] c"the status in fail is a number from 400 to 599\00", align 1
@next_status = internal unnamed_addr global i32 500, align 4
@.str.1 = private unnamed_addr constant [32 x i8] c"this is nothing, so it has no \22\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"\22\00", align 1
@.str.3 = private unnamed_addr constant [40 x i8] c"\22 is nothing here, but it needs a value\00", align 1
@problem_line = internal unnamed_addr global i32 0, align 4
@problem_status = internal unnamed_addr global i32 0, align 4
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
@.str.43 = private unnamed_addr constant [2 x i8] c":\00", align 1
@.str.44 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.45 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.46 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.47 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.48 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.49 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.50 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.51 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.52 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@set_default = internal unnamed_addr global ptr null, align 8
@shapes = internal unnamed_addr global ptr null, align 8
@shape_count = internal unnamed_addr global i64 0, align 8
@.str.53 = private unnamed_addr constant [12 x i8] c"postgres://\00", align 1
@.str.54 = private unnamed_addr constant [14 x i8] c"postgresql://\00", align 1
@.str.55 = private unnamed_addr constant [9 x i8] c":memory:\00", align 1
@tables = internal unnamed_addr global ptr null, align 8
@sql_open_v2 = internal unnamed_addr global ptr null, align 8
@.str.56 = private unnamed_addr constant [26 x i8] c"cannot open the database \00", align 1
@sql_errmsg = internal unnamed_addr global ptr null, align 8
@sql_busy_timeout = internal unnamed_addr global ptr null, align 8
@.str.57 = private unnamed_addr constant [28 x i8] c"CREATE TABLE IF NOT EXISTS \00", align 1
@.str.58 = private unnamed_addr constant [3 x i8] c"id\00", align 1
@.str.59 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.60 = private unnamed_addr constant [3 x i8] c" (\00", align 1
@.str.61 = private unnamed_addr constant [35 x i8] c" INTEGER PRIMARY KEY AUTOINCREMENT\00", align 1
@.str.62 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.63 = private unnamed_addr constant [19 x i8] c"PRAGMA table_info(\00", align 1
@.str.64 = private unnamed_addr constant [24 x i8] c"cannot read the table: \00", align 1
@sql_column_text = internal unnamed_addr global ptr null, align 8
@.str.65 = private unnamed_addr constant [13 x i8] c"ALTER TABLE \00", align 1
@.str.66 = private unnamed_addr constant [13 x i8] c" ADD COLUMN \00", align 1
@.str.67 = private unnamed_addr constant [8 x i8] c"SELECT \00", align 1
@.str.68 = private unnamed_addr constant [7 x i8] c" FROM \00", align 1
@.str.69 = private unnamed_addr constant [10 x i8] c"order by \00", align 1
@.str.70 = private unnamed_addr constant [7 x i8] c"limit \00", align 1
@.str.71 = private unnamed_addr constant [9 x i8] c" WHERE (\00", align 1
@.str.72 = private unnamed_addr constant [13 x i8] c" ORDER BY id\00", align 1
@.str.73 = private unnamed_addr constant [32 x i8] c"this condition is not correct: \00", align 1
@sql_bind_parameter_count = internal unnamed_addr global ptr null, align 8
@sql_finalize = internal unnamed_addr global ptr null, align 8
@.str.74 = private unnamed_addr constant [56 x i8] c"this condition has %d question marks, but got %d values\00", align 1
@.str.75 = private unnamed_addr constant [13 x i8] c"INSERT INTO \00", align 1
@.str.76 = private unnamed_addr constant [4 x i8] c", ?\00", align 1
@.str.77 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.str.78 = private unnamed_addr constant [11 x i8] c") VALUES (\00", align 1
@.str.79 = private unnamed_addr constant [16 x i8] c" DEFAULT VALUES\00", align 1
@.str.80 = private unnamed_addr constant [26 x i8] c"cannot add to the table: \00", align 1
@sql_last_insert_rowid = internal unnamed_addr global ptr null, align 8
@.str.81 = private unnamed_addr constant [8 x i8] c"UPDATE \00", align 1
@.str.82 = private unnamed_addr constant [6 x i8] c" SET \00", align 1
@.str.83 = private unnamed_addr constant [5 x i8] c" = ?\00", align 1
@.str.84 = private unnamed_addr constant [14 x i8] c" WHERE id = ?\00", align 1
@.str.85 = private unnamed_addr constant [27 x i8] c"cannot save to the table: \00", align 1
@sql_bind_int64 = internal unnamed_addr global ptr null, align 8
@sql_changes = internal unnamed_addr global ptr null, align 8
@.str.86 = private unnamed_addr constant [13 x i8] c"DELETE FROM \00", align 1
@.str.87 = private unnamed_addr constant [15 x i8] c" WHERE id = $1\00", align 1
@.str.88 = private unnamed_addr constant [26 x i8] c"cannot change the table: \00", align 1
@.str.89 = private unnamed_addr constant [22 x i8] c"SELECT COUNT(*) FROM \00", align 1
@pg_PQgetvalue = internal unnamed_addr global ptr null, align 8
@pg_PQclear = internal unnamed_addr global ptr null, align 8
@sql_column_int64 = internal unnamed_addr global ptr null, align 8
@.str.90 = private unnamed_addr constant [15 x i8] c"SAVEPOINT kurz\00", align 1
@.str.91 = private unnamed_addr constant [13 x i8] c"RELEASE kurz\00", align 1
@.str.92 = private unnamed_addr constant [31 x i8] c"ROLLBACK TO kurz; RELEASE kurz\00", align 1
@.str.93 = private unnamed_addr constant [9 x i8] c"https://\00", align 1
@.str.94 = private unnamed_addr constant [8 x i8] c"http://\00", align 1
@.str.95 = private unnamed_addr constant [7 x i8] c" \22\\\09\0D\0A\00", align 1
@.str.96 = private unnamed_addr constant [63 x i8] c"\22 is not a web address; it must start with https:// or http://\00", align 1
@.str.97 = private unnamed_addr constant [42 x i8] c"this is not a method, such as GET or POST\00", align 1
@.str.98 = private unnamed_addr constant [4 x i8] c"GET\00", align 1
@.str.99 = private unnamed_addr constant [13 x i8] c"content-type\00", align 1
@.str.100 = private unnamed_addr constant [32 x i8] c"Content-Type: application/json\0A\00", align 1
@.str.101 = private unnamed_addr constant [41 x i8] c"Content-Type: text/plain; charset=utf-8\0A\00", align 1
@.str.102 = private unnamed_addr constant [6 x i8] c"/sent\00", align 1
@.str.103 = private unnamed_addr constant [9 x i8] c"/headers\00", align 1
@.str.104 = private unnamed_addr constant [8 x i8] c"/answer\00", align 1
@.str.105 = private unnamed_addr constant [16 x i8] c"/answer_headers\00", align 1
@.str.106 = private unnamed_addr constant [5 x i8] c"/log\00", align 1
@.str.107 = private unnamed_addr constant [5 x i8] c"curl\00", align 1
@.str.108 = private unnamed_addr constant [3 x i8] c"-q\00", align 1
@.str.109 = private unnamed_addr constant [4 x i8] c"-sS\00", align 1
@.str.110 = private unnamed_addr constant [10 x i8] c"--globoff\00", align 1
@.str.111 = private unnamed_addr constant [11 x i8] c"--max-time\00", align 1
@.str.112 = private unnamed_addr constant [3 x i8] c"60\00", align 1
@.str.113 = private unnamed_addr constant [8 x i8] c"--proto\00", align 1
@.str.114 = private unnamed_addr constant [12 x i8] c"=http,https\00", align 1
@.str.115 = private unnamed_addr constant [14 x i8] c"--proto-redir\00", align 1
@.str.116 = private unnamed_addr constant [3 x i8] c"-H\00", align 1
@.str.117 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.str.118 = private unnamed_addr constant [3 x i8] c"-D\00", align 1
@.str.119 = private unnamed_addr constant [3 x i8] c"-o\00", align 1
@.str.120 = private unnamed_addr constant [6 x i8] c"--url\00", align 1
@.str.121 = private unnamed_addr constant [5 x i8] c"HEAD\00", align 1
@.str.122 = private unnamed_addr constant [3 x i8] c"-I\00", align 1
@.str.123 = private unnamed_addr constant [3 x i8] c"-X\00", align 1
@.str.124 = private unnamed_addr constant [3 x i8] c"-L\00", align 1
@.str.125 = private unnamed_addr constant [14 x i8] c"--data-binary\00", align 1
@.str.126 = private unnamed_addr constant [62 x i8] c"the web needs the program curl, which is not on this computer\00", align 1
@.str.127 = private unnamed_addr constant [3 x i8] c") \00", align 1
@.str.128 = private unnamed_addr constant [14 x i8] c"cannot reach \00", align 1
@.str.129 = private unnamed_addr constant [21 x i8] c"something went wrong\00", align 1
@.str.130 = private unnamed_addr constant [26 x i8] c" did not answer with text\00", align 1
@.str.131 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1
@.str.132 = private unnamed_addr constant [6 x i8] c"HTTP/\00", align 1
@tls_SSL_new = internal unnamed_addr global ptr null, align 8
@.str.133 = private unnamed_addr constant [213 x i8] c"HTTPS needs OpenSSL 3. On Linux, install the package libssl3 (or openssl); on a Mac: brew install openssl@3; on Windows, put libssl-3-x64.dll and libcrypto-3-x64.dll beside the program, or install Git for Windows\00", align 1
@tls_SSL_CTX_new = internal unnamed_addr global ptr null, align 8
@tls_TLS_server_method = internal unnamed_addr global ptr null, align 8
@.str.134 = private unnamed_addr constant [21 x i8] c"OpenSSL cannot start\00", align 1
@tls_SSL_CTX_ctrl = internal unnamed_addr global ptr null, align 8
@.str.135 = private unnamed_addr constant [30 x i8] c"there is no certificate file \00", align 1
@.str.136 = private unnamed_addr constant [22 x i8] c"there is no key file \00", align 1
@tls_SSL_CTX_use_certificate_chain_file = internal unnamed_addr global ptr null, align 8
@.str.137 = private unnamed_addr constant [81 x i8] c" is not a certificate in PEM form, which starts with -----BEGIN CERTIFICATE-----\00", align 1
@tls_SSL_CTX_use_PrivateKey_file = internal unnamed_addr global ptr null, align 8
@.str.138 = private unnamed_addr constant [73 x i8] c" is not a private key in PEM form without a password, or not the key of \00", align 1
@tls_SSL_CTX_check_private_key = internal unnamed_addr global ptr null, align 8
@.str.139 = private unnamed_addr constant [20 x i8] c" is not the key of \00", align 1
@tls_context = internal unnamed_addr global ptr null, align 8
@.str.140 = private unnamed_addr constant [35 x i8] c"a port is a number from 1 to 65535\00", align 1
@.str.141 = private unnamed_addr constant [10 x i8] c"localhost\00", align 1
@.str.142 = private unnamed_addr constant [10 x i8] c"127.0.0.1\00", align 1
@.str.143 = private unnamed_addr constant [94 x i8] c"the address must be like \22127.0.0.1\22, or \220.0.0.0\22 for every computer that can reach this one\00", align 1
@listener = internal unnamed_addr global i32 -1, align 4
@.str.144 = private unnamed_addr constant [49 x i8] c"cannot use port %d; is another program using it?\00", align 1
@.str.145 = private unnamed_addr constant [46 x i8] c"Serving on %s://%s:%d (press Ctrl+C to stop)\0A\00", align 1
@.str.146 = private unnamed_addr constant [6 x i8] c"https\00", align 1
@.str.147 = private unnamed_addr constant [5 x i8] c"http\00", align 1
@.str.148 = private unnamed_addr constant [8 x i8] c"0.0.0.0\00", align 1
@logs_requests = internal unnamed_addr global i8 1, align 4
@.str.149 = private unnamed_addr constant [5 x i8] c" \0D\0A,\00", align 1
@.str.150 = private unnamed_addr constant [73 x i8] c"allow_origin needs one site, such as \22https://myapp.com\22, or \22*\22 for all\00", align 1
@allowed_origins = internal unnamed_addr global ptr null, align 8
@.str.151 = private unnamed_addr constant [89 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~!$&'()*+/:<=>?@[]^`{|}\00", align 1
@.str.152 = private unnamed_addr constant [7 x i8] c"%%%02X\00", align 1
@rt_next_request.waiting = internal global [1001 x %struct.pollfd] zeroinitializer, align 4
@asking = internal unnamed_addr global ptr null, align 8
@connection_count = internal unnamed_addr global i32 0, align 4
@next_turn = internal unnamed_addr global i32 0, align 4
@connections = internal global [1000 x %struct.Connection] zeroinitializer, align 8
@asking_head = internal unnamed_addr global i8 0, align 4
@.str.153 = private unnamed_addr constant [30 x i8] c"access-control-request-method\00", align 1
@.str.154 = private unnamed_addr constant [8 x i8] c"OPTIONS\00", align 1
@.str.155 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Methods\00", align 1
@.str.156 = private unnamed_addr constant [30 x i8] c"GET, POST, PUT, PATCH, DELETE\00", align 1
@.str.157 = private unnamed_addr constant [31 x i8] c"access-control-request-headers\00", align 1
@.str.158 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Headers\00", align 1
@.str.159 = private unnamed_addr constant [23 x i8] c"Access-Control-Max-Age\00", align 1
@.str.160 = private unnamed_addr constant [6 x i8] c"86400\00", align 1
@route = internal unnamed_addr global ptr @.str.9, align 8
@.str.161 = private unnamed_addr constant [13 x i8] c"Content-Type\00", align 1
@.str.162 = private unnamed_addr constant [17 x i8] c"application/json\00", align 1
@.str.163 = private unnamed_addr constant [53 x i8] c"the status of a response is a number from 200 to 599\00", align 1
@.str.164 = private unnamed_addr constant [14 x i8] c"%s (%llu ms)\0A\00", align 1
@asked_at = internal unnamed_addr global i64 0, align 8
@.str.165 = private unnamed_addr constant [79 x i8] c"this upload is gone: uploads can only be saved while their request is answered\00", align 1
@.str.166 = private unnamed_addr constant [10 x i8] c"error in \00", align 1
@.str.167 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.168 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.169 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [20 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 144, i16 192, i16 272, i16 384, i16 528, i16 768, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 2
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 1
@stack_low = internal unnamed_addr global ptr null, align 8
@.str.170 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.171 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@.str.172 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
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
@.str.173 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.174 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.175 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.176 = private unnamed_addr constant [36 x i8] c"there is no item %ld; there are %ld\00", align 1
@.str.177 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.178 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.179 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.180 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.181 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.182 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.183 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.184 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.185 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 8
@.str.186 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.187 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.188 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@stdin = external local_unnamed_addr global ptr, align 8
@.str.189 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.190 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.191 = private unnamed_addr constant [5 x i8] c" on \00", align 1
@.str.192 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.193 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@.str.194 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 4
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 4
@.str.195 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.196 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.197 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.198 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.199 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.200 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1
@.str.201 = private unnamed_addr constant [53 x i8] c"this is too deep for JSON; does a model hold itself?\00", align 1
@.str.202 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.203 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.204 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.205 = private unnamed_addr constant [5 x i8] c"text\00", align 1
@.str.206 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.207 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.208 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.209 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.210 = private unnamed_addr constant [5 x i8] c"Time\00", align 1
@.str.211 = private unnamed_addr constant [3 x i8] c"\\n\00", align 1
@.str.212 = private unnamed_addr constant [3 x i8] c"\\t\00", align 1
@.str.213 = private unnamed_addr constant [3 x i8] c"\\r\00", align 1
@.str.214 = private unnamed_addr constant [7 x i8] c"\\u%04x\00", align 1
@.str.215 = private unnamed_addr constant [5 x i8] c"]}:?\00", align 1
@.str.216 = private unnamed_addr constant [42 x i8] c"%04lld-%02lld-%02lld %02lld:%02lld:%02lld\00", align 1
@.str.217 = private unnamed_addr constant [13 x i8] c"needs a list\00", align 1
@.str.218 = private unnamed_addr constant [12 x i8] c"needs a map\00", align 1
@.str.219 = private unnamed_addr constant [52 x i8] c"is not a whole number, but the keys of this map are\00", align 1
@.str.220 = private unnamed_addr constant [11 x i8] c"needs text\00", align 1
@.str.221 = private unnamed_addr constant [20 x i8] c"needs true or false\00", align 1
@.str.222 = private unnamed_addr constant [21 x i8] c"needs a whole number\00", align 1
@.str.223 = private unnamed_addr constant [15 x i8] c"needs a number\00", align 1
@.str.224 = private unnamed_addr constant [13 x i8] c"is too large\00", align 1
@.str.225 = private unnamed_addr constant [65 x i8] c"needs a date as text, such as \222026-12-21\22 or \222026-12-21 14:30\22\00", align 1
@.str.226 = private unnamed_addr constant [3 x i8] c"\22 \00", align 1
@.str.227 = private unnamed_addr constant [8 x i8] c" (line \00", align 1
@.str.228 = private unnamed_addr constant [14 x i8] c" of the JSON)\00", align 1
@.str.229 = private unnamed_addr constant [21 x i8] c"the JSON is too deep\00", align 1
@.str.230 = private unnamed_addr constant [17 x i8] c"\22\22\\\\//b\08f\0Cn\0Ar\0Dt\09\00", align 1
@.str.231 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.232 = private unnamed_addr constant [9 x i8] c"needs a \00", align 1
@.str.233 = private unnamed_addr constant [11 x i8] c"is missing\00", align 1
@.str.234 = private unnamed_addr constant [24 x i8] c"the JSON ends too early\00", align 1
@.str.235 = private unnamed_addr constant [29 x i8] c"the JSON is not correct at: \00", align 1
@pg_PQconnectdb = internal unnamed_addr global ptr null, align 8
@pg_PQstatus = internal unnamed_addr global ptr null, align 8
@pg_PQerrorMessage = internal unnamed_addr global ptr null, align 8
@.str.236 = private unnamed_addr constant [27 x i8] c"there is too little memory\00", align 1
@pg_PQfinish = internal unnamed_addr global ptr null, align 8
@.str.237 = private unnamed_addr constant [19 x i8] c"cannot connect to \00", align 1
@.str.238 = private unnamed_addr constant [35 x i8] c"SET client_min_messages TO warning\00", align 1
@.str.239 = private unnamed_addr constant [23 x i8] c" BIGSERIAL PRIMARY KEY\00", align 1
@.str.240 = private unnamed_addr constant [6 x i8] c" TEXT\00", align 1
@.str.241 = private unnamed_addr constant [18 x i8] c" DOUBLE PRECISION\00", align 1
@.str.242 = private unnamed_addr constant [8 x i8] c" BIGINT\00", align 1
@.str.243 = private unnamed_addr constant [109 x i8] c"SELECT column_name FROM information_schema.columns WHERE table_schema = current_schema() AND table_name = $1\00", align 1
@pg_PQntuples = internal unnamed_addr global ptr null, align 8
@.str.244 = private constant [11 x i8] c"libpq.so.5\00", align 1
@.str.245 = private constant [42 x i8] c"/opt/homebrew/opt/libpq/lib/libpq.5.dylib\00", align 1
@.str.246 = private constant [39 x i8] c"/usr/local/opt/libpq/lib/libpq.5.dylib\00", align 1
@.str.247 = private constant [70 x i8] c"/Applications/Postgres.app/Contents/Versions/latest/lib/libpq.5.dylib\00", align 1
@.str.248 = private constant [64 x i8] c"/opt/homebrew/opt/postgresql@17/lib/postgresql@17/libpq.5.dylib\00", align 1
@.str.249 = private constant [64 x i8] c"/opt/homebrew/opt/postgresql@16/lib/postgresql@16/libpq.5.dylib\00", align 1
@__const.load_postgres.places.rel = private unnamed_addr constant [6 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.244 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.245 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.246 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.247 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.248 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.249 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32)], align 4
@.str.250 = private unnamed_addr constant [205 x i8] c"tables in PostgreSQL need libpq. On Linux, install the package libpq5 (or libpq); on a Mac: brew install libpq; on Windows, install PostgreSQL, or put libpq.dll and the files beside it next to the program\00", align 1
@.str.251 = private unnamed_addr constant [12 x i8] c"PQconnectdb\00", align 1
@.str.252 = private unnamed_addr constant [9 x i8] c"PQstatus\00", align 1
@.str.253 = private unnamed_addr constant [15 x i8] c"PQerrorMessage\00", align 1
@.str.254 = private unnamed_addr constant [13 x i8] c"PQexecParams\00", align 1
@pg_PQexecParams = internal unnamed_addr global ptr null, align 8
@.str.255 = private unnamed_addr constant [15 x i8] c"PQresultStatus\00", align 1
@pg_PQresultStatus = internal unnamed_addr global ptr null, align 8
@.str.256 = private unnamed_addr constant [10 x i8] c"PQntuples\00", align 1
@.str.257 = private unnamed_addr constant [11 x i8] c"PQgetvalue\00", align 1
@.str.258 = private unnamed_addr constant [12 x i8] c"PQgetisnull\00", align 1
@pg_PQgetisnull = internal unnamed_addr global ptr null, align 8
@.str.259 = private unnamed_addr constant [12 x i8] c"PQcmdTuples\00", align 1
@pg_PQcmdTuples = internal unnamed_addr global ptr null, align 8
@.str.260 = private unnamed_addr constant [19 x i8] c"PQresultErrorField\00", align 1
@pg_PQresultErrorField = internal unnamed_addr global ptr null, align 8
@.str.261 = private unnamed_addr constant [8 x i8] c"PQclear\00", align 1
@.str.262 = private unnamed_addr constant [9 x i8] c"PQfinish\00", align 1
@.str.263 = private unnamed_addr constant [31 x i8] c"this libpq is too old for Kurz\00", align 1
@.str.264 = private unnamed_addr constant [4 x i8] c"://\00", align 1
@.str.265 = private unnamed_addr constant [30 x i8] c"the database cannot do this: \00", align 1
@.str.266 = private unnamed_addr constant [16 x i8] c"libsqlite3.so.0\00", align 1
@.str.267 = private unnamed_addr constant [109 x i8] c"tables need SQLite, which is not on this computer; on Linux, install the package libsqlite3-0 or sqlite-libs\00", align 1
@.str.268 = private unnamed_addr constant [16 x i8] c"sqlite3_open_v2\00", align 1
@.str.269 = private unnamed_addr constant [13 x i8] c"sqlite3_exec\00", align 1
@sql_exec = internal unnamed_addr global ptr null, align 8
@.str.270 = private unnamed_addr constant [19 x i8] c"sqlite3_prepare_v2\00", align 1
@sql_prepare_v2 = internal unnamed_addr global ptr null, align 8
@.str.271 = private unnamed_addr constant [19 x i8] c"sqlite3_bind_int64\00", align 1
@.str.272 = private unnamed_addr constant [20 x i8] c"sqlite3_bind_double\00", align 1
@sql_bind_double = internal unnamed_addr global ptr null, align 8
@.str.273 = private unnamed_addr constant [18 x i8] c"sqlite3_bind_text\00", align 1
@sql_bind_text = internal unnamed_addr global ptr null, align 8
@.str.274 = private unnamed_addr constant [29 x i8] c"sqlite3_bind_parameter_count\00", align 1
@.str.275 = private unnamed_addr constant [13 x i8] c"sqlite3_step\00", align 1
@sql_step = internal unnamed_addr global ptr null, align 8
@.str.276 = private unnamed_addr constant [17 x i8] c"sqlite3_finalize\00", align 1
@.str.277 = private unnamed_addr constant [16 x i8] c"sqlite3_changes\00", align 1
@.str.278 = private unnamed_addr constant [21 x i8] c"sqlite3_busy_timeout\00", align 1
@.str.279 = private unnamed_addr constant [20 x i8] c"sqlite3_column_type\00", align 1
@sql_column_type = internal unnamed_addr global ptr null, align 8
@.str.280 = private unnamed_addr constant [21 x i8] c"sqlite3_column_int64\00", align 1
@.str.281 = private unnamed_addr constant [22 x i8] c"sqlite3_column_double\00", align 1
@sql_column_double = internal unnamed_addr global ptr null, align 8
@.str.282 = private unnamed_addr constant [20 x i8] c"sqlite3_column_text\00", align 1
@.str.283 = private unnamed_addr constant [26 x i8] c"sqlite3_last_insert_rowid\00", align 1
@.str.284 = private unnamed_addr constant [15 x i8] c"sqlite3_errmsg\00", align 1
@.str.285 = private unnamed_addr constant [6 x i8] c" REAL\00", align 1
@.str.286 = private unnamed_addr constant [9 x i8] c" INTEGER\00", align 1
@.str.287 = private unnamed_addr constant [27 x i8] c"UNIQUE constraint failed: \00", align 1
@.str.288 = private unnamed_addr constant [3 x i8] c" ,\00", align 1
@.str.289 = private unnamed_addr constant [6 x i8] c" and \00", align 1
@.str.290 = private unnamed_addr constant [9 x i8] c"another \00", align 1
@.str.291 = private unnamed_addr constant [19 x i8] c" already has this \00", align 1
@.str.292 = private unnamed_addr constant [4 x i8] c"$%d\00", align 1
@.str.293 = private unnamed_addr constant [2 x i8] c"1\00", align 1
@.str.294 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.295 = private unnamed_addr constant [6 x i8] c"%.17g\00", align 1
@.str.296 = private unnamed_addr constant [13 x i8] c"there is no \00", align 1
@.str.297 = private unnamed_addr constant [14 x i8] c" with the id \00", align 1
@.str.298 = private unnamed_addr constant [6 x i8] c"%s$%d\00", align 1
@.str.299 = private unnamed_addr constant [14 x i8] c" RETURNING id\00", align 1
@.str.300 = private unnamed_addr constant [79 x i8] c"SELECT setval(pg_get_serial_sequence($1, 'id'), GREATEST((SELECT MAX(id) FROM \00", align 1
@.str.301 = private unnamed_addr constant [7 x i8] c"), 1))\00", align 1
@.str.302 = private unnamed_addr constant [7 x i8] c" = $%d\00", align 1
@.str.303 = private unnamed_addr constant [16 x i8] c" WHERE id = $%d\00", align 1
@.str.304 = private unnamed_addr constant [35 x i8] c"CREATE UNIQUE INDEX IF NOT EXISTS \00", align 1
@.str.305 = private unnamed_addr constant [28 x i8] c"CREATE INDEX IF NOT EXISTS \00", align 1
@.str.306 = private unnamed_addr constant [16 x i8] c" has no field \22\00", align 1
@.str.307 = private unnamed_addr constant [2 x i8] c"_\00", align 1
@.str.308 = private unnamed_addr constant [48 x i8] c"this needs the names of fields, such as \22email\22\00", align 1
@.str.309 = private unnamed_addr constant [8 x i8] c"_unique\00", align 1
@.str.310 = private unnamed_addr constant [7 x i8] c"_index\00", align 1
@.str.311 = private unnamed_addr constant [5 x i8] c" ON \00", align 1
@.str.312 = private unnamed_addr constant [13 x i8] c"cannot make \00", align 1
@.str.313 = private unnamed_addr constant [30 x i8] c" unique, because some of the \00", align 1
@.str.314 = private unnamed_addr constant [24 x i8] c" items already share it\00", align 1
@.str.315 = private unnamed_addr constant [6 x i8] c"23505\00", align 1
@.str.316 = private unnamed_addr constant [6 x i8] c"Key (\00", align 1
@.str.317 = private unnamed_addr constant [6 x i8] c"value\00", align 1
@.str.318 = private unnamed_addr constant [7 x i8] c"ERROR:\00", align 1
@.str.319 = private unnamed_addr constant [17 x i8] c"SAVEPOINT kurz%d\00", align 1
@.str.320 = private unnamed_addr constant [6 x i8] c"BEGIN\00", align 1
@.str.321 = private unnamed_addr constant [25 x i8] c"RELEASE SAVEPOINT kurz%d\00", align 1
@.str.322 = private unnamed_addr constant [7 x i8] c"COMMIT\00", align 1
@.str.323 = private unnamed_addr constant [29 x i8] c"ROLLBACK TO SAVEPOINT kurz%d\00", align 1
@.str.324 = private unnamed_addr constant [9 x i8] c"ROLLBACK\00", align 1
@.str.325 = private unnamed_addr constant [78 x i8] c"!#$%&'*+-.^_`|~0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00", align 1
@.str.326 = private unnamed_addr constant [11 x i8] c"set-cookie\00", align 1
@.str.327 = private unnamed_addr constant [2 x i8] c"\0D\00", align 1
@.str.328 = private unnamed_addr constant [29 x i8] c"this header is not allowed: \00", align 1
@.str.329 = private unnamed_addr constant [31 x i8] c"cannot make a temporary folder\00", align 1
@.str.330 = private constant [12 x i8] c"libssl.so.3\00", align 1
@.str.331 = private constant [47 x i8] c"/opt/homebrew/opt/openssl@3/lib/libssl.3.dylib\00", align 1
@.str.332 = private constant [44 x i8] c"/usr/local/opt/openssl@3/lib/libssl.3.dylib\00", align 1
@__const.load_tls.places.rel = private unnamed_addr constant [3 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.330 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.331 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.332 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32)], align 4
@.str.333 = private unnamed_addr constant [18 x i8] c"TLS_server_method\00", align 1
@.str.334 = private unnamed_addr constant [12 x i8] c"SSL_CTX_new\00", align 1
@.str.335 = private unnamed_addr constant [13 x i8] c"SSL_CTX_ctrl\00", align 1
@.str.336 = private unnamed_addr constant [35 x i8] c"SSL_CTX_use_certificate_chain_file\00", align 1
@.str.337 = private unnamed_addr constant [28 x i8] c"SSL_CTX_use_PrivateKey_file\00", align 1
@.str.338 = private unnamed_addr constant [26 x i8] c"SSL_CTX_check_private_key\00", align 1
@.str.339 = private unnamed_addr constant [8 x i8] c"SSL_new\00", align 1
@.str.340 = private unnamed_addr constant [11 x i8] c"SSL_set_fd\00", align 1
@tls_SSL_set_fd = internal unnamed_addr global ptr null, align 8
@.str.341 = private unnamed_addr constant [21 x i8] c"SSL_set_accept_state\00", align 1
@tls_SSL_set_accept_state = internal unnamed_addr global ptr null, align 8
@.str.342 = private unnamed_addr constant [17 x i8] c"SSL_do_handshake\00", align 1
@tls_SSL_do_handshake = internal unnamed_addr global ptr null, align 8
@.str.343 = private unnamed_addr constant [9 x i8] c"SSL_read\00", align 1
@tls_SSL_read = internal unnamed_addr global ptr null, align 8
@.str.344 = private unnamed_addr constant [10 x i8] c"SSL_write\00", align 1
@tls_SSL_write = internal unnamed_addr global ptr null, align 8
@.str.345 = private unnamed_addr constant [14 x i8] c"SSL_get_error\00", align 1
@tls_SSL_get_error = internal unnamed_addr global ptr null, align 8
@.str.346 = private unnamed_addr constant [9 x i8] c"SSL_free\00", align 1
@tls_SSL_free = internal unnamed_addr global ptr null, align 8
@job_count = internal unnamed_addr global i32 -1, align 4
@jobs = internal unnamed_addr global ptr null, align 8
@.str.347 = private unnamed_addr constant [7 x i8] c"EVERY \00", align 1
@.str.348 = private constant [7 x i8] c"second\00", align 1
@.str.349 = private constant [8 x i8] c"seconds\00", align 1
@.str.350 = private constant [7 x i8] c"minute\00", align 1
@.str.351 = private constant [8 x i8] c"minutes\00", align 1
@.str.352 = private constant [5 x i8] c"hour\00", align 1
@.str.353 = private constant [6 x i8] c"hours\00", align 1
@.str.354 = private constant [4 x i8] c"day\00", align 1
@.str.355 = private constant [5 x i8] c"days\00", align 1
@__const.find_jobs.units.rel = private unnamed_addr constant [8 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.348 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.349 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.350 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.351 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.352 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.353 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.354 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.355 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32)], align 4
@__const.find_jobs.sizes = private unnamed_addr constant [8 x i64] [i64 1, i64 1, i64 60, i64 60, i64 3600, i64 3600, i64 86400, i64 86400], align 8
@.str.356 = private unnamed_addr constant [9 x i8] c"error: \22\00", align 1
@.str.357 = private unnamed_addr constant [73 x i8] c"\22 must be like \22EVERY 10 minutes\22, with seconds, minutes, hours or days\0A\00", align 1
@.str.358 = private unnamed_addr constant [5 x i8] c"\0D\0A\0D\0A\00", align 1
@.str.359 = private unnamed_addr constant [4 x i8] c" \0D\0A\00", align 1
@.str.360 = private unnamed_addr constant [11 x i8] c"HTTP/1.0\0D\0A\00", align 1
@.str.361 = private unnamed_addr constant [11 x i8] c"HTTP/1.1\0D\0A\00", align 1
@.str.362 = private unnamed_addr constant [18 x i8] c"transfer-encoding\00", align 1
@.str.363 = private unnamed_addr constant [15 x i8] c"content-length\00", align 1
@.str.364 = private unnamed_addr constant [7 x i8] c"expect\00", align 1
@.str.365 = private unnamed_addr constant [13 x i8] c"100-continue\00", align 1
@.str.366 = private unnamed_addr constant [26 x i8] c"HTTP/1.1 100 Continue\0D\0A\0D\0A\00", align 1
@.str.367 = private unnamed_addr constant [7 x i8] c"cookie\00", align 1
@.str.368 = private unnamed_addr constant [18 x i8] c"x-forwarded-proto\00", align 1
@through_https = internal unnamed_addr global i8 0, align 4
@wished_tag = internal global [128 x i8] zeroinitializer, align 1
@.str.369 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.370 = private unnamed_addr constant [14 x i8] c"if-none-match\00", align 1
@asking_origin = internal global [256 x i8] zeroinitializer, align 4
@.str.371 = private unnamed_addr constant [7 x i8] c"origin\00", align 1
@asked_method = internal global [16 x i8] zeroinitializer, align 4
@asked_path = internal global [200 x i8] zeroinitializer, align 1
@.str.372 = private unnamed_addr constant [20 x i8] c"multipart/form-data\00", align 1
@.str.373 = private unnamed_addr constant [9 x i8] c"boundary\00", align 1
@.str.374 = private unnamed_addr constant [34 x i8] c"application/x-www-form-urlencoded\00", align 1
@.str.375 = private unnamed_addr constant [25 x i8] c"application/octet-stream\00", align 1
@.str.376 = private unnamed_addr constant [11 x i8] c"connection\00", align 1
@.str.377 = private unnamed_addr constant [6 x i8] c"close\00", align 1
@upload_count = internal unnamed_addr global i32 0, align 4
@upload_files = internal unnamed_addr global ptr null, align 8
@.str.378 = private unnamed_addr constant [3 x i8] c" ;\00", align 1
@.str.379 = private unnamed_addr constant [2 x i8] c";\00", align 1
@.str.380 = private unnamed_addr constant [3 x i8] c"--\00", align 1
@.str.381 = private unnamed_addr constant [5 x i8] c"\0D\0A--\00", align 1
@.str.382 = private unnamed_addr constant [20 x i8] c"content-disposition\00", align 1
@.str.383 = private unnamed_addr constant [5 x i8] c"name\00", align 1
@.str.384 = private unnamed_addr constant [9 x i8] c"filename\00", align 1
@upload_folder = internal global [1104 x i8] zeroinitializer, align 4
@.str.386 = private unnamed_addr constant [16 x i8] c"/tmp/kurzXXXXXX\00", align 1
@keep_upload.count = internal unnamed_addr global i64 0, align 8
@.str.387 = private unnamed_addr constant [14 x i8] c"%s/upload%llu\00", align 1
@upload_room = internal unnamed_addr global i32 0, align 4
@.str.388 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.389 = private unnamed_addr constant [13 x i8] c"HTTP/1.1 %d \00", align 1
@.str.390 = private unnamed_addr constant [9 x i8] c"; Secure\00", align 1
@.str.391 = private unnamed_addr constant [42 x i8] c"Content-Type: text/plain; charset=utf-8\0D\0A\00", align 1
@.str.392 = private unnamed_addr constant [34 x i8] c"X-Content-Type-Options: nosniff\0D\0A\00", align 1
@.str.393 = private unnamed_addr constant [30 x i8] c"Access-Control-Allow-Origin: \00", align 1
@.str.394 = private unnamed_addr constant [57 x i8] c"\0D\0AAccess-Control-Allow-Credentials: true\0D\0AVary: Origin\0D\0A\00", align 1
@.str.395 = private unnamed_addr constant [20 x i8] c"%s %s %d (%llu ms)\0A\00", align 1
@.str.396 = private unnamed_addr constant [23 x i8] c"Content-Length: %llu\0D\0A\00", align 1
@.str.397 = private unnamed_addr constant [22 x i8] c"Connection: close\0D\0A\0D\0A\00", align 1
@.str.398 = private unnamed_addr constant [3 x i8] c"/*\00", align 1
@.str.399 = private unnamed_addr constant [3 x i8] c"/:\00", align 1
@.str.400 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.401 = private unnamed_addr constant [3 x i8] c"OK\00", align 1
@.str.402 = private unnamed_addr constant [8 x i8] c"Created\00", align 1
@.str.403 = private unnamed_addr constant [11 x i8] c"No Content\00", align 1
@.str.404 = private unnamed_addr constant [18 x i8] c"Moved Permanently\00", align 1
@.str.405 = private unnamed_addr constant [6 x i8] c"Found\00", align 1
@.str.406 = private unnamed_addr constant [10 x i8] c"See Other\00", align 1
@.str.407 = private unnamed_addr constant [13 x i8] c"Not Modified\00", align 1
@.str.408 = private unnamed_addr constant [12 x i8] c"Bad Request\00", align 1
@.str.409 = private unnamed_addr constant [13 x i8] c"Unauthorized\00", align 1
@.str.410 = private unnamed_addr constant [10 x i8] c"Forbidden\00", align 1
@.str.411 = private unnamed_addr constant [10 x i8] c"Not Found\00", align 1
@.str.412 = private unnamed_addr constant [19 x i8] c"Method Not Allowed\00", align 1
@.str.413 = private unnamed_addr constant [9 x i8] c"Conflict\00", align 1
@.str.414 = private unnamed_addr constant [18 x i8] c"Content Too Large\00", align 1
@.str.415 = private unnamed_addr constant [22 x i8] c"Unprocessable Content\00", align 1
@.str.416 = private unnamed_addr constant [18 x i8] c"Too Many Requests\00", align 1
@.str.417 = private unnamed_addr constant [32 x i8] c"Request Header Fields Too Large\00", align 1
@.str.418 = private unnamed_addr constant [22 x i8] c"Internal Server Error\00", align 1
@.str.419 = private unnamed_addr constant [16 x i8] c"Not Implemented\00", align 1
@.str.420 = private unnamed_addr constant [20 x i8] c"Service Unavailable\00", align 1
@.str.421 = private unnamed_addr constant [7 x i8] c"Status\00", align 1
@.str.422 = private unnamed_addr constant [6 x i8] c"EVERY\00", align 1
@.str.423 = private unnamed_addr constant [3 x i8] c"/\\\00", align 1
@.str.424 = private unnamed_addr constant [22 x i8] c"there is no such file\00", align 1
@.str.425 = private unnamed_addr constant [5 x i8] c"ETag\00", align 1
@.str.426 = private unnamed_addr constant [14 x i8] c"cache-control\00", align 1
@.str.427 = private unnamed_addr constant [14 x i8] c"Cache-Control\00", align 1
@.str.428 = private unnamed_addr constant [9 x i8] c"no-cache\00", align 1
@type_of_file.types = internal unnamed_addr constant [29 x [2 x ptr]] [[2 x ptr] [ptr @.str.429, ptr @.str.430], [2 x ptr] [ptr @.str.431, ptr @.str.430], [2 x ptr] [ptr @.str.432, ptr @.str.433], [2 x ptr] [ptr @.str.434, ptr @.str.435], [2 x ptr] [ptr @.str.436, ptr @.str.435], [2 x ptr] [ptr @.str.437, ptr @.str.162], [2 x ptr] [ptr @.str.438, ptr @.str.439], [2 x ptr] [ptr @.str.440, ptr @.str.441], [2 x ptr] [ptr @.str.442, ptr @.str.443], [2 x ptr] [ptr @.str.444, ptr @.str.445], [2 x ptr] [ptr @.str.446, ptr @.str.447], [2 x ptr] [ptr @.str.448, ptr @.str.449], [2 x ptr] [ptr @.str.450, ptr @.str.449], [2 x ptr] [ptr @.str.451, ptr @.str.452], [2 x ptr] [ptr @.str.453, ptr @.str.454], [2 x ptr] [ptr @.str.455, ptr @.str.456], [2 x ptr] [ptr @.str.457, ptr @.str.458], [2 x ptr] [ptr @.str.459, ptr @.str.460], [2 x ptr] [ptr @.str.461, ptr @.str.462], [2 x ptr] [ptr @.str.463, ptr @.str.464], [2 x ptr] [ptr @.str.465, ptr @.str.466], [2 x ptr] [ptr @.str.467, ptr @.str.468], [2 x ptr] [ptr @.str.469, ptr @.str.470], [2 x ptr] [ptr @.str.471, ptr @.str.472], [2 x ptr] [ptr @.str.473, ptr @.str.474], [2 x ptr] [ptr @.str.475, ptr @.str.476], [2 x ptr] [ptr @.str.477, ptr @.str.478], [2 x ptr] [ptr @.str.479, ptr @.str.480], [2 x ptr] [ptr @.str.481, ptr @.str.482]], align 8
@.str.429 = private unnamed_addr constant [5 x i8] c"html\00", align 1
@.str.430 = private unnamed_addr constant [25 x i8] c"text/html; charset=utf-8\00", align 1
@.str.431 = private unnamed_addr constant [4 x i8] c"htm\00", align 1
@.str.432 = private unnamed_addr constant [4 x i8] c"css\00", align 1
@.str.433 = private unnamed_addr constant [24 x i8] c"text/css; charset=utf-8\00", align 1
@.str.434 = private unnamed_addr constant [3 x i8] c"js\00", align 1
@.str.435 = private unnamed_addr constant [31 x i8] c"text/javascript; charset=utf-8\00", align 1
@.str.436 = private unnamed_addr constant [4 x i8] c"mjs\00", align 1
@.str.437 = private unnamed_addr constant [5 x i8] c"json\00", align 1
@.str.438 = private unnamed_addr constant [4 x i8] c"txt\00", align 1
@.str.439 = private unnamed_addr constant [26 x i8] c"text/plain; charset=utf-8\00", align 1
@.str.440 = private unnamed_addr constant [4 x i8] c"csv\00", align 1
@.str.441 = private unnamed_addr constant [24 x i8] c"text/csv; charset=utf-8\00", align 1
@.str.442 = private unnamed_addr constant [4 x i8] c"xml\00", align 1
@.str.443 = private unnamed_addr constant [16 x i8] c"application/xml\00", align 1
@.str.444 = private unnamed_addr constant [4 x i8] c"svg\00", align 1
@.str.445 = private unnamed_addr constant [14 x i8] c"image/svg+xml\00", align 1
@.str.446 = private unnamed_addr constant [4 x i8] c"png\00", align 1
@.str.447 = private unnamed_addr constant [10 x i8] c"image/png\00", align 1
@.str.448 = private unnamed_addr constant [4 x i8] c"jpg\00", align 1
@.str.449 = private unnamed_addr constant [11 x i8] c"image/jpeg\00", align 1
@.str.450 = private unnamed_addr constant [5 x i8] c"jpeg\00", align 1
@.str.451 = private unnamed_addr constant [4 x i8] c"gif\00", align 1
@.str.452 = private unnamed_addr constant [10 x i8] c"image/gif\00", align 1
@.str.453 = private unnamed_addr constant [5 x i8] c"webp\00", align 1
@.str.454 = private unnamed_addr constant [11 x i8] c"image/webp\00", align 1
@.str.455 = private unnamed_addr constant [5 x i8] c"avif\00", align 1
@.str.456 = private unnamed_addr constant [11 x i8] c"image/avif\00", align 1
@.str.457 = private unnamed_addr constant [4 x i8] c"ico\00", align 1
@.str.458 = private unnamed_addr constant [13 x i8] c"image/x-icon\00", align 1
@.str.459 = private unnamed_addr constant [4 x i8] c"pdf\00", align 1
@.str.460 = private unnamed_addr constant [16 x i8] c"application/pdf\00", align 1
@.str.461 = private unnamed_addr constant [4 x i8] c"zip\00", align 1
@.str.462 = private unnamed_addr constant [16 x i8] c"application/zip\00", align 1
@.str.463 = private unnamed_addr constant [5 x i8] c"wasm\00", align 1
@.str.464 = private unnamed_addr constant [17 x i8] c"application/wasm\00", align 1
@.str.465 = private unnamed_addr constant [4 x i8] c"mp3\00", align 1
@.str.466 = private unnamed_addr constant [11 x i8] c"audio/mpeg\00", align 1
@.str.467 = private unnamed_addr constant [4 x i8] c"wav\00", align 1
@.str.468 = private unnamed_addr constant [10 x i8] c"audio/wav\00", align 1
@.str.469 = private unnamed_addr constant [4 x i8] c"ogg\00", align 1
@.str.470 = private unnamed_addr constant [10 x i8] c"audio/ogg\00", align 1
@.str.471 = private unnamed_addr constant [4 x i8] c"mp4\00", align 1
@.str.472 = private unnamed_addr constant [10 x i8] c"video/mp4\00", align 1
@.str.473 = private unnamed_addr constant [5 x i8] c"webm\00", align 1
@.str.474 = private unnamed_addr constant [11 x i8] c"video/webm\00", align 1
@.str.475 = private unnamed_addr constant [5 x i8] c"woff\00", align 1
@.str.476 = private unnamed_addr constant [10 x i8] c"font/woff\00", align 1
@.str.477 = private unnamed_addr constant [6 x i8] c"woff2\00", align 1
@.str.478 = private unnamed_addr constant [11 x i8] c"font/woff2\00", align 1
@.str.479 = private unnamed_addr constant [4 x i8] c"ttf\00", align 1
@.str.480 = private unnamed_addr constant [9 x i8] c"font/ttf\00", align 1
@.str.481 = private unnamed_addr constant [4 x i8] c"otf\00", align 1
@.str.482 = private unnamed_addr constant [9 x i8] c"font/otf\00", align 1
@.str.483 = private unnamed_addr constant [12 x i8] c"\22%llx-%llx\22\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #66
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #52
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 8, !tbaa !13
  store ptr %12, ptr @trying, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #67
  unreachable

7:                                                ; preds = %3
  %8 = trunc nuw nsw i64 %0 to i32
  store i32 %8, ptr @next_status, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #67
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
  tail call void @_longjmp(ptr noundef nonnull %10, i32 noundef 1) #68
  unreachable

11:                                               ; preds = %2
  %12 = load ptr, ptr @test_name, align 8, !tbaa !15
  %13 = icmp eq ptr %12, null
  br i1 %13, label %15, label %14

14:                                               ; preds = %11
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #67
  unreachable

15:                                               ; preds = %11
  %16 = load ptr, ptr @stdout, align 8, !tbaa !17
  %17 = tail call i32 @fflush(ptr noundef %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %18 = load ptr, ptr @stderr, align 8, !tbaa !17
  %19 = tail call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %18) #69
  %20 = load ptr, ptr @stderr, align 8, !tbaa !17
  %21 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %20) #69
  %22 = load ptr, ptr @stderr, align 8, !tbaa !17
  %23 = tail call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %22) #69
  %24 = load ptr, ptr @stderr, align 8, !tbaa !17
  %25 = tail call i32 @fputs(ptr noundef %0, ptr noundef %24) #69
  %26 = load ptr, ptr @stderr, align 8, !tbaa !17
  %27 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %26) #69
  tail call void @_Exit(i32 noundef 1) #70
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #67
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #67
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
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
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.190, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @stdout, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = call i32 @bcmp(ptr noundef nonnull dereferenceable(4) %3, ptr noundef nonnull dereferenceable(4) @.str.191, i64 4)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @.str.59, ptr @.str.18
  %14 = load ptr, ptr @stdout, align 8, !tbaa !17
  %15 = tail call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = select i1 %12, i64 4, i64 1
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 %16
  %18 = load ptr, ptr @stdout, align 8, !tbaa !17
  %19 = call i32 @fputs(ptr noundef nonnull %17, ptr noundef %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #71
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i64 @strtol(ptr noundef nonnull captures(none) %14, ptr noundef null, i32 noundef 10) #52
  %16 = trunc i64 %15 to i32
  %17 = icmp sgt i32 %1, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %8
  %19 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.167) #71
  %20 = trunc i64 %19 to i32
  %21 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #71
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
  %32 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.168, i32 noundef %28, ptr noundef nonnull %27, i32 noundef %31)
  br label %35

33:                                               ; preds = %2, %25
  %34 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.169, i32 noundef %1)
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
  tail call fastcc void @out_of_memory() #67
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %6 = tail call i64 @pthread_self() #72
  %7 = call i32 @pthread_getattr_np(i64 noundef %6, ptr noundef nonnull %3) #52
  %8 = call i32 @pthread_attr_getstack(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #52
  %9 = call i32 @pthread_attr_destroy(ptr noundef nonnull %3) #52
  %10 = load ptr, ptr %4, align 8, !tbaa !24
  %11 = load i64, ptr %5, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  store ptr %12, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
  %13 = call noalias dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #73
  store ptr %13, ptr %1, align 8, !tbaa !25
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store <2 x i32> zeroinitializer, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 65536, ptr %15, align 8, !tbaa !27
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(144) %16, i8 0, i64 144, i1 false)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 136
  store i32 134217732, ptr %17, align 8
  store ptr %10, ptr @stack_low, align 8, !tbaa !15
  %18 = icmp eq ptr %13, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %0
  %20 = call i32 @sigaltstack(ptr noundef nonnull %1, ptr noundef null) #52
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %26

22:                                               ; preds = %19
  store ptr @broken_access, ptr %2, align 8, !tbaa !19
  %23 = call i32 @sigemptyset(ptr noundef nonnull %16) #52
  %24 = call i32 @sigaction(i32 noundef 11, ptr noundef nonnull %2, ptr noundef null) #52
  %25 = call i32 @sigaction(i32 noundef 7, ptr noundef nonnull %2, ptr noundef null) #52
  br label %26

26:                                               ; preds = %0, %19, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
  br label %28

27:                                               ; preds = %28
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  tail call fastcc void @out_of_memory() #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #67
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #67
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
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.172, ptr noundef %3) #69
  tail call void @_Exit(i32 noundef 1) #70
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
  %14 = tail call noalias align 65536 ptr @aligned_alloc(i64 noundef 65536, i64 noundef range(i64 0, -65535) %13) #74
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #67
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
  %97 = tail call noalias align 65536 dereferenceable_or_null(1048576) ptr @aligned_alloc(i64 noundef 65536, i64 noundef 1048576) #74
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
  tail call fastcc void @out_of_memory() #67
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  %61 = add i64 %60, 1
  %62 = tail call fastcc ptr @rt_alloc(i64 noundef %61, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %62, ptr nonnull readonly align 4 %3, i64 %60, i1 false)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 %60
  store i8 0, ptr %63, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  ret ptr %62
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #71
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 1 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %5
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #9 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.173, i32 noundef 15, double noundef %1)
  %4 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #52
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.173, i32 noundef 16, double noundef %1)
  %8 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #52
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.173, i32 noundef 17, double noundef %1)
  %12 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #52
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.174) #71
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.175, i64 3, i1 false)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.va_start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef nonnull align 8 dereferenceable(32) %4, i64 32, i1 false), !tbaa.struct !55
  %6 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %103

96:                                               ; preds = %32
  %97 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %97)
  %98 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #71
  br label %103

99:                                               ; preds = %32
  %100 = load i64, ptr %37, align 8, !tbaa !20
  %101 = inttoptr i64 %100 to ptr
  %102 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %101) #71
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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret ptr %117
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %4 = icmp sgt i64 %1, 0
  %5 = icmp ne i64 %3, 0
  %6 = select i1 %4, i1 %5, i1 false
  br i1 %6, label %7, label %23

7:                                                ; preds = %2
  %8 = udiv i64 9223372036854775807, %3
  %9 = icmp samesign ugt i64 %1, %8
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  tail call fastcc void @out_of_memory() #67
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
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #67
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
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #71
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #71
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #71
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !69

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %32, %19
  %29 = phi ptr [ %0, %19 ], [ %41, %32 ]
  %30 = phi ptr [ %25, %19 ], [ %40, %32 ]
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29) #52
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
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #71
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
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %4 = tail call ptr @__errno_location() #72
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10) #52
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4, !tbaa !6
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %16

11:                                               ; preds = %8
  %12 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.10) #71
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 %12
  %14 = load i8, ptr %13, align 1, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %19, label %16

16:                                               ; preds = %11, %8, %2
  %17 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %18 = tail call ptr @rt_join(ptr noundef %17, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %18, i32 noundef %1) #67
  unreachable

19:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #52
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.10) #71
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.12)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #67
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #67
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #67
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #67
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
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #67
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
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #71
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
  %177 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %175, ptr noundef nonnull dereferenceable(1) %176) #71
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
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %4 = load i64, ptr %0, align 8, !tbaa !79
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !80
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #71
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
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #71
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
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #71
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
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #71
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
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %4) #67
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
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #71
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
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #67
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #67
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
  tail call fastcc void @out_of_memory() #67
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
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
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
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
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
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #67
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %64 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %60, i32 noundef %63) #71
  br label %67

65:                                               ; preds = %58
  %66 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %60, ptr noundef nonnull dereferenceable(1) %1) #71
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
  %92 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %91) #71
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
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.6) #71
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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #67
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
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #71
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %19, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #71
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #71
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
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #71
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
  %24 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.19, i64 noundef 6) #71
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
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #71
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
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #71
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
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #67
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
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #71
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
  store i64 ptrtoint (ptr @.str.184 to i64), ptr %40, align 8, !tbaa !20
  br label %608

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.185) #71
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #71
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.185) #71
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
  store i64 ptrtoint (ptr @.str.186 to i64), ptr %170, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.187 to i64), ptr %186, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.62 to i64), ptr %204, align 8, !tbaa !20
  %205 = load i32, ptr @model_depth, align 4, !tbaa !6
  %206 = add nsw i32 %205, -1
  store i32 %206, ptr @model_depth, align 4, !tbaa !6
  br label %608

207:                                              ; preds = %190
  %208 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %191, i32 noundef 9) #71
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
  store i64 ptrtoint (ptr @.str.59 to i64), ptr %227, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.180 to i64), ptr %256, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.177 to i64), ptr %285, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.178 to i64), ptr %305, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.59 to i64), ptr %317, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.179 to i64), ptr %337, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.181 to i64), ptr %370, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.59 to i64), ptr %384, align 8, !tbaa !20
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
  store i64 ptrtoint (ptr @.str.180 to i64), ptr %436, align 8, !tbaa !20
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %502)
  %503 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #71
  %504 = add i64 %503, 1
  %505 = call fastcc ptr @rt_alloc(i64 noundef %504, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %505, ptr nonnull readonly align 1 %6, i64 %503, i1 false)
  %506 = getelementptr inbounds nuw i8, ptr %505, i64 %503
  store i8 0, ptr %506, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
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
  %522 = select i1 %521, i64 ptrtoint (ptr @.str.183 to i64), i64 ptrtoint (ptr @.str.182 to i64)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  %592 = add i64 %591, 1
  %593 = tail call fastcc ptr @rt_alloc(i64 noundef %592, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %593, ptr nonnull readonly align 4 %5, i64 %591, i1 false)
  %594 = getelementptr inbounds nuw i8, ptr %593, i64 %591
  store i8 0, ptr %594, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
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
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #71
  store ptr %5, ptr @model_shapes, align 8, !tbaa !15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !6
  %7 = call fastcc i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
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
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(1) %14) #71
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
  %67 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %66, ptr noundef nonnull dereferenceable(1) @.str.185) #71
  %68 = icmp eq ptr %67, null
  br i1 %68, label %119, label %69

69:                                               ; preds = %65, %79
  %70 = phi ptr [ %80, %79 ], [ %67, %65 ]
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 2
  %72 = tail call i32 @strncmp(ptr noundef nonnull %71, ptr noundef nonnull %49, i64 noundef %51) #71
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %79

74:                                               ; preds = %69
  %75 = getelementptr i8, ptr %70, i64 %51
  %76 = getelementptr i8, ptr %75, i64 2
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = icmp eq i8 %77, 9
  br i1 %78, label %82, label %79

79:                                               ; preds = %74, %69
  %80 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %71, ptr noundef nonnull dereferenceable(1) @.str.185) #71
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
  %92 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %88, i32 noundef 9) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !155
  %110 = call fastcc i1 @same(i64 noundef %108, i64 noundef %109, ptr noundef nonnull %93, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  br i1 %110, label %111, label %119

111:                                              ; preds = %107
  %112 = tail call i64 @strcspn(ptr noundef nonnull %93, ptr noundef nonnull @.str.188) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !155
  %145 = call fastcc i1 @same(i64 noundef %141, i64 noundef %144, ptr noundef nonnull %132, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !155
  %208 = call fastcc i1 @same(i64 noundef %181, i64 noundef %185, ptr noundef nonnull %207, ptr dead_on_return noundef %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #52
  br i1 %208, label %157, label %209, !llvm.loop !160

209:                                              ; preds = %137, %133, %157, %173, %175, %206, %170, %127, %146, %121, %32, %10, %12, %119, %27, %21, %17
  %210 = phi i1 [ %28, %27 ], [ %20, %17 ], [ %22, %21 ], [ %16, %12 ], [ %120, %119 ], [ true, %32 ], [ false, %146 ], [ true, %10 ], [ true, %173 ], [ false, %121 ], [ true, %170 ], [ true, %127 ], [ true, %157 ], [ false, %175 ], [ false, %206 ], [ %145, %133 ], [ %145, %137 ]
  ret i1 %210
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #26 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #71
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %10, align 4, !tbaa !6
  %16 = call fastcc i1 @same(i64 noundef %15, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 %60
  store i8 0, ptr %61, align 1, !tbaa !19
  %62 = load ptr, ptr @stdout, align 8, !tbaa !17
  %63 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %62)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @stdout, align 8, !tbaa !17
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #28 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.22, i32 noundef 0) #67
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #68
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #29 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #67
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @stdout, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @stderr, align 8, !tbaa !17
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8) #69
  %10 = load ptr, ptr @stderr, align 8, !tbaa !17
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #70
  unreachable
}

; Function Attrs: cold nofree nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #30 {
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @stderr, align 8, !tbaa !17
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4) #69
  %6 = load ptr, ptr @stderr, align 8, !tbaa !17
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #73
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
  %20 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %19) #74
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
  tail call fastcc void @out_of_memory() #67
  unreachable

28:                                               ; preds = %9, %9
  %29 = icmp eq i32 %14, -1
  %30 = icmp eq i64 %12, 0
  %31 = and i1 %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @rt_fail(ptr noundef nonnull @.str.23, i32 noundef %1) #67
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
  tail call void @free(ptr noundef nonnull %11) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %6 = tail call ptr @__errno_location() #72
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10) #52
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %18, label %10

10:                                               ; preds = %4
  %11 = load i32, ptr %6, align 4, !tbaa !6
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %10
  %14 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.10) #71
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 %14
  %16 = load i8, ptr %15, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %20, label %18

18:                                               ; preds = %4, %10, %13
  %19 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.24)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %4

20:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %3 = call i32 @stat(ptr noundef %0, ptr noundef nonnull %2) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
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
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #67
  unreachable

7:                                                ; preds = %2
  %8 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #73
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #74
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !169

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #67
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
  tail call void @free(ptr noundef nonnull %13) #52
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #71
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.28)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #67
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %5 = call i32 @stat(ptr noundef readonly %0, ptr noundef nonnull %4) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %20

17:                                               ; preds = %12
  %18 = tail call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  %19 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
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
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #67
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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.189) #71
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
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.189) #71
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
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %8 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #67
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !75
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !79
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call noalias ptr @malloc(i64 noundef %5) #73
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
  tail call fastcc void @out_of_memory() #67
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.30)
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  tail call void @free(ptr noundef nonnull %6) #52
  br label %42

18:                                               ; preds = %10, %29
  %19 = phi i64 [ 0, %10 ], [ %32, %29 ]
  %20 = getelementptr inbounds nuw i64, ptr %12, i64 %19
  %21 = load i64, ptr %20, align 8, !tbaa !20
  %22 = icmp ugt i64 %21, 255
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  tail call void @free(ptr noundef nonnull %6) #52
  %24 = tail call ptr @rt_int_text(i64 noundef %21)
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.33, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #67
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
  tail call void @free(ptr noundef nonnull %6) #52
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #67
  unreachable

44:                                               ; preds = %34
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @unlink(ptr noundef %0) #52
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i64
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 {
  %3 = tail call i32 @rename(ptr noundef %0, ptr noundef %1) #52
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = tail call i32 @mkdir(ptr noundef %0, i32 noundef 511) #52
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call ptr @__errno_location() #72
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %7 = call i32 @pthread_attr_init(ptr noundef nonnull %4) #52
  %8 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %4, i64 noundef 67108864) #52
  %9 = call i32 @pipe(ptr noundef nonnull @test_pipe) #52
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @pthread_create(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull @start_test, ptr noundef %1) #52
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %11, %2
  call fastcc void @out_of_memory() #67
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @read(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #52
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !180

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @close(i32 noundef %20) #52
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @close(i32 noundef %22) #52
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  tail call void %0() #52
  %2 = load ptr, ptr @stdout, align 8, !tbaa !17
  %3 = tail call i64 @fwrite(ptr nonnull @.str.192, i64 8, i64 1, ptr %2)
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
  %14 = tail call i64 @write(i32 noundef %13, ptr noundef nonnull @.str.9, i64 noundef 1) #52
  %15 = icmp eq i64 %14, 1
  br i1 %15, label %17, label %16

16:                                               ; preds = %1
  tail call void @_Exit(i32 noundef 1) #70
  unreachable

17:                                               ; preds = %1, %17
  %18 = tail call i32 @pause() #52
  br label %17
}

; Function Attrs: nofree
declare noundef i64 @read(i32 noundef, ptr noundef captures(none), i64 noundef) local_unnamed_addr #35

declare i32 @close(i32 noundef) local_unnamed_addr #36

; Function Attrs: nofree nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #9 {
  %1 = alloca [80 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %union.pthread_attr_t, align 8
  %6 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %13 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #52
  %14 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #52
  %15 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #52
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %3
  %18 = load i32, ptr %7, align 8, !tbaa !183
  %19 = load ptr, ptr %10, align 8, !tbaa !184
  %20 = call i32 %2(i32 noundef %18, ptr noundef %19) #52
  br label %25

21:                                               ; preds = %3
  %22 = load i64, ptr %6, align 8, !tbaa !20
  %23 = call i32 @pthread_join(i64 noundef %22, ptr noundef null) #52
  %24 = load i32, ptr %12, align 8, !tbaa !185
  br label %25

25:                                               ; preds = %21, %17
  %26 = phi i32 [ %20, %17 ], [ %24, %21 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret i32 %26
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !181
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !183
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !184
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #52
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
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #71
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
  %36 = tail call i32 @fork() #52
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
  %51 = select i1 %50, ptr @.str.193, ptr %1
  %52 = load ptr, ptr @stdin, align 8, !tbaa !17
  %53 = tail call ptr @freopen(ptr noundef nonnull %51, ptr noundef nonnull @.str.25, ptr noundef %52) #52
  %54 = icmp eq ptr %53, null
  br i1 %54, label %59, label %55

55:                                               ; preds = %48
  %56 = load ptr, ptr @stdout, align 8, !tbaa !17
  %57 = tail call ptr @freopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.30, ptr noundef %56) #52
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55, %48
  tail call void @_exit(i32 noundef 127) #68
  unreachable

60:                                               ; preds = %55
  %61 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #52
  br label %62

62:                                               ; preds = %46, %60
  %63 = load ptr, ptr %10, align 8, !tbaa !15
  %64 = tail call i32 @execvp(ptr noundef %63, ptr noundef nonnull %10) #52
  tail call void @_exit(i32 noundef 127) #68
  unreachable

65:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %66 = icmp slt i32 %36, 0
  br i1 %66, label %80, label %67

67:                                               ; preds = %65
  %68 = call i32 @waitpid(i32 noundef %36, ptr noundef nonnull %4, i32 noundef 0) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #52
  %6 = load i64, ptr %1, align 8, !tbaa !189
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !190
  %10 = ptrtoint ptr %1 to i64
  %11 = xor i64 %9, %10
  %12 = xor i64 %11, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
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
  tail call void @rt_fail(ptr noundef nonnull @.str.35, i32 noundef %2) #67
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %16 = call i32 @timespec_get(ptr noundef nonnull %5, i32 noundef 1) #52
  %17 = load i64, ptr %5, align 8, !tbaa !189
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !190
  %21 = ptrtoint ptr %5 to i64
  %22 = xor i64 %20, %21
  %23 = xor i64 %22, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %45 = call i32 @timespec_get(ptr noundef nonnull %4, i32 noundef 1) #52
  %46 = load i64, ptr %4, align 8, !tbaa !189
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !190
  %49 = xor i64 %48, %39
  %50 = xor i64 %49, %47
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %3 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #52
  %4 = call ptr @localtime_r(ptr noundef nonnull %1, ptr noundef nonnull %2) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
  ret ptr %13
}

; Function Attrs: nounwind
declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = tail call i64 @time(ptr noundef null) #52
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind uwtable
define internal i64 @rt_zone_offset(ptr noundef readonly %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca [4 x i8], align 4
  %5 = alloca %struct.tm, align 8
  %6 = alloca i64, align 8
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.36) #71
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %111, label %9

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !tbaa !19
  switch i8 %10, label %55 [
    i8 0, label %73
    i8 47, label %108
  ]

11:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %12

12:                                               ; preds = %11, %66
  %13 = load i8, ptr %0, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 47
  br i1 %14, label %108, label %15

15:                                               ; preds = %12
  %16 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #71
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %108

18:                                               ; preds = %15
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  store i32 0, ptr %4, align 4
  %19 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br i1 %31, label %73, label %34, !llvm.loop !192

33:                                               ; preds = %18
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %34

34:                                               ; preds = %33, %26
  %35 = load i8, ptr %0, align 1, !tbaa !19
  %36 = icmp eq i8 %35, 47
  br i1 %36, label %108, label %37

37:                                               ; preds = %34
  %38 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #71
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %108

40:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  store i32 0, ptr %4, align 4
  %41 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br i1 %53, label %73, label %108

55:                                               ; preds = %9
  %56 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.40) #71
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %108

58:                                               ; preds = %55
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  store i32 0, ptr %4, align 4
  %59 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br i1 %71, label %73, label %12, !llvm.loop !192

73:                                               ; preds = %66, %26, %9, %48
  %74 = tail call ptr @getenv(ptr noundef nonnull @.str.42) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  store i64 %1, ptr %6, align 8, !tbaa !20
  %75 = icmp eq ptr %74, null
  br i1 %75, label %81, label %76

76:                                               ; preds = %73
  %77 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %74) #71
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
  %86 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #71
  %87 = add i64 %86, 1
  %88 = add i64 %86, 2
  %89 = tail call fastcc ptr @rt_alloc(i64 noundef %88, i1 noundef false)
  store i8 58, ptr %89, align 1
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %90, ptr nonnull readonly align 1 %0, i64 %87, i1 false)
  %91 = tail call i32 @setenv(ptr noundef nonnull @.str.42, ptr noundef nonnull %89, i32 noundef 1) #52
  br label %92

92:                                               ; preds = %85, %81
  tail call void @tzset() #52
  %93 = call ptr @localtime_r(ptr noundef nonnull %6, ptr noundef nonnull %5) #52
  %94 = icmp eq ptr %93, null
  %95 = load i8, ptr %0, align 1, !tbaa !19
  %96 = icmp eq i8 %95, 0
  br i1 %96, label %104, label %97

97:                                               ; preds = %92
  %98 = icmp eq ptr %82, null
  br i1 %98, label %101, label %99

99:                                               ; preds = %97
  %100 = call i32 @setenv(ptr noundef nonnull @.str.42, ptr noundef nonnull %82, i32 noundef 1) #52
  br label %103

101:                                              ; preds = %97
  %102 = call i32 @unsetenv(ptr noundef nonnull @.str.42) #52
  br label %103

103:                                              ; preds = %101, %99
  call void @tzset() #52
  br label %104

104:                                              ; preds = %103, %92
  %105 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %106 = load i64, ptr %105, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  br i1 %94, label %108, label %111

107:                                              ; preds = %40
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %108

108:                                              ; preds = %107, %55, %12, %15, %34, %37, %9, %104, %48
  %109 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef nonnull %0)
  %110 = call ptr @rt_join(ptr noundef %109, ptr noundef nonnull @.str.45)
  call void @rt_fail(ptr noundef %110, i32 noundef %2) #67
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
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #67
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #52, !tbaa !6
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
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #67
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !6
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #39 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #52, !tbaa !6
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @pow(double noundef, double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @exp(double noundef %0) #52, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @exp(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @sin(double noundef %0) #52, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @sin(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @cos(double noundef %0) #52, !tbaa !6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare double @cos(double noundef) local_unnamed_addr #38

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #39 {
  %2 = tail call double @tan(double noundef %0) #52, !tbaa !6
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
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #52, !tbaa !6
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.48, i32 noundef %22, double noundef %0)
  %24 = call double @strtod(ptr noundef nonnull captures(none) %3, ptr noundef null) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.194)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #67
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.194)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #67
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.194)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #67
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal ptr @rt_environment(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @getenv(ptr noundef %0) #52
  %3 = icmp eq ptr %2, null
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #71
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
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #67
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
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
  %18 = call i32 @nanosleep(ptr noundef nonnull %3, ptr noundef nonnull %3) #52
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = tail call ptr @__errno_location() #72
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !193

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  ret void
}

declare i32 @nanosleep(ptr noundef, ptr noundef) local_unnamed_addr #36

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 4 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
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
  %34 = getelementptr inbounds nuw i8, ptr @.str.195, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !19
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.195, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !19
  %43 = add nuw nsw i64 %29, 1
  %44 = icmp eq i64 %43, 32
  br i1 %44, label %45, label %28, !llvm.loop !198

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %46, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #40 {
  %3 = alloca [72 x i8], align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !194
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %72, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.195, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !19
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.195, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = add nuw nsw i64 %58, 1
  %73 = icmp eq i64 %72, 32
  br i1 %73, label %74, label %57, !llvm.loop !198

74:                                               ; preds = %57
  %75 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %75, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %3 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.196, ptr noundef nonnull @.str.25)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.197, i32 noundef %0) #67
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
  %34 = getelementptr inbounds nuw i8, ptr @.str.198, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 1
  store i8 %35, ptr %13, align 1, !tbaa !19
  %37 = lshr i32 %31, 12
  %38 = and i32 %37, 63
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.198, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 2
  store i8 %41, ptr %36, align 1, !tbaa !19
  %43 = lshr i32 %31, 6
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.198, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 %47, ptr %42, align 1, !tbaa !19
  br i1 %24, label %49, label %56

49:                                               ; preds = %30
  %50 = and i32 %31, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.198, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %13, i64 4
  store i8 %53, ptr %48, align 1, !tbaa !19
  %55 = add nuw nsw i64 %14, 3
  br label %12

56:                                               ; preds = %30
  store i8 0, ptr %48, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %11
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 1
  %4 = alloca [32 x i8], align 1
  %5 = alloca [23 x i8], align 1
  %6 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %7 = tail call noalias ptr @fopen(ptr noundef nonnull @.str.196, ptr noundef nonnull @.str.25)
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
  tail call void @rt_fail(ptr noundef nonnull @.str.197, i32 noundef %1) #67
  unreachable

32:                                               ; preds = %13
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %33, align 1, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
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
  %58 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %59, ptr %37, align 1, !tbaa !19
  %61 = lshr i32 %55, 12
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %37, i64 2
  store i8 %65, ptr %60, align 1, !tbaa !19
  %67 = lshr i32 %55, 6
  %68 = and i32 %67, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !19
  %72 = getelementptr inbounds nuw i8, ptr %37, i64 3
  store i8 %71, ptr %66, align 1, !tbaa !19
  br i1 %48, label %73, label %80

73:                                               ; preds = %54
  %74 = and i32 %55, 63
  %75 = zext nneg i32 %74 to i64
  %76 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 %77, ptr %72, align 1, !tbaa !19
  %79 = add nuw nsw i64 %38, 3
  br label %36

80:                                               ; preds = %54
  store i8 61, ptr %72, align 1, !tbaa !19
  %81 = getelementptr inbounds nuw i8, ptr %37, i64 4
  store i8 0, ptr %81, align 1, !tbaa !19
  %82 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #71
  %83 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %35) #71
  %84 = add i64 %83, 1
  %85 = add i64 %84, %82
  %86 = call fastcc ptr @rt_alloc(i64 noundef %85, i1 noundef false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %86, ptr nonnull readonly align 1 %6, i64 %82, i1 false)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 %82
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %87, ptr nonnull readonly align 1 %35, i64 %84, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !201
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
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
  %50 = phi ptr [ @.str.200, %42 ], [ %57, %61 ]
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret void

130:                                              ; preds = %93, %130
  %131 = phi i64 [ %228, %130 ], [ 1, %93 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #52
  %228 = add nuw nsw i64 %131, 1
  %229 = icmp eq i64 %228, %2
  br i1 %229, label %129, label %130, !llvm.loop !202
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 1
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.52, i64 noundef 14) #71
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %9 = call i64 @strtoll(ptr noundef nonnull %8, ptr noundef nonnull %3, i32 noundef 10) #52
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
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #71
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %31, i64 1
  store i8 %53, ptr %31, align 1, !tbaa !19
  %55 = lshr i32 %49, 12
  %56 = and i32 %55, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %31, i64 2
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = lshr i32 %49, 6
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 3
  store i8 %65, ptr %60, align 1, !tbaa !19
  br i1 %42, label %67, label %74

67:                                               ; preds = %48
  %68 = and i32 %49, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.199, i64 %69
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
  %77 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #71
  %78 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #71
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_models(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #42 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %4 = add i64 %3, 1
  %5 = tail call noalias ptr @malloc(i64 noundef %4) #73
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #67
  unreachable

8:                                                ; preds = %2
  %9 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %0) #52
  store ptr %1, ptr @set_default, align 8, !tbaa !24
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
  %19 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 10) #71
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
  %28 = tail call ptr @realloc(ptr noundef %14, i64 noundef %27) #74
  store ptr %28, ptr @shapes, align 8, !tbaa !204
  %29 = udiv i64 %22, 3
  %30 = mul i64 %29, 24
  %31 = add i64 %30, 24
  %32 = tail call noalias ptr @malloc(i64 noundef %31) #73
  %33 = icmp ne ptr %28, null
  %34 = icmp ne ptr %32, null
  %35 = and i1 %33, %34
  br i1 %35, label %42, label %41

36:                                               ; preds = %20
  %37 = icmp eq i8 %23, 9
  %38 = zext i1 %37 to i64
  %39 = add nuw nsw i64 %22, %38
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 1
  br label %20, !llvm.loop !206

41:                                               ; preds = %25
  tail call fastcc void @out_of_memory() #67
  unreachable

42:                                               ; preds = %25
  %43 = add nsw i64 %13, 1
  store i64 %43, ptr @shape_count, align 8, !tbaa !20
  %44 = getelementptr inbounds %struct.Shape, ptr %28, i64 %13
  store ptr %15, ptr %44, align 8, !tbaa !15
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  store i64 %29, ptr %45, align 8, !tbaa !20
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 16
  store ptr %32, ptr %46, align 8, !tbaa !207
  %47 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 9) #71
  br label %48

48:                                               ; preds = %54, %42
  %49 = phi ptr [ %47, %42 ], [ %66, %54 ]
  %50 = phi i64 [ 0, %42 ], [ %67, %54 ]
  %51 = icmp eq i64 %50, %29
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %19, i64 1
  br label %12, !llvm.loop !209

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %49, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %50
  store ptr %55, ptr %56, align 8, !tbaa !210
  %57 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %55, i32 noundef 9) #71
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %57, align 1, !tbaa !19
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  store ptr %58, ptr %59, align 8, !tbaa !212
  %60 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %58, i32 noundef 9) #71
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %60, align 1, !tbaa !19
  %62 = load i8, ptr %61, align 1, !tbaa !19
  %63 = icmp eq i8 %62, 49
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %65 = zext i1 %63 to i8
  store i8 %65, ptr %64, align 8, !tbaa !213
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2
  %67 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !214

68:                                               ; preds = %12
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_to_json(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_json(ptr noundef %4, i64 noundef %0, ptr noundef %1, i32 noundef 0, i32 noundef %2)
  %5 = call fastcc ptr @take_text(ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json(ptr noundef nonnull %0, i64 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) unnamed_addr #42 {
  %6 = alloca [20 x i8], align 1
  %7 = alloca [40 x i8], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  %8 = icmp sgt i32 %3, 500
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = load ptr, ptr %0, align 8, !tbaa !215
  tail call void @free(ptr noundef %10) #52
  tail call void @rt_fail(ptr noundef nonnull @.str.201, i32 noundef %4) #67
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
  %20 = load i64, ptr %14, align 8, !tbaa !79
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = icmp eq i64 %20, 0
  %24 = select i1 %23, ptr @.str.203, ptr @.str.178
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %24)
  br label %167

25:                                               ; preds = %18
  %26 = icmp eq i64 %19, 0
  %27 = select i1 %26, ptr @.str.177, ptr @.str.202
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %27, i64 noundef 1)
  %28 = load ptr, ptr %15, align 8, !tbaa !80
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !20
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %30, ptr noundef nonnull %16, i32 noundef %17, i32 noundef %4)
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !217

32:                                               ; preds = %11
  %33 = inttoptr i64 %1 to ptr
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %37 = add nsw i32 %3, 1
  br label %38

38:                                               ; preds = %58, %32
  %39 = phi i64 [ -1, %32 ], [ %42, %58 ]
  %40 = phi ptr [ @.str.179, %32 ], [ @.str.202, %58 ]
  %41 = add nsw i64 %39, 1
  %42 = tail call i64 @rt_map_next(ptr noundef %33, i64 noundef %41)
  %43 = icmp sgt i64 %42, -1
  br i1 %43, label %48, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %33, align 8, !tbaa !113
  %46 = icmp eq i64 %45, 0
  %47 = select i1 %46, ptr @.str.204, ptr @.str.181
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %47)
  br label %167

48:                                               ; preds = %38
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %40, i64 noundef 1)
  %49 = load i64, ptr %34, align 8, !tbaa !107
  %50 = icmp eq i64 %49, 0
  %51 = load ptr, ptr %35, align 8, !tbaa !116
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %42
  %53 = load i64, ptr %52, align 8, !tbaa !119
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
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.43, i64 noundef 1)
  %60 = load ptr, ptr %35, align 8, !tbaa !116
  %61 = getelementptr inbounds nuw %struct.Entry, ptr %60, i64 %42
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !128
  %64 = tail call fastcc ptr @after_type(ptr noundef nonnull %36)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %63, ptr noundef nonnull %65, i32 noundef %37, i32 noundef %4)
  br label %38, !llvm.loop !218

66:                                               ; preds = %11
  %67 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.205)
  br i1 %67, label %68, label %70

68:                                               ; preds = %66
  %69 = inttoptr i64 %1 to ptr
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %69)
  br label %167

70:                                               ; preds = %66
  %71 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.206)
  br i1 %71, label %72, label %103

72:                                               ; preds = %70
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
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
  br i1 %85, label %86, label %74, !llvm.loop !52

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
  br i1 %100, label %101, label %92, !llvm.loop !219

101:                                              ; preds = %92, %89
  %102 = phi i64 [ %90, %89 ], [ %98, %92 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %102)
  br label %167

103:                                              ; preds = %70
  %104 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.207)
  br i1 %104, label %105, label %109

105:                                              ; preds = %103
  %106 = and i64 %1, 1
  %107 = icmp eq i64 %106, 0
  %108 = select i1 %107, ptr @.str.183, ptr @.str.182
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %108)
  br label %167

109:                                              ; preds = %103
  %110 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.208)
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
  %117 = phi ptr [ %7, %115 ], [ @.str.209, %111 ]
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %117)
  br label %167

118:                                              ; preds = %109
  %119 = icmp eq i64 %1, 0
  br i1 %119, label %140, label %120

120:                                              ; preds = %118
  %121 = tail call fastcc i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.210)
  br i1 %121, label %122, label %141

122:                                              ; preds = %120
  %123 = inttoptr i64 %1 to ptr
  %124 = tail call fastcc ptr @time_text(ptr noundef nonnull %123)
  %125 = getelementptr inbounds nuw i8, ptr %123, i64 24
  %126 = load i64, ptr %125, align 8, !tbaa !20
  %127 = icmp eq i64 %126, 0
  br i1 %127, label %128, label %138

128:                                              ; preds = %122
  %129 = getelementptr inbounds nuw i8, ptr %123, i64 32
  %130 = load i64, ptr %129, align 8, !tbaa !20
  %131 = icmp eq i64 %130, 0
  br i1 %131, label %132, label %138

132:                                              ; preds = %128
  %133 = getelementptr inbounds nuw i8, ptr %123, i64 40
  %134 = load i64, ptr %133, align 8, !tbaa !20
  %135 = icmp eq i64 %134, 0
  br i1 %135, label %136, label %138

136:                                              ; preds = %132
  %137 = tail call fastcc ptr @copy_part(ptr noundef %124, i64 noundef 10)
  br label %138

138:                                              ; preds = %122, %128, %132, %136
  %139 = phi ptr [ %137, %136 ], [ %124, %132 ], [ %124, %128 ], [ %124, %122 ]
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %139)
  br label %167

140:                                              ; preds = %118
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull @.str.209)
  br label %167

141:                                              ; preds = %120
  %142 = tail call fastcc ptr @find_shape(ptr noundef nonnull %2)
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 8
  %144 = getelementptr inbounds nuw i8, ptr %142, i64 16
  %145 = inttoptr i64 %1 to ptr
  %146 = add nsw i32 %3, 1
  br label %147

147:                                              ; preds = %154, %141
  %148 = phi i64 [ 0, %141 ], [ %166, %154 ]
  %149 = load i64, ptr %143, align 8, !tbaa !220
  %150 = icmp slt i64 %148, %149
  br i1 %150, label %154, label %151

151:                                              ; preds = %147
  %152 = icmp eq i64 %149, 0
  %153 = select i1 %152, ptr @.str.204, ptr @.str.181
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %153)
  br label %167

154:                                              ; preds = %147
  %155 = icmp eq i64 %148, 0
  %156 = select i1 %155, ptr @.str.179, ptr @.str.202
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %156, i64 noundef 1)
  %157 = load ptr, ptr %144, align 8, !tbaa !222
  %158 = getelementptr inbounds nuw %struct.Field, ptr %157, i64 %148
  %159 = load ptr, ptr %158, align 8, !tbaa !210
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %159)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.43, i64 noundef 1)
  %160 = getelementptr inbounds nuw i64, ptr %145, i64 %148
  %161 = load i64, ptr %160, align 8, !tbaa !20
  %162 = load ptr, ptr %144, align 8, !tbaa !222
  %163 = getelementptr inbounds nuw %struct.Field, ptr %162, i64 %148
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 8
  %165 = load ptr, ptr %164, align 8, !tbaa !212
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %161, ptr noundef %165, i32 noundef %146, i32 noundef %4)
  %166 = add nuw nsw i64 %148, 1
  br label %147, !llvm.loop !223

167:                                              ; preds = %44, %101, %116, %140, %151, %138, %105, %68, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @take_text(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #42 {
  %2 = load ptr, ptr %0, align 8, !tbaa !215
  %3 = icmp eq ptr %2, null
  %4 = select i1 %3, ptr @.str.9, ptr %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !224
  %7 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef %6)
  %8 = load ptr, ptr %0, align 8, !tbaa !215
  tail call void @free(ptr noundef %8) #52
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_from_json(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.Reader, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  store ptr %0, ptr %4, align 8, !tbaa !225
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %0, ptr %5, align 8, !tbaa !227
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr @.str.9, ptr %6, align 8, !tbaa !228
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 %2, ptr %7, align 8, !tbaa !229
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %8, align 4, !tbaa !230
  %9 = call fastcc i64 @json_value(ptr noundef %4, ptr noundef %1)
  %10 = call fastcc i8 @json_next(ptr noundef %4)
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  call fastcc void @json_broken(ptr noundef %4) #67
  unreachable

13:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret i64 %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %1) unnamed_addr #42 {
  %3 = alloca ptr, align 8
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @json_broken(ptr noundef %0) #67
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
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.217) #67
  unreachable

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %14 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.206)
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.208)
  br i1 %16, label %21, label %17

17:                                               ; preds = %15
  %18 = tail call fastcc i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.207)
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
  %27 = load i32, ptr %26, align 4, !tbaa !230
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %26, align 4, !tbaa !230
  br label %32

29:                                               ; preds = %21, %29
  %30 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %13)
  tail call void @rt_list_add(ptr noundef %23, i64 noundef %30)
  %31 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %31, label %29, label %32, !llvm.loop !231

32:                                               ; preds = %29, %25
  %33 = ptrtoint ptr %23 to i64
  br label %263

34:                                               ; preds = %7
  %35 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 123)
  br i1 %35, label %37, label %36

36:                                               ; preds = %34
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.218) #67
  unreachable

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %39 = tail call fastcc i1 @is_type(ptr noundef nonnull %38, ptr noundef nonnull @.str.205)
  %40 = zext i1 %39 to i64
  %41 = tail call ptr @rt_map(i64 noundef %40, i64 noundef 1)
  %42 = tail call fastcc ptr @after_type(ptr noundef nonnull %38)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !228
  tail call fastcc void @json_enter(ptr noundef %0)
  %46 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %46, label %49, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 48
  br label %53

49:                                               ; preds = %37
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %51 = load i32, ptr %50, align 4, !tbaa !230
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %50, align 4, !tbaa !230
  br label %86

53:                                               ; preds = %47, %78
  %54 = tail call fastcc i8 @json_next(ptr noundef %0)
  %55 = tail call fastcc ptr @json_text(ptr noundef %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  store ptr @.str.9, ptr %3, align 8, !tbaa !15
  store ptr %55, ptr %44, align 8, !tbaa !228
  %56 = tail call ptr @__errno_location() #72
  store i32 0, ptr %56, align 4, !tbaa !6
  %57 = load i64, ptr %48, align 8, !tbaa !107
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %74

59:                                               ; preds = %53
  %60 = call i64 @strtoll(ptr noundef %55, ptr noundef nonnull %3, i32 noundef 10) #52
  %61 = load i64, ptr %48, align 8, !tbaa !107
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
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.219) #67
  unreachable

74:                                               ; preds = %53, %70, %59
  %75 = phi i64 [ %60, %59 ], [ %60, %70 ], [ 0, %53 ]
  %76 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %76, label %78, label %77

77:                                               ; preds = %74
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

78:                                               ; preds = %74
  %79 = load i64, ptr %48, align 8, !tbaa !107
  %80 = icmp eq i64 %79, 0
  %81 = ptrtoint ptr %55 to i64
  %82 = select i1 %80, i64 %75, i64 %81
  %83 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %43)
  %84 = tail call ptr @rt_map_place(ptr noundef nonnull %41, i64 noundef %82)
  store i64 %83, ptr %84, align 8, !tbaa !20
  store ptr %45, ptr %44, align 8, !tbaa !228
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  %85 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %85, label %53, label %86, !llvm.loop !232

86:                                               ; preds = %78, %49
  %87 = ptrtoint ptr %41 to i64
  br label %263

88:                                               ; preds = %7
  %89 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.205)
  br i1 %89, label %90, label %96

90:                                               ; preds = %88
  %91 = icmp eq i8 %4, 34
  br i1 %91, label %93, label %92

92:                                               ; preds = %90
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.220) #67
  unreachable

93:                                               ; preds = %90
  %94 = tail call fastcc ptr @json_text(ptr noundef %0)
  %95 = ptrtoint ptr %94 to i64
  br label %263

96:                                               ; preds = %88
  %97 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.207)
  br i1 %97, label %98, label %103

98:                                               ; preds = %96
  %99 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.182)
  br i1 %99, label %263, label %100

100:                                              ; preds = %98
  %101 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.183)
  br i1 %101, label %263, label %102

102:                                              ; preds = %100
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.221) #67
  unreachable

103:                                              ; preds = %96
  %104 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.206)
  br i1 %104, label %107, label %105

105:                                              ; preds = %103
  %106 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.208)
  br i1 %106, label %107, label %129

107:                                              ; preds = %105, %103
  %108 = icmp ne i8 %4, 45
  %109 = add i8 %4, -58
  %110 = icmp ult i8 %109, -10
  %111 = and i1 %108, %110
  br i1 %111, label %112, label %114

112:                                              ; preds = %107
  %113 = select i1 %104, ptr @.str.222, ptr @.str.223
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %113) #67
  unreachable

114:                                              ; preds = %107
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %116 = load ptr, ptr %115, align 8, !tbaa !227
  %117 = tail call fastcc i1 @json_number(ptr noundef %0)
  %118 = tail call ptr @__errno_location() #72
  store i32 0, ptr %118, align 4, !tbaa !6
  br i1 %104, label %119, label %126

119:                                              ; preds = %114
  %120 = tail call i64 @strtoll(ptr noundef captures(none) %116, ptr noundef null, i32 noundef 10) #52
  br i1 %117, label %121, label %124

121:                                              ; preds = %119
  %122 = load i32, ptr %118, align 4, !tbaa !6
  %123 = icmp eq i32 %122, 0
  br i1 %123, label %263, label %124

124:                                              ; preds = %121, %119
  %125 = phi ptr [ @.str.224, %121 ], [ @.str.222, %119 ]
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %125) #67
  unreachable

126:                                              ; preds = %114
  %127 = tail call double @strtod(ptr noundef captures(none) %116, ptr noundef null) #52
  %128 = bitcast double %127 to i64
  br label %263

129:                                              ; preds = %105
  %130 = tail call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @.str.215) #71
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 %130
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = icmp eq i8 %132, 63
  br i1 %133, label %134, label %136

134:                                              ; preds = %129
  %135 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.209)
  br i1 %135, label %263, label %136

136:                                              ; preds = %134, %129
  %137 = tail call fastcc i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.210)
  br i1 %137, label %138, label %158

138:                                              ; preds = %136
  %139 = icmp eq i8 %4, 34
  br i1 %139, label %140, label %142

140:                                              ; preds = %138
  %141 = tail call fastcc ptr @json_text(ptr noundef %0)
  br label %142

142:                                              ; preds = %138, %140
  %143 = phi ptr [ %141, %140 ], [ @.str.9, %138 ]
  %144 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %143) #71
  %145 = icmp ult i64 %144, 10
  br i1 %145, label %154, label %146

146:                                              ; preds = %142
  %147 = getelementptr inbounds nuw i8, ptr %143, i64 4
  %148 = load i8, ptr %147, align 1, !tbaa !19
  %149 = icmp eq i8 %148, 45
  br i1 %149, label %150, label %154

150:                                              ; preds = %146
  %151 = getelementptr inbounds nuw i8, ptr %143, i64 7
  %152 = load i8, ptr %151, align 1, !tbaa !19
  %153 = icmp eq i8 %152, 45
  br i1 %153, label %155, label %154

154:                                              ; preds = %150, %146, %142
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.225) #67
  unreachable

155:                                              ; preds = %150
  %156 = tail call fastcc ptr @text_time(ptr noundef nonnull %143)
  %157 = ptrtoint ptr %156 to i64
  br label %263

158:                                              ; preds = %136
  %159 = tail call fastcc ptr @find_shape(ptr noundef nonnull %1)
  %160 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 123)
  br i1 %160, label %164, label %161

161:                                              ; preds = %158
  %162 = load ptr, ptr %159, align 8, !tbaa !233
  %163 = tail call ptr @rt_join(ptr noundef nonnull @.str.232, ptr noundef %162)
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef %163) #67
  unreachable

164:                                              ; preds = %158
  %165 = getelementptr inbounds nuw i8, ptr %159, i64 8
  %166 = load i64, ptr %165, align 8, !tbaa !220
  %167 = icmp eq i64 %166, 0
  %168 = shl i64 %166, 3
  %169 = select i1 %167, i64 8, i64 %168
  %170 = tail call fastcc ptr @rt_alloc(i64 noundef %169, i1 noundef true)
  %171 = load i64, ptr %165, align 8, !tbaa !220
  %172 = add i64 %171, 1
  %173 = tail call fastcc ptr @rt_alloc(i64 noundef %172, i1 noundef false)
  %174 = load i64, ptr %165, align 8, !tbaa !220
  %175 = add i64 %174, 1
  tail call void @llvm.memset.p0.i64(ptr align 1 %173, i8 0, i64 %175, i1 false)
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %177 = load ptr, ptr %176, align 8, !tbaa !228
  tail call fastcc void @json_enter(ptr noundef nonnull %0)
  %178 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %178, label %181, label %179

179:                                              ; preds = %164
  %180 = getelementptr inbounds nuw i8, ptr %159, i64 16
  br label %185

181:                                              ; preds = %164
  %182 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %183 = load i32, ptr %182, align 4, !tbaa !230
  %184 = add nsw i32 %183, -1
  store i32 %184, ptr %182, align 4, !tbaa !230
  br label %220

185:                                              ; preds = %179, %218
  %186 = tail call fastcc i8 @json_next(ptr noundef nonnull %0)
  %187 = tail call fastcc ptr @json_text(ptr noundef nonnull %0)
  %188 = tail call fastcc i1 @json_accept(ptr noundef nonnull %0, i8 noundef 58)
  br i1 %188, label %189, label %192

189:                                              ; preds = %185
  %190 = load i64, ptr %165, align 8, !tbaa !220
  %191 = tail call i64 @llvm.smax.i64(i64 %190, i64 0)
  br label %193

192:                                              ; preds = %185
  tail call fastcc void @json_broken(ptr noundef nonnull %0) #67
  unreachable

193:                                              ; preds = %189, %202
  %194 = phi i64 [ %203, %202 ], [ 0, %189 ]
  %195 = icmp eq i64 %194, %191
  br i1 %195, label %204, label %196

196:                                              ; preds = %193
  %197 = load ptr, ptr %180, align 8, !tbaa !222
  %198 = getelementptr inbounds nuw %struct.Field, ptr %197, i64 %194
  %199 = load ptr, ptr %198, align 8, !tbaa !210
  %200 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %199, ptr noundef nonnull dereferenceable(1) %187) #71
  %201 = icmp eq i32 %200, 0
  br i1 %201, label %204, label %202

202:                                              ; preds = %196
  %203 = add nuw i64 %194, 1
  br label %193, !llvm.loop !234

204:                                              ; preds = %196, %193
  %205 = phi i64 [ %194, %196 ], [ %191, %193 ]
  %206 = icmp eq i64 %205, %190
  br i1 %206, label %207, label %208

207:                                              ; preds = %204
  tail call fastcc void @json_skip(ptr noundef nonnull %0)
  br label %218

208:                                              ; preds = %204
  %209 = tail call fastcc i1 @json_word(ptr noundef nonnull %0, ptr noundef nonnull @.str.209)
  br i1 %209, label %218, label %210

210:                                              ; preds = %208
  store ptr %187, ptr %176, align 8, !tbaa !228
  %211 = load ptr, ptr %180, align 8, !tbaa !222
  %212 = getelementptr inbounds nuw %struct.Field, ptr %211, i64 %205
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 8
  %214 = load ptr, ptr %213, align 8, !tbaa !212
  %215 = tail call fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %214)
  %216 = getelementptr inbounds nuw i64, ptr %170, i64 %205
  store i64 %215, ptr %216, align 8, !tbaa !20
  %217 = getelementptr inbounds nuw i8, ptr %173, i64 %205
  store i8 1, ptr %217, align 1, !tbaa !32
  br label %218

218:                                              ; preds = %210, %208, %207
  store ptr %177, ptr %176, align 8, !tbaa !228
  %219 = tail call fastcc i1 @json_more(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %219, label %185, label %220, !llvm.loop !235

220:                                              ; preds = %218, %181
  %221 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %222 = ptrtoint ptr %159 to i64
  br label %223

223:                                              ; preds = %255, %220
  %224 = phi i64 [ 0, %220 ], [ %256, %255 ]
  %225 = load i64, ptr %165, align 8, !tbaa !220
  %226 = icmp slt i64 %224, %225
  br i1 %226, label %235, label %227

227:                                              ; preds = %223
  %228 = load ptr, ptr @set_default, align 8, !tbaa !24
  %229 = load ptr, ptr @shapes, align 8, !tbaa !204
  %230 = ptrtoint ptr %229 to i64
  %231 = sub i64 %222, %230
  %232 = sdiv exact i64 %231, 24
  %233 = tail call ptr %228(i64 noundef %232, i64 noundef -1, ptr noundef %170) #52
  %234 = icmp eq ptr %233, null
  br i1 %234, label %261, label %257

235:                                              ; preds = %223
  %236 = getelementptr inbounds nuw i8, ptr %173, i64 %224
  %237 = load i8, ptr %236, align 1, !tbaa !32, !range !236, !noundef !237
  %238 = trunc nuw i8 %237 to i1
  br i1 %238, label %255, label %239

239:                                              ; preds = %235
  %240 = load ptr, ptr %221, align 8, !tbaa !222
  %241 = getelementptr inbounds nuw %struct.Field, ptr %240, i64 %224
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load i8, ptr %242, align 8, !tbaa !213, !range !236, !noundef !237
  %244 = trunc nuw i8 %243 to i1
  br i1 %244, label %247, label %245

245:                                              ; preds = %239
  %246 = load ptr, ptr %241, align 8, !tbaa !210
  store ptr %246, ptr %176, align 8, !tbaa !228
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull @.str.233) #67
  unreachable

247:                                              ; preds = %239
  %248 = load ptr, ptr @set_default, align 8, !tbaa !24
  %249 = load ptr, ptr @shapes, align 8, !tbaa !204
  %250 = ptrtoint ptr %249 to i64
  %251 = sub i64 %222, %250
  %252 = sdiv exact i64 %251, 24
  %253 = getelementptr inbounds nuw i64, ptr %170, i64 %224
  %254 = tail call ptr %248(i64 noundef %252, i64 noundef %224, ptr noundef %253) #52
  br label %255

255:                                              ; preds = %247, %235
  %256 = add nuw nsw i64 %224, 1
  br label %223, !llvm.loop !238

257:                                              ; preds = %227
  %258 = load i8, ptr %233, align 1, !tbaa !19
  %259 = icmp eq i8 %258, 0
  br i1 %259, label %261, label %260

260:                                              ; preds = %257
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull %233) #67
  unreachable

261:                                              ; preds = %227, %257
  %262 = ptrtoint ptr %170 to i64
  br label %263

263:                                              ; preds = %134, %126, %121, %100, %98, %261, %155, %93, %86, %32
  %264 = phi i64 [ %33, %32 ], [ %87, %86 ], [ %95, %93 ], [ %262, %261 ], [ 1, %98 ], [ 0, %100 ], [ %120, %121 ], [ %157, %155 ], [ %128, %126 ], [ 0, %134 ]
  ret i64 %264
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i8 14, 9) i8 @json_next(ptr noundef nonnull captures(none) %0) unnamed_addr #43 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !227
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
  store ptr %8, ptr %2, align 8, !tbaa !227
  br label %4, !llvm.loop !239

9:                                                ; preds = %4
  ret i8 %6
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_broken(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #44 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr @.str.9, ptr %2, align 8, !tbaa !228
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !227
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.234) #67
  unreachable

8:                                                ; preds = %1
  %9 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef 1)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.235, ptr noundef %9)
  %11 = tail call ptr @rt_join(ptr noundef %10, ptr noundef nonnull @.str.9)
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef %11) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca %struct.Buffer, align 8
  %9 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(12) @.str.53, i64 noundef 11) #71
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %14, label %11

11:                                               ; preds = %3
  %12 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(14) @.str.54, i64 noundef 13) #71
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %232

14:                                               ; preds = %11, %3
  %15 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !24
  %16 = icmp eq ptr %15, null
  br i1 %16, label %18, label %17

17:                                               ; preds = %31, %14
  br label %88

18:                                               ; preds = %14, %25
  %19 = phi i64 [ %29, %25 ], [ 0, %14 ]
  %20 = phi ptr [ %28, %25 ], [ null, %14 ]
  %21 = icmp eq ptr %20, null
  %22 = icmp samesign ult i64 %19, 6
  %23 = select i1 %21, i1 %22, i1 false
  br i1 %23, label %25, label %24

24:                                               ; preds = %18
  br i1 %21, label %30, label %31

25:                                               ; preds = %18
  %26 = shl i64 %19, 2
  %27 = call ptr @llvm.load.relative.i64(ptr @__const.load_postgres.places.rel, i64 %26)
  %28 = tail call ptr @dlopen(ptr noundef %27, i32 noundef 2) #52
  %29 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !240

30:                                               ; preds = %24
  tail call void @rt_fail(ptr noundef nonnull @.str.250, i32 noundef %2) #67
  unreachable

31:                                               ; preds = %24
  %32 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.251) #52
  store ptr %32, ptr @pg_PQconnectdb, align 8, !tbaa !24
  %33 = icmp ne ptr %32, null
  %34 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.252) #52
  store ptr %34, ptr @pg_PQstatus, align 8, !tbaa !24
  %35 = icmp ne ptr %34, null
  %36 = and i1 %33, %35
  %37 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.253) #52
  store ptr %37, ptr @pg_PQerrorMessage, align 8, !tbaa !24
  %38 = icmp ne ptr %37, null
  %39 = and i1 %36, %38
  %40 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.254) #52
  store ptr %40, ptr @pg_PQexecParams, align 8, !tbaa !24
  %41 = icmp ne ptr %40, null
  %42 = and i1 %39, %41
  %43 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.255) #52
  store ptr %43, ptr @pg_PQresultStatus, align 8, !tbaa !24
  %44 = icmp ne ptr %43, null
  %45 = and i1 %42, %44
  %46 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.256) #52
  store ptr %46, ptr @pg_PQntuples, align 8, !tbaa !24
  %47 = icmp ne ptr %46, null
  %48 = and i1 %45, %47
  %49 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.257) #52
  store ptr %49, ptr @pg_PQgetvalue, align 8, !tbaa !24
  %50 = icmp ne ptr %49, null
  %51 = and i1 %48, %50
  %52 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.258) #52
  store ptr %52, ptr @pg_PQgetisnull, align 8, !tbaa !24
  %53 = icmp ne ptr %52, null
  %54 = and i1 %51, %53
  %55 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.259) #52
  store ptr %55, ptr @pg_PQcmdTuples, align 8, !tbaa !24
  %56 = icmp ne ptr %55, null
  %57 = and i1 %54, %56
  %58 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.260) #52
  store ptr %58, ptr @pg_PQresultErrorField, align 8, !tbaa !24
  %59 = icmp ne ptr %58, null
  %60 = and i1 %57, %59
  %61 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.261) #52
  store ptr %61, ptr @pg_PQclear, align 8, !tbaa !24
  %62 = icmp ne ptr %61, null
  %63 = and i1 %60, %62
  %64 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.262) #52
  store ptr %64, ptr @pg_PQfinish, align 8, !tbaa !24
  %65 = icmp ne ptr %64, null
  %66 = and i1 %63, %65
  br i1 %66, label %17, label %67

67:                                               ; preds = %31
  store ptr null, ptr @pg_PQconnectdb, align 8, !tbaa !24
  tail call void @rt_fail(ptr noundef nonnull @.str.263, i32 noundef %2) #67
  unreachable

68:                                               ; preds = %81, %88
  %69 = phi ptr [ %89, %88 ], [ %70, %81 ]
  %70 = load ptr, ptr %69, align 8, !tbaa !241
  %71 = icmp eq ptr %70, null
  br i1 %71, label %91, label %72

72:                                               ; preds = %68
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 48
  %74 = load ptr, ptr %73, align 8, !tbaa !243
  %75 = icmp eq ptr %74, null
  br i1 %75, label %81, label %76

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %70, i64 8
  %78 = load ptr, ptr %77, align 8, !tbaa !246
  %79 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %0) #71
  %80 = icmp eq i32 %79, 0
  br i1 %80, label %82, label %81

81:                                               ; preds = %76, %72
  br label %68, !llvm.loop !247

82:                                               ; preds = %76
  %83 = getelementptr inbounds nuw i8, ptr %70, i64 24
  %84 = load ptr, ptr %83, align 8, !tbaa !248
  %85 = load ptr, ptr %84, align 8, !tbaa !233
  %86 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %85, ptr noundef nonnull dereferenceable(1) %1) #71
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %406, label %88, !llvm.loop !247

88:                                               ; preds = %17, %82
  %89 = phi ptr [ @tables, %17 ], [ %70, %82 ]
  %90 = phi ptr [ null, %17 ], [ %74, %82 ]
  br label %68

91:                                               ; preds = %68
  %92 = tail call fastcc ptr @find_shape(ptr noundef %1)
  %93 = tail call noalias dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #75
  %94 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %95 = add i64 %94, 1
  %96 = tail call noalias ptr @malloc(i64 noundef %95) #73
  %97 = icmp ne ptr %93, null
  %98 = icmp ne ptr %96, null
  %99 = and i1 %97, %98
  br i1 %99, label %101, label %100

100:                                              ; preds = %91
  tail call fastcc void @out_of_memory() #67
  unreachable

101:                                              ; preds = %91
  %102 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %96, ptr noundef nonnull dereferenceable(1) %0) #52
  %103 = load ptr, ptr @tables, align 8, !tbaa !241
  store ptr %103, ptr %93, align 8, !tbaa !241
  %104 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store ptr %96, ptr %104, align 8, !tbaa !15
  %105 = getelementptr inbounds nuw i8, ptr %93, i64 24
  store ptr %92, ptr %105, align 8, !tbaa !204
  %106 = getelementptr inbounds nuw i8, ptr %93, i64 32
  %107 = getelementptr inbounds nuw i8, ptr %93, i64 40
  %108 = getelementptr inbounds nuw i8, ptr %93, i64 48
  store ptr %90, ptr %108, align 8, !tbaa !249
  %109 = icmp eq ptr %90, null
  br i1 %109, label %110, label %135

110:                                              ; preds = %101
  %111 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !24
  %112 = tail call ptr %111(ptr noundef nonnull %0) #52
  %113 = icmp eq ptr %112, null
  br i1 %113, label %124, label %114

114:                                              ; preds = %110
  %115 = load ptr, ptr @pg_PQstatus, align 8, !tbaa !24
  %116 = tail call i32 %115(ptr noundef nonnull %112) #52
  %117 = icmp eq i32 %116, 0
  br i1 %117, label %130, label %118

118:                                              ; preds = %114
  %119 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !24
  %120 = tail call ptr %119(ptr noundef nonnull %112) #52
  %121 = tail call ptr @rt_copy(ptr noundef %120)
  %122 = tail call ptr @rt_trim(ptr noundef %121)
  %123 = load ptr, ptr @pg_PQfinish, align 8, !tbaa !24
  tail call void %123(ptr noundef nonnull %112) #52
  br label %124

124:                                              ; preds = %118, %110
  %125 = phi ptr [ %122, %118 ], [ @.str.236, %110 ]
  %126 = tail call fastcc ptr @without_password(ptr noundef nonnull %0)
  %127 = tail call ptr @rt_join(ptr noundef nonnull @.str.237, ptr noundef %126)
  %128 = tail call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %125)
  %129 = tail call ptr @rt_join(ptr noundef %127, ptr noundef %128)
  tail call void @rt_fail(ptr noundef %129, i32 noundef %2) #67
  unreachable

130:                                              ; preds = %114
  %131 = tail call noalias dereferenceable_or_null(16) ptr @calloc(i64 noundef 1, i64 noundef 16) #75
  %132 = icmp eq ptr %131, null
  br i1 %132, label %133, label %134

133:                                              ; preds = %130
  tail call fastcc void @out_of_memory() #67
  unreachable

134:                                              ; preds = %130
  store ptr %112, ptr %131, align 8, !tbaa !250
  store ptr %131, ptr %108, align 8, !tbaa !243
  tail call fastcc void @pg_do(ptr noundef nonnull %93, ptr noundef nonnull @.str.238, i32 noundef %2)
  br label %135

135:                                              ; preds = %134, %101
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.57)
  %136 = tail call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %136)
  %137 = getelementptr inbounds nuw i8, ptr %92, i64 8
  %138 = getelementptr inbounds nuw i8, ptr %92, i64 16
  br label %139

139:                                              ; preds = %181, %135
  %140 = phi i64 [ 0, %135 ], [ %184, %181 ]
  %141 = load i64, ptr %137, align 8, !tbaa !220
  %142 = icmp slt i64 %140, %141
  br i1 %142, label %149, label %143

143:                                              ; preds = %139
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.62)
  %144 = load ptr, ptr %5, align 8, !tbaa !215
  store ptr %144, ptr %107, align 8, !tbaa !252
  %145 = call fastcc ptr @take_text(ptr noundef %4)
  tail call fastcc void @pg_do(ptr noundef nonnull %93, ptr noundef %145, i32 noundef %2)
  %146 = tail call fastcc ptr @pg_values(i32 noundef 1)
  store ptr %1, ptr %146, align 8, !tbaa !15
  %147 = tail call fastcc ptr @pg_run(ptr noundef nonnull %93, ptr noundef nonnull @.str.243, ptr noundef nonnull %146, i32 noundef 1, ptr noundef nonnull @.str.64, i1 noundef false, i32 noundef %2)
  %148 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %185

149:                                              ; preds = %139
  %150 = load ptr, ptr %138, align 8, !tbaa !222
  %151 = getelementptr inbounds nuw %struct.Field, ptr %150, i64 %140
  %152 = load ptr, ptr %151, align 8, !tbaa !210
  %153 = tail call fastcc ptr @quoted(ptr noundef %152)
  %154 = load ptr, ptr %138, align 8, !tbaa !222
  %155 = getelementptr inbounds nuw %struct.Field, ptr %154, i64 %140
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %157 = load ptr, ptr %156, align 8, !tbaa !212
  %158 = load ptr, ptr %155, align 8, !tbaa !210
  %159 = load i8, ptr %158, align 1
  %160 = icmp eq i8 %159, 105
  br i1 %160, label %161, label %170

161:                                              ; preds = %149
  %162 = getelementptr inbounds nuw i8, ptr %158, i64 1
  %163 = load i8, ptr %162, align 1
  %164 = icmp eq i8 %163, 100
  br i1 %164, label %165, label %170

165:                                              ; preds = %161
  %166 = getelementptr inbounds nuw i8, ptr %158, i64 2
  %167 = load i8, ptr %166, align 1
  %168 = icmp eq i8 %167, 0
  br i1 %168, label %169, label %170

169:                                              ; preds = %165
  store i64 %140, ptr %106, align 8, !tbaa !253
  br label %170

170:                                              ; preds = %169, %165, %161, %149
  %171 = phi i1 [ false, %165 ], [ true, %169 ], [ false, %149 ], [ false, %161 ]
  %172 = icmp eq i64 %140, 0
  %173 = select i1 %172, ptr @.str.60, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %173)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %153)
  br i1 %171, label %181, label %174

174:                                              ; preds = %170
  %175 = tail call fastcc i1 @is_type(ptr noundef %157, ptr noundef nonnull @.str.205)
  br i1 %175, label %181, label %176

176:                                              ; preds = %174
  %177 = tail call fastcc i1 @is_type(ptr noundef %157, ptr noundef nonnull @.str.210)
  br i1 %177, label %181, label %178

178:                                              ; preds = %176
  %179 = tail call fastcc i1 @is_type(ptr noundef %157, ptr noundef nonnull @.str.208)
  %180 = select i1 %179, ptr @.str.241, ptr @.str.242
  br label %181

181:                                              ; preds = %178, %176, %174, %170
  %182 = phi ptr [ @.str.239, %170 ], [ %180, %178 ], [ @.str.240, %176 ], [ @.str.240, %174 ]
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %182)
  %183 = select i1 %172, ptr @.str.9, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %183)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %153)
  %184 = add nuw nsw i64 %140, 1
  br label %139, !llvm.loop !254

185:                                              ; preds = %192, %143
  %186 = phi i32 [ 0, %143 ], [ %197, %192 ]
  %187 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !24
  %188 = tail call i32 %187(ptr noundef %147) #52
  %189 = icmp slt i32 %186, %188
  br i1 %189, label %192, label %190

190:                                              ; preds = %185
  %191 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %191(ptr noundef %147) #52
  br label %198

192:                                              ; preds = %185
  %193 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !24
  %194 = tail call ptr %193(ptr noundef %147, i32 noundef %186, i32 noundef 0) #52
  %195 = tail call ptr @rt_copy(ptr noundef %194)
  %196 = ptrtoint ptr %195 to i64
  tail call void @rt_list_add(ptr noundef %148, i64 noundef %196)
  %197 = add nuw nsw i32 %186, 1
  br label %185, !llvm.loop !255

198:                                              ; preds = %230, %190
  %199 = phi i64 [ 0, %190 ], [ %231, %230 ]
  %200 = load i64, ptr %137, align 8, !tbaa !220
  %201 = icmp slt i64 %199, %200
  br i1 %201, label %203, label %202

202:                                              ; preds = %198
  store ptr %93, ptr @tables, align 8, !tbaa !241
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %406

203:                                              ; preds = %198
  %204 = load ptr, ptr %138, align 8, !tbaa !222
  %205 = getelementptr inbounds nuw %struct.Field, ptr %204, i64 %199
  %206 = load ptr, ptr %205, align 8, !tbaa !210
  %207 = ptrtoint ptr %206 to i64
  %208 = tail call i64 @rt_list_find(ptr noundef %148, i64 noundef %207, i64 noundef 2)
  %209 = icmp sgt i64 %208, -1
  br i1 %209, label %230, label %210

210:                                              ; preds = %203
  %211 = getelementptr inbounds nuw i8, ptr %205, i64 8
  %212 = load ptr, ptr %211, align 8, !tbaa !212
  %213 = tail call fastcc ptr @quoted(ptr noundef %1)
  %214 = tail call ptr @rt_join(ptr noundef nonnull @.str.65, ptr noundef %213)
  %215 = load ptr, ptr %138, align 8, !tbaa !222
  %216 = getelementptr inbounds nuw %struct.Field, ptr %215, i64 %199
  %217 = load ptr, ptr %216, align 8, !tbaa !210
  %218 = tail call fastcc ptr @quoted(ptr noundef %217)
  %219 = tail call ptr @rt_join(ptr noundef nonnull @.str.66, ptr noundef %218)
  %220 = tail call ptr @rt_join(ptr noundef %214, ptr noundef %219)
  %221 = tail call fastcc i1 @is_type(ptr noundef %212, ptr noundef nonnull @.str.205)
  br i1 %221, label %227, label %222

222:                                              ; preds = %210
  %223 = tail call fastcc i1 @is_type(ptr noundef %212, ptr noundef nonnull @.str.210)
  br i1 %223, label %227, label %224

224:                                              ; preds = %222
  %225 = tail call fastcc i1 @is_type(ptr noundef %212, ptr noundef nonnull @.str.208)
  %226 = select i1 %225, ptr @.str.241, ptr @.str.242
  br label %227

227:                                              ; preds = %224, %222, %210
  %228 = phi ptr [ %226, %224 ], [ @.str.240, %222 ], [ @.str.240, %210 ]
  %229 = tail call ptr @rt_join(ptr noundef %220, ptr noundef nonnull %228)
  tail call fastcc void @pg_do(ptr noundef nonnull %93, ptr noundef %229, i32 noundef %2)
  br label %230

230:                                              ; preds = %227, %203
  %231 = add nuw nsw i64 %199, 1
  br label %198, !llvm.loop !256

232:                                              ; preds = %11
  %233 = load ptr, ptr @sql_errmsg, align 8, !tbaa !24
  %234 = icmp eq ptr %233, null
  br i1 %234, label %235, label %257

235:                                              ; preds = %232
  %236 = tail call ptr @dlopen(ptr noundef nonnull @.str.266, i32 noundef 2) #52
  %237 = icmp eq ptr %236, null
  br i1 %237, label %238, label %239

238:                                              ; preds = %235
  tail call void @rt_fail(ptr noundef nonnull @.str.267, i32 noundef %2) #67
  unreachable

239:                                              ; preds = %235
  %240 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.268) #52
  store ptr %240, ptr @sql_open_v2, align 8, !tbaa !24
  %241 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.269) #52
  store ptr %241, ptr @sql_exec, align 8, !tbaa !24
  %242 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.270) #52
  store ptr %242, ptr @sql_prepare_v2, align 8, !tbaa !24
  %243 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.271) #52
  store ptr %243, ptr @sql_bind_int64, align 8, !tbaa !24
  %244 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.272) #52
  store ptr %244, ptr @sql_bind_double, align 8, !tbaa !24
  %245 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.273) #52
  store ptr %245, ptr @sql_bind_text, align 8, !tbaa !24
  %246 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.274) #52
  store ptr %246, ptr @sql_bind_parameter_count, align 8, !tbaa !24
  %247 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.275) #52
  store ptr %247, ptr @sql_step, align 8, !tbaa !24
  %248 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.276) #52
  store ptr %248, ptr @sql_finalize, align 8, !tbaa !24
  %249 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.277) #52
  store ptr %249, ptr @sql_changes, align 8, !tbaa !24
  %250 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.278) #52
  store ptr %250, ptr @sql_busy_timeout, align 8, !tbaa !24
  %251 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.279) #52
  store ptr %251, ptr @sql_column_type, align 8, !tbaa !24
  %252 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.280) #52
  store ptr %252, ptr @sql_column_int64, align 8, !tbaa !24
  %253 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.281) #52
  store ptr %253, ptr @sql_column_double, align 8, !tbaa !24
  %254 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.282) #52
  store ptr %254, ptr @sql_column_text, align 8, !tbaa !24
  %255 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.283) #52
  store ptr %255, ptr @sql_last_insert_rowid, align 8, !tbaa !24
  %256 = tail call ptr @dlsym(ptr noundef nonnull %236, ptr noundef nonnull @.str.284) #52
  store ptr %256, ptr @sql_errmsg, align 8, !tbaa !24
  br label %257

257:                                              ; preds = %232, %239
  %258 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(9) @.str.55) #71
  %259 = freeze i32 %258
  %260 = icmp eq i32 %259, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  store ptr null, ptr %6, align 8, !tbaa !24
  br i1 %260, label %283, label %261

261:                                              ; preds = %257, %273
  %262 = phi ptr [ %275, %273 ], [ null, %257 ]
  %263 = phi ptr [ %266, %273 ], [ @tables, %257 ]
  br label %264

264:                                              ; preds = %261, %268
  %265 = phi ptr [ %266, %268 ], [ %263, %261 ]
  %266 = load ptr, ptr %265, align 8, !tbaa !241
  %267 = icmp eq ptr %266, null
  br i1 %267, label %281, label %268

268:                                              ; preds = %264
  %269 = getelementptr inbounds nuw i8, ptr %266, i64 8
  %270 = load ptr, ptr %269, align 8, !tbaa !246
  %271 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %270, ptr noundef nonnull dereferenceable(1) %0) #71
  %272 = icmp eq i32 %271, 0
  br i1 %272, label %273, label %264, !llvm.loop !257

273:                                              ; preds = %268
  %274 = getelementptr inbounds nuw i8, ptr %266, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !258
  store ptr %275, ptr %6, align 8, !tbaa !24
  %276 = getelementptr inbounds nuw i8, ptr %266, i64 24
  %277 = load ptr, ptr %276, align 8, !tbaa !248
  %278 = load ptr, ptr %277, align 8, !tbaa !233
  %279 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %278, ptr noundef nonnull dereferenceable(1) %1) #71
  %280 = icmp eq i32 %279, 0
  br i1 %280, label %404, label %261, !llvm.loop !257

281:                                              ; preds = %264
  %282 = icmp eq ptr %262, null
  br i1 %282, label %283, label %299

283:                                              ; preds = %257, %281
  %284 = load ptr, ptr @sql_open_v2, align 8, !tbaa !24
  %285 = call i32 %284(ptr noundef nonnull %0, ptr noundef nonnull %6, i32 noundef 6, ptr noundef null) #52
  %286 = icmp eq i32 %285, 0
  br i1 %286, label %295, label %287

287:                                              ; preds = %283
  %288 = call ptr @rt_join(ptr noundef nonnull @.str.56, ptr noundef nonnull %0)
  %289 = load ptr, ptr @sql_errmsg, align 8, !tbaa !24
  %290 = load ptr, ptr %6, align 8, !tbaa !24
  %291 = call ptr %289(ptr noundef %290) #52
  %292 = call ptr @rt_copy(ptr noundef %291)
  %293 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %292)
  %294 = call ptr @rt_join(ptr noundef %288, ptr noundef %293)
  call void @rt_fail(ptr noundef %294, i32 noundef %2) #67
  unreachable

295:                                              ; preds = %283
  %296 = load ptr, ptr @sql_busy_timeout, align 8, !tbaa !24
  %297 = load ptr, ptr %6, align 8, !tbaa !24
  %298 = call i32 %296(ptr noundef %297, i32 noundef 5000) #52
  br label %299

299:                                              ; preds = %295, %281
  %300 = call fastcc ptr @find_shape(ptr noundef %1)
  %301 = call noalias dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #75
  %302 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %303 = add i64 %302, 1
  %304 = call noalias ptr @malloc(i64 noundef %303) #73
  %305 = icmp ne ptr %301, null
  %306 = icmp ne ptr %304, null
  %307 = and i1 %305, %306
  br i1 %307, label %309, label %308

308:                                              ; preds = %299
  call fastcc void @out_of_memory() #67
  unreachable

309:                                              ; preds = %299
  %310 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %304, ptr noundef nonnull dereferenceable(1) %0) #52
  %311 = load ptr, ptr @tables, align 8, !tbaa !241
  %312 = load ptr, ptr %6, align 8, !tbaa !24
  store ptr %311, ptr %301, align 8, !tbaa !241
  %313 = getelementptr inbounds nuw i8, ptr %301, i64 8
  store ptr %304, ptr %313, align 8, !tbaa !15
  %314 = getelementptr inbounds nuw i8, ptr %301, i64 16
  store ptr %312, ptr %314, align 8, !tbaa !24
  %315 = getelementptr inbounds nuw i8, ptr %301, i64 24
  store ptr %300, ptr %315, align 8, !tbaa !204
  %316 = getelementptr inbounds nuw i8, ptr %301, i64 32
  %317 = getelementptr inbounds nuw i8, ptr %301, i64 40
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.57)
  %318 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %318)
  %319 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %320 = getelementptr inbounds nuw i8, ptr %300, i64 16
  br label %321

321:                                              ; preds = %363, %309
  %322 = phi i64 [ 0, %309 ], [ %366, %363 ]
  %323 = load i64, ptr %319, align 8, !tbaa !220
  %324 = icmp slt i64 %322, %323
  br i1 %324, label %334, label %325

325:                                              ; preds = %321
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.62)
  %326 = load ptr, ptr %8, align 8, !tbaa !215
  store ptr %326, ptr %317, align 8, !tbaa !252
  %327 = load ptr, ptr %6, align 8, !tbaa !24
  %328 = call fastcc ptr @take_text(ptr noundef %7)
  call fastcc void @run_sql(ptr noundef %327, ptr noundef %328, i32 noundef %2)
  %329 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %330 = call fastcc ptr @quoted(ptr noundef %1)
  %331 = call ptr @rt_join(ptr noundef nonnull @.str.63, ptr noundef %330)
  %332 = call ptr @rt_join(ptr noundef %331, ptr noundef nonnull @.str.62)
  %333 = call fastcc ptr @prepare(ptr noundef nonnull %301, ptr noundef %332, ptr noundef nonnull @.str.64, i32 noundef %2)
  br label %367

334:                                              ; preds = %321
  %335 = load ptr, ptr %320, align 8, !tbaa !222
  %336 = getelementptr inbounds nuw %struct.Field, ptr %335, i64 %322
  %337 = load ptr, ptr %336, align 8, !tbaa !210
  %338 = call fastcc ptr @quoted(ptr noundef %337)
  %339 = load ptr, ptr %320, align 8, !tbaa !222
  %340 = getelementptr inbounds nuw %struct.Field, ptr %339, i64 %322
  %341 = load ptr, ptr %340, align 8, !tbaa !210
  %342 = load i8, ptr %341, align 1
  %343 = icmp eq i8 %342, 105
  br i1 %343, label %344, label %353

344:                                              ; preds = %334
  %345 = getelementptr inbounds nuw i8, ptr %341, i64 1
  %346 = load i8, ptr %345, align 1
  %347 = icmp eq i8 %346, 100
  br i1 %347, label %348, label %353

348:                                              ; preds = %344
  %349 = getelementptr inbounds nuw i8, ptr %341, i64 2
  %350 = load i8, ptr %349, align 1
  %351 = icmp eq i8 %350, 0
  br i1 %351, label %352, label %353

352:                                              ; preds = %348
  store i64 %322, ptr %316, align 8, !tbaa !253
  br label %353

353:                                              ; preds = %344, %334, %352, %348
  %354 = phi i1 [ false, %348 ], [ true, %352 ], [ false, %334 ], [ false, %344 ]
  %355 = icmp eq i64 %322, 0
  %356 = select i1 %355, ptr @.str.60, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %356)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %338)
  br i1 %354, label %363, label %357

357:                                              ; preds = %353
  %358 = load ptr, ptr %320, align 8, !tbaa !222
  %359 = getelementptr inbounds nuw %struct.Field, ptr %358, i64 %322
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 8
  %361 = load ptr, ptr %360, align 8, !tbaa !212
  %362 = call fastcc ptr @column_type(ptr noundef %361)
  br label %363

363:                                              ; preds = %353, %357
  %364 = phi ptr [ %362, %357 ], [ @.str.61, %353 ]
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %364)
  %365 = select i1 %355, ptr @.str.9, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %365)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %338)
  %366 = add nuw nsw i64 %322, 1
  br label %321, !llvm.loop !259

367:                                              ; preds = %369, %325
  %368 = call fastcc i1 @step(ptr noundef nonnull %301, ptr noundef %333, i32 noundef %2)
  br i1 %368, label %369, label %374

369:                                              ; preds = %367
  %370 = load ptr, ptr @sql_column_text, align 8, !tbaa !24
  %371 = call ptr %370(ptr noundef %333, i32 noundef 1) #52
  %372 = call ptr @rt_copy(ptr noundef %371)
  %373 = ptrtoint ptr %372 to i64
  call void @rt_list_add(ptr noundef %329, i64 noundef %373)
  br label %367, !llvm.loop !260

374:                                              ; preds = %367, %402
  %375 = phi i64 [ %403, %402 ], [ 0, %367 ]
  %376 = load i64, ptr %319, align 8, !tbaa !220
  %377 = icmp slt i64 %375, %376
  br i1 %377, label %379, label %378

378:                                              ; preds = %374
  store ptr %301, ptr @tables, align 8, !tbaa !241
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %404

379:                                              ; preds = %374
  %380 = load ptr, ptr %320, align 8, !tbaa !222
  %381 = getelementptr inbounds nuw %struct.Field, ptr %380, i64 %375
  %382 = load ptr, ptr %381, align 8, !tbaa !210
  %383 = ptrtoint ptr %382 to i64
  %384 = call i64 @rt_list_find(ptr noundef %329, i64 noundef %383, i64 noundef 2)
  %385 = icmp sgt i64 %384, -1
  br i1 %385, label %402, label %386

386:                                              ; preds = %379
  %387 = call fastcc ptr @quoted(ptr noundef %1)
  %388 = call ptr @rt_join(ptr noundef nonnull @.str.65, ptr noundef %387)
  %389 = call ptr @rt_join(ptr noundef %388, ptr noundef nonnull @.str.66)
  %390 = load ptr, ptr %6, align 8, !tbaa !24
  %391 = load ptr, ptr %320, align 8, !tbaa !222
  %392 = getelementptr inbounds nuw %struct.Field, ptr %391, i64 %375
  %393 = load ptr, ptr %392, align 8, !tbaa !210
  %394 = call fastcc ptr @quoted(ptr noundef %393)
  %395 = call ptr @rt_join(ptr noundef %389, ptr noundef %394)
  %396 = load ptr, ptr %320, align 8, !tbaa !222
  %397 = getelementptr inbounds nuw %struct.Field, ptr %396, i64 %375
  %398 = getelementptr inbounds nuw i8, ptr %397, i64 8
  %399 = load ptr, ptr %398, align 8, !tbaa !212
  %400 = call fastcc ptr @column_type(ptr noundef %399)
  %401 = call ptr @rt_join(ptr noundef %395, ptr noundef nonnull %400)
  call fastcc void @run_sql(ptr noundef %390, ptr noundef %401, i32 noundef %2)
  br label %402

402:                                              ; preds = %379, %386
  %403 = add nuw nsw i64 %375, 1
  br label %374, !llvm.loop !261

404:                                              ; preds = %273, %378
  %405 = phi ptr [ %301, %378 ], [ %266, %273 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  br label %406

406:                                              ; preds = %82, %202, %404
  %407 = phi ptr [ %405, %404 ], [ %93, %202 ], [ %70, %82 ]
  ret ptr %407
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @find_shape(ptr noundef readonly captures(none) %0) unnamed_addr #45 {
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
  %10 = load ptr, ptr %9, align 8, !tbaa !233
  %11 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef %10)
  %12 = add nuw i64 %6, 1
  br i1 %11, label %13, label %5, !llvm.loop !262

13:                                               ; preds = %5, %8
  %14 = phi ptr [ %9, %8 ], [ null, %5 ]
  ret ptr %14
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #46

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_text(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #42 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  tail call fastcc void @put(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @quoted(ptr noundef readonly captures(none) %0) unnamed_addr #42 {
  %2 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %3 = tail call ptr @rt_join(ptr noundef %2, ptr noundef nonnull @.str.2)
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc nonnull ptr @column_type(ptr noundef readonly captures(none) %0) unnamed_addr #47 {
  %2 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.205)
  br i1 %2, label %8, label %3

3:                                                ; preds = %1
  %4 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.210)
  br i1 %4, label %8, label %5

5:                                                ; preds = %3
  %6 = tail call fastcc i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.208)
  %7 = select i1 %6, ptr @.str.285, ptr @.str.286
  br label %8

8:                                                ; preds = %1, %3, %5
  %9 = phi ptr [ %7, %5 ], [ @.str.240, %3 ], [ @.str.240, %1 ]
  ret ptr %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @run_sql(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #42 {
  %4 = load ptr, ptr @sql_exec, align 8, !tbaa !24
  %5 = tail call i32 %4(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null) #52
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  tail call fastcc void @database_problem(ptr noundef %0, ptr noundef nonnull @.str.265, i32 noundef %2) #67
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @prepare(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3) unnamed_addr #42 {
  %5 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  store ptr null, ptr %5, align 8, !tbaa !24
  %6 = load ptr, ptr @sql_prepare_v2, align 8, !tbaa !24
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !258
  %9 = call i32 %6(ptr noundef %8, ptr noundef %1, i32 noundef -1, ptr noundef nonnull %5, ptr noundef null) #52
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8, !tbaa !258
  call fastcc void @database_problem(ptr noundef %12, ptr noundef %2, i32 noundef %3) #67
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8, !tbaa !24
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret ptr %14
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @step(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #42 {
  %4 = alloca %struct.Buffer, align 8
  %5 = load ptr, ptr @sql_step, align 8, !tbaa !24
  %6 = tail call i32 %5(ptr noundef %1) #52
  %7 = icmp eq i32 %6, 100
  br i1 %7, label %56, label %8

8:                                                ; preds = %3
  %9 = icmp eq i32 %6, 101
  br i1 %9, label %53, label %10

10:                                               ; preds = %8
  %11 = load ptr, ptr @sql_errmsg, align 8, !tbaa !24
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !258
  %14 = tail call ptr %11(ptr noundef %13) #52
  %15 = tail call ptr @rt_copy(ptr noundef %14)
  %16 = load ptr, ptr @sql_finalize, align 8, !tbaa !24
  %17 = tail call i32 %16(ptr noundef %1) #52
  %18 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %15, ptr noundef nonnull dereferenceable(27) @.str.287, i64 noundef 26) #71
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %20, label %51

20:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 26
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %23

23:                                               ; preds = %35, %20
  %24 = phi ptr [ %21, %20 ], [ %50, %35 ]
  %25 = load i8, ptr %24, align 1, !tbaa !19
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %27, label %35

27:                                               ; preds = %23
  store i32 409, ptr @next_status, align 4, !tbaa !6
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %29 = load ptr, ptr %28, align 8, !tbaa !248
  %30 = load ptr, ptr %29, align 8, !tbaa !233
  %31 = tail call ptr @rt_join(ptr noundef nonnull @.str.290, ptr noundef %30)
  %32 = tail call ptr @rt_join(ptr noundef %31, ptr noundef nonnull @.str.291)
  %33 = call fastcc ptr @take_text(ptr noundef %4)
  %34 = tail call ptr @rt_join(ptr noundef %32, ptr noundef %33)
  tail call void @rt_fail(ptr noundef %34, i32 noundef %2) #67
  unreachable

35:                                               ; preds = %23
  %36 = tail call i64 @strspn(ptr noundef nonnull %24, ptr noundef nonnull @.str.288) #71
  %37 = getelementptr inbounds nuw i8, ptr %24, i64 %36
  %38 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.202) #71
  %39 = tail call ptr @memchr(ptr noundef nonnull %37, i32 noundef 46, i64 noundef %38) #71
  %40 = icmp eq ptr %39, null
  %41 = getelementptr inbounds nuw i8, ptr %39, i64 1
  %42 = select i1 %40, ptr %37, ptr %41
  %43 = load i64, ptr %22, align 8, !tbaa !224
  %44 = icmp eq i64 %43, 0
  %45 = select i1 %44, ptr @.str.9, ptr @.str.289
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %45)
  %46 = ptrtoint ptr %42 to i64
  %47 = ptrtoint ptr %37 to i64
  %48 = add i64 %38, %47
  %49 = sub i64 %48, %46
  call fastcc void @put(ptr noundef nonnull %4, ptr noundef nonnull %42, i64 noundef %49)
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 %38
  br label %23, !llvm.loop !263

51:                                               ; preds = %10
  %52 = tail call ptr @rt_join(ptr noundef nonnull @.str.265, ptr noundef nonnull %15)
  tail call void @rt_fail(ptr noundef %52, i32 noundef %2) #67
  unreachable

53:                                               ; preds = %8
  %54 = load ptr, ptr @sql_finalize, align 8, !tbaa !24
  %55 = tail call i32 %54(ptr noundef %1) #52
  br label %56

56:                                               ; preds = %3, %53
  ret i1 %7
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_table_where(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #42 {
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca [16 x i8], align 1
  %8 = alloca [96 x i8], align 1
  %9 = alloca %struct.Buffer, align 8
  %10 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, i8 0, i64 24, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %12 = load ptr, ptr %11, align 8, !tbaa !243
  %13 = icmp eq ptr %12, null
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.67)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %15 = load ptr, ptr %14, align 8, !tbaa !252
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %15)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.68)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %17 = load ptr, ptr %16, align 8, !tbaa !248
  %18 = load ptr, ptr %17, align 8, !tbaa !233
  %19 = tail call fastcc ptr @quoted(ptr noundef %18)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %19)
  %20 = tail call ptr @rt_lower(ptr noundef %1)
  br label %21

21:                                               ; preds = %45, %5
  %22 = phi i1 [ false, %5 ], [ %29, %45 ]
  %23 = phi i64 [ 0, %5 ], [ %46, %45 ]
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 %23
  %25 = load i8, ptr %24, align 1, !tbaa !19
  switch i8 %25, label %28 [
    i8 0, label %47
    i8 39, label %26
  ]

26:                                               ; preds = %21
  %27 = xor i1 %22, true
  br label %28

28:                                               ; preds = %21, %26
  %29 = phi i1 [ %27, %26 ], [ %22, %21 ]
  %30 = icmp eq i64 %23, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %28
  %32 = getelementptr i8, ptr %24, i64 -1
  %33 = load i8, ptr %32, align 1, !tbaa !19
  %34 = icmp eq i8 %33, 32
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ true, %28 ], [ %34, %31 ]
  %37 = xor i1 %29, true
  %38 = select i1 %37, i1 %36, i1 false
  br i1 %38, label %39, label %45

39:                                               ; preds = %35
  %40 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.69, i64 noundef 9) #71
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %47, label %42

42:                                               ; preds = %39
  %43 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.70, i64 noundef 6) #71
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %47, label %45

45:                                               ; preds = %42, %35
  %46 = add i64 %23, 1
  br label %21, !llvm.loop !264

47:                                               ; preds = %42, %39, %21
  %48 = tail call fastcc ptr @copy_part(ptr noundef %1, i64 noundef %23)
  %49 = tail call ptr @rt_trim(ptr noundef %48)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 %23
  %51 = load i8, ptr %49, align 1, !tbaa !19
  %52 = icmp eq i8 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %47
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.71)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull %49)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.62)
  br label %54

54:                                               ; preds = %53, %47
  %55 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.69, i64 noundef 9) #71
  %56 = icmp eq i32 %55, 0
  br i1 %56, label %58, label %57

57:                                               ; preds = %54
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.72)
  br label %58

58:                                               ; preds = %57, %54
  %59 = load i8, ptr %50, align 1, !tbaa !19
  %60 = icmp eq i8 %59, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %58
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.18)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull %50)
  br label %62

62:                                               ; preds = %61, %58
  %63 = call fastcc ptr @take_text(ptr noundef %9)
  br i1 %13, label %113, label %64

64:                                               ; preds = %62
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  br label %65

65:                                               ; preds = %80, %64
  %66 = phi i32 [ 0, %64 ], [ %81, %80 ]
  %67 = phi i1 [ false, %64 ], [ %82, %80 ]
  %68 = phi ptr [ %63, %64 ], [ %83, %80 ]
  %69 = load i8, ptr %68, align 1, !tbaa !19
  switch i8 %69, label %72 [
    i8 0, label %84
    i8 39, label %70
  ]

70:                                               ; preds = %65
  %71 = xor i1 %67, true
  br label %78

72:                                               ; preds = %65
  %73 = icmp ne i8 %69, 63
  %74 = select i1 %73, i1 true, i1 %67
  br i1 %74, label %78, label %75

75:                                               ; preds = %72
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  %76 = add nsw i32 %66, 1
  %77 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 16, ptr noundef nonnull @.str.292, i32 noundef %76)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %80

78:                                               ; preds = %72, %70
  %79 = phi i1 [ %71, %70 ], [ %67, %72 ]
  call fastcc void @put(ptr noundef nonnull %6, ptr noundef nonnull %68, i64 noundef 1)
  br label %80

80:                                               ; preds = %78, %75
  %81 = phi i32 [ %66, %78 ], [ %76, %75 ]
  %82 = phi i1 [ %79, %78 ], [ false, %75 ]
  %83 = getelementptr inbounds nuw i8, ptr %68, i64 1
  br label %65, !llvm.loop !265

84:                                               ; preds = %65
  %85 = call fastcc ptr @take_text(ptr noundef %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  %86 = sext i32 %66 to i64
  %87 = load i64, ptr %2, align 8, !tbaa !79
  %88 = icmp eq i64 %87, %86
  br i1 %88, label %92, label %89

89:                                               ; preds = %84
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  %90 = trunc i64 %87 to i32
  %91 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %8, i64 noundef 96, ptr noundef nonnull @.str.74, i32 noundef %66, i32 noundef %90)
  call void @rt_fail(ptr noundef nonnull %8, i32 noundef %4) #67
  unreachable

92:                                               ; preds = %84
  %93 = tail call fastcc ptr @pg_values(i32 noundef %66)
  %94 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %95 = tail call i32 @llvm.smax.i32(i32 %66, i32 0)
  %96 = zext nneg i32 %95 to i64
  br label %97

97:                                               ; preds = %101, %92
  %98 = phi i64 [ %109, %101 ], [ 0, %92 ]
  %99 = phi ptr [ %108, %101 ], [ %3, %92 ]
  %100 = icmp eq i64 %98, %96
  br i1 %100, label %110, label %101

101:                                              ; preds = %97
  %102 = load ptr, ptr %94, align 8, !tbaa !80
  %103 = getelementptr inbounds nuw i64, ptr %102, i64 %98
  %104 = load i64, ptr %103, align 8, !tbaa !20
  %105 = tail call fastcc ptr @pg_value(i64 noundef %104, ptr noundef %99)
  %106 = getelementptr inbounds nuw ptr, ptr %93, i64 %98
  store ptr %105, ptr %106, align 8, !tbaa !15
  %107 = tail call fastcc ptr @after_type(ptr noundef %99)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 1
  %109 = add nuw nsw i64 %98, 1
  br label %97, !llvm.loop !266

110:                                              ; preds = %97
  %111 = tail call fastcc ptr @pg_run(ptr noundef readonly %0, ptr noundef %85, ptr noundef %93, i32 noundef %66, ptr noundef nonnull @.str.73, i1 noundef false, i32 noundef %4)
  %112 = tail call fastcc ptr @pg_rows(ptr noundef readonly %0, ptr noundef %111)
  br label %149

113:                                              ; preds = %62
  %114 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %63, ptr noundef nonnull @.str.73, i32 noundef %4)
  %115 = load ptr, ptr @sql_bind_parameter_count, align 8, !tbaa !24
  %116 = tail call i32 %115(ptr noundef %114) #52
  %117 = sext i32 %116 to i64
  %118 = load i64, ptr %2, align 8, !tbaa !79
  %119 = icmp eq i64 %118, %117
  br i1 %119, label %120, label %124

120:                                              ; preds = %113
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %122 = tail call i32 @llvm.smax.i32(i32 %116, i32 0)
  %123 = zext nneg i32 %122 to i64
  br label %130

124:                                              ; preds = %113
  %125 = load ptr, ptr @sql_finalize, align 8, !tbaa !24
  %126 = tail call i32 %125(ptr noundef %114) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #52
  %127 = load i64, ptr %2, align 8, !tbaa !79
  %128 = trunc i64 %127 to i32
  %129 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %10, i64 noundef 96, ptr noundef nonnull @.str.74, i32 noundef %116, i32 noundef %128)
  call void @rt_fail(ptr noundef nonnull %10, i32 noundef %4) #67
  unreachable

130:                                              ; preds = %120, %136
  %131 = phi i64 [ 0, %120 ], [ %137, %136 ]
  %132 = phi ptr [ %3, %120 ], [ %143, %136 ]
  %133 = icmp eq i64 %131, %123
  br i1 %133, label %134, label %136

134:                                              ; preds = %130
  %135 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %144

136:                                              ; preds = %130
  %137 = add nuw nsw i64 %131, 1
  %138 = load ptr, ptr %121, align 8, !tbaa !80
  %139 = getelementptr inbounds nuw i64, ptr %138, i64 %131
  %140 = load i64, ptr %139, align 8, !tbaa !20
  %141 = trunc nuw i64 %137 to i32
  tail call fastcc void @bind_value(ptr noundef %114, i32 noundef %141, i64 noundef %140, ptr noundef %132)
  %142 = tail call fastcc ptr @after_type(ptr noundef %132)
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 1
  br label %130, !llvm.loop !267

144:                                              ; preds = %146, %134
  %145 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %114, i32 noundef %4)
  br i1 %145, label %146, label %149

146:                                              ; preds = %144
  %147 = tail call fastcc ptr @read_row(ptr noundef %0, ptr noundef %114)
  %148 = ptrtoint ptr %147 to i64
  tail call void @rt_list_add(ptr noundef %135, i64 noundef %148)
  br label %144, !llvm.loop !268

149:                                              ; preds = %144, %110
  %150 = phi ptr [ %112, %110 ], [ %135, %144 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #52
  ret ptr %150
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @bind_value(ptr noundef %0, i32 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) unnamed_addr #42 {
  %5 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.210)
  br i1 %5, label %6, label %11

6:                                                ; preds = %4
  %7 = load ptr, ptr @sql_bind_text, align 8, !tbaa !24
  %8 = inttoptr i64 %2 to ptr
  %9 = tail call fastcc ptr @time_text(ptr noundef %8)
  %10 = tail call i32 %7(ptr noundef %0, i32 noundef %1, ptr noundef %9, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #52
  br label %29

11:                                               ; preds = %4
  %12 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.205)
  br i1 %12, label %13, label %17

13:                                               ; preds = %11
  %14 = load ptr, ptr @sql_bind_text, align 8, !tbaa !24
  %15 = inttoptr i64 %2 to ptr
  %16 = tail call i32 %14(ptr noundef %0, i32 noundef %1, ptr noundef %15, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #52
  br label %29

17:                                               ; preds = %11
  %18 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.208)
  br i1 %18, label %19, label %23

19:                                               ; preds = %17
  %20 = load ptr, ptr @sql_bind_double, align 8, !tbaa !24
  %21 = bitcast i64 %2 to double
  %22 = tail call i32 %20(ptr noundef %0, i32 noundef %1, double noundef %21) #52
  br label %29

23:                                               ; preds = %17
  %24 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !24
  %25 = tail call fastcc i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.207)
  %26 = and i64 %2, 1
  %27 = select i1 %25, i64 %26, i64 %2
  %28 = tail call i32 %24(ptr noundef %0, i32 noundef %1, i64 noundef %27) #52
  br label %29

29:                                               ; preds = %13, %23, %19, %6
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc noundef nonnull ptr @after_type(ptr noundef readonly captures(ret: address, provenance) %0) unnamed_addr #17 {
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
define internal fastcc ptr @read_row(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !248
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !220
  %7 = shl i64 %6, 3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef true)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = ptrtoint ptr %4 to i64
  br label %11

11:                                               ; preds = %74, %2
  %12 = phi i64 [ %75, %74 ], [ 0, %2 ]
  %13 = load i64, ptr %5, align 8, !tbaa !220
  %14 = icmp sgt i64 %13, %12
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  ret ptr %8

16:                                               ; preds = %11
  %17 = load ptr, ptr %9, align 8, !tbaa !222
  %18 = getelementptr inbounds nuw %struct.Field, ptr %17, i64 %12
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %20 = load ptr, ptr %19, align 8, !tbaa !212
  %21 = load ptr, ptr @sql_column_type, align 8, !tbaa !24
  %22 = trunc nuw nsw i64 %12 to i32
  %23 = tail call i32 %21(ptr noundef %1, i32 noundef %22) #52
  %24 = icmp eq i32 %23, 5
  br i1 %24, label %25, label %49

25:                                               ; preds = %16
  %26 = load ptr, ptr %9, align 8, !tbaa !222
  %27 = getelementptr inbounds nuw %struct.Field, ptr %26, i64 %12
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load i8, ptr %28, align 8, !tbaa !213, !range !236, !noundef !237
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %31, label %39

31:                                               ; preds = %25
  %32 = load ptr, ptr @set_default, align 8, !tbaa !24
  %33 = load ptr, ptr @shapes, align 8, !tbaa !204
  %34 = ptrtoint ptr %33 to i64
  %35 = sub i64 %10, %34
  %36 = sdiv exact i64 %35, 24
  %37 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  %38 = tail call ptr %32(i64 noundef %36, i64 noundef %12, ptr noundef %37) #52
  br label %74

39:                                               ; preds = %25
  %40 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.205)
  br i1 %40, label %41, label %43

41:                                               ; preds = %39
  %42 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %42, align 8, !tbaa !20
  br label %74

43:                                               ; preds = %39
  %44 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.210)
  br i1 %44, label %45, label %74

45:                                               ; preds = %43
  %46 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %47 = ptrtoint ptr %46 to i64
  %48 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %47, ptr %48, align 8, !tbaa !20
  br label %74

49:                                               ; preds = %16
  %50 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.210)
  br i1 %50, label %51, label %57

51:                                               ; preds = %49
  %52 = load ptr, ptr @sql_column_text, align 8, !tbaa !24
  %53 = tail call ptr %52(ptr noundef %1, i32 noundef %22) #52
  %54 = tail call fastcc ptr @text_time(ptr noundef %53)
  %55 = ptrtoint ptr %54 to i64
  %56 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %55, ptr %56, align 8, !tbaa !20
  br label %74

57:                                               ; preds = %49
  %58 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.205)
  br i1 %58, label %59, label %65

59:                                               ; preds = %57
  %60 = load ptr, ptr @sql_column_text, align 8, !tbaa !24
  %61 = tail call ptr %60(ptr noundef %1, i32 noundef %22) #52
  %62 = tail call ptr @rt_copy(ptr noundef %61)
  %63 = ptrtoint ptr %62 to i64
  %64 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %63, ptr %64, align 8, !tbaa !20
  br label %74

65:                                               ; preds = %57
  %66 = tail call fastcc i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.208)
  %67 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  br i1 %66, label %68, label %71

68:                                               ; preds = %65
  %69 = load ptr, ptr @sql_column_double, align 8, !tbaa !24
  %70 = tail call double %69(ptr noundef %1, i32 noundef %22) #52
  store double %70, ptr %67, align 8
  br label %74

71:                                               ; preds = %65
  %72 = load ptr, ptr @sql_column_int64, align 8, !tbaa !24
  %73 = tail call i64 %72(ptr noundef %1, i32 noundef %22) #52
  store i64 %73, ptr %67, align 8, !tbaa !20
  br label %74

74:                                               ; preds = %51, %68, %71, %59, %31, %43, %45, %41
  %75 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !269
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @no_row(ptr noundef %0, i64 noundef %1, i32 noundef %2) #67
  unreachable

7:                                                ; preds = %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @find_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #42 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %5 = load ptr, ptr %4, align 8, !tbaa !243
  %6 = icmp eq ptr %5, null
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %8 = load ptr, ptr %7, align 8, !tbaa !252
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.67, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %9, ptr noundef nonnull @.str.68)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !248
  %13 = load ptr, ptr %12, align 8, !tbaa !233
  %14 = tail call fastcc ptr @quoted(ptr noundef %13)
  br i1 %6, label %29, label %15

15:                                               ; preds = %3
  %16 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.87)
  %17 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %16)
  %18 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %19 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %19, ptr %18, align 8, !tbaa !15
  %20 = tail call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %17, ptr noundef nonnull %18, i32 noundef 1, ptr noundef nonnull @.str.64, i1 noundef false, i32 noundef %2)
  %21 = tail call fastcc ptr @pg_rows(ptr noundef nonnull readonly %0, ptr noundef %20)
  %22 = load i64, ptr %21, align 8, !tbaa !79
  %23 = icmp eq i64 %22, 0
  br i1 %23, label %40, label %24

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !80
  %27 = load i64, ptr %26, align 8, !tbaa !20
  %28 = inttoptr i64 %27 to ptr
  br label %40

29:                                               ; preds = %3
  %30 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.84)
  %31 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %30)
  %32 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %31, ptr noundef nonnull @.str.64, i32 noundef %2)
  %33 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !24
  %34 = tail call i32 %33(ptr noundef %32, i32 noundef 1, i64 noundef %1) #52
  %35 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %32, i32 noundef %2)
  br i1 %35, label %36, label %40

36:                                               ; preds = %29
  %37 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %32)
  %38 = load ptr, ptr @sql_finalize, align 8, !tbaa !24
  %39 = tail call i32 %38(ptr noundef %32) #52
  br label %40

40:                                               ; preds = %24, %15, %36, %29
  %41 = phi ptr [ null, %29 ], [ %37, %36 ], [ %28, %24 ], [ null, %15 ]
  ret ptr %41
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #44 {
  store i32 404, ptr @next_status, align 4, !tbaa !6
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !248
  %6 = load ptr, ptr %5, align 8, !tbaa !233
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.296, ptr noundef %6)
  %8 = tail call ptr @rt_int_text(i64 noundef %1)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.297, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %9)
  tail call void @rt_fail(ptr noundef %10, i32 noundef %2) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_has(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp ne ptr %4, null
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_add(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca [16 x i8], align 1
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca %struct.Buffer, align 8
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %10 = load ptr, ptr %9, align 8, !tbaa !243
  %11 = icmp eq ptr %10, null
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load ptr, ptr %12, align 8, !tbaa !248
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = load i64, ptr %14, align 8, !tbaa !253
  %16 = getelementptr inbounds i64, ptr %1, i64 %15
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = icmp eq i64 %17, 0
  br i1 %11, label %85, label %19

19:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !220
  %22 = trunc i64 %21 to i32
  %23 = tail call fastcc ptr @pg_values(i32 noundef %22)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.75)
  %24 = load ptr, ptr %13, align 8, !tbaa !233
  %25 = tail call fastcc ptr @quoted(ptr noundef %24)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %25)
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %27

27:                                               ; preds = %57, %19
  %28 = phi i64 [ 0, %19 ], [ %59, %57 ]
  %29 = phi i32 [ 0, %19 ], [ %58, %57 ]
  %30 = load i64, ptr %20, align 8, !tbaa !220
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %34, label %32

32:                                               ; preds = %27
  %33 = icmp eq i32 %29, 0
  br i1 %33, label %62, label %60

34:                                               ; preds = %27
  %35 = load i64, ptr %14, align 8, !tbaa !253
  %36 = icmp eq i64 %28, %35
  %37 = select i1 %36, i1 %18, i1 false
  br i1 %37, label %57, label %38

38:                                               ; preds = %34
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %39 = icmp eq i32 %29, 0
  %40 = select i1 %39, ptr @.str.9, ptr @.str.59
  %41 = add nsw i32 %29, 1
  %42 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 16, ptr noundef nonnull @.str.298, ptr noundef nonnull %40, i32 noundef %41)
  %43 = select i1 %39, ptr @.str.60, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %43)
  %44 = load ptr, ptr %26, align 8, !tbaa !222
  %45 = getelementptr inbounds nuw %struct.Field, ptr %44, i64 %28
  %46 = load ptr, ptr %45, align 8, !tbaa !210
  %47 = tail call fastcc ptr @quoted(ptr noundef %46)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %6)
  %48 = getelementptr inbounds nuw i64, ptr %1, i64 %28
  %49 = load i64, ptr %48, align 8, !tbaa !20
  %50 = load ptr, ptr %26, align 8, !tbaa !222
  %51 = getelementptr inbounds nuw %struct.Field, ptr %50, i64 %28
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %53 = load ptr, ptr %52, align 8, !tbaa !212
  %54 = tail call fastcc ptr @pg_value(i64 noundef %49, ptr noundef %53)
  %55 = sext i32 %29 to i64
  %56 = getelementptr inbounds ptr, ptr %23, i64 %55
  store ptr %54, ptr %56, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  br label %57

57:                                               ; preds = %38, %34
  %58 = phi i32 [ %29, %34 ], [ %41, %38 ]
  %59 = add nuw nsw i64 %28, 1
  br label %27, !llvm.loop !270

60:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.78)
  %61 = load ptr, ptr %5, align 8, !tbaa !215
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %61)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.62)
  br label %64

62:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.79)
  %63 = load ptr, ptr %5, align 8, !tbaa !215
  br label %64

64:                                               ; preds = %62, %60
  %65 = phi ptr [ %63, %62 ], [ %61, %60 ]
  tail call void @free(ptr noundef %65) #52
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.299)
  %66 = call fastcc ptr @take_text(ptr noundef %4)
  %67 = tail call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %66, ptr noundef %23, i32 noundef %29, ptr noundef nonnull @.str.80, i1 noundef false, i32 noundef %2)
  %68 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !24
  %69 = tail call ptr %68(ptr noundef %67, i32 noundef 0, i32 noundef 0) #52
  %70 = tail call i64 @strtoll(ptr noundef captures(none) %69, ptr noundef null, i32 noundef 10) #52
  %71 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %71(ptr noundef %67) #52
  br i1 %18, label %82, label %72

72:                                               ; preds = %64
  %73 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %74 = load ptr, ptr %13, align 8, !tbaa !233
  %75 = tail call fastcc ptr @quoted(ptr noundef %74)
  store ptr %75, ptr %73, align 8, !tbaa !15
  %76 = load ptr, ptr %13, align 8, !tbaa !233
  %77 = tail call fastcc ptr @quoted(ptr noundef %76)
  %78 = tail call ptr @rt_join(ptr noundef nonnull @.str.300, ptr noundef %77)
  %79 = tail call ptr @rt_join(ptr noundef %78, ptr noundef nonnull @.str.301)
  %80 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  %81 = tail call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %79, ptr noundef nonnull %73, i32 noundef 1, ptr noundef nonnull @.str.80, i1 noundef false, i32 noundef %2)
  tail call void %80(ptr noundef %81) #52
  br label %82

82:                                               ; preds = %64, %72
  %83 = load i64, ptr %14, align 8, !tbaa !253
  %84 = getelementptr inbounds i64, ptr %1, i64 %83
  store i64 %70, ptr %84, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %154

85:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.75)
  %86 = load ptr, ptr %13, align 8, !tbaa !233
  %87 = tail call fastcc ptr @quoted(ptr noundef %86)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %87)
  %88 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %90 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %91

91:                                               ; preds = %111, %85
  %92 = phi i64 [ 0, %85 ], [ %112, %111 ]
  %93 = load i64, ptr %88, align 8, !tbaa !220
  %94 = icmp slt i64 %92, %93
  br i1 %94, label %98, label %95

95:                                               ; preds = %91
  %96 = load i64, ptr %89, align 8, !tbaa !224
  %97 = icmp eq i64 %96, 0
  br i1 %97, label %115, label %113

98:                                               ; preds = %91
  %99 = load i64, ptr %14, align 8, !tbaa !253
  %100 = icmp eq i64 %92, %99
  %101 = select i1 %100, i1 %18, i1 false
  br i1 %101, label %111, label %102

102:                                              ; preds = %98
  %103 = load i64, ptr %89, align 8, !tbaa !224
  %104 = icmp eq i64 %103, 0
  %105 = select i1 %104, ptr @.str.60, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %105)
  %106 = load ptr, ptr %90, align 8, !tbaa !222
  %107 = getelementptr inbounds nuw %struct.Field, ptr %106, i64 %92
  %108 = load ptr, ptr %107, align 8, !tbaa !210
  %109 = tail call fastcc ptr @quoted(ptr noundef %108)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %109)
  %110 = select i1 %104, ptr @.str.77, ptr @.str.76
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %110)
  br label %111

111:                                              ; preds = %98, %102
  %112 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !271

113:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.78)
  %114 = load ptr, ptr %8, align 8, !tbaa !215
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %114)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.62)
  br label %117

115:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.79)
  %116 = load ptr, ptr %8, align 8, !tbaa !215
  br label %117

117:                                              ; preds = %115, %113
  %118 = phi ptr [ %116, %115 ], [ %114, %113 ]
  tail call void @free(ptr noundef %118) #52
  %119 = call fastcc ptr @take_text(ptr noundef %7)
  %120 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %119, ptr noundef nonnull @.str.80, i32 noundef %2)
  br label %121

121:                                              ; preds = %140, %117
  %122 = phi i32 [ 1, %117 ], [ %141, %140 ]
  %123 = phi i64 [ 0, %117 ], [ %142, %140 ]
  %124 = load i64, ptr %88, align 8, !tbaa !220
  %125 = icmp slt i64 %123, %124
  br i1 %125, label %128, label %126

126:                                              ; preds = %121
  %127 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %120, i32 noundef %2)
  br i1 %18, label %143, label %150

128:                                              ; preds = %121
  %129 = load i64, ptr %14, align 8, !tbaa !253
  %130 = icmp eq i64 %123, %129
  %131 = select i1 %130, i1 %18, i1 false
  br i1 %131, label %140, label %132

132:                                              ; preds = %128
  %133 = add nsw i32 %122, 1
  %134 = getelementptr inbounds nuw i64, ptr %1, i64 %123
  %135 = load i64, ptr %134, align 8, !tbaa !20
  %136 = load ptr, ptr %90, align 8, !tbaa !222
  %137 = getelementptr inbounds nuw %struct.Field, ptr %136, i64 %123
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 8
  %139 = load ptr, ptr %138, align 8, !tbaa !212
  tail call fastcc void @bind_value(ptr noundef %120, i32 noundef %122, i64 noundef %135, ptr noundef %139)
  br label %140

140:                                              ; preds = %132, %128
  %141 = phi i32 [ %122, %128 ], [ %133, %132 ]
  %142 = add nuw nsw i64 %123, 1
  br label %121, !llvm.loop !272

143:                                              ; preds = %126
  %144 = load ptr, ptr @sql_last_insert_rowid, align 8, !tbaa !24
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %146 = load ptr, ptr %145, align 8, !tbaa !258
  %147 = tail call i64 %144(ptr noundef %146) #52
  %148 = load i64, ptr %14, align 8, !tbaa !253
  %149 = getelementptr inbounds i64, ptr %1, i64 %148
  store i64 %147, ptr %149, align 8, !tbaa !20
  br label %150

150:                                              ; preds = %143, %126
  %151 = load i64, ptr %14, align 8, !tbaa !253
  %152 = getelementptr inbounds i64, ptr %1, i64 %151
  %153 = load i64, ptr %152, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %154

154:                                              ; preds = %150, %82
  %155 = phi i64 [ %70, %82 ], [ %153, %150 ]
  ret i64 %155
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_save(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca [16 x i8], align 1
  %6 = alloca [24 x i8], align 1
  %7 = alloca %struct.Buffer, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load ptr, ptr %8, align 8, !tbaa !243
  %10 = icmp eq ptr %9, null
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !248
  br i1 %10, label %65, label %13

13:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !220
  %16 = trunc i64 %15 to i32
  %17 = add nsw i32 %16, 1
  %18 = tail call fastcc ptr @pg_values(i32 noundef %17)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.81)
  %19 = load ptr, ptr %12, align 8, !tbaa !233
  %20 = tail call fastcc ptr @quoted(ptr noundef %19)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %20)
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %22

22:                                               ; preds = %26, %13
  %23 = phi i64 [ 0, %13 ], [ %44, %26 ]
  %24 = load i64, ptr %14, align 8, !tbaa !220
  %25 = icmp slt i64 %23, %24
  br i1 %25, label %26, label %45

26:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %27 = trunc i64 %23 to i32
  %28 = add nsw i32 %27, 1
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 16, ptr noundef nonnull @.str.302, i32 noundef %28)
  %30 = icmp eq i64 %23, 0
  %31 = select i1 %30, ptr @.str.82, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %31)
  %32 = load ptr, ptr %21, align 8, !tbaa !222
  %33 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %23
  %34 = load ptr, ptr %33, align 8, !tbaa !210
  %35 = tail call fastcc ptr @quoted(ptr noundef %34)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %35)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %5)
  %36 = getelementptr inbounds nuw i64, ptr %1, i64 %23
  %37 = load i64, ptr %36, align 8, !tbaa !20
  %38 = load ptr, ptr %21, align 8, !tbaa !222
  %39 = getelementptr inbounds nuw %struct.Field, ptr %38, i64 %23
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load ptr, ptr %40, align 8, !tbaa !212
  %42 = tail call fastcc ptr @pg_value(i64 noundef %37, ptr noundef %41)
  %43 = getelementptr inbounds nuw ptr, ptr %18, i64 %23
  store ptr %42, ptr %43, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  %44 = add nuw nsw i64 %23, 1
  br label %22, !llvm.loop !273

45:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %46 = trunc i64 %24 to i32
  %47 = add nsw i32 %46, 1
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 24, ptr noundef nonnull @.str.303, i32 noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %6)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %50 = load i64, ptr %49, align 8, !tbaa !253
  %51 = getelementptr inbounds i64, ptr %1, i64 %50
  %52 = load i64, ptr %51, align 8, !tbaa !20
  %53 = tail call ptr @rt_int_text(i64 noundef %52)
  %54 = load i64, ptr %14, align 8, !tbaa !220
  %55 = getelementptr inbounds ptr, ptr %18, i64 %54
  store ptr %53, ptr %55, align 8, !tbaa !15
  %56 = call fastcc ptr @take_text(ptr noundef %4)
  %57 = load i64, ptr %14, align 8, !tbaa !220
  %58 = trunc i64 %57 to i32
  %59 = add nsw i32 %58, 1
  %60 = tail call fastcc i1 @pg_changed(ptr noundef readonly %0, ptr noundef %56, ptr noundef %18, i32 noundef %59, ptr noundef nonnull @.str.85, i32 noundef %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br i1 %60, label %118, label %61

61:                                               ; preds = %45
  %62 = load i64, ptr %49, align 8, !tbaa !253
  %63 = getelementptr inbounds i64, ptr %1, i64 %62
  %64 = load i64, ptr %63, align 8, !tbaa !20
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %64, i32 noundef %2) #67
  unreachable

65:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.81)
  %66 = load ptr, ptr %12, align 8, !tbaa !233
  %67 = tail call fastcc ptr @quoted(ptr noundef %66)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %67)
  %68 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %70

70:                                               ; preds = %77, %65
  %71 = phi i64 [ 0, %65 ], [ %84, %77 ]
  %72 = load i64, ptr %68, align 8, !tbaa !220
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %77, label %74

74:                                               ; preds = %70
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.84)
  %75 = call fastcc ptr @take_text(ptr noundef %7)
  %76 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %75, ptr noundef nonnull @.str.85, i32 noundef %2)
  br label %85

77:                                               ; preds = %70
  %78 = icmp eq i64 %71, 0
  %79 = select i1 %78, ptr @.str.82, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %79)
  %80 = load ptr, ptr %69, align 8, !tbaa !222
  %81 = getelementptr inbounds nuw %struct.Field, ptr %80, i64 %71
  %82 = load ptr, ptr %81, align 8, !tbaa !210
  %83 = tail call fastcc ptr @quoted(ptr noundef %82)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %83)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.83)
  %84 = add nuw nsw i64 %71, 1
  br label %70, !llvm.loop !274

85:                                               ; preds = %104, %74
  %86 = phi i64 [ %105, %104 ], [ 0, %74 ]
  %87 = load i64, ptr %68, align 8, !tbaa !220
  %88 = icmp sgt i64 %87, %86
  br i1 %88, label %104, label %89

89:                                               ; preds = %85
  %90 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !24
  %91 = trunc i64 %87 to i32
  %92 = add nsw i32 %91, 1
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %94 = load i64, ptr %93, align 8, !tbaa !253
  %95 = getelementptr inbounds i64, ptr %1, i64 %94
  %96 = load i64, ptr %95, align 8, !tbaa !20
  %97 = tail call i32 %90(ptr noundef %76, i32 noundef %92, i64 noundef %96) #52
  %98 = tail call fastcc i1 @step(ptr noundef %0, ptr noundef %76, i32 noundef %2)
  %99 = load ptr, ptr @sql_changes, align 8, !tbaa !24
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !258
  %102 = tail call i32 %99(ptr noundef %101) #52
  %103 = icmp eq i32 %102, 0
  br i1 %103, label %113, label %117

104:                                              ; preds = %85
  %105 = add nuw nsw i64 %86, 1
  %106 = getelementptr inbounds nuw i64, ptr %1, i64 %86
  %107 = load i64, ptr %106, align 8, !tbaa !20
  %108 = load ptr, ptr %69, align 8, !tbaa !222
  %109 = getelementptr inbounds nuw %struct.Field, ptr %108, i64 %86
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load ptr, ptr %110, align 8, !tbaa !212
  %112 = trunc nuw i64 %105 to i32
  tail call fastcc void @bind_value(ptr noundef %76, i32 noundef %112, i64 noundef %107, ptr noundef %111)
  br label %85, !llvm.loop !275

113:                                              ; preds = %89
  %114 = load i64, ptr %93, align 8, !tbaa !253
  %115 = getelementptr inbounds i64, ptr %1, i64 %114
  %116 = load i64, ptr %115, align 8, !tbaa !20
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %116, i32 noundef %2) #67
  unreachable

117:                                              ; preds = %89
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %118

118:                                              ; preds = %45, %117
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_remove(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %5 = load ptr, ptr %4, align 8, !tbaa !243
  %6 = icmp eq ptr %5, null
  br i1 %6, label %17, label %7

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %9 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %9, ptr %8, align 8, !tbaa !15
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !248
  %12 = load ptr, ptr %11, align 8, !tbaa !233
  %13 = tail call fastcc ptr @quoted(ptr noundef %12)
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.86, ptr noundef %13)
  %15 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.87)
  %16 = tail call fastcc i1 @pg_changed(ptr noundef nonnull %0, ptr noundef %15, ptr noundef nonnull %8, i32 noundef 1, ptr noundef nonnull @.str.88, i32 noundef %2)
  br label %33

17:                                               ; preds = %3
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %19 = load ptr, ptr %18, align 8, !tbaa !248
  %20 = load ptr, ptr %19, align 8, !tbaa !233
  %21 = tail call fastcc ptr @quoted(ptr noundef %20)
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.86, ptr noundef %21)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.84)
  %24 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %23, ptr noundef nonnull @.str.88, i32 noundef %2)
  %25 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !24
  %26 = tail call i32 %25(ptr noundef %24, i32 noundef 1, i64 noundef %1) #52
  %27 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %24, i32 noundef %2)
  %28 = load ptr, ptr @sql_changes, align 8, !tbaa !24
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !258
  %31 = tail call i32 %28(ptr noundef %30) #52
  %32 = icmp sgt i32 %31, 0
  br label %33

33:                                               ; preds = %17, %7
  %34 = phi i1 [ %16, %7 ], [ %32, %17 ]
  %35 = zext i1 %34 to i64
  ret i64 %35
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_values(i32 noundef %0) unnamed_addr #42 {
  %2 = tail call i32 @llvm.umax.i32(i32 %0, i32 1)
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 3
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef true)
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i1 @pg_changed(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef range(i32 -2147483647, -2147483648) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) unnamed_addr #42 {
  %7 = tail call fastcc ptr @pg_run(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4, i1 noundef false, i32 noundef %5)
  %8 = load ptr, ptr @pg_PQcmdTuples, align 8, !tbaa !24
  %9 = tail call ptr %8(ptr noundef %7) #52
  %10 = load i8, ptr %9, align 1
  %11 = icmp eq i8 %10, 48
  br i1 %11, label %12, label %16

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %14 = load i8, ptr %13, align 1
  %15 = icmp ne i8 %14, 0
  br label %16

16:                                               ; preds = %6, %12
  %17 = phi i1 [ true, %6 ], [ %15, %12 ]
  %18 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %18(ptr noundef %7) #52
  ret i1 %17
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_unique(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #42 {
  tail call fastcc void @make_index(ptr noundef %0, ptr noundef %1, i1 noundef true, i32 noundef %2)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @make_index(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i1 noundef %2, i32 noundef %3) unnamed_addr #42 {
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load ptr, ptr %8, align 8, !tbaa !248
  %10 = load ptr, ptr %9, align 8, !tbaa !233
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %10)
  %11 = select i1 %2, ptr @.str.304, ptr @.str.305
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %13

13:                                               ; preds = %47, %4
  %14 = phi ptr [ %1, %4 ], [ %52, %47 ]
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %53, label %17

17:                                               ; preds = %13
  %18 = tail call i64 @strspn(ptr noundef nonnull %14, ptr noundef nonnull @.str.288) #71
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 %18
  %20 = tail call i64 @strcspn(ptr noundef nonnull %19, ptr noundef nonnull @.str.288) #71
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %53, label %22

22:                                               ; preds = %17
  %23 = tail call fastcc ptr @copy_part(ptr noundef nonnull %19, i64 noundef %20)
  %24 = load ptr, ptr %8, align 8, !tbaa !248
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !220
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %28 = tail call i64 @llvm.smax.i64(i64 %26, i64 0)
  br label %29

29:                                               ; preds = %34, %22
  %30 = phi i1 [ false, %22 ], [ %40, %34 ]
  %31 = phi i64 [ 0, %22 ], [ %41, %34 ]
  %32 = icmp eq i64 %31, %28
  br i1 %32, label %33, label %34

33:                                               ; preds = %29
  br i1 %30, label %47, label %42

34:                                               ; preds = %29
  %35 = load ptr, ptr %27, align 8, !tbaa !222
  %36 = getelementptr inbounds nuw %struct.Field, ptr %35, i64 %31
  %37 = load ptr, ptr %36, align 8, !tbaa !210
  %38 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(1) %23) #71
  %39 = icmp eq i32 %38, 0
  %40 = or i1 %30, %39
  %41 = add nuw i64 %31, 1
  br label %29, !llvm.loop !276

42:                                               ; preds = %33
  %43 = load ptr, ptr %24, align 8, !tbaa !233
  %44 = tail call ptr @rt_join(ptr noundef %43, ptr noundef nonnull @.str.306)
  %45 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %23)
  %46 = tail call ptr @rt_join(ptr noundef %45, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %3) #67
  unreachable

47:                                               ; preds = %33
  %48 = load i64, ptr %12, align 8, !tbaa !224
  %49 = icmp eq i64 %48, 0
  %50 = select i1 %49, ptr @.str.9, ptr @.str.59
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %50)
  %51 = tail call fastcc ptr @quoted(ptr noundef %23)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %51)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.307)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %23)
  %52 = getelementptr inbounds nuw i8, ptr %19, i64 %20
  br label %13, !llvm.loop !277

53:                                               ; preds = %17, %13
  %54 = load i64, ptr %12, align 8, !tbaa !224
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  tail call void @rt_fail(ptr noundef nonnull @.str.308, i32 noundef %3) #67
  unreachable

57:                                               ; preds = %53
  %58 = select i1 %2, ptr @.str.309, ptr @.str.310
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %58)
  %59 = call fastcc ptr @take_text(ptr noundef %6)
  %60 = tail call fastcc ptr @quoted(ptr noundef %59)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %60)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.311)
  %61 = load ptr, ptr %8, align 8, !tbaa !248
  %62 = load ptr, ptr %61, align 8, !tbaa !233
  %63 = tail call fastcc ptr @quoted(ptr noundef %62)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %63)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.60)
  %64 = call fastcc ptr @take_text(ptr noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %64)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.62)
  %65 = call fastcc ptr @take_text(ptr noundef %5)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %67 = load ptr, ptr %66, align 8, !tbaa !243
  %68 = icmp eq ptr %67, null
  br i1 %68, label %74, label %69

69:                                               ; preds = %57
  %70 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %65, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.9, i1 noundef true, i32 noundef %3)
  %71 = icmp eq ptr %70, null
  br i1 %71, label %80, label %72

72:                                               ; preds = %69
  %73 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %73(ptr noundef nonnull %70) #52
  br label %101

74:                                               ; preds = %57
  %75 = load ptr, ptr @sql_exec, align 8, !tbaa !24
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !258
  %78 = tail call i32 %75(ptr noundef %77, ptr noundef %65, ptr noundef null, ptr noundef null, ptr noundef null) #52
  %79 = icmp eq i32 %78, 0
  br i1 %79, label %101, label %80

80:                                               ; preds = %69, %74
  br i1 %2, label %81, label %88

81:                                               ; preds = %80
  %82 = tail call ptr @rt_join(ptr noundef nonnull @.str.312, ptr noundef %1)
  %83 = tail call ptr @rt_join(ptr noundef %82, ptr noundef nonnull @.str.313)
  %84 = load ptr, ptr %8, align 8, !tbaa !248
  %85 = load ptr, ptr %84, align 8, !tbaa !233
  %86 = tail call ptr @rt_join(ptr noundef %85, ptr noundef nonnull @.str.314)
  %87 = tail call ptr @rt_join(ptr noundef %83, ptr noundef %86)
  tail call void @rt_fail(ptr noundef %87, i32 noundef %3) #67
  unreachable

88:                                               ; preds = %80
  %89 = load ptr, ptr %66, align 8, !tbaa !243
  %90 = icmp eq ptr %89, null
  br i1 %90, label %98, label %91

91:                                               ; preds = %88
  %92 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !24
  %93 = load ptr, ptr %89, align 8, !tbaa !250
  %94 = tail call ptr %92(ptr noundef %93) #52
  %95 = tail call ptr @rt_copy(ptr noundef %94)
  %96 = tail call ptr @rt_trim(ptr noundef %95)
  %97 = tail call ptr @rt_join(ptr noundef nonnull @.str.265, ptr noundef %96)
  tail call void @rt_fail(ptr noundef %97, i32 noundef %3) #67
  unreachable

98:                                               ; preds = %88
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !258
  tail call fastcc void @database_problem(ptr noundef %100, ptr noundef nonnull @.str.265, i32 noundef %3) #67
  unreachable

101:                                              ; preds = %72, %74
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_index(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #42 {
  tail call fastcc void @make_index(ptr noundef %0, ptr noundef %1, i1 noundef false, i32 noundef %2)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_count(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !243
  %5 = icmp eq ptr %4, null
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !248
  %8 = load ptr, ptr %7, align 8, !tbaa !233
  %9 = tail call fastcc ptr @quoted(ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.89, ptr noundef %9)
  br i1 %5, label %17, label %11

11:                                               ; preds = %2
  %12 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %10, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.64, i1 noundef false, i32 noundef %1)
  %13 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !24
  %14 = tail call ptr %13(ptr noundef %12, i32 noundef 0, i32 noundef 0) #52
  %15 = tail call i64 @strtoll(ptr noundef captures(none) %14, ptr noundef null, i32 noundef 10) #52
  %16 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %16(ptr noundef %12) #52
  br label %24

17:                                               ; preds = %2
  %18 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %10, ptr noundef nonnull @.str.64, i32 noundef %1)
  %19 = tail call fastcc i1 @step(ptr noundef nonnull %0, ptr noundef %18, i32 noundef %1)
  %20 = load ptr, ptr @sql_column_int64, align 8, !tbaa !24
  %21 = tail call i64 %20(ptr noundef %18, i32 noundef 0) #52
  %22 = load ptr, ptr @sql_finalize, align 8, !tbaa !24
  %23 = tail call i32 %22(ptr noundef %18) #52
  br label %24

24:                                               ; preds = %17, %11
  %25 = phi i64 [ %15, %11 ], [ %21, %17 ]
  ret i64 %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_run(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef readonly captures(none) %4, i1 noundef %5, i32 noundef %6) unnamed_addr #42 {
  %8 = load ptr, ptr @pg_PQexecParams, align 8, !tbaa !24
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %10 = load ptr, ptr %9, align 8, !tbaa !243
  %11 = load ptr, ptr %10, align 8, !tbaa !250
  %12 = tail call ptr %8(ptr noundef %11, ptr noundef %1, i32 noundef %3, ptr noundef null, ptr noundef %2, ptr noundef null, ptr noundef null, i32 noundef 0) #52
  %13 = icmp eq ptr %12, null
  br i1 %13, label %36, label %14

14:                                               ; preds = %7
  %15 = load ptr, ptr @pg_PQresultStatus, align 8, !tbaa !24
  %16 = tail call i32 %15(ptr noundef nonnull %12) #52
  %17 = add i32 %16, -1
  %18 = icmp ult i32 %17, 2
  br i1 %18, label %76, label %19

19:                                               ; preds = %14
  %20 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !24
  %21 = tail call ptr %20(ptr noundef nonnull %12, i32 noundef 67) #52
  %22 = icmp eq ptr %21, null
  br i1 %22, label %27, label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !24
  %25 = tail call ptr %24(ptr noundef nonnull %12, i32 noundef 67) #52
  %26 = tail call ptr @rt_copy(ptr noundef %25)
  br label %27

27:                                               ; preds = %19, %23
  %28 = phi ptr [ @.str.9, %19 ], [ %26, %23 ]
  %29 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !24
  %30 = tail call ptr %29(ptr noundef nonnull %12, i32 noundef 68) #52
  %31 = icmp eq ptr %30, null
  br i1 %31, label %36, label %32

32:                                               ; preds = %27
  %33 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !24
  %34 = tail call ptr %33(ptr noundef nonnull %12, i32 noundef 68) #52
  %35 = tail call ptr @rt_copy(ptr noundef %34)
  br label %36

36:                                               ; preds = %7, %27, %32
  %37 = phi ptr [ %28, %32 ], [ %28, %27 ], [ @.str.9, %7 ]
  %38 = phi ptr [ %35, %32 ], [ @.str.9, %27 ], [ @.str.9, %7 ]
  %39 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !24
  %40 = load ptr, ptr %9, align 8, !tbaa !243
  %41 = load ptr, ptr %40, align 8, !tbaa !250
  %42 = tail call ptr %39(ptr noundef %41) #52
  %43 = tail call ptr @rt_copy(ptr noundef %42)
  %44 = tail call ptr @rt_trim(ptr noundef %43)
  br i1 %13, label %47, label %45

45:                                               ; preds = %36
  %46 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %46(ptr noundef nonnull %12) #52
  br label %47

47:                                               ; preds = %45, %36
  br i1 %5, label %76, label %48

48:                                               ; preds = %47
  %49 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(6) @.str.315) #71
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %67

51:                                               ; preds = %48
  %52 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %38, ptr noundef nonnull dereferenceable(1) @.str.316) #71
  %53 = icmp eq ptr %52, null
  br i1 %53, label %59, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 5
  %56 = tail call i64 @strcspn(ptr noundef nonnull %55, ptr noundef nonnull @.str.62) #71
  %57 = tail call fastcc ptr @copy_part(ptr noundef nonnull %55, i64 noundef %56)
  %58 = tail call ptr @rt_replace(ptr noundef %57, ptr noundef nonnull @.str.59, ptr noundef nonnull @.str.289)
  br label %59

59:                                               ; preds = %51, %54
  %60 = phi ptr [ %58, %54 ], [ @.str.317, %51 ]
  store i32 409, ptr @next_status, align 4, !tbaa !6
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load ptr, ptr %61, align 8, !tbaa !248
  %63 = load ptr, ptr %62, align 8, !tbaa !233
  %64 = tail call ptr @rt_join(ptr noundef nonnull @.str.290, ptr noundef %63)
  %65 = tail call ptr @rt_join(ptr noundef %64, ptr noundef nonnull @.str.291)
  %66 = tail call ptr @rt_join(ptr noundef %65, ptr noundef %60)
  tail call void @rt_fail(ptr noundef %66, i32 noundef %6) #67
  unreachable

67:                                               ; preds = %48
  %68 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %44, ptr noundef nonnull dereferenceable(7) @.str.318, i64 noundef 6) #71
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw i8, ptr %44, i64 6
  %72 = tail call ptr @rt_trim(ptr noundef nonnull %71)
  br label %73

73:                                               ; preds = %70, %67
  %74 = phi ptr [ %44, %67 ], [ %72, %70 ]
  %75 = tail call ptr @rt_join(ptr noundef %4, ptr noundef %74)
  tail call void @rt_fail(ptr noundef %75, i32 noundef %6) #67
  unreachable

76:                                               ; preds = %47, %14
  %77 = phi ptr [ %12, %14 ], [ null, %47 ]
  ret ptr %77
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !243
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !258
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.90, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @pg_changes(ptr noundef readonly captures(none) %0, i32 noundef range(i32 -1, 2) %1, i32 noundef %2) unnamed_addr #42 {
  %4 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load ptr, ptr %5, align 8, !tbaa !243
  %7 = icmp sgt i32 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !278
  br i1 %7, label %10, label %19

10:                                               ; preds = %3
  %11 = icmp eq i32 %9, 0
  br i1 %11, label %14, label %12

12:                                               ; preds = %10
  %13 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.319, i32 noundef %9)
  br label %16

14:                                               ; preds = %10
  %15 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.320)
  br label %16

16:                                               ; preds = %14, %12
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %17 = load i32, ptr %8, align 8, !tbaa !278
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %8, align 8, !tbaa !278
  br label %42

19:                                               ; preds = %3
  %20 = icmp sgt i32 %9, 0
  br i1 %20, label %21, label %23

21:                                               ; preds = %19
  %22 = add nsw i32 %9, -1
  store i32 %22, ptr %8, align 8, !tbaa !278
  br label %23

23:                                               ; preds = %21, %19
  %24 = phi i32 [ %22, %21 ], [ %9, %19 ]
  %25 = icmp eq i32 %1, 0
  br i1 %25, label %26, label %33

26:                                               ; preds = %23
  %27 = icmp eq i32 %24, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %26
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.321, i32 noundef %24)
  br label %32

30:                                               ; preds = %26
  %31 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.322)
  br label %32

32:                                               ; preds = %30, %28
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %42

33:                                               ; preds = %23
  %34 = load ptr, ptr @problem, align 8, !tbaa !15
  %35 = icmp eq i32 %24, 0
  br i1 %35, label %40, label %36

36:                                               ; preds = %33
  %37 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.323, i32 noundef %24)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %38 = load i32, ptr %8, align 8, !tbaa !278
  %39 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.321, i32 noundef %38)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %41

40:                                               ; preds = %33
  tail call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull @.str.324, i32 noundef %2)
  br label %41

41:                                               ; preds = %40, %36
  store ptr %34, ptr @problem, align 8, !tbaa !15
  br label %42

42:                                               ; preds = %41, %32, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_keep(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !243
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !258
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.91, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_undo(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !243
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef -1, i32 noundef %1)
  br label %11

7:                                                ; preds = %2
  %8 = load ptr, ptr @problem, align 8, !tbaa !15
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !258
  tail call fastcc void @run_sql(ptr noundef %10, ptr noundef nonnull @.str.92, i32 noundef %1)
  store ptr %8, ptr @problem, align 8, !tbaa !15
  br label %11

11:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_again() local_unnamed_addr #44 {
  %1 = load i32, ptr @problem_status, align 4, !tbaa !6
  store i32 %1, ptr @next_status, align 4, !tbaa !6
  %2 = load ptr, ptr @problem, align 8, !tbaa !15
  %3 = load i32, ptr @problem_line, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %2, i32 noundef %3) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_send(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #42 {
  %6 = alloca [16 x i8], align 1
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca [18 x ptr], align 8
  %9 = alloca [5 x ptr], align 8
  %10 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(9) @.str.93, i64 noundef 8) #71
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %5
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.94, i64 noundef 7) #71
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %12, %5
  %16 = tail call ptr @strpbrk(ptr noundef nonnull %1, ptr noundef nonnull @.str.95) #71
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %15, %12
  %19 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %1)
  %20 = tail call ptr @rt_join(ptr noundef %19, ptr noundef nonnull @.str.96)
  tail call void @rt_fail(ptr noundef %20, i32 noundef %4) #67
  unreachable

21:                                               ; preds = %15
  %22 = tail call fastcc i1 @is_token(ptr noundef %0)
  br i1 %22, label %24, label %23

23:                                               ; preds = %21
  tail call void @rt_fail(ptr noundef nonnull @.str.97, i32 noundef %4) #67
  unreachable

24:                                               ; preds = %21
  tail call fastcc void @check_headers(ptr noundef %3, i32 noundef %4)
  %25 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.98) #71
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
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
  %37 = load ptr, ptr %26, align 8, !tbaa !116
  %38 = getelementptr inbounds nuw %struct.Entry, ptr %37, i64 %30
  %39 = load i64, ptr %38, align 8, !tbaa !119
  %40 = inttoptr i64 %39 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %40)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.5)
  %41 = load ptr, ptr %26, align 8, !tbaa !116
  %42 = getelementptr inbounds nuw %struct.Entry, ptr %41, i64 %30
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !128
  %45 = inttoptr i64 %44 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %45)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.6)
  br label %27, !llvm.loop !279

46:                                               ; preds = %32
  %47 = tail call fastcc i1 @has_header(ptr noundef %3, ptr noundef nonnull @.str.99)
  br i1 %47, label %53, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %2, align 1, !tbaa !19
  %50 = and i8 %49, -33
  %51 = icmp eq i8 %50, 91
  %52 = select i1 %51, ptr @.str.100, ptr @.str.101
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %52)
  br label %53

53:                                               ; preds = %48, %46, %32
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %6, ptr noundef nonnull align 1 dereferenceable(16) @.str.386, i64 16, i1 false)
  %54 = call ptr @mkdtemp(ptr noundef nonnull %6) #52
  %55 = icmp eq ptr %54, null
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  call void @rt_fail(ptr noundef nonnull @.str.329, i32 noundef %4) #67
  unreachable

57:                                               ; preds = %53
  %58 = call ptr @rt_copy(ptr noundef nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  %59 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.102)
  %60 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.103)
  %61 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.104)
  %62 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.105)
  %63 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.106)
  %64 = call fastcc i1 @write_file(ptr noundef %59, ptr noundef nonnull %2)
  br i1 %64, label %65, label %70

65:                                               ; preds = %57
  %66 = call fastcc ptr @take_text(ptr noundef %7)
  %67 = call fastcc i1 @write_file(ptr noundef %60, ptr noundef %66)
  br i1 %67, label %68, label %70

68:                                               ; preds = %65
  %69 = call fastcc i1 @write_file(ptr noundef %61, ptr noundef nonnull @.str.9)
  br label %70

70:                                               ; preds = %68, %65, %57
  %71 = phi i1 [ false, %65 ], [ false, %57 ], [ %69, %68 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #52
  store ptr @.str.107, ptr %8, align 8, !tbaa !15
  %72 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr @.str.108, ptr %72, align 8, !tbaa !15
  %73 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr @.str.109, ptr %73, align 8, !tbaa !15
  %74 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr @.str.110, ptr %74, align 8, !tbaa !15
  %75 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr @.str.111, ptr %75, align 8, !tbaa !15
  %76 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr @.str.112, ptr %76, align 8, !tbaa !15
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 48
  store ptr @.str.113, ptr %77, align 8, !tbaa !15
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 56
  store ptr @.str.114, ptr %78, align 8, !tbaa !15
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 64
  store ptr @.str.115, ptr %79, align 8, !tbaa !15
  %80 = getelementptr inbounds nuw i8, ptr %8, i64 72
  store ptr @.str.114, ptr %80, align 8, !tbaa !15
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 80
  store ptr @.str.116, ptr %81, align 8, !tbaa !15
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 88
  %83 = call ptr @rt_join(ptr noundef nonnull @.str.117, ptr noundef %60)
  store ptr %83, ptr %82, align 8, !tbaa !15
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 96
  store ptr @.str.118, ptr %84, align 8, !tbaa !15
  %85 = getelementptr inbounds nuw i8, ptr %8, i64 104
  store ptr %62, ptr %85, align 8, !tbaa !15
  %86 = getelementptr inbounds nuw i8, ptr %8, i64 112
  store ptr @.str.119, ptr %86, align 8, !tbaa !15
  %87 = getelementptr inbounds nuw i8, ptr %8, i64 120
  store ptr %61, ptr %87, align 8, !tbaa !15
  %88 = getelementptr inbounds nuw i8, ptr %8, i64 128
  store ptr @.str.120, ptr %88, align 8, !tbaa !15
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 136
  store ptr %1, ptr %89, align 8, !tbaa !15
  %90 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %91

91:                                               ; preds = %97, %70
  %92 = phi i64 [ 0, %70 ], [ %101, %97 ]
  %93 = icmp eq i64 %92, 18
  br i1 %93, label %94, label %97

94:                                               ; preds = %91
  %95 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(5) @.str.121) #71
  %96 = icmp eq i32 %95, 0
  br i1 %96, label %108, label %102

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw ptr, ptr %8, i64 %92
  %99 = load ptr, ptr %98, align 8, !tbaa !15
  %100 = ptrtoint ptr %99 to i64
  call void @rt_list_add(ptr noundef %90, i64 noundef %100)
  %101 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !280

102:                                              ; preds = %94
  br i1 %33, label %103, label %106

103:                                              ; preds = %102
  %104 = load i8, ptr %2, align 1, !tbaa !19
  %105 = icmp eq i8 %104, 0
  br i1 %105, label %110, label %106

106:                                              ; preds = %103, %102
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.123 to i64))
  %107 = ptrtoint ptr %0 to i64
  br label %108

108:                                              ; preds = %94, %106
  %109 = phi i64 [ %107, %106 ], [ ptrtoint (ptr @.str.122 to i64), %94 ]
  call void @rt_list_add(ptr noundef %90, i64 noundef %109)
  br i1 %33, label %110, label %111

110:                                              ; preds = %103, %108
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.124 to i64))
  br label %111

111:                                              ; preds = %110, %108
  %112 = load i8, ptr %2, align 1, !tbaa !19
  %113 = icmp eq i8 %112, 0
  br i1 %113, label %117, label %114

114:                                              ; preds = %111
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.125 to i64))
  %115 = call ptr @rt_join(ptr noundef nonnull @.str.117, ptr noundef %59)
  %116 = ptrtoint ptr %115 to i64
  call void @rt_list_add(ptr noundef %90, i64 noundef %116)
  br label %117

117:                                              ; preds = %114, %111
  br i1 %71, label %118, label %120

118:                                              ; preds = %117
  %119 = call fastcc i64 @run_program(ptr noundef %90, ptr noundef nonnull @.str.9, ptr noundef %63)
  br label %120

120:                                              ; preds = %117, %118
  %121 = phi i64 [ %119, %118 ], [ 1, %117 ]
  %122 = call fastcc ptr @read_file(ptr noundef %61)
  %123 = call fastcc ptr @read_file(ptr noundef %62)
  %124 = call fastcc ptr @read_file(ptr noundef %63)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #52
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
  %133 = call i32 @rmdir(ptr noundef %58) #52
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
  br label %129, !llvm.loop !281

139:                                              ; preds = %132, %132
  call void @rt_fail(ptr noundef nonnull @.str.126, i32 noundef %4) #67
  unreachable

140:                                              ; preds = %132
  %141 = icmp eq ptr %124, null
  br i1 %141, label %144, label %142

142:                                              ; preds = %140
  %143 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %124, ptr noundef nonnull dereferenceable(1) @.str.127) #71
  br label %144

144:                                              ; preds = %140, %142
  %145 = phi ptr [ %143, %142 ], [ null, %140 ]
  %146 = call ptr @rt_join(ptr noundef nonnull @.str.128, ptr noundef nonnull %1)
  %147 = icmp eq ptr %145, null
  br i1 %147, label %151, label %148

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 2
  %150 = call ptr @rt_trim(ptr noundef nonnull %149)
  br label %151

151:                                              ; preds = %144, %148
  %152 = phi ptr [ %150, %148 ], [ @.str.129, %144 ]
  %153 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %152)
  %154 = call ptr @rt_join(ptr noundef %146, ptr noundef %153)
  call void @rt_fail(ptr noundef %154, i32 noundef %4) #67
  unreachable

155:                                              ; preds = %132
  %156 = icmp eq ptr %122, null
  br i1 %156, label %157, label %159

157:                                              ; preds = %155
  %158 = call ptr @rt_join(ptr noundef nonnull %1, ptr noundef nonnull @.str.130)
  call void @rt_fail(ptr noundef %158, i32 noundef %4) #67
  unreachable

159:                                              ; preds = %155
  %160 = call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  store ptr %122, ptr %161, align 8, !tbaa !282
  %162 = getelementptr inbounds nuw i8, ptr %160, i64 24
  store ptr @.str.9, ptr %162, align 8, !tbaa !285
  %163 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %164 = getelementptr inbounds nuw i8, ptr %160, i64 16
  store ptr %163, ptr %164, align 8, !tbaa !286
  %165 = icmp eq ptr %123, null
  %166 = select i1 %165, ptr @.str.9, ptr %123
  br label %167

167:                                              ; preds = %198, %159
  %168 = phi ptr [ %166, %159 ], [ %201, %198 ]
  %169 = load i8, ptr %168, align 1, !tbaa !19
  %170 = icmp eq i8 %169, 0
  br i1 %170, label %171, label %172

171:                                              ; preds = %167
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  ret ptr %160

172:                                              ; preds = %167
  %173 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.131) #71
  %174 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %168, ptr noundef nonnull dereferenceable(6) @.str.132, i64 noundef 5) #71
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %176, label %181

176:                                              ; preds = %172
  %177 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  store ptr %177, ptr %164, align 8, !tbaa !286
  %178 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.18) #71
  %179 = getelementptr inbounds nuw i8, ptr %168, i64 %178
  %180 = call i64 @strtoll(ptr noundef nonnull captures(none) %179, ptr noundef null, i32 noundef 10) #52
  store i64 %180, ptr %160, align 8, !tbaa !287
  br label %198

181:                                              ; preds = %172
  %182 = call ptr @memchr(ptr noundef nonnull %168, i32 noundef 58, i64 noundef %173) #71
  %183 = icmp eq ptr %182, null
  br i1 %183, label %198, label %184

184:                                              ; preds = %181
  %185 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.43) #71
  %186 = getelementptr inbounds nuw i8, ptr %168, i64 %185
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 1
  %188 = xor i64 %185, -1
  %189 = add i64 %173, %188
  %190 = call fastcc ptr @copy_part(ptr noundef nonnull %187, i64 noundef %189)
  %191 = call ptr @rt_trim(ptr noundef %190)
  %192 = load ptr, ptr %164, align 8, !tbaa !286
  %193 = call fastcc ptr @copy_part(ptr noundef nonnull %168, i64 noundef %185)
  %194 = call ptr @rt_lower(ptr noundef %193)
  %195 = ptrtoint ptr %194 to i64
  %196 = ptrtoint ptr %191 to i64
  %197 = call ptr @rt_map_place(ptr noundef %192, i64 noundef %195)
  store i64 %196, ptr %197, align 8, !tbaa !20
  br label %198

198:                                              ; preds = %181, %184, %176
  %199 = getelementptr inbounds nuw i8, ptr %168, i64 %173
  %200 = call i64 @strspn(ptr noundef nonnull %199, ptr noundef nonnull @.str.131) #71
  %201 = getelementptr inbounds nuw i8, ptr %199, i64 %200
  br label %167, !llvm.loop !288
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i1 @is_token(ptr noundef readonly captures(none) %0) unnamed_addr #47 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strspn(ptr noundef nonnull %0, ptr noundef nonnull @.str.325) #71
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i1 [ false, %1 ], [ %8, %4 ]
  ret i1 %10
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @check_headers(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #42 {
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
  %11 = load ptr, ptr %3, align 8, !tbaa !116
  %12 = getelementptr inbounds nuw %struct.Entry, ptr %11, i64 %7
  %13 = load i64, ptr %12, align 8, !tbaa !119
  %14 = inttoptr i64 %13 to ptr
  %15 = tail call fastcc i1 @is_token(ptr noundef %14)
  br i1 %15, label %16, label %31

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !128
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call ptr @rt_lower(ptr noundef %14)
  %21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %20, ptr noundef nonnull dereferenceable(11) @.str.326) #71
  %22 = icmp eq i32 %21, 0
  %23 = select i1 %22, ptr @.str.327, ptr @.str.131
  %24 = tail call ptr @strpbrk(ptr noundef %19, ptr noundef nonnull %23) #71
  %25 = icmp eq ptr %24, null
  br i1 %25, label %4, label %26, !llvm.loop !289

26:                                               ; preds = %16
  %27 = load ptr, ptr %3, align 8, !tbaa !116
  %28 = getelementptr inbounds nuw %struct.Entry, ptr %27, i64 %7
  %29 = load i64, ptr %28, align 8, !tbaa !119
  %30 = inttoptr i64 %29 to ptr
  br label %31, !llvm.loop !289

31:                                               ; preds = %10, %26
  %32 = phi ptr [ %30, %26 ], [ %14, %10 ]
  %33 = tail call ptr @rt_join(ptr noundef nonnull @.str.328, ptr noundef %32)
  tail call void @rt_fail(ptr noundef %33, i32 noundef %1) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @has_header(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %4

4:                                                ; preds = %9, %2
  %5 = phi i64 [ -1, %2 ], [ %7, %9 ]
  %6 = add nsw i64 %5, 1
  %7 = tail call i64 @rt_map_next(ptr noundef %0, i64 noundef %6)
  %8 = icmp sgt i64 %7, -1
  br i1 %8, label %9, label %17

9:                                                ; preds = %4
  %10 = load ptr, ptr %3, align 8, !tbaa !116
  %11 = getelementptr inbounds nuw %struct.Entry, ptr %10, i64 %7
  %12 = load i64, ptr %11, align 8, !tbaa !119
  %13 = inttoptr i64 %12 to ptr
  %14 = tail call ptr @rt_lower(ptr noundef %13)
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %14, ptr noundef nonnull dereferenceable(1) %1) #71
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %4, !llvm.loop !290

17:                                               ; preds = %4, %9
  ret i1 %8
}

; Function Attrs: minsize nofree nounwind uwtable
define internal fastcc noundef i1 @write_file(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #48 {
  %3 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.30)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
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
define internal fastcc ptr @read_file(ptr noundef readonly captures(none) %0) unnamed_addr #42 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4096 x i8], align 1
  %4 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %19, label %6

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  br label %7

7:                                                ; preds = %10, %6
  %8 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %7
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %3, i64 noundef %8)
  br label %7, !llvm.loop !291

11:                                               ; preds = %7
  %12 = tail call i32 @fclose(ptr noundef nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !224
  %15 = call fastcc ptr @take_text(ptr noundef %2)
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %15) #71
  %17 = icmp eq i64 %16, %14
  %18 = select i1 %17, ptr %15, ptr null
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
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
define internal void @rt_use_https(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !24
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %61

6:                                                ; preds = %3, %13
  %7 = phi ptr [ %16, %13 ], [ null, %3 ]
  %8 = phi i64 [ %17, %13 ], [ 0, %3 ]
  %9 = icmp eq ptr %7, null
  %10 = icmp samesign ult i64 %8, 3
  %11 = select i1 %9, i1 %10, i1 false
  br i1 %11, label %13, label %12

12:                                               ; preds = %6
  br i1 %9, label %60, label %18

13:                                               ; preds = %6
  %14 = shl i64 %8, 2
  %15 = call ptr @llvm.load.relative.i64(ptr @__const.load_tls.places.rel, i64 %14)
  %16 = tail call ptr @dlopen(ptr noundef %15, i32 noundef 2) #52
  %17 = add nuw nsw i64 %8, 1
  br label %6, !llvm.loop !292

18:                                               ; preds = %12
  %19 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.333) #52
  store ptr %19, ptr @tls_TLS_server_method, align 8, !tbaa !24
  %20 = icmp ne ptr %19, null
  %21 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.334) #52
  store ptr %21, ptr @tls_SSL_CTX_new, align 8, !tbaa !24
  %22 = icmp ne ptr %21, null
  %23 = and i1 %20, %22
  %24 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.335) #52
  store ptr %24, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !24
  %25 = icmp ne ptr %24, null
  %26 = and i1 %23, %25
  %27 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.336) #52
  store ptr %27, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !24
  %28 = icmp ne ptr %27, null
  %29 = and i1 %26, %28
  %30 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.337) #52
  store ptr %30, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !24
  %31 = icmp ne ptr %30, null
  %32 = and i1 %29, %31
  %33 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.338) #52
  store ptr %33, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !24
  %34 = icmp ne ptr %33, null
  %35 = and i1 %32, %34
  %36 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.339) #52
  store ptr %36, ptr @tls_SSL_new, align 8, !tbaa !24
  %37 = icmp ne ptr %36, null
  %38 = and i1 %35, %37
  %39 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.340) #52
  store ptr %39, ptr @tls_SSL_set_fd, align 8, !tbaa !24
  %40 = icmp ne ptr %39, null
  %41 = and i1 %38, %40
  %42 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.341) #52
  store ptr %42, ptr @tls_SSL_set_accept_state, align 8, !tbaa !24
  %43 = icmp ne ptr %42, null
  %44 = and i1 %41, %43
  %45 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.342) #52
  store ptr %45, ptr @tls_SSL_do_handshake, align 8, !tbaa !24
  %46 = icmp ne ptr %45, null
  %47 = and i1 %44, %46
  %48 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.343) #52
  store ptr %48, ptr @tls_SSL_read, align 8, !tbaa !24
  %49 = icmp ne ptr %48, null
  %50 = and i1 %47, %49
  %51 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.344) #52
  store ptr %51, ptr @tls_SSL_write, align 8, !tbaa !24
  %52 = icmp ne ptr %51, null
  %53 = and i1 %50, %52
  %54 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.345) #52
  store ptr %54, ptr @tls_SSL_get_error, align 8, !tbaa !24
  %55 = icmp ne ptr %54, null
  %56 = and i1 %53, %55
  %57 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.346) #52
  store ptr %57, ptr @tls_SSL_free, align 8, !tbaa !24
  %58 = icmp ne ptr %57, null
  %59 = and i1 %56, %58
  br i1 %59, label %61, label %60

60:                                               ; preds = %12, %18
  tail call void @rt_fail(ptr noundef nonnull @.str.133, i32 noundef %2) #67
  unreachable

61:                                               ; preds = %18, %3
  %62 = load ptr, ptr @tls_SSL_CTX_new, align 8, !tbaa !24
  %63 = load ptr, ptr @tls_TLS_server_method, align 8, !tbaa !24
  %64 = tail call ptr %63() #52
  %65 = tail call ptr %62(ptr noundef %64) #52
  %66 = icmp eq ptr %65, null
  br i1 %66, label %67, label %68

67:                                               ; preds = %61
  tail call void @rt_fail(ptr noundef nonnull @.str.134, i32 noundef %2) #67
  unreachable

68:                                               ; preds = %61
  %69 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !24
  %70 = tail call i64 %69(ptr noundef nonnull %65, i32 noundef 123, i64 noundef 771, ptr noundef null) #52
  %71 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !24
  %72 = tail call i64 %71(ptr noundef nonnull %65, i32 noundef 33, i64 noundef 3, ptr noundef null) #52
  %73 = tail call i64 @rt_file_exists(ptr noundef %0)
  %74 = icmp eq i64 %73, 0
  br i1 %74, label %75, label %77

75:                                               ; preds = %68
  %76 = tail call ptr @rt_join(ptr noundef nonnull @.str.135, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %76, i32 noundef %2) #67
  unreachable

77:                                               ; preds = %68
  %78 = tail call i64 @rt_file_exists(ptr noundef %1)
  %79 = icmp eq i64 %78, 0
  br i1 %79, label %80, label %82

80:                                               ; preds = %77
  %81 = tail call ptr @rt_join(ptr noundef nonnull @.str.136, ptr noundef %1)
  tail call void @rt_fail(ptr noundef %81, i32 noundef %2) #67
  unreachable

82:                                               ; preds = %77
  %83 = load ptr, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !24
  %84 = tail call i32 %83(ptr noundef nonnull %65, ptr noundef %0) #52
  %85 = icmp eq i32 %84, 1
  br i1 %85, label %88, label %86

86:                                               ; preds = %82
  %87 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.137)
  tail call void @rt_fail(ptr noundef %87, i32 noundef %2) #67
  unreachable

88:                                               ; preds = %82
  %89 = load ptr, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !24
  %90 = tail call i32 %89(ptr noundef nonnull %65, ptr noundef %1, i32 noundef 1) #52
  %91 = icmp eq i32 %90, 1
  br i1 %91, label %95, label %92

92:                                               ; preds = %88
  %93 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.138)
  %94 = tail call ptr @rt_join(ptr noundef %93, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %94, i32 noundef %2) #67
  unreachable

95:                                               ; preds = %88
  %96 = load ptr, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !24
  %97 = tail call i32 %96(ptr noundef nonnull %65) #52
  %98 = icmp eq i32 %97, 1
  br i1 %98, label %102, label %99

99:                                               ; preds = %95
  %100 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.139)
  %101 = tail call ptr @rt_join(ptr noundef %100, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %101, i32 noundef %2) #67
  unreachable

102:                                              ; preds = %95
  store ptr %65, ptr @tls_context, align 8, !tbaa !24
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_open(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = alloca i32, align 4
  %6 = alloca [128 x i8], align 1
  %7 = add i64 %0, -65536
  %8 = icmp ult i64 %7, -65535
  br i1 %8, label %9, label %10

9:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.140, i32 noundef %2) #67
  unreachable

10:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %11, i8 0, i64 12, i1 false)
  store i16 2, ptr %4, align 4, !tbaa !19
  %12 = trunc nuw i64 %0 to i16
  %13 = tail call noundef i16 @llvm.bswap.i16(i16 range(i16 1, 0) %12)
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %13, ptr %14, align 2, !tbaa !19
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(10) @.str.141) #71
  %16 = icmp eq i32 %15, 0
  %17 = select i1 %16, ptr @.str.142, ptr %1
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %19 = call i32 @inet_pton(i32 noundef 2, ptr noundef nonnull %17, ptr noundef nonnull %18) #52
  %20 = icmp eq i32 %19, 1
  br i1 %20, label %22, label %21

21:                                               ; preds = %10
  call void @rt_fail(ptr noundef nonnull @.str.143, i32 noundef %2) #67
  unreachable

22:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  store i32 1, ptr %5, align 4, !tbaa !6
  %23 = call i32 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 0) #52
  store i32 %23, ptr @listener, align 4, !tbaa !6
  %24 = call i32 @setsockopt(i32 noundef %23, i32 noundef 1, i32 noundef 2, ptr noundef nonnull %5, i32 noundef 4) #52
  %25 = load i32, ptr @listener, align 4, !tbaa !6
  %26 = call i32 (i32, i32, ...) @fcntl(i32 noundef %25, i32 noundef 2, i32 noundef 1) #52
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %27 = load i32, ptr @listener, align 4, !tbaa !6
  %28 = icmp eq i32 %27, -1
  br i1 %28, label %36, label %29

29:                                               ; preds = %22
  %30 = call i32 @bind(i32 noundef %27, ptr nonnull %4, i32 noundef 16) #52
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = load i32, ptr @listener, align 4, !tbaa !6
  %34 = call i32 @listen(i32 noundef %33, i32 noundef 128) #52
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %32, %29, %22
  %37 = trunc nuw nsw i64 %0 to i32
  %38 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.144, i32 noundef %37)
  call void @rt_fail(ptr noundef nonnull %6, i32 noundef %2) #67
  unreachable

39:                                               ; preds = %32
  %40 = load i32, ptr @listener, align 4, !tbaa !6
  call fastcc void @never_wait(i32 noundef %40)
  %41 = load ptr, ptr @tls_context, align 8, !tbaa !24
  %42 = icmp eq ptr %41, null
  %43 = select i1 %42, ptr @.str.147, ptr @.str.146
  %44 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.148) #71
  %45 = icmp eq i32 %44, 0
  %46 = select i1 %45, ptr @.str.141, ptr %1
  %47 = trunc nuw nsw i64 %0 to i32
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.145, ptr noundef nonnull %43, ptr noundef nonnull %46, i32 noundef %47)
  %49 = load ptr, ptr @stdout, align 8, !tbaa !17
  %50 = call i32 @fputs(ptr noundef nonnull %6, ptr noundef %49)
  %51 = load ptr, ptr @stdout, align 8, !tbaa !17
  %52 = call i32 @fflush(ptr noundef %51)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret void
}

; Function Attrs: nounwind
declare i32 @inet_pton(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @socket(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @setsockopt(i32 noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #34

declare i32 @fcntl(i32 noundef, i32 noundef, ...) local_unnamed_addr #36

; Function Attrs: nounwind
declare i32 @bind(i32 noundef, ptr, i32 noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare i32 @listen(i32 noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @never_wait(i32 noundef %0) unnamed_addr #42 {
  %2 = tail call i32 (i32, i32, ...) @fcntl(i32 noundef %0, i32 noundef 3, i32 noundef 0) #52
  %3 = or i32 %2, 2048
  %4 = tail call i32 (i32, i32, ...) @fcntl(i32 noundef %0, i32 noundef 4, i32 noundef %3) #52
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_log_requests(i64 noundef %0) local_unnamed_addr #49 {
  %2 = trunc i64 %0 to i8
  %3 = and i8 %2, 1
  store i8 %3, ptr @logs_requests, align 4, !tbaa !32
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_allow_origin(ptr noundef readonly %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = load i8, ptr %0, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = tail call ptr @strpbrk(ptr noundef nonnull %0, ptr noundef nonnull @.str.149) #71
  %7 = icmp eq ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %5, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.150, i32 noundef %1) #67
  unreachable

9:                                                ; preds = %5
  %10 = load ptr, ptr @allowed_origins, align 8, !tbaa !15
  %11 = icmp eq ptr %10, null
  br i1 %11, label %14, label %12

12:                                               ; preds = %9
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #71
  br label %14

14:                                               ; preds = %9, %12
  %15 = phi i64 [ %13, %12 ], [ 0, %9 ]
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #71
  %17 = add i64 %15, 2
  %18 = add i64 %17, %16
  %19 = tail call ptr @realloc(ptr noundef %10, i64 noundef %18) #74
  store ptr %19, ptr @allowed_origins, align 8, !tbaa !15
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #67
  unreachable

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 %15
  store i8 0, ptr %23, align 1, !tbaa !19
  %24 = tail call ptr @strcat(ptr noundef nonnull dereferenceable(1) %19, ptr noundef nonnull dereferenceable(1) %0) #52
  %25 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %19)
  %26 = getelementptr inbounds i8, ptr %19, i64 %25
  store i16 10, ptr %26, align 1
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcat(ptr noalias noundef returned, ptr noalias noundef readonly captures(none)) local_unnamed_addr #19

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_cookie_value(ptr noundef readonly captures(none) %0) local_unnamed_addr #42 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  br label %4

4:                                                ; preds = %19, %1
  %5 = phi ptr [ %0, %1 ], [ %20, %19 ]
  %6 = load i8, ptr %5, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !224
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %23, label %21

12:                                               ; preds = %4
  %13 = zext i8 %6 to i32
  %14 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.151, i32 %13, i64 89)
  %15 = icmp eq ptr %14, null
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %5, i64 noundef 1)
  br label %19

17:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %18 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 4, ptr noundef nonnull @.str.152, i32 noundef %13)
  call fastcc void @put_text(ptr noundef nonnull %2, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %19

19:                                               ; preds = %16, %17
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 1
  br label %4, !llvm.loop !293

21:                                               ; preds = %8
  %22 = call fastcc ptr @take_text(ptr noundef %2)
  br label %23

23:                                               ; preds = %8, %21
  %24 = phi ptr [ %22, %21 ], [ @.str.9, %8 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %24
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) unnamed_addr #42 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !224
  %6 = add i64 %2, 1
  %7 = add i64 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !294
  %10 = icmp ugt i64 %7, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !215
  br i1 %10, label %12, label %19

12:                                               ; preds = %3
  %13 = shl i64 %7, 1
  store i64 %13, ptr %8, align 8, !tbaa !294
  %14 = tail call ptr @realloc(ptr noundef %11, i64 noundef %13) #74
  store ptr %14, ptr %0, align 8, !tbaa !215
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = load i64, ptr %4, align 8, !tbaa !224
  br label %19

18:                                               ; preds = %12
  tail call fastcc void @out_of_memory() #67
  unreachable

19:                                               ; preds = %16, %3
  %20 = phi i64 [ %17, %16 ], [ %5, %3 ]
  %21 = phi ptr [ %14, %16 ], [ %11, %3 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr align 1 %1, i64 %2, i1 false)
  %23 = load i64, ptr %4, align 8, !tbaa !224
  %24 = add i64 %23, %2
  store i64 %24, ptr %4, align 8, !tbaa !224
  %25 = load ptr, ptr %0, align 8, !tbaa !215
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %24
  store i8 0, ptr %26, align 1, !tbaa !19
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_next_request(ptr noundef readonly captures(none) %0) local_unnamed_addr #42 {
  %2 = alloca i32, align 4
  %3 = alloca [16384 x i8], align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = load i32, ptr @job_count, align 4, !tbaa !6
  %7 = icmp sgt i32 %6, -1
  br i1 %7, label %79, label %8

8:                                                ; preds = %1
  store i32 0, ptr @job_count, align 4, !tbaa !6
  %9 = load i64, ptr %0, align 8, !tbaa !79
  %10 = add i64 %9, 1
  %11 = tail call noalias ptr @calloc(i64 noundef %10, i64 noundef 24) #75
  store ptr %11, ptr @jobs, align 8, !tbaa !295
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %16

15:                                               ; preds = %8
  tail call fastcc void @out_of_memory() #67
  unreachable

16:                                               ; preds = %76, %13
  %17 = phi i64 [ %77, %76 ], [ %9, %13 ]
  %18 = phi i64 [ %78, %76 ], [ 0, %13 ]
  %19 = icmp slt i64 %18, %17
  br i1 %19, label %20, label %79

20:                                               ; preds = %16
  %21 = load ptr, ptr %14, align 8, !tbaa !80
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %18
  %23 = load i64, ptr %22, align 8, !tbaa !20
  %24 = inttoptr i64 %23 to ptr
  %25 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.347, i64 noundef 6) #71
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %27, label %76

27:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 6
  %29 = call i64 @strtoll(ptr noundef nonnull %28, ptr noundef nonnull %5, i32 noundef 10) #52
  %30 = load ptr, ptr %5, align 8, !tbaa !15
  %31 = tail call i64 @strspn(ptr noundef %30, ptr noundef nonnull @.str.18) #71
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 %31
  br label %33

33:                                               ; preds = %52, %27
  %34 = phi i64 [ %54, %52 ], [ 0, %27 ]
  %35 = phi i64 [ %53, %52 ], [ 0, %27 ]
  %36 = icmp eq i64 %34, 8
  br i1 %36, label %37, label %44

37:                                               ; preds = %33
  %38 = icmp eq ptr %30, %28
  %39 = select i1 %38, i64 1, i64 %29
  %40 = icmp eq i64 %35, 0
  %41 = add i64 %39, -100001
  %42 = icmp ult i64 %41, -100000
  %43 = select i1 %40, i1 true, i1 %42
  br i1 %43, label %55, label %64

44:                                               ; preds = %33
  %45 = shl i64 %34, 2
  %46 = call ptr @llvm.load.relative.i64(ptr @__const.find_jobs.units.rel, i64 %45)
  %47 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %32, ptr noundef nonnull dereferenceable(1) %46) #71
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %52

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i64, ptr @__const.find_jobs.sizes, i64 %34
  %51 = load i64, ptr %50, align 8, !tbaa !20
  br label %52

52:                                               ; preds = %49, %44
  %53 = phi i64 [ %35, %44 ], [ %51, %49 ]
  %54 = add nuw nsw i64 %34, 1
  br label %33, !llvm.loop !297

55:                                               ; preds = %37
  %56 = load ptr, ptr @stdout, align 8, !tbaa !17
  %57 = tail call i32 @fflush(ptr noundef %56)
  %58 = load ptr, ptr @stderr, align 8, !tbaa !17
  %59 = tail call i32 @fputs(ptr noundef nonnull @.str.356, ptr noundef %58) #69
  %60 = load ptr, ptr @stderr, align 8, !tbaa !17
  %61 = tail call i32 @fputs(ptr noundef nonnull %24, ptr noundef %60) #69
  %62 = load ptr, ptr @stderr, align 8, !tbaa !17
  %63 = tail call i32 @fputs(ptr noundef nonnull @.str.357, ptr noundef %62) #69
  tail call void @_Exit(i32 noundef 1) #70
  unreachable

64:                                               ; preds = %37
  %65 = load ptr, ptr @jobs, align 8, !tbaa !295
  %66 = load i32, ptr @job_count, align 4, !tbaa !6
  %67 = add nsw i32 %66, 1
  store i32 %67, ptr @job_count, align 4, !tbaa !6
  %68 = sext i32 %66 to i64
  %69 = getelementptr inbounds %struct.Job, ptr %65, i64 %68
  %70 = mul nsw i64 %35, %39
  %71 = tail call i64 @time(ptr noundef null) #52
  %72 = add nsw i64 %71, %70
  store ptr %24, ptr %69, align 8, !tbaa !15
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 8
  store i64 %70, ptr %73, align 8, !tbaa !20
  %74 = getelementptr inbounds nuw i8, ptr %69, i64 16
  store i64 %72, ptr %74, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  %75 = load i64, ptr %0, align 8, !tbaa !79
  br label %76

76:                                               ; preds = %64, %20
  %77 = phi i64 [ %17, %20 ], [ %75, %64 ]
  %78 = add nuw nsw i64 %18, 1
  br label %16, !llvm.loop !298

79:                                               ; preds = %16, %1
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %81

81:                                               ; preds = %830, %79
  store ptr null, ptr @asking, align 8, !tbaa !299
  br label %82

82:                                               ; preds = %731, %81
  %83 = phi i32 [ 0, %81 ], [ %732, %731 ]
  %84 = load i32, ptr @connection_count, align 4, !tbaa !6
  %85 = icmp slt i32 %83, %84
  br i1 %85, label %86, label %733

86:                                               ; preds = %82
  %87 = load i32, ptr @next_turn, align 4, !tbaa !6
  %88 = add nsw i32 %87, %83
  %89 = srem i32 %88, %84
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %90
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 40
  %93 = getelementptr inbounds nuw i8, ptr %91, i64 8
  %94 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %95 = getelementptr inbounds nuw i8, ptr %91, i64 72
  %96 = add nsw i32 %89, 1
  br label %97

97:                                               ; preds = %730, %86
  %98 = load i64, ptr %92, align 8, !tbaa !301
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %100, label %731

100:                                              ; preds = %97
  %101 = load i64, ptr %94, align 8, !tbaa !303
  %102 = icmp eq i64 %101, 0
  br i1 %102, label %731, label %103

103:                                              ; preds = %100
  %104 = load i8, ptr %95, align 8, !tbaa !304, !range !236, !noundef !237
  %105 = trunc nuw i8 %104 to i1
  br i1 %105, label %551, label %106

106:                                              ; preds = %103
  %107 = load ptr, ptr %93, align 8, !tbaa !305
  %108 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %107, ptr noundef nonnull dereferenceable(1) @.str.358) #71
  %109 = icmp eq ptr %108, null
  br i1 %109, label %110, label %117

110:                                              ; preds = %106
  %111 = icmp ugt i64 %101, 65536
  br i1 %111, label %112, label %113

112:                                              ; preds = %110
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 431)
  br label %551

113:                                              ; preds = %110
  %114 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %107) #71
  %115 = icmp eq i64 %114, %101
  br i1 %115, label %551, label %116

116:                                              ; preds = %113
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

117:                                              ; preds = %106
  %118 = getelementptr inbounds nuw i8, ptr %108, i64 4
  %119 = ptrtoint ptr %118 to i64
  %120 = ptrtoint ptr %107 to i64
  %121 = sub i64 %119, %120
  %122 = icmp ugt i64 %121, 65536
  br i1 %122, label %123, label %124

123:                                              ; preds = %117
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 431)
  br label %551

124:                                              ; preds = %117
  %125 = add nsw i64 %121, -2
  %126 = call fastcc ptr @copy_part(ptr noundef nonnull %107, i64 noundef %125)
  %127 = call i64 @strcspn(ptr noundef %126, ptr noundef nonnull @.str.359) #71
  %128 = icmp eq i64 %127, 0
  br i1 %128, label %133, label %129

129:                                              ; preds = %124
  %130 = getelementptr inbounds nuw i8, ptr %126, i64 %127
  %131 = load i8, ptr %130, align 1, !tbaa !19
  %132 = icmp eq i8 %131, 32
  br i1 %132, label %134, label %133

133:                                              ; preds = %129, %124
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

134:                                              ; preds = %129
  %135 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %136 = call i64 @strcspn(ptr noundef nonnull %135, ptr noundef nonnull @.str.359) #71
  %137 = load i8, ptr %135, align 1, !tbaa !19
  %138 = icmp eq i8 %137, 47
  br i1 %138, label %139, label %143

139:                                              ; preds = %134
  %140 = getelementptr inbounds nuw i8, ptr %135, i64 %136
  %141 = load i8, ptr %140, align 1, !tbaa !19
  %142 = icmp eq i8 %141, 32
  br i1 %142, label %144, label %143

143:                                              ; preds = %139, %134
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr %140, i64 1
  %146 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.360, i64 noundef 10) #71
  %147 = icmp eq i32 %146, 0
  br i1 %147, label %152, label %148

148:                                              ; preds = %144
  %149 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.361, i64 noundef 10) #71
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %152, label %151

151:                                              ; preds = %148
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

152:                                              ; preds = %148, %144
  %153 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef true)
  %154 = call fastcc ptr @copy_part(ptr noundef nonnull %126, i64 noundef %127)
  store ptr %154, ptr %153, align 8, !tbaa !306
  %155 = getelementptr inbounds nuw i8, ptr %153, i64 16
  store ptr @.str.9, ptr %155, align 8, !tbaa !309
  %156 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %157 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %156, ptr %157, align 8, !tbaa !310
  %158 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 32
  store ptr %158, ptr %159, align 8, !tbaa !311
  %160 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %161 = getelementptr inbounds nuw i8, ptr %153, i64 40
  store ptr %160, ptr %161, align 8, !tbaa !312
  %162 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %163 = getelementptr inbounds nuw i8, ptr %153, i64 56
  store ptr %162, ptr %163, align 8, !tbaa !313
  %164 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %165 = getelementptr inbounds nuw i8, ptr %153, i64 64
  store ptr %164, ptr %165, align 8, !tbaa !314
  %166 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %167 = getelementptr inbounds nuw i8, ptr %153, i64 72
  store ptr %166, ptr %167, align 8, !tbaa !315
  br label %168

168:                                              ; preds = %175, %152
  %169 = phi i64 [ 0, %152 ], [ %176, %175 ]
  %170 = icmp eq i64 %169, %136
  br i1 %170, label %177, label %171

171:                                              ; preds = %168
  %172 = getelementptr inbounds nuw i8, ptr %135, i64 %169
  %173 = load i8, ptr %172, align 1, !tbaa !19
  %174 = icmp eq i8 %173, 63
  br i1 %174, label %177, label %175

175:                                              ; preds = %171
  %176 = add i64 %169, 1
  br label %168, !llvm.loop !316

177:                                              ; preds = %171, %168
  %178 = phi i64 [ %169, %171 ], [ %136, %168 ]
  %179 = icmp ult i64 %178, %136
  %180 = call fastcc ptr @copy_part(ptr noundef nonnull %135, i64 noundef %178)
  %181 = getelementptr inbounds nuw i8, ptr %153, i64 8
  store ptr %180, ptr %181, align 8, !tbaa !317
  br i1 %179, label %182, label %190

182:                                              ; preds = %177
  %183 = getelementptr inbounds nuw i8, ptr %135, i64 %178
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 1
  %185 = xor i64 %178, -1
  %186 = add i64 %136, %185
  %187 = load ptr, ptr %159, align 8, !tbaa !311
  %188 = call fastcc i1 @read_pairs(ptr noundef nonnull %184, i64 noundef %186, ptr noundef %187)
  br i1 %188, label %190, label %189

189:                                              ; preds = %182
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

190:                                              ; preds = %182, %177
  %191 = getelementptr inbounds nuw i8, ptr %140, i64 11
  br label %192

192:                                              ; preds = %251, %190
  %193 = phi ptr [ %191, %190 ], [ %258, %251 ]
  %194 = phi i64 [ 0, %190 ], [ %252, %251 ]
  %195 = phi i1 [ false, %190 ], [ %253, %251 ]
  %196 = load i8, ptr %193, align 1, !tbaa !19
  %197 = icmp eq i8 %196, 0
  br i1 %197, label %259, label %198

198:                                              ; preds = %192
  %199 = call i64 @strcspn(ptr noundef nonnull %193, ptr noundef nonnull @.str.131) #71
  br label %200

200:                                              ; preds = %207, %198
  %201 = phi i64 [ 0, %198 ], [ %208, %207 ]
  %202 = icmp eq i64 %201, %199
  br i1 %202, label %218, label %203

203:                                              ; preds = %200
  %204 = getelementptr inbounds nuw i8, ptr %193, i64 %201
  %205 = load i8, ptr %204, align 1, !tbaa !19
  %206 = icmp eq i8 %205, 58
  br i1 %206, label %209, label %207

207:                                              ; preds = %203
  %208 = add i64 %201, 1
  br label %200, !llvm.loop !318

209:                                              ; preds = %203
  %210 = getelementptr inbounds nuw i8, ptr %193, i64 %201
  %211 = getelementptr inbounds nuw i8, ptr %193, i64 %199
  %212 = load i8, ptr %211, align 1
  %213 = icmp eq i8 %212, 13
  br i1 %213, label %214, label %218

214:                                              ; preds = %209
  %215 = getelementptr inbounds nuw i8, ptr %211, i64 1
  %216 = load i8, ptr %215, align 1
  %217 = icmp eq i8 %216, 10
  br i1 %217, label %219, label %218

218:                                              ; preds = %214, %209, %200
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

219:                                              ; preds = %214
  %220 = call fastcc ptr @copy_part(ptr noundef nonnull %193, i64 noundef %201)
  %221 = call ptr @rt_lower(ptr noundef %220)
  %222 = getelementptr inbounds nuw i8, ptr %210, i64 1
  %223 = xor i64 %201, -1
  %224 = add i64 %199, %223
  %225 = call fastcc ptr @copy_part(ptr noundef nonnull %222, i64 noundef %224)
  %226 = call ptr @rt_trim(ptr noundef %225)
  %227 = call fastcc i1 @is_token(ptr noundef %221)
  br i1 %227, label %229, label %228

228:                                              ; preds = %219
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

229:                                              ; preds = %219
  %230 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(18) @.str.362) #71
  %231 = icmp eq i32 %230, 0
  br i1 %231, label %232, label %233

232:                                              ; preds = %229
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 501)
  br label %551

233:                                              ; preds = %229
  %234 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(15) @.str.363) #71
  %235 = icmp eq i32 %234, 0
  br i1 %235, label %236, label %251

236:                                              ; preds = %233
  br i1 %195, label %245, label %237

237:                                              ; preds = %236
  %238 = load i8, ptr %226, align 1, !tbaa !19
  %239 = icmp eq i8 %238, 0
  br i1 %239, label %245, label %240

240:                                              ; preds = %237
  %241 = call i64 @strspn(ptr noundef nonnull %226, ptr noundef nonnull @.str.231) #71
  %242 = getelementptr inbounds nuw i8, ptr %226, i64 %241
  %243 = load i8, ptr %242, align 1, !tbaa !19
  %244 = icmp eq i8 %243, 0
  br i1 %244, label %246, label %245

245:                                              ; preds = %240, %237, %236
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

246:                                              ; preds = %240
  %247 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %226) #71
  %248 = icmp ugt i64 %247, 9
  br i1 %248, label %251, label %249

249:                                              ; preds = %246
  %250 = call i64 @strtoull(ptr noundef nonnull captures(none) %226, ptr noundef null, i32 noundef 10) #52
  br label %251

251:                                              ; preds = %249, %246, %233
  %252 = phi i64 [ %194, %233 ], [ %250, %249 ], [ 10485761, %246 ]
  %253 = phi i1 [ %195, %233 ], [ true, %249 ], [ true, %246 ]
  %254 = load ptr, ptr %161, align 8, !tbaa !312
  %255 = ptrtoint ptr %221 to i64
  %256 = ptrtoint ptr %226 to i64
  %257 = call ptr @rt_map_place(ptr noundef %254, i64 noundef %255)
  store i64 %256, ptr %257, align 8, !tbaa !20
  %258 = getelementptr i8, ptr %211, i64 2
  br label %192, !llvm.loop !319

259:                                              ; preds = %192
  %260 = icmp ugt i64 %194, 10485760
  br i1 %260, label %261, label %262

261:                                              ; preds = %259
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 413)
  br label %551

262:                                              ; preds = %259
  %263 = load i64, ptr %94, align 8, !tbaa !303
  %264 = add nuw nsw i64 %194, %121
  %265 = icmp ult i64 %263, %264
  br i1 %265, label %266, label %279

266:                                              ; preds = %262
  %267 = load ptr, ptr %161, align 8, !tbaa !312
  %268 = call i64 @rt_map_get_or(ptr noundef %267, i64 noundef ptrtoint (ptr @.str.364 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %269 = inttoptr i64 %268 to ptr
  %270 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %269, ptr noundef nonnull dereferenceable(13) @.str.365) #71
  %271 = icmp eq i32 %270, 0
  %272 = icmp eq i64 %263, %121
  %273 = and i1 %272, %271
  br i1 %273, label %274, label %551

274:                                              ; preds = %266
  %275 = load i64, ptr %92, align 8, !tbaa !301
  %276 = icmp eq i64 %275, 0
  br i1 %276, label %277, label %554

277:                                              ; preds = %274
  %278 = getelementptr inbounds nuw i8, ptr %91, i64 32
  call fastcc void @put_text(ptr noundef nonnull %278, ptr noundef nonnull @.str.366)
  br label %551

279:                                              ; preds = %262, %284
  %280 = phi i64 [ %292, %284 ], [ 0, %262 ]
  %281 = load i32, ptr @upload_count, align 4, !tbaa !6
  %282 = sext i32 %281 to i64
  %283 = icmp slt i64 %280, %282
  br i1 %283, label %284, label %293

284:                                              ; preds = %279
  %285 = load ptr, ptr @upload_files, align 8, !tbaa !178
  %286 = getelementptr inbounds nuw ptr, ptr %285, i64 %280
  %287 = load ptr, ptr %286, align 8, !tbaa !15
  %288 = call i64 @rt_delete_file(ptr noundef %287)
  %289 = load ptr, ptr @upload_files, align 8, !tbaa !178
  %290 = getelementptr inbounds nuw ptr, ptr %289, i64 %280
  %291 = load ptr, ptr %290, align 8, !tbaa !15
  call void @free(ptr noundef %291) #52
  %292 = add nuw nsw i64 %280, 1
  br label %279, !llvm.loop !320

293:                                              ; preds = %279
  store i32 0, ptr @upload_count, align 4, !tbaa !6
  %294 = load ptr, ptr %161, align 8, !tbaa !312
  %295 = call i64 @rt_map_get_or(ptr noundef %294, i64 noundef ptrtoint (ptr @.str.367 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %296 = inttoptr i64 %295 to ptr
  %297 = load ptr, ptr %163, align 8, !tbaa !313
  br label %298

298:                                              ; preds = %349, %293
  %299 = phi ptr [ %296, %293 ], [ %350, %349 ]
  %300 = load i8, ptr %299, align 1, !tbaa !19
  %301 = icmp eq i8 %300, 0
  br i1 %301, label %351, label %302

302:                                              ; preds = %298
  %303 = call i64 @strspn(ptr noundef nonnull %299, ptr noundef nonnull @.str.378) #71
  %304 = getelementptr inbounds nuw i8, ptr %299, i64 %303
  %305 = call i64 @strcspn(ptr noundef nonnull %304, ptr noundef nonnull @.str.379) #71
  br label %306

306:                                              ; preds = %313, %302
  %307 = phi i64 [ 0, %302 ], [ %314, %313 ]
  %308 = icmp eq i64 %307, %305
  br i1 %308, label %349, label %309

309:                                              ; preds = %306
  %310 = getelementptr inbounds nuw i8, ptr %304, i64 %307
  %311 = load i8, ptr %310, align 1, !tbaa !19
  %312 = icmp eq i8 %311, 61
  br i1 %312, label %315, label %313

313:                                              ; preds = %309
  %314 = add i64 %307, 1
  br label %306, !llvm.loop !321

315:                                              ; preds = %309
  %316 = icmp eq i64 %307, 0
  br i1 %316, label %349, label %317

317:                                              ; preds = %315
  %318 = getelementptr inbounds nuw i8, ptr %304, i64 %307
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 1
  %320 = xor i64 %307, -1
  %321 = add i64 %305, %320
  %322 = call fastcc ptr @copy_part(ptr noundef nonnull %319, i64 noundef %321)
  %323 = call ptr @rt_trim(ptr noundef %322)
  %324 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %323) #71
  %325 = icmp ugt i64 %324, 1
  br i1 %325, label %326, label %338

326:                                              ; preds = %317
  %327 = load i8, ptr %323, align 1, !tbaa !19
  %328 = icmp eq i8 %327, 34
  br i1 %328, label %329, label %338

329:                                              ; preds = %326
  %330 = getelementptr i8, ptr %323, i64 %324
  %331 = getelementptr i8, ptr %330, i64 -1
  %332 = load i8, ptr %331, align 1, !tbaa !19
  %333 = icmp eq i8 %332, 34
  br i1 %333, label %334, label %338

334:                                              ; preds = %329
  %335 = getelementptr inbounds nuw i8, ptr %323, i64 1
  %336 = add i64 %324, -2
  %337 = call fastcc ptr @copy_part(ptr noundef nonnull %335, i64 noundef %336)
  br label %338

338:                                              ; preds = %334, %329, %326, %317
  %339 = phi ptr [ %337, %334 ], [ %323, %329 ], [ %323, %326 ], [ %323, %317 ]
  %340 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %339) #71
  %341 = call fastcc ptr @decoded(ptr noundef nonnull %339, i64 noundef %340, i1 noundef false)
  %342 = icmp eq ptr %341, null
  %343 = select i1 %342, ptr %339, ptr %341
  %344 = call fastcc ptr @copy_part(ptr noundef nonnull %304, i64 noundef %307)
  %345 = call ptr @rt_trim(ptr noundef %344)
  %346 = ptrtoint ptr %345 to i64
  %347 = ptrtoint ptr %343 to i64
  %348 = call ptr @rt_map_place(ptr noundef %297, i64 noundef %346)
  store i64 %347, ptr %348, align 8, !tbaa !20
  br label %349

349:                                              ; preds = %306, %338, %315
  %350 = getelementptr inbounds nuw i8, ptr %304, i64 %305
  br label %298, !llvm.loop !322

351:                                              ; preds = %298
  %352 = load ptr, ptr @tls_context, align 8, !tbaa !24
  %353 = icmp eq ptr %352, null
  %354 = load ptr, ptr %161, align 8, !tbaa !312
  br i1 %353, label %355, label %362

355:                                              ; preds = %351
  %356 = call i64 @rt_map_get_or(ptr noundef %354, i64 noundef ptrtoint (ptr @.str.368 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %357 = inttoptr i64 %356 to ptr
  %358 = call ptr @rt_lower(ptr noundef %357)
  %359 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %358, ptr noundef nonnull dereferenceable(6) @.str.146) #71
  %360 = icmp eq i32 %359, 0
  %361 = load ptr, ptr %161, align 8, !tbaa !312
  br label %362

362:                                              ; preds = %355, %351
  %363 = phi ptr [ %354, %351 ], [ %361, %355 ]
  %364 = phi i1 [ true, %351 ], [ %360, %355 ]
  %365 = zext i1 %364 to i8
  store i8 %365, ptr @through_https, align 4, !tbaa !32
  %366 = call i64 @rt_map_get_or(ptr noundef %363, i64 noundef ptrtoint (ptr @.str.370 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %367 = inttoptr i64 %366 to ptr
  %368 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @wished_tag, i64 noundef 128, ptr noundef nonnull @.str.369, ptr noundef %367)
  %369 = load ptr, ptr %161, align 8, !tbaa !312
  %370 = call i64 @rt_map_get_or(ptr noundef %369, i64 noundef ptrtoint (ptr @.str.371 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %371 = inttoptr i64 %370 to ptr
  %372 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asking_origin, i64 noundef 256, ptr noundef nonnull @.str.369, ptr noundef %371)
  %373 = load ptr, ptr %153, align 8, !tbaa !306
  %374 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_method, i64 noundef 16, ptr noundef nonnull @.str.369, ptr noundef %373)
  %375 = load ptr, ptr %181, align 8, !tbaa !317
  %376 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_path, i64 noundef 200, ptr noundef nonnull @.str.369, ptr noundef %375)
  %377 = call fastcc i64 @milliseconds()
  store i64 %377, ptr @asked_at, align 8, !tbaa !20
  %378 = load ptr, ptr %161, align 8, !tbaa !312
  %379 = call i64 @rt_map_get_or(ptr noundef %378, i64 noundef ptrtoint (ptr @.str.99 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %380 = inttoptr i64 %379 to ptr
  %381 = call ptr @rt_lower(ptr noundef %380)
  store ptr @.str.9, ptr %155, align 8, !tbaa !309
  %382 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(20) @.str.372, i64 noundef 19) #71
  %383 = icmp eq i32 %382, 0
  br i1 %383, label %384, label %521

384:                                              ; preds = %362
  %385 = call fastcc ptr @header_part(ptr noundef %380, ptr noundef nonnull @.str.373)
  %386 = icmp eq ptr %385, null
  br i1 %386, label %520, label %387

387:                                              ; preds = %384
  %388 = load i8, ptr %385, align 1, !tbaa !19
  %389 = icmp eq i8 %388, 0
  br i1 %389, label %520, label %390

390:                                              ; preds = %387
  %391 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %392 = call ptr @rt_join(ptr noundef nonnull @.str.380, ptr noundef nonnull readonly %385)
  %393 = call ptr @rt_join(ptr noundef nonnull @.str.381, ptr noundef nonnull readonly %385)
  %394 = call fastcc ptr @find_bytes(ptr noundef nonnull %391, i64 noundef range(i64 0, 10485761) %194, ptr noundef %392)
  %395 = icmp eq ptr %394, null
  br i1 %395, label %520, label %396

396:                                              ; preds = %390
  %397 = getelementptr inbounds nuw i8, ptr %391, i64 %194
  %398 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %392) #71
  %399 = getelementptr inbounds nuw i8, ptr %394, i64 %398
  %400 = ptrtoint ptr %397 to i64
  br label %401

401:                                              ; preds = %517, %396
  %402 = phi ptr [ %399, %396 ], [ %519, %517 ]
  %403 = ptrtoint ptr %402 to i64
  %404 = sub i64 %400, %403
  %405 = icmp sgt i64 %404, 1
  br i1 %405, label %406, label %520

406:                                              ; preds = %401
  %407 = call i32 @bcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.380, i64 2)
  %408 = icmp eq i32 %407, 0
  br i1 %408, label %543, label %409

409:                                              ; preds = %406
  %410 = call i32 @bcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.131, i64 2)
  %411 = icmp eq i32 %410, 0
  br i1 %411, label %412, label %520

412:                                              ; preds = %409
  %413 = getelementptr inbounds nuw i8, ptr %402, i64 2
  %414 = ptrtoint ptr %413 to i64
  %415 = sub i64 %400, %414
  %416 = call fastcc ptr @find_bytes(ptr noundef nonnull %413, i64 noundef %415, ptr noundef nonnull @.str.358)
  %417 = icmp eq ptr %416, null
  br i1 %417, label %520, label %418

418:                                              ; preds = %412
  %419 = ptrtoint ptr %416 to i64
  %420 = sub i64 %419, %414
  %421 = call fastcc ptr @copy_part(ptr noundef nonnull %413, i64 noundef %420)
  %422 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %421) #71
  %423 = icmp eq i64 %422, %420
  br i1 %423, label %424, label %520

424:                                              ; preds = %418
  %425 = getelementptr inbounds nuw i8, ptr %416, i64 4
  %426 = ptrtoint ptr %425 to i64
  %427 = sub i64 %400, %426
  %428 = call fastcc ptr @find_bytes(ptr noundef nonnull %425, i64 noundef %427, ptr noundef %393)
  %429 = icmp eq ptr %428, null
  br i1 %429, label %520, label %430

430:                                              ; preds = %424, %468
  %431 = phi ptr [ %473, %468 ], [ %421, %424 ]
  %432 = phi ptr [ %469, %468 ], [ @.str.375, %424 ]
  %433 = phi ptr [ %470, %468 ], [ @.str.9, %424 ]
  %434 = load i8, ptr %431, align 1, !tbaa !19
  %435 = icmp eq i8 %434, 0
  br i1 %435, label %436, label %442

436:                                              ; preds = %430
  %437 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.383)
  %438 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.384)
  %439 = ptrtoint ptr %428 to i64
  %440 = sub i64 %439, %426
  %441 = icmp eq ptr %437, null
  br i1 %441, label %520, label %474

442:                                              ; preds = %430
  %443 = call i64 @strcspn(ptr noundef nonnull %431, ptr noundef nonnull @.str.131) #71
  br label %444

444:                                              ; preds = %451, %442
  %445 = phi i64 [ 0, %442 ], [ %452, %451 ]
  %446 = icmp eq i64 %445, %443
  br i1 %446, label %468, label %447

447:                                              ; preds = %444
  %448 = getelementptr inbounds nuw i8, ptr %431, i64 %445
  %449 = load i8, ptr %448, align 1, !tbaa !19
  %450 = icmp eq i8 %449, 58
  br i1 %450, label %453, label %451

451:                                              ; preds = %447
  %452 = add i64 %445, 1
  br label %444, !llvm.loop !323

453:                                              ; preds = %447
  %454 = getelementptr inbounds nuw i8, ptr %431, i64 %445
  %455 = call fastcc ptr @copy_part(ptr noundef nonnull %431, i64 noundef %445)
  %456 = call ptr @rt_lower(ptr noundef %455)
  %457 = getelementptr inbounds nuw i8, ptr %454, i64 1
  %458 = xor i64 %445, -1
  %459 = add i64 %443, %458
  %460 = call fastcc ptr @copy_part(ptr noundef nonnull %457, i64 noundef %459)
  %461 = call ptr @rt_trim(ptr noundef %460)
  %462 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(20) @.str.382) #71
  %463 = icmp eq i32 %462, 0
  br i1 %463, label %468, label %464

464:                                              ; preds = %453
  %465 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(13) @.str.99) #71
  %466 = icmp eq i32 %465, 0
  %467 = select i1 %466, ptr %461, ptr %432
  br label %468

468:                                              ; preds = %444, %464, %453
  %469 = phi ptr [ %467, %464 ], [ %432, %453 ], [ %432, %444 ]
  %470 = phi ptr [ %433, %464 ], [ %461, %453 ], [ %433, %444 ]
  %471 = getelementptr inbounds nuw i8, ptr %431, i64 %443
  %472 = call i64 @strspn(ptr noundef nonnull %471, ptr noundef nonnull @.str.131) #71
  %473 = getelementptr inbounds nuw i8, ptr %471, i64 %472
  br label %430, !llvm.loop !324

474:                                              ; preds = %436
  %475 = icmp eq ptr %438, null
  br i1 %475, label %508, label %476

476:                                              ; preds = %474, %488
  %477 = phi ptr [ %489, %488 ], [ %438, %474 ]
  %478 = phi ptr [ %490, %488 ], [ %438, %474 ]
  %479 = load i8, ptr %478, align 1, !tbaa !19
  switch i8 %479, label %488 [
    i8 0, label %480
    i8 47, label %486
    i8 92, label %486
  ]

480:                                              ; preds = %476
  %481 = load i8, ptr %477, align 1
  %482 = icmp eq i8 %481, 46
  br i1 %482, label %483, label %495

483:                                              ; preds = %480
  %484 = getelementptr inbounds nuw i8, ptr %477, i64 1
  %485 = load i8, ptr %484, align 1
  switch i8 %485, label %501 [
    i8 0, label %495
    i8 46, label %491
  ]

486:                                              ; preds = %476, %476
  %487 = getelementptr inbounds nuw i8, ptr %478, i64 1
  br label %488

488:                                              ; preds = %486, %476
  %489 = phi ptr [ %487, %486 ], [ %477, %476 ]
  %490 = getelementptr inbounds nuw i8, ptr %478, i64 1
  br label %476, !llvm.loop !325

491:                                              ; preds = %483
  %492 = getelementptr inbounds nuw i8, ptr %477, i64 2
  %493 = load i8, ptr %492, align 1
  %494 = icmp eq i8 %493, 0
  br i1 %494, label %495, label %501

495:                                              ; preds = %491, %483, %480
  %496 = phi i8 [ %481, %480 ], [ %485, %483 ], [ 0, %491 ]
  %497 = phi ptr [ %477, %480 ], [ @.str.9, %483 ], [ @.str.9, %491 ]
  %498 = icmp ne i8 %496, 0
  %499 = icmp ne ptr %428, %425
  %500 = or i1 %499, %498
  br i1 %500, label %501, label %517

501:                                              ; preds = %495, %491, %483
  %502 = phi ptr [ %497, %495 ], [ %477, %491 ], [ %477, %483 ]
  %503 = call fastcc ptr @keep_upload(ptr noundef nonnull %437, ptr noundef nonnull %502, ptr noundef %432, ptr noundef nonnull %425, i64 noundef %440)
  %504 = icmp eq ptr %503, null
  br i1 %504, label %520, label %505

505:                                              ; preds = %501
  %506 = load ptr, ptr %167, align 8, !tbaa !315
  %507 = ptrtoint ptr %503 to i64
  call void @rt_list_add(ptr noundef %506, i64 noundef %507)
  br label %517

508:                                              ; preds = %474
  %509 = call fastcc ptr @copy_part(ptr noundef nonnull %425, i64 noundef %440)
  %510 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %509) #71
  %511 = icmp eq i64 %510, %440
  br i1 %511, label %512, label %520

512:                                              ; preds = %508
  %513 = load ptr, ptr %165, align 8, !tbaa !314
  %514 = ptrtoint ptr %437 to i64
  %515 = ptrtoint ptr %509 to i64
  %516 = call ptr @rt_map_place(ptr noundef %513, i64 noundef %514)
  store i64 %515, ptr %516, align 8, !tbaa !20
  br label %517

517:                                              ; preds = %512, %505, %495
  %518 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %393) #71
  %519 = getelementptr inbounds nuw i8, ptr %428, i64 %518
  br label %401

520:                                              ; preds = %390, %387, %384, %508, %501, %436, %424, %418, %412, %409, %401
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

521:                                              ; preds = %362
  %522 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %523 = call fastcc ptr @copy_part(ptr noundef nonnull %522, i64 noundef %194)
  %524 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %523) #71
  %525 = icmp eq i64 %524, %194
  br i1 %525, label %526, label %533

526:                                              ; preds = %521
  store ptr %523, ptr %155, align 8, !tbaa !309
  %527 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(34) @.str.374, i64 noundef 33) #71
  %528 = icmp eq i32 %527, 0
  br i1 %528, label %529, label %543

529:                                              ; preds = %526
  %530 = load ptr, ptr %165, align 8, !tbaa !314
  %531 = call fastcc i1 @read_pairs(ptr noundef nonnull %523, i64 noundef %194, ptr noundef %530)
  br i1 %531, label %543, label %532

532:                                              ; preds = %529
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %551

533:                                              ; preds = %521
  %534 = load i8, ptr %380, align 1, !tbaa !19
  %535 = icmp eq i8 %534, 0
  %536 = select i1 %535, ptr @.str.375, ptr %380
  %537 = call fastcc ptr @keep_upload(ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.9, ptr noundef nonnull %536, ptr noundef nonnull %522, i64 noundef %194)
  %538 = icmp eq ptr %537, null
  br i1 %538, label %539, label %540

539:                                              ; preds = %533
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 500)
  br label %551

540:                                              ; preds = %533
  %541 = load ptr, ptr %167, align 8, !tbaa !315
  %542 = ptrtoint ptr %537 to i64
  call void @rt_list_add(ptr noundef %541, i64 noundef %542)
  br label %543

543:                                              ; preds = %406, %540, %529, %526
  %544 = load ptr, ptr %161, align 8, !tbaa !312
  %545 = call i64 @rt_map_get_or(ptr noundef %544, i64 noundef ptrtoint (ptr @.str.376 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %546 = inttoptr i64 %545 to ptr
  %547 = call ptr @rt_lower(ptr noundef %546)
  br i1 %147, label %555, label %548

548:                                              ; preds = %543
  %549 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %547, ptr noundef nonnull dereferenceable(1) @.str.377) #71
  %550 = icmp ne ptr %549, null
  br label %555

551:                                              ; preds = %103, %116, %112, %113, %123, %133, %143, %151, %189, %261, %539, %266, %277, %532, %520, %218, %245, %232, %228
  %552 = load i64, ptr %92, align 8, !tbaa !301
  %553 = icmp eq i64 %552, 0
  br i1 %553, label %731, label %554

554:                                              ; preds = %274, %551
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %731

555:                                              ; preds = %548, %543
  %556 = phi i1 [ true, %543 ], [ %550, %548 ]
  %557 = zext i1 %556 to i8
  store i8 %557, ptr %95, align 8, !tbaa !304
  %558 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %559 = getelementptr inbounds nuw i8, ptr %558, i64 %194
  %560 = load i64, ptr %94, align 8, !tbaa !303
  %561 = sub i64 %560, %264
  %562 = add i64 %561, 1
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %107, ptr nonnull align 1 %559, i64 %562, i1 false)
  %563 = load i64, ptr %94, align 8, !tbaa !303
  %564 = sub i64 %563, %264
  store i64 %564, ptr %94, align 8, !tbaa !303
  store ptr %91, ptr @asking, align 8, !tbaa !299
  %565 = load ptr, ptr %153, align 8, !tbaa !306
  %566 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(5) @.str.121) #71
  %567 = icmp eq i32 %566, 0
  %568 = zext i1 %567 to i8
  store i8 %568, ptr @asking_head, align 4, !tbaa !32
  store i32 %96, ptr @next_turn, align 4, !tbaa !6
  %569 = load ptr, ptr %161, align 8, !tbaa !312
  %570 = call i64 @rt_map_get_or(ptr noundef %569, i64 noundef ptrtoint (ptr @.str.153 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %571 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(8) @.str.154) #71
  %572 = icmp eq i32 %571, 0
  br i1 %572, label %574, label %573

573:                                              ; preds = %578, %574, %555
  br label %596

574:                                              ; preds = %555
  %575 = inttoptr i64 %570 to ptr
  %576 = load i8, ptr %575, align 1, !tbaa !19
  %577 = icmp eq i8 %576, 0
  br i1 %577, label %573, label %578

578:                                              ; preds = %574
  %579 = call fastcc ptr @allowed_origin()
  %580 = icmp eq ptr %579, null
  br i1 %580, label %573, label %581

581:                                              ; preds = %578
  %582 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %583 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.155 to i64))
  store i64 ptrtoint (ptr @.str.156 to i64), ptr %583, align 8, !tbaa !20
  %584 = load ptr, ptr %161, align 8, !tbaa !312
  %585 = call i64 @rt_map_get_or(ptr noundef %584, i64 noundef ptrtoint (ptr @.str.157 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %586 = inttoptr i64 %585 to ptr
  %587 = load i8, ptr %586, align 1, !tbaa !19
  %588 = icmp eq i8 %587, 0
  br i1 %588, label %594, label %589

589:                                              ; preds = %581
  %590 = call ptr @strpbrk(ptr noundef nonnull %586, ptr noundef nonnull @.str.131) #71
  %591 = icmp eq ptr %590, null
  br i1 %591, label %592, label %594

592:                                              ; preds = %589
  %593 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.158 to i64))
  store i64 %585, ptr %593, align 8, !tbaa !20
  br label %594

594:                                              ; preds = %592, %589, %581
  %595 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.159 to i64))
  store i64 ptrtoint (ptr @.str.160 to i64), ptr %595, align 8, !tbaa !20
  call fastcc void @answer(ptr noundef nonnull %91, i64 noundef 204, ptr noundef nonnull @.str.9, ptr noundef %582)
  br label %730

596:                                              ; preds = %573, %725
  %597 = phi i32 [ %726, %725 ], [ 0, %573 ]
  %598 = phi i32 [ %602, %725 ], [ 404, %573 ]
  %599 = icmp eq i32 %597, 3
  br i1 %599, label %727, label %600

600:                                              ; preds = %596, %721
  %601 = phi i64 [ %723, %721 ], [ 0, %596 ]
  %602 = phi i32 [ %722, %721 ], [ %598, %596 ]
  %603 = load i64, ptr %0, align 8, !tbaa !79
  %604 = icmp slt i64 %601, %603
  br i1 %604, label %605, label %725

605:                                              ; preds = %600
  %606 = load ptr, ptr %80, align 8, !tbaa !80
  %607 = getelementptr inbounds nuw i64, ptr %606, i64 %601
  %608 = load i64, ptr %607, align 8, !tbaa !20
  %609 = inttoptr i64 %608 to ptr
  %610 = call i64 @strcspn(ptr noundef %609, ptr noundef nonnull @.str.18) #71
  %611 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.398) #71
  %612 = icmp eq ptr %611, null
  br i1 %612, label %613, label %617

613:                                              ; preds = %605
  %614 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.399) #71
  %615 = icmp ne ptr %614, null
  %616 = zext i1 %615 to i32
  br label %617

617:                                              ; preds = %613, %605
  %618 = phi i32 [ %616, %613 ], [ 2, %605 ]
  %619 = icmp eq i32 %618, %597
  br i1 %619, label %620, label %721

620:                                              ; preds = %617
  %621 = getelementptr inbounds nuw i8, ptr %609, i64 %610
  %622 = load i8, ptr %621, align 1, !tbaa !19
  %623 = icmp eq i8 %622, 0
  br i1 %623, label %721, label %624

624:                                              ; preds = %620
  %625 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(7) @.str.347, i64 noundef 6) #71
  %626 = icmp eq i32 %625, 0
  br i1 %626, label %721, label %627

627:                                              ; preds = %624
  %628 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %629 = load ptr, ptr %181, align 8, !tbaa !317
  br label %630

630:                                              ; preds = %675, %627
  %631 = phi ptr [ %629, %627 ], [ %683, %675 ]
  %632 = phi ptr [ %621, %627 ], [ %676, %675 ]
  %633 = getelementptr inbounds nuw i8, ptr %632, i64 1
  %634 = call i64 @strcspn(ptr noundef nonnull %633, ptr noundef nonnull @.str.400) #71
  %635 = call i64 @strcspn(ptr noundef %631, ptr noundef nonnull @.str.400) #71
  %636 = call fastcc ptr @decoded(ptr noundef %631, i64 noundef %635, i1 noundef false)
  %637 = icmp eq ptr %636, null
  br i1 %637, label %721, label %638

638:                                              ; preds = %630
  %639 = icmp ugt i64 %634, 1
  br i1 %639, label %640, label %669

640:                                              ; preds = %638
  %641 = load i8, ptr %633, align 1, !tbaa !19
  switch i8 %641, label %669 [
    i8 42, label %642
    i8 58, label %660
  ]

642:                                              ; preds = %640
  %643 = getelementptr inbounds nuw i8, ptr %633, i64 %634
  %644 = load i8, ptr %643, align 1, !tbaa !19
  %645 = icmp eq i8 %644, 0
  br i1 %645, label %646, label %669

646:                                              ; preds = %642
  %647 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %631) #71
  %648 = call fastcc ptr @decoded(ptr noundef nonnull %631, i64 noundef %647, i1 noundef false)
  %649 = icmp eq ptr %648, null
  br i1 %649, label %721, label %650

650:                                              ; preds = %646
  %651 = load i8, ptr %648, align 1, !tbaa !19
  %652 = icmp eq i8 %651, 0
  br i1 %652, label %721, label %653

653:                                              ; preds = %650
  %654 = getelementptr inbounds nuw i8, ptr %632, i64 2
  %655 = add i64 %634, -1
  %656 = call fastcc ptr @copy_part(ptr noundef nonnull %654, i64 noundef %655)
  %657 = ptrtoint ptr %656 to i64
  %658 = ptrtoint ptr %648 to i64
  %659 = call ptr @rt_map_place(ptr noundef %628, i64 noundef %657)
  store i64 %658, ptr %659, align 8, !tbaa !20
  br label %686

660:                                              ; preds = %640
  %661 = icmp eq i64 %635, 0
  br i1 %661, label %721, label %662

662:                                              ; preds = %660
  %663 = getelementptr inbounds nuw i8, ptr %632, i64 2
  %664 = add i64 %634, -1
  %665 = call fastcc ptr @copy_part(ptr noundef nonnull %663, i64 noundef %664)
  %666 = ptrtoint ptr %665 to i64
  %667 = ptrtoint ptr %636 to i64
  %668 = call ptr @rt_map_place(ptr noundef %628, i64 noundef %666)
  store i64 %667, ptr %668, align 8, !tbaa !20
  br label %675

669:                                              ; preds = %642, %640, %638
  %670 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %636) #71
  %671 = icmp eq i64 %670, %634
  br i1 %671, label %672, label %721

672:                                              ; preds = %669
  %673 = call i32 @strncmp(ptr noundef nonnull %636, ptr noundef nonnull %633, i64 noundef %634) #71
  %674 = icmp eq i32 %673, 0
  br i1 %674, label %675, label %721

675:                                              ; preds = %672, %662
  %676 = getelementptr inbounds nuw i8, ptr %633, i64 %634
  %677 = getelementptr inbounds nuw i8, ptr %631, i64 %635
  %678 = load i8, ptr %676, align 1, !tbaa !19
  %679 = icmp eq i8 %678, 0
  %680 = load i8, ptr %677, align 1, !tbaa !19
  %681 = icmp eq i8 %680, 0
  %682 = select i1 %679, i1 true, i1 %681
  %683 = getelementptr inbounds nuw i8, ptr %677, i64 1
  br i1 %682, label %684, label %630

684:                                              ; preds = %675
  %685 = icmp eq i8 %678, %680
  br i1 %685, label %686, label %721

686:                                              ; preds = %684, %653
  %687 = load i8, ptr @asking_head, align 4, !tbaa !32, !range !236, !noundef !237
  %688 = trunc nuw i8 %687 to i1
  br i1 %688, label %691, label %689

689:                                              ; preds = %686
  %690 = load ptr, ptr %153, align 8, !tbaa !306
  br label %691

691:                                              ; preds = %689, %686
  %692 = phi ptr [ %690, %689 ], [ @.str.98, %686 ]
  %693 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %692) #71
  %694 = icmp eq i64 %693, %610
  br i1 %694, label %695, label %721

695:                                              ; preds = %691
  %696 = call i32 @strncmp(ptr noundef nonnull %692, ptr noundef nonnull %609, i64 noundef %610) #71
  %697 = icmp eq i32 %696, 0
  br i1 %697, label %698, label %721

698:                                              ; preds = %695
  %699 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %628, ptr %699, align 8, !tbaa !310
  %700 = call i64 @rt_map_find(ptr noundef %628, i64 noundef ptrtoint (ptr @.str.58 to i64))
  %701 = icmp sgt i64 %700, -1
  br i1 %701, label %702, label %724

702:                                              ; preds = %698
  %703 = getelementptr inbounds nuw i8, ptr %628, i64 24
  %704 = load ptr, ptr %703, align 8, !tbaa !116
  %705 = getelementptr inbounds nuw %struct.Entry, ptr %704, i64 %700
  %706 = getelementptr inbounds nuw i8, ptr %705, i64 8
  %707 = load i64, ptr %706, align 8, !tbaa !128
  %708 = inttoptr i64 %707 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %709 = call i64 @strtoll(ptr noundef %708, ptr noundef nonnull %4, i32 noundef 10) #52
  %710 = load i8, ptr %708, align 1, !tbaa !19
  %711 = add i8 %710, -48
  %712 = icmp ult i8 %711, 10
  br i1 %712, label %713, label %718

713:                                              ; preds = %702
  %714 = load ptr, ptr %4, align 8, !tbaa !15
  %715 = load i8, ptr %714, align 1, !tbaa !19
  %716 = icmp eq i8 %715, 0
  %717 = select i1 %716, i64 %709, i64 0
  br label %718

718:                                              ; preds = %713, %702
  %719 = phi i64 [ 0, %702 ], [ %717, %713 ]
  %720 = getelementptr inbounds nuw i8, ptr %153, i64 48
  store i64 %719, ptr %720, align 8, !tbaa !326
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %724

721:                                              ; preds = %672, %669, %660, %630, %695, %691, %684, %650, %646, %624, %620, %617
  %722 = phi i32 [ %602, %617 ], [ 405, %695 ], [ 405, %691 ], [ %602, %684 ], [ %602, %620 ], [ %602, %624 ], [ %602, %646 ], [ %602, %650 ], [ %602, %630 ], [ %602, %660 ], [ %602, %669 ], [ %602, %672 ]
  %723 = add nuw nsw i64 %601, 1
  br label %600, !llvm.loop !327

724:                                              ; preds = %698, %718
  store ptr %609, ptr @route, align 8, !tbaa !15
  br label %967

725:                                              ; preds = %600
  %726 = add nuw nsw i32 %597, 1
  br label %596, !llvm.loop !328

727:                                              ; preds = %596
  %728 = zext nneg i32 %598 to i64
  %729 = call fastcc ptr @reason(i64 noundef %728)
  call fastcc void @answer(ptr noundef nonnull %91, i64 noundef %728, ptr noundef nonnull %729, ptr noundef null)
  br label %730

730:                                              ; preds = %594, %727
  store ptr null, ptr @asking, align 8, !tbaa !299
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %97

731:                                              ; preds = %100, %97, %551, %554
  %732 = add nuw nsw i32 %83, 1
  br label %82, !llvm.loop !329

733:                                              ; preds = %82
  %734 = call i64 @time(ptr noundef null) #52
  %735 = load i32, ptr @job_count, align 4, !tbaa !6
  %736 = load ptr, ptr @jobs, align 8
  %737 = call i32 @llvm.smax.i32(i32 %735, i32 0)
  %738 = zext nneg i32 %737 to i64
  br label %739

739:                                              ; preds = %742, %733
  %740 = phi i64 [ %747, %742 ], [ 0, %733 ]
  %741 = icmp eq i64 %740, %738
  br i1 %741, label %773, label %742

742:                                              ; preds = %739
  %743 = getelementptr inbounds nuw %struct.Job, ptr %736, i64 %740
  %744 = getelementptr inbounds nuw i8, ptr %743, i64 16
  %745 = load i64, ptr %744, align 8, !tbaa !330
  %746 = icmp slt i64 %734, %745
  %747 = add nuw nsw i64 %740, 1
  br i1 %746, label %739, label %748, !llvm.loop !332

748:                                              ; preds = %742
  %749 = getelementptr inbounds nuw i8, ptr %743, i64 16
  %750 = getelementptr inbounds nuw i8, ptr %743, i64 8
  %751 = load i64, ptr %750, align 8, !tbaa !333
  %752 = add nsw i64 %751, %734
  store i64 %752, ptr %749, align 8, !tbaa !330
  %753 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef true)
  %754 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %755 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %756 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %757 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %758 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %759 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  store ptr @.str.422, ptr %753, align 8, !tbaa !15
  %760 = getelementptr inbounds nuw i8, ptr %753, i64 8
  store ptr @.str.9, ptr %760, align 8, !tbaa !15
  %761 = getelementptr inbounds nuw i8, ptr %753, i64 16
  store ptr @.str.9, ptr %761, align 8, !tbaa !15
  %762 = getelementptr inbounds nuw i8, ptr %753, i64 24
  store ptr %754, ptr %762, align 8, !tbaa !334
  %763 = getelementptr inbounds nuw i8, ptr %753, i64 32
  store ptr %755, ptr %763, align 8, !tbaa !334
  %764 = getelementptr inbounds nuw i8, ptr %753, i64 40
  store ptr %756, ptr %764, align 8, !tbaa !334
  %765 = getelementptr inbounds nuw i8, ptr %753, i64 48
  store i64 0, ptr %765, align 8, !tbaa !20
  %766 = getelementptr inbounds nuw i8, ptr %753, i64 56
  store ptr %757, ptr %766, align 8, !tbaa !334
  %767 = getelementptr inbounds nuw i8, ptr %753, i64 64
  store ptr %758, ptr %767, align 8, !tbaa !334
  %768 = getelementptr inbounds nuw i8, ptr %753, i64 72
  store ptr %759, ptr %768, align 8, !tbaa !335
  %769 = load ptr, ptr @jobs, align 8, !tbaa !295
  %770 = getelementptr inbounds nuw %struct.Job, ptr %769, i64 %740
  %771 = load ptr, ptr %770, align 8, !tbaa !336
  store ptr %771, ptr @route, align 8, !tbaa !15
  store ptr null, ptr @asking, align 8, !tbaa !299
  %772 = call fastcc i64 @milliseconds()
  store i64 %772, ptr @asked_at, align 8, !tbaa !20
  br label %967

773:                                              ; preds = %739
  %774 = call i64 @time(ptr noundef null) #52
  %775 = load i32, ptr @connection_count, align 4, !tbaa !6
  %776 = zext i32 %775 to i64
  br label %777

777:                                              ; preds = %811, %773
  %778 = phi i32 [ %819, %811 ], [ %775, %773 ]
  %779 = phi i64 [ %782, %811 ], [ %776, %773 ]
  br label %780

780:                                              ; preds = %777, %800
  %781 = phi i64 [ %782, %800 ], [ %779, %777 ]
  %782 = add nsw i64 %781, -1
  %783 = trunc nuw i64 %781 to i32
  %784 = icmp sgt i32 %783, 0
  br i1 %784, label %791, label %785

785:                                              ; preds = %780
  %786 = load i32, ptr @listener, align 4, !tbaa !6
  store i32 %786, ptr @rt_next_request.waiting, align 4, !tbaa !337
  %787 = icmp slt i32 %778, 1000
  %788 = zext i1 %787 to i16
  store i16 %788, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 4), align 4, !tbaa !339
  %789 = call i32 @llvm.smax.i32(i32 %778, i32 0)
  %790 = zext nneg i32 %789 to i64
  br label %822

791:                                              ; preds = %780
  %792 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %782
  %793 = getelementptr inbounds nuw i8, ptr %792, i64 72
  %794 = load i8, ptr %793, align 8, !tbaa !304, !range !236, !noundef !237
  %795 = trunc nuw i8 %794 to i1
  br i1 %795, label %796, label %800

796:                                              ; preds = %791
  %797 = getelementptr inbounds nuw i8, ptr %792, i64 40
  %798 = load i64, ptr %797, align 8, !tbaa !301
  %799 = icmp eq i64 %798, 0
  br i1 %799, label %805, label %800

800:                                              ; preds = %796, %791
  %801 = getelementptr inbounds nuw i8, ptr %792, i64 64
  %802 = load i64, ptr %801, align 8, !tbaa !340
  %803 = sub nsw i64 %774, %802
  %804 = icmp sgt i64 %803, 30
  br i1 %804, label %805, label %780, !llvm.loop !341

805:                                              ; preds = %800, %796
  %806 = getelementptr inbounds nuw i8, ptr %792, i64 80
  %807 = load ptr, ptr %806, align 8, !tbaa !342
  %808 = icmp eq ptr %807, null
  br i1 %808, label %811, label %809

809:                                              ; preds = %805
  %810 = load ptr, ptr @tls_SSL_free, align 8, !tbaa !24
  call void %810(ptr noundef nonnull %807) #52
  br label %811

811:                                              ; preds = %805, %809
  %812 = load i32, ptr %792, align 8, !tbaa !343
  %813 = call i32 @close(i32 noundef %812) #52
  %814 = getelementptr inbounds nuw i8, ptr %792, i64 8
  %815 = load ptr, ptr %814, align 8, !tbaa !305
  call void @free(ptr noundef %815) #52
  %816 = getelementptr inbounds nuw i8, ptr %792, i64 32
  %817 = load ptr, ptr %816, align 8, !tbaa !344
  call void @free(ptr noundef %817) #52
  %818 = load i32, ptr @connection_count, align 4, !tbaa !6
  %819 = add nsw i32 %818, -1
  store i32 %819, ptr @connection_count, align 4, !tbaa !6
  %820 = sext i32 %819 to i64
  %821 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %820
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(96) %792, ptr noundef nonnull align 8 dereferenceable(96) %821, i64 96, i1 false), !tbaa.struct !345
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(96) %821, i8 0, i64 96, i1 false)
  br label %777, !llvm.loop !341

822:                                              ; preds = %844, %785
  %823 = phi i64 [ %834, %844 ], [ 0, %785 ]
  %824 = icmp eq i64 %823, %790
  br i1 %824, label %825, label %831

825:                                              ; preds = %822
  %826 = add nsw i32 %778, 1
  %827 = sext i32 %826 to i64
  %828 = call i32 @poll(ptr noundef nonnull @rt_next_request.waiting, i64 noundef %827, i32 noundef 1000) #52
  %829 = icmp slt i32 %828, 1
  br i1 %829, label %830, label %847

830:                                              ; preds = %929, %964, %825, %850
  br label %81

831:                                              ; preds = %822
  %832 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %823
  %833 = load i32, ptr %832, align 8, !tbaa !343
  %834 = add nuw nsw i64 %823, 1
  %835 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %834
  store i32 %833, ptr %835, align 4, !tbaa !337
  %836 = getelementptr inbounds nuw i8, ptr %832, i64 40
  %837 = load i64, ptr %836, align 8, !tbaa !301
  %838 = icmp eq i64 %837, 0
  br i1 %838, label %839, label %844

839:                                              ; preds = %831
  %840 = getelementptr inbounds nuw i8, ptr %832, i64 89
  %841 = load i8, ptr %840, align 1, !tbaa !346, !range !236, !noundef !237
  %842 = trunc nuw i8 %841 to i1
  %843 = select i1 %842, i16 4, i16 1
  br label %844

844:                                              ; preds = %839, %831
  %845 = phi i16 [ 4, %831 ], [ %843, %839 ]
  %846 = getelementptr inbounds nuw i8, ptr %835, i64 4
  store i16 %845, ptr %846, align 4, !tbaa !339
  br label %822, !llvm.loop !347

847:                                              ; preds = %825, %868
  %848 = phi i64 [ %857, %868 ], [ 0, %825 ]
  %849 = icmp eq i64 %848, %790
  br i1 %849, label %850, label %856

850:                                              ; preds = %847
  %851 = load i16, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 6), align 2, !tbaa !348
  %852 = icmp ne i16 %851, 0
  %853 = load i32, ptr @connection_count, align 4
  %854 = icmp slt i32 %853, 1000
  %855 = select i1 %852, i1 %854, i1 false
  br i1 %855, label %929, label %830

856:                                              ; preds = %847
  %857 = add nuw nsw i64 %848, 1
  %858 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %857
  %859 = getelementptr inbounds nuw i8, ptr %858, i64 6
  %860 = load i16, ptr %859, align 2, !tbaa !348
  %861 = icmp eq i16 %860, 0
  br i1 %861, label %868, label %862

862:                                              ; preds = %856
  %863 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %848
  %864 = getelementptr inbounds nuw i8, ptr %863, i64 40
  %865 = load i64, ptr %864, align 8, !tbaa !301
  %866 = icmp eq i64 %865, 0
  br i1 %866, label %869, label %867

867:                                              ; preds = %862
  call fastcc void @send_out(ptr noundef nonnull %863)
  br label %868

868:                                              ; preds = %867, %928, %856
  br label %847, !llvm.loop !349

869:                                              ; preds = %862
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %870 = getelementptr inbounds nuw i8, ptr %863, i64 80
  %871 = load ptr, ptr %870, align 8, !tbaa !342
  %872 = icmp eq ptr %871, null
  br i1 %872, label %873, label %877

873:                                              ; preds = %869
  %874 = getelementptr inbounds nuw i8, ptr %863, i64 8
  %875 = getelementptr inbounds nuw i8, ptr %863, i64 16
  %876 = getelementptr inbounds nuw i8, ptr %863, i64 64
  br label %910

877:                                              ; preds = %869
  %878 = getelementptr inbounds nuw i8, ptr %863, i64 88
  %879 = load i8, ptr %878, align 8, !tbaa !350, !range !236, !noundef !237
  %880 = trunc nuw i8 %879 to i1
  br i1 %880, label %881, label %891

881:                                              ; preds = %877
  %882 = load ptr, ptr @tls_SSL_do_handshake, align 8, !tbaa !24
  %883 = call i32 %882(ptr noundef nonnull %871) #52
  %884 = icmp eq i32 %883, 1
  br i1 %884, label %889, label %885

885:                                              ; preds = %881
  %886 = call fastcc i1 @tls_waits(ptr noundef nonnull %863, i32 noundef %883)
  br i1 %886, label %928, label %887

887:                                              ; preds = %885
  %888 = getelementptr inbounds nuw i8, ptr %863, i64 72
  store i8 1, ptr %888, align 8, !tbaa !304
  br label %928

889:                                              ; preds = %881
  %890 = getelementptr inbounds nuw i8, ptr %863, i64 89
  store i8 0, ptr %890, align 1, !tbaa !346
  store i8 0, ptr %878, align 8, !tbaa !350
  br label %891

891:                                              ; preds = %889, %877
  %892 = getelementptr inbounds nuw i8, ptr %863, i64 8
  %893 = getelementptr inbounds nuw i8, ptr %863, i64 16
  %894 = getelementptr inbounds nuw i8, ptr %863, i64 64
  br label %895

895:                                              ; preds = %907, %891
  %896 = load i64, ptr %893, align 8, !tbaa !303
  %897 = icmp ult i64 %896, 10551297
  br i1 %897, label %898, label %928

898:                                              ; preds = %895
  %899 = load ptr, ptr @tls_SSL_read, align 8, !tbaa !24
  %900 = load ptr, ptr %870, align 8, !tbaa !342
  %901 = call i32 %899(ptr noundef %900, ptr noundef nonnull %3, i32 noundef 16384) #52
  %902 = icmp sgt i32 %901, 0
  br i1 %902, label %907, label %903

903:                                              ; preds = %898
  %904 = call fastcc i1 @tls_waits(ptr noundef nonnull %863, i32 noundef %901)
  br i1 %904, label %928, label %905

905:                                              ; preds = %903
  %906 = getelementptr inbounds nuw i8, ptr %863, i64 72
  store i8 1, ptr %906, align 8, !tbaa !304
  store i64 0, ptr %893, align 8, !tbaa !303
  br label %928

907:                                              ; preds = %898
  %908 = zext nneg i32 %901 to i64
  call fastcc void @put(ptr noundef nonnull %892, ptr noundef nonnull %3, i64 noundef %908)
  %909 = call i64 @time(ptr noundef null) #52
  store i64 %909, ptr %894, align 8, !tbaa !340
  br label %895, !llvm.loop !351

910:                                              ; preds = %918, %873
  %911 = load i64, ptr %875, align 8, !tbaa !303
  %912 = icmp ult i64 %911, 10551297
  br i1 %912, label %913, label %928

913:                                              ; preds = %910
  %914 = load i32, ptr %863, align 8, !tbaa !343
  %915 = call i64 @recv(i32 noundef %914, ptr noundef nonnull %3, i64 noundef 16384, i32 noundef 0) #52
  %916 = trunc i64 %915 to i32
  %917 = icmp sgt i32 %916, 0
  br i1 %917, label %918, label %922

918:                                              ; preds = %913
  %919 = and i64 %915, 2147483647
  call fastcc void @put(ptr noundef nonnull %874, ptr noundef nonnull %3, i64 noundef %919)
  %920 = call i64 @time(ptr noundef null) #52
  store i64 %920, ptr %876, align 8, !tbaa !340
  %921 = icmp samesign ugt i32 %916, 16383
  br i1 %921, label %910, label %928, !llvm.loop !352

922:                                              ; preds = %913
  %923 = icmp eq i32 %916, 0
  br i1 %923, label %926, label %924

924:                                              ; preds = %922
  %925 = call fastcc i1 @would_wait()
  br i1 %925, label %928, label %926

926:                                              ; preds = %924, %922
  %927 = getelementptr inbounds nuw i8, ptr %863, i64 72
  store i8 1, ptr %927, align 8, !tbaa !304
  store i64 0, ptr %875, align 8, !tbaa !303
  br label %928

928:                                              ; preds = %895, %910, %918, %885, %887, %903, %905, %924, %926
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %868

929:                                              ; preds = %850, %964
  %930 = load i32, ptr @listener, align 4, !tbaa !6
  %931 = call i32 @accept(i32 noundef %930, ptr null, ptr noundef null) #52
  %932 = icmp eq i32 %931, -1
  br i1 %932, label %830, label %933

933:                                              ; preds = %929
  call fastcc void @never_wait(i32 noundef %931)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  store i32 1, ptr %2, align 4, !tbaa !6
  %934 = call i32 @setsockopt(i32 noundef %931, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4) #52
  %935 = call i32 (i32, i32, ...) @fcntl(i32 noundef %931, i32 noundef 2, i32 noundef 1) #52
  %936 = load i32, ptr @connection_count, align 4, !tbaa !6
  %937 = sext i32 %936 to i64
  %938 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %937
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(96) %938, i8 0, i64 96, i1 false)
  store i32 %931, ptr %938, align 8, !tbaa !343
  %939 = load ptr, ptr @tls_context, align 8, !tbaa !24
  %940 = icmp eq ptr %939, null
  br i1 %940, label %957, label %941

941:                                              ; preds = %933
  %942 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !24
  %943 = call ptr %942(ptr noundef nonnull %939) #52
  %944 = icmp eq ptr %943, null
  br i1 %944, label %945, label %948

945:                                              ; preds = %941
  %946 = call i32 @close(i32 noundef %931) #52
  %947 = load i32, ptr @connection_count, align 4
  br label %964

948:                                              ; preds = %941
  %949 = load ptr, ptr @tls_SSL_set_fd, align 8, !tbaa !24
  %950 = call i32 %949(ptr noundef nonnull %943, i32 noundef %931) #52
  %951 = load ptr, ptr @tls_SSL_set_accept_state, align 8, !tbaa !24
  call void %951(ptr noundef nonnull %943) #52
  %952 = load i32, ptr @connection_count, align 4, !tbaa !6
  %953 = sext i32 %952 to i64
  %954 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %953
  %955 = getelementptr inbounds nuw i8, ptr %954, i64 80
  store ptr %943, ptr %955, align 8, !tbaa !342
  %956 = getelementptr inbounds nuw i8, ptr %954, i64 88
  store i8 1, ptr %956, align 8, !tbaa !350
  br label %957

957:                                              ; preds = %948, %933
  %958 = call i64 @time(ptr noundef null) #52
  %959 = load i32, ptr @connection_count, align 4, !tbaa !6
  %960 = add nsw i32 %959, 1
  store i32 %960, ptr @connection_count, align 4, !tbaa !6
  %961 = sext i32 %959 to i64
  %962 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %961
  %963 = getelementptr inbounds nuw i8, ptr %962, i64 64
  store i64 %958, ptr %963, align 8, !tbaa !340
  br label %964

964:                                              ; preds = %957, %945
  %965 = phi i32 [ %960, %957 ], [ %947, %945 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  %966 = icmp slt i32 %965, 1000
  br i1 %966, label %929, label %830

967:                                              ; preds = %724, %748
  %968 = phi ptr [ %753, %748 ], [ %153, %724 ]
  ret ptr %968
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @send_out(ptr noundef captures(none) %0) unnamed_addr #42 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %7

7:                                                ; preds = %40, %1
  %8 = load i64, ptr %2, align 8, !tbaa !353
  %9 = load i64, ptr %4, align 8, !tbaa !301
  %10 = icmp ult i64 %8, %9
  br i1 %10, label %11, label %45

11:                                               ; preds = %7
  %12 = sub nuw i64 %9, %8
  %13 = tail call i64 @llvm.umin.i64(i64 %12, i64 1048576)
  %14 = load ptr, ptr %5, align 8, !tbaa !342
  %15 = icmp eq ptr %14, null
  br i1 %15, label %22, label %16

16:                                               ; preds = %11
  %17 = trunc nuw nsw i64 %13 to i32
  %18 = load ptr, ptr @tls_SSL_write, align 8, !tbaa !24
  %19 = load ptr, ptr %3, align 8, !tbaa !344
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 %8
  %21 = tail call i32 %18(ptr noundef nonnull %14, ptr noundef %20, i32 noundef %17) #52
  br label %28

22:                                               ; preds = %11
  %23 = load i32, ptr %0, align 8, !tbaa !343
  %24 = load ptr, ptr %3, align 8, !tbaa !344
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %8
  %26 = tail call i64 @send(i32 noundef %23, ptr noundef %25, i64 noundef %13, i32 noundef 16384) #52
  %27 = trunc i64 %26 to i32
  br label %28

28:                                               ; preds = %22, %16
  %29 = phi i32 [ %21, %16 ], [ %27, %22 ]
  %30 = icmp slt i32 %29, 1
  br i1 %30, label %31, label %40

31:                                               ; preds = %28
  %32 = load ptr, ptr %5, align 8, !tbaa !342
  %33 = icmp eq ptr %32, null
  br i1 %33, label %36, label %34

34:                                               ; preds = %31
  %35 = tail call fastcc i1 @tls_waits(ptr noundef nonnull %0, i32 noundef %29)
  br i1 %35, label %46, label %38

36:                                               ; preds = %31
  %37 = tail call fastcc i1 @would_wait()
  br i1 %37, label %46, label %38

38:                                               ; preds = %34, %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %39, align 8, !tbaa !304
  br label %45

40:                                               ; preds = %28
  %41 = zext nneg i32 %29 to i64
  %42 = load i64, ptr %2, align 8, !tbaa !353
  %43 = add i64 %42, %41
  store i64 %43, ptr %2, align 8, !tbaa !353
  %44 = tail call i64 @time(ptr noundef null) #52
  store i64 %44, ptr %6, align 8, !tbaa !340
  br label %7

45:                                               ; preds = %7, %38
  store i64 0, ptr %2, align 8, !tbaa !353
  store i64 0, ptr %4, align 8, !tbaa !301
  br label %46

46:                                               ; preds = %34, %36, %45
  ret void
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @allowed_origin() unnamed_addr #45 {
  %1 = load ptr, ptr @allowed_origins, align 8, !tbaa !15
  %2 = icmp ne ptr %1, null
  %3 = load i8, ptr @asking_origin, align 4
  %4 = icmp ne i8 %3, 0
  %5 = select i1 %2, i1 %4, i1 false
  br i1 %5, label %6, label %24

6:                                                ; preds = %0, %21
  %7 = phi ptr [ %23, %21 ], [ %1, %0 ]
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %24, label %10

10:                                               ; preds = %6
  %11 = tail call i64 @strcspn(ptr noundef nonnull %7, ptr noundef nonnull @.str.6) #71
  %12 = icmp eq i64 %11, 1
  %13 = icmp eq i8 %8, 42
  %14 = and i1 %13, %12
  br i1 %14, label %24, label %15

15:                                               ; preds = %10
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) @asking_origin) #71
  %17 = icmp eq i64 %11, %16
  br i1 %17, label %18, label %21

18:                                               ; preds = %15
  %19 = tail call i32 @strncmp(ptr noundef nonnull %7, ptr noundef nonnull @asking_origin, i64 noundef %11) #71
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %24, label %21

21:                                               ; preds = %15, %18
  %22 = getelementptr i8, ptr %7, i64 %11
  %23 = getelementptr i8, ptr %22, i64 1
  br label %6, !llvm.loop !354

24:                                               ; preds = %10, %18, %6, %0
  %25 = phi ptr [ null, %0 ], [ null, %6 ], [ @asking_origin, %18 ], [ @.str.388, %10 ]
  ret ptr %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer(ptr noundef captures(address) %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(address_is_null) %3) unnamed_addr #42 {
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #71
  tail call fastcc void @answer_data(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, i64 noundef %5, ptr noundef %3)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc noundef nonnull ptr @reason(i64 noundef %0) unnamed_addr #50 {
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
  %23 = phi ptr [ @.str.421, %21 ], [ @.str.420, %20 ], [ @.str.402, %2 ], [ @.str.403, %3 ], [ @.str.404, %4 ], [ @.str.405, %5 ], [ @.str.406, %6 ], [ @.str.407, %7 ], [ @.str.408, %8 ], [ @.str.409, %9 ], [ @.str.410, %10 ], [ @.str.411, %11 ], [ @.str.412, %12 ], [ @.str.413, %13 ], [ @.str.414, %14 ], [ @.str.415, %15 ], [ @.str.416, %16 ], [ @.str.417, %17 ], [ @.str.418, %18 ], [ @.str.419, %19 ], [ @.str.401, %1 ]
  ret ptr %23
}

declare i32 @poll(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #36

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_route() local_unnamed_addr #51 {
  %1 = load ptr, ptr @route, align 8, !tbaa !15
  ret ptr %1
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_reply(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #42 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef true)
  store i64 %0, ptr %4, align 8, !tbaa !287
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %5, align 8, !tbaa !282
  %6 = tail call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %6, ptr %7, align 8, !tbaa !286
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store ptr @.str.9, ptr %8, align 8, !tbaa !285
  %9 = icmp eq i64 %2, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %3
  %11 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef ptrtoint (ptr @.str.161 to i64))
  store i64 ptrtoint (ptr @.str.162 to i64), ptr %11, align 8, !tbaa !20
  br label %12

12:                                               ; preds = %10, %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #42 {
  %3 = alloca %struct.stat, align 8
  %4 = alloca [64 x i8], align 1
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca [16384 x i8], align 1
  %7 = alloca [300 x i8], align 1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !286
  tail call fastcc void @check_headers(ptr noundef %9, i32 noundef %1)
  %10 = load i64, ptr %0, align 8, !tbaa !287
  %11 = add i64 %10, -600
  %12 = icmp ult i64 %11, -400
  br i1 %12, label %13, label %14

13:                                               ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.163, i32 noundef %1) #67
  unreachable

14:                                               ; preds = %2
  %15 = load ptr, ptr @asking, align 8, !tbaa !299
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %30

17:                                               ; preds = %14
  %18 = load i8, ptr @logs_requests, align 4, !tbaa !32, !range !236, !noundef !237
  %19 = trunc nuw i8 %18 to i1
  br i1 %19, label %20, label %145

20:                                               ; preds = %17
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  %21 = load ptr, ptr @route, align 8, !tbaa !15
  %22 = tail call fastcc i64 @milliseconds()
  %23 = load i64, ptr @asked_at, align 8, !tbaa !20
  %24 = sub i64 %22, %23
  %25 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.164, ptr noundef %21, i64 noundef %24)
  %26 = load ptr, ptr @stdout, align 8, !tbaa !17
  %27 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %26)
  %28 = load ptr, ptr @stdout, align 8, !tbaa !17
  %29 = tail call i32 @fflush(ptr noundef %28)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %145

30:                                               ; preds = %14
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %32 = load ptr, ptr %31, align 8, !tbaa !285
  %33 = load i8, ptr %32, align 1, !tbaa !19
  %34 = icmp eq i8 %33, 0
  br i1 %34, label %140, label %35

35:                                               ; preds = %30, %51
  %36 = phi i8 [ %56, %51 ], [ %33, %30 ]
  %37 = phi ptr [ %55, %51 ], [ %32, %30 ]
  %38 = phi i1 [ %52, %51 ], [ true, %30 ]
  %39 = icmp eq i8 %36, 0
  br i1 %39, label %40, label %41

40:                                               ; preds = %35
  br i1 %38, label %57, label %63

41:                                               ; preds = %35
  %42 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.423) #71
  %43 = icmp eq i64 %42, 2
  %44 = icmp eq i8 %36, 46
  %45 = and i1 %44, %43
  br i1 %45, label %46, label %51

46:                                               ; preds = %41
  %47 = getelementptr inbounds nuw i8, ptr %37, i64 1
  %48 = load i8, ptr %47, align 1
  %49 = icmp ne i8 %48, 46
  %50 = select i1 %49, i1 %38, i1 false
  br label %51

51:                                               ; preds = %46, %41
  %52 = phi i1 [ %38, %41 ], [ %50, %46 ]
  %53 = getelementptr inbounds nuw i8, ptr %37, i64 %42
  %54 = tail call i64 @strspn(ptr noundef nonnull %53, ptr noundef nonnull @.str.423) #71
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !19
  br label %35, !llvm.loop !355

57:                                               ; preds = %40
  %58 = tail call i64 @rt_file_exists(ptr noundef nonnull %32)
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %63, label %60

60:                                               ; preds = %57
  %61 = tail call noalias noundef ptr @fopen(ptr noundef nonnull readonly %32, ptr noundef nonnull @.str.25)
  %62 = icmp eq ptr %61, null
  br i1 %62, label %63, label %64

63:                                               ; preds = %60, %57, %40
  store i32 404, ptr @next_status, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef nonnull @.str.424, i32 noundef %1) #67
  unreachable

64:                                               ; preds = %60
  %65 = load ptr, ptr %8, align 8, !tbaa !286
  %66 = tail call ptr @rt_map_copy(ptr noundef %65)
  %67 = tail call fastcc i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.99)
  br i1 %67, label %95, label %68

68:                                               ; preds = %64
  %69 = tail call ptr @strrchr(ptr noundef nonnull readonly dereferenceable(1) %32, i32 noundef 46) #71
  %70 = tail call ptr @strrchr(ptr noundef nonnull readonly dereferenceable(1) %32, i32 noundef 47) #71
  %71 = icmp ne ptr %69, null
  %72 = icmp ugt ptr %69, %70
  %73 = select i1 %71, i1 %72, i1 false
  br i1 %73, label %74, label %77

74:                                               ; preds = %68
  %75 = getelementptr inbounds nuw i8, ptr %69, i64 1
  %76 = tail call ptr @rt_lower(ptr noundef nonnull %75)
  br label %77

77:                                               ; preds = %74, %68
  %78 = phi ptr [ %76, %74 ], [ @.str.9, %68 ]
  br label %79

79:                                               ; preds = %82, %77
  %80 = phi i64 [ 0, %77 ], [ %87, %82 ]
  %81 = icmp eq i64 %80, 29
  br i1 %81, label %91, label %82

82:                                               ; preds = %79
  %83 = getelementptr inbounds nuw [2 x ptr], ptr @type_of_file.types, i64 %80
  %84 = load ptr, ptr %83, align 8, !tbaa !15
  %85 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %84) #71
  %86 = icmp eq i32 %85, 0
  %87 = add nuw nsw i64 %80, 1
  br i1 %86, label %88, label %79, !llvm.loop !356

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr %83, i64 8
  %90 = load ptr, ptr %89, align 8, !tbaa !15
  br label %91

91:                                               ; preds = %79, %88
  %92 = phi ptr [ %90, %88 ], [ @.str.375, %79 ]
  %93 = ptrtoint ptr %92 to i64
  %94 = tail call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.161 to i64))
  store i64 %93, ptr %94, align 8, !tbaa !20
  br label %95

95:                                               ; preds = %91, %64
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %96 = call i32 @stat(ptr noundef nonnull readonly %32, ptr noundef nonnull %3) #52
  %97 = icmp eq i32 %96, 0
  br i1 %97, label %98, label %105

98:                                               ; preds = %95
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 48
  %100 = load i64, ptr %99, align 8, !tbaa !357
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 88
  %102 = load i64, ptr %101, align 8, !tbaa !358
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %103 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.483, i64 noundef %100, i64 noundef %102)
  %104 = call ptr @rt_copy(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  br label %105

105:                                              ; preds = %98, %95
  %106 = phi ptr [ %104, %98 ], [ @.str.9, %95 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  %107 = load i8, ptr %106, align 1, !tbaa !19
  %108 = icmp eq i8 %107, 0
  br i1 %108, label %125, label %109

109:                                              ; preds = %105
  %110 = load i64, ptr %0, align 8, !tbaa !287
  %111 = icmp eq i64 %110, 200
  br i1 %111, label %112, label %125

112:                                              ; preds = %109
  %113 = ptrtoint ptr %106 to i64
  %114 = tail call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.425 to i64))
  store i64 %113, ptr %114, align 8, !tbaa !20
  %115 = tail call fastcc i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.426)
  br i1 %115, label %118, label %116

116:                                              ; preds = %112
  %117 = tail call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.427 to i64))
  store i64 ptrtoint (ptr @.str.428 to i64), ptr %117, align 8, !tbaa !20
  br label %118

118:                                              ; preds = %116, %112
  %119 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %106, ptr noundef nonnull dereferenceable(1) @wished_tag) #71
  %120 = icmp eq i32 %119, 0
  br i1 %120, label %121, label %125

121:                                              ; preds = %118
  %122 = tail call i32 @fclose(ptr noundef nonnull %61)
  %123 = load ptr, ptr @asking, align 8, !tbaa !299
  tail call fastcc void @answer_data(ptr noundef %123, i64 noundef 304, ptr noundef nonnull @.str.9, i64 noundef 0, ptr noundef %66)
  %124 = load ptr, ptr @asking, align 8, !tbaa !299
  tail call fastcc void @send_out(ptr noundef %124)
  br label %145

125:                                              ; preds = %118, %109, %105
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  br label %126

126:                                              ; preds = %129, %125
  %127 = call i64 @fread(ptr noundef nonnull %6, i64 noundef 1, i64 noundef 16384, ptr noundef nonnull %61)
  %128 = icmp eq i64 %127, 0
  br i1 %128, label %130, label %129

129:                                              ; preds = %126
  call fastcc void @put(ptr noundef nonnull %5, ptr noundef nonnull %6, i64 noundef %127)
  br label %126, !llvm.loop !359

130:                                              ; preds = %126
  %131 = tail call i32 @fclose(ptr noundef nonnull %61)
  %132 = load ptr, ptr @asking, align 8, !tbaa !299
  %133 = load i64, ptr %0, align 8, !tbaa !287
  %134 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %135 = load i64, ptr %134, align 8, !tbaa !224
  %136 = icmp eq i64 %135, 0
  %137 = load ptr, ptr %5, align 8
  %138 = select i1 %136, ptr @.str.9, ptr %137
  tail call fastcc void @answer_data(ptr noundef %132, i64 noundef %133, ptr noundef %138, i64 noundef %135, ptr noundef %66)
  tail call void @free(ptr noundef %137) #52
  %139 = load ptr, ptr @asking, align 8, !tbaa !299
  tail call fastcc void @send_out(ptr noundef %139)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  br label %145

140:                                              ; preds = %30
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %142 = load ptr, ptr %141, align 8, !tbaa !282
  %143 = load ptr, ptr %8, align 8, !tbaa !286
  tail call fastcc void @answer(ptr noundef nonnull %15, i64 noundef %10, ptr noundef %142, ptr noundef %143)
  %144 = load ptr, ptr @asking, align 8, !tbaa !299
  tail call fastcc void @send_out(ptr noundef %144)
  br label %145

145:                                              ; preds = %130, %121, %17, %20, %140
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @milliseconds() unnamed_addr #42 {
  %1 = alloca %struct.timespec, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
  %2 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %1) #52
  %3 = load i64, ptr %1, align 8, !tbaa !189
  %4 = mul i64 %3, 1000
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !190
  %7 = udiv i64 %6, 1000000
  %8 = add i64 %7, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
  ret i64 %8
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_save_upload(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #42 {
  %4 = alloca [16384 x i8], align 1
  %5 = tail call noalias noundef ptr @fopen(ptr noundef readonly %0, ptr noundef nonnull @.str.25)
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  %8 = tail call noalias noundef ptr @fopen(ptr noundef readonly %1, ptr noundef nonnull @.str.30)
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi ptr [ %8, %7 ], [ null, %3 ]
  %11 = icmp ne ptr %10, null
  %12 = and i1 %6, %11
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  br label %13

13:                                               ; preds = %18, %9
  %14 = phi i1 [ %12, %9 ], [ %20, %18 ]
  br i1 %14, label %15, label %21

15:                                               ; preds = %13
  %16 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 16384, ptr noundef %5)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %21, label %18

18:                                               ; preds = %15
  %19 = call i64 @fwrite(ptr noundef nonnull %4, i64 noundef 1, i64 noundef %16, ptr noundef %10)
  %20 = icmp eq i64 %19, %16
  br label %13, !llvm.loop !360

21:                                               ; preds = %13, %15
  br i1 %6, label %22, label %24

22:                                               ; preds = %21
  %23 = tail call i32 @fclose(ptr noundef nonnull %5)
  br label %24

24:                                               ; preds = %22, %21
  br i1 %11, label %25, label %29

25:                                               ; preds = %24
  %26 = tail call i32 @fclose(ptr noundef nonnull %10)
  %27 = icmp eq i32 %26, 0
  %28 = and i1 %14, %27
  br label %29

29:                                               ; preds = %25, %24
  %30 = phi i1 [ %14, %24 ], [ %28, %25 ]
  br i1 %6, label %32, label %31

31:                                               ; preds = %29
  tail call void @rt_fail(ptr noundef nonnull @.str.165, i32 noundef %2) #67
  unreachable

32:                                               ; preds = %29
  br i1 %30, label %35, label %33

33:                                               ; preds = %32
  %34 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %1)
  tail call void @rt_fail(ptr noundef %34, i32 noundef %2) #67
  unreachable

35:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #52
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer_problem() local_unnamed_addr #42 {
  %1 = alloca [300 x i8], align 1
  %2 = load i32, ptr @problem_status, align 4, !tbaa !6
  %3 = icmp ne i32 %2, 500
  %4 = load ptr, ptr @asking, align 8
  %5 = icmp ne ptr %4, null
  %6 = select i1 %3, i1 %5, i1 false
  br i1 %6, label %7, label %9

7:                                                ; preds = %0
  %8 = zext nneg i32 %2 to i64
  br label %24

9:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #52
  %10 = load i32, ptr @problem_line, align 4, !tbaa !6
  call fastcc void @write_place(ptr noundef %1, i32 noundef %10)
  %11 = load ptr, ptr @route, align 8, !tbaa !15
  %12 = tail call ptr @rt_join(ptr noundef nonnull @.str.166, ptr noundef %11)
  %13 = call ptr @rt_join(ptr noundef %12, ptr noundef nonnull %1)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.5)
  %15 = load ptr, ptr @problem, align 8, !tbaa !15
  %16 = tail call ptr @rt_join(ptr noundef %14, ptr noundef %15)
  tail call void @rt_warn(ptr noundef %16)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #52
  %17 = load ptr, ptr @asking, align 8, !tbaa !299
  %18 = icmp eq ptr %17, null
  br i1 %18, label %33, label %19

19:                                               ; preds = %9
  %20 = zext nneg i32 %2 to i64
  %21 = icmp eq i32 %2, 500
  br i1 %21, label %22, label %24

22:                                               ; preds = %19
  %23 = tail call fastcc ptr @reason(i64 noundef %20)
  br label %28

24:                                               ; preds = %7, %19
  %25 = phi i64 [ %8, %7 ], [ %20, %19 ]
  %26 = phi ptr [ %4, %7 ], [ %17, %19 ]
  %27 = load ptr, ptr @problem, align 8, !tbaa !15
  br label %28

28:                                               ; preds = %24, %22
  %29 = phi i64 [ 500, %22 ], [ %25, %24 ]
  %30 = phi ptr [ %17, %22 ], [ %26, %24 ]
  %31 = phi ptr [ %23, %22 ], [ %27, %24 ]
  tail call fastcc void @answer(ptr noundef nonnull %30, i64 noundef %29, ptr noundef %31, ptr noundef null)
  %32 = load ptr, ptr @asking, align 8, !tbaa !299
  tail call fastcc void @send_out(ptr noundef %32)
  br label %33

33:                                               ; preds = %9, %28
  ret void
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
  tail call fastcc void @stack_full() #67
  unreachable

13:                                               ; preds = %8, %3
  %14 = tail call ptr @signal(i32 noundef %0, ptr noundef null) #52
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
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.170, i32 noundef 0) #67
  unreachable

4:                                                ; preds = %0
  %5 = load ptr, ptr @stdout, align 8, !tbaa !17
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = load ptr, ptr @stderr, align 8, !tbaa !17
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.171, ptr noundef %7) #69
  %9 = load ptr, ptr @stderr, align 8, !tbaa !17
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.170, ptr noundef %9) #69
  %11 = load ptr, ptr @stderr, align 8, !tbaa !17
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11) #69
  tail call void @_Exit(i32 noundef 1) #70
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !15
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !15
  br label %8

8:                                                ; preds = %0, %6
  %9 = phi ptr [ %7, %6 ], [ %2, %0 ]
  call fastcc void @collect_from(ptr noundef %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret void
}

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #52

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #53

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
  br i1 %17, label %18, label %12, !llvm.loop !361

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
  br i1 %29, label %21, label %4, !llvm.loop !362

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
  %52 = load ptr, ptr %51, align 8, !tbaa !38, !nonnull !237, !noundef !237
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !38
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load i64, ptr %60, align 8, !tbaa !363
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
  br i1 %73, label %74, label %68, !llvm.loop !361

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !20
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !364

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
  %88 = load i64, ptr %87, align 8, !tbaa !365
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
  br i1 %112, label %113, label %99, !llvm.loop !366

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
  br i1 %132, label %133, label %124, !llvm.loop !367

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
  br i1 %150, label %139, label %142, !llvm.loop !368

151:                                              ; preds = %139, %82
  %152 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %153 = load i64, ptr %152, align 8, !tbaa !369
  %154 = icmp ugt i64 %153, 1
  br i1 %154, label %155, label %156

155:                                              ; preds = %151
  tail call void @free(ptr noundef nonnull %85) #52
  br label %195, !llvm.loop !370

156:                                              ; preds = %151
  %157 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  store ptr %157, ptr %85, align 8, !tbaa !39
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !38
  br label %195, !llvm.loop !370

158:                                              ; preds = %139
  %159 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %160 = load i64, ptr %159, align 8, !tbaa !363
  %161 = mul i64 %160, %140
  %162 = add i64 %161, %83
  %163 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %164 = load i64, ptr %163, align 8, !tbaa !369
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
  %175 = load i8, ptr %174, align 8, !tbaa !371, !range !236, !noundef !237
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
  br i1 %29, label %85, label %30, !llvm.loop !372

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !372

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
  %47 = load i64, ptr %46, align 8, !tbaa !373
  %48 = mul i64 %47, %45
  %49 = lshr i64 %48, 32
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 24
  %51 = load i64, ptr %50, align 8, !tbaa !365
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
  %61 = load i8, ptr %60, align 8, !tbaa !371, !range !236, !noundef !237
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
  %73 = tail call ptr @realloc(ptr noundef %67, i64 noundef %72) #74
  store ptr %73, ptr @pending, align 8, !tbaa !178
  %74 = icmp eq ptr %73, null
  br i1 %74, label %75, label %76

75:                                               ; preds = %68
  tail call fastcc void @out_of_memory() #67
  unreachable

76:                                               ; preds = %68, %63
  %77 = phi ptr [ %73, %68 ], [ %67, %63 ]
  %78 = load ptr, ptr %40, align 8, !tbaa !37
  %79 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %80 = load i64, ptr %79, align 8, !tbaa !363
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
  br i1 %11, label %6, label %12, !llvm.loop !374

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !20
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !40
  tail call void @free(ptr noundef %15) #52
  %16 = shl i64 %14, 1
  %17 = tail call noalias ptr @calloc(i64 noundef %16, i64 noundef 8) #75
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
  tail call fastcc void @out_of_memory() #67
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
  %37 = load i64, ptr %36, align 8, !tbaa !369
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
  br i1 %71, label %27, label %29, !llvm.loop !375
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @aligned_alloc(i64 allocalign noundef, i64 noundef) local_unnamed_addr #54

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #55

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr dead_on_return noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #55

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #52
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.176, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #67
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #28 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @write(i32 noundef %1, ptr noundef nonnull @.str.9, i64 noundef 1) #52
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #70
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @pause() #52
  br label %5
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #35

declare i32 @pause() local_unnamed_addr #36

; Function Attrs: nofree nounwind
declare i32 @fork() local_unnamed_addr #8

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #36

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #56

; Function Attrs: nounwind
declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #8

declare i32 @waitpid(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #36

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #40 {
  %3 = alloca [64 x i32], align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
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
  br i1 %60, label %19, label %35, !llvm.loop !376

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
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
  br i1 %110, label %61, label %70, !llvm.loop !377
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #40 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #52
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #52
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json_text(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #42 {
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
  br label %10, !llvm.loop !378

19:                                               ; preds = %10, %10, %10, %13
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 %12
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %12)
  %21 = load i8, ptr %20, align 1, !tbaa !19
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %33, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  switch i8 %21, label %28 [
    i8 10, label %24
    i8 9, label %25
    i8 13, label %26
    i8 34, label %27
    i8 92, label %27
  ]

24:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.211, i64 3, i1 false) #52
  br label %31

25:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.212, i64 3, i1 false) #52
  br label %31

26:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.213, i64 3, i1 false) #52
  br label %31

27:                                               ; preds = %23, %23
  store i8 92, ptr %3, align 4, !tbaa !19
  store i8 %21, ptr %4, align 1, !tbaa !19
  store i8 0, ptr %5, align 2, !tbaa !19
  br label %31

28:                                               ; preds = %23
  %29 = zext i8 %21 to i32
  %30 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 8, ptr noundef nonnull @.str.214, i32 noundef %29)
  br label %31

31:                                               ; preds = %24, %26, %28, %27, %25
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 1
  br label %6, !llvm.loop !379

33:                                               ; preds = %19, %6
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc i1 @is_type(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #47 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #71
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %12

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = zext i8 %8 to i32
  %10 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.215, i32 %9, i64 5)
  %11 = icmp ne ptr %10, null
  br label %12

12:                                               ; preds = %6, %2
  %13 = phi i1 [ false, %2 ], [ %11, %6 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @time_text(ptr noundef readonly captures(none) %0) unnamed_addr #42 {
  %2 = alloca [64 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %3 = load i64, ptr %0, align 8, !tbaa !20
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !20
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !20
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %11 = load i64, ptr %10, align 8, !tbaa !20
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %13 = load i64, ptr %12, align 8, !tbaa !20
  %14 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %2, i64 noundef 64, ptr noundef nonnull @.str.216, i64 noundef %3, i64 noundef %5, i64 noundef %7, i64 noundef %9, i64 noundef %11, i64 noundef %13)
  %15 = call ptr @rt_copy(ptr noundef nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %15
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef i1 @json_accept(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 34, 126) %1) unnamed_addr #43 {
  %3 = tail call fastcc i8 @json_next(ptr noundef %0)
  %4 = icmp eq i8 %3, %1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !227
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !227
  br label %9

9:                                                ; preds = %2, %5
  ret i1 %4
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_problem(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #44 {
  %3 = load ptr, ptr %0, align 8, !tbaa !225
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !227
  br label %6

6:                                                ; preds = %15, %2
  %7 = phi ptr [ %3, %2 ], [ %20, %15 ]
  %8 = phi i32 [ 1, %2 ], [ %19, %15 ]
  %9 = icmp ult ptr %7, %5
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !228
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %24, label %21

15:                                               ; preds = %6
  %16 = load i8, ptr %7, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 10
  %18 = zext i1 %17 to i32
  %19 = add nuw nsw i32 %8, %18
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1
  br label %6, !llvm.loop !380

21:                                               ; preds = %10
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %12)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.226)
  br label %24

24:                                               ; preds = %10, %21
  %25 = phi ptr [ %23, %21 ], [ @.str.9, %10 ]
  store i32 400, ptr @next_status, align 4, !tbaa !6
  %26 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %1)
  %27 = zext nneg i32 %8 to i64
  %28 = tail call ptr @rt_int_text(i64 noundef %27)
  %29 = tail call ptr @rt_join(ptr noundef %28, ptr noundef nonnull @.str.228)
  %30 = tail call ptr @rt_join(ptr noundef nonnull @.str.227, ptr noundef %29)
  %31 = tail call ptr @rt_join(ptr noundef %26, ptr noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !229
  tail call void @rt_fail(ptr noundef %31, i32 noundef %33) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_enter(ptr noundef nonnull captures(none) %0) unnamed_addr #42 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i32, ptr %2, align 4, !tbaa !230
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %2, align 4, !tbaa !230
  %5 = icmp sgt i32 %3, 499
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.229) #67
  unreachable

7:                                                ; preds = %1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @json_more(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 93, 126) %1) unnamed_addr #42 {
  %3 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 44)
  br i1 %3, label %11, label %4

4:                                                ; preds = %2
  %5 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef %1)
  br i1 %5, label %7, label %6

6:                                                ; preds = %4
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %9 = load i32, ptr %8, align 4, !tbaa !230
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %8, align 4, !tbaa !230
  br label %11

11:                                               ; preds = %2, %7
  ret i1 %3
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @json_text(ptr noundef nonnull captures(none) %0) unnamed_addr #42 {
  %2 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 34)
  br i1 %2, label %4, label %3

3:                                                ; preds = %1
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !227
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
  br label %7, !llvm.loop !381

18:                                               ; preds = %7, %7
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %6 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef false)
  br label %24

24:                                               ; preds = %40, %18
  %25 = phi ptr [ %23, %18 ], [ %41, %40 ]
  %26 = load ptr, ptr %5, align 8, !tbaa !227
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %121, label %29

29:                                               ; preds = %24
  %30 = icmp ult i8 %27, 32
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

32:                                               ; preds = %29
  %33 = icmp eq i8 %27, 92
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 1
  br i1 %33, label %42, label %35

35:                                               ; preds = %32
  store ptr %34, ptr %5, align 8, !tbaa !227
  %36 = load i8, ptr %26, align 1, !tbaa !19
  br label %37

37:                                               ; preds = %35, %93, %58
  %38 = phi i8 [ %59, %58 ], [ %94, %93 ], [ %36, %35 ]
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 1
  store i8 %38, ptr %25, align 1, !tbaa !19
  br label %40

40:                                               ; preds = %109, %37
  %41 = phi ptr [ %39, %37 ], [ %112, %109 ]
  br label %24, !llvm.loop !382

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 2
  store ptr %43, ptr %5, align 8, !tbaa !227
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.230, i64 %46
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = icmp eq i8 %53, %44
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 1
  %56 = select i1 %54, ptr %55, ptr %47
  %57 = add nuw nsw i64 %46, 2
  br label %45, !llvm.loop !383

58:                                               ; preds = %49
  %59 = load i8, ptr %47, align 1, !tbaa !19
  br label %37, !llvm.loop !382

60:                                               ; preds = %49
  store ptr %34, ptr %5, align 8, !tbaa !227
  %61 = icmp eq i8 %44, 117
  br i1 %61, label %63, label %62

62:                                               ; preds = %60
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

63:                                               ; preds = %60
  store ptr %43, ptr %5, align 8, !tbaa !227
  %64 = tail call fastcc i32 @json_code(ptr noundef %0)
  %65 = and i32 %64, -1024
  %66 = icmp eq i32 %65, 55296
  br i1 %66, label %67, label %86

67:                                               ; preds = %63
  %68 = load ptr, ptr %5, align 8, !tbaa !227
  %69 = load i8, ptr %68, align 1, !tbaa !19
  %70 = icmp eq i8 %69, 92
  br i1 %70, label %71, label %75

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 1
  %73 = load i8, ptr %72, align 1, !tbaa !19
  %74 = icmp eq i8 %73, 117
  br i1 %74, label %76, label %75

75:                                               ; preds = %71, %67
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %68, i64 2
  store ptr %77, ptr %5, align 8, !tbaa !227
  %78 = tail call fastcc i32 @json_code(ptr noundef %0)
  %79 = add i32 %78, -57344
  %80 = icmp ult i32 %79, -1024
  br i1 %80, label %81, label %82

81:                                               ; preds = %76
  tail call fastcc void @json_broken(ptr noundef %0) #67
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
  tail call fastcc void @json_broken(ptr noundef %0) #67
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
  br i1 %113, label %40, label %114, !llvm.loop !382

114:                                              ; preds = %109
  %115 = add nsw i32 %111, -1
  %116 = mul nuw nsw i32 %115, 6
  %117 = lshr i32 %96, %116
  %118 = trunc i32 %117 to i8
  %119 = and i8 %118, 63
  %120 = or disjoint i8 %119, -128
  store i8 %120, ptr %112, align 1, !tbaa !19
  br label %109, !llvm.loop !384

121:                                              ; preds = %24
  %122 = getelementptr inbounds nuw i8, ptr %26, i64 1
  store ptr %122, ptr %5, align 8, !tbaa !227
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %23
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef i1 @json_word(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #57 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !227
  %7 = tail call i32 @strncmp(ptr noundef %6, ptr noundef nonnull %1, i64 noundef %3) #71
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 %3
  store ptr %10, ptr %5, align 8, !tbaa !227
  br label %11

11:                                               ; preds = %2, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @json_number(ptr noundef nonnull captures(none) %0) unnamed_addr #42 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !227
  %4 = load i8, ptr %3, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 45
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store ptr %7, ptr %2, align 8, !tbaa !227
  br label %8

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %3, %1 ]
  %10 = tail call i64 @strspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.231) #71
  switch i64 %10, label %11 [
    i64 0, label %14
    i64 1, label %15
  ]

11:                                               ; preds = %8
  %12 = load i8, ptr %9, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 48
  br i1 %13, label %14, label %15

14:                                               ; preds = %8, %11
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

15:                                               ; preds = %8, %11
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  store ptr %16, ptr %2, align 8, !tbaa !227
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp ne i8 %17, 46
  br i1 %18, label %27, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 1
  store ptr %20, ptr %2, align 8, !tbaa !227
  %21 = tail call i64 @strspn(ptr noundef nonnull %20, ptr noundef nonnull @.str.231) #71
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  store ptr %25, ptr %2, align 8, !tbaa !227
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
  store ptr %31, ptr %2, align 8, !tbaa !227
  %32 = load i8, ptr %31, align 1, !tbaa !19
  switch i8 %32, label %35 [
    i8 43, label %33
    i8 45, label %33
  ]

33:                                               ; preds = %30, %30
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store ptr %34, ptr %2, align 8, !tbaa !227
  br label %35

35:                                               ; preds = %30, %33
  %36 = phi ptr [ %31, %30 ], [ %34, %33 ]
  %37 = tail call i64 @strspn(ptr noundef nonnull %36, ptr noundef nonnull @.str.231) #71
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 %37
  store ptr %41, ptr %2, align 8, !tbaa !227
  br label %42

42:                                               ; preds = %27, %40
  %43 = phi i1 [ false, %40 ], [ %18, %27 ]
  ret i1 %43
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @text_time(ptr noundef %0) unnamed_addr #42 {
  %2 = alloca [6 x i64], align 16
  %3 = alloca ptr, align 8
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 48, i1 noundef false)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #52
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 24
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  store <2 x i64> <i64 1970, i64 1>, ptr %2, align 16
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 1, ptr %6, align 16
  br label %7

7:                                                ; preds = %18, %1
  %8 = phi i64 [ %27, %18 ], [ 0, %1 ]
  %9 = phi ptr [ %26, %18 ], [ %0, %1 ]
  %10 = icmp eq i64 %8, 6
  br i1 %10, label %29, label %11

11:                                               ; preds = %7
  %12 = load i8, ptr %9, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %29, label %14

14:                                               ; preds = %11
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %15 = call i64 @strtoll(ptr noundef nonnull %9, ptr noundef nonnull %3, i32 noundef 10) #52
  %16 = load ptr, ptr %3, align 8, !tbaa !15
  %17 = icmp eq ptr %16, %9
  br i1 %17, label %28, label %18

18:                                               ; preds = %14
  %19 = icmp eq i64 %8, 0
  %20 = tail call i64 @llvm.abs.i64(i64 %15, i1 true)
  %21 = select i1 %19, i64 %15, i64 %20
  %22 = getelementptr inbounds nuw i64, ptr %2, i64 %8
  store i64 %21, ptr %22, align 8, !tbaa !20
  %23 = load i8, ptr %16, align 1, !tbaa !19
  %24 = icmp ne i8 %23, 0
  %25 = zext i1 %24 to i64
  %26 = getelementptr inbounds nuw i8, ptr %16, i64 %25
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  %27 = add nuw nsw i64 %8, 1
  br label %7, !llvm.loop !385

28:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %29

29:                                               ; preds = %11, %7, %28
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) %2, i64 48, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #52
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i32 @json_code(ptr noundef nonnull captures(none) %0) unnamed_addr #42 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !227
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
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

27:                                               ; preds = %22, %20, %15
  %28 = phi i32 [ %23, %22 ], [ %21, %20 ], [ %16, %15 ]
  %29 = shl i32 %7, 4
  %30 = add i32 %28, %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !227
  %32 = add nuw nsw i32 %6, 1
  br label %4, !llvm.loop !386
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_skip(ptr noundef nonnull %0) unnamed_addr #42 {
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
  %7 = load ptr, ptr %6, align 8, !tbaa !227
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !227
  tail call fastcc void @json_enter(ptr noundef %0)
  %9 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %12 = load i32, ptr %11, align 4, !tbaa !230
  %13 = add nsw i32 %12, -1
  store i32 %13, ptr %11, align 4, !tbaa !230
  br label %44

14:                                               ; preds = %5, %14
  tail call fastcc void @json_skip(ptr noundef %0)
  %15 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %15, label %14, label %44, !llvm.loop !387

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !227
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store ptr %19, ptr %17, align 8, !tbaa !227
  tail call fastcc void @json_enter(ptr noundef %0)
  %20 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %20, label %21, label %25

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %23 = load i32, ptr %22, align 4, !tbaa !230
  %24 = add nsw i32 %23, -1
  store i32 %24, ptr %22, align 4, !tbaa !230
  br label %44

25:                                               ; preds = %16, %30
  %26 = tail call fastcc i8 @json_next(ptr noundef %0)
  %27 = tail call fastcc ptr @json_text(ptr noundef %0)
  %28 = tail call fastcc i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %28, label %30, label %29

29:                                               ; preds = %25
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

30:                                               ; preds = %25
  tail call fastcc void @json_skip(ptr noundef %0)
  %31 = tail call fastcc i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %31, label %25, label %44, !llvm.loop !388

32:                                               ; preds = %1
  %33 = add i8 %2, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %37

35:                                               ; preds = %1, %32
  %36 = tail call fastcc i1 @json_number(ptr noundef %0)
  br label %44

37:                                               ; preds = %32
  %38 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.182)
  br i1 %38, label %44, label %39

39:                                               ; preds = %37
  %40 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.183)
  br i1 %40, label %44, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.209)
  br i1 %42, label %44, label %43

43:                                               ; preds = %41
  tail call fastcc void @json_broken(ptr noundef %0) #67
  unreachable

44:                                               ; preds = %30, %14, %3, %37, %39, %41, %35, %21, %10
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @without_password(ptr noundef %0) unnamed_addr #42 {
  %2 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.264) #71
  %3 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %0, i32 noundef 64) #71
  %4 = icmp eq ptr %2, null
  %5 = icmp eq ptr %3, null
  %6 = icmp ult ptr %3, %2
  %7 = or i1 %5, %6
  %8 = select i1 %4, i1 true, i1 %7
  br i1 %8, label %17, label %9

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 3
  %11 = ptrtoint ptr %10 to i64
  %12 = ptrtoint ptr %0 to i64
  %13 = sub i64 %11, %12
  %14 = tail call fastcc ptr @copy_part(ptr noundef nonnull %0, i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 1
  %16 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull %15)
  br label %17

17:                                               ; preds = %1, %9
  %18 = phi ptr [ %16, %9 ], [ %0, %1 ]
  ret ptr %18
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @pg_do(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #42 {
  %4 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  %5 = tail call fastcc ptr @pg_run(ptr noundef %0, ptr noundef %1, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.265, i1 noundef false, i32 noundef %2)
  tail call void %4(ptr noundef %5) #52
  ret void
}

; Function Attrs: nounwind
declare ptr @dlopen(ptr noundef, i32 noundef) local_unnamed_addr #34

; Function Attrs: nounwind
declare ptr @dlsym(ptr noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @database_problem(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) unnamed_addr #44 {
  %4 = load ptr, ptr @sql_errmsg, align 8, !tbaa !24
  %5 = tail call ptr %4(ptr noundef %0) #52
  %6 = tail call ptr @rt_copy(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %1, ptr noundef %6)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #67
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_value(i64 noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #42 {
  %3 = alloca [40 x i8], align 1
  %4 = tail call fastcc i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.210)
  br i1 %4, label %5, label %8

5:                                                ; preds = %2
  %6 = inttoptr i64 %0 to ptr
  %7 = tail call fastcc ptr @time_text(ptr noundef %6)
  br label %26

8:                                                ; preds = %2
  %9 = tail call fastcc i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.205)
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = inttoptr i64 %0 to ptr
  br label %26

12:                                               ; preds = %8
  %13 = tail call fastcc i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.207)
  br i1 %13, label %14, label %18

14:                                               ; preds = %12
  %15 = and i64 %0, 1
  %16 = icmp eq i64 %15, 0
  %17 = select i1 %16, ptr @.str.294, ptr @.str.293
  br label %26

18:                                               ; preds = %12
  %19 = tail call fastcc i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.208)
  br i1 %19, label %20, label %24

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #52
  %21 = bitcast i64 %0 to double
  %22 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 40, ptr noundef nonnull @.str.295, double noundef %21)
  %23 = call ptr @rt_copy(ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #52
  br label %26

24:                                               ; preds = %18
  %25 = tail call ptr @rt_int_text(i64 noundef %0)
  br label %26

26:                                               ; preds = %24, %20, %14, %10, %5
  %27 = phi ptr [ %7, %5 ], [ %11, %10 ], [ %17, %14 ], [ %23, %20 ], [ %25, %24 ]
  ret ptr %27
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_rows(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #42 {
  %3 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %5

5:                                                ; preds = %80, %2
  %6 = phi i32 [ 0, %2 ], [ %82, %80 ]
  %7 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !24
  %8 = tail call i32 %7(ptr noundef %1) #52
  %9 = icmp slt i32 %6, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %5
  %11 = load ptr, ptr @pg_PQclear, align 8, !tbaa !24
  tail call void %11(ptr noundef %1) #52
  ret ptr %3

12:                                               ; preds = %5
  %13 = load ptr, ptr %4, align 8, !tbaa !248
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !220
  %16 = shl i64 %15, 3
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef true)
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %19 = ptrtoint ptr %13 to i64
  br label %20

20:                                               ; preds = %78, %12
  %21 = phi i64 [ %79, %78 ], [ 0, %12 ]
  %22 = load i64, ptr %14, align 8, !tbaa !220
  %23 = icmp sgt i64 %22, %21
  br i1 %23, label %24, label %80

24:                                               ; preds = %20
  %25 = load ptr, ptr %18, align 8, !tbaa !222
  %26 = getelementptr inbounds nuw %struct.Field, ptr %25, i64 %21
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !212
  %29 = load ptr, ptr @pg_PQgetisnull, align 8, !tbaa !24
  %30 = trunc nuw nsw i64 %21 to i32
  %31 = tail call i32 %29(ptr noundef %1, i32 noundef %6, i32 noundef %30) #52
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %57, label %33

33:                                               ; preds = %24
  %34 = load ptr, ptr %18, align 8, !tbaa !222
  %35 = getelementptr inbounds nuw %struct.Field, ptr %34, i64 %21
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load i8, ptr %36, align 8, !tbaa !213, !range !236, !noundef !237
  %38 = trunc nuw i8 %37 to i1
  br i1 %38, label %39, label %47

39:                                               ; preds = %33
  %40 = load ptr, ptr @set_default, align 8, !tbaa !24
  %41 = load ptr, ptr @shapes, align 8, !tbaa !204
  %42 = ptrtoint ptr %41 to i64
  %43 = sub i64 %19, %42
  %44 = sdiv exact i64 %43, 24
  %45 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  %46 = tail call ptr %40(i64 noundef %44, i64 noundef %21, ptr noundef %45) #52
  br label %78

47:                                               ; preds = %33
  %48 = tail call fastcc i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.205)
  br i1 %48, label %49, label %51

49:                                               ; preds = %47
  %50 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %50, align 8, !tbaa !20
  br label %78

51:                                               ; preds = %47
  %52 = tail call fastcc i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.210)
  br i1 %52, label %53, label %78

53:                                               ; preds = %51
  %54 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %55 = ptrtoint ptr %54 to i64
  %56 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %55, ptr %56, align 8, !tbaa !20
  br label %78

57:                                               ; preds = %24
  %58 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !24
  %59 = tail call ptr %58(ptr noundef %1, i32 noundef %6, i32 noundef %30) #52
  %60 = tail call fastcc i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.210)
  br i1 %60, label %61, label %65

61:                                               ; preds = %57
  %62 = tail call fastcc ptr @text_time(ptr noundef %59)
  %63 = ptrtoint ptr %62 to i64
  %64 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %63, ptr %64, align 8, !tbaa !20
  br label %78

65:                                               ; preds = %57
  %66 = tail call fastcc i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.205)
  br i1 %66, label %67, label %71

67:                                               ; preds = %65
  %68 = tail call ptr @rt_copy(ptr noundef %59)
  %69 = ptrtoint ptr %68 to i64
  %70 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %69, ptr %70, align 8, !tbaa !20
  br label %78

71:                                               ; preds = %65
  %72 = tail call fastcc i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.208)
  %73 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  br i1 %72, label %74, label %76

74:                                               ; preds = %71
  %75 = tail call double @strtod(ptr noundef captures(none) %59, ptr noundef null) #52
  store double %75, ptr %73, align 8
  br label %78

76:                                               ; preds = %71
  %77 = tail call i64 @strtoll(ptr noundef captures(none) %59, ptr noundef null, i32 noundef 10) #52
  store i64 %77, ptr %73, align 8, !tbaa !20
  br label %78

78:                                               ; preds = %76, %74, %67, %61, %53, %51, %49, %39
  %79 = add nuw nsw i64 %21, 1
  br label %20, !llvm.loop !389

80:                                               ; preds = %20
  %81 = ptrtoint ptr %17 to i64
  tail call void @rt_list_add(ptr noundef %3, i64 noundef %81)
  %82 = add nuw nsw i32 %6, 1
  br label %5, !llvm.loop !390
}

; Function Attrs: nounwind
declare ptr @mkdtemp(ptr noundef) local_unnamed_addr #34

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @refused(ptr noundef captures(address) initializes((72, 73)) %0, i32 noundef range(i32 400, 502) %1) unnamed_addr #42 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %3, align 8, !tbaa !304
  %4 = zext nneg i32 %1 to i64
  %5 = tail call fastcc ptr @reason(i64 noundef %4)
  tail call fastcc void @answer(ptr noundef %0, i64 noundef %4, ptr noundef nonnull %5, ptr noundef null)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef i1 @read_pairs(ptr noundef readonly captures(address) %0, i64 noundef %1, ptr noundef captures(none) %2) unnamed_addr #42 {
  br label %4

4:                                                ; preds = %49, %3
  %5 = phi i64 [ 0, %3 ], [ %51, %49 ]
  %6 = icmp uge i64 %5, %1
  br i1 %6, label %52, label %7

7:                                                ; preds = %4, %15
  %8 = phi i64 [ %16, %15 ], [ 0, %4 ]
  %9 = add nuw i64 %8, %5
  %10 = icmp ult i64 %9, %1
  br i1 %10, label %11, label %17

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 %9
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 38
  br i1 %14, label %17, label %15

15:                                               ; preds = %11
  %16 = add nuw i64 %8, 1
  br label %7, !llvm.loop !391

17:                                               ; preds = %7, %11
  %18 = getelementptr i8, ptr %0, i64 %5
  br label %19

19:                                               ; preds = %26, %17
  %20 = phi i64 [ 0, %17 ], [ %27, %26 ]
  %21 = icmp eq i64 %20, %8
  br i1 %21, label %28, label %22

22:                                               ; preds = %19
  %23 = getelementptr i8, ptr %18, i64 %20
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = icmp eq i8 %24, 61
  br i1 %25, label %28, label %26

26:                                               ; preds = %22
  %27 = add i64 %20, 1
  br label %19, !llvm.loop !392

28:                                               ; preds = %19, %22
  %29 = phi i64 [ %8, %19 ], [ %20, %22 ]
  %30 = icmp ult i64 %20, %8
  %31 = tail call fastcc ptr @decoded(ptr noundef %18, i64 noundef %29, i1 noundef true)
  br i1 %30, label %32, label %38

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %35 = xor i64 %29, -1
  %36 = add i64 %8, %35
  %37 = tail call fastcc ptr @decoded(ptr noundef nonnull %34, i64 noundef %36, i1 noundef true)
  br label %38

38:                                               ; preds = %28, %32
  %39 = phi ptr [ %37, %32 ], [ @.str.9, %28 ]
  %40 = icmp ne ptr %31, null
  %41 = icmp ne ptr %39, null
  %42 = select i1 %40, i1 %41, i1 false
  br i1 %42, label %43, label %52

43:                                               ; preds = %38
  %44 = icmp eq i64 %8, 0
  br i1 %44, label %49, label %45

45:                                               ; preds = %43
  %46 = ptrtoint ptr %31 to i64
  %47 = ptrtoint ptr %39 to i64
  %48 = tail call ptr @rt_map_place(ptr noundef %2, i64 noundef %46)
  store i64 %47, ptr %48, align 8, !tbaa !20
  br label %49

49:                                               ; preds = %45, %43
  %50 = add i64 %5, 1
  %51 = add i64 %50, %8
  br label %4, !llvm.loop !393

52:                                               ; preds = %38, %4
  ret i1 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoull(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #21

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @header_part(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #42 {
  %3 = tail call ptr @rt_lower(ptr noundef %0)
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #71
  br label %5

5:                                                ; preds = %19, %2
  %6 = phi ptr [ %3, %2 ], [ %12, %19 ]
  %7 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %6, i32 noundef 59) #71
  %8 = icmp eq ptr %7, null
  br i1 %8, label %37, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %11 = tail call i64 @strspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.10) #71
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %13 = tail call i32 @strncmp(ptr noundef nonnull %12, ptr noundef nonnull %1, i64 noundef %4) #71
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %19

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 %4
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 61
  br i1 %18, label %20, label %19

19:                                               ; preds = %15, %9
  br label %5, !llvm.loop !394

20:                                               ; preds = %15
  %21 = ptrtoint ptr %12 to i64
  %22 = ptrtoint ptr %3 to i64
  %23 = sub i64 %21, %22
  %24 = getelementptr inbounds i8, ptr %0, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %4
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 1
  %27 = load i8, ptr %26, align 1, !tbaa !19
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %29, label %33

29:                                               ; preds = %20
  %30 = getelementptr inbounds nuw i8, ptr %25, i64 2
  %31 = tail call i64 @strcspn(ptr noundef nonnull %30, ptr noundef nonnull @.str.2) #71
  %32 = tail call fastcc ptr @copy_part(ptr noundef nonnull %30, i64 noundef %31)
  br label %37

33:                                               ; preds = %20
  %34 = tail call i64 @strcspn(ptr noundef nonnull %26, ptr noundef nonnull @.str.379) #71
  %35 = tail call fastcc ptr @copy_part(ptr noundef nonnull %26, i64 noundef %34)
  %36 = tail call ptr @rt_trim(ptr noundef %35)
  br label %37

37:                                               ; preds = %5, %29, %33
  %38 = phi ptr [ %36, %33 ], [ %32, %29 ], [ null, %5 ]
  ret ptr %38
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @keep_upload(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4) unnamed_addr #42 {
  %6 = alloca [1136 x i8], align 1
  %7 = load i8, ptr @upload_folder, align 4, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %9, label %16

9:                                                ; preds = %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) @upload_folder, ptr noundef nonnull align 1 dereferenceable(16) @.str.386, i64 16, i1 false) #52
  %10 = tail call ptr @mkdtemp(ptr noundef nonnull @upload_folder) #52
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  store i8 0, ptr @upload_folder, align 4, !tbaa !19
  br label %63

13:                                               ; preds = %9
  %14 = load i8, ptr @upload_folder, align 4, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %63, label %16

16:                                               ; preds = %13, %5
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %17 = load i64, ptr @keep_upload.count, align 8, !tbaa !20
  %18 = add i64 %17, 1
  store i64 %18, ptr @keep_upload.count, align 8, !tbaa !20
  %19 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 1136, ptr noundef nonnull @.str.387, ptr noundef nonnull @upload_folder, i64 noundef %18)
  %20 = call noalias noundef ptr @fopen(ptr noundef nonnull readonly %6, ptr noundef nonnull @.str.30)
  %21 = icmp eq ptr %20, null
  br i1 %21, label %28, label %22

22:                                               ; preds = %16
  %23 = tail call i64 @fwrite(ptr noundef %3, i64 noundef 1, i64 noundef %4, ptr noundef nonnull %20)
  %24 = icmp eq i64 %23, %4
  %25 = tail call i32 @fclose(ptr noundef nonnull %20)
  %26 = icmp eq i32 %25, 0
  %27 = and i1 %24, %26
  br label %28

28:                                               ; preds = %16, %22
  %29 = phi i1 [ %27, %22 ], [ false, %16 ]
  %30 = load i32, ptr @upload_count, align 4, !tbaa !6
  %31 = load i32, ptr @upload_room, align 4, !tbaa !6
  %32 = icmp eq i32 %30, %31
  %33 = load ptr, ptr @upload_files, align 8, !tbaa !178
  br i1 %32, label %34, label %42

34:                                               ; preds = %28
  %35 = shl nsw i32 %30, 1
  %36 = add nsw i32 %35, 8
  store i32 %36, ptr @upload_room, align 4, !tbaa !6
  %37 = sext i32 %36 to i64
  %38 = shl nsw i64 %37, 3
  %39 = tail call ptr @realloc(ptr noundef %33, i64 noundef %38) #74
  store ptr %39, ptr @upload_files, align 8, !tbaa !178
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %42

41:                                               ; preds = %34
  tail call fastcc void @out_of_memory() #67
  unreachable

42:                                               ; preds = %34, %28
  %43 = phi ptr [ %39, %34 ], [ %33, %28 ]
  %44 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %6) #71
  %45 = add i64 %44, 1
  %46 = tail call noalias ptr @malloc(i64 noundef %45) #73
  %47 = sext i32 %30 to i64
  %48 = getelementptr inbounds ptr, ptr %43, i64 %47
  store ptr %46, ptr %48, align 8, !tbaa !15
  %49 = icmp eq ptr %46, null
  br i1 %49, label %50, label %51

50:                                               ; preds = %42
  tail call fastcc void @out_of_memory() #67
  unreachable

51:                                               ; preds = %42
  %52 = add nsw i32 %30, 1
  store i32 %52, ptr @upload_count, align 4, !tbaa !6
  %53 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) %6) #52
  br i1 %29, label %54, label %61

54:                                               ; preds = %51
  %55 = tail call fastcc ptr @rt_alloc(i64 noundef 40, i1 noundef true)
  %56 = call ptr @rt_copy(ptr noundef nonnull %6)
  store ptr %0, ptr %55, align 8, !tbaa !15
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %1, ptr %57, align 8, !tbaa !15
  %58 = getelementptr inbounds nuw i8, ptr %55, i64 16
  store ptr %2, ptr %58, align 8, !tbaa !15
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 24
  store i64 %4, ptr %59, align 8, !tbaa !20
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 32
  store ptr %56, ptr %60, align 8, !tbaa !15
  br label %61

61:                                               ; preds = %51, %54
  %62 = phi ptr [ %55, %54 ], [ null, %51 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  br label %63

63:                                               ; preds = %12, %13, %61
  %64 = phi ptr [ %62, %61 ], [ null, %13 ], [ null, %12 ]
  ret ptr %64
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @decoded(ptr noundef readonly captures(address) %0, i64 noundef %1, i1 noundef %2) unnamed_addr #42 {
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
  br label %18, !llvm.loop !395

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
  br label %7, !llvm.loop !396

53:                                               ; preds = %7
  store i8 0, ptr %9, align 1, !tbaa !19
  br label %54

54:                                               ; preds = %44, %22, %35, %53
  %55 = phi ptr [ %5, %53 ], [ null, %22 ], [ null, %35 ], [ null, %44 ]
  ret ptr %55
}

; Function Attrs: minsize nofree norecurse nounwind memory(argmem: read) uwtable
define internal fastcc noundef ptr @find_bytes(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) unnamed_addr #58 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #71
  br label %5

5:                                                ; preds = %17, %3
  %6 = phi i64 [ 0, %3 ], [ %18, %17 ]
  %7 = add i64 %6, %4
  %8 = icmp ugt i64 %7, %1
  br i1 %8, label %19, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %11 = load i8, ptr %10, align 1, !tbaa !19
  %12 = load i8, ptr %2, align 1, !tbaa !19
  %13 = icmp eq i8 %11, %12
  br i1 %13, label %14, label %17

14:                                               ; preds = %9
  %15 = tail call i32 @bcmp(ptr nonnull %10, ptr nonnull %2, i64 %4)
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %19, label %17

17:                                               ; preds = %9, %14
  %18 = add i64 %6, 1
  br label %5, !llvm.loop !397

19:                                               ; preds = %14, %5
  %20 = phi ptr [ null, %5 ], [ %10, %14 ]
  ret ptr %20
}

declare i64 @send(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #36

; Function Attrs: minsize nounwind uwtable
define internal fastcc i1 @tls_waits(ptr noundef captures(none) initializes((89, 90)) %0, i32 noundef range(i32 2, 1) %1) unnamed_addr #42 {
  %3 = load ptr, ptr @tls_SSL_get_error, align 8, !tbaa !24
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %5 = load ptr, ptr %4, align 8, !tbaa !342
  %6 = tail call i32 %3(ptr noundef %5, i32 noundef %1) #52
  %7 = icmp eq i32 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 89
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !346
  %10 = and i32 %6, -2
  %11 = icmp eq i32 %10, 2
  ret i1 %11
}

; Function Attrs: minsize mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i1 @would_wait() unnamed_addr #59 {
  %1 = tail call ptr @__errno_location() #72
  %2 = load i32, ptr %1, align 4, !tbaa !6
  %3 = icmp eq i32 %2, 11
  %4 = icmp eq i32 %2, 4
  %5 = or i1 %3, %4
  ret i1 %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer_data(ptr noundef captures(address) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(address_is_null) %4) unnamed_addr #42 {
  %6 = alloca [128 x i8], align 1
  %7 = alloca [300 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #52
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = trunc i64 %1 to i32
  %10 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.389, i32 noundef %9)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  %11 = tail call fastcc ptr @reason(i64 noundef %1)
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %11)
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.131)
  %12 = icmp eq ptr %4, null
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 24
  br i1 %12, label %19, label %14

14:                                               ; preds = %5, %28
  %15 = phi i64 [ %17, %28 ], [ -1, %5 ]
  %16 = add nsw i64 %15, 1
  %17 = tail call i64 @rt_map_next(ptr noundef nonnull %4, i64 noundef %16)
  %18 = icmp sgt i64 %17, -1
  br i1 %18, label %20, label %19

19:                                               ; preds = %14, %5
  switch i64 %1, label %64 [
    i64 304, label %68
    i64 204, label %68
  ]

20:                                               ; preds = %14
  %21 = load ptr, ptr %13, align 8, !tbaa !116
  %22 = getelementptr inbounds nuw %struct.Entry, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !119
  %24 = inttoptr i64 %23 to ptr
  %25 = tail call ptr @rt_lower(ptr noundef %24)
  %26 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(15) @.str.363) #71
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %29

28:                                               ; preds = %59, %20, %29, %32
  br label %14, !llvm.loop !398

29:                                               ; preds = %20
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.376) #71
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %28, label %32

32:                                               ; preds = %29
  %33 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(18) @.str.362) #71
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %28, label %35

35:                                               ; preds = %32
  %36 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.326) #71
  %37 = icmp eq i32 %36, 0
  %38 = load ptr, ptr %13, align 8, !tbaa !116
  %39 = getelementptr inbounds nuw %struct.Entry, ptr %38, i64 %17
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !128
  %42 = inttoptr i64 %41 to ptr
  br label %43

43:                                               ; preds = %59, %35
  %44 = phi ptr [ %42, %35 ], [ %63, %59 ]
  br i1 %37, label %45, label %47

45:                                               ; preds = %43
  %46 = tail call i64 @strcspn(ptr noundef %44, ptr noundef nonnull @.str.6) #71
  br label %49

47:                                               ; preds = %43
  %48 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %44) #71
  br label %49

49:                                               ; preds = %47, %45
  %50 = phi i64 [ %46, %45 ], [ %48, %47 ]
  %51 = load ptr, ptr %13, align 8, !tbaa !116
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %17
  %53 = load i64, ptr %52, align 8, !tbaa !119
  %54 = inttoptr i64 %53 to ptr
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %54)
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.5)
  tail call fastcc void @put(ptr noundef nonnull %8, ptr noundef %44, i64 noundef %50)
  %55 = load i8, ptr @through_https, align 4, !range !236
  %56 = trunc nuw i8 %55 to i1
  %57 = select i1 %37, i1 %56, i1 false
  br i1 %57, label %58, label %59

58:                                               ; preds = %49
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.390)
  br label %59

59:                                               ; preds = %58, %49
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.131)
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %50
  %61 = load i8, ptr %60, align 1, !tbaa !19
  %62 = icmp eq i8 %61, 0
  %63 = getelementptr i8, ptr %60, i64 1
  br i1 %62, label %28, label %43

64:                                               ; preds = %19
  br i1 %12, label %67, label %65

65:                                               ; preds = %64
  %66 = tail call fastcc i1 @has_header(ptr noundef nonnull %4, ptr noundef nonnull @.str.99)
  br i1 %66, label %68, label %67

67:                                               ; preds = %65, %64
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.391)
  br label %68

68:                                               ; preds = %19, %19, %67, %65
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.392)
  %69 = load ptr, ptr @asking, align 8, !tbaa !299
  %70 = icmp eq ptr %0, %69
  br i1 %70, label %71, label %84

71:                                               ; preds = %68
  %72 = tail call fastcc ptr @allowed_origin()
  %73 = icmp eq ptr %72, null
  br i1 %73, label %84, label %74

74:                                               ; preds = %71
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.393)
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %72)
  %75 = load i8, ptr %72, align 1
  %76 = icmp eq i8 %75, 42
  br i1 %76, label %77, label %82

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %79 = load i8, ptr %78, align 1
  %80 = icmp eq i8 %79, 0
  %81 = select i1 %80, ptr @.str.131, ptr @.str.394
  br label %82

82:                                               ; preds = %74, %77
  %83 = phi ptr [ @.str.394, %74 ], [ %81, %77 ]
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %83)
  br label %84

84:                                               ; preds = %68, %82, %71
  %85 = load i8, ptr @logs_requests, align 4, !tbaa !32, !range !236, !noundef !237
  %86 = trunc nuw i8 %85 to i1
  br i1 %86, label %87, label %104

87:                                               ; preds = %84
  %88 = load ptr, ptr @asking, align 8, !tbaa !299
  %89 = icmp eq ptr %0, %88
  %90 = load i8, ptr @asked_method, align 4
  %91 = icmp ne i8 %90, 0
  %92 = select i1 %89, i1 %91, i1 false
  %93 = icmp sgt i64 %1, 199
  %94 = and i1 %93, %92
  br i1 %94, label %95, label %104

95:                                               ; preds = %87
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #52
  %96 = tail call fastcc i64 @milliseconds()
  %97 = load i64, ptr @asked_at, align 8, !tbaa !20
  %98 = sub i64 %96, %97
  %99 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.395, ptr noundef nonnull @asked_method, ptr noundef nonnull @asked_path, i32 noundef %9, i64 noundef %98)
  %100 = load ptr, ptr @stdout, align 8, !tbaa !17
  %101 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %100)
  %102 = load ptr, ptr @stdout, align 8, !tbaa !17
  %103 = tail call i32 @fflush(ptr noundef %102)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #52
  br label %104

104:                                              ; preds = %95, %87, %84
  switch i64 %1, label %105 [
    i64 304, label %107
    i64 204, label %107
  ]

105:                                              ; preds = %104
  %106 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.396, i64 noundef %3)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  br label %107

107:                                              ; preds = %104, %104, %105
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %109 = load i8, ptr %108, align 8, !tbaa !304, !range !236, !noundef !237
  %110 = trunc nuw i8 %109 to i1
  %111 = select i1 %110, ptr @.str.397, ptr @.str.131
  tail call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %111)
  switch i64 %1, label %112 [
    i64 304, label %119
    i64 204, label %119
  ]

112:                                              ; preds = %107
  %113 = load ptr, ptr @asking, align 8, !tbaa !299
  %114 = icmp eq ptr %0, %113
  %115 = load i8, ptr @asking_head, align 4, !range !236
  %116 = trunc nuw i8 %115 to i1
  %117 = select i1 %114, i1 %116, i1 false
  br i1 %117, label %119, label %118

118:                                              ; preds = %112
  tail call fastcc void @put(ptr noundef nonnull %8, ptr noundef %2, i64 noundef %3)
  br label %119

119:                                              ; preds = %107, %107, %112, %118
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #52
  ret void
}

declare i64 @recv(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #36

declare i32 @accept(i32 noundef, ptr, ptr noundef) local_unnamed_addr #36

; Function Attrs: nounwind
declare i32 @clock_gettime(i32 noundef, ptr noundef) local_unnamed_addr #34

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #60

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #61

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #62

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #63

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.bswap.i16(i16) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #62

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #62

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #64

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #62

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v16i64(<16 x i64>) #61

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>) #61

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #61

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare ptr @llvm.load.relative.i64(ptr, i64) #65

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
attributes #42 = { minsize nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { cold minsize noinline noreturn nounwind optsize uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #46 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #47 = { minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #48 = { minsize nofree nounwind uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #49 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #50 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #51 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #52 = { nounwind }
attributes #53 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #54 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #55 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #56 = { noreturn "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #57 = { minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #58 = { minsize nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #59 = { minsize mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #60 = { nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #61 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #62 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #63 = { nofree nounwind }
attributes #64 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #65 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #66 = { nounwind returns_twice }
attributes #67 = { cold noreturn }
attributes #68 = { noreturn nounwind }
attributes #69 = { cold }
attributes #70 = { cold noreturn nounwind }
attributes #71 = { nounwind willreturn memory(read) }
attributes #72 = { nounwind willreturn memory(none) }
attributes #73 = { nounwind allocsize(0) }
attributes #74 = { nounwind allocsize(1) }
attributes #75 = { nounwind allocsize(0,1) }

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
!204 = !{!205, !205, i64 0}
!205 = !{!"p1 _ZTS5Shape", !12, i64 0}
!206 = distinct !{!206, !31}
!207 = !{!208, !208, i64 0}
!208 = !{!"p1 _ZTS5Field", !12, i64 0}
!209 = distinct !{!209, !31}
!210 = !{!211, !16, i64 0}
!211 = !{!"Field", !16, i64 0, !16, i64 8, !33, i64 16}
!212 = !{!211, !16, i64 8}
!213 = !{!211, !33, i64 16}
!214 = distinct !{!214, !31}
!215 = !{!216, !16, i64 0}
!216 = !{!"Buffer", !16, i64 0, !21, i64 8, !21, i64 16}
!217 = distinct !{!217, !31}
!218 = distinct !{!218, !31}
!219 = distinct !{!219, !31}
!220 = !{!221, !21, i64 8}
!221 = !{!"Shape", !16, i64 0, !21, i64 8, !208, i64 16}
!222 = !{!221, !208, i64 16}
!223 = distinct !{!223, !31}
!224 = !{!216, !21, i64 8}
!225 = !{!226, !16, i64 0}
!226 = !{!"Reader", !16, i64 0, !16, i64 8, !16, i64 16, !7, i64 24, !7, i64 28}
!227 = !{!226, !16, i64 8}
!228 = !{!226, !16, i64 16}
!229 = !{!226, !7, i64 24}
!230 = !{!226, !7, i64 28}
!231 = distinct !{!231, !31}
!232 = distinct !{!232, !31}
!233 = !{!221, !16, i64 0}
!234 = distinct !{!234, !31}
!235 = distinct !{!235, !31}
!236 = !{i8 0, i8 2}
!237 = !{}
!238 = distinct !{!238, !31}
!239 = distinct !{!239, !31}
!240 = distinct !{!240, !31}
!241 = !{!242, !242, i64 0}
!242 = !{!"p1 _ZTS5Table", !12, i64 0}
!243 = !{!244, !245, i64 48}
!244 = !{!"Table", !242, i64 0, !16, i64 8, !12, i64 16, !205, i64 24, !21, i64 32, !16, i64 40, !245, i64 48}
!245 = !{!"p1 _ZTS4Link", !12, i64 0}
!246 = !{!244, !16, i64 8}
!247 = distinct !{!247, !31}
!248 = !{!244, !205, i64 24}
!249 = !{!245, !245, i64 0}
!250 = !{!251, !12, i64 0}
!251 = !{!"Link", !12, i64 0, !7, i64 8}
!252 = !{!244, !16, i64 40}
!253 = !{!244, !21, i64 32}
!254 = distinct !{!254, !31}
!255 = distinct !{!255, !31}
!256 = distinct !{!256, !31}
!257 = distinct !{!257, !31}
!258 = !{!244, !12, i64 16}
!259 = distinct !{!259, !31}
!260 = distinct !{!260, !31}
!261 = distinct !{!261, !31}
!262 = distinct !{!262, !31}
!263 = distinct !{!263, !31}
!264 = distinct !{!264, !31}
!265 = distinct !{!265, !31}
!266 = distinct !{!266, !31}
!267 = distinct !{!267, !31}
!268 = distinct !{!268, !31}
!269 = distinct !{!269, !31}
!270 = distinct !{!270, !31}
!271 = distinct !{!271, !31}
!272 = distinct !{!272, !31}
!273 = distinct !{!273, !31}
!274 = distinct !{!274, !31}
!275 = distinct !{!275, !31}
!276 = distinct !{!276, !31}
!277 = distinct !{!277, !31}
!278 = !{!251, !7, i64 8}
!279 = distinct !{!279, !31}
!280 = distinct !{!280, !31}
!281 = distinct !{!281, !31}
!282 = !{!283, !16, i64 8}
!283 = !{!"Response", !21, i64 0, !16, i64 8, !284, i64 16, !16, i64 24}
!284 = !{!"p1 _ZTS3Map", !12, i64 0}
!285 = !{!283, !16, i64 24}
!286 = !{!283, !284, i64 16}
!287 = !{!283, !21, i64 0}
!288 = distinct !{!288, !31}
!289 = distinct !{!289, !31}
!290 = distinct !{!290, !31}
!291 = distinct !{!291, !31}
!292 = distinct !{!292, !31}
!293 = distinct !{!293, !31}
!294 = !{!216, !21, i64 16}
!295 = !{!296, !296, i64 0}
!296 = !{!"p1 _ZTS3Job", !12, i64 0}
!297 = distinct !{!297, !31}
!298 = distinct !{!298, !31}
!299 = !{!300, !300, i64 0}
!300 = !{!"p1 _ZTS10Connection", !12, i64 0}
!301 = !{!302, !21, i64 40}
!302 = !{!"Connection", !7, i64 0, !216, i64 8, !216, i64 32, !21, i64 56, !21, i64 64, !33, i64 72, !12, i64 80, !33, i64 88, !33, i64 89}
!303 = !{!302, !21, i64 16}
!304 = !{!302, !33, i64 72}
!305 = !{!302, !16, i64 8}
!306 = !{!307, !16, i64 0}
!307 = !{!"Request", !16, i64 0, !16, i64 8, !16, i64 16, !284, i64 24, !284, i64 32, !284, i64 40, !21, i64 48, !284, i64 56, !284, i64 64, !308, i64 72}
!308 = !{!"p1 _ZTS4List", !12, i64 0}
!309 = !{!307, !16, i64 16}
!310 = !{!307, !284, i64 24}
!311 = !{!307, !284, i64 32}
!312 = !{!307, !284, i64 40}
!313 = !{!307, !284, i64 56}
!314 = !{!307, !284, i64 64}
!315 = !{!307, !308, i64 72}
!316 = distinct !{!316, !31}
!317 = !{!307, !16, i64 8}
!318 = distinct !{!318, !31}
!319 = distinct !{!319, !31}
!320 = distinct !{!320, !31}
!321 = distinct !{!321, !31}
!322 = distinct !{!322, !31}
!323 = distinct !{!323, !31}
!324 = distinct !{!324, !31}
!325 = distinct !{!325, !31}
!326 = !{!307, !21, i64 48}
!327 = distinct !{!327, !31}
!328 = distinct !{!328, !31}
!329 = distinct !{!329, !31}
!330 = !{!331, !21, i64 16}
!331 = !{!"Job", !16, i64 0, !21, i64 8, !21, i64 16}
!332 = distinct !{!332, !31}
!333 = !{!331, !21, i64 8}
!334 = !{!284, !284, i64 0}
!335 = !{!308, !308, i64 0}
!336 = !{!331, !16, i64 0}
!337 = !{!338, !7, i64 0}
!338 = !{!"pollfd", !7, i64 0, !29, i64 4, !29, i64 6}
!339 = !{!338, !29, i64 4}
!340 = !{!302, !21, i64 64}
!341 = distinct !{!341, !31}
!342 = !{!302, !12, i64 80}
!343 = !{!302, !7, i64 0}
!344 = !{!302, !16, i64 32}
!345 = !{i64 0, i64 4, !6, i64 8, i64 8, !15, i64 16, i64 8, !20, i64 24, i64 8, !20, i64 32, i64 8, !15, i64 40, i64 8, !20, i64 48, i64 8, !20, i64 56, i64 8, !20, i64 64, i64 8, !20, i64 72, i64 1, !32, i64 80, i64 8, !24, i64 88, i64 1, !32, i64 89, i64 1, !32}
!346 = !{!302, !33, i64 89}
!347 = distinct !{!347, !31}
!348 = !{!338, !29, i64 6}
!349 = distinct !{!349, !31}
!350 = !{!302, !33, i64 88}
!351 = distinct !{!351, !31}
!352 = distinct !{!352, !31}
!353 = !{!302, !21, i64 56}
!354 = distinct !{!354, !31}
!355 = distinct !{!355, !31}
!356 = distinct !{!356, !31}
!357 = !{!167, !21, i64 48}
!358 = !{!167, !21, i64 88}
!359 = distinct !{!359, !31}
!360 = distinct !{!360, !31}
!361 = distinct !{!361, !31}
!362 = distinct !{!362, !31}
!363 = !{!35, !21, i64 16}
!364 = distinct !{!364, !31}
!365 = !{!35, !21, i64 24}
!366 = distinct !{!366, !31, !49, !50}
!367 = distinct !{!367, !31, !49, !50}
!368 = distinct !{!368, !31, !50, !49}
!369 = !{!35, !21, i64 32}
!370 = distinct !{!370, !31}
!371 = !{!35, !33, i64 40}
!372 = distinct !{!372, !31}
!373 = !{!35, !21, i64 8}
!374 = distinct !{!374, !31}
!375 = distinct !{!375, !31}
!376 = distinct !{!376, !31}
!377 = distinct !{!377, !31}
!378 = distinct !{!378, !31}
!379 = distinct !{!379, !31}
!380 = distinct !{!380, !31}
!381 = distinct !{!381, !31}
!382 = distinct !{!382, !31}
!383 = distinct !{!383, !31}
!384 = distinct !{!384, !31}
!385 = distinct !{!385, !31}
!386 = distinct !{!386, !31}
!387 = distinct !{!387, !31}
!388 = distinct !{!388, !31}
!389 = distinct !{!389, !31}
!390 = distinct !{!390, !31}
!391 = distinct !{!391, !31}
!392 = distinct !{!392, !31}
!393 = distinct !{!393, !31}
!394 = distinct !{!394, !31}
!395 = distinct !{!395, !31}
!396 = distinct !{!396, !31}
!397 = distinct !{!397, !31}
!398 = distinct !{!398, !31}

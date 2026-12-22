; translated from runtime.c 113143057
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-apple-macosx13.0.0-unknown"

%struct.pollfd = type { i32, i16, i16 }
%struct.Connection = type { i32, %struct.Buffer, %struct.Buffer, i64, i64, i8, ptr, i8, i8 }
%struct.Buffer = type { ptr, i64, i64 }
%struct.Try = type { ptr, [37 x i32] }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.Entry = type { i64, i64, i64 }
%struct.stat = type { i32, i16, i16, i64, i32, i32, i32, %struct.timespec, %struct.timespec, %struct.timespec, %struct.timespec, i64, i64, i32, i32, i32, i32, [2 x i64] }
%struct.timespec = type { i64, i64 }
%struct._opaque_pthread_attr_t = type { i64, [56 x i8] }
%struct.Launch = type { ptr, i32, ptr, i32 }
%struct.tm = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i64, ptr }
%struct.Sha = type { [8 x i32], [64 x i8], i64, i64 }
%struct.Shape = type { ptr, i64, ptr }
%struct.Field = type { ptr, ptr, i8 }
%struct.Reader = type { ptr, ptr, ptr, i32, i32 }
%struct.sockaddr_in = type { i8, i8, i16, %struct.in_addr, [8 x i8] }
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
@__stdoutp = external local_unnamed_addr global ptr, align 8
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
@__stderrp = external local_unnamed_addr global ptr, align 8
@.str.5 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.6 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.7 = private unnamed_addr constant [24 x i8] c"the number is too large\00", align 1
@.str.8 = private unnamed_addr constant [22 x i8] c"cannot divide by zero\00", align 1
@root_count = internal unnamed_addr global i64 0, align 8
@roots = internal unnamed_addr global [4096 x ptr] zeroinitializer, align 16
@.str.9 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.10 = private unnamed_addr constant [3 x i8] c" \09\00", align 1
@.str.11 = private unnamed_addr constant [24 x i8] c"\22 is not a whole number\00", align 1
@.str.12 = private unnamed_addr constant [18 x i8] c"\22 is not a number\00", align 1
@.str.13 = private unnamed_addr constant [58 x i8] c"this list is empty, so it has no smallest or largest item\00", align 1
@.str.14 = private unnamed_addr constant [41 x i8] c"this list is empty, so it has no average\00", align 1
@.str.15 = private unnamed_addr constant [32 x i8] c"the step of a range cannot be 0\00", align 1
@rt_characters.single = internal global [128 x [2 x i8]] zeroinitializer, align 16
@.str.16 = private unnamed_addr constant [34 x i8] c"split needs some text to split at\00", align 1
@.str.17 = private unnamed_addr constant [33 x i8] c"wrap needs a width of at least 1\00", align 1
@.str.18 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.19 = private unnamed_addr constant [17 x i8] c"there is no key \00", align 1
@.str.20 = private unnamed_addr constant [70 x i8] c" in this map; .get(key, other) gives another value when it is missing\00", align 1
@model_shapes = internal unnamed_addr global ptr null, align 8
@.str.21 = private unnamed_addr constant [28 x i8] c"the program ended with exit\00", align 1
@.str.22 = private unnamed_addr constant [43 x i8] c"the input ended before an answer was given\00", align 1
@.str.23 = private unnamed_addr constant [28 x i8] c"Please enter a whole number\00", align 1
@.str.24 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.25 = private unnamed_addr constant [13 x i8] c"cannot read \00", align 1
@.str.26 = private unnamed_addr constant [4 x i8] c"\EF\BB\BF\00", align 1
@.str.27 = private unnamed_addr constant [20 x i8] c" is not a text file\00", align 1
@.str.28 = private unnamed_addr constant [51 x i8] c" has a row with more values than there are columns\00", align 1
@.str.29 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.30 = private unnamed_addr constant [14 x i8] c"cannot write \00", align 1
@.str.31 = private unnamed_addr constant [39 x i8] c"a byte is a number from 0 to 255, not \00", align 1
@.str.32 = private unnamed_addr constant [14 x i8] c" at position \00", align 1
@argument_count = internal unnamed_addr global i32 0, align 4
@argument_values = internal unnamed_addr global ptr null, align 8
@stack_base = internal unnamed_addr global ptr null, align 8
@test_pipe = internal global [2 x i32] zeroinitializer, align 4
@.str.33 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.34 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.35 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.36 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.37 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.38 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.39 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.40 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@set_default = internal unnamed_addr global ptr null, align 8
@shapes = internal unnamed_addr global ptr null, align 8
@shape_count = internal unnamed_addr global i64 0, align 8
@.str.41 = private unnamed_addr constant [12 x i8] c"postgres://\00", align 1
@.str.42 = private unnamed_addr constant [14 x i8] c"postgresql://\00", align 1
@.str.43 = private unnamed_addr constant [9 x i8] c":memory:\00", align 1
@tables = internal unnamed_addr global ptr null, align 8
@sql_open_v2 = internal unnamed_addr global ptr null, align 8
@.str.44 = private unnamed_addr constant [26 x i8] c"cannot open the database \00", align 1
@sql_errmsg = internal unnamed_addr global ptr null, align 8
@sql_busy_timeout = internal unnamed_addr global ptr null, align 8
@.str.45 = private unnamed_addr constant [28 x i8] c"CREATE TABLE IF NOT EXISTS \00", align 1
@.str.46 = private unnamed_addr constant [3 x i8] c"id\00", align 1
@.str.47 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.48 = private unnamed_addr constant [3 x i8] c" (\00", align 1
@.str.49 = private unnamed_addr constant [35 x i8] c" INTEGER PRIMARY KEY AUTOINCREMENT\00", align 1
@.str.50 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.51 = private unnamed_addr constant [19 x i8] c"PRAGMA table_info(\00", align 1
@.str.52 = private unnamed_addr constant [24 x i8] c"cannot read the table: \00", align 1
@sql_column_text = internal unnamed_addr global ptr null, align 8
@.str.53 = private unnamed_addr constant [13 x i8] c"ALTER TABLE \00", align 1
@.str.54 = private unnamed_addr constant [13 x i8] c" ADD COLUMN \00", align 1
@.str.55 = private unnamed_addr constant [8 x i8] c"SELECT \00", align 1
@.str.56 = private unnamed_addr constant [7 x i8] c" FROM \00", align 1
@.str.57 = private unnamed_addr constant [10 x i8] c"order by \00", align 1
@.str.58 = private unnamed_addr constant [7 x i8] c"limit \00", align 1
@.str.59 = private unnamed_addr constant [9 x i8] c" WHERE (\00", align 1
@.str.60 = private unnamed_addr constant [13 x i8] c" ORDER BY id\00", align 1
@.str.61 = private unnamed_addr constant [32 x i8] c"this condition is not correct: \00", align 1
@sql_bind_parameter_count = internal unnamed_addr global ptr null, align 8
@sql_finalize = internal unnamed_addr global ptr null, align 8
@.str.62 = private unnamed_addr constant [56 x i8] c"this condition has %d question marks, but got %d values\00", align 1
@.str.63 = private unnamed_addr constant [13 x i8] c"INSERT INTO \00", align 1
@.str.64 = private unnamed_addr constant [4 x i8] c", ?\00", align 1
@.str.65 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.str.66 = private unnamed_addr constant [11 x i8] c") VALUES (\00", align 1
@.str.67 = private unnamed_addr constant [16 x i8] c" DEFAULT VALUES\00", align 1
@.str.68 = private unnamed_addr constant [26 x i8] c"cannot add to the table: \00", align 1
@sql_last_insert_rowid = internal unnamed_addr global ptr null, align 8
@.str.69 = private unnamed_addr constant [8 x i8] c"UPDATE \00", align 1
@.str.70 = private unnamed_addr constant [6 x i8] c" SET \00", align 1
@.str.71 = private unnamed_addr constant [5 x i8] c" = ?\00", align 1
@.str.72 = private unnamed_addr constant [14 x i8] c" WHERE id = ?\00", align 1
@.str.73 = private unnamed_addr constant [27 x i8] c"cannot save to the table: \00", align 1
@sql_bind_int64 = internal unnamed_addr global ptr null, align 8
@sql_changes = internal unnamed_addr global ptr null, align 8
@.str.74 = private unnamed_addr constant [13 x i8] c"DELETE FROM \00", align 1
@.str.75 = private unnamed_addr constant [15 x i8] c" WHERE id = $1\00", align 1
@.str.76 = private unnamed_addr constant [26 x i8] c"cannot change the table: \00", align 1
@.str.77 = private unnamed_addr constant [22 x i8] c"SELECT COUNT(*) FROM \00", align 1
@pg_PQgetvalue = internal unnamed_addr global ptr null, align 8
@pg_PQclear = internal unnamed_addr global ptr null, align 8
@sql_column_int64 = internal unnamed_addr global ptr null, align 8
@.str.78 = private unnamed_addr constant [15 x i8] c"SAVEPOINT kurz\00", align 1
@.str.79 = private unnamed_addr constant [13 x i8] c"RELEASE kurz\00", align 1
@.str.80 = private unnamed_addr constant [31 x i8] c"ROLLBACK TO kurz; RELEASE kurz\00", align 1
@.str.81 = private unnamed_addr constant [9 x i8] c"https://\00", align 1
@.str.82 = private unnamed_addr constant [8 x i8] c"http://\00", align 1
@.str.83 = private unnamed_addr constant [7 x i8] c" \22\\\09\0D\0A\00", align 1
@.str.84 = private unnamed_addr constant [63 x i8] c"\22 is not a web address; it must start with https:// or http://\00", align 1
@.str.85 = private unnamed_addr constant [42 x i8] c"this is not a method, such as GET or POST\00", align 1
@.str.86 = private unnamed_addr constant [4 x i8] c"GET\00", align 1
@.str.87 = private unnamed_addr constant [13 x i8] c"content-type\00", align 1
@.str.88 = private unnamed_addr constant [32 x i8] c"Content-Type: application/json\0A\00", align 1
@.str.89 = private unnamed_addr constant [41 x i8] c"Content-Type: text/plain; charset=utf-8\0A\00", align 1
@.str.90 = private unnamed_addr constant [6 x i8] c"/sent\00", align 1
@.str.91 = private unnamed_addr constant [9 x i8] c"/headers\00", align 1
@.str.92 = private unnamed_addr constant [8 x i8] c"/answer\00", align 1
@.str.93 = private unnamed_addr constant [16 x i8] c"/answer_headers\00", align 1
@.str.94 = private unnamed_addr constant [5 x i8] c"/log\00", align 1
@.str.95 = private unnamed_addr constant [5 x i8] c"curl\00", align 1
@.str.96 = private unnamed_addr constant [3 x i8] c"-q\00", align 1
@.str.97 = private unnamed_addr constant [4 x i8] c"-sS\00", align 1
@.str.98 = private unnamed_addr constant [10 x i8] c"--globoff\00", align 1
@.str.99 = private unnamed_addr constant [11 x i8] c"--max-time\00", align 1
@.str.100 = private unnamed_addr constant [3 x i8] c"60\00", align 1
@.str.101 = private unnamed_addr constant [8 x i8] c"--proto\00", align 1
@.str.102 = private unnamed_addr constant [12 x i8] c"=http,https\00", align 1
@.str.103 = private unnamed_addr constant [14 x i8] c"--proto-redir\00", align 1
@.str.104 = private unnamed_addr constant [3 x i8] c"-H\00", align 1
@.str.105 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.str.106 = private unnamed_addr constant [3 x i8] c"-D\00", align 1
@.str.107 = private unnamed_addr constant [3 x i8] c"-o\00", align 1
@.str.108 = private unnamed_addr constant [6 x i8] c"--url\00", align 1
@.str.109 = private unnamed_addr constant [5 x i8] c"HEAD\00", align 1
@.str.110 = private unnamed_addr constant [3 x i8] c"-I\00", align 1
@.str.111 = private unnamed_addr constant [3 x i8] c"-X\00", align 1
@.str.112 = private unnamed_addr constant [3 x i8] c"-L\00", align 1
@.str.113 = private unnamed_addr constant [14 x i8] c"--data-binary\00", align 1
@.str.114 = private unnamed_addr constant [62 x i8] c"the web needs the program curl, which is not on this computer\00", align 1
@.str.115 = private unnamed_addr constant [3 x i8] c") \00", align 1
@.str.116 = private unnamed_addr constant [14 x i8] c"cannot reach \00", align 1
@.str.117 = private unnamed_addr constant [21 x i8] c"something went wrong\00", align 1
@.str.118 = private unnamed_addr constant [26 x i8] c" did not answer with text\00", align 1
@.str.119 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1
@.str.120 = private unnamed_addr constant [6 x i8] c"HTTP/\00", align 1
@.str.121 = private unnamed_addr constant [2 x i8] c":\00", align 1
@tls_SSL_new = internal unnamed_addr global ptr null, align 8
@.str.122 = private unnamed_addr constant [213 x i8] c"HTTPS needs OpenSSL 3. On Linux, install the package libssl3 (or openssl); on a Mac: brew install openssl@3; on Windows, put libssl-3-x64.dll and libcrypto-3-x64.dll beside the program, or install Git for Windows\00", align 1
@tls_SSL_CTX_new = internal unnamed_addr global ptr null, align 8
@tls_TLS_server_method = internal unnamed_addr global ptr null, align 8
@.str.123 = private unnamed_addr constant [21 x i8] c"OpenSSL cannot start\00", align 1
@tls_SSL_CTX_ctrl = internal unnamed_addr global ptr null, align 8
@.str.124 = private unnamed_addr constant [30 x i8] c"there is no certificate file \00", align 1
@.str.125 = private unnamed_addr constant [22 x i8] c"there is no key file \00", align 1
@tls_SSL_CTX_use_certificate_chain_file = internal unnamed_addr global ptr null, align 8
@.str.126 = private unnamed_addr constant [81 x i8] c" is not a certificate in PEM form, which starts with -----BEGIN CERTIFICATE-----\00", align 1
@tls_SSL_CTX_use_PrivateKey_file = internal unnamed_addr global ptr null, align 8
@.str.127 = private unnamed_addr constant [73 x i8] c" is not a private key in PEM form without a password, or not the key of \00", align 1
@tls_SSL_CTX_check_private_key = internal unnamed_addr global ptr null, align 8
@.str.128 = private unnamed_addr constant [20 x i8] c" is not the key of \00", align 1
@tls_context = internal unnamed_addr global ptr null, align 8
@.str.129 = private unnamed_addr constant [35 x i8] c"a port is a number from 1 to 65535\00", align 1
@.str.130 = private unnamed_addr constant [10 x i8] c"localhost\00", align 1
@.str.131 = private unnamed_addr constant [10 x i8] c"127.0.0.1\00", align 1
@.str.132 = private unnamed_addr constant [94 x i8] c"the address must be like \22127.0.0.1\22, or \220.0.0.0\22 for every computer that can reach this one\00", align 1
@listener = internal unnamed_addr global i32 -1, align 4
@.str.133 = private unnamed_addr constant [49 x i8] c"cannot use port %d; is another program using it?\00", align 1
@.str.134 = private unnamed_addr constant [46 x i8] c"Serving on %s://%s:%d (press Ctrl+C to stop)\0A\00", align 1
@.str.135 = private unnamed_addr constant [6 x i8] c"https\00", align 1
@.str.136 = private unnamed_addr constant [5 x i8] c"http\00", align 1
@.str.137 = private unnamed_addr constant [8 x i8] c"0.0.0.0\00", align 1
@logs_requests = internal unnamed_addr global i8 1, align 1
@.str.138 = private unnamed_addr constant [5 x i8] c" \0D\0A,\00", align 1
@.str.139 = private unnamed_addr constant [73 x i8] c"allow_origin needs one site, such as \22https://myapp.com\22, or \22*\22 for all\00", align 1
@allowed_origins = internal unnamed_addr global ptr null, align 8
@.str.140 = private unnamed_addr constant [89 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~!$&'()*+/:<=>?@[]^`{|}\00", align 1
@.str.141 = private unnamed_addr constant [7 x i8] c"%%%02X\00", align 1
@rt_next_request.waiting = internal global [1001 x %struct.pollfd] zeroinitializer, align 16
@asking = internal unnamed_addr global ptr null, align 8
@connection_count = internal unnamed_addr global i32 0, align 4
@next_turn = internal unnamed_addr global i32 0, align 4
@connections = internal global [1000 x %struct.Connection] zeroinitializer, align 16
@asking_head = internal unnamed_addr global i8 0, align 1
@.str.142 = private unnamed_addr constant [30 x i8] c"access-control-request-method\00", align 1
@.str.143 = private unnamed_addr constant [8 x i8] c"OPTIONS\00", align 1
@.str.144 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Methods\00", align 1
@.str.145 = private unnamed_addr constant [30 x i8] c"GET, POST, PUT, PATCH, DELETE\00", align 1
@.str.146 = private unnamed_addr constant [31 x i8] c"access-control-request-headers\00", align 1
@.str.147 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Headers\00", align 1
@.str.148 = private unnamed_addr constant [23 x i8] c"Access-Control-Max-Age\00", align 1
@.str.149 = private unnamed_addr constant [6 x i8] c"86400\00", align 1
@route = internal unnamed_addr global ptr @.str.9, align 8
@.str.150 = private unnamed_addr constant [13 x i8] c"Content-Type\00", align 1
@.str.151 = private unnamed_addr constant [17 x i8] c"application/json\00", align 1
@.str.152 = private unnamed_addr constant [53 x i8] c"the status of a response is a number from 200 to 599\00", align 1
@.str.153 = private unnamed_addr constant [14 x i8] c"%s (%llu ms)\0A\00", align 1
@asked_at = internal unnamed_addr global i64 0, align 8
@.str.154 = private unnamed_addr constant [79 x i8] c"this upload is gone: uploads can only be saved while their request is answered\00", align 1
@.str.155 = private unnamed_addr constant [10 x i8] c"error in \00", align 1
@.str.156 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.157 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.158 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [20 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 144, i16 192, i16 272, i16 384, i16 528, i16 768, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 16
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 16
@.str.159 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
@allocated = internal unnamed_addr global i64 0, align 8
@next_collection = internal unnamed_addr global i64 16777216, align 8
@free_cells = internal unnamed_addr global [20 x [2 x ptr]] zeroinitializer, align 16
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
@.str.160 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.161 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.162 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.163 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@.str.164 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.165 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.166 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.167 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.168 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.169 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.170 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.171 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.172 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 16
@.str.173 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.174 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.175 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.176 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.178 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.179 = private unnamed_addr constant [10 x i8] c"/dev/null\00", align 1
@__stdinp = external local_unnamed_addr global ptr, align 8
@.str.180 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 16
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 16
@.str.181 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@.str.182 = private unnamed_addr constant [13 x i8] c"/dev/urandom\00", align 1
@.str.183 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.184 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.185 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.186 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1
@.str.187 = private unnamed_addr constant [53 x i8] c"this is too deep for JSON; does a model hold itself?\00", align 1
@.str.188 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.189 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.190 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.191 = private unnamed_addr constant [5 x i8] c"text\00", align 1
@.str.192 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.193 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.194 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.195 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.196 = private unnamed_addr constant [5 x i8] c"Time\00", align 1
@.str.197 = private unnamed_addr constant [3 x i8] c"\\n\00", align 1
@.str.198 = private unnamed_addr constant [3 x i8] c"\\t\00", align 1
@.str.199 = private unnamed_addr constant [3 x i8] c"\\r\00", align 1
@.str.200 = private unnamed_addr constant [7 x i8] c"\\u%04x\00", align 1
@.str.201 = private unnamed_addr constant [5 x i8] c"]}:?\00", align 1
@.str.202 = private unnamed_addr constant [42 x i8] c"%04lld-%02lld-%02lld %02lld:%02lld:%02lld\00", align 1
@.str.203 = private unnamed_addr constant [13 x i8] c"needs a list\00", align 1
@.str.204 = private unnamed_addr constant [12 x i8] c"needs a map\00", align 1
@.str.205 = private unnamed_addr constant [52 x i8] c"is not a whole number, but the keys of this map are\00", align 1
@.str.206 = private unnamed_addr constant [11 x i8] c"needs text\00", align 1
@.str.207 = private unnamed_addr constant [20 x i8] c"needs true or false\00", align 1
@.str.208 = private unnamed_addr constant [21 x i8] c"needs a whole number\00", align 1
@.str.209 = private unnamed_addr constant [15 x i8] c"needs a number\00", align 1
@.str.210 = private unnamed_addr constant [13 x i8] c"is too large\00", align 1
@.str.211 = private unnamed_addr constant [65 x i8] c"needs a date as text, such as \222026-12-21\22 or \222026-12-21 14:30\22\00", align 1
@.str.212 = private unnamed_addr constant [3 x i8] c"\22 \00", align 1
@.str.213 = private unnamed_addr constant [8 x i8] c" (line \00", align 1
@.str.214 = private unnamed_addr constant [14 x i8] c" of the JSON)\00", align 1
@.str.215 = private unnamed_addr constant [21 x i8] c"the JSON is too deep\00", align 1
@.str.216 = private unnamed_addr constant [17 x i8] c"\22\22\\\\//b\08f\0Cn\0Ar\0Dt\09\00", align 1
@.str.217 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.218 = private unnamed_addr constant [9 x i8] c"needs a \00", align 1
@.str.219 = private unnamed_addr constant [11 x i8] c"is missing\00", align 1
@.str.220 = private unnamed_addr constant [24 x i8] c"the JSON ends too early\00", align 1
@.str.221 = private unnamed_addr constant [29 x i8] c"the JSON is not correct at: \00", align 1
@pg_PQconnectdb = internal unnamed_addr global ptr null, align 8
@pg_PQstatus = internal unnamed_addr global ptr null, align 8
@pg_PQerrorMessage = internal unnamed_addr global ptr null, align 8
@.str.222 = private unnamed_addr constant [27 x i8] c"there is too little memory\00", align 1
@pg_PQfinish = internal unnamed_addr global ptr null, align 8
@.str.223 = private unnamed_addr constant [19 x i8] c"cannot connect to \00", align 1
@.str.224 = private unnamed_addr constant [35 x i8] c"SET client_min_messages TO warning\00", align 1
@.str.225 = private unnamed_addr constant [23 x i8] c" BIGSERIAL PRIMARY KEY\00", align 1
@.str.226 = private unnamed_addr constant [6 x i8] c" TEXT\00", align 1
@.str.227 = private unnamed_addr constant [18 x i8] c" DOUBLE PRECISION\00", align 1
@.str.228 = private unnamed_addr constant [8 x i8] c" BIGINT\00", align 1
@.str.229 = private unnamed_addr constant [109 x i8] c"SELECT column_name FROM information_schema.columns WHERE table_schema = current_schema() AND table_name = $1\00", align 1
@pg_PQntuples = internal unnamed_addr global ptr null, align 8
@.str.230 = private constant [11 x i8] c"libpq.so.5\00", align 1
@.str.231 = private constant [42 x i8] c"/opt/homebrew/opt/libpq/lib/libpq.5.dylib\00", align 1
@.str.232 = private constant [39 x i8] c"/usr/local/opt/libpq/lib/libpq.5.dylib\00", align 1
@.str.233 = private constant [70 x i8] c"/Applications/Postgres.app/Contents/Versions/latest/lib/libpq.5.dylib\00", align 1
@.str.234 = private constant [64 x i8] c"/opt/homebrew/opt/postgresql@17/lib/postgresql@17/libpq.5.dylib\00", align 1
@.str.235 = private constant [64 x i8] c"/opt/homebrew/opt/postgresql@16/lib/postgresql@16/libpq.5.dylib\00", align 1
@__const.load_postgres.places.rel = private unnamed_addr constant [6 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.230 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.231 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.232 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.233 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.234 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.235 to i64), i64 ptrtoint (ptr @__const.load_postgres.places.rel to i64)) to i32)], align 4
@.str.236 = private unnamed_addr constant [205 x i8] c"tables in PostgreSQL need libpq. On Linux, install the package libpq5 (or libpq); on a Mac: brew install libpq; on Windows, install PostgreSQL, or put libpq.dll and the files beside it next to the program\00", align 1
@.str.237 = private unnamed_addr constant [12 x i8] c"PQconnectdb\00", align 1
@.str.238 = private unnamed_addr constant [9 x i8] c"PQstatus\00", align 1
@.str.239 = private unnamed_addr constant [15 x i8] c"PQerrorMessage\00", align 1
@.str.240 = private unnamed_addr constant [13 x i8] c"PQexecParams\00", align 1
@pg_PQexecParams = internal unnamed_addr global ptr null, align 8
@.str.241 = private unnamed_addr constant [15 x i8] c"PQresultStatus\00", align 1
@pg_PQresultStatus = internal unnamed_addr global ptr null, align 8
@.str.242 = private unnamed_addr constant [10 x i8] c"PQntuples\00", align 1
@.str.243 = private unnamed_addr constant [11 x i8] c"PQgetvalue\00", align 1
@.str.244 = private unnamed_addr constant [12 x i8] c"PQgetisnull\00", align 1
@pg_PQgetisnull = internal unnamed_addr global ptr null, align 8
@.str.245 = private unnamed_addr constant [12 x i8] c"PQcmdTuples\00", align 1
@pg_PQcmdTuples = internal unnamed_addr global ptr null, align 8
@.str.246 = private unnamed_addr constant [19 x i8] c"PQresultErrorField\00", align 1
@pg_PQresultErrorField = internal unnamed_addr global ptr null, align 8
@.str.247 = private unnamed_addr constant [8 x i8] c"PQclear\00", align 1
@.str.248 = private unnamed_addr constant [9 x i8] c"PQfinish\00", align 1
@.str.249 = private unnamed_addr constant [31 x i8] c"this libpq is too old for Kurz\00", align 1
@.str.250 = private unnamed_addr constant [4 x i8] c"://\00", align 1
@.str.251 = private unnamed_addr constant [30 x i8] c"the database cannot do this: \00", align 1
@.str.252 = private unnamed_addr constant [26 x i8] c"/usr/lib/libsqlite3.dylib\00", align 1
@.str.253 = private unnamed_addr constant [109 x i8] c"tables need SQLite, which is not on this computer; on Linux, install the package libsqlite3-0 or sqlite-libs\00", align 1
@.str.254 = private unnamed_addr constant [16 x i8] c"sqlite3_open_v2\00", align 1
@.str.255 = private unnamed_addr constant [13 x i8] c"sqlite3_exec\00", align 1
@sql_exec = internal unnamed_addr global ptr null, align 8
@.str.256 = private unnamed_addr constant [19 x i8] c"sqlite3_prepare_v2\00", align 1
@sql_prepare_v2 = internal unnamed_addr global ptr null, align 8
@.str.257 = private unnamed_addr constant [19 x i8] c"sqlite3_bind_int64\00", align 1
@.str.258 = private unnamed_addr constant [20 x i8] c"sqlite3_bind_double\00", align 1
@sql_bind_double = internal unnamed_addr global ptr null, align 8
@.str.259 = private unnamed_addr constant [18 x i8] c"sqlite3_bind_text\00", align 1
@sql_bind_text = internal unnamed_addr global ptr null, align 8
@.str.260 = private unnamed_addr constant [29 x i8] c"sqlite3_bind_parameter_count\00", align 1
@.str.261 = private unnamed_addr constant [13 x i8] c"sqlite3_step\00", align 1
@sql_step = internal unnamed_addr global ptr null, align 8
@.str.262 = private unnamed_addr constant [17 x i8] c"sqlite3_finalize\00", align 1
@.str.263 = private unnamed_addr constant [16 x i8] c"sqlite3_changes\00", align 1
@.str.264 = private unnamed_addr constant [21 x i8] c"sqlite3_busy_timeout\00", align 1
@.str.265 = private unnamed_addr constant [20 x i8] c"sqlite3_column_type\00", align 1
@sql_column_type = internal unnamed_addr global ptr null, align 8
@.str.266 = private unnamed_addr constant [21 x i8] c"sqlite3_column_int64\00", align 1
@.str.267 = private unnamed_addr constant [22 x i8] c"sqlite3_column_double\00", align 1
@sql_column_double = internal unnamed_addr global ptr null, align 8
@.str.268 = private unnamed_addr constant [20 x i8] c"sqlite3_column_text\00", align 1
@.str.269 = private unnamed_addr constant [26 x i8] c"sqlite3_last_insert_rowid\00", align 1
@.str.270 = private unnamed_addr constant [15 x i8] c"sqlite3_errmsg\00", align 1
@.str.271 = private unnamed_addr constant [6 x i8] c" REAL\00", align 1
@.str.272 = private unnamed_addr constant [9 x i8] c" INTEGER\00", align 1
@.str.273 = private unnamed_addr constant [27 x i8] c"UNIQUE constraint failed: \00", align 1
@.str.274 = private unnamed_addr constant [3 x i8] c" ,\00", align 1
@.str.275 = private unnamed_addr constant [6 x i8] c" and \00", align 1
@.str.276 = private unnamed_addr constant [9 x i8] c"another \00", align 1
@.str.277 = private unnamed_addr constant [19 x i8] c" already has this \00", align 1
@.str.278 = private unnamed_addr constant [4 x i8] c"$%d\00", align 1
@.str.279 = private unnamed_addr constant [2 x i8] c"1\00", align 1
@.str.280 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.281 = private unnamed_addr constant [6 x i8] c"%.17g\00", align 1
@.str.282 = private unnamed_addr constant [13 x i8] c"there is no \00", align 1
@.str.283 = private unnamed_addr constant [14 x i8] c" with the id \00", align 1
@.str.284 = private unnamed_addr constant [6 x i8] c"%s$%d\00", align 1
@.str.285 = private unnamed_addr constant [14 x i8] c" RETURNING id\00", align 1
@.str.286 = private unnamed_addr constant [79 x i8] c"SELECT setval(pg_get_serial_sequence($1, 'id'), GREATEST((SELECT MAX(id) FROM \00", align 1
@.str.287 = private unnamed_addr constant [7 x i8] c"), 1))\00", align 1
@.str.288 = private unnamed_addr constant [7 x i8] c" = $%d\00", align 1
@.str.289 = private unnamed_addr constant [16 x i8] c" WHERE id = $%d\00", align 1
@.str.290 = private unnamed_addr constant [35 x i8] c"CREATE UNIQUE INDEX IF NOT EXISTS \00", align 1
@.str.291 = private unnamed_addr constant [28 x i8] c"CREATE INDEX IF NOT EXISTS \00", align 1
@.str.292 = private unnamed_addr constant [16 x i8] c" has no field \22\00", align 1
@.str.293 = private unnamed_addr constant [2 x i8] c"_\00", align 1
@.str.294 = private unnamed_addr constant [48 x i8] c"this needs the names of fields, such as \22email\22\00", align 1
@.str.295 = private unnamed_addr constant [8 x i8] c"_unique\00", align 1
@.str.296 = private unnamed_addr constant [7 x i8] c"_index\00", align 1
@.str.297 = private unnamed_addr constant [5 x i8] c" ON \00", align 1
@.str.298 = private unnamed_addr constant [13 x i8] c"cannot make \00", align 1
@.str.299 = private unnamed_addr constant [30 x i8] c" unique, because some of the \00", align 1
@.str.300 = private unnamed_addr constant [24 x i8] c" items already share it\00", align 1
@.str.301 = private unnamed_addr constant [6 x i8] c"23505\00", align 1
@.str.302 = private unnamed_addr constant [6 x i8] c"Key (\00", align 1
@.str.303 = private unnamed_addr constant [6 x i8] c"value\00", align 1
@.str.304 = private unnamed_addr constant [7 x i8] c"ERROR:\00", align 1
@.str.305 = private unnamed_addr constant [17 x i8] c"SAVEPOINT kurz%d\00", align 1
@.str.306 = private unnamed_addr constant [6 x i8] c"BEGIN\00", align 1
@.str.307 = private unnamed_addr constant [25 x i8] c"RELEASE SAVEPOINT kurz%d\00", align 1
@.str.308 = private unnamed_addr constant [7 x i8] c"COMMIT\00", align 1
@.str.309 = private unnamed_addr constant [29 x i8] c"ROLLBACK TO SAVEPOINT kurz%d\00", align 1
@.str.310 = private unnamed_addr constant [9 x i8] c"ROLLBACK\00", align 1
@.str.311 = private unnamed_addr constant [78 x i8] c"!#$%&'*+-.^_`|~0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00", align 1
@.str.312 = private unnamed_addr constant [11 x i8] c"set-cookie\00", align 1
@.str.313 = private unnamed_addr constant [2 x i8] c"\0D\00", align 1
@.str.314 = private unnamed_addr constant [29 x i8] c"this header is not allowed: \00", align 1
@.str.315 = private unnamed_addr constant [31 x i8] c"cannot make a temporary folder\00", align 1
@.str.316 = private constant [12 x i8] c"libssl.so.3\00", align 1
@.str.317 = private constant [47 x i8] c"/opt/homebrew/opt/openssl@3/lib/libssl.3.dylib\00", align 1
@.str.318 = private constant [44 x i8] c"/usr/local/opt/openssl@3/lib/libssl.3.dylib\00", align 1
@__const.load_tls.places.rel = private unnamed_addr constant [3 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.316 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.317 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.318 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32)], align 4
@.str.319 = private unnamed_addr constant [18 x i8] c"TLS_server_method\00", align 1
@.str.320 = private unnamed_addr constant [12 x i8] c"SSL_CTX_new\00", align 1
@.str.321 = private unnamed_addr constant [13 x i8] c"SSL_CTX_ctrl\00", align 1
@.str.322 = private unnamed_addr constant [35 x i8] c"SSL_CTX_use_certificate_chain_file\00", align 1
@.str.323 = private unnamed_addr constant [28 x i8] c"SSL_CTX_use_PrivateKey_file\00", align 1
@.str.324 = private unnamed_addr constant [26 x i8] c"SSL_CTX_check_private_key\00", align 1
@.str.325 = private unnamed_addr constant [8 x i8] c"SSL_new\00", align 1
@.str.326 = private unnamed_addr constant [11 x i8] c"SSL_set_fd\00", align 1
@tls_SSL_set_fd = internal unnamed_addr global ptr null, align 8
@.str.327 = private unnamed_addr constant [21 x i8] c"SSL_set_accept_state\00", align 1
@tls_SSL_set_accept_state = internal unnamed_addr global ptr null, align 8
@.str.328 = private unnamed_addr constant [17 x i8] c"SSL_do_handshake\00", align 1
@tls_SSL_do_handshake = internal unnamed_addr global ptr null, align 8
@.str.329 = private unnamed_addr constant [9 x i8] c"SSL_read\00", align 1
@tls_SSL_read = internal unnamed_addr global ptr null, align 8
@.str.330 = private unnamed_addr constant [10 x i8] c"SSL_write\00", align 1
@tls_SSL_write = internal unnamed_addr global ptr null, align 8
@.str.331 = private unnamed_addr constant [14 x i8] c"SSL_get_error\00", align 1
@tls_SSL_get_error = internal unnamed_addr global ptr null, align 8
@.str.332 = private unnamed_addr constant [9 x i8] c"SSL_free\00", align 1
@tls_SSL_free = internal unnamed_addr global ptr null, align 8
@job_count = internal unnamed_addr global i32 -1, align 4
@jobs = internal unnamed_addr global ptr null, align 8
@.str.333 = private unnamed_addr constant [7 x i8] c"EVERY \00", align 1
@.str.334 = private constant [7 x i8] c"second\00", align 1
@.str.335 = private constant [8 x i8] c"seconds\00", align 1
@.str.336 = private constant [7 x i8] c"minute\00", align 1
@.str.337 = private constant [8 x i8] c"minutes\00", align 1
@.str.338 = private constant [5 x i8] c"hour\00", align 1
@.str.339 = private constant [6 x i8] c"hours\00", align 1
@.str.340 = private constant [4 x i8] c"day\00", align 1
@.str.341 = private constant [5 x i8] c"days\00", align 1
@__const.find_jobs.units.rel = private unnamed_addr constant [8 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.334 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.335 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.336 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.337 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.338 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.339 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.340 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.341 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32)], align 4
@__const.find_jobs.sizes = private unnamed_addr constant [8 x i64] [i64 1, i64 1, i64 60, i64 60, i64 3600, i64 3600, i64 86400, i64 86400], align 16
@.str.342 = private unnamed_addr constant [9 x i8] c"error: \22\00", align 1
@.str.343 = private unnamed_addr constant [73 x i8] c"\22 must be like \22EVERY 10 minutes\22, with seconds, minutes, hours or days\0A\00", align 1
@.str.344 = private unnamed_addr constant [5 x i8] c"\0D\0A\0D\0A\00", align 1
@.str.345 = private unnamed_addr constant [4 x i8] c" \0D\0A\00", align 1
@.str.346 = private unnamed_addr constant [11 x i8] c"HTTP/1.0\0D\0A\00", align 1
@.str.347 = private unnamed_addr constant [11 x i8] c"HTTP/1.1\0D\0A\00", align 1
@.str.348 = private unnamed_addr constant [18 x i8] c"transfer-encoding\00", align 1
@.str.349 = private unnamed_addr constant [15 x i8] c"content-length\00", align 1
@.str.350 = private unnamed_addr constant [7 x i8] c"expect\00", align 1
@.str.351 = private unnamed_addr constant [13 x i8] c"100-continue\00", align 1
@.str.352 = private unnamed_addr constant [26 x i8] c"HTTP/1.1 100 Continue\0D\0A\0D\0A\00", align 1
@.str.353 = private unnamed_addr constant [7 x i8] c"cookie\00", align 1
@.str.354 = private unnamed_addr constant [18 x i8] c"x-forwarded-proto\00", align 1
@through_https = internal unnamed_addr global i8 0, align 1
@wished_tag = internal global [128 x i8] zeroinitializer, align 16
@.str.355 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.356 = private unnamed_addr constant [14 x i8] c"if-none-match\00", align 1
@asking_origin = internal global [256 x i8] zeroinitializer, align 16
@.str.357 = private unnamed_addr constant [7 x i8] c"origin\00", align 1
@asked_method = internal global [16 x i8] zeroinitializer, align 16
@asked_path = internal global [200 x i8] zeroinitializer, align 16
@.str.358 = private unnamed_addr constant [20 x i8] c"multipart/form-data\00", align 1
@.str.359 = private unnamed_addr constant [9 x i8] c"boundary\00", align 1
@.str.360 = private unnamed_addr constant [34 x i8] c"application/x-www-form-urlencoded\00", align 1
@.str.361 = private unnamed_addr constant [25 x i8] c"application/octet-stream\00", align 1
@.str.362 = private unnamed_addr constant [11 x i8] c"connection\00", align 1
@.str.363 = private unnamed_addr constant [6 x i8] c"close\00", align 1
@upload_count = internal unnamed_addr global i32 0, align 4
@upload_files = internal unnamed_addr global ptr null, align 8
@.str.364 = private unnamed_addr constant [3 x i8] c" ;\00", align 1
@.str.365 = private unnamed_addr constant [2 x i8] c";\00", align 1
@.str.366 = private unnamed_addr constant [3 x i8] c"--\00", align 1
@.str.367 = private unnamed_addr constant [5 x i8] c"\0D\0A--\00", align 1
@.str.368 = private unnamed_addr constant [20 x i8] c"content-disposition\00", align 1
@.str.369 = private unnamed_addr constant [5 x i8] c"name\00", align 1
@.str.370 = private unnamed_addr constant [9 x i8] c"filename\00", align 1
@upload_folder = internal global [1104 x i8] zeroinitializer, align 16
@.str.373 = private unnamed_addr constant [16 x i8] c"/tmp/kurzXXXXXX\00", align 16
@keep_upload.count = internal unnamed_addr global i64 0, align 8
@.str.374 = private unnamed_addr constant [14 x i8] c"%s/upload%llu\00", align 1
@upload_room = internal unnamed_addr global i32 0, align 4
@.str.375 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.376 = private unnamed_addr constant [13 x i8] c"HTTP/1.1 %d \00", align 1
@.str.377 = private unnamed_addr constant [9 x i8] c"; Secure\00", align 1
@.str.378 = private unnamed_addr constant [42 x i8] c"Content-Type: text/plain; charset=utf-8\0D\0A\00", align 1
@.str.379 = private unnamed_addr constant [34 x i8] c"X-Content-Type-Options: nosniff\0D\0A\00", align 1
@.str.380 = private unnamed_addr constant [30 x i8] c"Access-Control-Allow-Origin: \00", align 1
@.str.381 = private unnamed_addr constant [57 x i8] c"\0D\0AAccess-Control-Allow-Credentials: true\0D\0AVary: Origin\0D\0A\00", align 1
@.str.382 = private unnamed_addr constant [20 x i8] c"%s %s %d (%llu ms)\0A\00", align 1
@.str.383 = private unnamed_addr constant [23 x i8] c"Content-Length: %llu\0D\0A\00", align 1
@.str.384 = private unnamed_addr constant [22 x i8] c"Connection: close\0D\0A\0D\0A\00", align 1
@.str.385 = private unnamed_addr constant [3 x i8] c"/*\00", align 1
@.str.386 = private unnamed_addr constant [3 x i8] c"/:\00", align 1
@.str.387 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.388 = private unnamed_addr constant [3 x i8] c"OK\00", align 1
@.str.389 = private unnamed_addr constant [8 x i8] c"Created\00", align 1
@.str.390 = private unnamed_addr constant [11 x i8] c"No Content\00", align 1
@.str.391 = private unnamed_addr constant [18 x i8] c"Moved Permanently\00", align 1
@.str.392 = private unnamed_addr constant [6 x i8] c"Found\00", align 1
@.str.393 = private unnamed_addr constant [10 x i8] c"See Other\00", align 1
@.str.394 = private unnamed_addr constant [13 x i8] c"Not Modified\00", align 1
@.str.395 = private unnamed_addr constant [12 x i8] c"Bad Request\00", align 1
@.str.396 = private unnamed_addr constant [13 x i8] c"Unauthorized\00", align 1
@.str.397 = private unnamed_addr constant [10 x i8] c"Forbidden\00", align 1
@.str.398 = private unnamed_addr constant [10 x i8] c"Not Found\00", align 1
@.str.399 = private unnamed_addr constant [19 x i8] c"Method Not Allowed\00", align 1
@.str.400 = private unnamed_addr constant [9 x i8] c"Conflict\00", align 1
@.str.401 = private unnamed_addr constant [18 x i8] c"Content Too Large\00", align 1
@.str.402 = private unnamed_addr constant [22 x i8] c"Unprocessable Content\00", align 1
@.str.403 = private unnamed_addr constant [18 x i8] c"Too Many Requests\00", align 1
@.str.404 = private unnamed_addr constant [32 x i8] c"Request Header Fields Too Large\00", align 1
@.str.405 = private unnamed_addr constant [22 x i8] c"Internal Server Error\00", align 1
@.str.406 = private unnamed_addr constant [16 x i8] c"Not Implemented\00", align 1
@.str.407 = private unnamed_addr constant [20 x i8] c"Service Unavailable\00", align 1
@.str.408 = private unnamed_addr constant [7 x i8] c"Status\00", align 1
@.str.409 = private unnamed_addr constant [6 x i8] c"EVERY\00", align 1
@.str.410 = private unnamed_addr constant [3 x i8] c"/\\\00", align 1
@.str.411 = private unnamed_addr constant [22 x i8] c"there is no such file\00", align 1
@.str.412 = private unnamed_addr constant [5 x i8] c"ETag\00", align 1
@.str.413 = private unnamed_addr constant [14 x i8] c"cache-control\00", align 1
@.str.414 = private unnamed_addr constant [14 x i8] c"Cache-Control\00", align 1
@.str.415 = private unnamed_addr constant [9 x i8] c"no-cache\00", align 1
@type_of_file.types = internal unnamed_addr constant [29 x [2 x ptr]] [[2 x ptr] [ptr @.str.416, ptr @.str.417], [2 x ptr] [ptr @.str.418, ptr @.str.417], [2 x ptr] [ptr @.str.419, ptr @.str.420], [2 x ptr] [ptr @.str.421, ptr @.str.422], [2 x ptr] [ptr @.str.423, ptr @.str.422], [2 x ptr] [ptr @.str.424, ptr @.str.151], [2 x ptr] [ptr @.str.425, ptr @.str.426], [2 x ptr] [ptr @.str.427, ptr @.str.428], [2 x ptr] [ptr @.str.429, ptr @.str.430], [2 x ptr] [ptr @.str.431, ptr @.str.432], [2 x ptr] [ptr @.str.433, ptr @.str.434], [2 x ptr] [ptr @.str.435, ptr @.str.436], [2 x ptr] [ptr @.str.437, ptr @.str.436], [2 x ptr] [ptr @.str.438, ptr @.str.439], [2 x ptr] [ptr @.str.440, ptr @.str.441], [2 x ptr] [ptr @.str.442, ptr @.str.443], [2 x ptr] [ptr @.str.444, ptr @.str.445], [2 x ptr] [ptr @.str.446, ptr @.str.447], [2 x ptr] [ptr @.str.448, ptr @.str.449], [2 x ptr] [ptr @.str.450, ptr @.str.451], [2 x ptr] [ptr @.str.452, ptr @.str.453], [2 x ptr] [ptr @.str.454, ptr @.str.455], [2 x ptr] [ptr @.str.456, ptr @.str.457], [2 x ptr] [ptr @.str.458, ptr @.str.459], [2 x ptr] [ptr @.str.460, ptr @.str.461], [2 x ptr] [ptr @.str.462, ptr @.str.463], [2 x ptr] [ptr @.str.464, ptr @.str.465], [2 x ptr] [ptr @.str.466, ptr @.str.467], [2 x ptr] [ptr @.str.468, ptr @.str.469]], align 16
@.str.416 = private unnamed_addr constant [5 x i8] c"html\00", align 1
@.str.417 = private unnamed_addr constant [25 x i8] c"text/html; charset=utf-8\00", align 1
@.str.418 = private unnamed_addr constant [4 x i8] c"htm\00", align 1
@.str.419 = private unnamed_addr constant [4 x i8] c"css\00", align 1
@.str.420 = private unnamed_addr constant [24 x i8] c"text/css; charset=utf-8\00", align 1
@.str.421 = private unnamed_addr constant [3 x i8] c"js\00", align 1
@.str.422 = private unnamed_addr constant [31 x i8] c"text/javascript; charset=utf-8\00", align 1
@.str.423 = private unnamed_addr constant [4 x i8] c"mjs\00", align 1
@.str.424 = private unnamed_addr constant [5 x i8] c"json\00", align 1
@.str.425 = private unnamed_addr constant [4 x i8] c"txt\00", align 1
@.str.426 = private unnamed_addr constant [26 x i8] c"text/plain; charset=utf-8\00", align 1
@.str.427 = private unnamed_addr constant [4 x i8] c"csv\00", align 1
@.str.428 = private unnamed_addr constant [24 x i8] c"text/csv; charset=utf-8\00", align 1
@.str.429 = private unnamed_addr constant [4 x i8] c"xml\00", align 1
@.str.430 = private unnamed_addr constant [16 x i8] c"application/xml\00", align 1
@.str.431 = private unnamed_addr constant [4 x i8] c"svg\00", align 1
@.str.432 = private unnamed_addr constant [14 x i8] c"image/svg+xml\00", align 1
@.str.433 = private unnamed_addr constant [4 x i8] c"png\00", align 1
@.str.434 = private unnamed_addr constant [10 x i8] c"image/png\00", align 1
@.str.435 = private unnamed_addr constant [4 x i8] c"jpg\00", align 1
@.str.436 = private unnamed_addr constant [11 x i8] c"image/jpeg\00", align 1
@.str.437 = private unnamed_addr constant [5 x i8] c"jpeg\00", align 1
@.str.438 = private unnamed_addr constant [4 x i8] c"gif\00", align 1
@.str.439 = private unnamed_addr constant [10 x i8] c"image/gif\00", align 1
@.str.440 = private unnamed_addr constant [5 x i8] c"webp\00", align 1
@.str.441 = private unnamed_addr constant [11 x i8] c"image/webp\00", align 1
@.str.442 = private unnamed_addr constant [5 x i8] c"avif\00", align 1
@.str.443 = private unnamed_addr constant [11 x i8] c"image/avif\00", align 1
@.str.444 = private unnamed_addr constant [4 x i8] c"ico\00", align 1
@.str.445 = private unnamed_addr constant [13 x i8] c"image/x-icon\00", align 1
@.str.446 = private unnamed_addr constant [4 x i8] c"pdf\00", align 1
@.str.447 = private unnamed_addr constant [16 x i8] c"application/pdf\00", align 1
@.str.448 = private unnamed_addr constant [4 x i8] c"zip\00", align 1
@.str.449 = private unnamed_addr constant [16 x i8] c"application/zip\00", align 1
@.str.450 = private unnamed_addr constant [5 x i8] c"wasm\00", align 1
@.str.451 = private unnamed_addr constant [17 x i8] c"application/wasm\00", align 1
@.str.452 = private unnamed_addr constant [4 x i8] c"mp3\00", align 1
@.str.453 = private unnamed_addr constant [11 x i8] c"audio/mpeg\00", align 1
@.str.454 = private unnamed_addr constant [4 x i8] c"wav\00", align 1
@.str.455 = private unnamed_addr constant [10 x i8] c"audio/wav\00", align 1
@.str.456 = private unnamed_addr constant [4 x i8] c"ogg\00", align 1
@.str.457 = private unnamed_addr constant [10 x i8] c"audio/ogg\00", align 1
@.str.458 = private unnamed_addr constant [4 x i8] c"mp4\00", align 1
@.str.459 = private unnamed_addr constant [10 x i8] c"video/mp4\00", align 1
@.str.460 = private unnamed_addr constant [5 x i8] c"webm\00", align 1
@.str.461 = private unnamed_addr constant [11 x i8] c"video/webm\00", align 1
@.str.462 = private unnamed_addr constant [5 x i8] c"woff\00", align 1
@.str.463 = private unnamed_addr constant [10 x i8] c"font/woff\00", align 1
@.str.464 = private unnamed_addr constant [6 x i8] c"woff2\00", align 1
@.str.465 = private unnamed_addr constant [11 x i8] c"font/woff2\00", align 1
@.str.466 = private unnamed_addr constant [4 x i8] c"ttf\00", align 1
@.str.467 = private unnamed_addr constant [9 x i8] c"font/ttf\00", align 1
@.str.468 = private unnamed_addr constant [4 x i8] c"otf\00", align 1
@.str.469 = private unnamed_addr constant [9 x i8] c"font/otf\00", align 1
@.str.470 = private unnamed_addr constant [12 x i8] c"\22%llx-%llx\22\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = load ptr, ptr @trying, align 8, !tbaa !10
  store ptr %4, ptr %3, align 8, !tbaa !13
  store ptr %3, ptr @trying, align 8, !tbaa !10
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %6 = call i32 @_setjmp(ptr noundef nonnull %5) #59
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  %8 = trunc nuw nsw i64 %0 to i32
  store i32 %8, ptr @next_status, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #60
  unreachable
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal void @rt_fail(ptr noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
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
  %16 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %17 = tail call i32 @fflush(ptr noundef %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %18 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %19 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.4, ptr noundef %18) #45
  %20 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %21 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %20) #45
  %22 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %23 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %22) #45
  %24 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %25 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %24) #45
  %26 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %27 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %26) #45
  call void @_Exit(i32 noundef 1) #62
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
define internal noundef ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %5 = add i64 %4, 1
  %6 = add i64 %5, %3
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %8, ptr noundef nonnull align 1 %1, i64 noundef %5, i1 noundef false) #45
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
define internal noundef ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #45
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %2
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: noreturn
declare void @_longjmp(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @test_failed(ptr noundef %0, i32 noundef %1) unnamed_addr #5 {
  %3 = alloca [300 x i8], align 16
  %4 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.176, ptr noundef %4) #45
  %6 = load ptr, ptr @test_name, align 8, !tbaa !15
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %7) #45
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = load i32, ptr %3, align 16
  %12 = icmp eq i32 %11, 544108320
  %13 = select i1 %12, ptr @.str.47, ptr @.str.18
  %14 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %15 = call i32 @"\01_fputs"(ptr noundef nonnull %13, ptr noundef %14) #45
  %16 = load i32, ptr %3, align 16
  %17 = icmp eq i32 %16, 544108320
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %21 = call i32 @"\01_fputs"(ptr noundef nonnull %19, ptr noundef %20) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %22

22:                                               ; preds = %10, %2
  %23 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %24 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.5, ptr noundef %23) #45
  %25 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %26 = call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %25) #45
  %27 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %28 = call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %27) #45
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
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #45
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.156)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #45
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
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.157, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.158, i32 noundef %1)
  br label %34

34:                                               ; preds = %32, %29
  ret void
}

declare i32 @"\01_fputs"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree noreturn
declare void @_Exit(i32 noundef) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define internal void @rt_start() local_unnamed_addr #6 {
  %1 = tail call ptr @pthread_self() #45
  %2 = tail call ptr @pthread_get_stackaddr_np(ptr noundef %1) #45
  store ptr %2, ptr @stack_base, align 8, !tbaa !15
  br label %3

3:                                                ; preds = %16, %0
  %4 = phi i64 [ 0, %0 ], [ %24, %16 ]
  %5 = phi i64 [ 0, %0 ], [ %27, %16 ]
  %6 = shl nuw nsw i64 %5, 3
  %7 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %4
  %8 = load i16, ptr %7, align 2, !tbaa !22
  %9 = zext i16 %8 to i64
  %10 = icmp samesign ugt i64 %6, %9
  %11 = zext i1 %10 to i64
  %12 = add i64 %4, %11
  %13 = trunc i64 %12 to i8
  %14 = getelementptr inbounds nuw i8, ptr @class_of, i64 %5
  store i8 %13, ptr %14, align 2, !tbaa !19
  %15 = icmp eq i64 %5, 1032
  br i1 %15, label %28, label %16, !llvm.loop !24

16:                                               ; preds = %3
  %17 = or disjoint i64 %5, 1
  %18 = shl nuw nsw i64 %17, 3
  %19 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %12
  %20 = load i16, ptr %19, align 2, !tbaa !22
  %21 = zext i16 %20 to i64
  %22 = icmp samesign ugt i64 %18, %21
  %23 = zext i1 %22 to i64
  %24 = add i64 %12, %23
  %25 = trunc i64 %24 to i8
  %26 = getelementptr inbounds nuw i8, ptr @class_of, i64 %17
  store i8 %25, ptr %26, align 1, !tbaa !19
  %27 = add nuw nsw i64 %5, 2
  br label %3

28:                                               ; preds = %3
  %29 = load i64, ptr @root_count, align 8, !tbaa !26
  %30 = icmp eq i64 %29, 4096
  br i1 %30, label %31, label %32

31:                                               ; preds = %28
  tail call fastcc void @out_of_memory() #60
  unreachable

32:                                               ; preds = %28
  %33 = add i64 %29, 1
  store i64 %33, ptr @root_count, align 8, !tbaa !26
  %34 = getelementptr inbounds nuw ptr, ptr @roots, i64 %29
  store ptr @problem, ptr %34, align 8, !tbaa !28
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !26
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #60
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !26
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !28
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #60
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
  %4 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.159, ptr noundef %3) #45
  tail call void @_Exit(i32 noundef 1) #62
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
  %4 = load i64, ptr @allocated, align 8, !tbaa !26
  %5 = load i64, ptr @next_collection, align 8, !tbaa !26
  %6 = icmp ugt i64 %4, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @collect()
  br label %8

8:                                                ; preds = %7, %2
  %9 = icmp ugt i64 %3, 8256
  br i1 %9, label %10, label %75

10:                                               ; preds = %8
  %11 = add i64 %0, 65624
  %12 = lshr i64 %11, 16
  %13 = and i64 %11, -65536
  %14 = tail call align 65536 ptr @aligned_alloc(i64 noundef 65536, i64 noundef range(i64 0, -65535) %13) #63
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #60
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 %3, ptr %19, align 8, !tbaa !26
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store i64 1, ptr %20, align 16, !tbaa !26
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 %12, ptr %21, align 8, !tbaa !26
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i8 %18, ptr %22, align 32, !tbaa !30
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 33
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %23, i8 0, i64 7, i1 false)
  store ptr %26, ptr %24, align 8, !tbaa !32
  store i8 0, ptr %26, align 8, !tbaa !19
  %27 = ptrtoint ptr %26 to i64
  %28 = and i64 %27, -65488
  %29 = add nuw nsw i64 %28, 16
  %30 = inttoptr i64 %29 to ptr
  store ptr %30, ptr %25, align 16, !tbaa !35
  %31 = load ptr, ptr @blocks, align 8, !tbaa !36
  store ptr %31, ptr %14, align 65536, !tbaa !37
  store ptr %14, ptr @blocks, align 8, !tbaa !36
  %32 = load i64, ptr @table_used, align 8, !tbaa !26
  %33 = add i64 %32, %12
  %34 = shl i64 %33, 1
  %35 = load i64, ptr @table_size, align 8, !tbaa !26
  %36 = icmp ugt i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %33)
  %38 = load ptr, ptr %25, align 16, !tbaa !35
  br label %216

39:                                               ; preds = %17
  %40 = ptrtoint ptr %14 to i64
  %41 = lshr exact i64 %40, 16
  %42 = icmp eq i64 %12, 0
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = add i64 %35, -1
  %45 = load ptr, ptr @table, align 8, !tbaa !38
  br label %49

46:                                               ; preds = %62, %39
  %47 = load i64, ptr @lowest, align 8, !tbaa !26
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
  %59 = load ptr, ptr %58, align 8, !tbaa !36
  %60 = icmp eq ptr %59, null
  %61 = add i64 %56, 1
  br i1 %60, label %62, label %54, !llvm.loop !40

62:                                               ; preds = %54
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %57
  %64 = inttoptr i64 %51 to ptr
  store ptr %64, ptr %63, align 8, !tbaa !36
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  store ptr %14, ptr %65, align 8, !tbaa !36
  %66 = add nuw nsw i64 %50, 1
  %67 = icmp eq i64 %66, %12
  br i1 %67, label %46, label %49, !llvm.loop !41

68:                                               ; preds = %46
  store i64 %40, ptr @lowest, align 8, !tbaa !26
  br label %69

69:                                               ; preds = %68, %46
  %70 = add i64 %13, %40
  %71 = load i64, ptr @highest, align 8, !tbaa !26
  %72 = icmp ugt i64 %70, %71
  br i1 %72, label %73, label %74

73:                                               ; preds = %69
  store i64 %70, ptr @highest, align 8, !tbaa !26
  br label %74

74:                                               ; preds = %73, %69
  store i64 %33, ptr @table_used, align 8, !tbaa !26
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
  %84 = load ptr, ptr %83, align 8, !tbaa !42
  %85 = icmp eq ptr %84, null
  br i1 %85, label %90, label %86

86:                                               ; preds = %75
  %87 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %88 = load i16, ptr %87, align 2, !tbaa !22
  %89 = zext i16 %88 to i64
  br label %212

90:                                               ; preds = %75
  %91 = zext i1 %1 to i8
  %92 = load ptr, ptr @spare_blocks, align 8, !tbaa !36
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  %95 = load ptr, ptr %92, align 8, !tbaa !37
  br label %116

96:                                               ; preds = %90
  %97 = tail call align 65536 dereferenceable_or_null(1048576) ptr @aligned_alloc(i64 noundef 65536, i64 noundef 1048576) #63
  %98 = icmp eq ptr %97, null
  br i1 %98, label %115, label %99

99:                                               ; preds = %96
  store ptr null, ptr %97, align 65536, !tbaa !37
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 65536
  store ptr %97, ptr %100, align 65536, !tbaa !37
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 131072
  store ptr %100, ptr %101, align 65536, !tbaa !37
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 196608
  store ptr %101, ptr %102, align 65536, !tbaa !37
  %103 = getelementptr inbounds nuw i8, ptr %97, i64 262144
  store ptr %102, ptr %103, align 65536, !tbaa !37
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 327680
  store ptr %103, ptr %104, align 65536, !tbaa !37
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 393216
  store ptr %104, ptr %105, align 65536, !tbaa !37
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 458752
  store ptr %105, ptr %106, align 65536, !tbaa !37
  %107 = getelementptr inbounds nuw i8, ptr %97, i64 524288
  store ptr %106, ptr %107, align 65536, !tbaa !37
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 589824
  store ptr %107, ptr %108, align 65536, !tbaa !37
  %109 = getelementptr inbounds nuw i8, ptr %97, i64 655360
  store ptr %108, ptr %109, align 65536, !tbaa !37
  %110 = getelementptr inbounds nuw i8, ptr %97, i64 720896
  store ptr %109, ptr %110, align 65536, !tbaa !37
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 786432
  store ptr %110, ptr %111, align 65536, !tbaa !37
  %112 = getelementptr inbounds nuw i8, ptr %97, i64 851968
  store ptr %111, ptr %112, align 65536, !tbaa !37
  %113 = getelementptr inbounds nuw i8, ptr %97, i64 917504
  store ptr %112, ptr %113, align 65536, !tbaa !37
  %114 = getelementptr inbounds nuw i8, ptr %97, i64 983040
  store ptr %113, ptr %114, align 65536, !tbaa !37
  br label %116

115:                                              ; preds = %96
  tail call fastcc void @out_of_memory() #60
  unreachable

116:                                              ; preds = %99, %94
  %117 = phi ptr [ %113, %99 ], [ %95, %94 ]
  %118 = phi ptr [ %114, %99 ], [ %92, %94 ]
  store ptr %117, ptr @spare_blocks, align 8, !tbaa !36
  %119 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %80
  %120 = load i16, ptr %119, align 2, !tbaa !22
  %121 = zext i16 %120 to i64
  %122 = zext i16 %120 to i32
  %123 = add nuw nsw i32 %122, 1
  %124 = udiv i32 65464, %123
  %125 = zext nneg i32 %124 to i64
  store ptr null, ptr %118, align 8, !tbaa !36
  %126 = getelementptr inbounds nuw i8, ptr %118, i64 8
  store i64 %121, ptr %126, align 8, !tbaa !26
  %127 = getelementptr inbounds nuw i8, ptr %118, i64 16
  store i64 %125, ptr %127, align 8, !tbaa !26
  %128 = getelementptr inbounds nuw i8, ptr %118, i64 24
  store i64 1, ptr %128, align 8, !tbaa !26
  %129 = getelementptr inbounds nuw i8, ptr %118, i64 32
  store i8 %91, ptr %129, align 8, !tbaa !30
  %130 = getelementptr inbounds nuw i8, ptr %118, i64 33
  %131 = getelementptr inbounds nuw i8, ptr %118, i64 40
  %132 = getelementptr inbounds nuw i8, ptr %118, i64 48
  %133 = getelementptr inbounds nuw i8, ptr %118, i64 56
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %130, i8 0, i64 7, i1 false)
  store ptr %133, ptr %131, align 8, !tbaa !32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 %133, i8 noundef 0, i64 noundef %125, i1 noundef false) #45
  %134 = ptrtoint ptr %133 to i64
  %135 = add i64 %134, 15
  %136 = add i64 %135, %125
  %137 = and i64 %136, -16
  %138 = inttoptr i64 %137 to ptr
  store ptr %138, ptr %132, align 8, !tbaa !35
  %139 = load ptr, ptr @blocks, align 8, !tbaa !36
  store ptr %139, ptr %118, align 8, !tbaa !37
  store ptr %118, ptr @blocks, align 8, !tbaa !36
  %140 = load i64, ptr @table_used, align 8, !tbaa !26
  %141 = add i64 %140, 1
  %142 = shl i64 %141, 1
  %143 = load i64, ptr @table_size, align 8, !tbaa !26
  %144 = icmp ugt i64 %142, %143
  br i1 %144, label %145, label %148

145:                                              ; preds = %116
  tail call fastcc void @table_rebuild(i64 noundef %141)
  %146 = load ptr, ptr %132, align 8, !tbaa !35
  %147 = load ptr, ptr %83, align 8, !tbaa !42
  br label %176

148:                                              ; preds = %116
  %149 = ptrtoint ptr %118 to i64
  %150 = lshr i64 %149, 16
  %151 = add i64 %143, -1
  %152 = load ptr, ptr @table, align 8, !tbaa !38
  %153 = mul i64 %150, -7046029254386353131
  %154 = lshr i64 %153, 20
  br label %155

155:                                              ; preds = %155, %148
  %156 = phi i64 [ %154, %148 ], [ %162, %155 ]
  %157 = and i64 %156, %151
  %158 = shl i64 %157, 4
  %159 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %160 = load ptr, ptr %159, align 8, !tbaa !36
  %161 = icmp eq ptr %160, null
  %162 = add i64 %157, 1
  br i1 %161, label %163, label %155, !llvm.loop !40

163:                                              ; preds = %155
  %164 = getelementptr inbounds nuw i8, ptr %152, i64 %158
  %165 = inttoptr i64 %150 to ptr
  store ptr %165, ptr %164, align 8, !tbaa !36
  %166 = getelementptr inbounds nuw i8, ptr %164, i64 8
  store ptr %118, ptr %166, align 8, !tbaa !36
  %167 = load i64, ptr @lowest, align 8, !tbaa !26
  %168 = icmp ugt i64 %167, %149
  br i1 %168, label %169, label %170

169:                                              ; preds = %163
  store i64 %149, ptr @lowest, align 8, !tbaa !26
  br label %170

170:                                              ; preds = %169, %163
  %171 = add i64 %149, 65536
  %172 = load i64, ptr @highest, align 8, !tbaa !26
  %173 = icmp ugt i64 %171, %172
  br i1 %173, label %174, label %175

174:                                              ; preds = %170
  store i64 %171, ptr @highest, align 8, !tbaa !26
  br label %175

175:                                              ; preds = %174, %170
  store i64 %141, ptr @table_used, align 8, !tbaa !26
  br label %176

176:                                              ; preds = %175, %145
  %177 = phi ptr [ null, %175 ], [ %147, %145 ]
  %178 = phi ptr [ %138, %175 ], [ %146, %145 ]
  %179 = and i64 %125, 3
  %180 = icmp eq i64 %179, 0
  br i1 %180, label %190, label %181

181:                                              ; preds = %176, %181
  %182 = phi ptr [ %187, %181 ], [ %177, %176 ]
  %183 = phi i64 [ %185, %181 ], [ %125, %176 ]
  %184 = phi i64 [ %188, %181 ], [ 0, %176 ]
  %185 = add i64 %183, -1
  %186 = mul i64 %185, %121
  %187 = getelementptr inbounds nuw i8, ptr %178, i64 %186
  store ptr %182, ptr %187, align 8, !tbaa !44
  %188 = add i64 %184, 1
  %189 = icmp eq i64 %188, %179
  br i1 %189, label %190, label %181, !llvm.loop !46

190:                                              ; preds = %181, %176
  %191 = phi ptr [ %177, %176 ], [ %187, %181 ]
  %192 = phi i64 [ %125, %176 ], [ %185, %181 ]
  %193 = add nsw i32 %124, -1
  %194 = icmp ult i32 %193, 3
  br i1 %194, label %211, label %195

195:                                              ; preds = %190, %195
  %196 = phi ptr [ %209, %195 ], [ %191, %190 ]
  %197 = phi i64 [ %207, %195 ], [ %192, %190 ]
  %198 = add i64 %197, -1
  %199 = mul i64 %198, %121
  %200 = getelementptr inbounds nuw i8, ptr %178, i64 %199
  store ptr %196, ptr %200, align 8, !tbaa !44
  %201 = add i64 %197, -2
  %202 = mul i64 %201, %121
  %203 = getelementptr inbounds nuw i8, ptr %178, i64 %202
  store ptr %200, ptr %203, align 8, !tbaa !44
  %204 = add i64 %197, -3
  %205 = mul i64 %204, %121
  %206 = getelementptr inbounds nuw i8, ptr %178, i64 %205
  store ptr %203, ptr %206, align 8, !tbaa !44
  %207 = add i64 %197, -4
  %208 = mul i64 %207, %121
  %209 = getelementptr inbounds nuw i8, ptr %178, i64 %208
  store ptr %206, ptr %209, align 8, !tbaa !44
  %210 = icmp eq i64 %207, 0
  br i1 %210, label %211, label %195, !llvm.loop !48

211:                                              ; preds = %195, %190
  store ptr %178, ptr %83, align 8, !tbaa !42
  br label %212

212:                                              ; preds = %86, %211
  %213 = phi i64 [ %89, %86 ], [ %121, %211 ]
  %214 = phi ptr [ %84, %86 ], [ %178, %211 ]
  %215 = load ptr, ptr %214, align 8, !tbaa !44
  store ptr %215, ptr %83, align 8, !tbaa !42
  br label %216

216:                                              ; preds = %74, %37, %212
  %217 = phi i64 [ %213, %212 ], [ %3, %37 ], [ %3, %74 ]
  %218 = phi ptr [ %214, %212 ], [ %38, %37 ], [ %30, %74 ]
  %219 = load i64, ptr @allocated, align 8, !tbaa !26
  %220 = add i64 %219, %217
  store i64 %220, ptr @allocated, align 8, !tbaa !26
  br i1 %1, label %221, label %222

221:                                              ; preds = %216
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %218, i8 noundef 0, i64 noundef %217, i1 noundef false) #45
  br label %222

222:                                              ; preds = %221, %216
  ret ptr %218
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nocallback nofree nounwind memory(argmem: readwrite)
declare ptr @__memcpy_chk(ptr noalias noundef writeonly, ptr noalias noundef readonly captures(none), i64 noundef, i64 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @copy_part(ptr noundef readonly captures(none) %0, i64 noundef %1) unnamed_addr #6 {
  %3 = add i64 %1, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef align 1 %0, i64 noundef %1, i1 noundef false) #45
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 %1
  store i8 0, ptr %5, align 1, !tbaa !19
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_int_text(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %59 = add i64 %58, 1
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %60, ptr noundef nonnull readonly align 16 %3, i64 noundef %58, i1 noundef false) #45
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %58
  store i8 0, ptr %61, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #45
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %5, ptr noundef nonnull readonly align 16 %2, i64 noundef %3, i1 noundef false) #45
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.160, i32 noundef 15, double noundef %1)
  %4 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #45
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.160, i32 noundef 16, double noundef %1)
  %8 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #45
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.160, i32 noundef 17, double noundef %1)
  %12 = tail call double @"\01_strtod"(ptr noundef %0, ptr noundef null) #45
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.161) #45
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.162, i64 3, i1 false)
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
  %4 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = call i32 @vsnprintf(ptr %0, i64 %1, ptr %2, ptr nonnull %4)
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i32 %5
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_pad(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i8, ptr %0, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %9

6:                                                ; preds = %9, %3
  %7 = phi i64 [ 0, %3 ], [ %15, %9 ]
  %8 = icmp slt i64 %7, %1
  br i1 %8, label %19, label %34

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
  br i1 %18, label %6, label %9, !llvm.loop !54

19:                                               ; preds = %6
  %20 = sub nsw i64 %1, %7
  switch i64 %2, label %23 [
    i64 1, label %24
    i64 2, label %21
  ]

21:                                               ; preds = %19
  %22 = sdiv i64 %20, 2
  br label %24

23:                                               ; preds = %19
  br label %24

24:                                               ; preds = %19, %23, %21
  %25 = phi i64 [ %20, %19 ], [ %22, %21 ], [ 0, %23 ]
  %26 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %27 = add i64 %26, %20
  %28 = add i64 %27, 1
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef %28, i1 noundef zeroext false)
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %29, i8 noundef 32, i64 noundef %25, i1 noundef false) #45
  %30 = getelementptr inbounds i8, ptr %29, i64 %25
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %30, ptr noundef nonnull align 1 %0, i64 noundef %26, i1 noundef false) #45
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %26
  %32 = sub nsw i64 %20, %25
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %31, i8 noundef 32, i64 noundef %32, i1 noundef false) #45
  %33 = getelementptr inbounds nuw i8, ptr %29, i64 %27
  store i8 0, ptr %33, align 1, !tbaa !19
  br label %34

34:                                               ; preds = %6, %24
  %35 = phi ptr [ %29, %24 ], [ %0, %6 ]
  ret ptr %35
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_build(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #45
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !55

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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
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
  br i1 %77, label %78, label %64, !llvm.loop !56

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
  br i1 %91, label %92, label %83, !llvm.loop !57

92:                                               ; preds = %83, %78, %54
  %93 = phi i64 [ %55, %54 ], [ %61, %78 ], [ %89, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %101

94:                                               ; preds = %32
  %95 = load double, ptr %37, align 8
  call fastcc void @write_dec(ptr noundef %34, double noundef %95)
  %96 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %34) #45
  br label %101

97:                                               ; preds = %32
  %98 = load i64, ptr %37, align 8, !tbaa !20
  %99 = inttoptr i64 %98 to ptr
  %100 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %99) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %34, ptr noundef nonnull align 1 %99, i64 noundef %100, i1 noundef false) #45
  br label %101

101:                                              ; preds = %92, %97, %94
  %102 = phi i64 [ %93, %92 ], [ %100, %97 ], [ %96, %94 ]
  %103 = getelementptr inbounds nuw i8, ptr %34, i64 %102
  %104 = add nuw nsw i64 %33, 1
  %105 = icmp eq i64 %104, %0
  br i1 %105, label %30, label %32, !llvm.loop !58

106:                                              ; preds = %7, %30
  %107 = phi ptr [ %5, %7 ], [ %103, %30 ]
  %108 = ptrtoint ptr %107 to i64
  %109 = ptrtoint ptr %5 to i64
  %110 = sub i64 %108, %109
  %111 = add i64 %110, 1
  %112 = call fastcc ptr @rt_alloc(i64 noundef %111, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %112, ptr noundef nonnull readonly align 16 %5, i64 noundef %110, i1 noundef false) #45
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 %110
  store i8 0, ptr %113, align 1, !tbaa !19
  br label %114

114:                                              ; preds = %30, %106
  %115 = phi ptr [ %112, %106 ], [ %29, %30 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %115
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: nounwind uwtable
define internal ptr @rt_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %28, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %29 = add nuw nsw i64 %25, 1
  %30 = add i64 %26, 1
  %31 = icmp eq i64 %30, %15
  br i1 %31, label %32, label %24, !llvm.loop !59

32:                                               ; preds = %24, %19
  %33 = getelementptr inbounds nuw i8, ptr %14, i64 %12
  store i8 0, ptr %33, align 1, !tbaa !19
  br label %51

34:                                               ; preds = %34, %17
  %35 = phi i64 [ 0, %17 ], [ %48, %34 ]
  %36 = phi i64 [ 0, %17 ], [ %49, %34 ]
  %37 = mul i64 %35, %3
  %38 = getelementptr inbounds nuw i8, ptr %14, i64 %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %38, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %39 = or disjoint i64 %35, 1
  %40 = mul i64 %39, %3
  %41 = getelementptr inbounds nuw i8, ptr %14, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %41, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %42 = or disjoint i64 %35, 2
  %43 = mul i64 %42, %3
  %44 = getelementptr inbounds nuw i8, ptr %14, i64 %43
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %44, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %45 = or disjoint i64 %35, 3
  %46 = mul i64 %45, %3
  %47 = getelementptr inbounds nuw i8, ptr %14, i64 %46
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %47, ptr noundef nonnull align 1 %0, i64 noundef %3, i1 noundef false) #45
  %48 = add nuw nsw i64 %35, 4
  %49 = add i64 %36, 4
  %50 = icmp eq i64 %49, %18
  br i1 %50, label %19, label %34, !llvm.loop !60

51:                                               ; preds = %2, %32
  %52 = phi ptr [ %14, %32 ], [ @.str.9, %2 ]
  ret ptr %52
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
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
  br i1 %13, label %14, label %4, !llvm.loop !61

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
  br i1 %15, label %16, label %6, !llvm.loop !61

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
  br i1 %28, label %38, label %29, !llvm.loop !62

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
  br i1 %37, label %33, label %25, !llvm.loop !63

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
  br i1 %46, label %42, label %47, !llvm.loop !63

47:                                               ; preds = %42, %38
  %48 = phi ptr [ %35, %38 ], [ %41, %42 ]
  %49 = phi ptr [ %35, %38 ], [ %44, %42 ]
  %50 = ptrtoint ptr %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = sub i64 %50, %51
  %53 = add i64 %52, 1
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %54, ptr noundef nonnull readonly align 1 %48, i64 noundef %52, i1 noundef false) #45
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
  br i1 %15, label %16, label %6, !llvm.loop !61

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
  br i1 %34, label %35, label %46, !llvm.loop !62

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
  br i1 %45, label %41, label %33, !llvm.loop !63

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !62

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
  br i1 %62, label %58, label %50, !llvm.loop !63

63:                                               ; preds = %50, %52
  %64 = phi ptr [ %55, %52 ], [ %60, %50 ]
  %65 = ptrtoint ptr %64 to i64
  %66 = ptrtoint ptr %48 to i64
  %67 = sub i64 %65, %66
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @rt_alloc(i64 noundef %68, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %69, ptr noundef nonnull readonly align 1 %48, i64 noundef %67, i1 noundef false) #45
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 %67
  store i8 0, ptr %70, align 1, !tbaa !19
  br label %71

71:                                               ; preds = %16, %63
  %72 = phi ptr [ %69, %63 ], [ @.str.9, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #45
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = sub i64 0, %4
  %9 = getelementptr inbounds i8, ptr %7, i64 %8
  %10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %9, ptr noundef nonnull dereferenceable(1) %1) #45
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
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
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
  %21 = load <2 x i8>, ptr %19, align 1, !tbaa !19
  %22 = load <2 x i8>, ptr %20, align 1, !tbaa !19
  %23 = icmp sgt <2 x i8> %21, splat (i8 -65)
  %24 = icmp sgt <2 x i8> %22, splat (i8 -65)
  %25 = zext <2 x i1> %23 to <2 x i64>
  %26 = zext <2 x i1> %24 to <2 x i64>
  %27 = add <2 x i64> %17, %25
  %28 = add <2 x i64> %18, %26
  %29 = add nuw i64 %16, 4
  %30 = icmp eq i64 %29, %13
  br i1 %30, label %31, label %15, !llvm.loop !64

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
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp sgt i8 %41, -65
  %43 = zext i1 %42 to i64
  %44 = add nuw nsw i64 %39, %43
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 1
  %46 = icmp eq ptr %45, %4
  br i1 %46, label %47, label %38, !llvm.loop !65

47:                                               ; preds = %38, %31, %7, %2
  %48 = phi i64 [ -1, %2 ], [ 0, %7 ], [ %33, %31 ], [ %44, %38 ]
  ret i64 %48
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_replace(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #45
  %6 = icmp eq i64 %4, 0
  br i1 %6, label %44, label %7

7:                                                ; preds = %3
  %8 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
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
  %17 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %1) #45
  %18 = icmp eq ptr %17, null
  br i1 %18, label %10, label %12, !llvm.loop !66

19:                                               ; preds = %10
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %21 = sub i64 %5, %4
  %22 = mul i64 %21, %15
  %23 = add i64 %22, 1
  %24 = add i64 %23, %20
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext false)
  %26 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %34, ptr noundef nonnull align 1 %35, i64 noundef %38, i1 noundef false) #45
  %39 = getelementptr inbounds i8, ptr %34, i64 %38
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %39, ptr noundef nonnull align 1 %2, i64 noundef %5, i1 noundef false) #45
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %5
  %41 = getelementptr inbounds nuw i8, ptr %33, i64 %4
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #45
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !67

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
  br label %2, !llvm.loop !68

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #45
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
  br i1 %17, label %18, label %10, !llvm.loop !69

18:                                               ; preds = %15, %10, %7
  %19 = phi i64 [ 0, %7 ], [ %11, %10 ], [ 0, %15 ]
  %20 = add i64 %19, 1
  %21 = tail call fastcc ptr @rt_alloc(i64 noundef %20, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %3, i64 noundef %19, i1 noundef false) #45
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %19
  store i8 0, ptr %22, align 1, !tbaa !19
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #45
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
  br i1 %18, label %19, label %8, !llvm.loop !70

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #45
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
  br i1 %18, label %19, label %8, !llvm.loop !70

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
  %3 = add i64 %2, 1
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef %3, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %4, ptr noundef nonnull readonly align 1 %0, i64 noundef %2, i1 noundef false) #45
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
  br i1 %35, label %8, label %9, !llvm.loop !71
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = tail call ptr @__error() #45
  store i32 0, ptr %4, align 4, !tbaa !6
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10)
  %6 = load ptr, ptr %3, align 8, !tbaa !15
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = tail call ptr @__error() #45
  %10 = load i32, ptr %9, align 4, !tbaa !6
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %8
  %13 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.10) #45
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %12, %8, %2
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %1) #60
  unreachable

20:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = call double @"\01_strtod"(ptr noundef %0, ptr noundef nonnull %3) #45
  %5 = load ptr, ptr %3, align 8, !tbaa !15
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.10) #45
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !19
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.12)
  call void @rt_fail(ptr noundef %14, i32 noundef %1) #60
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret double %4
}

declare double @"\01_strtod"(ptr noundef, ptr noundef) local_unnamed_addr #10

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
  store i64 %1, ptr %13, align 8, !tbaa !72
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
  store ptr %19, ptr %22, align 8, !tbaa !75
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
  %2 = load i64, ptr %0, align 8, !tbaa !76
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !77
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !20
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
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
  %12 = load ptr, ptr %11, align 8, !tbaa !77
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = load i64, ptr %0, align 8, !tbaa !76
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
  %16 = load ptr, ptr %15, align 8, !tbaa !77
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !76
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !78
  %6 = icmp eq i64 %3, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %8 = load i64, ptr %0, align 8, !tbaa !76
  br label %9

9:                                                ; preds = %7, %2
  %10 = phi i64 [ %8, %7 ], [ %3, %2 ]
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !77
  %13 = add nsw i64 %10, 1
  store i64 %13, ptr %0, align 8, !tbaa !76
  %14 = getelementptr inbounds i64, ptr %12, i64 %10
  store i64 %1, ptr %14, align 8, !tbaa !20
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(none) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !78
  %4 = icmp eq i64 %3, 0
  %5 = shl nsw i64 %3, 1
  %6 = select i1 %4, i64 4, i64 %5
  %7 = shl i64 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !72
  %10 = icmp ne i64 %9, 0
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %10)
  %12 = load i64, ptr %0, align 8, !tbaa !76
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !77
  %17 = shl i64 %12, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %11, ptr noundef align 1 %16, i64 noundef %17, i1 noundef false) #45
  br label %18

18:                                               ; preds = %14, %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr %11, ptr %19, align 8, !tbaa !77
  store i64 %6, ptr %2, align 8, !tbaa !78
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %1, align 8, !tbaa !76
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
  %12 = load ptr, ptr %6, align 8, !tbaa !77
  %13 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = load i64, ptr %0, align 8, !tbaa !76
  %16 = load i64, ptr %7, align 8, !tbaa !78
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %19 = load i64, ptr %0, align 8, !tbaa !76
  br label %20

20:                                               ; preds = %10, %18
  %21 = phi i64 [ %19, %18 ], [ %15, %10 ]
  %22 = load ptr, ptr %8, align 8, !tbaa !77
  %23 = add nsw i64 %21, 1
  store i64 %23, ptr %0, align 8, !tbaa !76
  %24 = getelementptr inbounds i64, ptr %22, i64 %21
  store i64 %14, ptr %24, align 8, !tbaa !20
  %25 = add nuw nsw i64 %11, 1
  %26 = icmp eq i64 %25, %3
  br i1 %26, label %9, label %10, !llvm.loop !79
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !78
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %3
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %0, align 8, !tbaa !76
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
  %19 = load ptr, ptr %18, align 8, !tbaa !77
  %20 = add nsw i64 %11, 1
  store i64 %20, ptr %0, align 8, !tbaa !76
  %21 = getelementptr inbounds i64, ptr %19, i64 %11
  store i64 %2, ptr %21, align 8, !tbaa !20
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !76
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %23, ptr noundef align 1 %22, i64 noundef %27, i1 noundef false) #45
  %28 = load ptr, ptr %18, align 8, !tbaa !77
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !20
  ret void
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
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
  %12 = load ptr, ptr %11, align 8, !tbaa !77
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !76
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %13, ptr noundef nonnull align 1 %16, i64 noundef %18, i1 noundef false) #45
  %19 = load ptr, ptr %11, align 8, !tbaa !77
  %20 = load i64, ptr %0, align 8, !tbaa !76
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !20
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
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
  %21 = load i64, ptr %20, align 8, !tbaa !72
  %22 = add i64 %19, -1
  %23 = icmp ult i64 %22, 8
  %24 = shl i64 %19, 3
  %25 = add i64 %24, 32
  %26 = select i1 %23, i64 %25, i64 32
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !72
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !75
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !20
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !20
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !20
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !75
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !20
  br i1 %17, label %40, label %47

40:                                               ; preds = %30, %35
  %41 = phi ptr [ %32, %30 ], [ %36, %35 ]
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !77
  %44 = getelementptr inbounds i64, ptr %43, i64 %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %41, ptr noundef align 1 %44, i64 noundef %24, i1 noundef false) #45
  br label %47

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %46, align 8, !tbaa !20
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !76
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %33

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !77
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
  %17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %16, ptr noundef nonnull dereferenceable(1) %10) #45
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
  br i1 %32, label %33, label %11, !llvm.loop !80

33:                                               ; preds = %27, %30, %3
  %34 = phi i64 [ -1, %3 ], [ -1, %30 ], [ %12, %27 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !76
  %5 = and i64 %2, 4
  %6 = icmp eq i64 %5, 0
  %7 = and i64 %2, -5
  %8 = tail call ptr @rt_list_slice(ptr noundef nonnull %0, i64 noundef 0, i64 noundef %4)
  %9 = tail call ptr @rt_list_slice(ptr noundef %1, i64 noundef 0, i64 noundef %4)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load i64, ptr %10, align 8, !tbaa !72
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
  store i64 %11, ptr %22, align 8, !tbaa !72
  %23 = icmp eq i64 %4, 0
  br i1 %23, label %24, label %31

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store i64 0, ptr %25, align 8, !tbaa !20
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !72
  %28 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 24
  store i64 %27, ptr %29, align 8, !tbaa !72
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
  store ptr %35, ptr %38, align 8, !tbaa !75
  %39 = getelementptr inbounds nuw i8, ptr %17, i64 %36
  store i64 %37, ptr %39, align 8, !tbaa !20
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %41 = load i64, ptr %40, align 8, !tbaa !72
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
  store i64 %41, ptr %47, align 8, !tbaa !72
  %48 = icmp ne i64 %41, 0
  %49 = tail call fastcc ptr @rt_alloc(i64 noundef %14, i1 noundef zeroext %48)
  br label %50

50:                                               ; preds = %43, %46
  %51 = phi ptr [ %49, %46 ], [ %44, %43 ]
  %52 = phi i64 [ 8, %46 ], [ 24, %43 ]
  %53 = phi i64 [ %4, %46 ], [ %41, %43 ]
  %54 = getelementptr inbounds nuw i8, ptr %42, i64 16
  store ptr %51, ptr %54, align 8, !tbaa !75
  %55 = getelementptr inbounds nuw i8, ptr %42, i64 %52
  store i64 %53, ptr %55, align 8, !tbaa !20
  %56 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !77
  %58 = icmp sgt i64 %4, 1
  br i1 %58, label %59, label %141

59:                                               ; preds = %50
  %60 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !77
  %62 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %63 = load ptr, ptr %62, align 8, !tbaa !77
  %64 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %65 = load ptr, ptr %64, align 8, !tbaa !77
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
  br i1 %76, label %66, label %73, !llvm.loop !81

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
  br i1 %90, label %77, label %75, !llvm.loop !82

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
  %107 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %105, ptr noundef nonnull dereferenceable(1) %106) #45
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
  br i1 %139, label %88, label %92, !llvm.loop !83

140:                                              ; preds = %73
  store i64 %4, ptr %17, align 8, !tbaa !76
  br label %141

141:                                              ; preds = %24, %50, %73, %140
  %142 = phi ptr [ %17, %140 ], [ %8, %73 ], [ %8, %50 ], [ %8, %24 ]
  ret ptr %142
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !76
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !72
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
  store i64 %4, ptr %15, align 8, !tbaa !72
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
  store ptr %21, ptr %24, align 8, !tbaa !75
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = load i64, ptr %0, align 8, !tbaa !76
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %31, label %36

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !77
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !77
  br label %38

36:                                               ; preds = %38, %25
  %37 = phi i64 [ %29, %25 ], [ %47, %38 ]
  store i64 %37, ptr %10, align 8, !tbaa !76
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
  %47 = load i64, ptr %0, align 8, !tbaa !76
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !84
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = load i64, ptr %0, align 8, !tbaa !76
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !77
  %9 = load i64, ptr %8, align 8, !tbaa !20
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #45
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext false)
  %17 = load i64, ptr %0, align 8, !tbaa !76
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !77
  %22 = load i64, ptr %21, align 8, !tbaa !20
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #45
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %16, ptr noundef nonnull align 1 %23, i64 noundef %24, i1 noundef false) #45
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !76
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !20
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #45
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !85

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !19
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef nonnull align 1 %1, i64 noundef %3, i1 noundef false) #45
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !77
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !20
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #45
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %44, ptr noundef nonnull align 1 %48, i64 noundef %49, i1 noundef false) #45
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 %49
  %51 = add nuw nsw i64 %42, 1
  %52 = load i64, ptr %0, align 8, !tbaa !76
  %53 = icmp slt i64 %51, %52
  br i1 %53, label %41, label %39, !llvm.loop !87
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
  %6 = load i64, ptr %0, align 8, !tbaa !76
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = icmp sgt i64 %6, 1
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !77
  br label %20

13:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %4) #60
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !77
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
  %30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %28, ptr noundef nonnull dereferenceable(1) %29) #45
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
  br i1 %48, label %14, label %20, !llvm.loop !88
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #23 {
  %2 = load i64, ptr %0, align 8, !tbaa !76
  %3 = icmp sgt i64 %2, 0
  br i1 %3, label %4, label %29

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !77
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
  br i1 %21, label %22, label %10, !llvm.loop !89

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
  br i1 %38, label %29, label %31, !llvm.loop !90
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #60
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #60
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
  %36 = tail call fastcc ptr @rt_alloc(i64 noundef %35, i1 noundef zeroext true)
  br i1 %32, label %37, label %40

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 %30, ptr %39, align 8, !tbaa !20
  br label %47

40:                                               ; preds = %29
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 24
  store i64 0, ptr %41, align 8, !tbaa !72
  %42 = icmp eq i64 %30, 0
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 0, ptr %44, align 8, !tbaa !20
  br label %77

45:                                               ; preds = %40
  %46 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  br label %47

47:                                               ; preds = %45, %37
  %48 = phi ptr [ %46, %45 ], [ %38, %37 ]
  %49 = phi i64 [ 8, %45 ], [ 24, %37 ]
  %50 = phi i64 [ %30, %45 ], [ 0, %37 ]
  %51 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store ptr %48, ptr %51, align 8, !tbaa !75
  %52 = getelementptr inbounds nuw i8, ptr %36, i64 %49
  store i64 %50, ptr %52, align 8, !tbaa !20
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
  store <2 x i64> %66, ptr %68, align 8, !tbaa !20
  store <2 x i64> %67, ptr %69, align 8, !tbaa !20
  %70 = add nuw i64 %61, 4
  %71 = add <2 x i64> %62, splat (i64 4)
  %72 = icmp eq i64 %70, %55
  br i1 %72, label %73, label %60, !llvm.loop !91

73:                                               ; preds = %60
  %74 = icmp eq i64 %30, %55
  br i1 %74, label %77, label %75

75:                                               ; preds = %47, %73
  %76 = phi i64 [ 0, %47 ], [ %55, %73 ]
  br label %78

77:                                               ; preds = %78, %73, %43
  store i64 %30, ptr %36, align 8, !tbaa !76
  ret ptr %36

78:                                               ; preds = %75, %78
  %79 = phi i64 [ %83, %78 ], [ %76, %75 ]
  %80 = mul nsw i64 %79, %2
  %81 = add nsw i64 %80, %0
  %82 = getelementptr inbounds nuw i64, ptr %48, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !20
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %30
  br i1 %84, label %77, label %78, !llvm.loop !92
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_characters(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  store i64 1, ptr %13, align 8, !tbaa !72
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
  store ptr %18, ptr %21, align 8, !tbaa !75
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
  br i1 %38, label %34, label %39, !llvm.loop !63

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
  store i8 %32, ptr %48, align 2, !tbaa !19
  %49 = load i8, ptr %33, align 1, !tbaa !19
  %50 = sext i8 %49 to i64
  %51 = getelementptr inbounds [2 x i8], ptr @rt_characters.single, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = load i64, ptr %8, align 8, !tbaa !76
  %54 = load i64, ptr %29, align 8, !tbaa !78
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 noundef %42, i1 noundef false) #45
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = ptrtoint ptr %58 to i64
  %61 = load i64, ptr %8, align 8, !tbaa !76
  %62 = load i64, ptr %29, align 8, !tbaa !78
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %67

64:                                               ; preds = %56, %46
  %65 = phi i64 [ %52, %46 ], [ %60, %56 ]
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %66 = load i64, ptr %8, align 8, !tbaa !76
  br label %67

67:                                               ; preds = %64, %56, %46
  %68 = phi i64 [ %53, %46 ], [ %61, %56 ], [ %66, %64 ]
  %69 = phi i64 [ %52, %46 ], [ %60, %56 ], [ %65, %64 ]
  %70 = load ptr, ptr %30, align 8, !tbaa !77
  %71 = add nsw i64 %68, 1
  store i64 %71, ptr %8, align 8, !tbaa !76
  %72 = getelementptr inbounds i64, ptr %70, i64 %68
  store i64 %69, ptr %72, align 8, !tbaa !20
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !93

76:                                               ; preds = %67, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_bytes(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  store i64 0, ptr %13, align 8, !tbaa !72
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
  store ptr %18, ptr %21, align 8, !tbaa !75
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
  %35 = load i64, ptr %8, align 8, !tbaa !76
  %36 = load i64, ptr %29, align 8, !tbaa !78
  %37 = icmp eq i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %31
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %39 = load i64, ptr %8, align 8, !tbaa !76
  br label %40

40:                                               ; preds = %31, %38
  %41 = phi i64 [ %39, %38 ], [ %35, %31 ]
  %42 = load ptr, ptr %30, align 8, !tbaa !77
  %43 = add nsw i64 %41, 1
  store i64 %43, ptr %8, align 8, !tbaa !76
  %44 = getelementptr inbounds i64, ptr %42, i64 %41
  store i64 %34, ptr %44, align 8, !tbaa !20
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !19
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !94

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #60
  unreachable

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !72
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 16
  br label %33

15:                                               ; preds = %48, %7
  %16 = phi ptr [ %0, %7 ], [ %53, %48 ]
  %17 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %16) #45
  %18 = add i64 %17, 1
  %19 = tail call fastcc ptr @rt_alloc(i64 noundef %18, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %19, ptr noundef nonnull readonly align 1 %16, i64 noundef %17, i1 noundef false) #45
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 %17
  store i8 0, ptr %20, align 1, !tbaa !19
  %21 = load i64, ptr %8, align 8, !tbaa !76
  %22 = load i64, ptr %10, align 8, !tbaa !78
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %24, label %26

24:                                               ; preds = %15
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %25 = load i64, ptr %8, align 8, !tbaa !76
  br label %26

26:                                               ; preds = %15, %24
  %27 = phi i64 [ %25, %24 ], [ %21, %15 ]
  %28 = ptrtoint ptr %19 to i64
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !77
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %8, align 8, !tbaa !76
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
  %40 = tail call fastcc ptr @rt_alloc(i64 noundef %39, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %40, ptr noundef nonnull readonly align 1 %35, i64 noundef %38, i1 noundef false) #45
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 %38
  store i8 0, ptr %41, align 1, !tbaa !19
  %42 = ptrtoint ptr %40 to i64
  %43 = load i64, ptr %8, align 8, !tbaa !76
  %44 = load i64, ptr %10, align 8, !tbaa !78
  %45 = icmp eq i64 %43, %44
  br i1 %45, label %46, label %48

46:                                               ; preds = %33
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %47 = load i64, ptr %8, align 8, !tbaa !76
  br label %48

48:                                               ; preds = %33, %46
  %49 = phi i64 [ %47, %46 ], [ %43, %33 ]
  %50 = load ptr, ptr %14, align 8, !tbaa !77
  %51 = add nsw i64 %49, 1
  store i64 %51, ptr %8, align 8, !tbaa !76
  %52 = getelementptr inbounds i64, ptr %50, i64 %49
  store i64 %42, ptr %52, align 8, !tbaa !20
  %53 = getelementptr inbounds nuw i8, ptr %34, i64 %4
  %54 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %53, ptr noundef nonnull dereferenceable(1) %1) #45
  %55 = icmp eq ptr %54, null
  br i1 %55, label %15, label %33, !llvm.loop !95
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !72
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
  br label %9, !llvm.loop !96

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
  br label %18, !llvm.loop !97

24:                                               ; preds = %18, %18, %18, %18, %18, %18, %18
  %25 = icmp ugt ptr %20, %11
  br i1 %25, label %26, label %45

26:                                               ; preds = %24
  %27 = ptrtoint ptr %20 to i64
  %28 = ptrtoint ptr %11 to i64
  %29 = sub i64 %27, %28
  %30 = add i64 %29, 1
  %31 = tail call fastcc ptr @rt_alloc(i64 noundef %30, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %31, ptr noundef nonnull readonly align 1 %11, i64 noundef %29, i1 noundef false) #45
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 %29
  store i8 0, ptr %32, align 1, !tbaa !19
  %33 = ptrtoint ptr %31 to i64
  %34 = load i64, ptr %2, align 8, !tbaa !76
  %35 = load i64, ptr %4, align 8, !tbaa !78
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %2, align 8, !tbaa !76
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %8, align 8, !tbaa !77
  %42 = add nsw i64 %40, 1
  store i64 %42, ptr %2, align 8, !tbaa !76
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
  store i64 1, ptr %3, align 8, !tbaa !72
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %23, ptr noundef nonnull readonly align 1 %10, i64 noundef %21, i1 noundef false) #45
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %21
  store i8 0, ptr %24, align 1, !tbaa !19
  %25 = ptrtoint ptr %23 to i64
  %26 = load i64, ptr %2, align 8, !tbaa !76
  %27 = load i64, ptr %4, align 8, !tbaa !78
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %2, align 8, !tbaa !76
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !77
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %2, align 8, !tbaa !76
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !19
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !98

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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #60
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !72
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !20
  %11 = load i64, ptr %7, align 8, !tbaa !76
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
  %22 = load ptr, ptr %14, align 8, !tbaa !77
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
  br i1 %37, label %38, label %28, !llvm.loop !61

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
  %46 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #45
  %47 = add i64 %46, 2
  %48 = tail call fastcc ptr @rt_alloc(i64 noundef %47, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %48, ptr noundef nonnull readonly align 1 %19, i64 noundef %46, i1 noundef false) #45
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #45
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #45
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %54, ptr noundef nonnull readonly align 1 %48, i64 noundef %50, i1 noundef false) #45
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %50
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %55, ptr noundef nonnull readonly align 1 %25, i64 noundef %52, i1 noundef false) #45
  br label %68

56:                                               ; preds = %41
  %57 = ptrtoint ptr %19 to i64
  %58 = load i64, ptr %8, align 8, !tbaa !76
  %59 = load i64, ptr %10, align 8, !tbaa !78
  %60 = icmp eq i64 %58, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %56
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %62 = load i64, ptr %8, align 8, !tbaa !76
  br label %63

63:                                               ; preds = %56, %61
  %64 = phi i64 [ %62, %61 ], [ %58, %56 ]
  %65 = load ptr, ptr %15, align 8, !tbaa !77
  %66 = add nsw i64 %64, 1
  store i64 %66, ptr %8, align 8, !tbaa !76
  %67 = getelementptr inbounds i64, ptr %65, i64 %64
  store i64 %57, ptr %67, align 8, !tbaa !20
  br label %68

68:                                               ; preds = %63, %38, %45
  %69 = phi i64 [ %43, %45 ], [ %39, %38 ], [ %39, %63 ]
  %70 = phi ptr [ %54, %45 ], [ %25, %38 ], [ %25, %63 ]
  %71 = add nuw nsw i64 %21, 1
  %72 = load i64, ptr %7, align 8, !tbaa !76
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %18, label %16, !llvm.loop !99

74:                                               ; preds = %16
  %75 = ptrtoint ptr %70 to i64
  %76 = load i64, ptr %8, align 8, !tbaa !76
  %77 = load i64, ptr %10, align 8, !tbaa !78
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %80 = load i64, ptr %8, align 8, !tbaa !76
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !77
  %85 = add nsw i64 %82, 1
  store i64 %85, ptr %8, align 8, !tbaa !76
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
  store i64 1, ptr %3, align 8, !tbaa !72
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
  br label %9, !llvm.loop !100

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
  br label %32, !llvm.loop !101

65:                                               ; preds = %45
  br i1 %47, label %66, label %85

66:                                               ; preds = %55, %65
  %67 = ptrtoint ptr %34 to i64
  %68 = ptrtoint ptr %31 to i64
  %69 = sub i64 %67, %68
  %70 = add i64 %69, 1
  %71 = tail call fastcc ptr @rt_alloc(i64 noundef %70, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %31, i64 noundef %69, i1 noundef false) #45
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %69
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %2, align 8, !tbaa !76
  %75 = load i64, ptr %4, align 8, !tbaa !78
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %2, align 8, !tbaa !76
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %8, align 8, !tbaa !77
  %82 = add nsw i64 %80, 1
  store i64 %82, ptr %2, align 8, !tbaa !76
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
  store i64 %0, ptr %4, align 8, !tbaa !102
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !106
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !102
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
  br i1 %19, label %22, label %10, !llvm.loop !107

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !108
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %72, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !109
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !110
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %72, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !111
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = sext i32 %46 to i64
  %49 = getelementptr %struct.Entry, ptr %43, i64 %48
  %50 = getelementptr i8, ptr %49, i64 -8
  %51 = load i64, ptr %50, align 8, !tbaa !112
  %52 = icmp eq i64 %51, %27
  br i1 %52, label %53, label %62

53:                                               ; preds = %45
  %54 = getelementptr i8, ptr %49, i64 -24
  %55 = load i64, ptr %54, align 8, !tbaa !114
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %53
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #45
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
  br label %217

72:                                               ; preds = %62, %30, %22, %68
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !115
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !116
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %83, label %78

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !111
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %82 = load ptr, ptr %81, align 8, !tbaa !109
  br label %188

83:                                               ; preds = %72
  %84 = shl nsw i64 %28, 1
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 8, %83 ], [ %88, %85 ]
  %87 = icmp slt i64 %86, %84
  %88 = shl i64 %86, 1
  br i1 %87, label %85, label %89, !llvm.loop !117

89:                                               ; preds = %85
  %90 = mul i64 %86, 24
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %92 = load i64, ptr %91, align 8, !tbaa !106
  %93 = icmp ne i64 %92, 0
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef zeroext %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !111
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef zeroext false)
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %98, i8 noundef 0, i64 noundef %97, i1 noundef false) #45
  %99 = load i64, ptr %73, align 8, !tbaa !115
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %114, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !111
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !109
  store i64 %86, ptr %75, align 8, !tbaa !116
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !110
  store i64 0, ptr %73, align 8, !tbaa !115
  br label %188

104:                                              ; preds = %126
  store ptr %94, ptr %95, align 8, !tbaa !111
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !109
  store i64 %86, ptr %75, align 8, !tbaa !116
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !110
  store i64 %128, ptr %73, align 8, !tbaa !115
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
  %120 = load i64, ptr %119, align 8, !tbaa !112
  %121 = icmp eq i64 %120, 0
  br i1 %121, label %126, label %122

122:                                              ; preds = %114
  %123 = add nsw i64 %117, 1
  %124 = getelementptr inbounds %struct.Entry, ptr %94, i64 %117
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %124, ptr noundef nonnull align 8 dereferenceable(24) %118, i64 24, i1 false), !tbaa.struct !118
  %125 = load i64, ptr %73, align 8, !tbaa !115
  br label %126

126:                                              ; preds = %122, %114
  %127 = phi i64 [ %125, %122 ], [ %115, %114 ]
  %128 = phi i64 [ %123, %122 ], [ %117, %114 ]
  %129 = add nuw nsw i64 %116, 1
  %130 = icmp slt i64 %129, %127
  br i1 %130, label %114, label %104, !llvm.loop !119

131:                                              ; preds = %161, %112
  %132 = phi i64 [ 0, %112 ], [ %165, %161 ]
  %133 = phi i64 [ 0, %112 ], [ %166, %161 ]
  %134 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %132
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 16
  %136 = load i64, ptr %135, align 8, !tbaa !112
  %137 = lshr i64 %136, 1
  br label %138

138:                                              ; preds = %138, %131
  %139 = phi i64 [ %137, %131 ], [ %144, %138 ]
  %140 = and i64 %139, %109
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %142 = load i32, ptr %141, align 4, !tbaa !6
  %143 = icmp eq i32 %142, 0
  %144 = add i64 %139, 1
  br i1 %143, label %145, label %138, !llvm.loop !120

145:                                              ; preds = %138
  %146 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %147 = trunc i64 %132 to i32
  %148 = or disjoint i32 %147, 1
  store i32 %148, ptr %146, align 4, !tbaa !6
  %149 = or disjoint i64 %132, 1
  %150 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %149
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load i64, ptr %151, align 8, !tbaa !112
  %153 = lshr i64 %152, 1
  br label %154

154:                                              ; preds = %154, %145
  %155 = phi i64 [ %153, %145 ], [ %160, %154 ]
  %156 = and i64 %155, %109
  %157 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %158 = load i32, ptr %157, align 4, !tbaa !6
  %159 = icmp eq i32 %158, 0
  %160 = add i64 %155, 1
  br i1 %159, label %161, label %154, !llvm.loop !120

161:                                              ; preds = %154
  %162 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %163 = trunc i64 %149 to i32
  %164 = add i32 %163, 1
  store i32 %164, ptr %162, align 4, !tbaa !6
  %165 = add nuw nsw i64 %132, 2
  %166 = add i64 %133, 2
  %167 = icmp eq i64 %166, %113
  br i1 %167, label %168, label %131, !llvm.loop !121

168:                                              ; preds = %161
  %169 = icmp eq i64 %110, 0
  br i1 %169, label %188, label %170

170:                                              ; preds = %168, %108
  %171 = phi i64 [ 0, %108 ], [ %165, %168 ]
  %172 = icmp ne i64 %110, 0
  tail call void @llvm.assume(i1 %172)
  %173 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %171
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  %175 = load i64, ptr %174, align 8, !tbaa !112
  %176 = lshr i64 %175, 1
  br label %177

177:                                              ; preds = %177, %170
  %178 = phi i64 [ %176, %170 ], [ %183, %177 ]
  %179 = and i64 %178, %109
  %180 = getelementptr inbounds nuw i32, ptr %98, i64 %179
  %181 = load i32, ptr %180, align 4, !tbaa !6
  %182 = icmp eq i32 %181, 0
  %183 = add i64 %178, 1
  br i1 %182, label %184, label %177, !llvm.loop !120

184:                                              ; preds = %177
  %185 = getelementptr inbounds nuw i32, ptr %98, i64 %179
  %186 = trunc i64 %171 to i32
  %187 = add i32 %186, 1
  store i32 %187, ptr %185, align 4, !tbaa !6
  br label %188

188:                                              ; preds = %184, %168, %78, %104, %101
  %189 = phi ptr [ %82, %78 ], [ %98, %101 ], [ %98, %104 ], [ %98, %168 ], [ %98, %184 ]
  %190 = phi i64 [ %74, %78 ], [ 0, %101 ], [ %128, %104 ], [ %128, %168 ], [ %128, %184 ]
  %191 = phi ptr [ %80, %78 ], [ %94, %101 ], [ %94, %104 ], [ %94, %168 ], [ %94, %184 ]
  %192 = getelementptr inbounds %struct.Entry, ptr %191, i64 %190
  store i64 %1, ptr %192, align 8, !tbaa !20
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 8
  store i64 0, ptr %193, align 8, !tbaa !20
  %194 = getelementptr inbounds nuw i8, ptr %192, i64 16
  store i64 %27, ptr %194, align 8, !tbaa !20
  %195 = load i64, ptr %73, align 8, !tbaa !115
  %196 = add nsw i64 %195, 1
  store i64 %196, ptr %73, align 8, !tbaa !115
  %197 = getelementptr inbounds %struct.Entry, ptr %191, i64 %195
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 16
  %199 = load i64, ptr %198, align 8, !tbaa !112
  %200 = lshr i64 %199, 1
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %202 = load i64, ptr %201, align 8, !tbaa !110
  %203 = add nsw i64 %202, -1
  br label %204

204:                                              ; preds = %204, %188
  %205 = phi i64 [ %200, %188 ], [ %210, %204 ]
  %206 = and i64 %205, %203
  %207 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %208 = load i32, ptr %207, align 4, !tbaa !6
  %209 = icmp eq i32 %208, 0
  %210 = add i64 %205, 1
  br i1 %209, label %211, label %204, !llvm.loop !120

211:                                              ; preds = %204
  %212 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %213 = trunc i64 %195 to i32
  %214 = add i32 %213, 1
  store i32 %214, ptr %212, align 4, !tbaa !6
  %215 = load i64, ptr %0, align 8, !tbaa !108
  %216 = add nsw i64 %215, 1
  store i64 %216, ptr %0, align 8, !tbaa !108
  br label %217

217:                                              ; preds = %211, %70
  %218 = phi ptr [ %71, %70 ], [ %193, %211 ]
  ret ptr %218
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
  store i64 %2, ptr %9, align 8, !tbaa !72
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
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !102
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
  br i1 %19, label %22, label %10, !llvm.loop !107

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !108
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %68, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !109
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !110
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !6
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %68, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !111
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = add nsw i32 %46, -1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.Entry, ptr %43, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load i64, ptr %51, align 8, !tbaa !112
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %54, label %62

54:                                               ; preds = %45
  %55 = load i64, ptr %50, align 8, !tbaa !114
  %56 = icmp eq i64 %55, %1
  br i1 %56, label %68, label %57

57:                                               ; preds = %54
  br i1 %5, label %62, label %58

58:                                               ; preds = %57
  %59 = inttoptr i64 %55 to ptr
  %60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %59, ptr noundef nonnull dereferenceable(1) %44) #45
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
  %8 = load i64, ptr %7, align 8, !tbaa !102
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
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.19, ptr noundef %17)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.20)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #60
  unreachable

20:                                               ; preds = %3
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load ptr, ptr %21, align 8, !tbaa !111
  %23 = getelementptr inbounds nuw %struct.Entry, ptr %22, i64 %4
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !122
  ret i64 %25
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !111
  %9 = getelementptr inbounds nuw %struct.Entry, ptr %8, i64 %4
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !122
  br label %12

12:                                               ; preds = %3, %6
  %13 = phi i64 [ %11, %6 ], [ %2, %3 ]
  ret i64 %13
}

; Function Attrs: nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_map_remove(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %4 = icmp slt i64 %3, 0
  br i1 %4, label %11, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !111
  %8 = getelementptr inbounds nuw %struct.Entry, ptr %7, i64 %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %9 = load i64, ptr %0, align 8, !tbaa !108
  %10 = add nsw i64 %9, -1
  store i64 %10, ptr %0, align 8, !tbaa !108
  br label %11

11:                                               ; preds = %2, %5
  %12 = phi i64 [ 1, %5 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #25

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load <2 x i64>, ptr %2, align 8, !tbaa !20
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store <2 x i64> %3, ptr %5, align 8, !tbaa !20
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !115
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
  %15 = load ptr, ptr %10, align 8, !tbaa !111
  %16 = getelementptr inbounds nuw %struct.Entry, ptr %15, i64 %14
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load i64, ptr %17, align 8, !tbaa !112
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %26, label %20

20:                                               ; preds = %12
  %21 = load i64, ptr %16, align 8, !tbaa !114
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !122
  %24 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %21)
  store i64 %23, ptr %24, align 8, !tbaa !20
  %25 = load i64, ptr %6, align 8, !tbaa !115
  br label %26

26:                                               ; preds = %12, %20
  %27 = phi i64 [ %13, %12 ], [ %25, %20 ]
  %28 = add nuw nsw i64 %14, 1
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %12, label %11, !llvm.loop !123
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !108
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !115
  %5 = icmp slt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !111
  br label %9

9:                                                ; preds = %6, %15
  %10 = phi i64 [ %1, %6 ], [ %16, %15 ]
  %11 = getelementptr inbounds %struct.Entry, ptr %8, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !112
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %9
  %16 = add i64 %10, 1
  %17 = icmp eq i64 %16, %4
  br i1 %17, label %18, label %9, !llvm.loop !124

18:                                               ; preds = %9, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %10, %9 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !111
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !114
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !111
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !122
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !108
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !102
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
  store i64 %4, ptr %15, align 8, !tbaa !72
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
  store ptr %21, ptr %24, align 8, !tbaa !75
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !115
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
  %39 = load ptr, ptr %33, align 8, !tbaa !111
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !112
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !124

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %59, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = load i64, ptr %42, align 8, !tbaa !114
  %54 = load i64, ptr %10, align 8, !tbaa !76
  %55 = load i64, ptr %34, align 8, !tbaa !78
  %56 = icmp eq i64 %54, %55
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %58 = load i64, ptr %10, align 8, !tbaa !76
  br label %59

59:                                               ; preds = %52, %57
  %60 = phi i64 [ %58, %57 ], [ %54, %52 ]
  %61 = load ptr, ptr %35, align 8, !tbaa !77
  %62 = add nsw i64 %60, 1
  store i64 %62, ptr %10, align 8, !tbaa !76
  %63 = getelementptr inbounds i64, ptr %61, i64 %60
  store i64 %53, ptr %63, align 8, !tbaa !20
  %64 = add nuw nsw i64 %41, 1
  %65 = load i64, ptr %29, align 8, !tbaa !115
  %66 = icmp slt i64 %64, %65
  br i1 %66, label %36, label %51, !llvm.loop !125
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !108
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %4 = load i64, ptr %3, align 8, !tbaa !106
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
  store i64 %4, ptr %15, align 8, !tbaa !72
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
  store ptr %21, ptr %24, align 8, !tbaa !75
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !115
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
  %39 = load ptr, ptr %33, align 8, !tbaa !111
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !112
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !124

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %60, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !122
  %55 = load i64, ptr %10, align 8, !tbaa !76
  %56 = load i64, ptr %34, align 8, !tbaa !78
  %57 = icmp eq i64 %55, %56
  br i1 %57, label %58, label %60

58:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %59 = load i64, ptr %10, align 8, !tbaa !76
  br label %60

60:                                               ; preds = %52, %58
  %61 = phi i64 [ %59, %58 ], [ %55, %52 ]
  %62 = load ptr, ptr %35, align 8, !tbaa !77
  %63 = add nsw i64 %61, 1
  store i64 %63, ptr %10, align 8, !tbaa !76
  %64 = getelementptr inbounds i64, ptr %62, i64 %61
  store i64 %54, ptr %64, align 8, !tbaa !20
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !115
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !126
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %1, ptr %4, align 8, !tbaa !102
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !106
  %6 = load i64, ptr %0, align 8, !tbaa !76
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %11

10:                                               ; preds = %11, %2
  ret ptr %3

11:                                               ; preds = %8, %11
  %12 = phi i64 [ 0, %8 ], [ %19, %11 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !77
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !20
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !20
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !76
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !127
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store i64 %2, ptr %5, align 8, !tbaa !102
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 56
  store i64 1, ptr %6, align 8, !tbaa !106
  %7 = load i64, ptr %1, align 8, !tbaa !76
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
  %16 = load ptr, ptr %10, align 8, !tbaa !77
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !20
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !20
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !72
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !72
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !20
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !20
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !77
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !20
  %34 = load i64, ptr %30, align 8, !tbaa !76
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !78
  %37 = icmp eq i64 %34, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %30)
  %39 = load i64, ptr %30, align 8, !tbaa !76
  br label %40

40:                                               ; preds = %28, %38
  %41 = phi i64 [ %39, %38 ], [ %34, %28 ]
  %42 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !77
  %44 = add nsw i64 %41, 1
  store i64 %44, ptr %30, align 8, !tbaa !76
  %45 = getelementptr inbounds i64, ptr %43, i64 %41
  store i64 %33, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %15, 1
  %47 = load i64, ptr %1, align 8, !tbaa !76
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %14, label %13, !llvm.loop !128
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !102
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !72
  %9 = icmp ne i64 %8, 0
  %10 = zext i1 %9 to i64
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i64 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 48
  store i64 %4, ptr %14, align 8, !tbaa !102
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 56
  store i64 %12, ptr %15, align 8, !tbaa !106
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !115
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
  %26 = load ptr, ptr %20, align 8, !tbaa !111
  br label %27

27:                                               ; preds = %33, %22
  %28 = phi i64 [ %24, %22 ], [ %34, %33 ]
  %29 = getelementptr inbounds %struct.Entry, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8, !tbaa !112
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %27
  %34 = add i64 %28, 1
  %35 = icmp eq i64 %34, %23
  br i1 %35, label %38, label %27, !llvm.loop !124

36:                                               ; preds = %27
  %37 = icmp sgt i64 %28, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %39, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load i64, ptr %29, align 8, !tbaa !114
  %41 = load ptr, ptr %21, align 8, !tbaa !77
  %42 = add nuw nsw i64 %25, 1
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %25
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !20
  %46 = add nuw nsw i64 %28, 1
  %47 = load i64, ptr %16, align 8, !tbaa !115
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %22, label %38, !llvm.loop !129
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
  %15 = load <2 x i64>, ptr %14, align 8, !tbaa !20
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 48
  store <2 x i64> %15, ptr %17, align 8, !tbaa !20
  %18 = load i64, ptr %13, align 8, !tbaa !76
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
  %28 = load ptr, ptr %23, align 8, !tbaa !77
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %27
  %30 = load i64, ptr %29, align 8, !tbaa !20
  %31 = load ptr, ptr %24, align 8, !tbaa !111
  %32 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %30)
  %33 = getelementptr inbounds %struct.Entry, ptr %31, i64 %32
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %35 = load i64, ptr %34, align 8, !tbaa !122
  %36 = tail call ptr @rt_map_place(ptr noundef nonnull %16, i64 noundef %30)
  store i64 %35, ptr %36, align 8, !tbaa !20
  %37 = add nuw nsw i64 %27, 1
  %38 = load i64, ptr %13, align 8, !tbaa !76
  %39 = icmp slt i64 %37, %38
  %40 = icmp slt i64 %37, %3
  %41 = and i1 %40, %39
  br i1 %41, label %26, label %25, !llvm.loop !130
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #45
  store ptr %3, ptr @model_shapes, align 8, !tbaa !15
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !72
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %6, align 8, !tbaa !20
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.9)
  ret ptr %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define internal fastcc void @show(ptr noundef %0, i64 noundef %1, ptr noundef %2) unnamed_addr #6 {
  %4 = alloca [20 x i8], align 16
  %5 = alloca [32 x i8], align 16
  %6 = alloca [40 x i8], align 16
  %7 = load i8, ptr %2, align 1, !tbaa !19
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
  br i1 %24, label %11, label %26, !llvm.loop !131

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = load i64, ptr %0, align 8, !tbaa !76
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !78
  %32 = icmp eq i64 %29, %31
  br i1 %32, label %33, label %35

33:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %34 = load i64, ptr %0, align 8, !tbaa !76
  br label %35

35:                                               ; preds = %28, %33
  %36 = phi i64 [ %34, %33 ], [ %29, %28 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !77
  %39 = add nsw i64 %36, 1
  store i64 %39, ptr %0, align 8, !tbaa !76
  %40 = getelementptr inbounds i64, ptr %38, i64 %36
  store i64 ptrtoint (ptr @.str.171 to i64), ptr %40, align 8, !tbaa !20
  br label %581

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !15
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.172) #45
  %46 = icmp eq ptr %45, null
  br i1 %46, label %60, label %47

47:                                               ; preds = %44, %57
  %48 = phi ptr [ %58, %57 ], [ %45, %44 ]
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = tail call i32 @strncmp(ptr noundef nonnull %49, ptr noundef nonnull %10, i64 noundef %12) #45
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr i8, ptr %48, i64 %12
  %54 = getelementptr i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.172) #45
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %71, ptr noundef nonnull readonly align 1 %10, i64 noundef %12, i1 noundef false) #45
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 %12
  store i8 0, ptr %72, align 1, !tbaa !19
  %73 = ptrtoint ptr %71 to i64
  %74 = load i64, ptr %0, align 8, !tbaa !76
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !78
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %79 = load i64, ptr %0, align 8, !tbaa !76
  br label %80

80:                                               ; preds = %70, %78
  %81 = phi i64 [ %79, %78 ], [ %74, %70 ]
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !77
  %84 = add nsw i64 %81, 1
  store i64 %84, ptr %0, align 8, !tbaa !76
  %85 = getelementptr inbounds i64, ptr %83, i64 %81
  store i64 %73, ptr %85, align 8, !tbaa !20
  br label %86

86:                                               ; preds = %80, %66
  %87 = load i32, ptr @model_depth, align 4, !tbaa !6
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
  %102 = load <2 x i64>, ptr %100, align 16, !tbaa !20
  %103 = load <2 x i64>, ptr %101, align 16, !tbaa !20
  %104 = icmp eq <2 x i64> %102, %95
  %105 = icmp eq <2 x i64> %103, %95
  %106 = or <2 x i1> %98, %104
  %107 = or <2 x i1> %99, %105
  %108 = add nuw i64 %97, 4
  %109 = icmp eq i64 %108, %93
  br i1 %109, label %110, label %96, !llvm.loop !132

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
  %128 = load i64, ptr %127, align 8, !tbaa !20
  %129 = icmp eq i64 %128, %1
  %130 = or i1 %126, %129
  %131 = add nuw nsw i64 %125, 1
  %132 = icmp eq i64 %131, %90
  br i1 %132, label %118, label %124, !llvm.loop !133

133:                                              ; preds = %118
  %134 = load i64, ptr %0, align 8, !tbaa !76
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %136 = load i64, ptr %135, align 8, !tbaa !78
  %137 = icmp eq i64 %134, %136
  br i1 %137, label %138, label %140

138:                                              ; preds = %133
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %139 = load i64, ptr %0, align 8, !tbaa !76
  br label %140

140:                                              ; preds = %133, %138
  %141 = phi i64 [ %139, %138 ], [ %134, %133 ]
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !77
  %144 = add nsw i64 %141, 1
  store i64 %144, ptr %0, align 8, !tbaa !76
  %145 = getelementptr inbounds i64, ptr %143, i64 %141
  store i64 ptrtoint (ptr @.str.173 to i64), ptr %145, align 8, !tbaa !20
  br label %581

146:                                              ; preds = %118
  %147 = add nsw i32 %87, 1
  store i32 %147, ptr @model_depth, align 4, !tbaa !6
  %148 = sext i32 %87 to i64
  %149 = getelementptr inbounds i64, ptr @model_stack, i64 %148
  store i64 %1, ptr %149, align 8, !tbaa !20
  %150 = load i64, ptr %0, align 8, !tbaa !76
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %152 = load i64, ptr %151, align 8, !tbaa !78
  %153 = icmp eq i64 %150, %152
  br i1 %153, label %154, label %156

154:                                              ; preds = %146
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %155 = load i64, ptr %0, align 8, !tbaa !76
  br label %156

156:                                              ; preds = %146, %154
  %157 = phi i64 [ %155, %154 ], [ %150, %146 ]
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %159 = load ptr, ptr %158, align 8, !tbaa !77
  %160 = add nsw i64 %157, 1
  store i64 %160, ptr %0, align 8, !tbaa !76
  %161 = getelementptr inbounds i64, ptr %159, i64 %157
  store i64 ptrtoint (ptr @.str.174 to i64), ptr %161, align 8, !tbaa !20
  %162 = getelementptr inbounds nuw i8, ptr %61, i64 3
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 %12
  %164 = inttoptr i64 %1 to ptr
  br label %165

165:                                              ; preds = %240, %156
  %166 = phi ptr [ %163, %156 ], [ %245, %240 ]
  %167 = phi i64 [ 0, %156 ], [ %246, %240 ]
  %168 = load i8, ptr %166, align 1, !tbaa !19
  switch i8 %168, label %182 [
    i8 0, label %169
    i8 10, label %169
  ]

169:                                              ; preds = %165, %165
  %170 = load i64, ptr %0, align 8, !tbaa !76
  %171 = load i64, ptr %151, align 8, !tbaa !78
  %172 = icmp eq i64 %170, %171
  br i1 %172, label %173, label %175

173:                                              ; preds = %169
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %174 = load i64, ptr %0, align 8, !tbaa !76
  br label %175

175:                                              ; preds = %169, %173
  %176 = phi i64 [ %174, %173 ], [ %170, %169 ]
  %177 = load ptr, ptr %158, align 8, !tbaa !77
  %178 = add nsw i64 %176, 1
  store i64 %178, ptr %0, align 8, !tbaa !76
  %179 = getelementptr inbounds i64, ptr %177, i64 %176
  store i64 ptrtoint (ptr @.str.50 to i64), ptr %179, align 8, !tbaa !20
  %180 = load i32, ptr @model_depth, align 4, !tbaa !6
  %181 = add nsw i32 %180, -1
  store i32 %181, ptr @model_depth, align 4, !tbaa !6
  br label %581

182:                                              ; preds = %165
  %183 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %166, i32 noundef 9) #45
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 1
  br label %185

185:                                              ; preds = %188, %182
  %186 = phi ptr [ %184, %182 ], [ %189, %188 ]
  %187 = load i8, ptr %186, align 1, !tbaa !19
  switch i8 %187, label %188 [
    i8 0, label %190
    i8 9, label %190
    i8 10, label %190
  ]

188:                                              ; preds = %185
  %189 = getelementptr inbounds nuw i8, ptr %186, i64 1
  br label %185, !llvm.loop !134

190:                                              ; preds = %185, %185, %185
  %191 = icmp eq i64 %167, 0
  br i1 %191, label %203, label %192

192:                                              ; preds = %190
  %193 = load i64, ptr %0, align 8, !tbaa !76
  %194 = load i64, ptr %151, align 8, !tbaa !78
  %195 = icmp eq i64 %193, %194
  br i1 %195, label %196, label %198

196:                                              ; preds = %192
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %197 = load i64, ptr %0, align 8, !tbaa !76
  br label %198

198:                                              ; preds = %192, %196
  %199 = phi i64 [ %197, %196 ], [ %193, %192 ]
  %200 = load ptr, ptr %158, align 8, !tbaa !77
  %201 = add nsw i64 %199, 1
  store i64 %201, ptr %0, align 8, !tbaa !76
  %202 = getelementptr inbounds i64, ptr %200, i64 %199
  store i64 ptrtoint (ptr @.str.47 to i64), ptr %202, align 8, !tbaa !20
  br label %203

203:                                              ; preds = %198, %190
  %204 = ptrtoint ptr %183 to i64
  %205 = ptrtoint ptr %166 to i64
  %206 = sub i64 %204, %205
  %207 = add i64 %206, 1
  %208 = tail call fastcc ptr @rt_alloc(i64 noundef %207, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %208, ptr noundef nonnull readonly align 1 %166, i64 noundef %206, i1 noundef false) #45
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 %206
  store i8 0, ptr %209, align 1, !tbaa !19
  %210 = ptrtoint ptr %208 to i64
  %211 = load i64, ptr %0, align 8, !tbaa !76
  %212 = load i64, ptr %151, align 8, !tbaa !78
  %213 = icmp eq i64 %211, %212
  br i1 %213, label %214, label %216

214:                                              ; preds = %203
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %215 = load i64, ptr %0, align 8, !tbaa !76
  br label %216

216:                                              ; preds = %203, %214
  %217 = phi i64 [ %215, %214 ], [ %211, %203 ]
  %218 = load ptr, ptr %158, align 8, !tbaa !77
  %219 = add nsw i64 %217, 1
  store i64 %219, ptr %0, align 8, !tbaa !76
  %220 = getelementptr inbounds i64, ptr %218, i64 %217
  store i64 %210, ptr %220, align 8, !tbaa !20
  %221 = load i64, ptr %0, align 8, !tbaa !76
  %222 = load i64, ptr %151, align 8, !tbaa !78
  %223 = icmp eq i64 %221, %222
  br i1 %223, label %224, label %227

224:                                              ; preds = %216
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %225 = load i64, ptr %0, align 8, !tbaa !76
  %226 = load ptr, ptr %158, align 8, !tbaa !77
  br label %227

227:                                              ; preds = %216, %224
  %228 = phi ptr [ %226, %224 ], [ %218, %216 ]
  %229 = phi i64 [ %225, %224 ], [ %221, %216 ]
  %230 = add nsw i64 %229, 1
  store i64 %230, ptr %0, align 8, !tbaa !76
  %231 = getelementptr inbounds i64, ptr %228, i64 %229
  store i64 ptrtoint (ptr @.str.167 to i64), ptr %231, align 8, !tbaa !20
  %232 = load i8, ptr %184, align 1, !tbaa !19
  %233 = icmp eq i8 %232, 98
  %234 = getelementptr inbounds nuw i64, ptr %164, i64 %167
  br i1 %233, label %235, label %238

235:                                              ; preds = %227
  %236 = load i8, ptr %234, align 1, !tbaa !19
  %237 = zext i8 %236 to i64
  br label %240

238:                                              ; preds = %227
  %239 = load i64, ptr %234, align 8, !tbaa !20
  br label %240

240:                                              ; preds = %238, %235
  %241 = phi i64 [ %237, %235 ], [ %239, %238 ]
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %241, ptr noundef nonnull %184)
  %242 = load i8, ptr %186, align 1, !tbaa !19
  %243 = icmp eq i8 %242, 9
  %244 = zext i1 %243 to i64
  %245 = getelementptr inbounds nuw i8, ptr %186, i64 %244
  %246 = add nuw nsw i64 %167, 1
  br label %165, !llvm.loop !135

247:                                              ; preds = %3
  %248 = inttoptr i64 %1 to ptr
  %249 = load i64, ptr %0, align 8, !tbaa !76
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !78
  %252 = icmp eq i64 %249, %251
  br i1 %252, label %253, label %255

253:                                              ; preds = %247
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %254 = load i64, ptr %0, align 8, !tbaa !76
  br label %255

255:                                              ; preds = %247, %253
  %256 = phi i64 [ %254, %253 ], [ %249, %247 ]
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %258 = load ptr, ptr %257, align 8, !tbaa !77
  %259 = add nsw i64 %256, 1
  store i64 %259, ptr %0, align 8, !tbaa !76
  %260 = getelementptr inbounds i64, ptr %258, i64 %256
  store i64 ptrtoint (ptr @.str.164 to i64), ptr %260, align 8, !tbaa !20
  %261 = load i64, ptr %248, align 8, !tbaa !76
  %262 = icmp sgt i64 %261, 0
  br i1 %262, label %263, label %270

263:                                              ; preds = %255
  %264 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %265 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %266 = load ptr, ptr %264, align 8, !tbaa !77
  %267 = load i64, ptr %266, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %267, ptr noundef nonnull %265)
  %268 = load i64, ptr %248, align 8, !tbaa !76
  %269 = icmp sgt i64 %268, 1
  br i1 %269, label %281, label %270

270:                                              ; preds = %288, %263, %255
  %271 = load i64, ptr %0, align 8, !tbaa !76
  %272 = load i64, ptr %250, align 8, !tbaa !78
  %273 = icmp eq i64 %271, %272
  br i1 %273, label %274, label %276

274:                                              ; preds = %270
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %275 = load i64, ptr %0, align 8, !tbaa !76
  br label %276

276:                                              ; preds = %270, %274
  %277 = phi i64 [ %275, %274 ], [ %271, %270 ]
  %278 = load ptr, ptr %257, align 8, !tbaa !77
  %279 = add nsw i64 %277, 1
  store i64 %279, ptr %0, align 8, !tbaa !76
  %280 = getelementptr inbounds i64, ptr %278, i64 %277
  store i64 ptrtoint (ptr @.str.165 to i64), ptr %280, align 8, !tbaa !20
  br label %581

281:                                              ; preds = %263, %288
  %282 = phi i64 [ %296, %288 ], [ 1, %263 ]
  %283 = load i64, ptr %0, align 8, !tbaa !76
  %284 = load i64, ptr %250, align 8, !tbaa !78
  %285 = icmp eq i64 %283, %284
  br i1 %285, label %286, label %288

286:                                              ; preds = %281
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %287 = load i64, ptr %0, align 8, !tbaa !76
  br label %288

288:                                              ; preds = %286, %281
  %289 = phi i64 [ %287, %286 ], [ %283, %281 ]
  %290 = load ptr, ptr %257, align 8, !tbaa !77
  %291 = add nsw i64 %289, 1
  store i64 %291, ptr %0, align 8, !tbaa !76
  %292 = getelementptr inbounds i64, ptr %290, i64 %289
  store i64 ptrtoint (ptr @.str.47 to i64), ptr %292, align 8, !tbaa !20
  %293 = load ptr, ptr %264, align 8, !tbaa !77
  %294 = getelementptr inbounds nuw i64, ptr %293, i64 %282
  %295 = load i64, ptr %294, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %295, ptr noundef nonnull %265)
  %296 = add nuw nsw i64 %282, 1
  %297 = load i64, ptr %248, align 8, !tbaa !76
  %298 = icmp slt i64 %296, %297
  br i1 %298, label %281, label %270, !llvm.loop !136

299:                                              ; preds = %3
  %300 = inttoptr i64 %1 to ptr
  %301 = load i64, ptr %0, align 8, !tbaa !76
  %302 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %303 = load i64, ptr %302, align 8, !tbaa !78
  %304 = icmp eq i64 %301, %303
  br i1 %304, label %305, label %307

305:                                              ; preds = %299
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %306 = load i64, ptr %0, align 8, !tbaa !76
  br label %307

307:                                              ; preds = %299, %305
  %308 = phi i64 [ %306, %305 ], [ %301, %299 ]
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %310 = load ptr, ptr %309, align 8, !tbaa !77
  %311 = add nsw i64 %308, 1
  store i64 %311, ptr %0, align 8, !tbaa !76
  %312 = getelementptr inbounds i64, ptr %310, i64 %308
  store i64 ptrtoint (ptr @.str.166 to i64), ptr %312, align 8, !tbaa !20
  %313 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %314 = load i64, ptr %313, align 8, !tbaa !115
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
  %323 = load ptr, ptr %317, align 8, !tbaa !111
  br label %324

324:                                              ; preds = %330, %319
  %325 = phi i64 [ %321, %319 ], [ %331, %330 ]
  %326 = getelementptr inbounds %struct.Entry, ptr %323, i64 %325
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load i64, ptr %327, align 8, !tbaa !112
  %329 = icmp eq i64 %328, 0
  br i1 %329, label %330, label %333

330:                                              ; preds = %324
  %331 = add i64 %325, 1
  %332 = icmp eq i64 %331, %320
  br i1 %332, label %335, label %324, !llvm.loop !124

333:                                              ; preds = %324
  %334 = icmp sgt i64 %325, -1
  br i1 %334, label %346, label %335

335:                                              ; preds = %333, %436, %330, %307
  %336 = load i64, ptr %0, align 8, !tbaa !76
  %337 = load i64, ptr %302, align 8, !tbaa !78
  %338 = icmp eq i64 %336, %337
  br i1 %338, label %339, label %341

339:                                              ; preds = %335
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %340 = load i64, ptr %0, align 8, !tbaa !76
  br label %341

341:                                              ; preds = %335, %339
  %342 = phi i64 [ %340, %339 ], [ %336, %335 ]
  %343 = load ptr, ptr %309, align 8, !tbaa !77
  %344 = add nsw i64 %342, 1
  store i64 %344, ptr %0, align 8, !tbaa !76
  %345 = getelementptr inbounds i64, ptr %343, i64 %342
  store i64 ptrtoint (ptr @.str.168 to i64), ptr %345, align 8, !tbaa !20
  br label %581

346:                                              ; preds = %333
  br i1 %322, label %360, label %347

347:                                              ; preds = %346
  %348 = load i64, ptr %0, align 8, !tbaa !76
  %349 = load i64, ptr %302, align 8, !tbaa !78
  %350 = icmp eq i64 %348, %349
  br i1 %350, label %351, label %354

351:                                              ; preds = %347
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %352 = load i64, ptr %0, align 8, !tbaa !76
  %353 = load ptr, ptr %317, align 8, !tbaa !111
  br label %354

354:                                              ; preds = %347, %351
  %355 = phi ptr [ %353, %351 ], [ %323, %347 ]
  %356 = phi i64 [ %352, %351 ], [ %348, %347 ]
  %357 = load ptr, ptr %309, align 8, !tbaa !77
  %358 = add nsw i64 %356, 1
  store i64 %358, ptr %0, align 8, !tbaa !76
  %359 = getelementptr inbounds i64, ptr %357, i64 %356
  store i64 ptrtoint (ptr @.str.47 to i64), ptr %359, align 8, !tbaa !20
  br label %360

360:                                              ; preds = %354, %346
  %361 = phi ptr [ %355, %354 ], [ %323, %346 ]
  %362 = getelementptr inbounds nuw %struct.Entry, ptr %361, i64 %325
  %363 = load i64, ptr %362, align 8, !tbaa !114
  %364 = load i8, ptr %318, align 1, !tbaa !19
  %365 = icmp eq i8 %364, 116
  br i1 %365, label %366, label %400

366:                                              ; preds = %360
  %367 = inttoptr i64 %363 to ptr
  %368 = load i8, ptr %367, align 1, !tbaa !19
  %369 = icmp ne i8 %368, 0
  %370 = add i8 %368, -58
  %371 = icmp ult i8 %370, -10
  %372 = and i1 %369, %371
  br i1 %372, label %373, label %400

373:                                              ; preds = %366, %377
  %374 = phi ptr [ %388, %377 ], [ %367, %366 ]
  %375 = load i8, ptr %374, align 1, !tbaa !19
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
  br i1 %387, label %373, label %400, !llvm.loop !137

389:                                              ; preds = %373
  %390 = load i64, ptr %0, align 8, !tbaa !76
  %391 = load i64, ptr %302, align 8, !tbaa !78
  %392 = icmp eq i64 %390, %391
  br i1 %392, label %393, label %395

393:                                              ; preds = %389
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %394 = load i64, ptr %0, align 8, !tbaa !76
  br label %395

395:                                              ; preds = %389, %393
  %396 = phi i64 [ %394, %393 ], [ %390, %389 ]
  %397 = load ptr, ptr %309, align 8, !tbaa !77
  %398 = add nsw i64 %396, 1
  store i64 %398, ptr %0, align 8, !tbaa !76
  %399 = getelementptr inbounds i64, ptr %397, i64 %396
  store i64 %363, ptr %399, align 8, !tbaa !20
  br label %401

400:                                              ; preds = %377, %366, %360
  tail call fastcc void @show(ptr noundef %0, i64 noundef %363, ptr noundef nonnull %318)
  br label %401

401:                                              ; preds = %400, %395
  %402 = load i64, ptr %0, align 8, !tbaa !76
  %403 = load i64, ptr %302, align 8, !tbaa !78
  %404 = icmp eq i64 %402, %403
  br i1 %404, label %405, label %407

405:                                              ; preds = %401
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %406 = load i64, ptr %0, align 8, !tbaa !76
  br label %407

407:                                              ; preds = %401, %405
  %408 = phi i64 [ %406, %405 ], [ %402, %401 ]
  %409 = load ptr, ptr %309, align 8, !tbaa !77
  %410 = add nsw i64 %408, 1
  store i64 %410, ptr %0, align 8, !tbaa !76
  %411 = getelementptr inbounds i64, ptr %409, i64 %408
  store i64 ptrtoint (ptr @.str.167 to i64), ptr %411, align 8, !tbaa !20
  %412 = load ptr, ptr %317, align 8, !tbaa !111
  %413 = getelementptr inbounds nuw %struct.Entry, ptr %412, i64 %325
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 8
  %415 = load i64, ptr %414, align 8, !tbaa !122
  %416 = load i8, ptr %318, align 1, !tbaa !19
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
  %430 = load i8, ptr %429, align 1, !tbaa !19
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
  %439 = load i64, ptr %313, align 8, !tbaa !115
  %440 = icmp slt i64 %438, %439
  br i1 %440, label %319, label %335, !llvm.loop !138

441:                                              ; preds = %3
  %442 = load i64, ptr %0, align 8, !tbaa !76
  %443 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %444 = load i64, ptr %443, align 8, !tbaa !78
  %445 = icmp eq i64 %442, %444
  br i1 %445, label %446, label %448

446:                                              ; preds = %441
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %447 = load i64, ptr %0, align 8, !tbaa !76
  br label %448

448:                                              ; preds = %441, %446
  %449 = phi i64 [ %447, %446 ], [ %442, %441 ]
  %450 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %451 = load ptr, ptr %450, align 8, !tbaa !77
  %452 = add nsw i64 %449, 1
  store i64 %452, ptr %0, align 8, !tbaa !76
  %453 = getelementptr inbounds i64, ptr %451, i64 %449
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %453, align 8, !tbaa !20
  %454 = load i64, ptr %0, align 8, !tbaa !76
  %455 = load i64, ptr %443, align 8, !tbaa !78
  %456 = icmp eq i64 %454, %455
  br i1 %456, label %457, label %460

457:                                              ; preds = %448
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %458 = load i64, ptr %0, align 8, !tbaa !76
  %459 = load ptr, ptr %450, align 8, !tbaa !77
  br label %460

460:                                              ; preds = %448, %457
  %461 = phi ptr [ %459, %457 ], [ %451, %448 ]
  %462 = phi i64 [ %458, %457 ], [ %454, %448 ]
  %463 = add nsw i64 %462, 1
  store i64 %463, ptr %0, align 8, !tbaa !76
  %464 = getelementptr inbounds i64, ptr %461, i64 %462
  store i64 %1, ptr %464, align 8, !tbaa !20
  %465 = load i64, ptr %0, align 8, !tbaa !76
  %466 = load i64, ptr %443, align 8, !tbaa !78
  %467 = icmp eq i64 %465, %466
  br i1 %467, label %468, label %471

468:                                              ; preds = %460
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %469 = load i64, ptr %0, align 8, !tbaa !76
  %470 = load ptr, ptr %450, align 8, !tbaa !77
  br label %471

471:                                              ; preds = %460, %468
  %472 = phi ptr [ %470, %468 ], [ %461, %460 ]
  %473 = phi i64 [ %469, %468 ], [ %465, %460 ]
  %474 = add nsw i64 %473, 1
  store i64 %474, ptr %0, align 8, !tbaa !76
  %475 = getelementptr inbounds i64, ptr %472, i64 %473
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %475, align 8, !tbaa !20
  br label %581

476:                                              ; preds = %3
  %477 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %477)
  %478 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #45
  %479 = add i64 %478, 1
  %480 = call fastcc ptr @rt_alloc(i64 noundef %479, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %480, ptr noundef nonnull readonly align 16 %6, i64 noundef %478, i1 noundef false) #45
  %481 = getelementptr inbounds nuw i8, ptr %480, i64 %478
  store i8 0, ptr %481, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %482 = ptrtoint ptr %480 to i64
  %483 = load i64, ptr %0, align 8, !tbaa !76
  %484 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %485 = load i64, ptr %484, align 8, !tbaa !78
  %486 = icmp eq i64 %483, %485
  br i1 %486, label %487, label %489

487:                                              ; preds = %476
  call fastcc void @grow(ptr noundef nonnull %0)
  %488 = load i64, ptr %0, align 8, !tbaa !76
  br label %489

489:                                              ; preds = %476, %487
  %490 = phi i64 [ %488, %487 ], [ %483, %476 ]
  %491 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %492 = load ptr, ptr %491, align 8, !tbaa !77
  %493 = add nsw i64 %490, 1
  store i64 %493, ptr %0, align 8, !tbaa !76
  %494 = getelementptr inbounds i64, ptr %492, i64 %490
  store i64 %482, ptr %494, align 8, !tbaa !20
  br label %581

495:                                              ; preds = %3
  %496 = icmp eq i64 %1, 0
  %497 = select i1 %496, i64 ptrtoint (ptr @.str.170 to i64), i64 ptrtoint (ptr @.str.169 to i64)
  %498 = load i64, ptr %0, align 8, !tbaa !76
  %499 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %500 = load i64, ptr %499, align 8, !tbaa !78
  %501 = icmp eq i64 %498, %500
  br i1 %501, label %502, label %504

502:                                              ; preds = %495
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %503 = load i64, ptr %0, align 8, !tbaa !76
  br label %504

504:                                              ; preds = %495, %502
  %505 = phi i64 [ %503, %502 ], [ %498, %495 ]
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %507 = load ptr, ptr %506, align 8, !tbaa !77
  %508 = add nsw i64 %505, 1
  store i64 %508, ptr %0, align 8, !tbaa !76
  %509 = getelementptr inbounds i64, ptr %507, i64 %505
  store i64 %497, ptr %509, align 8, !tbaa !20
  br label %581

510:                                              ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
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
  store i8 %517, ptr %519, align 1, !tbaa !19
  %520 = udiv i64 %514, 10
  %521 = icmp ult i64 %514, 10
  br i1 %521, label %522, label %512, !llvm.loop !49

522:                                              ; preds = %512
  %523 = icmp slt i64 %1, 0
  br i1 %523, label %524, label %525

524:                                              ; preds = %522
  store i8 45, ptr %5, align 16, !tbaa !19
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
  %541 = load <16 x i8>, ptr %539, align 1, !tbaa !19
  %542 = load <16 x i8>, ptr %540, align 1, !tbaa !19
  %543 = shufflevector <16 x i8> %541, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %544 = shufflevector <16 x i8> %542, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %545 = getelementptr inbounds nuw i8, ptr %526, i64 %536
  %546 = getelementptr inbounds nuw i8, ptr %545, i64 16
  store <16 x i8> %543, ptr %545, align 1, !tbaa !19
  store <16 x i8> %544, ptr %546, align 1, !tbaa !19
  %547 = add nuw i64 %536, 32
  %548 = icmp eq i64 %547, %532
  br i1 %548, label %549, label %535, !llvm.loop !139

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
  %559 = load i8, ptr %558, align 1, !tbaa !19
  %560 = add i64 %555, 1
  %561 = getelementptr inbounds nuw i8, ptr %5, i64 %555
  store i8 %559, ptr %561, align 1, !tbaa !19
  %562 = icmp eq i64 %557, 0
  br i1 %562, label %563, label %554, !llvm.loop !140

563:                                              ; preds = %554, %549, %525
  %564 = phi i64 [ %527, %525 ], [ %533, %549 ], [ %560, %554 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %565 = add i64 %564, 1
  %566 = tail call fastcc ptr @rt_alloc(i64 noundef %565, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %566, ptr noundef nonnull readonly align 16 %5, i64 noundef %564, i1 noundef false) #45
  %567 = getelementptr inbounds nuw i8, ptr %566, i64 %564
  store i8 0, ptr %567, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %568 = ptrtoint ptr %566 to i64
  %569 = load i64, ptr %0, align 8, !tbaa !76
  %570 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %571 = load i64, ptr %570, align 8, !tbaa !78
  %572 = icmp eq i64 %569, %571
  br i1 %572, label %573, label %575

573:                                              ; preds = %563
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %574 = load i64, ptr %0, align 8, !tbaa !76
  br label %575

575:                                              ; preds = %563, %573
  %576 = phi i64 [ %574, %573 ], [ %569, %563 ]
  %577 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %578 = load ptr, ptr %577, align 8, !tbaa !77
  %579 = add nsw i64 %576, 1
  store i64 %579, ptr %0, align 8, !tbaa !76
  %580 = getelementptr inbounds i64, ptr %578, i64 %576
  store i64 %568, ptr %580, align 8, !tbaa !20
  br label %581

581:                                              ; preds = %175, %140, %35, %276, %471, %504, %575, %489, %341
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !76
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
  store i64 1, ptr %14, align 8, !tbaa !72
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
  store ptr %19, ptr %22, align 8, !tbaa !75
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !20
  %27 = load i64, ptr %0, align 8, !tbaa !76
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %32

31:                                               ; preds = %32, %23
  ret ptr %9

32:                                               ; preds = %29, %32
  %33 = phi i64 [ 0, %29 ], [ %37, %32 ]
  %34 = load ptr, ptr %30, align 8, !tbaa !77
  %35 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !20
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !76
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !141
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %2) #45
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_int(i64 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [20 x i8], align 16
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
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
  br i1 %42, label %43, label %29, !llvm.loop !142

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
  br i1 %56, label %57, label %48, !llvm.loop !143

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  store i8 0, ptr %59, align 1, !tbaa !19
  %60 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %61 = call i32 @"\01_fputs"(ptr noundef nonnull %3, ptr noundef %60) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  %9 = tail call i32 @"\01_fputs"(ptr noundef %6, ptr noundef %8) #45
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %4 = call i32 @"\01_fputs"(ptr noundef nonnull %2, ptr noundef %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #26 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.21, i32 noundef 0) #60
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #61
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef %0) local_unnamed_addr #27 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #60
  unreachable

5:                                                ; preds = %1
  %6 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %9 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %8) #45
  %10 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %11 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %10) #45
  tail call void @_Exit(i32 noundef 1) #62
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #45
  %6 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %7 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %6) #45
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_ask(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #64
  %4 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %5 = tail call i32 @"\01_fputs"(ptr noundef %0, ptr noundef %4) #45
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
  %19 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %18) #63
  %20 = icmp eq ptr %19, null
  br i1 %20, label %26, label %21

21:                                               ; preds = %17, %14
  %22 = phi i64 [ %18, %17 ], [ %10, %14 ]
  %23 = phi ptr [ %19, %17 ], [ %11, %14 ]
  %24 = trunc i32 %13 to i8
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %12
  store i8 %24, ptr %25, align 1, !tbaa !19
  br label %9, !llvm.loop !144

26:                                               ; preds = %17, %2
  tail call fastcc void @out_of_memory() #60
  unreachable

27:                                               ; preds = %9, %9
  %28 = icmp eq i32 %13, -1
  %29 = icmp eq i64 %12, 0
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @rt_fail(ptr noundef nonnull @.str.22, i32 noundef %1) #60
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %43, ptr noundef nonnull readonly align 1 %11, i64 noundef %41, i1 noundef false) #45
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %41
  store i8 0, ptr %44, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %43
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #29

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #30

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %6 = tail call ptr @__error() #45
  store i32 0, ptr %6, align 4, !tbaa !6
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !15
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @__error() #45
  %12 = load i32, ptr %11, align 4, !tbaa !6
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.10) #45
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.23)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = alloca %struct.stat, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = call i32 @"\01_stat$INODE64"(ptr noundef %0, ptr noundef nonnull %2) #45
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %7 = load i16, ptr %6, align 4, !tbaa !145
  %8 = and i16 %7, -4096
  %9 = icmp eq i16 %8, 16384
  br i1 %9, label %17, label %10

10:                                               ; preds = %5
  %11 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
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
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret i64 %18
}

declare i32 @"\01_stat$INODE64"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.25, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #64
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
  %23 = tail call ptr @realloc(ptr noundef nonnull %13, i64 noundef %22) #63
  br label %24

24:                                               ; preds = %21, %18
  %25 = phi ptr [ %23, %21 ], [ %13, %18 ]
  %26 = phi i64 [ %22, %21 ], [ %11, %18 ]
  %27 = icmp eq ptr %25, null
  br i1 %27, label %28, label %10, !llvm.loop !148

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #60
  unreachable

29:                                               ; preds = %10
  %30 = tail call i32 @fclose(ptr noundef nonnull %3)
  %31 = icmp ugt i64 %12, 2
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(3) %13, ptr noundef nonnull dereferenceable(3) @.str.26, i64 noundef 3)
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %34, i64 3, i64 0
  br label %36

36:                                               ; preds = %32, %29
  %37 = phi i64 [ 0, %29 ], [ %35, %32 ]
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 %37
  %39 = sub i64 %12, %37
  %40 = add i64 %39, 1
  %41 = tail call fastcc ptr @rt_alloc(i64 noundef %40, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %41, ptr noundef nonnull readonly align 1 %38, i64 noundef %39, i1 noundef false) #45
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !19
  tail call void @free(ptr noundef nonnull %13)
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #45
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.27)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #60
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = call i32 @"\01_stat$INODE64"(ptr noundef %0, ptr noundef nonnull %4) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %9 = load i16, ptr %8, align 4, !tbaa !145
  %10 = and i16 %9, -4096
  %11 = icmp eq i16 %10, 16384
  br i1 %11, label %16, label %12

12:                                               ; preds = %7
  %13 = call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %20

16:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %20

17:                                               ; preds = %12
  %18 = call i32 @fclose(ptr noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %19 = call ptr @rt_read(ptr noundef %0, i32 noundef %2)
  br label %20

20:                                               ; preds = %15, %16, %17
  %21 = phi ptr [ %19, %17 ], [ %1, %15 ], [ %1, %16 ]
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_csv(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !15
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !72
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %7, align 8, !tbaa !20
  %8 = load i8, ptr %4, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %104, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %12

12:                                               ; preds = %10, %100
  %13 = phi ptr [ null, %10 ], [ %101, %100 ]
  %14 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %15, align 8, !tbaa !72
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !20
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = load i64, ptr %14, align 8, !tbaa !76
  %19 = load i64, ptr %16, align 8, !tbaa !78
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %12
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %22 = load i64, ptr %14, align 8, !tbaa !76
  br label %23

23:                                               ; preds = %12, %21
  %24 = phi i64 [ %22, %21 ], [ %18, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %26

26:                                               ; preds = %41, %23
  %27 = phi i64 [ %24, %23 ], [ %42, %41 ]
  %28 = phi ptr [ %17, %23 ], [ %37, %41 ]
  %29 = ptrtoint ptr %28 to i64
  %30 = load ptr, ptr %25, align 8, !tbaa !77
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %14, align 8, !tbaa !76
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
  %38 = load i64, ptr %14, align 8, !tbaa !76
  %39 = load i64, ptr %16, align 8, !tbaa !78
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !149

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !76
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !15
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !76
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !20
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %100, label %56, !llvm.loop !150

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %100, label %58, !llvm.loop !150

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !76
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.28)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #60
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store i64 1, ptr %65, align 8, !tbaa !102
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 56
  store i64 1, ptr %66, align 8, !tbaa !106
  %67 = load i64, ptr %13, align 8, !tbaa !76
  %68 = icmp sgt i64 %67, 0
  br i1 %68, label %69, label %71

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %83

71:                                               ; preds = %94, %63
  %72 = ptrtoint ptr %64 to i64
  %73 = load i64, ptr %5, align 8, !tbaa !76
  %74 = load i64, ptr %7, align 8, !tbaa !78
  %75 = icmp eq i64 %73, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %71
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %77 = load i64, ptr %5, align 8, !tbaa !76
  br label %78

78:                                               ; preds = %71, %76
  %79 = phi i64 [ %77, %76 ], [ %73, %71 ]
  %80 = load ptr, ptr %11, align 8, !tbaa !77
  %81 = add nsw i64 %79, 1
  store i64 %81, ptr %5, align 8, !tbaa !76
  %82 = getelementptr inbounds i64, ptr %80, i64 %79
  store i64 %72, ptr %82, align 8, !tbaa !20
  br label %100

83:                                               ; preds = %69, %94
  %84 = phi i64 [ 0, %69 ], [ %97, %94 ]
  %85 = load ptr, ptr %70, align 8, !tbaa !77
  %86 = getelementptr inbounds nuw i64, ptr %85, i64 %84
  %87 = load i64, ptr %86, align 8, !tbaa !20
  %88 = load i64, ptr %14, align 8, !tbaa !76
  %89 = icmp slt i64 %84, %88
  br i1 %89, label %90, label %94

90:                                               ; preds = %83
  %91 = load ptr, ptr %25, align 8, !tbaa !77
  %92 = getelementptr inbounds nuw i64, ptr %91, i64 %84
  %93 = load i64, ptr %92, align 8, !tbaa !20
  br label %94

94:                                               ; preds = %83, %90
  %95 = phi i64 [ %93, %90 ], [ ptrtoint (ptr @.str.9 to i64), %83 ]
  %96 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %87)
  store i64 %95, ptr %96, align 8, !tbaa !20
  %97 = add nuw nsw i64 %84, 1
  %98 = load i64, ptr %13, align 8, !tbaa !76
  %99 = icmp slt i64 %97, %98
  br i1 %99, label %83, label %71, !llvm.loop !151

100:                                              ; preds = %56, %51, %78
  %101 = phi ptr [ %13, %78 ], [ %13, %51 ], [ %14, %56 ]
  %102 = load i8, ptr %48, align 1, !tbaa !19
  %103 = icmp eq i8 %102, 0
  br i1 %103, label %104, label %12

104:                                              ; preds = %100, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !15
  %3 = load i8, ptr %2, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.175)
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %21, ptr noundef nonnull readonly align 1 %2, i64 noundef %19, i1 noundef false) #45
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
  br label %25, !llvm.loop !152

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
  br i1 %48, label %40, label %49, !llvm.loop !153

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !19
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.175)
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !15
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.29) #45
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %8 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4) #45
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = select i1 %11, i1 %9, i1 false
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.30, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #60
  unreachable

15:                                               ; preds = %6
  ret void
}

declare i64 @"\01_fwrite"(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 16
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.25, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #60
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !72
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %12 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %38, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 16
  br label %19

16:                                               ; preds = %31
  %17 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %38, label %19, !llvm.loop !154

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !19
  %25 = zext i8 %24 to i64
  %26 = load i64, ptr %9, align 8, !tbaa !76
  %27 = load i64, ptr %11, align 8, !tbaa !78
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %21
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %30 = load i64, ptr %9, align 8, !tbaa !76
  br label %31

31:                                               ; preds = %21, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %21 ]
  %33 = load ptr, ptr %15, align 8, !tbaa !77
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %9, align 8, !tbaa !76
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !20
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !155

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !76
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call ptr @malloc(i64 noundef %5) #64
  %7 = icmp eq ptr %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %3
  %9 = icmp sgt i64 %4, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !77
  br label %18

13:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #60
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.29) #45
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
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #60
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !19
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !156

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !76
  %36 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15) #45
  %37 = load i64, ptr %1, align 8, !tbaa !76
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6)
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.30, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #60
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
  %5 = tail call ptr @__error() #45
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !157
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca i8, align 1
  %4 = alloca %struct._opaque_pthread_attr_t, align 8
  %5 = alloca ptr, align 8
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
  call fastcc void @out_of_memory() #60
  unreachable

15:                                               ; preds = %11, %15
  %16 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %17 = call i64 @"\01_read"(i32 noundef %16, ptr noundef nonnull %3, i64 noundef 1) #45
  %18 = icmp eq i64 %17, 1
  br i1 %18, label %19, label %15, !llvm.loop !159

19:                                               ; preds = %15
  %20 = load i32, ptr @test_pipe, align 4, !tbaa !6
  %21 = call i32 @"\01_close"(i32 noundef %20) #45
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %23 = call i32 @"\01_close"(i32 noundef %22) #45
  store ptr null, ptr @test_name, align 8, !tbaa !15
  store ptr null, ptr @trying, align 8, !tbaa !10
  store ptr %6, ptr @stack_base, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

declare i32 @pthread_attr_init(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_attr_setstacksize(ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @pipe(ptr noundef) local_unnamed_addr #10

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn nounwind uwtable
define internal noalias noundef nonnull ptr @start_test(ptr noundef readonly captures(none) %0) #26 {
  %2 = tail call ptr @pthread_self() #45
  %3 = tail call ptr @pthread_get_stackaddr_np(ptr noundef %2) #45
  store ptr %3, ptr @stack_base, align 8, !tbaa !15
  br label %4

4:                                                ; preds = %17, %1
  %5 = phi i64 [ 0, %1 ], [ %25, %17 ]
  %6 = phi i64 [ 0, %1 ], [ %28, %17 ]
  %7 = shl nuw nsw i64 %6, 3
  %8 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %5
  %9 = load i16, ptr %8, align 2, !tbaa !22
  %10 = zext i16 %9 to i64
  %11 = icmp samesign ugt i64 %7, %10
  %12 = zext i1 %11 to i64
  %13 = add i64 %5, %12
  %14 = trunc i64 %13 to i8
  %15 = getelementptr inbounds nuw i8, ptr @class_of, i64 %6
  store i8 %14, ptr %15, align 2, !tbaa !19
  %16 = icmp eq i64 %6, 1032
  br i1 %16, label %29, label %17, !llvm.loop !24

17:                                               ; preds = %4
  %18 = or disjoint i64 %6, 1
  %19 = shl nuw nsw i64 %18, 3
  %20 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %13
  %21 = load i16, ptr %20, align 2, !tbaa !22
  %22 = zext i16 %21 to i64
  %23 = icmp samesign ugt i64 %19, %22
  %24 = zext i1 %23 to i64
  %25 = add i64 %13, %24
  %26 = trunc i64 %25 to i8
  %27 = getelementptr inbounds nuw i8, ptr @class_of, i64 %18
  store i8 %26, ptr %27, align 1, !tbaa !19
  %28 = add nuw nsw i64 %6, 2
  br label %4

29:                                               ; preds = %4
  tail call void %0() #45
  %30 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %31 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.178, ptr noundef %30) #45
  %32 = load ptr, ptr @test_name, align 8, !tbaa !15
  %33 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %34 = tail call i32 @"\01_fputs"(ptr noundef %32, ptr noundef %33) #45
  %35 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %36 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.6, ptr noundef %35) #45
  %37 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %38 = tail call i32 @fflush(ptr noundef %37)
  %39 = load i64, ptr @passed, align 8, !tbaa !20
  %40 = add nsw i64 %39, 1
  store i64 %40, ptr @passed, align 8, !tbaa !20
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %42 = tail call i64 @"\01_write"(i32 noundef %41, ptr noundef nonnull @.str.9, i64 noundef 1) #45
  %43 = icmp eq i64 %42, 1
  br i1 %43, label %45, label %44

44:                                               ; preds = %29
  tail call void @_Exit(i32 noundef 1) #62
  unreachable

45:                                               ; preds = %29, %45
  %46 = tail call i32 @"\01_pause"() #45
  br label %45
}

declare i64 @"\01_read"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_close"(i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %2 = load i64, ptr @passed, align 8, !tbaa !20
  %3 = load i64, ptr @failed, align 8, !tbaa !20
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.33, i64 noundef %2, i64 noundef %3)
  %5 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %6 = call i32 @"\01_fputs"(ptr noundef nonnull %1, ptr noundef %5) #45
  %7 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !20
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.Launch, align 8
  %5 = alloca %struct._opaque_pthread_attr_t, align 8
  %6 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  store ptr %2, ptr %4, align 8, !tbaa !160
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = add nsw i32 %0, -1
  store i32 %8, ptr %7, align 8, !tbaa !162
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store ptr %11, ptr %10, align 8, !tbaa !163
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 1, ptr %12, align 8, !tbaa !164
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %13, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %14 = call i32 @pthread_attr_init(ptr noundef nonnull %5) #45
  %15 = call i32 @pthread_attr_setstacksize(ptr noundef nonnull %5, i64 noundef 267386880) #45
  %16 = call i32 @pthread_create(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @launch, ptr noundef nonnull %4) #45
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %3
  %19 = load i32, ptr %7, align 8, !tbaa !162
  %20 = load ptr, ptr %10, align 8, !tbaa !163
  %21 = call i32 %2(i32 noundef %19, ptr noundef %20) #45
  br label %26

22:                                               ; preds = %3
  %23 = load ptr, ptr %6, align 8, !tbaa !165
  %24 = call i32 @"\01_pthread_join"(ptr noundef %23, ptr noundef null) #45
  %25 = load i32, ptr %12, align 8, !tbaa !164
  br label %26

26:                                               ; preds = %22, %18
  %27 = phi i32 [ %21, %18 ], [ %25, %22 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i32 %27
}

; Function Attrs: nounwind uwtable
define internal noalias noundef ptr @launch(ptr noundef captures(none) initializes((24, 28)) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !160
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8, !tbaa !162
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !163
  %7 = tail call i32 %2(i32 noundef %4, ptr noundef %6) #45
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i32 %7, ptr %8, align 8, !tbaa !164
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
  store i64 1, ptr %13, align 8, !tbaa !72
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
  store ptr %18, ptr %21, align 8, !tbaa !75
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
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !157
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !15
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #45
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %39, ptr noundef nonnull readonly align 1 %36, i64 noundef %37, i1 noundef false) #45
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !19
  %41 = ptrtoint ptr %39 to i64
  %42 = load i64, ptr %8, align 8, !tbaa !76
  %43 = load i64, ptr %29, align 8, !tbaa !78
  %44 = icmp eq i64 %42, %43
  br i1 %44, label %45, label %47

45:                                               ; preds = %32
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %46 = load i64, ptr %8, align 8, !tbaa !76
  br label %47

47:                                               ; preds = %32, %45
  %48 = phi i64 [ %46, %45 ], [ %42, %32 ]
  %49 = load ptr, ptr %30, align 8, !tbaa !77
  %50 = add nsw i64 %48, 1
  store i64 %50, ptr %8, align 8, !tbaa !76
  %51 = getelementptr inbounds i64, ptr %49, i64 %48
  store i64 %41, ptr %51, align 8, !tbaa !20
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !6
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !167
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
  %7 = load i64, ptr %0, align 8, !tbaa !76
  %8 = shl i64 %7, 3
  %9 = add i64 %8, 8
  %10 = tail call fastcc ptr @rt_alloc(i64 noundef %9, i1 noundef zeroext true)
  %11 = load i64, ptr %0, align 8, !tbaa !76
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %35

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !77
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
  br i1 %30, label %31, label %19, !llvm.loop !168

31:                                               ; preds = %19
  %32 = icmp eq i64 %11, %18
  br i1 %32, label %35, label %33

33:                                               ; preds = %13, %31
  %34 = phi i64 [ 0, %13 ], [ %18, %31 ]
  br label %38

35:                                               ; preds = %38, %31, %3
  %36 = tail call i32 @fork() #45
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
  br i1 %45, label %35, label %38, !llvm.loop !169

46:                                               ; preds = %35
  %47 = icmp eq ptr %2, null
  br i1 %47, label %62, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %1, align 1, !tbaa !19
  %50 = icmp eq i8 %49, 0
  %51 = select i1 %50, ptr @.str.179, ptr %1
  %52 = load ptr, ptr @__stdinp, align 8, !tbaa !17
  %53 = tail call ptr @"\01_freopen"(ptr noundef nonnull %51, ptr noundef nonnull @.str.24, ptr noundef %52) #45
  %54 = icmp eq ptr %53, null
  br i1 %54, label %59, label %55

55:                                               ; preds = %48
  %56 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %57 = tail call ptr @"\01_freopen"(ptr noundef nonnull %2, ptr noundef nonnull @.str.29, ptr noundef %56) #45
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55, %48
  tail call void @_exit(i32 noundef 127) #61
  unreachable

60:                                               ; preds = %55
  %61 = tail call i32 @dup2(i32 noundef 1, i32 noundef 2) #45
  br label %62

62:                                               ; preds = %46, %60
  %63 = load ptr, ptr %10, align 8, !tbaa !15
  %64 = tail call i32 @execvp(ptr noundef %63, ptr noundef nonnull %10) #45
  tail call void @_exit(i32 noundef 127) #61
  unreachable

65:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %66 = icmp slt i32 %36, 0
  br i1 %66, label %80, label %67

67:                                               ; preds = %65
  %68 = call i32 @"\01_waitpid"(i32 noundef %36, ptr noundef nonnull %4, i32 noundef 0) #45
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %5 = call i32 @timespec_get(ptr noundef nonnull %1, i32 noundef 1) #45
  %6 = load i64, ptr %1, align 8, !tbaa !170
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !171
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

declare i32 @timespec_get(ptr noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal i64 @rt_random(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca %struct.timespec, align 8
  %5 = alloca %struct.timespec, align 8
  %6 = icmp sgt i64 %0, %1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.34, i32 noundef %2) #60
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
  %17 = load i64, ptr %5, align 8, !tbaa !170
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !171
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
  %46 = load i64, ptr %4, align 8, !tbaa !170
  %47 = shl i64 %46, 30
  %48 = load i64, ptr %38, align 8, !tbaa !171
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
  br i1 %62, label %63, label %41, !llvm.loop !172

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
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = load i32, ptr %6, align 4, !tbaa !173
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %10 = load i32, ptr %9, align 8, !tbaa !175
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !176
  %14 = sext i32 %13 to i64
  %15 = load i32, ptr %2, align 8, !tbaa !177
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !171
  %19 = load <2 x i32>, ptr %5, align 8, !tbaa !6
  %20 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 32
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 7, ptr %22, align 8, !tbaa !20
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %21, ptr %23, align 8, !tbaa !75
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 0, ptr %24, align 8, !tbaa !20
  %25 = add nsw <2 x i32> %19, <i32 1, i32 1900>
  %26 = shufflevector <2 x i32> %25, <2 x i32> poison, <2 x i32> <i32 1, i32 0>
  %27 = sext <2 x i32> %26 to <2 x i64>
  store <2 x i64> %27, ptr %21, align 8, !tbaa !20
  %28 = getelementptr inbounds nuw i8, ptr %20, i64 48
  store i64 %8, ptr %28, align 8, !tbaa !20
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 56
  store i64 %11, ptr %29, align 8, !tbaa !20
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 64
  store i64 %14, ptr %30, align 8, !tbaa !20
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 72
  store i64 %16, ptr %31, align 8, !tbaa !20
  %32 = sdiv i64 %18, 1000000
  store i64 7, ptr %20, align 8, !tbaa !76
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 80
  store i64 %32, ptr %33, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret ptr %20
}

declare ptr @localtime_r(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal noundef double @rt_sqrt(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp olt double %0, 0.000000e+00
  br i1 %3, label %4, label %7

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.35, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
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
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.36, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #60
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0)
  ret double %8
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #31 {
  %3 = tail call double @llvm.pow.f64(double %0, double %1)
  ret double %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.pow.f64(double, double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_exp(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @llvm.exp.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.exp.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_sin(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @llvm.sin.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sin.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @rt_cos(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @llvm.cos.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.cos.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #31 {
  %2 = tail call double @llvm.tan.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.tan.f64(double) #32

; Function Attrs: nounwind uwtable
define internal i64 @rt_round(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.round.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.180)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #12

; Function Attrs: nounwind uwtable
define internal i64 @rt_floor(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.floor.f64(double %0)
  %4 = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ugt double %4, 9.200000e+18
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = tail call ptr @rt_dec_text(double noundef %3)
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.180)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.180)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #60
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
  %5 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #45
  %6 = add i64 %5, 1
  %7 = tail call fastcc ptr @rt_alloc(i64 noundef %6, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %7, ptr noundef nonnull readonly align 1 %2, i64 noundef %5, i1 noundef false) #45
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 %5
  store i8 0, ptr %8, align 1, !tbaa !19
  br label %9

9:                                                ; preds = %1, %4
  %10 = phi ptr [ %7, %4 ], [ @.str.9, %1 ]
  ret ptr %10
}

; Function Attrs: nofree nounwind memory(read)
declare noundef ptr @getenv(ptr noundef captures(none)) local_unnamed_addr #33

; Function Attrs: nounwind uwtable
define internal void @rt_wait(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca %struct.timespec, align 8
  %4 = fcmp oge double %0, 0.000000e+00
  %5 = fcmp olt double %0, 1.000000e+09
  %6 = and i1 %4, %5
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = tail call ptr @rt_dec_text(double noundef %0)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.37, ptr noundef %8)
  tail call void @rt_fail(ptr noundef %9, i32 noundef %1) #60
  unreachable

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %11 = fptosi double %0 to i64
  store i64 %11, ptr %3, align 8, !tbaa !170
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %0, %13
  %15 = fmul double %14, 1.000000e+09
  %16 = fptosi double %15 to i64
  store i64 %16, ptr %12, align 8, !tbaa !171
  br label %17

17:                                               ; preds = %20, %10
  %18 = call i32 @"\01_nanosleep"(ptr noundef nonnull %3, ptr noundef nonnull %3) #45
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = call ptr @__error() #45
  %22 = load i32, ptr %21, align 4, !tbaa !6
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %17, label %24, !llvm.loop !178

24:                                               ; preds = %17, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

declare i32 @"\01_nanosleep"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #45
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 104
  store i64 %5, ptr %6, align 8, !tbaa !179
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %16, ptr noundef align 1 %12, i64 noundef %15, i1 noundef false) #45
  %17 = load i64, ptr %4, align 8, !tbaa !181
  %18 = add i64 %17, %15
  store i64 %18, ptr %4, align 8, !tbaa !181
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 %15
  %20 = sub i64 %13, %15
  %21 = icmp eq i64 %18, 64
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  call fastcc void @sha_compress(ptr noundef nonnull %2, ptr noundef %9)
  store i64 0, ptr %4, align 8, !tbaa !181
  br label %23

23:                                               ; preds = %22, %10
  %24 = phi i64 [ 0, %22 ], [ %18, %10 ]
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %26, label %10, !llvm.loop !182

26:                                               ; preds = %23, %1
  call fastcc void @sha_end(ptr noundef %2, ptr noundef %3)
  %27 = call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %57, %28 ]
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %31 = load i8, ptr %30, align 2, !tbaa !19
  %32 = lshr i8 %31, 4
  %33 = zext nneg i8 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !19
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !19
  %43 = or disjoint i64 %29, 1
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !19
  %46 = lshr i8 %45, 4
  %47 = zext nneg i8 %46 to i64
  %48 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !19
  %50 = shl nuw nsw i64 %43, 1
  %51 = getelementptr inbounds nuw i8, ptr %27, i64 %50
  store i8 %49, ptr %51, align 1, !tbaa !19
  %52 = and i8 %45, 15
  %53 = zext nneg i8 %52 to i64
  %54 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 %55, ptr %56, align 1, !tbaa !19
  %57 = add nuw nsw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !183

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #34 {
  %3 = alloca [72 x i8], align 16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !179
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) %3, i8 0, i64 72, i1 false)
  store i8 -128, ptr %3, align 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %8 = load i64, ptr %7, align 8, !tbaa !181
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
  store i64 %36, ptr %4, align 8, !tbaa !179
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %47, ptr noundef align 1 %43, i64 noundef %46, i1 noundef false) #45
  %48 = load i64, ptr %7, align 8, !tbaa !181
  %49 = add i64 %48, %46
  store i64 %49, ptr %7, align 8, !tbaa !181
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %46
  %51 = sub i64 %44, %46
  %52 = icmp eq i64 %49, 64
  br i1 %52, label %53, label %54

53:                                               ; preds = %41
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %40)
  store i64 0, ptr %7, align 8, !tbaa !181
  br label %54

54:                                               ; preds = %53, %41
  %55 = phi i64 [ 0, %53 ], [ %49, %41 ]
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %38, label %41, !llvm.loop !182

57:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  br i1 %84, label %57, label %58, !llvm.loop !184
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hmac(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = alloca %struct.Sha, align 8
  %4 = alloca %struct.Sha, align 8
  %5 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call fastcc void @hmac_start(ptr noundef %3, ptr noundef %4, ptr noundef nonnull readonly %0, i64 noundef %6)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 104
  %9 = load i64, ptr %8, align 8, !tbaa !179
  %10 = add i64 %9, %7
  store i64 %10, ptr %8, align 8, !tbaa !179
  %11 = icmp eq i64 %7, 0
  br i1 %11, label %32, label %12

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %15 = load i64, ptr %13, align 8, !tbaa !181
  br label %16

16:                                               ; preds = %29, %12
  %17 = phi i64 [ %15, %12 ], [ %30, %29 ]
  %18 = phi ptr [ %1, %12 ], [ %25, %29 ]
  %19 = phi i64 [ %7, %12 ], [ %26, %29 ]
  %20 = sub i64 64, %17
  %21 = call i64 @llvm.umin.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %22, ptr noundef align 1 %18, i64 noundef %21, i1 noundef false) #45
  %23 = load i64, ptr %13, align 8, !tbaa !181
  %24 = add i64 %23, %21
  store i64 %24, ptr %13, align 8, !tbaa !181
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 %21
  %26 = sub i64 %19, %21
  %27 = icmp eq i64 %24, 64
  br i1 %27, label %28, label %29

28:                                               ; preds = %16
  call fastcc void @sha_compress(ptr noundef nonnull %3, ptr noundef %14)
  store i64 0, ptr %13, align 8, !tbaa !181
  br label %29

29:                                               ; preds = %28, %16
  %30 = phi i64 [ 0, %28 ], [ %24, %16 ]
  %31 = icmp eq i64 %26, 0
  br i1 %31, label %32, label %16, !llvm.loop !182

32:                                               ; preds = %29, %2
  call fastcc void @sha_end(ptr noundef %3, ptr noundef nonnull %5)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 104
  %34 = load i64, ptr %33, align 8, !tbaa !179
  %35 = add i64 %34, 32
  store i64 %35, ptr %33, align 8, !tbaa !179
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %38 = load i64, ptr %36, align 8, !tbaa !181
  br label %39

39:                                               ; preds = %52, %32
  %40 = phi i64 [ %38, %32 ], [ %53, %52 ]
  %41 = phi ptr [ %5, %32 ], [ %48, %52 ]
  %42 = phi i64 [ 32, %32 ], [ %49, %52 ]
  %43 = sub i64 64, %40
  %44 = call i64 @llvm.umin.i64(i64 %43, i64 %42)
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %45, ptr noundef align 1 %41, i64 noundef %44, i1 noundef false) #45
  %46 = load i64, ptr %36, align 8, !tbaa !181
  %47 = add i64 %46, %44
  store i64 %47, ptr %36, align 8, !tbaa !181
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  %49 = sub i64 %42, %44
  %50 = icmp eq i64 %47, 64
  br i1 %50, label %51, label %52

51:                                               ; preds = %39
  call fastcc void @sha_compress(ptr noundef nonnull %4, ptr noundef %37)
  store i64 0, ptr %36, align 8, !tbaa !181
  br label %52

52:                                               ; preds = %51, %39
  %53 = phi i64 [ 0, %51 ], [ %47, %39 ]
  %54 = icmp eq i64 %49, 0
  br i1 %54, label %55, label %39, !llvm.loop !182

55:                                               ; preds = %52
  call fastcc void @sha_end(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %56 = call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %86, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 2, !tbaa !19
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !19
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !19
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = or disjoint i64 %58, 1
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 %72
  %74 = load i8, ptr %73, align 1, !tbaa !19
  %75 = lshr i8 %74, 4
  %76 = zext nneg i8 %75 to i64
  %77 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !19
  %79 = shl nuw nsw i64 %72, 1
  %80 = getelementptr inbounds nuw i8, ptr %56, i64 %79
  store i8 %78, ptr %80, align 1, !tbaa !19
  %81 = and i8 %74, 15
  %82 = zext nneg i8 %81 to i64
  %83 = getelementptr inbounds nuw i8, ptr @.str.181, i64 %82
  %84 = load i8, ptr %83, align 1, !tbaa !19
  %85 = getelementptr inbounds nuw i8, ptr %80, i64 1
  store i8 %84, ptr %85, align 1, !tbaa !19
  %86 = add nuw nsw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !183

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.182, ptr noundef nonnull @.str.24) #45
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %1
  %6 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 1, i64 noundef 32, ptr noundef nonnull %3)
  %7 = icmp eq i64 %6, 32
  %8 = tail call i32 @fclose(ptr noundef nonnull %3)
  br i1 %7, label %10, label %9

9:                                                ; preds = %5, %1
  tail call void @rt_fail(ptr noundef nonnull @.str.183, i32 noundef %0) #60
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
  %34 = getelementptr inbounds nuw i8, ptr @.str.184, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !19
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 1
  store i8 %35, ptr %13, align 1, !tbaa !19
  %37 = lshr i32 %31, 12
  %38 = and i32 %37, 63
  %39 = zext nneg i32 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.184, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 2
  store i8 %41, ptr %36, align 1, !tbaa !19
  %43 = lshr i32 %31, 6
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.184, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 %47, ptr %42, align 1, !tbaa !19
  br i1 %24, label %49, label %56

49:                                               ; preds = %30
  %50 = and i32 %31, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.184, i64 %51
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
define internal noundef ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 16
  %4 = alloca [32 x i8], align 16
  %5 = alloca [23 x i8], align 16
  %6 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %7 = tail call ptr @"\01_fopen"(ptr noundef nonnull @.str.182, ptr noundef nonnull @.str.24) #45
  %8 = icmp eq ptr %7, null
  br i1 %8, label %13, label %9

9:                                                ; preds = %2
  %10 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 22, ptr noundef nonnull %7)
  %11 = icmp eq i64 %10, 22
  %12 = tail call i32 @fclose(ptr noundef nonnull %7)
  br i1 %11, label %70, label %13

13:                                               ; preds = %9, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.183, i32 noundef %1) #60
  unreachable

14:                                               ; preds = %70
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %15, align 2, !tbaa !19
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %16 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.39, i32 noundef 600000, ptr noundef nonnull %5)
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
  %40 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !19
  %42 = getelementptr inbounds nuw i8, ptr %19, i64 1
  store i8 %41, ptr %19, align 1, !tbaa !19
  %43 = lshr i32 %37, 12
  %44 = and i32 %43, 63
  %45 = zext nneg i32 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %45
  %47 = load i8, ptr %46, align 1, !tbaa !19
  %48 = getelementptr inbounds nuw i8, ptr %19, i64 2
  store i8 %47, ptr %42, align 1, !tbaa !19
  %49 = lshr i32 %37, 6
  %50 = and i32 %49, 63
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %19, i64 3
  store i8 %53, ptr %48, align 1, !tbaa !19
  br i1 %30, label %55, label %62

55:                                               ; preds = %36
  %56 = and i32 %37, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %19, i64 4
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = add nuw nsw i64 %20, 3
  br label %18

62:                                               ; preds = %36
  store i8 61, ptr %54, align 1, !tbaa !19
  %63 = getelementptr inbounds nuw i8, ptr %19, i64 4
  store i8 0, ptr %63, align 1, !tbaa !19
  %64 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #45
  %65 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %17) #45
  %66 = add i64 %65, 1
  %67 = add i64 %66, %64
  %68 = call fastcc ptr @rt_alloc(i64 noundef %67, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %68, ptr noundef nonnull readonly align 16 %6, i64 noundef %64, i1 noundef false) #45
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 %64
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %69, ptr noundef nonnull readonly align 1 %17, i64 noundef %66, i1 noundef false) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %68

70:                                               ; preds = %9, %70
  %71 = phi i64 [ %87, %70 ], [ 0, %9 ]
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 %71
  %73 = load i8, ptr %72, align 2, !tbaa !19
  %74 = urem i8 %73, 62
  %75 = zext nneg i8 %74 to i64
  %76 = getelementptr inbounds nuw i8, ptr @.str.38, i64 %75
  %77 = load i8, ptr %76, align 1, !tbaa !19
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 %71
  store i8 %77, ptr %78, align 2, !tbaa !19
  %79 = or disjoint i64 %71, 1
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 %79
  %81 = load i8, ptr %80, align 1, !tbaa !19
  %82 = urem i8 %81, 62
  %83 = zext nneg i8 %82 to i64
  %84 = getelementptr inbounds nuw i8, ptr @.str.38, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !19
  %86 = getelementptr inbounds nuw i8, ptr %5, i64 %79
  store i8 %85, ptr %86, align 1, !tbaa !19
  %87 = add nuw nsw i64 %71, 2
  %88 = icmp eq i64 %87, 22
  br i1 %88, label %14, label %70, !llvm.loop !185
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull %3) unnamed_addr #34 {
  %5 = alloca %struct.Sha, align 8
  %6 = alloca %struct.Sha, align 8
  %7 = alloca %struct.Sha, align 8
  %8 = alloca [32 x i8], align 16
  %9 = alloca %struct.Sha, align 8
  %10 = alloca [64 x i8], align 16
  %11 = alloca [8 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %12 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  call fastcc void @hmac_start(ptr noundef %5, ptr noundef %6, ptr noundef nonnull %0, i64 noundef %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !186
  %13 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 104
  %15 = load i64, ptr %14, align 8, !tbaa !179
  %16 = add i64 %15, %13
  store i64 %16, ptr %14, align 8, !tbaa !179
  %17 = icmp eq i64 %13, 0
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 96
  br i1 %17, label %19, label %21

19:                                               ; preds = %4
  %20 = load i64, ptr %18, align 8, !tbaa !181
  br label %42

21:                                               ; preds = %4
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %23 = load i64, ptr %18, align 8, !tbaa !181
  br label %24

24:                                               ; preds = %37, %21
  %25 = phi i64 [ %23, %21 ], [ %38, %37 ]
  %26 = phi ptr [ %1, %21 ], [ %33, %37 ]
  %27 = phi i64 [ %13, %21 ], [ %34, %37 ]
  %28 = sub i64 64, %25
  %29 = call i64 @llvm.umin.i64(i64 %28, i64 %27)
  %30 = getelementptr inbounds nuw i8, ptr %22, i64 %25
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %30, ptr noundef align 1 %26, i64 noundef %29, i1 noundef false) #45
  %31 = load i64, ptr %18, align 8, !tbaa !181
  %32 = add i64 %31, %29
  store i64 %32, ptr %18, align 8, !tbaa !181
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 %29
  %34 = sub i64 %27, %29
  %35 = icmp eq i64 %32, 64
  br i1 %35, label %36, label %37

36:                                               ; preds = %24
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %22)
  store i64 0, ptr %18, align 8, !tbaa !181
  br label %37

37:                                               ; preds = %36, %24
  %38 = phi i64 [ 0, %36 ], [ %32, %24 ]
  %39 = icmp eq i64 %34, 0
  br i1 %39, label %40, label %24, !llvm.loop !182

40:                                               ; preds = %37
  %41 = load i64, ptr %14, align 8, !tbaa !179
  br label %42

42:                                               ; preds = %19, %40
  %43 = phi i64 [ %38, %40 ], [ %20, %19 ]
  %44 = phi i64 [ %41, %40 ], [ %16, %19 ]
  %45 = add i64 %44, 4
  store i64 %45, ptr %14, align 8, !tbaa !179
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %47 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %48

48:                                               ; preds = %61, %42
  %49 = phi i64 [ %43, %42 ], [ %62, %61 ]
  %50 = phi ptr [ @.str.186, %42 ], [ %57, %61 ]
  %51 = phi i64 [ 4, %42 ], [ %58, %61 ]
  %52 = sub i64 64, %49
  %53 = call i64 @llvm.umin.i64(i64 %52, i64 %51)
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %54, ptr noundef align 1 %50, i64 noundef %53, i1 noundef false) #45
  %55 = load i64, ptr %46, align 8, !tbaa !181
  %56 = add i64 %55, %53
  store i64 %56, ptr %46, align 8, !tbaa !181
  %57 = getelementptr inbounds nuw i8, ptr %50, i64 %53
  %58 = sub i64 %51, %53
  %59 = icmp eq i64 %56, 64
  br i1 %59, label %60, label %61

60:                                               ; preds = %48
  call fastcc void @sha_compress(ptr noundef nonnull %7, ptr noundef %47)
  store i64 0, ptr %46, align 8, !tbaa !181
  br label %61

61:                                               ; preds = %60, %48
  %62 = phi i64 [ 0, %60 ], [ %56, %48 ]
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %64, label %48, !llvm.loop !182

64:                                               ; preds = %61
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %9, ptr noundef nonnull align 8 dereferenceable(112) %6, i64 112, i1 false), !tbaa.struct !186
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 104
  %66 = load i64, ptr %65, align 8, !tbaa !179
  %67 = add i64 %66, 32
  store i64 %67, ptr %65, align 8, !tbaa !179
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %70 = load i64, ptr %68, align 8, !tbaa !181
  br label %71

71:                                               ; preds = %84, %64
  %72 = phi i64 [ %70, %64 ], [ %85, %84 ]
  %73 = phi ptr [ %8, %64 ], [ %80, %84 ]
  %74 = phi i64 [ 32, %64 ], [ %81, %84 ]
  %75 = sub i64 64, %72
  %76 = call i64 @llvm.umin.i64(i64 %75, i64 %74)
  %77 = getelementptr inbounds nuw i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %77, ptr noundef align 1 %73, i64 noundef %76, i1 noundef false) #45
  %78 = load i64, ptr %68, align 8, !tbaa !181
  %79 = add i64 %78, %76
  store i64 %79, ptr %68, align 8, !tbaa !181
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 %76
  %81 = sub i64 %74, %76
  %82 = icmp eq i64 %79, 64
  br i1 %82, label %83, label %84

83:                                               ; preds = %71
  call fastcc void @sha_compress(ptr noundef nonnull %9, ptr noundef %69)
  store i64 0, ptr %68, align 8, !tbaa !181
  br label %84

84:                                               ; preds = %83, %71
  %85 = phi i64 [ 0, %83 ], [ %79, %71 ]
  %86 = icmp eq i64 %81, 0
  br i1 %86, label %87, label %71, !llvm.loop !182

87:                                               ; preds = %84
  call fastcc void @sha_end(ptr noundef %9, ptr noundef %8)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 noundef 32, i1 noundef false) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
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
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret void

108:                                              ; preds = %92, %171
  %109 = phi i64 [ %172, %171 ], [ 1, %92 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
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
  br i1 %170, label %171, label %150, !llvm.loop !187

171:                                              ; preds = %150
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  %172 = add nuw nsw i64 %109, 1
  %173 = icmp eq i64 %172, %2
  br i1 %173, label %107, label %108, !llvm.loop !188
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 16
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.40, i64 noundef 14) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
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
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %19, i32 noundef 36) #45
  %21 = icmp eq ptr %20, null
  br i1 %21, label %100, label %22

22:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %23 = ptrtoint ptr %20 to i64
  %24 = ptrtoint ptr %19 to i64
  %25 = sub i64 %23, %24
  %26 = add i64 %25, 1
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %27, ptr noundef nonnull readonly align 1 %19, i64 noundef %25, i1 noundef false) #45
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = getelementptr inbounds nuw i8, ptr %31, i64 1
  store i8 %53, ptr %31, align 1, !tbaa !19
  %55 = lshr i32 %49, 12
  %56 = and i32 %55, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds nuw i8, ptr %31, i64 2
  store i8 %59, ptr %54, align 1, !tbaa !19
  %61 = lshr i32 %49, 6
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 3
  store i8 %65, ptr %60, align 1, !tbaa !19
  br i1 %42, label %67, label %74

67:                                               ; preds = %48
  %68 = and i32 %49, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.185, i64 %69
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
  %77 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #45
  %78 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #45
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
  br i1 %97, label %83, label %86, !llvm.loop !189

98:                                               ; preds = %80, %83, %74
  %99 = phi i64 [ 0, %74 ], [ 1, %80 ], [ %85, %83 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %100

100:                                              ; preds = %98, %18, %7, %12
  %101 = phi i64 [ 0, %7 ], [ 0, %12 ], [ %99, %98 ], [ 0, %18 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %102

102:                                              ; preds = %2, %100
  %103 = phi i64 [ %101, %100 ], [ 0, %2 ]
  ret i64 %103
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_models(ptr noundef %0, ptr noundef %1) local_unnamed_addr #35 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %4 = add i64 %3, 1
  %5 = tail call ptr @malloc(i64 noundef %4) #64
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #60
  unreachable

8:                                                ; preds = %2
  %9 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %0)
  store ptr %1, ptr @set_default, align 8, !tbaa !190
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
  %19 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 10) #45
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
  %28 = tail call ptr @realloc(ptr noundef %14, i64 noundef %27) #63
  store ptr %28, ptr @shapes, align 8, !tbaa !191
  %29 = udiv i64 %22, 3
  %30 = mul i64 %29, 24
  %31 = add i64 %30, 24
  %32 = tail call ptr @malloc(i64 noundef %31) #64
  %33 = icmp ne ptr %28, null
  %34 = icmp ne ptr %32, null
  %35 = and i1 %33, %34
  br i1 %35, label %42, label %41

36:                                               ; preds = %20
  %37 = icmp eq i8 %23, 9
  %38 = zext i1 %37 to i64
  %39 = add nuw nsw i64 %22, %38
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 1
  br label %20, !llvm.loop !193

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
  store ptr %32, ptr %46, align 8, !tbaa !194
  %47 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 9) #45
  br label %48

48:                                               ; preds = %54, %42
  %49 = phi ptr [ %47, %42 ], [ %66, %54 ]
  %50 = phi i64 [ 0, %42 ], [ %67, %54 ]
  %51 = icmp eq i64 %50, %29
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %19, i64 1
  br label %12, !llvm.loop !196

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %49, align 1, !tbaa !19
  %56 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %50
  store ptr %55, ptr %56, align 8, !tbaa !197
  %57 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %55, i32 noundef 9) #45
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %57, align 1, !tbaa !19
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  store ptr %58, ptr %59, align 8, !tbaa !199
  %60 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %58, i32 noundef 9) #45
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %60, align 1, !tbaa !19
  %62 = load i8, ptr %61, align 1, !tbaa !19
  %63 = icmp eq i8 %62, 49
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %65 = zext i1 %63 to i8
  store i8 %65, ptr %64, align 8, !tbaa !200
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2
  %67 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !201

68:                                               ; preds = %12
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_to_json(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call fastcc void @put_json(ptr noundef %4, i64 noundef %0, ptr noundef %1, i32 noundef 0, i32 noundef %2)
  %5 = call fastcc ptr @take_text(ptr noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json(ptr noundef nonnull %0, i64 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) unnamed_addr #35 {
  %6 = alloca [20 x i8], align 16
  %7 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %8 = icmp sgt i32 %3, 500
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = load ptr, ptr %0, align 8, !tbaa !202
  tail call void @free(ptr noundef %10)
  tail call void @rt_fail(ptr noundef nonnull @.str.187, i32 noundef %4) #60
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
  %20 = load i64, ptr %14, align 8, !tbaa !76
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = icmp eq i64 %20, 0
  %24 = select i1 %23, ptr @.str.189, ptr @.str.165
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %24)
  br label %165

25:                                               ; preds = %18
  %26 = icmp eq i64 %19, 0
  %27 = select i1 %26, ptr @.str.164, ptr @.str.188
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %27, i64 noundef 1)
  %28 = load ptr, ptr %15, align 8, !tbaa !77
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !20
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %30, ptr noundef nonnull %16, i32 noundef %17, i32 noundef %4)
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !204

32:                                               ; preds = %11
  %33 = inttoptr i64 %1 to ptr
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %37 = add nsw i32 %3, 1
  br label %38

38:                                               ; preds = %58, %32
  %39 = phi i64 [ -1, %32 ], [ %42, %58 ]
  %40 = phi ptr [ @.str.166, %32 ], [ @.str.188, %58 ]
  %41 = add nsw i64 %39, 1
  %42 = tail call i64 @rt_map_next(ptr noundef %33, i64 noundef %41)
  %43 = icmp sgt i64 %42, -1
  br i1 %43, label %48, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %33, align 8, !tbaa !108
  %46 = icmp eq i64 %45, 0
  %47 = select i1 %46, ptr @.str.190, ptr @.str.168
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %47)
  br label %165

48:                                               ; preds = %38
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %40, i64 noundef 1)
  %49 = load i64, ptr %34, align 8, !tbaa !102
  %50 = icmp eq i64 %49, 0
  %51 = load ptr, ptr %35, align 8, !tbaa !111
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %42
  %53 = load i64, ptr %52, align 8, !tbaa !114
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
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.121, i64 noundef 1)
  %60 = load ptr, ptr %35, align 8, !tbaa !111
  %61 = getelementptr inbounds nuw %struct.Entry, ptr %60, i64 %42
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !122
  %64 = tail call fastcc ptr @after_type(ptr noundef nonnull %36)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %63, ptr noundef nonnull %65, i32 noundef %37, i32 noundef %4)
  br label %38, !llvm.loop !205

66:                                               ; preds = %11
  %67 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.191)
  br i1 %67, label %68, label %70

68:                                               ; preds = %66
  %69 = inttoptr i64 %1 to ptr
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %69)
  br label %165

70:                                               ; preds = %66
  %71 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.192)
  br i1 %71, label %72, label %101

72:                                               ; preds = %70
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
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
  store i8 %79, ptr %81, align 1, !tbaa !19
  %82 = udiv i64 %76, 10
  %83 = icmp ult i64 %76, 10
  br i1 %83, label %84, label %74, !llvm.loop !49

84:                                               ; preds = %74
  %85 = icmp slt i64 %1, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %84
  store i8 45, ptr %7, align 16, !tbaa !19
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
  %95 = load i8, ptr %94, align 1, !tbaa !19
  %96 = add i64 %91, 1
  %97 = getelementptr inbounds nuw i8, ptr %7, i64 %91
  store i8 %95, ptr %97, align 1, !tbaa !19
  %98 = icmp eq i64 %93, 0
  br i1 %98, label %99, label %90, !llvm.loop !206

99:                                               ; preds = %90, %87
  %100 = phi i64 [ %88, %87 ], [ %96, %90 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %100)
  br label %165

101:                                              ; preds = %70
  %102 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.193)
  br i1 %102, label %103, label %107

103:                                              ; preds = %101
  %104 = and i64 %1, 1
  %105 = icmp eq i64 %104, 0
  %106 = select i1 %105, ptr @.str.170, ptr @.str.169
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %106)
  br label %165

107:                                              ; preds = %101
  %108 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.194)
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
  %115 = phi ptr [ %7, %113 ], [ @.str.195, %109 ]
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %115)
  br label %165

116:                                              ; preds = %107
  %117 = icmp eq i64 %1, 0
  br i1 %117, label %138, label %118

118:                                              ; preds = %116
  %119 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.196)
  br i1 %119, label %120, label %139

120:                                              ; preds = %118
  %121 = inttoptr i64 %1 to ptr
  %122 = tail call fastcc ptr @time_text(ptr noundef nonnull %121)
  %123 = getelementptr inbounds nuw i8, ptr %121, i64 24
  %124 = load i64, ptr %123, align 8, !tbaa !20
  %125 = icmp eq i64 %124, 0
  br i1 %125, label %126, label %136

126:                                              ; preds = %120
  %127 = getelementptr inbounds nuw i8, ptr %121, i64 32
  %128 = load i64, ptr %127, align 8, !tbaa !20
  %129 = icmp eq i64 %128, 0
  br i1 %129, label %130, label %136

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %121, i64 40
  %132 = load i64, ptr %131, align 8, !tbaa !20
  %133 = icmp eq i64 %132, 0
  br i1 %133, label %134, label %136

134:                                              ; preds = %130
  %135 = tail call fastcc ptr @copy_part(ptr noundef %122, i64 noundef 10)
  br label %136

136:                                              ; preds = %120, %126, %130, %134
  %137 = phi ptr [ %135, %134 ], [ %122, %130 ], [ %122, %126 ], [ %122, %120 ]
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %137)
  br label %165

138:                                              ; preds = %116
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull @.str.195)
  br label %165

139:                                              ; preds = %118
  %140 = tail call fastcc ptr @find_shape(ptr noundef nonnull %2)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 8
  %142 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %143 = inttoptr i64 %1 to ptr
  %144 = add nsw i32 %3, 1
  br label %145

145:                                              ; preds = %152, %139
  %146 = phi i64 [ 0, %139 ], [ %164, %152 ]
  %147 = load i64, ptr %141, align 8, !tbaa !207
  %148 = icmp slt i64 %146, %147
  br i1 %148, label %152, label %149

149:                                              ; preds = %145
  %150 = icmp eq i64 %147, 0
  %151 = select i1 %150, ptr @.str.190, ptr @.str.168
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %151)
  br label %165

152:                                              ; preds = %145
  %153 = icmp eq i64 %146, 0
  %154 = select i1 %153, ptr @.str.166, ptr @.str.188
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %154, i64 noundef 1)
  %155 = load ptr, ptr %142, align 8, !tbaa !209
  %156 = getelementptr inbounds nuw %struct.Field, ptr %155, i64 %146
  %157 = load ptr, ptr %156, align 8, !tbaa !197
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %157)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.121, i64 noundef 1)
  %158 = getelementptr inbounds nuw i64, ptr %143, i64 %146
  %159 = load i64, ptr %158, align 8, !tbaa !20
  %160 = load ptr, ptr %142, align 8, !tbaa !209
  %161 = getelementptr inbounds nuw %struct.Field, ptr %160, i64 %146
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 8
  %163 = load ptr, ptr %162, align 8, !tbaa !199
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %159, ptr noundef %163, i32 noundef %144, i32 noundef %4)
  %164 = add nuw nsw i64 %146, 1
  br label %145, !llvm.loop !210

165:                                              ; preds = %44, %99, %114, %138, %149, %136, %103, %68, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @take_text(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #35 {
  %2 = load ptr, ptr %0, align 8, !tbaa !202
  %3 = icmp eq ptr %2, null
  %4 = select i1 %3, ptr @.str.9, ptr %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !211
  %7 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef %6)
  %8 = load ptr, ptr %0, align 8, !tbaa !202
  tail call void @free(ptr noundef %8)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_from_json(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Reader, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  store ptr %0, ptr %4, align 8, !tbaa !212
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %0, ptr %5, align 8, !tbaa !214
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr @.str.9, ptr %6, align 8, !tbaa !215
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 %2, ptr %7, align 8, !tbaa !216
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %8, align 4, !tbaa !217
  %9 = call fastcc i64 @json_value(ptr noundef %4, ptr noundef %1)
  %10 = call fastcc signext i8 @json_next(ptr noundef %4)
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  call fastcc void @json_broken(ptr noundef %4) #60
  unreachable

13:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i64 %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %1) unnamed_addr #35 {
  %3 = alloca ptr, align 8
  %4 = tail call fastcc signext i8 @json_next(ptr noundef %0)
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

7:                                                ; preds = %2
  %8 = load i8, ptr %1, align 1, !tbaa !19
  switch i8 %8, label %89 [
    i8 91, label %9
    i8 123, label %34
  ]

9:                                                ; preds = %7
  %10 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 91)
  br i1 %10, label %12, label %11

11:                                               ; preds = %9
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.203) #60
  unreachable

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %14 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.192)
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.194)
  br i1 %16, label %21, label %17

17:                                               ; preds = %15
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.193)
  %19 = xor i1 %18, true
  %20 = zext i1 %19 to i64
  br label %21

21:                                               ; preds = %17, %15, %12
  %22 = phi i64 [ 0, %15 ], [ 0, %12 ], [ %20, %17 ]
  %23 = tail call ptr @rt_list(i64 noundef 0, i64 noundef %22)
  tail call fastcc void @json_enter(ptr noundef %0)
  %24 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 93)
  br i1 %24, label %25, label %29

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %27 = load i32, ptr %26, align 4, !tbaa !217
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %26, align 4, !tbaa !217
  br label %32

29:                                               ; preds = %21, %29
  %30 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %13)
  tail call void @rt_list_add(ptr noundef %23, i64 noundef %30)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef signext 93)
  br i1 %31, label %29, label %32, !llvm.loop !218

32:                                               ; preds = %29, %25
  %33 = ptrtoint ptr %23 to i64
  br label %252

34:                                               ; preds = %7
  %35 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 123)
  br i1 %35, label %37, label %36

36:                                               ; preds = %34
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.204) #60
  unreachable

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %39 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %38, ptr noundef nonnull @.str.191)
  %40 = zext i1 %39 to i64
  %41 = tail call ptr @rt_map(i64 noundef %40, i64 noundef 1)
  %42 = tail call fastcc ptr @after_type(ptr noundef nonnull %38)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !215
  tail call fastcc void @json_enter(ptr noundef %0)
  %46 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 125)
  br i1 %46, label %49, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 48
  br label %53

49:                                               ; preds = %37
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %51 = load i32, ptr %50, align 4, !tbaa !217
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %50, align 4, !tbaa !217
  br label %87

53:                                               ; preds = %47, %79
  %54 = tail call fastcc signext i8 @json_next(ptr noundef %0)
  %55 = tail call fastcc ptr @json_text(ptr noundef %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  store ptr @.str.9, ptr %3, align 8, !tbaa !15
  store ptr %55, ptr %44, align 8, !tbaa !215
  %56 = tail call ptr @__error() #45
  store i32 0, ptr %56, align 4, !tbaa !6
  %57 = load i64, ptr %48, align 8, !tbaa !102
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %75

59:                                               ; preds = %53
  %60 = call i64 @strtoll(ptr noundef %55, ptr noundef nonnull %3, i32 noundef 10)
  %61 = load i64, ptr %48, align 8, !tbaa !102
  %62 = icmp eq i64 %61, 0
  br i1 %62, label %63, label %75

63:                                               ; preds = %59
  %64 = load i8, ptr %55, align 1, !tbaa !19
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %74, label %66

66:                                               ; preds = %63
  %67 = load ptr, ptr %3, align 8, !tbaa !15
  %68 = load i8, ptr %67, align 1, !tbaa !19
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %70, label %74

70:                                               ; preds = %66
  %71 = tail call ptr @__error() #45
  %72 = load i32, ptr %71, align 4, !tbaa !6
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %75, label %74

74:                                               ; preds = %70, %66, %63
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.205) #60
  unreachable

75:                                               ; preds = %53, %70, %59
  %76 = phi i64 [ %60, %59 ], [ %60, %70 ], [ 0, %53 ]
  %77 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 58)
  br i1 %77, label %79, label %78

78:                                               ; preds = %75
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

79:                                               ; preds = %75
  %80 = load i64, ptr %48, align 8, !tbaa !102
  %81 = icmp eq i64 %80, 0
  %82 = ptrtoint ptr %55 to i64
  %83 = select i1 %81, i64 %76, i64 %82
  %84 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %43)
  %85 = tail call ptr @rt_map_place(ptr noundef nonnull %41, i64 noundef %83)
  store i64 %84, ptr %85, align 8, !tbaa !20
  store ptr %45, ptr %44, align 8, !tbaa !215
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %86 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef signext 125)
  br i1 %86, label %53, label %87, !llvm.loop !219

87:                                               ; preds = %79, %49
  %88 = ptrtoint ptr %41 to i64
  br label %252

89:                                               ; preds = %7
  %90 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.191)
  br i1 %90, label %91, label %97

91:                                               ; preds = %89
  %92 = icmp eq i8 %4, 34
  br i1 %92, label %94, label %93

93:                                               ; preds = %91
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.206) #60
  unreachable

94:                                               ; preds = %91
  %95 = tail call fastcc ptr @json_text(ptr noundef %0)
  %96 = ptrtoint ptr %95 to i64
  br label %252

97:                                               ; preds = %89
  %98 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.193)
  br i1 %98, label %99, label %104

99:                                               ; preds = %97
  %100 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.169)
  br i1 %100, label %252, label %101

101:                                              ; preds = %99
  %102 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.170)
  br i1 %102, label %252, label %103

103:                                              ; preds = %101
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.207) #60
  unreachable

104:                                              ; preds = %97
  %105 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.192)
  br i1 %105, label %108, label %106

106:                                              ; preds = %104
  %107 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.194)
  br i1 %107, label %108, label %131

108:                                              ; preds = %106, %104
  %109 = icmp ne i8 %4, 45
  %110 = add i8 %4, -58
  %111 = icmp ult i8 %110, -10
  %112 = and i1 %109, %111
  br i1 %112, label %113, label %115

113:                                              ; preds = %108
  %114 = select i1 %105, ptr @.str.208, ptr @.str.209
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %114) #60
  unreachable

115:                                              ; preds = %108
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %117 = load ptr, ptr %116, align 8, !tbaa !214
  %118 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  %119 = tail call ptr @__error() #45
  store i32 0, ptr %119, align 4, !tbaa !6
  br i1 %105, label %120, label %128

120:                                              ; preds = %115
  %121 = tail call i64 @strtoll(ptr noundef captures(none) %117, ptr noundef null, i32 noundef 10)
  br i1 %118, label %122, label %126

122:                                              ; preds = %120
  %123 = tail call ptr @__error() #45
  %124 = load i32, ptr %123, align 4, !tbaa !6
  %125 = icmp eq i32 %124, 0
  br i1 %125, label %252, label %126

126:                                              ; preds = %122, %120
  %127 = phi ptr [ @.str.210, %122 ], [ @.str.208, %120 ]
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %127) #60
  unreachable

128:                                              ; preds = %115
  %129 = tail call double @"\01_strtod"(ptr noundef %117, ptr noundef null) #45
  %130 = bitcast double %129 to i64
  br label %252

131:                                              ; preds = %106
  %132 = tail call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @.str.201)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 %132
  %134 = load i8, ptr %133, align 1, !tbaa !19
  %135 = icmp eq i8 %134, 63
  br i1 %135, label %136, label %138

136:                                              ; preds = %131
  %137 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.195)
  br i1 %137, label %252, label %138

138:                                              ; preds = %136, %131
  %139 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.196)
  br i1 %139, label %140, label %160

140:                                              ; preds = %138
  %141 = icmp eq i8 %4, 34
  br i1 %141, label %142, label %144

142:                                              ; preds = %140
  %143 = tail call fastcc ptr @json_text(ptr noundef %0)
  br label %144

144:                                              ; preds = %140, %142
  %145 = phi ptr [ %143, %142 ], [ @.str.9, %140 ]
  %146 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %145) #45
  %147 = icmp ult i64 %146, 10
  br i1 %147, label %156, label %148

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 4
  %150 = load i8, ptr %149, align 1, !tbaa !19
  %151 = icmp eq i8 %150, 45
  br i1 %151, label %152, label %156

152:                                              ; preds = %148
  %153 = getelementptr inbounds nuw i8, ptr %145, i64 7
  %154 = load i8, ptr %153, align 1, !tbaa !19
  %155 = icmp eq i8 %154, 45
  br i1 %155, label %157, label %156

156:                                              ; preds = %152, %148, %144
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.211) #60
  unreachable

157:                                              ; preds = %152
  %158 = tail call fastcc ptr @text_time(ptr noundef nonnull %145)
  %159 = ptrtoint ptr %158 to i64
  br label %252

160:                                              ; preds = %138
  %161 = tail call fastcc ptr @find_shape(ptr noundef nonnull %1)
  %162 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef signext 123)
  br i1 %162, label %166, label %163

163:                                              ; preds = %160
  %164 = load ptr, ptr %161, align 8, !tbaa !220
  %165 = tail call ptr @rt_join(ptr noundef nonnull @.str.218, ptr noundef %164)
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef %165) #60
  unreachable

166:                                              ; preds = %160
  %167 = getelementptr inbounds nuw i8, ptr %161, i64 8
  %168 = load i64, ptr %167, align 8, !tbaa !207
  %169 = icmp eq i64 %168, 0
  %170 = shl i64 %168, 3
  %171 = select i1 %169, i64 8, i64 %170
  %172 = tail call fastcc ptr @rt_alloc(i64 noundef %171, i1 noundef zeroext true)
  %173 = load i64, ptr %167, align 8, !tbaa !207
  %174 = add i64 %173, 1
  %175 = tail call fastcc ptr @rt_alloc(i64 noundef %174, i1 noundef zeroext false)
  %176 = load i64, ptr %167, align 8, !tbaa !207
  %177 = add i64 %176, 1
  tail call void @llvm.memset.p0.i64(ptr noundef align 1 %175, i8 noundef 0, i64 noundef %177, i1 noundef false) #45
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %179 = load ptr, ptr %178, align 8, !tbaa !215
  tail call fastcc void @json_enter(ptr noundef nonnull %0)
  %180 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef signext 125)
  br i1 %180, label %183, label %181

181:                                              ; preds = %166
  %182 = getelementptr inbounds nuw i8, ptr %161, i64 16
  br label %187

183:                                              ; preds = %166
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %185 = load i32, ptr %184, align 4, !tbaa !217
  %186 = add nsw i32 %185, -1
  store i32 %186, ptr %184, align 4, !tbaa !217
  br label %222

187:                                              ; preds = %181, %220
  %188 = tail call fastcc signext i8 @json_next(ptr noundef nonnull %0)
  %189 = tail call fastcc ptr @json_text(ptr noundef nonnull %0)
  %190 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef signext 58)
  br i1 %190, label %191, label %194

191:                                              ; preds = %187
  %192 = load i64, ptr %167, align 8, !tbaa !207
  %193 = tail call i64 @llvm.smax.i64(i64 %192, i64 0)
  br label %195

194:                                              ; preds = %187
  tail call fastcc void @json_broken(ptr noundef nonnull %0) #60
  unreachable

195:                                              ; preds = %191, %204
  %196 = phi i64 [ %205, %204 ], [ 0, %191 ]
  %197 = icmp eq i64 %196, %193
  br i1 %197, label %206, label %198

198:                                              ; preds = %195
  %199 = load ptr, ptr %182, align 8, !tbaa !209
  %200 = getelementptr inbounds nuw %struct.Field, ptr %199, i64 %196
  %201 = load ptr, ptr %200, align 8, !tbaa !197
  %202 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %201, ptr noundef nonnull dereferenceable(1) %189) #45
  %203 = icmp eq i32 %202, 0
  br i1 %203, label %206, label %204

204:                                              ; preds = %198
  %205 = add nuw i64 %196, 1
  br label %195, !llvm.loop !221

206:                                              ; preds = %198, %195
  %207 = phi i64 [ %196, %198 ], [ %193, %195 ]
  %208 = icmp eq i64 %207, %192
  br i1 %208, label %209, label %210

209:                                              ; preds = %206
  tail call fastcc void @json_skip(ptr noundef nonnull %0)
  br label %220

210:                                              ; preds = %206
  %211 = tail call fastcc zeroext i1 @json_word(ptr noundef nonnull %0, ptr noundef nonnull @.str.195)
  br i1 %211, label %220, label %212

212:                                              ; preds = %210
  store ptr %189, ptr %178, align 8, !tbaa !215
  %213 = load ptr, ptr %182, align 8, !tbaa !209
  %214 = getelementptr inbounds nuw %struct.Field, ptr %213, i64 %207
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 8
  %216 = load ptr, ptr %215, align 8, !tbaa !199
  %217 = tail call fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %216)
  %218 = getelementptr inbounds nuw i64, ptr %172, i64 %207
  store i64 %217, ptr %218, align 8, !tbaa !20
  %219 = getelementptr inbounds nuw i8, ptr %175, i64 %207
  store i8 1, ptr %219, align 1, !tbaa !30
  br label %220

220:                                              ; preds = %212, %210, %209
  store ptr %179, ptr %178, align 8, !tbaa !215
  %221 = tail call fastcc zeroext i1 @json_more(ptr noundef nonnull %0, i8 noundef signext 125)
  br i1 %221, label %187, label %222, !llvm.loop !222

222:                                              ; preds = %220, %183
  %223 = getelementptr inbounds nuw i8, ptr %161, i64 16
  %224 = ptrtoint ptr %161 to i64
  br label %225

225:                                              ; preds = %248, %222
  %226 = phi i64 [ 0, %222 ], [ %249, %248 ]
  %227 = load i64, ptr %167, align 8, !tbaa !207
  %228 = icmp slt i64 %226, %227
  br i1 %228, label %229, label %250

229:                                              ; preds = %225
  %230 = getelementptr inbounds nuw i8, ptr %175, i64 %226
  %231 = load i8, ptr %230, align 1, !tbaa !30, !range !223, !noundef !224
  %232 = trunc nuw i8 %231 to i1
  br i1 %232, label %248, label %233

233:                                              ; preds = %229
  %234 = load ptr, ptr %223, align 8, !tbaa !209
  %235 = getelementptr inbounds nuw %struct.Field, ptr %234, i64 %226
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 16
  %237 = load i8, ptr %236, align 8, !tbaa !200, !range !223, !noundef !224
  %238 = trunc nuw i8 %237 to i1
  br i1 %238, label %241, label %239

239:                                              ; preds = %233
  %240 = load ptr, ptr %235, align 8, !tbaa !197
  store ptr %240, ptr %178, align 8, !tbaa !215
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull @.str.219) #60
  unreachable

241:                                              ; preds = %233
  %242 = load ptr, ptr @set_default, align 8, !tbaa !190
  %243 = load ptr, ptr @shapes, align 8, !tbaa !191
  %244 = ptrtoint ptr %243 to i64
  %245 = sub i64 %224, %244
  %246 = sdiv exact i64 %245, 24
  %247 = getelementptr inbounds nuw i64, ptr %172, i64 %226
  tail call void %242(i64 noundef %246, i64 noundef %226, ptr noundef %247) #45
  br label %248

248:                                              ; preds = %241, %229
  %249 = add nuw nsw i64 %226, 1
  br label %225, !llvm.loop !225

250:                                              ; preds = %225
  %251 = ptrtoint ptr %172 to i64
  br label %252

252:                                              ; preds = %136, %128, %122, %101, %99, %250, %157, %94, %87, %32
  %253 = phi i64 [ %33, %32 ], [ %88, %87 ], [ %96, %94 ], [ %251, %250 ], [ 1, %99 ], [ 0, %101 ], [ %121, %122 ], [ %159, %157 ], [ %130, %128 ], [ 0, %136 ]
  ret i64 %253
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc signext range(i8 14, 9) i8 @json_next(ptr noundef nonnull captures(none) %0) unnamed_addr #36 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !214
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
  store ptr %8, ptr %2, align 8, !tbaa !214
  br label %4, !llvm.loop !226

9:                                                ; preds = %4
  ret i8 %6
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_broken(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #37 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr @.str.9, ptr %2, align 8, !tbaa !215
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !214
  %5 = load i8, ptr %4, align 1, !tbaa !19
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.220) #60
  unreachable

8:                                                ; preds = %1
  %9 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef 1)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.221, ptr noundef %9)
  %11 = tail call ptr @rt_join(ptr noundef %10, ptr noundef nonnull @.str.9)
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef %11) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca %struct.Buffer, align 8
  %9 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(12) @.str.41, i64 noundef 11) #45
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %14, label %11

11:                                               ; preds = %3
  %12 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(14) @.str.42, i64 noundef 13) #45
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %228

14:                                               ; preds = %11, %3
  %15 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !190
  %16 = icmp eq ptr %15, null
  br i1 %16, label %18, label %17

17:                                               ; preds = %31, %14
  br label %84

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
  %28 = tail call ptr @dlopen(ptr noundef %27, i32 noundef 2) #45
  %29 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !227

30:                                               ; preds = %24
  tail call void @rt_fail(ptr noundef nonnull @.str.236, i32 noundef %2) #60
  unreachable

31:                                               ; preds = %24
  %32 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.237) #45
  store ptr %32, ptr @pg_PQconnectdb, align 8, !tbaa !190
  %33 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.238) #45
  store ptr %33, ptr @pg_PQstatus, align 8, !tbaa !190
  %34 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.239) #45
  store ptr %34, ptr @pg_PQerrorMessage, align 8, !tbaa !190
  %35 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.240) #45
  store ptr %35, ptr @pg_PQexecParams, align 8, !tbaa !190
  %36 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.241) #45
  store ptr %36, ptr @pg_PQresultStatus, align 8, !tbaa !190
  %37 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.242) #45
  store ptr %37, ptr @pg_PQntuples, align 8, !tbaa !190
  %38 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.243) #45
  store ptr %38, ptr @pg_PQgetvalue, align 8, !tbaa !190
  %39 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.244) #45
  store ptr %39, ptr @pg_PQgetisnull, align 8, !tbaa !190
  %40 = insertelement <8 x ptr> poison, ptr %32, i64 0
  %41 = insertelement <8 x ptr> %40, ptr %33, i64 1
  %42 = insertelement <8 x ptr> %41, ptr %34, i64 2
  %43 = insertelement <8 x ptr> %42, ptr %35, i64 3
  %44 = insertelement <8 x ptr> %43, ptr %36, i64 4
  %45 = insertelement <8 x ptr> %44, ptr %37, i64 5
  %46 = insertelement <8 x ptr> %45, ptr %38, i64 6
  %47 = insertelement <8 x ptr> %46, ptr %39, i64 7
  %48 = icmp ne <8 x ptr> %47, zeroinitializer
  %49 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.245) #45
  store ptr %49, ptr @pg_PQcmdTuples, align 8, !tbaa !190
  %50 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.246) #45
  store ptr %50, ptr @pg_PQresultErrorField, align 8, !tbaa !190
  %51 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.247) #45
  store ptr %51, ptr @pg_PQclear, align 8, !tbaa !190
  %52 = tail call ptr @dlsym(ptr noundef nonnull %20, ptr noundef nonnull @.str.248) #45
  store ptr %52, ptr @pg_PQfinish, align 8, !tbaa !190
  %53 = insertelement <4 x ptr> poison, ptr %49, i64 0
  %54 = insertelement <4 x ptr> %53, ptr %50, i64 1
  %55 = insertelement <4 x ptr> %54, ptr %51, i64 2
  %56 = insertelement <4 x ptr> %55, ptr %52, i64 3
  %57 = icmp ne <4 x ptr> %56, zeroinitializer
  %58 = shufflevector <4 x i1> %57, <4 x i1> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>
  %59 = and <8 x i1> %48, %58
  %60 = shufflevector <8 x i1> %59, <8 x i1> %48, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 12, i32 13, i32 14, i32 15>
  %61 = bitcast <8 x i1> %60 to i8
  %62 = icmp eq i8 %61, -1
  br i1 %62, label %17, label %63

63:                                               ; preds = %31
  store ptr null, ptr @pg_PQconnectdb, align 8, !tbaa !190
  tail call void @rt_fail(ptr noundef nonnull @.str.249, i32 noundef %2) #60
  unreachable

64:                                               ; preds = %77, %84
  %65 = phi ptr [ %85, %84 ], [ %66, %77 ]
  %66 = load ptr, ptr %65, align 8, !tbaa !228
  %67 = icmp eq ptr %66, null
  br i1 %67, label %87, label %68

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr %66, i64 48
  %70 = load ptr, ptr %69, align 8, !tbaa !230
  %71 = icmp eq ptr %70, null
  br i1 %71, label %77, label %72

72:                                               ; preds = %68
  %73 = getelementptr inbounds nuw i8, ptr %66, i64 8
  %74 = load ptr, ptr %73, align 8, !tbaa !233
  %75 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %74, ptr noundef nonnull dereferenceable(1) %0) #45
  %76 = icmp eq i32 %75, 0
  br i1 %76, label %78, label %77

77:                                               ; preds = %72, %68
  br label %64, !llvm.loop !234

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %66, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !235
  %81 = load ptr, ptr %80, align 8, !tbaa !220
  %82 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %81, ptr noundef nonnull dereferenceable(1) %1) #45
  %83 = icmp eq i32 %82, 0
  br i1 %83, label %402, label %84, !llvm.loop !234

84:                                               ; preds = %17, %78
  %85 = phi ptr [ @tables, %17 ], [ %66, %78 ]
  %86 = phi ptr [ null, %17 ], [ %70, %78 ]
  br label %64

87:                                               ; preds = %64
  %88 = tail call fastcc ptr @find_shape(ptr noundef %1)
  %89 = tail call dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #65
  %90 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %91 = add i64 %90, 1
  %92 = tail call ptr @malloc(i64 noundef %91) #64
  %93 = icmp ne ptr %89, null
  %94 = icmp ne ptr %92, null
  %95 = and i1 %93, %94
  br i1 %95, label %97, label %96

96:                                               ; preds = %87
  tail call fastcc void @out_of_memory() #60
  unreachable

97:                                               ; preds = %87
  %98 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %92, ptr noundef nonnull dereferenceable(1) %0)
  %99 = load ptr, ptr @tables, align 8, !tbaa !228
  store ptr %99, ptr %89, align 8, !tbaa !228
  %100 = getelementptr inbounds nuw i8, ptr %89, i64 8
  store ptr %92, ptr %100, align 8, !tbaa !15
  %101 = getelementptr inbounds nuw i8, ptr %89, i64 24
  store ptr %88, ptr %101, align 8, !tbaa !191
  %102 = getelementptr inbounds nuw i8, ptr %89, i64 32
  %103 = getelementptr inbounds nuw i8, ptr %89, i64 40
  %104 = getelementptr inbounds nuw i8, ptr %89, i64 48
  store ptr %86, ptr %104, align 8, !tbaa !236
  %105 = icmp eq ptr %86, null
  br i1 %105, label %106, label %131

106:                                              ; preds = %97
  %107 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !190
  %108 = tail call ptr %107(ptr noundef nonnull %0) #45
  %109 = icmp eq ptr %108, null
  br i1 %109, label %120, label %110

110:                                              ; preds = %106
  %111 = load ptr, ptr @pg_PQstatus, align 8, !tbaa !190
  %112 = tail call i32 %111(ptr noundef nonnull %108) #45
  %113 = icmp eq i32 %112, 0
  br i1 %113, label %126, label %114

114:                                              ; preds = %110
  %115 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !190
  %116 = tail call ptr %115(ptr noundef nonnull %108) #45
  %117 = tail call ptr @rt_copy(ptr noundef %116)
  %118 = tail call ptr @rt_trim(ptr noundef %117)
  %119 = load ptr, ptr @pg_PQfinish, align 8, !tbaa !190
  tail call void %119(ptr noundef nonnull %108) #45
  br label %120

120:                                              ; preds = %114, %106
  %121 = phi ptr [ %118, %114 ], [ @.str.222, %106 ]
  %122 = tail call fastcc ptr @without_password(ptr noundef nonnull %0)
  %123 = tail call ptr @rt_join(ptr noundef nonnull @.str.223, ptr noundef %122)
  %124 = tail call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %121)
  %125 = tail call ptr @rt_join(ptr noundef %123, ptr noundef %124)
  tail call void @rt_fail(ptr noundef %125, i32 noundef %2) #60
  unreachable

126:                                              ; preds = %110
  %127 = tail call dereferenceable_or_null(16) ptr @calloc(i64 noundef 1, i64 noundef 16) #65
  %128 = icmp eq ptr %127, null
  br i1 %128, label %129, label %130

129:                                              ; preds = %126
  tail call fastcc void @out_of_memory() #60
  unreachable

130:                                              ; preds = %126
  store ptr %108, ptr %127, align 8, !tbaa !237
  store ptr %127, ptr %104, align 8, !tbaa !230
  tail call fastcc void @pg_do(ptr noundef nonnull %89, ptr noundef nonnull @.str.224, i32 noundef %2)
  br label %131

131:                                              ; preds = %130, %97
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.45)
  %132 = tail call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %132)
  %133 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %134 = getelementptr inbounds nuw i8, ptr %88, i64 16
  br label %135

135:                                              ; preds = %177, %131
  %136 = phi i64 [ 0, %131 ], [ %180, %177 ]
  %137 = load i64, ptr %133, align 8, !tbaa !207
  %138 = icmp slt i64 %136, %137
  br i1 %138, label %145, label %139

139:                                              ; preds = %135
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.50)
  %140 = load ptr, ptr %5, align 8, !tbaa !202
  store ptr %140, ptr %103, align 8, !tbaa !239
  %141 = call fastcc ptr @take_text(ptr noundef %4)
  tail call fastcc void @pg_do(ptr noundef nonnull %89, ptr noundef %141, i32 noundef %2)
  %142 = tail call fastcc ptr @pg_values(i32 noundef 1)
  store ptr %1, ptr %142, align 8, !tbaa !15
  %143 = tail call fastcc ptr @pg_run(ptr noundef nonnull %89, ptr noundef nonnull @.str.229, ptr noundef nonnull %142, i32 noundef 1, ptr noundef nonnull @.str.52, i1 noundef zeroext false, i32 noundef %2)
  %144 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %181

145:                                              ; preds = %135
  %146 = load ptr, ptr %134, align 8, !tbaa !209
  %147 = getelementptr inbounds nuw %struct.Field, ptr %146, i64 %136
  %148 = load ptr, ptr %147, align 8, !tbaa !197
  %149 = tail call fastcc ptr @quoted(ptr noundef %148)
  %150 = load ptr, ptr %134, align 8, !tbaa !209
  %151 = getelementptr inbounds nuw %struct.Field, ptr %150, i64 %136
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %153 = load ptr, ptr %152, align 8, !tbaa !199
  %154 = load ptr, ptr %151, align 8, !tbaa !197
  %155 = load i8, ptr %154, align 1
  %156 = icmp eq i8 %155, 105
  br i1 %156, label %157, label %166

157:                                              ; preds = %145
  %158 = getelementptr inbounds nuw i8, ptr %154, i64 1
  %159 = load i8, ptr %158, align 1
  %160 = icmp eq i8 %159, 100
  br i1 %160, label %161, label %166

161:                                              ; preds = %157
  %162 = getelementptr inbounds nuw i8, ptr %154, i64 2
  %163 = load i8, ptr %162, align 1
  %164 = icmp eq i8 %163, 0
  br i1 %164, label %165, label %166

165:                                              ; preds = %161
  store i64 %136, ptr %102, align 8, !tbaa !240
  br label %166

166:                                              ; preds = %165, %161, %157, %145
  %167 = phi i1 [ false, %161 ], [ true, %165 ], [ false, %145 ], [ false, %157 ]
  %168 = icmp eq i64 %136, 0
  %169 = select i1 %168, ptr @.str.48, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %169)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %149)
  br i1 %167, label %177, label %170

170:                                              ; preds = %166
  %171 = tail call fastcc zeroext i1 @is_type(ptr noundef %153, ptr noundef nonnull @.str.191)
  br i1 %171, label %177, label %172

172:                                              ; preds = %170
  %173 = tail call fastcc zeroext i1 @is_type(ptr noundef %153, ptr noundef nonnull @.str.196)
  br i1 %173, label %177, label %174

174:                                              ; preds = %172
  %175 = tail call fastcc zeroext i1 @is_type(ptr noundef %153, ptr noundef nonnull @.str.194)
  %176 = select i1 %175, ptr @.str.227, ptr @.str.228
  br label %177

177:                                              ; preds = %174, %172, %170, %166
  %178 = phi ptr [ @.str.225, %166 ], [ %176, %174 ], [ @.str.226, %172 ], [ @.str.226, %170 ]
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %178)
  %179 = select i1 %168, ptr @.str.9, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %179)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %149)
  %180 = add nuw nsw i64 %136, 1
  br label %135, !llvm.loop !241

181:                                              ; preds = %188, %139
  %182 = phi i32 [ 0, %139 ], [ %193, %188 ]
  %183 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !190
  %184 = tail call i32 %183(ptr noundef %143) #45
  %185 = icmp slt i32 %182, %184
  br i1 %185, label %188, label %186

186:                                              ; preds = %181
  %187 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %187(ptr noundef %143) #45
  br label %194

188:                                              ; preds = %181
  %189 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !190
  %190 = tail call ptr %189(ptr noundef %143, i32 noundef %182, i32 noundef 0) #45
  %191 = tail call ptr @rt_copy(ptr noundef %190)
  %192 = ptrtoint ptr %191 to i64
  tail call void @rt_list_add(ptr noundef %144, i64 noundef %192)
  %193 = add nuw nsw i32 %182, 1
  br label %181, !llvm.loop !242

194:                                              ; preds = %226, %186
  %195 = phi i64 [ 0, %186 ], [ %227, %226 ]
  %196 = load i64, ptr %133, align 8, !tbaa !207
  %197 = icmp slt i64 %195, %196
  br i1 %197, label %199, label %198

198:                                              ; preds = %194
  store ptr %89, ptr @tables, align 8, !tbaa !228
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %402

199:                                              ; preds = %194
  %200 = load ptr, ptr %134, align 8, !tbaa !209
  %201 = getelementptr inbounds nuw %struct.Field, ptr %200, i64 %195
  %202 = load ptr, ptr %201, align 8, !tbaa !197
  %203 = ptrtoint ptr %202 to i64
  %204 = tail call i64 @rt_list_find(ptr noundef %144, i64 noundef %203, i64 noundef 2)
  %205 = icmp sgt i64 %204, -1
  br i1 %205, label %226, label %206

206:                                              ; preds = %199
  %207 = getelementptr inbounds nuw i8, ptr %201, i64 8
  %208 = load ptr, ptr %207, align 8, !tbaa !199
  %209 = tail call fastcc ptr @quoted(ptr noundef %1)
  %210 = tail call ptr @rt_join(ptr noundef nonnull @.str.53, ptr noundef %209)
  %211 = load ptr, ptr %134, align 8, !tbaa !209
  %212 = getelementptr inbounds nuw %struct.Field, ptr %211, i64 %195
  %213 = load ptr, ptr %212, align 8, !tbaa !197
  %214 = tail call fastcc ptr @quoted(ptr noundef %213)
  %215 = tail call ptr @rt_join(ptr noundef nonnull @.str.54, ptr noundef %214)
  %216 = tail call ptr @rt_join(ptr noundef %210, ptr noundef %215)
  %217 = tail call fastcc zeroext i1 @is_type(ptr noundef %208, ptr noundef nonnull @.str.191)
  br i1 %217, label %223, label %218

218:                                              ; preds = %206
  %219 = tail call fastcc zeroext i1 @is_type(ptr noundef %208, ptr noundef nonnull @.str.196)
  br i1 %219, label %223, label %220

220:                                              ; preds = %218
  %221 = tail call fastcc zeroext i1 @is_type(ptr noundef %208, ptr noundef nonnull @.str.194)
  %222 = select i1 %221, ptr @.str.227, ptr @.str.228
  br label %223

223:                                              ; preds = %220, %218, %206
  %224 = phi ptr [ %222, %220 ], [ @.str.226, %218 ], [ @.str.226, %206 ]
  %225 = tail call ptr @rt_join(ptr noundef %216, ptr noundef nonnull %224)
  tail call fastcc void @pg_do(ptr noundef nonnull %89, ptr noundef %225, i32 noundef %2)
  br label %226

226:                                              ; preds = %223, %199
  %227 = add nuw nsw i64 %195, 1
  br label %194, !llvm.loop !243

228:                                              ; preds = %11
  %229 = load ptr, ptr @sql_errmsg, align 8, !tbaa !190
  %230 = icmp eq ptr %229, null
  br i1 %230, label %231, label %253

231:                                              ; preds = %228
  %232 = tail call ptr @dlopen(ptr noundef nonnull @.str.252, i32 noundef 2) #45
  %233 = icmp eq ptr %232, null
  br i1 %233, label %234, label %235

234:                                              ; preds = %231
  tail call void @rt_fail(ptr noundef nonnull @.str.253, i32 noundef %2) #60
  unreachable

235:                                              ; preds = %231
  %236 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.254) #45
  store ptr %236, ptr @sql_open_v2, align 8, !tbaa !190
  %237 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.255) #45
  store ptr %237, ptr @sql_exec, align 8, !tbaa !190
  %238 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.256) #45
  store ptr %238, ptr @sql_prepare_v2, align 8, !tbaa !190
  %239 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.257) #45
  store ptr %239, ptr @sql_bind_int64, align 8, !tbaa !190
  %240 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.258) #45
  store ptr %240, ptr @sql_bind_double, align 8, !tbaa !190
  %241 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.259) #45
  store ptr %241, ptr @sql_bind_text, align 8, !tbaa !190
  %242 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.260) #45
  store ptr %242, ptr @sql_bind_parameter_count, align 8, !tbaa !190
  %243 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.261) #45
  store ptr %243, ptr @sql_step, align 8, !tbaa !190
  %244 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.262) #45
  store ptr %244, ptr @sql_finalize, align 8, !tbaa !190
  %245 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.263) #45
  store ptr %245, ptr @sql_changes, align 8, !tbaa !190
  %246 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.264) #45
  store ptr %246, ptr @sql_busy_timeout, align 8, !tbaa !190
  %247 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.265) #45
  store ptr %247, ptr @sql_column_type, align 8, !tbaa !190
  %248 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.266) #45
  store ptr %248, ptr @sql_column_int64, align 8, !tbaa !190
  %249 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.267) #45
  store ptr %249, ptr @sql_column_double, align 8, !tbaa !190
  %250 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.268) #45
  store ptr %250, ptr @sql_column_text, align 8, !tbaa !190
  %251 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.269) #45
  store ptr %251, ptr @sql_last_insert_rowid, align 8, !tbaa !190
  %252 = tail call ptr @dlsym(ptr noundef nonnull %232, ptr noundef nonnull @.str.270) #45
  store ptr %252, ptr @sql_errmsg, align 8, !tbaa !190
  br label %253

253:                                              ; preds = %228, %235
  %254 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(9) @.str.43) #45
  %255 = freeze i32 %254
  %256 = icmp eq i32 %255, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  store ptr null, ptr %6, align 8, !tbaa !190
  br i1 %256, label %279, label %257

257:                                              ; preds = %253, %269
  %258 = phi ptr [ %271, %269 ], [ null, %253 ]
  %259 = phi ptr [ %262, %269 ], [ @tables, %253 ]
  br label %260

260:                                              ; preds = %257, %264
  %261 = phi ptr [ %262, %264 ], [ %259, %257 ]
  %262 = load ptr, ptr %261, align 8, !tbaa !228
  %263 = icmp eq ptr %262, null
  br i1 %263, label %277, label %264

264:                                              ; preds = %260
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 8
  %266 = load ptr, ptr %265, align 8, !tbaa !233
  %267 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %266, ptr noundef nonnull dereferenceable(1) %0) #45
  %268 = icmp eq i32 %267, 0
  br i1 %268, label %269, label %260, !llvm.loop !244

269:                                              ; preds = %264
  %270 = getelementptr inbounds nuw i8, ptr %262, i64 16
  %271 = load ptr, ptr %270, align 8, !tbaa !245
  store ptr %271, ptr %6, align 8, !tbaa !190
  %272 = getelementptr inbounds nuw i8, ptr %262, i64 24
  %273 = load ptr, ptr %272, align 8, !tbaa !235
  %274 = load ptr, ptr %273, align 8, !tbaa !220
  %275 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %274, ptr noundef nonnull dereferenceable(1) %1) #45
  %276 = icmp eq i32 %275, 0
  br i1 %276, label %400, label %257, !llvm.loop !244

277:                                              ; preds = %260
  %278 = icmp eq ptr %258, null
  br i1 %278, label %279, label %295

279:                                              ; preds = %253, %277
  %280 = load ptr, ptr @sql_open_v2, align 8, !tbaa !190
  %281 = call i32 %280(ptr noundef nonnull %0, ptr noundef nonnull %6, i32 noundef 6, ptr noundef null) #45
  %282 = icmp eq i32 %281, 0
  br i1 %282, label %291, label %283

283:                                              ; preds = %279
  %284 = call ptr @rt_join(ptr noundef nonnull @.str.44, ptr noundef nonnull %0)
  %285 = load ptr, ptr @sql_errmsg, align 8, !tbaa !190
  %286 = load ptr, ptr %6, align 8, !tbaa !190
  %287 = call ptr %285(ptr noundef %286) #45
  %288 = call ptr @rt_copy(ptr noundef %287)
  %289 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %288)
  %290 = call ptr @rt_join(ptr noundef %284, ptr noundef %289)
  call void @rt_fail(ptr noundef %290, i32 noundef %2) #60
  unreachable

291:                                              ; preds = %279
  %292 = load ptr, ptr @sql_busy_timeout, align 8, !tbaa !190
  %293 = load ptr, ptr %6, align 8, !tbaa !190
  %294 = call i32 %292(ptr noundef %293, i32 noundef 5000) #45
  br label %295

295:                                              ; preds = %291, %277
  %296 = call fastcc ptr @find_shape(ptr noundef %1)
  %297 = call dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #65
  %298 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %299 = add i64 %298, 1
  %300 = call ptr @malloc(i64 noundef %299) #64
  %301 = icmp ne ptr %297, null
  %302 = icmp ne ptr %300, null
  %303 = and i1 %301, %302
  br i1 %303, label %305, label %304

304:                                              ; preds = %295
  call fastcc void @out_of_memory() #60
  unreachable

305:                                              ; preds = %295
  %306 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %300, ptr noundef nonnull dereferenceable(1) %0)
  %307 = load ptr, ptr @tables, align 8, !tbaa !228
  %308 = load ptr, ptr %6, align 8, !tbaa !190
  store ptr %307, ptr %297, align 8, !tbaa !228
  %309 = getelementptr inbounds nuw i8, ptr %297, i64 8
  store ptr %300, ptr %309, align 8, !tbaa !15
  %310 = getelementptr inbounds nuw i8, ptr %297, i64 16
  store ptr %308, ptr %310, align 8, !tbaa !190
  %311 = getelementptr inbounds nuw i8, ptr %297, i64 24
  store ptr %296, ptr %311, align 8, !tbaa !191
  %312 = getelementptr inbounds nuw i8, ptr %297, i64 32
  %313 = getelementptr inbounds nuw i8, ptr %297, i64 40
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.45)
  %314 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %314)
  %315 = getelementptr inbounds nuw i8, ptr %296, i64 8
  %316 = getelementptr inbounds nuw i8, ptr %296, i64 16
  br label %317

317:                                              ; preds = %359, %305
  %318 = phi i64 [ 0, %305 ], [ %362, %359 ]
  %319 = load i64, ptr %315, align 8, !tbaa !207
  %320 = icmp slt i64 %318, %319
  br i1 %320, label %330, label %321

321:                                              ; preds = %317
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.50)
  %322 = load ptr, ptr %8, align 8, !tbaa !202
  store ptr %322, ptr %313, align 8, !tbaa !239
  %323 = load ptr, ptr %6, align 8, !tbaa !190
  %324 = call fastcc ptr @take_text(ptr noundef %7)
  call fastcc void @run_sql(ptr noundef %323, ptr noundef %324, i32 noundef %2)
  %325 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %326 = call fastcc ptr @quoted(ptr noundef %1)
  %327 = call ptr @rt_join(ptr noundef nonnull @.str.51, ptr noundef %326)
  %328 = call ptr @rt_join(ptr noundef %327, ptr noundef nonnull @.str.50)
  %329 = call fastcc ptr @prepare(ptr noundef nonnull %297, ptr noundef %328, ptr noundef nonnull @.str.52, i32 noundef %2)
  br label %363

330:                                              ; preds = %317
  %331 = load ptr, ptr %316, align 8, !tbaa !209
  %332 = getelementptr inbounds nuw %struct.Field, ptr %331, i64 %318
  %333 = load ptr, ptr %332, align 8, !tbaa !197
  %334 = call fastcc ptr @quoted(ptr noundef %333)
  %335 = load ptr, ptr %316, align 8, !tbaa !209
  %336 = getelementptr inbounds nuw %struct.Field, ptr %335, i64 %318
  %337 = load ptr, ptr %336, align 8, !tbaa !197
  %338 = load i8, ptr %337, align 1
  %339 = icmp eq i8 %338, 105
  br i1 %339, label %340, label %349

340:                                              ; preds = %330
  %341 = getelementptr inbounds nuw i8, ptr %337, i64 1
  %342 = load i8, ptr %341, align 1
  %343 = icmp eq i8 %342, 100
  br i1 %343, label %344, label %349

344:                                              ; preds = %340
  %345 = getelementptr inbounds nuw i8, ptr %337, i64 2
  %346 = load i8, ptr %345, align 1
  %347 = icmp eq i8 %346, 0
  br i1 %347, label %348, label %349

348:                                              ; preds = %344
  store i64 %318, ptr %312, align 8, !tbaa !240
  br label %349

349:                                              ; preds = %340, %330, %348, %344
  %350 = phi i1 [ false, %344 ], [ true, %348 ], [ false, %330 ], [ false, %340 ]
  %351 = icmp eq i64 %318, 0
  %352 = select i1 %351, ptr @.str.48, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %352)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %334)
  br i1 %350, label %359, label %353

353:                                              ; preds = %349
  %354 = load ptr, ptr %316, align 8, !tbaa !209
  %355 = getelementptr inbounds nuw %struct.Field, ptr %354, i64 %318
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %357 = load ptr, ptr %356, align 8, !tbaa !199
  %358 = call fastcc ptr @column_type(ptr noundef %357)
  br label %359

359:                                              ; preds = %349, %353
  %360 = phi ptr [ %358, %353 ], [ @.str.49, %349 ]
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %360)
  %361 = select i1 %351, ptr @.str.9, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %361)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %334)
  %362 = add nuw nsw i64 %318, 1
  br label %317, !llvm.loop !246

363:                                              ; preds = %365, %321
  %364 = call fastcc zeroext i1 @step(ptr noundef nonnull %297, ptr noundef %329, i32 noundef %2)
  br i1 %364, label %365, label %370

365:                                              ; preds = %363
  %366 = load ptr, ptr @sql_column_text, align 8, !tbaa !190
  %367 = call ptr %366(ptr noundef %329, i32 noundef 1) #45
  %368 = call ptr @rt_copy(ptr noundef %367)
  %369 = ptrtoint ptr %368 to i64
  call void @rt_list_add(ptr noundef %325, i64 noundef %369)
  br label %363, !llvm.loop !247

370:                                              ; preds = %363, %398
  %371 = phi i64 [ %399, %398 ], [ 0, %363 ]
  %372 = load i64, ptr %315, align 8, !tbaa !207
  %373 = icmp slt i64 %371, %372
  br i1 %373, label %375, label %374

374:                                              ; preds = %370
  store ptr %297, ptr @tables, align 8, !tbaa !228
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %400

375:                                              ; preds = %370
  %376 = load ptr, ptr %316, align 8, !tbaa !209
  %377 = getelementptr inbounds nuw %struct.Field, ptr %376, i64 %371
  %378 = load ptr, ptr %377, align 8, !tbaa !197
  %379 = ptrtoint ptr %378 to i64
  %380 = call i64 @rt_list_find(ptr noundef %325, i64 noundef %379, i64 noundef 2)
  %381 = icmp sgt i64 %380, -1
  br i1 %381, label %398, label %382

382:                                              ; preds = %375
  %383 = call fastcc ptr @quoted(ptr noundef %1)
  %384 = call ptr @rt_join(ptr noundef nonnull @.str.53, ptr noundef %383)
  %385 = call ptr @rt_join(ptr noundef %384, ptr noundef nonnull @.str.54)
  %386 = load ptr, ptr %6, align 8, !tbaa !190
  %387 = load ptr, ptr %316, align 8, !tbaa !209
  %388 = getelementptr inbounds nuw %struct.Field, ptr %387, i64 %371
  %389 = load ptr, ptr %388, align 8, !tbaa !197
  %390 = call fastcc ptr @quoted(ptr noundef %389)
  %391 = call ptr @rt_join(ptr noundef %385, ptr noundef %390)
  %392 = load ptr, ptr %316, align 8, !tbaa !209
  %393 = getelementptr inbounds nuw %struct.Field, ptr %392, i64 %371
  %394 = getelementptr inbounds nuw i8, ptr %393, i64 8
  %395 = load ptr, ptr %394, align 8, !tbaa !199
  %396 = call fastcc ptr @column_type(ptr noundef %395)
  %397 = call ptr @rt_join(ptr noundef %391, ptr noundef nonnull %396)
  call fastcc void @run_sql(ptr noundef %386, ptr noundef %397, i32 noundef %2)
  br label %398

398:                                              ; preds = %375, %382
  %399 = add nuw nsw i64 %371, 1
  br label %370, !llvm.loop !248

400:                                              ; preds = %269, %374
  %401 = phi ptr [ %297, %374 ], [ %262, %269 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %402

402:                                              ; preds = %78, %198, %400
  %403 = phi ptr [ %401, %400 ], [ %89, %198 ], [ %66, %78 ]
  ret ptr %403
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @find_shape(ptr noundef readonly captures(none) %0) unnamed_addr #38 {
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
  %10 = load ptr, ptr %9, align 8, !tbaa !220
  %11 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef %10)
  %12 = add nuw i64 %6, 1
  br i1 %11, label %13, label %5, !llvm.loop !249

13:                                               ; preds = %5, %8
  %14 = phi ptr [ %9, %8 ], [ null, %5 ]
  ret ptr %14
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #39

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_text(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  tail call fastcc void @put(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @quoted(ptr noundef readonly captures(none) %0) unnamed_addr #35 {
  %2 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %3 = tail call ptr @rt_join(ptr noundef %2, ptr noundef nonnull @.str.2)
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc nonnull ptr @column_type(ptr noundef readonly captures(none) %0) unnamed_addr #40 {
  %2 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.191)
  br i1 %2, label %8, label %3

3:                                                ; preds = %1
  %4 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.196)
  br i1 %4, label %8, label %5

5:                                                ; preds = %3
  %6 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.194)
  %7 = select i1 %6, ptr @.str.271, ptr @.str.272
  br label %8

8:                                                ; preds = %1, %3, %5
  %9 = phi ptr [ %7, %5 ], [ @.str.226, %3 ], [ @.str.226, %1 ]
  ret ptr %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @run_sql(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = load ptr, ptr @sql_exec, align 8, !tbaa !190
  %5 = tail call i32 %4(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  tail call fastcc void @database_problem(ptr noundef %0, ptr noundef nonnull @.str.251, i32 noundef %2) #60
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @prepare(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3) unnamed_addr #35 {
  %5 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store ptr null, ptr %5, align 8, !tbaa !190
  %6 = load ptr, ptr @sql_prepare_v2, align 8, !tbaa !190
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !245
  %9 = call i32 %6(ptr noundef %8, ptr noundef %1, i32 noundef -1, ptr noundef nonnull %5, ptr noundef null) #45
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8, !tbaa !245
  call fastcc void @database_problem(ptr noundef %12, ptr noundef %2, i32 noundef %3) #60
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8, !tbaa !190
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %14
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @step(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  %5 = load ptr, ptr @sql_step, align 8, !tbaa !190
  %6 = tail call i32 %5(ptr noundef %1) #45
  %7 = icmp eq i32 %6, 100
  br i1 %7, label %56, label %8

8:                                                ; preds = %3
  %9 = icmp eq i32 %6, 101
  br i1 %9, label %53, label %10

10:                                               ; preds = %8
  %11 = load ptr, ptr @sql_errmsg, align 8, !tbaa !190
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !245
  %14 = tail call ptr %11(ptr noundef %13) #45
  %15 = tail call ptr @rt_copy(ptr noundef %14)
  %16 = load ptr, ptr @sql_finalize, align 8, !tbaa !190
  %17 = tail call i32 %16(ptr noundef %1) #45
  %18 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %15, ptr noundef nonnull dereferenceable(27) @.str.273, i64 noundef 26) #45
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %20, label %51

20:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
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
  %29 = load ptr, ptr %28, align 8, !tbaa !235
  %30 = load ptr, ptr %29, align 8, !tbaa !220
  %31 = tail call ptr @rt_join(ptr noundef nonnull @.str.276, ptr noundef %30)
  %32 = tail call ptr @rt_join(ptr noundef %31, ptr noundef nonnull @.str.277)
  %33 = call fastcc ptr @take_text(ptr noundef %4)
  %34 = tail call ptr @rt_join(ptr noundef %32, ptr noundef %33)
  tail call void @rt_fail(ptr noundef %34, i32 noundef %2) #60
  unreachable

35:                                               ; preds = %23
  %36 = tail call i64 @strspn(ptr noundef nonnull %24, ptr noundef nonnull @.str.274) #45
  %37 = getelementptr inbounds nuw i8, ptr %24, i64 %36
  %38 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.188)
  %39 = tail call ptr @memchr(ptr noundef nonnull %37, i32 noundef 46, i64 noundef %38) #45
  %40 = icmp eq ptr %39, null
  %41 = getelementptr inbounds nuw i8, ptr %39, i64 1
  %42 = select i1 %40, ptr %37, ptr %41
  %43 = load i64, ptr %22, align 8, !tbaa !211
  %44 = icmp eq i64 %43, 0
  %45 = select i1 %44, ptr @.str.9, ptr @.str.275
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %45)
  %46 = ptrtoint ptr %42 to i64
  %47 = ptrtoint ptr %37 to i64
  %48 = add i64 %38, %47
  %49 = sub i64 %48, %46
  call fastcc void @put(ptr noundef nonnull %4, ptr noundef nonnull %42, i64 noundef %49)
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 %38
  br label %23, !llvm.loop !250

51:                                               ; preds = %10
  %52 = tail call ptr @rt_join(ptr noundef nonnull @.str.251, ptr noundef nonnull %15)
  tail call void @rt_fail(ptr noundef %52, i32 noundef %2) #60
  unreachable

53:                                               ; preds = %8
  %54 = load ptr, ptr @sql_finalize, align 8, !tbaa !190
  %55 = tail call i32 %54(ptr noundef %1) #45
  br label %56

56:                                               ; preds = %3, %53
  ret i1 %7
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_table_where(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #35 {
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca [16 x i8], align 16
  %8 = alloca [96 x i8], align 16
  %9 = alloca %struct.Buffer, align 8
  %10 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, i8 0, i64 24, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %12 = load ptr, ptr %11, align 8, !tbaa !230
  %13 = icmp eq ptr %12, null
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.55)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %15 = load ptr, ptr %14, align 8, !tbaa !239
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %15)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.56)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %17 = load ptr, ptr %16, align 8, !tbaa !235
  %18 = load ptr, ptr %17, align 8, !tbaa !220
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
  %40 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.57, i64 noundef 9) #45
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %47, label %42

42:                                               ; preds = %39
  %43 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.58, i64 noundef 6) #45
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %47, label %45

45:                                               ; preds = %42, %35
  %46 = add i64 %23, 1
  br label %21, !llvm.loop !251

47:                                               ; preds = %42, %39, %21
  %48 = tail call fastcc ptr @copy_part(ptr noundef %1, i64 noundef %23)
  %49 = tail call ptr @rt_trim(ptr noundef %48)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 %23
  %51 = load i8, ptr %49, align 1, !tbaa !19
  %52 = icmp eq i8 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %47
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.59)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull %49)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.50)
  br label %54

54:                                               ; preds = %53, %47
  %55 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.57, i64 noundef 9) #45
  %56 = icmp eq i32 %55, 0
  br i1 %56, label %58, label %57

57:                                               ; preds = %54
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.60)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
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
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %76 = add nsw i32 %66, 1
  %77 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 16, ptr noundef nonnull @.str.278, i32 noundef %76)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %80

78:                                               ; preds = %72, %70
  %79 = phi i1 [ %71, %70 ], [ %67, %72 ]
  call fastcc void @put(ptr noundef nonnull %6, ptr noundef nonnull %68, i64 noundef 1)
  br label %80

80:                                               ; preds = %78, %75
  %81 = phi i32 [ %66, %78 ], [ %76, %75 ]
  %82 = phi i1 [ %79, %78 ], [ false, %75 ]
  %83 = getelementptr inbounds nuw i8, ptr %68, i64 1
  br label %65, !llvm.loop !252

84:                                               ; preds = %65
  %85 = call fastcc noundef ptr @take_text(ptr noundef %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %86 = sext i32 %66 to i64
  %87 = load i64, ptr %2, align 8, !tbaa !76
  %88 = icmp eq i64 %87, %86
  br i1 %88, label %92, label %89

89:                                               ; preds = %84
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  %90 = trunc i64 %87 to i32
  %91 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %8, i64 noundef 96, ptr noundef nonnull @.str.62, i32 noundef %66, i32 noundef %90)
  call void @rt_fail(ptr noundef nonnull %8, i32 noundef %4) #60
  unreachable

92:                                               ; preds = %84
  %93 = call fastcc ptr @pg_values(i32 noundef %66)
  %94 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %95 = call i32 @llvm.smax.i32(i32 %66, i32 0)
  %96 = zext nneg i32 %95 to i64
  br label %97

97:                                               ; preds = %101, %92
  %98 = phi i64 [ %109, %101 ], [ 0, %92 ]
  %99 = phi ptr [ %108, %101 ], [ %3, %92 ]
  %100 = icmp eq i64 %98, %96
  br i1 %100, label %110, label %101

101:                                              ; preds = %97
  %102 = load ptr, ptr %94, align 8, !tbaa !77
  %103 = getelementptr inbounds nuw i64, ptr %102, i64 %98
  %104 = load i64, ptr %103, align 8, !tbaa !20
  %105 = call fastcc ptr @pg_value(i64 noundef %104, ptr noundef %99)
  %106 = getelementptr inbounds nuw ptr, ptr %93, i64 %98
  store ptr %105, ptr %106, align 8, !tbaa !15
  %107 = call fastcc ptr @after_type(ptr noundef %99)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 1
  %109 = add nuw nsw i64 %98, 1
  br label %97, !llvm.loop !253

110:                                              ; preds = %97
  %111 = call fastcc ptr @pg_run(ptr noundef readonly %0, ptr noundef %85, ptr noundef %93, i32 noundef %66, ptr noundef nonnull @.str.61, i1 noundef zeroext false, i32 noundef %4)
  %112 = call fastcc ptr @pg_rows(ptr noundef readonly %0, ptr noundef %111)
  br label %149

113:                                              ; preds = %62
  %114 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %63, ptr noundef nonnull @.str.61, i32 noundef %4)
  %115 = load ptr, ptr @sql_bind_parameter_count, align 8, !tbaa !190
  %116 = tail call i32 %115(ptr noundef %114) #45
  %117 = sext i32 %116 to i64
  %118 = load i64, ptr %2, align 8, !tbaa !76
  %119 = icmp eq i64 %118, %117
  br i1 %119, label %120, label %124

120:                                              ; preds = %113
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %122 = tail call i32 @llvm.smax.i32(i32 %116, i32 0)
  %123 = zext nneg i32 %122 to i64
  br label %130

124:                                              ; preds = %113
  %125 = load ptr, ptr @sql_finalize, align 8, !tbaa !190
  %126 = tail call i32 %125(ptr noundef %114) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %127 = load i64, ptr %2, align 8, !tbaa !76
  %128 = trunc i64 %127 to i32
  %129 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %10, i64 noundef 96, ptr noundef nonnull @.str.62, i32 noundef %116, i32 noundef %128)
  call void @rt_fail(ptr noundef nonnull %10, i32 noundef %4) #60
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
  %138 = load ptr, ptr %121, align 8, !tbaa !77
  %139 = getelementptr inbounds nuw i64, ptr %138, i64 %131
  %140 = load i64, ptr %139, align 8, !tbaa !20
  %141 = trunc nuw i64 %137 to i32
  tail call fastcc void @bind_value(ptr noundef %114, i32 noundef %141, i64 noundef %140, ptr noundef %132)
  %142 = tail call fastcc ptr @after_type(ptr noundef %132)
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 1
  br label %130, !llvm.loop !254

144:                                              ; preds = %146, %134
  %145 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %114, i32 noundef %4)
  br i1 %145, label %146, label %149

146:                                              ; preds = %144
  %147 = tail call fastcc ptr @read_row(ptr noundef %0, ptr noundef %114)
  %148 = ptrtoint ptr %147 to i64
  tail call void @rt_list_add(ptr noundef %135, i64 noundef %148)
  br label %144, !llvm.loop !255

149:                                              ; preds = %144, %110
  %150 = phi ptr [ %112, %110 ], [ %135, %144 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  ret ptr %150
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @bind_value(ptr noundef %0, i32 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) unnamed_addr #35 {
  %5 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.196)
  br i1 %5, label %6, label %11

6:                                                ; preds = %4
  %7 = load ptr, ptr @sql_bind_text, align 8, !tbaa !190
  %8 = inttoptr i64 %2 to ptr
  %9 = tail call fastcc ptr @time_text(ptr noundef %8)
  %10 = tail call i32 %7(ptr noundef %0, i32 noundef %1, ptr noundef %9, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #45
  br label %29

11:                                               ; preds = %4
  %12 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.191)
  br i1 %12, label %13, label %17

13:                                               ; preds = %11
  %14 = load ptr, ptr @sql_bind_text, align 8, !tbaa !190
  %15 = inttoptr i64 %2 to ptr
  %16 = tail call i32 %14(ptr noundef %0, i32 noundef %1, ptr noundef %15, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #45
  br label %29

17:                                               ; preds = %11
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.194)
  br i1 %18, label %19, label %23

19:                                               ; preds = %17
  %20 = load ptr, ptr @sql_bind_double, align 8, !tbaa !190
  %21 = bitcast i64 %2 to double
  %22 = tail call i32 %20(ptr noundef %0, i32 noundef %1, double noundef %21) #45
  br label %29

23:                                               ; preds = %17
  %24 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !190
  %25 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.193)
  %26 = and i64 %2, 1
  %27 = select i1 %25, i64 %26, i64 %2
  %28 = tail call i32 %24(ptr noundef %0, i32 noundef %1, i64 noundef %27) #45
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
define internal fastcc ptr @read_row(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !235
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !207
  %7 = shl i64 %6, 3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = ptrtoint ptr %4 to i64
  br label %11

11:                                               ; preds = %73, %2
  %12 = phi i64 [ %74, %73 ], [ 0, %2 ]
  %13 = load i64, ptr %5, align 8, !tbaa !207
  %14 = icmp sgt i64 %13, %12
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  ret ptr %8

16:                                               ; preds = %11
  %17 = load ptr, ptr %9, align 8, !tbaa !209
  %18 = getelementptr inbounds nuw %struct.Field, ptr %17, i64 %12
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %20 = load ptr, ptr %19, align 8, !tbaa !199
  %21 = load ptr, ptr @sql_column_type, align 8, !tbaa !190
  %22 = trunc nuw nsw i64 %12 to i32
  %23 = tail call i32 %21(ptr noundef %1, i32 noundef %22) #45
  %24 = icmp eq i32 %23, 5
  br i1 %24, label %25, label %48

25:                                               ; preds = %16
  %26 = load ptr, ptr %9, align 8, !tbaa !209
  %27 = getelementptr inbounds nuw %struct.Field, ptr %26, i64 %12
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load i8, ptr %28, align 8, !tbaa !200, !range !223, !noundef !224
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %31, label %38

31:                                               ; preds = %25
  %32 = load ptr, ptr @set_default, align 8, !tbaa !190
  %33 = load ptr, ptr @shapes, align 8, !tbaa !191
  %34 = ptrtoint ptr %33 to i64
  %35 = sub i64 %10, %34
  %36 = sdiv exact i64 %35, 24
  %37 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  tail call void %32(i64 noundef %36, i64 noundef %12, ptr noundef %37) #45
  br label %73

38:                                               ; preds = %25
  %39 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.191)
  br i1 %39, label %40, label %42

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %41, align 8, !tbaa !20
  br label %73

42:                                               ; preds = %38
  %43 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.196)
  br i1 %43, label %44, label %73

44:                                               ; preds = %42
  %45 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %46 = ptrtoint ptr %45 to i64
  %47 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %46, ptr %47, align 8, !tbaa !20
  br label %73

48:                                               ; preds = %16
  %49 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.196)
  br i1 %49, label %50, label %56

50:                                               ; preds = %48
  %51 = load ptr, ptr @sql_column_text, align 8, !tbaa !190
  %52 = tail call ptr %51(ptr noundef %1, i32 noundef %22) #45
  %53 = tail call fastcc ptr @text_time(ptr noundef %52)
  %54 = ptrtoint ptr %53 to i64
  %55 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %54, ptr %55, align 8, !tbaa !20
  br label %73

56:                                               ; preds = %48
  %57 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.191)
  br i1 %57, label %58, label %64

58:                                               ; preds = %56
  %59 = load ptr, ptr @sql_column_text, align 8, !tbaa !190
  %60 = tail call ptr %59(ptr noundef %1, i32 noundef %22) #45
  %61 = tail call ptr @rt_copy(ptr noundef %60)
  %62 = ptrtoint ptr %61 to i64
  %63 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %62, ptr %63, align 8, !tbaa !20
  br label %73

64:                                               ; preds = %56
  %65 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.194)
  %66 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  br i1 %65, label %67, label %70

67:                                               ; preds = %64
  %68 = load ptr, ptr @sql_column_double, align 8, !tbaa !190
  %69 = tail call double %68(ptr noundef %1, i32 noundef %22) #45
  store double %69, ptr %66, align 1
  br label %73

70:                                               ; preds = %64
  %71 = load ptr, ptr @sql_column_int64, align 8, !tbaa !190
  %72 = tail call i64 %71(ptr noundef %1, i32 noundef %22) #45
  store i64 %72, ptr %66, align 8, !tbaa !20
  br label %73

73:                                               ; preds = %50, %67, %70, %58, %31, %42, %44, %40
  %74 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !256
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #35 {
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
define internal fastcc ptr @find_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %5 = load ptr, ptr %4, align 8, !tbaa !230
  %6 = icmp eq ptr %5, null
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %8 = load ptr, ptr %7, align 8, !tbaa !239
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.55, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %9, ptr noundef nonnull @.str.56)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !235
  %13 = load ptr, ptr %12, align 8, !tbaa !220
  %14 = tail call fastcc ptr @quoted(ptr noundef %13)
  br i1 %6, label %29, label %15

15:                                               ; preds = %3
  %16 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.75)
  %17 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %16)
  %18 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %19 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %19, ptr %18, align 8, !tbaa !15
  %20 = tail call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %17, ptr noundef nonnull %18, i32 noundef 1, ptr noundef nonnull @.str.52, i1 noundef zeroext false, i32 noundef %2)
  %21 = tail call fastcc ptr @pg_rows(ptr noundef nonnull readonly %0, ptr noundef %20)
  %22 = load i64, ptr %21, align 8, !tbaa !76
  %23 = icmp eq i64 %22, 0
  br i1 %23, label %40, label %24

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !77
  %27 = load i64, ptr %26, align 8, !tbaa !20
  %28 = inttoptr i64 %27 to ptr
  br label %40

29:                                               ; preds = %3
  %30 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.72)
  %31 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %30)
  %32 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %31, ptr noundef nonnull @.str.52, i32 noundef %2)
  %33 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !190
  %34 = tail call i32 %33(ptr noundef %32, i32 noundef 1, i64 noundef %1) #45
  %35 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %32, i32 noundef %2)
  br i1 %35, label %36, label %40

36:                                               ; preds = %29
  %37 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %32)
  %38 = load ptr, ptr @sql_finalize, align 8, !tbaa !190
  %39 = tail call i32 %38(ptr noundef %32) #45
  br label %40

40:                                               ; preds = %24, %15, %36, %29
  %41 = phi ptr [ null, %29 ], [ %37, %36 ], [ %28, %24 ], [ null, %15 ]
  ret ptr %41
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #37 {
  store i32 404, ptr @next_status, align 4, !tbaa !6
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !235
  %6 = load ptr, ptr %5, align 8, !tbaa !220
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.282, ptr noundef %6)
  %8 = tail call ptr @rt_int_text(i64 noundef %1)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.283, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %9)
  tail call void @rt_fail(ptr noundef %10, i32 noundef %2) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_has(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp ne ptr %4, null
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_add(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca [16 x i8], align 16
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca %struct.Buffer, align 8
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %10 = load ptr, ptr %9, align 8, !tbaa !230
  %11 = icmp eq ptr %10, null
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load ptr, ptr %12, align 8, !tbaa !235
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = load i64, ptr %14, align 8, !tbaa !240
  %16 = getelementptr inbounds i64, ptr %1, i64 %15
  %17 = load i64, ptr %16, align 8, !tbaa !20
  %18 = icmp eq i64 %17, 0
  br i1 %11, label %85, label %19

19:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !207
  %22 = trunc i64 %21 to i32
  %23 = tail call fastcc ptr @pg_values(i32 noundef %22)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.63)
  %24 = load ptr, ptr %13, align 8, !tbaa !220
  %25 = tail call fastcc ptr @quoted(ptr noundef %24)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %25)
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %27

27:                                               ; preds = %57, %19
  %28 = phi i64 [ 0, %19 ], [ %59, %57 ]
  %29 = phi i32 [ 0, %19 ], [ %58, %57 ]
  %30 = load i64, ptr %20, align 8, !tbaa !207
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %34, label %32

32:                                               ; preds = %27
  %33 = icmp eq i32 %29, 0
  br i1 %33, label %62, label %60

34:                                               ; preds = %27
  %35 = load i64, ptr %14, align 8, !tbaa !240
  %36 = icmp eq i64 %28, %35
  %37 = select i1 %36, i1 %18, i1 false
  br i1 %37, label %57, label %38

38:                                               ; preds = %34
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %39 = icmp eq i32 %29, 0
  %40 = select i1 %39, ptr @.str.9, ptr @.str.47
  %41 = add nsw i32 %29, 1
  %42 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 16, ptr noundef nonnull @.str.284, ptr noundef nonnull %40, i32 noundef %41)
  %43 = select i1 %39, ptr @.str.48, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %43)
  %44 = load ptr, ptr %26, align 8, !tbaa !209
  %45 = getelementptr inbounds nuw %struct.Field, ptr %44, i64 %28
  %46 = load ptr, ptr %45, align 8, !tbaa !197
  %47 = call fastcc ptr @quoted(ptr noundef %46)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %6)
  %48 = getelementptr inbounds nuw i64, ptr %1, i64 %28
  %49 = load i64, ptr %48, align 8, !tbaa !20
  %50 = load ptr, ptr %26, align 8, !tbaa !209
  %51 = getelementptr inbounds nuw %struct.Field, ptr %50, i64 %28
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %53 = load ptr, ptr %52, align 8, !tbaa !199
  %54 = call fastcc ptr @pg_value(i64 noundef %49, ptr noundef %53)
  %55 = sext i32 %29 to i64
  %56 = getelementptr inbounds ptr, ptr %23, i64 %55
  store ptr %54, ptr %56, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %57

57:                                               ; preds = %38, %34
  %58 = phi i32 [ %29, %34 ], [ %41, %38 ]
  %59 = add nuw nsw i64 %28, 1
  br label %27, !llvm.loop !257

60:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.66)
  %61 = load ptr, ptr %5, align 8, !tbaa !202
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %61)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.50)
  br label %64

62:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.67)
  %63 = load ptr, ptr %5, align 8, !tbaa !202
  br label %64

64:                                               ; preds = %62, %60
  %65 = phi ptr [ %63, %62 ], [ %61, %60 ]
  call void @free(ptr noundef %65)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.285)
  %66 = call fastcc ptr @take_text(ptr noundef %4)
  %67 = call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %66, ptr noundef %23, i32 noundef %29, ptr noundef nonnull @.str.68, i1 noundef zeroext false, i32 noundef %2)
  %68 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !190
  %69 = call ptr %68(ptr noundef %67, i32 noundef 0, i32 noundef 0) #45
  %70 = call i64 @strtoll(ptr noundef captures(none) %69, ptr noundef null, i32 noundef 10)
  %71 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  call void %71(ptr noundef %67) #45
  br i1 %18, label %82, label %72

72:                                               ; preds = %64
  %73 = call fastcc ptr @pg_values(i32 noundef 1)
  %74 = load ptr, ptr %13, align 8, !tbaa !220
  %75 = call fastcc ptr @quoted(ptr noundef %74)
  store ptr %75, ptr %73, align 8, !tbaa !15
  %76 = load ptr, ptr %13, align 8, !tbaa !220
  %77 = call fastcc ptr @quoted(ptr noundef %76)
  %78 = call ptr @rt_join(ptr noundef nonnull @.str.286, ptr noundef %77)
  %79 = call ptr @rt_join(ptr noundef %78, ptr noundef nonnull @.str.287)
  %80 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  %81 = call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %79, ptr noundef nonnull %73, i32 noundef 1, ptr noundef nonnull @.str.68, i1 noundef zeroext false, i32 noundef %2)
  call void %80(ptr noundef %81) #45
  br label %82

82:                                               ; preds = %64, %72
  %83 = load i64, ptr %14, align 8, !tbaa !240
  %84 = getelementptr inbounds i64, ptr %1, i64 %83
  store i64 %70, ptr %84, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %154

85:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.63)
  %86 = load ptr, ptr %13, align 8, !tbaa !220
  %87 = tail call fastcc ptr @quoted(ptr noundef %86)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %87)
  %88 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %90 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %91

91:                                               ; preds = %111, %85
  %92 = phi i64 [ 0, %85 ], [ %112, %111 ]
  %93 = load i64, ptr %88, align 8, !tbaa !207
  %94 = icmp slt i64 %92, %93
  br i1 %94, label %98, label %95

95:                                               ; preds = %91
  %96 = load i64, ptr %89, align 8, !tbaa !211
  %97 = icmp eq i64 %96, 0
  br i1 %97, label %115, label %113

98:                                               ; preds = %91
  %99 = load i64, ptr %14, align 8, !tbaa !240
  %100 = icmp eq i64 %92, %99
  %101 = select i1 %100, i1 %18, i1 false
  br i1 %101, label %111, label %102

102:                                              ; preds = %98
  %103 = load i64, ptr %89, align 8, !tbaa !211
  %104 = icmp eq i64 %103, 0
  %105 = select i1 %104, ptr @.str.48, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %105)
  %106 = load ptr, ptr %90, align 8, !tbaa !209
  %107 = getelementptr inbounds nuw %struct.Field, ptr %106, i64 %92
  %108 = load ptr, ptr %107, align 8, !tbaa !197
  %109 = tail call fastcc ptr @quoted(ptr noundef %108)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %109)
  %110 = select i1 %104, ptr @.str.65, ptr @.str.64
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %110)
  br label %111

111:                                              ; preds = %98, %102
  %112 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !258

113:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.66)
  %114 = load ptr, ptr %8, align 8, !tbaa !202
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %114)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.50)
  br label %117

115:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.67)
  %116 = load ptr, ptr %8, align 8, !tbaa !202
  br label %117

117:                                              ; preds = %115, %113
  %118 = phi ptr [ %116, %115 ], [ %114, %113 ]
  tail call void @free(ptr noundef %118)
  %119 = call fastcc ptr @take_text(ptr noundef %7)
  %120 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %119, ptr noundef nonnull @.str.68, i32 noundef %2)
  br label %121

121:                                              ; preds = %140, %117
  %122 = phi i32 [ 1, %117 ], [ %141, %140 ]
  %123 = phi i64 [ 0, %117 ], [ %142, %140 ]
  %124 = load i64, ptr %88, align 8, !tbaa !207
  %125 = icmp slt i64 %123, %124
  br i1 %125, label %128, label %126

126:                                              ; preds = %121
  %127 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %120, i32 noundef %2)
  br i1 %18, label %143, label %150

128:                                              ; preds = %121
  %129 = load i64, ptr %14, align 8, !tbaa !240
  %130 = icmp eq i64 %123, %129
  %131 = select i1 %130, i1 %18, i1 false
  br i1 %131, label %140, label %132

132:                                              ; preds = %128
  %133 = add nsw i32 %122, 1
  %134 = getelementptr inbounds nuw i64, ptr %1, i64 %123
  %135 = load i64, ptr %134, align 8, !tbaa !20
  %136 = load ptr, ptr %90, align 8, !tbaa !209
  %137 = getelementptr inbounds nuw %struct.Field, ptr %136, i64 %123
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 8
  %139 = load ptr, ptr %138, align 8, !tbaa !199
  tail call fastcc void @bind_value(ptr noundef %120, i32 noundef %122, i64 noundef %135, ptr noundef %139)
  br label %140

140:                                              ; preds = %132, %128
  %141 = phi i32 [ %122, %128 ], [ %133, %132 ]
  %142 = add nuw nsw i64 %123, 1
  br label %121, !llvm.loop !259

143:                                              ; preds = %126
  %144 = load ptr, ptr @sql_last_insert_rowid, align 8, !tbaa !190
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %146 = load ptr, ptr %145, align 8, !tbaa !245
  %147 = tail call i64 %144(ptr noundef %146) #45
  %148 = load i64, ptr %14, align 8, !tbaa !240
  %149 = getelementptr inbounds i64, ptr %1, i64 %148
  store i64 %147, ptr %149, align 8, !tbaa !20
  br label %150

150:                                              ; preds = %143, %126
  %151 = load i64, ptr %14, align 8, !tbaa !240
  %152 = getelementptr inbounds i64, ptr %1, i64 %151
  %153 = load i64, ptr %152, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %154

154:                                              ; preds = %150, %82
  %155 = phi i64 [ %70, %82 ], [ %153, %150 ]
  ret i64 %155
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_save(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  %5 = alloca [16 x i8], align 16
  %6 = alloca [24 x i8], align 16
  %7 = alloca %struct.Buffer, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load ptr, ptr %8, align 8, !tbaa !230
  %10 = icmp eq ptr %9, null
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !235
  br i1 %10, label %65, label %13

13:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !207
  %16 = trunc i64 %15 to i32
  %17 = add nsw i32 %16, 1
  %18 = tail call fastcc ptr @pg_values(i32 noundef %17)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.69)
  %19 = load ptr, ptr %12, align 8, !tbaa !220
  %20 = tail call fastcc ptr @quoted(ptr noundef %19)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %20)
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %22

22:                                               ; preds = %26, %13
  %23 = phi i64 [ 0, %13 ], [ %44, %26 ]
  %24 = load i64, ptr %14, align 8, !tbaa !207
  %25 = icmp slt i64 %23, %24
  br i1 %25, label %26, label %45

26:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %27 = trunc i64 %23 to i32
  %28 = add nsw i32 %27, 1
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 16, ptr noundef nonnull @.str.288, i32 noundef %28)
  %30 = icmp eq i64 %23, 0
  %31 = select i1 %30, ptr @.str.70, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %31)
  %32 = load ptr, ptr %21, align 8, !tbaa !209
  %33 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %23
  %34 = load ptr, ptr %33, align 8, !tbaa !197
  %35 = call fastcc ptr @quoted(ptr noundef %34)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %35)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %5)
  %36 = getelementptr inbounds nuw i64, ptr %1, i64 %23
  %37 = load i64, ptr %36, align 8, !tbaa !20
  %38 = load ptr, ptr %21, align 8, !tbaa !209
  %39 = getelementptr inbounds nuw %struct.Field, ptr %38, i64 %23
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load ptr, ptr %40, align 8, !tbaa !199
  %42 = call fastcc ptr @pg_value(i64 noundef %37, ptr noundef %41)
  %43 = getelementptr inbounds nuw ptr, ptr %18, i64 %23
  store ptr %42, ptr %43, align 8, !tbaa !15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %44 = add nuw nsw i64 %23, 1
  br label %22, !llvm.loop !260

45:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %46 = trunc i64 %24 to i32
  %47 = add nsw i32 %46, 1
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 24, ptr noundef nonnull @.str.289, i32 noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %6)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %50 = load i64, ptr %49, align 8, !tbaa !240
  %51 = getelementptr inbounds i64, ptr %1, i64 %50
  %52 = load i64, ptr %51, align 8, !tbaa !20
  %53 = call ptr @rt_int_text(i64 noundef %52)
  %54 = load i64, ptr %14, align 8, !tbaa !207
  %55 = getelementptr inbounds ptr, ptr %18, i64 %54
  store ptr %53, ptr %55, align 8, !tbaa !15
  %56 = call fastcc ptr @take_text(ptr noundef %4)
  %57 = load i64, ptr %14, align 8, !tbaa !207
  %58 = trunc i64 %57 to i32
  %59 = add nsw i32 %58, 1
  %60 = call fastcc zeroext i1 @pg_changed(ptr noundef readonly %0, ptr noundef %56, ptr noundef %18, i32 noundef %59, ptr noundef nonnull @.str.73, i32 noundef %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br i1 %60, label %118, label %61

61:                                               ; preds = %45
  %62 = load i64, ptr %49, align 8, !tbaa !240
  %63 = getelementptr inbounds i64, ptr %1, i64 %62
  %64 = load i64, ptr %63, align 8, !tbaa !20
  call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %64, i32 noundef %2) #60
  unreachable

65:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.69)
  %66 = load ptr, ptr %12, align 8, !tbaa !220
  %67 = tail call fastcc ptr @quoted(ptr noundef %66)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %67)
  %68 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %70

70:                                               ; preds = %77, %65
  %71 = phi i64 [ 0, %65 ], [ %84, %77 ]
  %72 = load i64, ptr %68, align 8, !tbaa !207
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %77, label %74

74:                                               ; preds = %70
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.72)
  %75 = call fastcc ptr @take_text(ptr noundef %7)
  %76 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %75, ptr noundef nonnull @.str.73, i32 noundef %2)
  br label %85

77:                                               ; preds = %70
  %78 = icmp eq i64 %71, 0
  %79 = select i1 %78, ptr @.str.70, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %79)
  %80 = load ptr, ptr %69, align 8, !tbaa !209
  %81 = getelementptr inbounds nuw %struct.Field, ptr %80, i64 %71
  %82 = load ptr, ptr %81, align 8, !tbaa !197
  %83 = tail call fastcc ptr @quoted(ptr noundef %82)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %83)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.71)
  %84 = add nuw nsw i64 %71, 1
  br label %70, !llvm.loop !261

85:                                               ; preds = %104, %74
  %86 = phi i64 [ %105, %104 ], [ 0, %74 ]
  %87 = load i64, ptr %68, align 8, !tbaa !207
  %88 = icmp sgt i64 %87, %86
  br i1 %88, label %104, label %89

89:                                               ; preds = %85
  %90 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !190
  %91 = trunc i64 %87 to i32
  %92 = add nsw i32 %91, 1
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %94 = load i64, ptr %93, align 8, !tbaa !240
  %95 = getelementptr inbounds i64, ptr %1, i64 %94
  %96 = load i64, ptr %95, align 8, !tbaa !20
  %97 = tail call i32 %90(ptr noundef %76, i32 noundef %92, i64 noundef %96) #45
  %98 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %76, i32 noundef %2)
  %99 = load ptr, ptr @sql_changes, align 8, !tbaa !190
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !245
  %102 = tail call i32 %99(ptr noundef %101) #45
  %103 = icmp eq i32 %102, 0
  br i1 %103, label %113, label %117

104:                                              ; preds = %85
  %105 = add nuw nsw i64 %86, 1
  %106 = getelementptr inbounds nuw i64, ptr %1, i64 %86
  %107 = load i64, ptr %106, align 8, !tbaa !20
  %108 = load ptr, ptr %69, align 8, !tbaa !209
  %109 = getelementptr inbounds nuw %struct.Field, ptr %108, i64 %86
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load ptr, ptr %110, align 8, !tbaa !199
  %112 = trunc nuw i64 %105 to i32
  tail call fastcc void @bind_value(ptr noundef %76, i32 noundef %112, i64 noundef %107, ptr noundef %111)
  br label %85, !llvm.loop !262

113:                                              ; preds = %89
  %114 = load i64, ptr %93, align 8, !tbaa !240
  %115 = getelementptr inbounds i64, ptr %1, i64 %114
  %116 = load i64, ptr %115, align 8, !tbaa !20
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %116, i32 noundef %2) #60
  unreachable

117:                                              ; preds = %89
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %118

118:                                              ; preds = %45, %117
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal range(i64 0, 2) i64 @rt_table_remove(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %5 = load ptr, ptr %4, align 8, !tbaa !230
  %6 = icmp eq ptr %5, null
  br i1 %6, label %17, label %7

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %9 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %9, ptr %8, align 8, !tbaa !15
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !235
  %12 = load ptr, ptr %11, align 8, !tbaa !220
  %13 = tail call fastcc ptr @quoted(ptr noundef %12)
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.74, ptr noundef %13)
  %15 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.75)
  %16 = tail call fastcc zeroext i1 @pg_changed(ptr noundef nonnull %0, ptr noundef %15, ptr noundef nonnull %8, i32 noundef 1, ptr noundef nonnull @.str.76, i32 noundef %2)
  br label %33

17:                                               ; preds = %3
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %19 = load ptr, ptr %18, align 8, !tbaa !235
  %20 = load ptr, ptr %19, align 8, !tbaa !220
  %21 = tail call fastcc ptr @quoted(ptr noundef %20)
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.74, ptr noundef %21)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.72)
  %24 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %23, ptr noundef nonnull @.str.76, i32 noundef %2)
  %25 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !190
  %26 = tail call i32 %25(ptr noundef %24, i32 noundef 1, i64 noundef %1) #45
  %27 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %24, i32 noundef %2)
  %28 = load ptr, ptr @sql_changes, align 8, !tbaa !190
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !245
  %31 = tail call i32 %28(ptr noundef %30) #45
  %32 = icmp sgt i32 %31, 0
  br label %33

33:                                               ; preds = %17, %7
  %34 = phi i1 [ %16, %7 ], [ %32, %17 ]
  %35 = zext i1 %34 to i64
  ret i64 %35
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_values(i32 noundef %0) unnamed_addr #35 {
  %2 = tail call i32 @llvm.umax.i32(i32 %0, i32 1)
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 3
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext true)
  ret ptr %5
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @pg_changed(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef range(i32 -2147483647, -2147483648) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) unnamed_addr #35 {
  %7 = tail call fastcc ptr @pg_run(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4, i1 noundef zeroext false, i32 noundef %5)
  %8 = load ptr, ptr @pg_PQcmdTuples, align 8, !tbaa !190
  %9 = tail call ptr %8(ptr noundef %7) #45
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
  %18 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %18(ptr noundef %7) #45
  ret i1 %17
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_unique(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #35 {
  tail call fastcc void @make_index(ptr noundef %0, ptr noundef %1, i1 noundef zeroext true, i32 noundef %2)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @make_index(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i1 noundef zeroext %2, i32 noundef %3) unnamed_addr #35 {
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca %struct.Buffer, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load ptr, ptr %8, align 8, !tbaa !235
  %10 = load ptr, ptr %9, align 8, !tbaa !220
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %10)
  %11 = select i1 %2, ptr @.str.290, ptr @.str.291
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %13

13:                                               ; preds = %47, %4
  %14 = phi ptr [ %1, %4 ], [ %52, %47 ]
  %15 = load i8, ptr %14, align 1, !tbaa !19
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %53, label %17

17:                                               ; preds = %13
  %18 = tail call i64 @strspn(ptr noundef nonnull %14, ptr noundef nonnull @.str.274) #45
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 %18
  %20 = tail call i64 @strcspn(ptr noundef nonnull %19, ptr noundef nonnull @.str.274)
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %53, label %22

22:                                               ; preds = %17
  %23 = tail call fastcc ptr @copy_part(ptr noundef nonnull %19, i64 noundef %20)
  %24 = load ptr, ptr %8, align 8, !tbaa !235
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !207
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
  %35 = load ptr, ptr %27, align 8, !tbaa !209
  %36 = getelementptr inbounds nuw %struct.Field, ptr %35, i64 %31
  %37 = load ptr, ptr %36, align 8, !tbaa !197
  %38 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(1) %23) #45
  %39 = icmp eq i32 %38, 0
  %40 = or i1 %30, %39
  %41 = add nuw i64 %31, 1
  br label %29, !llvm.loop !263

42:                                               ; preds = %33
  %43 = load ptr, ptr %24, align 8, !tbaa !220
  %44 = tail call ptr @rt_join(ptr noundef %43, ptr noundef nonnull @.str.292)
  %45 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %23)
  %46 = tail call ptr @rt_join(ptr noundef %45, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %3) #60
  unreachable

47:                                               ; preds = %33
  %48 = load i64, ptr %12, align 8, !tbaa !211
  %49 = icmp eq i64 %48, 0
  %50 = select i1 %49, ptr @.str.9, ptr @.str.47
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %50)
  %51 = tail call fastcc ptr @quoted(ptr noundef %23)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %51)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.293)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %23)
  %52 = getelementptr inbounds nuw i8, ptr %19, i64 %20
  br label %13, !llvm.loop !264

53:                                               ; preds = %17, %13
  %54 = load i64, ptr %12, align 8, !tbaa !211
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  tail call void @rt_fail(ptr noundef nonnull @.str.294, i32 noundef %3) #60
  unreachable

57:                                               ; preds = %53
  %58 = select i1 %2, ptr @.str.295, ptr @.str.296
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %58)
  %59 = call fastcc ptr @take_text(ptr noundef %6)
  %60 = tail call fastcc ptr @quoted(ptr noundef %59)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %60)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.297)
  %61 = load ptr, ptr %8, align 8, !tbaa !235
  %62 = load ptr, ptr %61, align 8, !tbaa !220
  %63 = tail call fastcc ptr @quoted(ptr noundef %62)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %63)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.48)
  %64 = call fastcc ptr @take_text(ptr noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %64)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.50)
  %65 = call fastcc ptr @take_text(ptr noundef %5)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %67 = load ptr, ptr %66, align 8, !tbaa !230
  %68 = icmp eq ptr %67, null
  br i1 %68, label %74, label %69

69:                                               ; preds = %57
  %70 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %65, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.9, i1 noundef zeroext true, i32 noundef %3)
  %71 = icmp eq ptr %70, null
  br i1 %71, label %80, label %72

72:                                               ; preds = %69
  %73 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %73(ptr noundef nonnull %70) #45
  br label %101

74:                                               ; preds = %57
  %75 = load ptr, ptr @sql_exec, align 8, !tbaa !190
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !245
  %78 = tail call i32 %75(ptr noundef %77, ptr noundef %65, ptr noundef null, ptr noundef null, ptr noundef null) #45
  %79 = icmp eq i32 %78, 0
  br i1 %79, label %101, label %80

80:                                               ; preds = %69, %74
  br i1 %2, label %81, label %88

81:                                               ; preds = %80
  %82 = tail call ptr @rt_join(ptr noundef nonnull @.str.298, ptr noundef %1)
  %83 = tail call ptr @rt_join(ptr noundef %82, ptr noundef nonnull @.str.299)
  %84 = load ptr, ptr %8, align 8, !tbaa !235
  %85 = load ptr, ptr %84, align 8, !tbaa !220
  %86 = tail call ptr @rt_join(ptr noundef %85, ptr noundef nonnull @.str.300)
  %87 = tail call ptr @rt_join(ptr noundef %83, ptr noundef %86)
  tail call void @rt_fail(ptr noundef %87, i32 noundef %3) #60
  unreachable

88:                                               ; preds = %80
  %89 = load ptr, ptr %66, align 8, !tbaa !230
  %90 = icmp eq ptr %89, null
  br i1 %90, label %98, label %91

91:                                               ; preds = %88
  %92 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !190
  %93 = load ptr, ptr %89, align 8, !tbaa !237
  %94 = tail call ptr %92(ptr noundef %93) #45
  %95 = tail call ptr @rt_copy(ptr noundef %94)
  %96 = tail call ptr @rt_trim(ptr noundef %95)
  %97 = tail call ptr @rt_join(ptr noundef nonnull @.str.251, ptr noundef %96)
  tail call void @rt_fail(ptr noundef %97, i32 noundef %3) #60
  unreachable

98:                                               ; preds = %88
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !245
  tail call fastcc void @database_problem(ptr noundef %100, ptr noundef nonnull @.str.251, i32 noundef %3) #60
  unreachable

101:                                              ; preds = %72, %74
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_table_index(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #35 {
  tail call fastcc void @make_index(ptr noundef %0, ptr noundef %1, i1 noundef zeroext false, i32 noundef %2)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_table_count(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !230
  %5 = icmp eq ptr %4, null
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !235
  %8 = load ptr, ptr %7, align 8, !tbaa !220
  %9 = tail call fastcc ptr @quoted(ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.77, ptr noundef %9)
  br i1 %5, label %17, label %11

11:                                               ; preds = %2
  %12 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %10, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.52, i1 noundef zeroext false, i32 noundef %1)
  %13 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !190
  %14 = tail call ptr %13(ptr noundef %12, i32 noundef 0, i32 noundef 0) #45
  %15 = tail call i64 @strtoll(ptr noundef captures(none) %14, ptr noundef null, i32 noundef 10)
  %16 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %16(ptr noundef %12) #45
  br label %24

17:                                               ; preds = %2
  %18 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %10, ptr noundef nonnull @.str.52, i32 noundef %1)
  %19 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %18, i32 noundef %1)
  %20 = load ptr, ptr @sql_column_int64, align 8, !tbaa !190
  %21 = tail call i64 %20(ptr noundef %18, i32 noundef 0) #45
  %22 = load ptr, ptr @sql_finalize, align 8, !tbaa !190
  %23 = tail call i32 %22(ptr noundef %18) #45
  br label %24

24:                                               ; preds = %17, %11
  %25 = phi i64 [ %15, %11 ], [ %21, %17 ]
  ret i64 %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_run(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef readonly captures(none) %4, i1 noundef zeroext %5, i32 noundef %6) unnamed_addr #35 {
  %8 = load ptr, ptr @pg_PQexecParams, align 8, !tbaa !190
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %10 = load ptr, ptr %9, align 8, !tbaa !230
  %11 = load ptr, ptr %10, align 8, !tbaa !237
  %12 = tail call ptr %8(ptr noundef %11, ptr noundef %1, i32 noundef %3, ptr noundef null, ptr noundef %2, ptr noundef null, ptr noundef null, i32 noundef 0) #45
  %13 = icmp eq ptr %12, null
  br i1 %13, label %36, label %14

14:                                               ; preds = %7
  %15 = load ptr, ptr @pg_PQresultStatus, align 8, !tbaa !190
  %16 = tail call i32 %15(ptr noundef nonnull %12) #45
  %17 = add i32 %16, -1
  %18 = icmp ult i32 %17, 2
  br i1 %18, label %76, label %19

19:                                               ; preds = %14
  %20 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !190
  %21 = tail call ptr %20(ptr noundef nonnull %12, i32 noundef 67) #45
  %22 = icmp eq ptr %21, null
  br i1 %22, label %27, label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !190
  %25 = tail call ptr %24(ptr noundef nonnull %12, i32 noundef 67) #45
  %26 = tail call ptr @rt_copy(ptr noundef %25)
  br label %27

27:                                               ; preds = %19, %23
  %28 = phi ptr [ @.str.9, %19 ], [ %26, %23 ]
  %29 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !190
  %30 = tail call ptr %29(ptr noundef nonnull %12, i32 noundef 68) #45
  %31 = icmp eq ptr %30, null
  br i1 %31, label %36, label %32

32:                                               ; preds = %27
  %33 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !190
  %34 = tail call ptr %33(ptr noundef nonnull %12, i32 noundef 68) #45
  %35 = tail call ptr @rt_copy(ptr noundef %34)
  br label %36

36:                                               ; preds = %7, %27, %32
  %37 = phi ptr [ %28, %32 ], [ %28, %27 ], [ @.str.9, %7 ]
  %38 = phi ptr [ %35, %32 ], [ @.str.9, %27 ], [ @.str.9, %7 ]
  %39 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !190
  %40 = load ptr, ptr %9, align 8, !tbaa !230
  %41 = load ptr, ptr %40, align 8, !tbaa !237
  %42 = tail call ptr %39(ptr noundef %41) #45
  %43 = tail call ptr @rt_copy(ptr noundef %42)
  %44 = tail call ptr @rt_trim(ptr noundef %43)
  br i1 %13, label %47, label %45

45:                                               ; preds = %36
  %46 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %46(ptr noundef nonnull %12) #45
  br label %47

47:                                               ; preds = %45, %36
  br i1 %5, label %76, label %48

48:                                               ; preds = %47
  %49 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(6) @.str.301) #45
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %67

51:                                               ; preds = %48
  %52 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %38, ptr noundef nonnull dereferenceable(1) @.str.302) #45
  %53 = icmp eq ptr %52, null
  br i1 %53, label %59, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 5
  %56 = tail call i64 @strcspn(ptr noundef nonnull %55, ptr noundef nonnull @.str.50)
  %57 = tail call fastcc ptr @copy_part(ptr noundef nonnull %55, i64 noundef %56)
  %58 = tail call ptr @rt_replace(ptr noundef %57, ptr noundef nonnull @.str.47, ptr noundef nonnull @.str.275)
  br label %59

59:                                               ; preds = %51, %54
  %60 = phi ptr [ %58, %54 ], [ @.str.303, %51 ]
  store i32 409, ptr @next_status, align 4, !tbaa !6
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load ptr, ptr %61, align 8, !tbaa !235
  %63 = load ptr, ptr %62, align 8, !tbaa !220
  %64 = tail call ptr @rt_join(ptr noundef nonnull @.str.276, ptr noundef %63)
  %65 = tail call ptr @rt_join(ptr noundef %64, ptr noundef nonnull @.str.277)
  %66 = tail call ptr @rt_join(ptr noundef %65, ptr noundef %60)
  tail call void @rt_fail(ptr noundef %66, i32 noundef %6) #60
  unreachable

67:                                               ; preds = %48
  %68 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %44, ptr noundef nonnull dereferenceable(7) @.str.304, i64 noundef 6) #45
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw i8, ptr %44, i64 6
  %72 = tail call ptr @rt_trim(ptr noundef nonnull %71)
  br label %73

73:                                               ; preds = %70, %67
  %74 = phi ptr [ %44, %67 ], [ %72, %70 ]
  %75 = tail call ptr @rt_join(ptr noundef %4, ptr noundef %74)
  tail call void @rt_fail(ptr noundef %75, i32 noundef %6) #60
  unreachable

76:                                               ; preds = %47, %14
  %77 = phi ptr [ %12, %14 ], [ null, %47 ]
  ret ptr %77
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !230
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !245
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.78, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @pg_changes(ptr noundef readonly captures(none) %0, i32 noundef range(i32 -1, 2) %1, i32 noundef %2) unnamed_addr #35 {
  %4 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load ptr, ptr %5, align 8, !tbaa !230
  %7 = icmp sgt i32 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !265
  br i1 %7, label %10, label %19

10:                                               ; preds = %3
  %11 = icmp eq i32 %9, 0
  br i1 %11, label %14, label %12

12:                                               ; preds = %10
  %13 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.305, i32 noundef %9)
  br label %16

14:                                               ; preds = %10
  %15 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.306)
  br label %16

16:                                               ; preds = %14, %12
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %17 = load i32, ptr %8, align 8, !tbaa !265
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %8, align 8, !tbaa !265
  br label %42

19:                                               ; preds = %3
  %20 = icmp sgt i32 %9, 0
  br i1 %20, label %21, label %23

21:                                               ; preds = %19
  %22 = add nsw i32 %9, -1
  store i32 %22, ptr %8, align 8, !tbaa !265
  br label %23

23:                                               ; preds = %21, %19
  %24 = phi i32 [ %22, %21 ], [ %9, %19 ]
  %25 = icmp eq i32 %1, 0
  br i1 %25, label %26, label %33

26:                                               ; preds = %23
  %27 = icmp eq i32 %24, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %26
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.307, i32 noundef %24)
  br label %32

30:                                               ; preds = %26
  %31 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.308)
  br label %32

32:                                               ; preds = %30, %28
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %42

33:                                               ; preds = %23
  %34 = load ptr, ptr @problem, align 8, !tbaa !15
  %35 = icmp eq i32 %24, 0
  br i1 %35, label %40, label %36

36:                                               ; preds = %33
  %37 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.309, i32 noundef %24)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %38 = load i32, ptr %8, align 8, !tbaa !265
  %39 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.307, i32 noundef %38)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %41

40:                                               ; preds = %33
  tail call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull @.str.310, i32 noundef %2)
  br label %41

41:                                               ; preds = %40, %36
  store ptr %34, ptr @problem, align 8, !tbaa !15
  br label %42

42:                                               ; preds = %41, %32, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_keep(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !230
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !245
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.79, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_undo(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !230
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef -1, i32 noundef %1)
  br label %11

7:                                                ; preds = %2
  %8 = load ptr, ptr @problem, align 8, !tbaa !15
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !245
  tail call fastcc void @run_sql(ptr noundef %10, ptr noundef nonnull @.str.80, i32 noundef %1)
  store ptr %8, ptr @problem, align 8, !tbaa !15
  br label %11

11:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_again() local_unnamed_addr #37 {
  %1 = load i32, ptr @problem_status, align 4, !tbaa !6
  store i32 %1, ptr @next_status, align 4, !tbaa !6
  %2 = load ptr, ptr @problem, align 8, !tbaa !15
  %3 = load i32, ptr @problem_line, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef %2, i32 noundef %3) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_send(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #35 {
  %6 = alloca [16 x i8], align 16
  %7 = alloca %struct.Buffer, align 8
  %8 = alloca [18 x ptr], align 16
  %9 = alloca [5 x ptr], align 16
  %10 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(9) @.str.81, i64 noundef 8) #45
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %5
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.82, i64 noundef 7) #45
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %12, %5
  %16 = tail call ptr @strpbrk(ptr noundef nonnull %1, ptr noundef nonnull @.str.83) #45
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %15, %12
  %19 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %1)
  %20 = tail call ptr @rt_join(ptr noundef %19, ptr noundef nonnull @.str.84)
  tail call void @rt_fail(ptr noundef %20, i32 noundef %4) #60
  unreachable

21:                                               ; preds = %15
  %22 = tail call fastcc zeroext i1 @is_token(ptr noundef %0)
  br i1 %22, label %24, label %23

23:                                               ; preds = %21
  tail call void @rt_fail(ptr noundef nonnull @.str.85, i32 noundef %4) #60
  unreachable

24:                                               ; preds = %21
  tail call fastcc void @check_headers(ptr noundef %3, i32 noundef %4)
  %25 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.86) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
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
  %37 = load ptr, ptr %26, align 8, !tbaa !111
  %38 = getelementptr inbounds nuw %struct.Entry, ptr %37, i64 %30
  %39 = load i64, ptr %38, align 8, !tbaa !114
  %40 = inttoptr i64 %39 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %40)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.5)
  %41 = load ptr, ptr %26, align 8, !tbaa !111
  %42 = getelementptr inbounds nuw %struct.Entry, ptr %41, i64 %30
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !122
  %45 = inttoptr i64 %44 to ptr
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %45)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.6)
  br label %27, !llvm.loop !266

46:                                               ; preds = %32
  %47 = tail call fastcc zeroext i1 @has_header(ptr noundef %3, ptr noundef nonnull @.str.87)
  br i1 %47, label %53, label %48

48:                                               ; preds = %46
  %49 = load i8, ptr %2, align 1, !tbaa !19
  %50 = and i8 %49, -33
  %51 = icmp eq i8 %50, 91
  %52 = select i1 %51, ptr @.str.88, ptr @.str.89
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %52)
  br label %53

53:                                               ; preds = %48, %46, %32
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @.str.373, i64 16, i1 false)
  %54 = call ptr @mkdtemp(ptr noundef nonnull %6) #45
  %55 = icmp eq ptr %54, null
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  call void @rt_fail(ptr noundef nonnull @.str.315, i32 noundef %4) #60
  unreachable

57:                                               ; preds = %53
  %58 = call noundef ptr @rt_copy(ptr noundef nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %59 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.90)
  %60 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.91)
  %61 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.92)
  %62 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.93)
  %63 = call ptr @rt_join(ptr noundef %58, ptr noundef nonnull @.str.94)
  %64 = call fastcc zeroext i1 @write_file(ptr noundef %59, ptr noundef nonnull %2)
  br i1 %64, label %65, label %70

65:                                               ; preds = %57
  %66 = call fastcc ptr @take_text(ptr noundef %7)
  %67 = call fastcc zeroext i1 @write_file(ptr noundef %60, ptr noundef %66)
  br i1 %67, label %68, label %70

68:                                               ; preds = %65
  %69 = call fastcc zeroext i1 @write_file(ptr noundef %61, ptr noundef nonnull @.str.9)
  br label %70

70:                                               ; preds = %68, %65, %57
  %71 = phi i1 [ false, %65 ], [ false, %57 ], [ %69, %68 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  store ptr @.str.95, ptr %8, align 16, !tbaa !15
  %72 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr @.str.96, ptr %72, align 8, !tbaa !15
  %73 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr @.str.97, ptr %73, align 16, !tbaa !15
  %74 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr @.str.98, ptr %74, align 8, !tbaa !15
  %75 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr @.str.99, ptr %75, align 16, !tbaa !15
  %76 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr @.str.100, ptr %76, align 8, !tbaa !15
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 48
  store ptr @.str.101, ptr %77, align 16, !tbaa !15
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 56
  store ptr @.str.102, ptr %78, align 8, !tbaa !15
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 64
  store ptr @.str.103, ptr %79, align 16, !tbaa !15
  %80 = getelementptr inbounds nuw i8, ptr %8, i64 72
  store ptr @.str.102, ptr %80, align 8, !tbaa !15
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 80
  store ptr @.str.104, ptr %81, align 16, !tbaa !15
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 88
  %83 = call ptr @rt_join(ptr noundef nonnull @.str.105, ptr noundef %60)
  store ptr %83, ptr %82, align 8, !tbaa !15
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 96
  store ptr @.str.106, ptr %84, align 16, !tbaa !15
  %85 = getelementptr inbounds nuw i8, ptr %8, i64 104
  store ptr %62, ptr %85, align 8, !tbaa !15
  %86 = getelementptr inbounds nuw i8, ptr %8, i64 112
  store ptr @.str.107, ptr %86, align 16, !tbaa !15
  %87 = getelementptr inbounds nuw i8, ptr %8, i64 120
  store ptr %61, ptr %87, align 8, !tbaa !15
  %88 = getelementptr inbounds nuw i8, ptr %8, i64 128
  store ptr @.str.108, ptr %88, align 16, !tbaa !15
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 136
  store ptr %1, ptr %89, align 8, !tbaa !15
  %90 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %91

91:                                               ; preds = %97, %70
  %92 = phi i64 [ 0, %70 ], [ %101, %97 ]
  %93 = icmp eq i64 %92, 18
  br i1 %93, label %94, label %97

94:                                               ; preds = %91
  %95 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(5) @.str.109) #45
  %96 = icmp eq i32 %95, 0
  br i1 %96, label %108, label %102

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw ptr, ptr %8, i64 %92
  %99 = load ptr, ptr %98, align 8, !tbaa !15
  %100 = ptrtoint ptr %99 to i64
  call void @rt_list_add(ptr noundef %90, i64 noundef %100)
  %101 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !267

102:                                              ; preds = %94
  br i1 %33, label %103, label %106

103:                                              ; preds = %102
  %104 = load i8, ptr %2, align 1, !tbaa !19
  %105 = icmp eq i8 %104, 0
  br i1 %105, label %110, label %106

106:                                              ; preds = %103, %102
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.111 to i64))
  %107 = ptrtoint ptr %0 to i64
  br label %108

108:                                              ; preds = %94, %106
  %109 = phi i64 [ %107, %106 ], [ ptrtoint (ptr @.str.110 to i64), %94 ]
  call void @rt_list_add(ptr noundef %90, i64 noundef %109)
  br i1 %33, label %110, label %111

110:                                              ; preds = %103, %108
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.112 to i64))
  br label %111

111:                                              ; preds = %110, %108
  %112 = load i8, ptr %2, align 1, !tbaa !19
  %113 = icmp eq i8 %112, 0
  br i1 %113, label %117, label %114

114:                                              ; preds = %111
  call void @rt_list_add(ptr noundef %90, i64 noundef ptrtoint (ptr @.str.113 to i64))
  %115 = call ptr @rt_join(ptr noundef nonnull @.str.105, ptr noundef %59)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  store ptr %59, ptr %9, align 16, !tbaa !15
  %125 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store ptr %60, ptr %125, align 8, !tbaa !15
  %126 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store ptr %61, ptr %126, align 16, !tbaa !15
  %127 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store ptr %62, ptr %127, align 8, !tbaa !15
  %128 = getelementptr inbounds nuw i8, ptr %9, i64 32
  store ptr %63, ptr %128, align 16, !tbaa !15
  br label %129

129:                                              ; preds = %134, %120
  %130 = phi i64 [ %138, %134 ], [ 0, %120 ]
  %131 = icmp eq i64 %130, 5
  br i1 %131, label %132, label %134

132:                                              ; preds = %129
  %133 = call i32 @rmdir(ptr noundef %58)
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
  br label %129, !llvm.loop !268

139:                                              ; preds = %132, %132
  call void @rt_fail(ptr noundef nonnull @.str.114, i32 noundef %4) #60
  unreachable

140:                                              ; preds = %132
  %141 = icmp eq ptr %124, null
  br i1 %141, label %144, label %142

142:                                              ; preds = %140
  %143 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %124, ptr noundef nonnull dereferenceable(1) @.str.115) #45
  br label %144

144:                                              ; preds = %140, %142
  %145 = phi ptr [ %143, %142 ], [ null, %140 ]
  %146 = call ptr @rt_join(ptr noundef nonnull @.str.116, ptr noundef nonnull %1)
  %147 = icmp eq ptr %145, null
  br i1 %147, label %151, label %148

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 2
  %150 = call ptr @rt_trim(ptr noundef nonnull %149)
  br label %151

151:                                              ; preds = %144, %148
  %152 = phi ptr [ %150, %148 ], [ @.str.117, %144 ]
  %153 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %152)
  %154 = call ptr @rt_join(ptr noundef %146, ptr noundef %153)
  call void @rt_fail(ptr noundef %154, i32 noundef %4) #60
  unreachable

155:                                              ; preds = %132
  %156 = icmp eq ptr %122, null
  br i1 %156, label %157, label %159

157:                                              ; preds = %155
  %158 = call ptr @rt_join(ptr noundef nonnull %1, ptr noundef nonnull @.str.118)
  call void @rt_fail(ptr noundef %158, i32 noundef %4) #60
  unreachable

159:                                              ; preds = %155
  %160 = call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  store ptr %122, ptr %161, align 8, !tbaa !269
  %162 = getelementptr inbounds nuw i8, ptr %160, i64 24
  store ptr @.str.9, ptr %162, align 8, !tbaa !272
  %163 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %164 = getelementptr inbounds nuw i8, ptr %160, i64 16
  store ptr %163, ptr %164, align 8, !tbaa !273
  %165 = icmp eq ptr %123, null
  %166 = select i1 %165, ptr @.str.9, ptr %123
  br label %167

167:                                              ; preds = %198, %159
  %168 = phi ptr [ %166, %159 ], [ %201, %198 ]
  %169 = load i8, ptr %168, align 1, !tbaa !19
  %170 = icmp eq i8 %169, 0
  br i1 %170, label %171, label %172

171:                                              ; preds = %167
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  ret ptr %160

172:                                              ; preds = %167
  %173 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.119)
  %174 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %168, ptr noundef nonnull dereferenceable(6) @.str.120, i64 noundef 5) #45
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %176, label %181

176:                                              ; preds = %172
  %177 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  store ptr %177, ptr %164, align 8, !tbaa !273
  %178 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.18)
  %179 = getelementptr inbounds nuw i8, ptr %168, i64 %178
  %180 = call i64 @strtoll(ptr noundef nonnull captures(none) %179, ptr noundef null, i32 noundef 10)
  store i64 %180, ptr %160, align 8, !tbaa !274
  br label %198

181:                                              ; preds = %172
  %182 = call ptr @memchr(ptr noundef nonnull %168, i32 noundef 58, i64 noundef %173) #45
  %183 = icmp eq ptr %182, null
  br i1 %183, label %198, label %184

184:                                              ; preds = %181
  %185 = call i64 @strcspn(ptr noundef nonnull %168, ptr noundef nonnull @.str.121)
  %186 = getelementptr inbounds nuw i8, ptr %168, i64 %185
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 1
  %188 = xor i64 %185, -1
  %189 = add i64 %173, %188
  %190 = call fastcc ptr @copy_part(ptr noundef nonnull %187, i64 noundef %189)
  %191 = call ptr @rt_trim(ptr noundef %190)
  %192 = load ptr, ptr %164, align 8, !tbaa !273
  %193 = call fastcc ptr @copy_part(ptr noundef nonnull %168, i64 noundef %185)
  %194 = call ptr @rt_lower(ptr noundef %193)
  %195 = ptrtoint ptr %194 to i64
  %196 = ptrtoint ptr %191 to i64
  %197 = call ptr @rt_map_place(ptr noundef %192, i64 noundef %195)
  store i64 %196, ptr %197, align 8, !tbaa !20
  br label %198

198:                                              ; preds = %181, %184, %176
  %199 = getelementptr inbounds nuw i8, ptr %168, i64 %173
  %200 = call i64 @strspn(ptr noundef nonnull %199, ptr noundef nonnull @.str.119) #45
  %201 = getelementptr inbounds nuw i8, ptr %199, i64 %200
  br label %167, !llvm.loop !275
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc zeroext i1 @is_token(ptr noundef readonly captures(none) %0) unnamed_addr #40 {
  %2 = load i8, ptr %0, align 1, !tbaa !19
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strspn(ptr noundef nonnull %0, ptr noundef nonnull @.str.311) #45
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br label %9

9:                                                ; preds = %4, %1
  %10 = phi i1 [ false, %1 ], [ %8, %4 ]
  ret i1 %10
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @check_headers(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #35 {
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
  %11 = load ptr, ptr %3, align 8, !tbaa !111
  %12 = getelementptr inbounds nuw %struct.Entry, ptr %11, i64 %7
  %13 = load i64, ptr %12, align 8, !tbaa !114
  %14 = inttoptr i64 %13 to ptr
  %15 = tail call fastcc zeroext i1 @is_token(ptr noundef %14)
  br i1 %15, label %16, label %31

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !122
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call ptr @rt_lower(ptr noundef %14)
  %21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %20, ptr noundef nonnull dereferenceable(11) @.str.312) #45
  %22 = icmp eq i32 %21, 0
  %23 = select i1 %22, ptr @.str.313, ptr @.str.119
  %24 = tail call ptr @strpbrk(ptr noundef %19, ptr noundef nonnull %23) #45
  %25 = icmp eq ptr %24, null
  br i1 %25, label %4, label %26, !llvm.loop !276

26:                                               ; preds = %16
  %27 = load ptr, ptr %3, align 8, !tbaa !111
  %28 = getelementptr inbounds nuw %struct.Entry, ptr %27, i64 %7
  %29 = load i64, ptr %28, align 8, !tbaa !114
  %30 = inttoptr i64 %29 to ptr
  br label %31, !llvm.loop !276

31:                                               ; preds = %10, %26
  %32 = phi ptr [ %30, %26 ], [ %14, %10 ]
  %33 = tail call ptr @rt_join(ptr noundef nonnull @.str.314, ptr noundef %32)
  tail call void @rt_fail(ptr noundef %33, i32 noundef %1) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @has_header(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %4

4:                                                ; preds = %9, %2
  %5 = phi i64 [ -1, %2 ], [ %7, %9 ]
  %6 = add nsw i64 %5, 1
  %7 = tail call i64 @rt_map_next(ptr noundef %0, i64 noundef %6)
  %8 = icmp sgt i64 %7, -1
  br i1 %8, label %9, label %17

9:                                                ; preds = %4
  %10 = load ptr, ptr %3, align 8, !tbaa !111
  %11 = getelementptr inbounds nuw %struct.Entry, ptr %10, i64 %7
  %12 = load i64, ptr %11, align 8, !tbaa !114
  %13 = inttoptr i64 %12 to ptr
  %14 = tail call ptr @rt_lower(ptr noundef %13)
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %14, ptr noundef nonnull dereferenceable(1) %1) #45
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %4, !llvm.loop !277

17:                                               ; preds = %4, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @write_file(ptr noundef %0, ptr noundef %1) unnamed_addr #35 {
  %3 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.29) #45
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %7 = tail call i64 @"\01_fwrite"(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %6, ptr noundef nonnull %3) #45
  %8 = icmp eq i64 %7, %6
  %9 = tail call i32 @fclose(ptr noundef nonnull %3)
  %10 = icmp eq i32 %9, 0
  %11 = select i1 %10, i1 %8, i1 false
  br label %12

12:                                               ; preds = %2, %5
  %13 = phi i1 [ %11, %5 ], [ false, %2 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @read_file(ptr noundef %0) unnamed_addr #35 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4096 x i8], align 16
  %4 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
  %5 = icmp eq ptr %4, null
  br i1 %5, label %19, label %6

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  br label %7

7:                                                ; preds = %10, %6
  %8 = call i64 @fread(ptr noundef nonnull %3, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %7
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %3, i64 noundef %8)
  br label %7, !llvm.loop !278

11:                                               ; preds = %7
  %12 = tail call i32 @fclose(ptr noundef nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !211
  %15 = call fastcc ptr @take_text(ptr noundef %2)
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %15) #45
  %17 = icmp eq i64 %16, %14
  %18 = select i1 %17, ptr %15, ptr null
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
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
define internal void @rt_use_https(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !190
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %57

6:                                                ; preds = %3, %13
  %7 = phi ptr [ %16, %13 ], [ null, %3 ]
  %8 = phi i64 [ %17, %13 ], [ 0, %3 ]
  %9 = icmp eq ptr %7, null
  %10 = icmp samesign ult i64 %8, 3
  %11 = select i1 %9, i1 %10, i1 false
  br i1 %11, label %13, label %12

12:                                               ; preds = %6
  br i1 %9, label %56, label %18

13:                                               ; preds = %6
  %14 = shl i64 %8, 2
  %15 = call ptr @llvm.load.relative.i64(ptr @__const.load_tls.places.rel, i64 %14)
  %16 = tail call ptr @dlopen(ptr noundef %15, i32 noundef 2) #45
  %17 = add nuw nsw i64 %8, 1
  br label %6, !llvm.loop !279

18:                                               ; preds = %12
  %19 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.319) #45
  store ptr %19, ptr @tls_TLS_server_method, align 8, !tbaa !190
  %20 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.320) #45
  store ptr %20, ptr @tls_SSL_CTX_new, align 8, !tbaa !190
  %21 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.321) #45
  store ptr %21, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !190
  %22 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.322) #45
  store ptr %22, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !190
  %23 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.323) #45
  store ptr %23, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !190
  %24 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.324) #45
  store ptr %24, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !190
  %25 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.325) #45
  store ptr %25, ptr @tls_SSL_new, align 8, !tbaa !190
  %26 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.326) #45
  store ptr %26, ptr @tls_SSL_set_fd, align 8, !tbaa !190
  %27 = insertelement <8 x ptr> poison, ptr %19, i64 0
  %28 = insertelement <8 x ptr> %27, ptr %20, i64 1
  %29 = insertelement <8 x ptr> %28, ptr %21, i64 2
  %30 = insertelement <8 x ptr> %29, ptr %22, i64 3
  %31 = insertelement <8 x ptr> %30, ptr %23, i64 4
  %32 = insertelement <8 x ptr> %31, ptr %24, i64 5
  %33 = insertelement <8 x ptr> %32, ptr %25, i64 6
  %34 = insertelement <8 x ptr> %33, ptr %26, i64 7
  %35 = icmp ne <8 x ptr> %34, zeroinitializer
  %36 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.327) #45
  store ptr %36, ptr @tls_SSL_set_accept_state, align 8, !tbaa !190
  %37 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.328) #45
  store ptr %37, ptr @tls_SSL_do_handshake, align 8, !tbaa !190
  %38 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.329) #45
  store ptr %38, ptr @tls_SSL_read, align 8, !tbaa !190
  %39 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.330) #45
  store ptr %39, ptr @tls_SSL_write, align 8, !tbaa !190
  %40 = insertelement <4 x ptr> poison, ptr %36, i64 0
  %41 = insertelement <4 x ptr> %40, ptr %37, i64 1
  %42 = insertelement <4 x ptr> %41, ptr %38, i64 2
  %43 = insertelement <4 x ptr> %42, ptr %39, i64 3
  %44 = icmp ne <4 x ptr> %43, zeroinitializer
  %45 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.331) #45
  store ptr %45, ptr @tls_SSL_get_error, align 8, !tbaa !190
  %46 = icmp ne ptr %45, null
  %47 = tail call ptr @dlsym(ptr noundef nonnull %7, ptr noundef nonnull @.str.332) #45
  store ptr %47, ptr @tls_SSL_free, align 8, !tbaa !190
  %48 = icmp ne ptr %47, null
  %49 = shufflevector <4 x i1> %44, <4 x i1> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>
  %50 = and <8 x i1> %35, %49
  %51 = shufflevector <8 x i1> %50, <8 x i1> %35, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 12, i32 13, i32 14, i32 15>
  %52 = bitcast <8 x i1> %51 to i8
  %53 = icmp eq i8 %52, -1
  %54 = and i1 %53, %46
  %55 = and i1 %54, %48
  br i1 %55, label %57, label %56

56:                                               ; preds = %12, %18
  tail call void @rt_fail(ptr noundef nonnull @.str.122, i32 noundef %2) #60
  unreachable

57:                                               ; preds = %18, %3
  %58 = load ptr, ptr @tls_SSL_CTX_new, align 8, !tbaa !190
  %59 = load ptr, ptr @tls_TLS_server_method, align 8, !tbaa !190
  %60 = tail call ptr %59() #45
  %61 = tail call ptr %58(ptr noundef %60) #45
  %62 = icmp eq ptr %61, null
  br i1 %62, label %63, label %64

63:                                               ; preds = %57
  tail call void @rt_fail(ptr noundef nonnull @.str.123, i32 noundef %2) #60
  unreachable

64:                                               ; preds = %57
  %65 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !190
  %66 = tail call i64 %65(ptr noundef nonnull %61, i32 noundef 123, i64 noundef 771, ptr noundef null) #45
  %67 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !190
  %68 = tail call i64 %67(ptr noundef nonnull %61, i32 noundef 33, i64 noundef 3, ptr noundef null) #45
  %69 = tail call i64 @rt_file_exists(ptr noundef %0)
  %70 = icmp eq i64 %69, 0
  br i1 %70, label %71, label %73

71:                                               ; preds = %64
  %72 = tail call ptr @rt_join(ptr noundef nonnull @.str.124, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %72, i32 noundef %2) #60
  unreachable

73:                                               ; preds = %64
  %74 = tail call i64 @rt_file_exists(ptr noundef %1)
  %75 = icmp eq i64 %74, 0
  br i1 %75, label %76, label %78

76:                                               ; preds = %73
  %77 = tail call ptr @rt_join(ptr noundef nonnull @.str.125, ptr noundef %1)
  tail call void @rt_fail(ptr noundef %77, i32 noundef %2) #60
  unreachable

78:                                               ; preds = %73
  %79 = load ptr, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !190
  %80 = tail call i32 %79(ptr noundef nonnull %61, ptr noundef %0) #45
  %81 = icmp eq i32 %80, 1
  br i1 %81, label %84, label %82

82:                                               ; preds = %78
  %83 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.126)
  tail call void @rt_fail(ptr noundef %83, i32 noundef %2) #60
  unreachable

84:                                               ; preds = %78
  %85 = load ptr, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !190
  %86 = tail call i32 %85(ptr noundef nonnull %61, ptr noundef %1, i32 noundef 1) #45
  %87 = icmp eq i32 %86, 1
  br i1 %87, label %91, label %88

88:                                               ; preds = %84
  %89 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.127)
  %90 = tail call ptr @rt_join(ptr noundef %89, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %90, i32 noundef %2) #60
  unreachable

91:                                               ; preds = %84
  %92 = load ptr, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !190
  %93 = tail call i32 %92(ptr noundef nonnull %61) #45
  %94 = icmp eq i32 %93, 1
  br i1 %94, label %98, label %95

95:                                               ; preds = %91
  %96 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.128)
  %97 = tail call ptr @rt_join(ptr noundef %96, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %97, i32 noundef %2) #60
  unreachable

98:                                               ; preds = %91
  store ptr %61, ptr @tls_context, align 8, !tbaa !190
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_open(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = alloca i32, align 4
  %6 = alloca [128 x i8], align 16
  %7 = add i64 %0, -65536
  %8 = icmp ult i64 %7, -65535
  br i1 %8, label %9, label %10

9:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.129, i32 noundef %2) #60
  unreachable

10:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, i8 0, i64 16, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 1
  store i8 2, ptr %11, align 1, !tbaa !280
  %12 = trunc nuw i64 %0 to i16
  %13 = tail call i16 @llvm.bswap.i16(i16 %12)
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %13, ptr %14, align 2, !tbaa !283
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(10) @.str.130) #45
  %16 = icmp eq i32 %15, 0
  %17 = select i1 %16, ptr @.str.131, ptr %1
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %19 = call i32 @inet_pton(i32 noundef 2, ptr noundef nonnull %17, ptr noundef nonnull %18) #45
  %20 = icmp eq i32 %19, 1
  br i1 %20, label %22, label %21

21:                                               ; preds = %10
  call void @rt_fail(ptr noundef nonnull @.str.132, i32 noundef %2) #60
  unreachable

22:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i32 1, ptr %5, align 4, !tbaa !6
  %23 = call i32 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 0) #45
  store i32 %23, ptr @listener, align 4, !tbaa !6
  %24 = call i32 @setsockopt(i32 noundef %23, i32 noundef 65535, i32 noundef 4, ptr noundef nonnull %5, i32 noundef 4) #45
  %25 = load i32, ptr @listener, align 4, !tbaa !6
  %26 = call i32 (i32, i32, ...) @"\01_fcntl"(i32 noundef %25, i32 noundef 2, i32 noundef 1) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %27 = load i32, ptr @listener, align 4, !tbaa !6
  %28 = icmp eq i32 %27, -1
  br i1 %28, label %36, label %29

29:                                               ; preds = %22
  %30 = call i32 @"\01_bind"(i32 noundef %27, ptr noundef nonnull %4, i32 noundef 16) #45
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = load i32, ptr @listener, align 4, !tbaa !6
  %34 = call i32 @"\01_listen"(i32 noundef %33, i32 noundef 128) #45
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %32, %29, %22
  %37 = trunc nuw nsw i64 %0 to i32
  %38 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.133, i32 noundef %37)
  call void @rt_fail(ptr noundef nonnull %6, i32 noundef %2) #60
  unreachable

39:                                               ; preds = %32
  %40 = load i32, ptr @listener, align 4, !tbaa !6
  call fastcc void @never_wait(i32 noundef %40)
  %41 = load ptr, ptr @tls_context, align 8, !tbaa !190
  %42 = icmp eq ptr %41, null
  %43 = select i1 %42, ptr @.str.136, ptr @.str.135
  %44 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.137) #45
  %45 = icmp eq i32 %44, 0
  %46 = select i1 %45, ptr @.str.130, ptr %1
  %47 = trunc nuw nsw i64 %0 to i32
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.134, ptr noundef nonnull %43, ptr noundef nonnull %46, i32 noundef %47)
  %49 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %50 = call i32 @"\01_fputs"(ptr noundef nonnull %6, ptr noundef %49) #45
  %51 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %52 = call i32 @fflush(ptr noundef %51)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret void
}

declare i32 @inet_pton(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

declare i32 @socket(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #10

declare i32 @setsockopt(i32 noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

declare i32 @"\01_fcntl"(i32 noundef, i32 noundef, ...) local_unnamed_addr #10

declare i32 @"\01_bind"(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

declare i32 @"\01_listen"(i32 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @never_wait(i32 noundef %0) unnamed_addr #35 {
  %2 = tail call i32 (i32, i32, ...) @"\01_fcntl"(i32 noundef %0, i32 noundef 3, i32 noundef 0) #45
  %3 = or i32 %2, 4
  %4 = tail call i32 (i32, i32, ...) @"\01_fcntl"(i32 noundef %0, i32 noundef 4, i32 noundef %3) #45
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_log_requests(i64 noundef %0) local_unnamed_addr #41 {
  %2 = trunc i64 %0 to i8
  %3 = and i8 %2, 1
  store i8 %3, ptr @logs_requests, align 1, !tbaa !30
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_allow_origin(ptr noundef %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = load i8, ptr %0, align 1, !tbaa !19
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = tail call ptr @strpbrk(ptr noundef nonnull %0, ptr noundef nonnull @.str.138) #45
  %7 = icmp eq ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %5, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.139, i32 noundef %1) #60
  unreachable

9:                                                ; preds = %5
  %10 = load ptr, ptr @allowed_origins, align 8, !tbaa !15
  %11 = icmp eq ptr %10, null
  br i1 %11, label %14, label %12

12:                                               ; preds = %9
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #45
  br label %14

14:                                               ; preds = %9, %12
  %15 = phi i64 [ %13, %12 ], [ 0, %9 ]
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %17 = add i64 %15, 2
  %18 = add i64 %17, %16
  %19 = tail call ptr @realloc(ptr noundef %10, i64 noundef %18) #63
  store ptr %19, ptr @allowed_origins, align 8, !tbaa !15
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #60
  unreachable

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 %15
  store i8 0, ptr %23, align 1, !tbaa !19
  %24 = tail call ptr @strcat(ptr noundef nonnull dereferenceable(1) %19, ptr noundef nonnull dereferenceable(1) %0)
  %25 = load ptr, ptr @allowed_origins, align 8, !tbaa !15
  %26 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %25)
  %27 = getelementptr inbounds i8, ptr %25, i64 %26
  store i16 10, ptr %27, align 1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_cookie_value(ptr noundef readonly captures(none) %0) local_unnamed_addr #35 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  br label %4

4:                                                ; preds = %20, %1
  %5 = phi ptr [ %0, %1 ], [ %21, %20 ]
  %6 = load i8, ptr %5, align 1, !tbaa !19
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !211
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %24, label %22

12:                                               ; preds = %4
  %13 = sext i8 %6 to i32
  %14 = call ptr @memchr(ptr nonnull dereferenceable(1) @.str.140, i32 %13, i64 89)
  %15 = icmp eq ptr %14, null
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %5, i64 noundef 1)
  br label %20

17:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %18 = zext i8 %6 to i32
  %19 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 4, ptr noundef nonnull @.str.141, i32 noundef %18)
  call fastcc void @put_text(ptr noundef nonnull %2, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %20

20:                                               ; preds = %16, %17
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 1
  br label %4, !llvm.loop !284

22:                                               ; preds = %8
  %23 = call fastcc ptr @take_text(ptr noundef %2)
  br label %24

24:                                               ; preds = %8, %22
  %25 = phi ptr [ %23, %22 ], [ @.str.9, %8 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) unnamed_addr #35 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !211
  %6 = add i64 %2, 1
  %7 = add i64 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !285
  %10 = icmp ugt i64 %7, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !202
  br i1 %10, label %12, label %19

12:                                               ; preds = %3
  %13 = shl i64 %7, 1
  store i64 %13, ptr %8, align 8, !tbaa !285
  %14 = tail call ptr @realloc(ptr noundef %11, i64 noundef %13) #63
  store ptr %14, ptr %0, align 8, !tbaa !202
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = load i64, ptr %4, align 8, !tbaa !211
  br label %19

18:                                               ; preds = %12
  tail call fastcc void @out_of_memory() #60
  unreachable

19:                                               ; preds = %16, %3
  %20 = phi i64 [ %17, %16 ], [ %5, %3 ]
  %21 = phi ptr [ %14, %16 ], [ %11, %3 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 1 %22, ptr noundef align 1 %1, i64 noundef %2, i1 noundef false) #45
  %23 = load i64, ptr %4, align 8, !tbaa !211
  %24 = add i64 %23, %2
  store i64 %24, ptr %4, align 8, !tbaa !211
  %25 = load ptr, ptr %0, align 8, !tbaa !202
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %24
  store i8 0, ptr %26, align 1, !tbaa !19
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_next_request(ptr noundef readonly captures(none) %0) local_unnamed_addr #35 {
  %2 = alloca i32, align 4
  %3 = alloca [16384 x i8], align 16
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = load i32, ptr @job_count, align 4, !tbaa !6
  %7 = icmp sgt i32 %6, -1
  br i1 %7, label %79, label %8

8:                                                ; preds = %1
  store i32 0, ptr @job_count, align 4, !tbaa !6
  %9 = load i64, ptr %0, align 8, !tbaa !76
  %10 = add i64 %9, 1
  %11 = tail call ptr @calloc(i64 noundef %10, i64 noundef 24) #65
  store ptr %11, ptr @jobs, align 8, !tbaa !286
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %16

15:                                               ; preds = %8
  tail call fastcc void @out_of_memory() #60
  unreachable

16:                                               ; preds = %76, %13
  %17 = phi i64 [ %77, %76 ], [ %9, %13 ]
  %18 = phi i64 [ %78, %76 ], [ 0, %13 ]
  %19 = icmp slt i64 %18, %17
  br i1 %19, label %20, label %79

20:                                               ; preds = %16
  %21 = load ptr, ptr %14, align 8, !tbaa !77
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %18
  %23 = load i64, ptr %22, align 8, !tbaa !20
  %24 = inttoptr i64 %23 to ptr
  %25 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.333, i64 noundef 6) #45
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %27, label %76

27:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 6
  %29 = call i64 @strtoll(ptr noundef nonnull %28, ptr noundef nonnull %5, i32 noundef 10)
  %30 = load ptr, ptr %5, align 8, !tbaa !15
  %31 = tail call i64 @strspn(ptr noundef %30, ptr noundef nonnull @.str.18) #45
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
  %47 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %32, ptr noundef nonnull dereferenceable(1) %46) #45
  %48 = icmp eq i32 %47, 0
  br i1 %48, label %49, label %52

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i64, ptr @__const.find_jobs.sizes, i64 %34
  %51 = load i64, ptr %50, align 8, !tbaa !20
  br label %52

52:                                               ; preds = %49, %44
  %53 = phi i64 [ %35, %44 ], [ %51, %49 ]
  %54 = add nuw nsw i64 %34, 1
  br label %33, !llvm.loop !288

55:                                               ; preds = %37
  %56 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %57 = tail call i32 @fflush(ptr noundef %56)
  %58 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %59 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.342, ptr noundef %58) #45
  %60 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %61 = tail call i32 @"\01_fputs"(ptr noundef nonnull %24, ptr noundef %60) #45
  %62 = load ptr, ptr @__stderrp, align 8, !tbaa !17
  %63 = tail call i32 @"\01_fputs"(ptr noundef nonnull @.str.343, ptr noundef %62) #45
  tail call void @_Exit(i32 noundef 1) #62
  unreachable

64:                                               ; preds = %37
  %65 = load ptr, ptr @jobs, align 8, !tbaa !286
  %66 = load i32, ptr @job_count, align 4, !tbaa !6
  %67 = add nsw i32 %66, 1
  store i32 %67, ptr @job_count, align 4, !tbaa !6
  %68 = sext i32 %66 to i64
  %69 = getelementptr inbounds %struct.Job, ptr %65, i64 %68
  %70 = mul nsw i64 %35, %39
  %71 = tail call i64 @time(ptr noundef null) #45
  %72 = add nsw i64 %71, %70
  store ptr %24, ptr %69, align 8, !tbaa !15
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 8
  store i64 %70, ptr %73, align 8, !tbaa !20
  %74 = getelementptr inbounds nuw i8, ptr %69, i64 16
  store i64 %72, ptr %74, align 8, !tbaa !26
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %75 = load i64, ptr %0, align 8, !tbaa !76
  br label %76

76:                                               ; preds = %64, %20
  %77 = phi i64 [ %17, %20 ], [ %75, %64 ]
  %78 = add nuw nsw i64 %18, 1
  br label %16, !llvm.loop !289

79:                                               ; preds = %16, %1
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %81

81:                                               ; preds = %829, %79
  store ptr null, ptr @asking, align 8, !tbaa !290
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
  %98 = load i64, ptr %92, align 8, !tbaa !292
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %100, label %731

100:                                              ; preds = %97
  %101 = load i64, ptr %94, align 16, !tbaa !294
  %102 = icmp eq i64 %101, 0
  br i1 %102, label %731, label %103

103:                                              ; preds = %100
  %104 = load i8, ptr %95, align 8, !tbaa !295, !range !223, !noundef !224
  %105 = trunc nuw i8 %104 to i1
  br i1 %105, label %552, label %106

106:                                              ; preds = %103
  %107 = load ptr, ptr %93, align 8, !tbaa !296
  %108 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %107, ptr noundef nonnull dereferenceable(1) @.str.344) #45
  %109 = icmp eq ptr %108, null
  br i1 %109, label %110, label %117

110:                                              ; preds = %106
  %111 = icmp ugt i64 %101, 65536
  br i1 %111, label %112, label %113

112:                                              ; preds = %110
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 431)
  br label %552

113:                                              ; preds = %110
  %114 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %107) #45
  %115 = icmp eq i64 %114, %101
  br i1 %115, label %552, label %116

116:                                              ; preds = %113
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

117:                                              ; preds = %106
  %118 = getelementptr inbounds nuw i8, ptr %108, i64 4
  %119 = ptrtoint ptr %118 to i64
  %120 = ptrtoint ptr %107 to i64
  %121 = sub i64 %119, %120
  %122 = icmp ugt i64 %121, 65536
  br i1 %122, label %123, label %124

123:                                              ; preds = %117
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 431)
  br label %552

124:                                              ; preds = %117
  %125 = add nsw i64 %121, -2
  %126 = call fastcc ptr @copy_part(ptr noundef nonnull %107, i64 noundef %125)
  %127 = call i64 @strcspn(ptr noundef %126, ptr noundef nonnull @.str.345)
  %128 = icmp eq i64 %127, 0
  br i1 %128, label %133, label %129

129:                                              ; preds = %124
  %130 = getelementptr inbounds nuw i8, ptr %126, i64 %127
  %131 = load i8, ptr %130, align 1, !tbaa !19
  %132 = icmp eq i8 %131, 32
  br i1 %132, label %134, label %133

133:                                              ; preds = %129, %124
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

134:                                              ; preds = %129
  %135 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %136 = call i64 @strcspn(ptr noundef nonnull %135, ptr noundef nonnull @.str.345)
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
  br label %552

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr %140, i64 1
  %146 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.346, i64 noundef 10) #45
  %147 = icmp eq i32 %146, 0
  br i1 %147, label %152, label %148

148:                                              ; preds = %144
  %149 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.347, i64 noundef 10) #45
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %152, label %151

151:                                              ; preds = %148
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

152:                                              ; preds = %148, %144
  %153 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef zeroext true)
  %154 = call fastcc ptr @copy_part(ptr noundef nonnull %126, i64 noundef %127)
  store ptr %154, ptr %153, align 8, !tbaa !297
  %155 = getelementptr inbounds nuw i8, ptr %153, i64 16
  store ptr @.str.9, ptr %155, align 8, !tbaa !300
  %156 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %157 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %156, ptr %157, align 8, !tbaa !301
  %158 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 32
  store ptr %158, ptr %159, align 8, !tbaa !302
  %160 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %161 = getelementptr inbounds nuw i8, ptr %153, i64 40
  store ptr %160, ptr %161, align 8, !tbaa !303
  %162 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %163 = getelementptr inbounds nuw i8, ptr %153, i64 56
  store ptr %162, ptr %163, align 8, !tbaa !304
  %164 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %165 = getelementptr inbounds nuw i8, ptr %153, i64 64
  store ptr %164, ptr %165, align 8, !tbaa !305
  %166 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %167 = getelementptr inbounds nuw i8, ptr %153, i64 72
  store ptr %166, ptr %167, align 8, !tbaa !306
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
  br label %168, !llvm.loop !307

177:                                              ; preds = %171, %168
  %178 = phi i64 [ %169, %171 ], [ %136, %168 ]
  %179 = icmp ult i64 %178, %136
  %180 = call fastcc ptr @copy_part(ptr noundef nonnull %135, i64 noundef %178)
  %181 = getelementptr inbounds nuw i8, ptr %153, i64 8
  store ptr %180, ptr %181, align 8, !tbaa !308
  br i1 %179, label %182, label %190

182:                                              ; preds = %177
  %183 = getelementptr inbounds nuw i8, ptr %135, i64 %178
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 1
  %185 = xor i64 %178, -1
  %186 = add i64 %136, %185
  %187 = load ptr, ptr %159, align 8, !tbaa !302
  %188 = call fastcc zeroext i1 @read_pairs(ptr noundef nonnull %184, i64 noundef %186, ptr noundef %187)
  br i1 %188, label %190, label %189

189:                                              ; preds = %182
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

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
  %199 = call i64 @strcspn(ptr noundef nonnull %193, ptr noundef nonnull @.str.119)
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
  br label %200, !llvm.loop !309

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
  br label %552

219:                                              ; preds = %214
  %220 = call fastcc ptr @copy_part(ptr noundef nonnull %193, i64 noundef %201)
  %221 = call ptr @rt_lower(ptr noundef %220)
  %222 = getelementptr inbounds nuw i8, ptr %210, i64 1
  %223 = xor i64 %201, -1
  %224 = add i64 %199, %223
  %225 = call fastcc ptr @copy_part(ptr noundef nonnull %222, i64 noundef %224)
  %226 = call ptr @rt_trim(ptr noundef %225)
  %227 = call fastcc zeroext i1 @is_token(ptr noundef %221)
  br i1 %227, label %229, label %228

228:                                              ; preds = %219
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

229:                                              ; preds = %219
  %230 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(18) @.str.348) #45
  %231 = icmp eq i32 %230, 0
  br i1 %231, label %232, label %233

232:                                              ; preds = %229
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 501)
  br label %552

233:                                              ; preds = %229
  %234 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(15) @.str.349) #45
  %235 = icmp eq i32 %234, 0
  br i1 %235, label %236, label %251

236:                                              ; preds = %233
  br i1 %195, label %245, label %237

237:                                              ; preds = %236
  %238 = load i8, ptr %226, align 1, !tbaa !19
  %239 = icmp eq i8 %238, 0
  br i1 %239, label %245, label %240

240:                                              ; preds = %237
  %241 = call i64 @strspn(ptr noundef nonnull %226, ptr noundef nonnull @.str.217) #45
  %242 = getelementptr inbounds nuw i8, ptr %226, i64 %241
  %243 = load i8, ptr %242, align 1, !tbaa !19
  %244 = icmp eq i8 %243, 0
  br i1 %244, label %246, label %245

245:                                              ; preds = %240, %237, %236
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

246:                                              ; preds = %240
  %247 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %226) #45
  %248 = icmp ugt i64 %247, 9
  br i1 %248, label %251, label %249

249:                                              ; preds = %246
  %250 = call i64 @strtoull(ptr noundef nonnull captures(none) %226, ptr noundef null, i32 noundef 10)
  br label %251

251:                                              ; preds = %249, %246, %233
  %252 = phi i64 [ %194, %233 ], [ %250, %249 ], [ 10485761, %246 ]
  %253 = phi i1 [ %195, %233 ], [ true, %249 ], [ true, %246 ]
  %254 = load ptr, ptr %161, align 8, !tbaa !303
  %255 = ptrtoint ptr %221 to i64
  %256 = ptrtoint ptr %226 to i64
  %257 = call ptr @rt_map_place(ptr noundef %254, i64 noundef %255)
  store i64 %256, ptr %257, align 8, !tbaa !20
  %258 = getelementptr i8, ptr %211, i64 2
  br label %192, !llvm.loop !310

259:                                              ; preds = %192
  %260 = icmp ugt i64 %194, 10485760
  br i1 %260, label %261, label %262

261:                                              ; preds = %259
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 413)
  br label %552

262:                                              ; preds = %259
  %263 = load i64, ptr %94, align 16, !tbaa !294
  %264 = add nuw nsw i64 %194, %121
  %265 = icmp ult i64 %263, %264
  br i1 %265, label %266, label %279

266:                                              ; preds = %262
  %267 = load ptr, ptr %161, align 8, !tbaa !303
  %268 = call i64 @rt_map_get_or(ptr noundef %267, i64 noundef ptrtoint (ptr @.str.350 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %269 = inttoptr i64 %268 to ptr
  %270 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %269, ptr noundef nonnull dereferenceable(13) @.str.351) #45
  %271 = icmp eq i32 %270, 0
  %272 = icmp eq i64 %263, %121
  %273 = and i1 %272, %271
  br i1 %273, label %274, label %552

274:                                              ; preds = %266
  %275 = load i64, ptr %92, align 8, !tbaa !292
  %276 = icmp eq i64 %275, 0
  br i1 %276, label %277, label %555

277:                                              ; preds = %274
  %278 = getelementptr inbounds nuw i8, ptr %91, i64 32
  call fastcc void @put_text(ptr noundef nonnull %278, ptr noundef nonnull @.str.352)
  br label %552

279:                                              ; preds = %262, %284
  %280 = phi i64 [ %292, %284 ], [ 0, %262 ]
  %281 = load i32, ptr @upload_count, align 4, !tbaa !6
  %282 = sext i32 %281 to i64
  %283 = icmp slt i64 %280, %282
  br i1 %283, label %284, label %293

284:                                              ; preds = %279
  %285 = load ptr, ptr @upload_files, align 8, !tbaa !157
  %286 = getelementptr inbounds nuw ptr, ptr %285, i64 %280
  %287 = load ptr, ptr %286, align 8, !tbaa !15
  %288 = call i64 @rt_delete_file(ptr noundef %287)
  %289 = load ptr, ptr @upload_files, align 8, !tbaa !157
  %290 = getelementptr inbounds nuw ptr, ptr %289, i64 %280
  %291 = load ptr, ptr %290, align 8, !tbaa !15
  call void @free(ptr noundef %291)
  %292 = add nuw nsw i64 %280, 1
  br label %279, !llvm.loop !311

293:                                              ; preds = %279
  store i32 0, ptr @upload_count, align 4, !tbaa !6
  %294 = load ptr, ptr %161, align 8, !tbaa !303
  %295 = call i64 @rt_map_get_or(ptr noundef %294, i64 noundef ptrtoint (ptr @.str.353 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %296 = inttoptr i64 %295 to ptr
  %297 = load ptr, ptr %163, align 8, !tbaa !304
  br label %298

298:                                              ; preds = %349, %293
  %299 = phi ptr [ %296, %293 ], [ %350, %349 ]
  %300 = load i8, ptr %299, align 1, !tbaa !19
  %301 = icmp eq i8 %300, 0
  br i1 %301, label %351, label %302

302:                                              ; preds = %298
  %303 = call i64 @strspn(ptr noundef nonnull %299, ptr noundef nonnull @.str.364) #45
  %304 = getelementptr inbounds nuw i8, ptr %299, i64 %303
  %305 = call i64 @strcspn(ptr noundef nonnull %304, ptr noundef nonnull @.str.365)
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
  br label %306, !llvm.loop !312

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
  %324 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %323) #45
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
  %340 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %339) #45
  %341 = call fastcc ptr @decoded(ptr noundef nonnull %339, i64 noundef %340, i1 noundef zeroext false)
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
  br label %298, !llvm.loop !313

351:                                              ; preds = %298
  %352 = load ptr, ptr @tls_context, align 8, !tbaa !190
  %353 = icmp eq ptr %352, null
  %354 = load ptr, ptr %161, align 8, !tbaa !303
  br i1 %353, label %355, label %363

355:                                              ; preds = %351
  %356 = call i64 @rt_map_get_or(ptr noundef %354, i64 noundef ptrtoint (ptr @.str.354 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %357 = inttoptr i64 %356 to ptr
  %358 = call ptr @rt_lower(ptr noundef %357)
  %359 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %358, ptr noundef nonnull dereferenceable(6) @.str.135) #45
  %360 = icmp eq i32 %359, 0
  %361 = zext i1 %360 to i8
  %362 = load ptr, ptr %161, align 8, !tbaa !303
  br label %363

363:                                              ; preds = %355, %351
  %364 = phi ptr [ %354, %351 ], [ %362, %355 ]
  %365 = phi i8 [ 1, %351 ], [ %361, %355 ]
  store i8 %365, ptr @through_https, align 1, !tbaa !30
  %366 = call i64 @rt_map_get_or(ptr noundef %364, i64 noundef ptrtoint (ptr @.str.356 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %367 = inttoptr i64 %366 to ptr
  %368 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @wished_tag, i64 noundef 128, ptr noundef nonnull @.str.355, ptr noundef %367)
  %369 = load ptr, ptr %161, align 8, !tbaa !303
  %370 = call i64 @rt_map_get_or(ptr noundef %369, i64 noundef ptrtoint (ptr @.str.357 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %371 = inttoptr i64 %370 to ptr
  %372 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asking_origin, i64 noundef 256, ptr noundef nonnull @.str.355, ptr noundef %371)
  %373 = load ptr, ptr %153, align 8, !tbaa !297
  %374 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_method, i64 noundef 16, ptr noundef nonnull @.str.355, ptr noundef %373)
  %375 = load ptr, ptr %181, align 8, !tbaa !308
  %376 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_path, i64 noundef 200, ptr noundef nonnull @.str.355, ptr noundef %375)
  %377 = call fastcc i64 @milliseconds()
  store i64 %377, ptr @asked_at, align 8, !tbaa !20
  %378 = load ptr, ptr %161, align 8, !tbaa !303
  %379 = call i64 @rt_map_get_or(ptr noundef %378, i64 noundef ptrtoint (ptr @.str.87 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %380 = inttoptr i64 %379 to ptr
  %381 = call ptr @rt_lower(ptr noundef %380)
  store ptr @.str.9, ptr %155, align 8, !tbaa !300
  %382 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(20) @.str.358, i64 noundef 19) #45
  %383 = icmp eq i32 %382, 0
  br i1 %383, label %384, label %521

384:                                              ; preds = %363
  %385 = call fastcc ptr @header_part(ptr noundef %380, ptr noundef nonnull @.str.359)
  %386 = icmp eq ptr %385, null
  br i1 %386, label %520, label %387

387:                                              ; preds = %384
  %388 = load i8, ptr %385, align 1, !tbaa !19
  %389 = icmp eq i8 %388, 0
  br i1 %389, label %520, label %390

390:                                              ; preds = %387
  %391 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %392 = call ptr @rt_join(ptr noundef nonnull @.str.366, ptr noundef nonnull readonly %385)
  %393 = call ptr @rt_join(ptr noundef nonnull @.str.367, ptr noundef nonnull readonly %385)
  %394 = call fastcc ptr @find_bytes(ptr noundef nonnull %391, i64 noundef range(i64 0, 10485761) %194, ptr noundef %392)
  %395 = icmp eq ptr %394, null
  br i1 %395, label %520, label %396

396:                                              ; preds = %390
  %397 = getelementptr inbounds nuw i8, ptr %391, i64 %194
  %398 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %392) #45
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
  %407 = call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.366, i64 noundef 2)
  %408 = icmp eq i32 %407, 0
  br i1 %408, label %543, label %409

409:                                              ; preds = %406
  %410 = call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.119, i64 noundef 2)
  %411 = icmp eq i32 %410, 0
  br i1 %411, label %412, label %520

412:                                              ; preds = %409
  %413 = getelementptr inbounds nuw i8, ptr %402, i64 2
  %414 = ptrtoint ptr %413 to i64
  %415 = sub i64 %400, %414
  %416 = call fastcc ptr @find_bytes(ptr noundef nonnull %413, i64 noundef %415, ptr noundef nonnull @.str.344)
  %417 = icmp eq ptr %416, null
  br i1 %417, label %520, label %418

418:                                              ; preds = %412
  %419 = ptrtoint ptr %416 to i64
  %420 = sub i64 %419, %414
  %421 = call fastcc ptr @copy_part(ptr noundef nonnull %413, i64 noundef %420)
  %422 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %421) #45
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
  %432 = phi ptr [ %469, %468 ], [ @.str.361, %424 ]
  %433 = phi ptr [ %470, %468 ], [ @.str.9, %424 ]
  %434 = load i8, ptr %431, align 1, !tbaa !19
  %435 = icmp eq i8 %434, 0
  br i1 %435, label %436, label %442

436:                                              ; preds = %430
  %437 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.369)
  %438 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.370)
  %439 = ptrtoint ptr %428 to i64
  %440 = sub i64 %439, %426
  %441 = icmp eq ptr %437, null
  br i1 %441, label %520, label %474

442:                                              ; preds = %430
  %443 = call i64 @strcspn(ptr noundef nonnull %431, ptr noundef nonnull @.str.119)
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
  br label %444, !llvm.loop !314

453:                                              ; preds = %447
  %454 = getelementptr inbounds nuw i8, ptr %431, i64 %445
  %455 = call fastcc ptr @copy_part(ptr noundef nonnull %431, i64 noundef %445)
  %456 = call ptr @rt_lower(ptr noundef %455)
  %457 = getelementptr inbounds nuw i8, ptr %454, i64 1
  %458 = xor i64 %445, -1
  %459 = add i64 %443, %458
  %460 = call fastcc ptr @copy_part(ptr noundef nonnull %457, i64 noundef %459)
  %461 = call ptr @rt_trim(ptr noundef %460)
  %462 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(20) @.str.368) #45
  %463 = icmp eq i32 %462, 0
  br i1 %463, label %468, label %464

464:                                              ; preds = %453
  %465 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(13) @.str.87) #45
  %466 = icmp eq i32 %465, 0
  %467 = select i1 %466, ptr %461, ptr %432
  br label %468

468:                                              ; preds = %444, %464, %453
  %469 = phi ptr [ %467, %464 ], [ %432, %453 ], [ %432, %444 ]
  %470 = phi ptr [ %433, %464 ], [ %461, %453 ], [ %433, %444 ]
  %471 = getelementptr inbounds nuw i8, ptr %431, i64 %443
  %472 = call i64 @strspn(ptr noundef nonnull %471, ptr noundef nonnull @.str.119) #45
  %473 = getelementptr inbounds nuw i8, ptr %471, i64 %472
  br label %430, !llvm.loop !315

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
  br label %476, !llvm.loop !316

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
  %506 = load ptr, ptr %167, align 8, !tbaa !306
  %507 = ptrtoint ptr %503 to i64
  call void @rt_list_add(ptr noundef %506, i64 noundef %507)
  br label %517

508:                                              ; preds = %474
  %509 = call fastcc ptr @copy_part(ptr noundef nonnull %425, i64 noundef %440)
  %510 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %509) #45
  %511 = icmp eq i64 %510, %440
  br i1 %511, label %512, label %520

512:                                              ; preds = %508
  %513 = load ptr, ptr %165, align 8, !tbaa !305
  %514 = ptrtoint ptr %437 to i64
  %515 = ptrtoint ptr %509 to i64
  %516 = call ptr @rt_map_place(ptr noundef %513, i64 noundef %514)
  store i64 %515, ptr %516, align 8, !tbaa !20
  br label %517

517:                                              ; preds = %512, %505, %495
  %518 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %393) #45
  %519 = getelementptr inbounds nuw i8, ptr %428, i64 %518
  br label %401

520:                                              ; preds = %390, %387, %384, %508, %501, %436, %424, %418, %412, %409, %401
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

521:                                              ; preds = %363
  %522 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %523 = call fastcc ptr @copy_part(ptr noundef nonnull %522, i64 noundef %194)
  %524 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %523) #45
  %525 = icmp eq i64 %524, %194
  br i1 %525, label %526, label %533

526:                                              ; preds = %521
  store ptr %523, ptr %155, align 8, !tbaa !300
  %527 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(34) @.str.360, i64 noundef 33) #45
  %528 = icmp eq i32 %527, 0
  br i1 %528, label %529, label %543

529:                                              ; preds = %526
  %530 = load ptr, ptr %165, align 8, !tbaa !305
  %531 = call fastcc zeroext i1 @read_pairs(ptr noundef nonnull %523, i64 noundef %194, ptr noundef %530)
  br i1 %531, label %543, label %532

532:                                              ; preds = %529
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

533:                                              ; preds = %521
  %534 = load i8, ptr %380, align 1, !tbaa !19
  %535 = icmp eq i8 %534, 0
  %536 = select i1 %535, ptr @.str.361, ptr %380
  %537 = call fastcc ptr @keep_upload(ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.9, ptr noundef nonnull %536, ptr noundef nonnull %522, i64 noundef %194)
  %538 = icmp eq ptr %537, null
  br i1 %538, label %539, label %540

539:                                              ; preds = %533
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 500)
  br label %552

540:                                              ; preds = %533
  %541 = load ptr, ptr %167, align 8, !tbaa !306
  %542 = ptrtoint ptr %537 to i64
  call void @rt_list_add(ptr noundef %541, i64 noundef %542)
  br label %543

543:                                              ; preds = %406, %540, %529, %526
  %544 = load ptr, ptr %161, align 8, !tbaa !303
  %545 = call i64 @rt_map_get_or(ptr noundef %544, i64 noundef ptrtoint (ptr @.str.362 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %546 = inttoptr i64 %545 to ptr
  %547 = call ptr @rt_lower(ptr noundef %546)
  br i1 %147, label %556, label %548

548:                                              ; preds = %543
  %549 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %547, ptr noundef nonnull dereferenceable(1) @.str.363) #45
  %550 = icmp ne ptr %549, null
  %551 = zext i1 %550 to i8
  br label %556

552:                                              ; preds = %103, %116, %112, %113, %123, %133, %143, %151, %189, %261, %539, %266, %277, %532, %520, %218, %245, %232, %228
  %553 = load i64, ptr %92, align 8, !tbaa !292
  %554 = icmp eq i64 %553, 0
  br i1 %554, label %731, label %555

555:                                              ; preds = %274, %552
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %731

556:                                              ; preds = %548, %543
  %557 = phi i8 [ 1, %543 ], [ %551, %548 ]
  store i8 %557, ptr %95, align 8, !tbaa !295
  %558 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %559 = getelementptr inbounds nuw i8, ptr %558, i64 %194
  %560 = load i64, ptr %94, align 16, !tbaa !294
  %561 = sub i64 %560, %264
  %562 = add i64 %561, 1
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 1 %107, ptr noundef nonnull align 1 %559, i64 noundef %562, i1 noundef false) #45
  %563 = load i64, ptr %94, align 16, !tbaa !294
  %564 = sub i64 %563, %264
  store i64 %564, ptr %94, align 16, !tbaa !294
  store ptr %91, ptr @asking, align 8, !tbaa !290
  %565 = load ptr, ptr %153, align 8, !tbaa !297
  %566 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(5) @.str.109) #45
  %567 = icmp eq i32 %566, 0
  %568 = zext i1 %567 to i8
  store i8 %568, ptr @asking_head, align 1, !tbaa !30
  store i32 %96, ptr @next_turn, align 4, !tbaa !6
  %569 = load ptr, ptr %161, align 8, !tbaa !303
  %570 = call i64 @rt_map_get_or(ptr noundef %569, i64 noundef ptrtoint (ptr @.str.142 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %571 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(8) @.str.143) #45
  %572 = icmp eq i32 %571, 0
  br i1 %572, label %574, label %573

573:                                              ; preds = %578, %574, %556
  br label %596

574:                                              ; preds = %556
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
  %583 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.144 to i64))
  store i64 ptrtoint (ptr @.str.145 to i64), ptr %583, align 8, !tbaa !20
  %584 = load ptr, ptr %161, align 8, !tbaa !303
  %585 = call i64 @rt_map_get_or(ptr noundef %584, i64 noundef ptrtoint (ptr @.str.146 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %586 = inttoptr i64 %585 to ptr
  %587 = load i8, ptr %586, align 1, !tbaa !19
  %588 = icmp eq i8 %587, 0
  br i1 %588, label %594, label %589

589:                                              ; preds = %581
  %590 = call ptr @strpbrk(ptr noundef nonnull %586, ptr noundef nonnull @.str.119) #45
  %591 = icmp eq ptr %590, null
  br i1 %591, label %592, label %594

592:                                              ; preds = %589
  %593 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.147 to i64))
  store i64 %585, ptr %593, align 8, !tbaa !20
  br label %594

594:                                              ; preds = %592, %589, %581
  %595 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.148 to i64))
  store i64 ptrtoint (ptr @.str.149 to i64), ptr %595, align 8, !tbaa !20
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
  %603 = load i64, ptr %0, align 8, !tbaa !76
  %604 = icmp slt i64 %601, %603
  br i1 %604, label %605, label %725

605:                                              ; preds = %600
  %606 = load ptr, ptr %80, align 8, !tbaa !77
  %607 = getelementptr inbounds nuw i64, ptr %606, i64 %601
  %608 = load i64, ptr %607, align 8, !tbaa !20
  %609 = inttoptr i64 %608 to ptr
  %610 = call i64 @strcspn(ptr noundef %609, ptr noundef nonnull @.str.18)
  %611 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.385) #45
  %612 = icmp eq ptr %611, null
  br i1 %612, label %613, label %617

613:                                              ; preds = %605
  %614 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.386) #45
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
  %625 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(7) @.str.333, i64 noundef 6) #45
  %626 = icmp eq i32 %625, 0
  br i1 %626, label %721, label %627

627:                                              ; preds = %624
  %628 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %629 = load ptr, ptr %181, align 8, !tbaa !308
  br label %630

630:                                              ; preds = %675, %627
  %631 = phi ptr [ %629, %627 ], [ %683, %675 ]
  %632 = phi ptr [ %621, %627 ], [ %676, %675 ]
  %633 = getelementptr inbounds nuw i8, ptr %632, i64 1
  %634 = call i64 @strcspn(ptr noundef nonnull %633, ptr noundef nonnull @.str.387)
  %635 = call i64 @strcspn(ptr noundef %631, ptr noundef nonnull @.str.387)
  %636 = call fastcc ptr @decoded(ptr noundef %631, i64 noundef %635, i1 noundef zeroext false)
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
  %647 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %631) #45
  %648 = call fastcc ptr @decoded(ptr noundef nonnull %631, i64 noundef %647, i1 noundef zeroext false)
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
  %670 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %636) #45
  %671 = icmp eq i64 %670, %634
  br i1 %671, label %672, label %721

672:                                              ; preds = %669
  %673 = call i32 @strncmp(ptr noundef nonnull %636, ptr noundef nonnull %633, i64 noundef %634) #45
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
  %687 = load i8, ptr @asking_head, align 1, !tbaa !30, !range !223, !noundef !224
  %688 = trunc nuw i8 %687 to i1
  br i1 %688, label %691, label %689

689:                                              ; preds = %686
  %690 = load ptr, ptr %153, align 8, !tbaa !297
  br label %691

691:                                              ; preds = %689, %686
  %692 = phi ptr [ %690, %689 ], [ @.str.86, %686 ]
  %693 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %692) #45
  %694 = icmp eq i64 %693, %610
  br i1 %694, label %695, label %721

695:                                              ; preds = %691
  %696 = call i32 @strncmp(ptr noundef nonnull %692, ptr noundef nonnull %609, i64 noundef %610) #45
  %697 = icmp eq i32 %696, 0
  br i1 %697, label %698, label %721

698:                                              ; preds = %695
  %699 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %628, ptr %699, align 8, !tbaa !301
  %700 = call i64 @rt_map_find(ptr noundef %628, i64 noundef ptrtoint (ptr @.str.46 to i64))
  %701 = icmp sgt i64 %700, -1
  br i1 %701, label %702, label %724

702:                                              ; preds = %698
  %703 = getelementptr inbounds nuw i8, ptr %628, i64 24
  %704 = load ptr, ptr %703, align 8, !tbaa !111
  %705 = getelementptr inbounds nuw %struct.Entry, ptr %704, i64 %700
  %706 = getelementptr inbounds nuw i8, ptr %705, i64 8
  %707 = load i64, ptr %706, align 8, !tbaa !122
  %708 = inttoptr i64 %707 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %709 = call i64 @strtoll(ptr noundef %708, ptr noundef nonnull %4, i32 noundef 10)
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
  store i64 %719, ptr %720, align 8, !tbaa !317
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %724

721:                                              ; preds = %672, %669, %660, %630, %695, %691, %684, %650, %646, %624, %620, %617
  %722 = phi i32 [ %602, %617 ], [ 405, %695 ], [ 405, %691 ], [ %602, %684 ], [ %602, %620 ], [ %602, %624 ], [ %602, %646 ], [ %602, %650 ], [ %602, %630 ], [ %602, %660 ], [ %602, %669 ], [ %602, %672 ]
  %723 = add nuw nsw i64 %601, 1
  br label %600, !llvm.loop !318

724:                                              ; preds = %698, %718
  store ptr %609, ptr @route, align 8, !tbaa !15
  br label %967

725:                                              ; preds = %600
  %726 = add nuw nsw i32 %597, 1
  br label %596, !llvm.loop !319

727:                                              ; preds = %596
  %728 = zext nneg i32 %598 to i64
  %729 = call fastcc ptr @reason(i64 noundef %728)
  call fastcc void @answer(ptr noundef nonnull %91, i64 noundef %728, ptr noundef nonnull %729, ptr noundef null)
  br label %730

730:                                              ; preds = %594, %727
  store ptr null, ptr @asking, align 8, !tbaa !290
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %97

731:                                              ; preds = %100, %97, %552, %555
  %732 = add nuw nsw i32 %83, 1
  br label %82, !llvm.loop !320

733:                                              ; preds = %82
  %734 = call i64 @time(ptr noundef null) #45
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
  %745 = load i64, ptr %744, align 8, !tbaa !321
  %746 = icmp slt i64 %734, %745
  %747 = add nuw nsw i64 %740, 1
  br i1 %746, label %739, label %748, !llvm.loop !323

748:                                              ; preds = %742
  %749 = getelementptr inbounds nuw i8, ptr %743, i64 16
  %750 = getelementptr inbounds nuw i8, ptr %743, i64 8
  %751 = load i64, ptr %750, align 8, !tbaa !324
  %752 = add nsw i64 %751, %734
  store i64 %752, ptr %749, align 8, !tbaa !321
  %753 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef zeroext true)
  %754 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %755 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %756 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %757 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %758 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %759 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  store ptr @.str.409, ptr %753, align 8, !tbaa !15
  %760 = getelementptr inbounds nuw i8, ptr %753, i64 8
  store ptr @.str.9, ptr %760, align 8, !tbaa !15
  %761 = getelementptr inbounds nuw i8, ptr %753, i64 16
  store ptr @.str.9, ptr %761, align 8, !tbaa !15
  %762 = getelementptr inbounds nuw i8, ptr %753, i64 24
  store ptr %754, ptr %762, align 8, !tbaa !325
  %763 = getelementptr inbounds nuw i8, ptr %753, i64 32
  store ptr %755, ptr %763, align 8, !tbaa !325
  %764 = getelementptr inbounds nuw i8, ptr %753, i64 40
  store ptr %756, ptr %764, align 8, !tbaa !325
  %765 = getelementptr inbounds nuw i8, ptr %753, i64 48
  store i64 0, ptr %765, align 8, !tbaa !20
  %766 = getelementptr inbounds nuw i8, ptr %753, i64 56
  store ptr %757, ptr %766, align 8, !tbaa !325
  %767 = getelementptr inbounds nuw i8, ptr %753, i64 64
  store ptr %758, ptr %767, align 8, !tbaa !325
  %768 = getelementptr inbounds nuw i8, ptr %753, i64 72
  store ptr %759, ptr %768, align 8, !tbaa !326
  %769 = load ptr, ptr @jobs, align 8, !tbaa !286
  %770 = getelementptr inbounds nuw %struct.Job, ptr %769, i64 %740
  %771 = load ptr, ptr %770, align 8, !tbaa !327
  store ptr %771, ptr @route, align 8, !tbaa !15
  store ptr null, ptr @asking, align 8, !tbaa !290
  %772 = call fastcc i64 @milliseconds()
  store i64 %772, ptr @asked_at, align 8, !tbaa !20
  br label %967

773:                                              ; preds = %739
  %774 = call i64 @time(ptr noundef null) #45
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
  store i32 %786, ptr @rt_next_request.waiting, align 16, !tbaa !328
  %787 = icmp slt i32 %778, 1000
  %788 = zext i1 %787 to i16
  store i16 %788, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 4), align 4, !tbaa !330
  %789 = call i32 @llvm.smax.i32(i32 %778, i32 0)
  %790 = zext nneg i32 %789 to i64
  br label %822

791:                                              ; preds = %780
  %792 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %782
  %793 = getelementptr inbounds nuw i8, ptr %792, i64 72
  %794 = load i8, ptr %793, align 8, !tbaa !295, !range !223, !noundef !224
  %795 = trunc nuw i8 %794 to i1
  br i1 %795, label %796, label %800

796:                                              ; preds = %791
  %797 = getelementptr inbounds nuw i8, ptr %792, i64 40
  %798 = load i64, ptr %797, align 8, !tbaa !292
  %799 = icmp eq i64 %798, 0
  br i1 %799, label %805, label %800

800:                                              ; preds = %796, %791
  %801 = getelementptr inbounds nuw i8, ptr %792, i64 64
  %802 = load i64, ptr %801, align 16, !tbaa !331
  %803 = sub nsw i64 %774, %802
  %804 = icmp sgt i64 %803, 30
  br i1 %804, label %805, label %780, !llvm.loop !332

805:                                              ; preds = %800, %796
  %806 = getelementptr inbounds nuw i8, ptr %792, i64 80
  %807 = load ptr, ptr %806, align 16, !tbaa !333
  %808 = icmp eq ptr %807, null
  br i1 %808, label %811, label %809

809:                                              ; preds = %805
  %810 = load ptr, ptr @tls_SSL_free, align 8, !tbaa !190
  call void %810(ptr noundef nonnull %807) #45
  br label %811

811:                                              ; preds = %805, %809
  %812 = load i32, ptr %792, align 16, !tbaa !334
  %813 = call i32 @"\01_close"(i32 noundef %812) #45
  %814 = getelementptr inbounds nuw i8, ptr %792, i64 8
  %815 = load ptr, ptr %814, align 8, !tbaa !296
  call void @free(ptr noundef %815)
  %816 = getelementptr inbounds nuw i8, ptr %792, i64 32
  %817 = load ptr, ptr %816, align 16, !tbaa !335
  call void @free(ptr noundef %817)
  %818 = load i32, ptr @connection_count, align 4, !tbaa !6
  %819 = add nsw i32 %818, -1
  store i32 %819, ptr @connection_count, align 4, !tbaa !6
  %820 = sext i32 %819 to i64
  %821 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %820
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %792, ptr noundef nonnull align 16 dereferenceable(96) %821, i64 96, i1 false), !tbaa.struct !336
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %821, i8 0, i64 96, i1 false)
  br label %777, !llvm.loop !332

822:                                              ; preds = %843, %785
  %823 = phi i64 [ %833, %843 ], [ 0, %785 ]
  %824 = icmp eq i64 %823, %790
  br i1 %824, label %825, label %830

825:                                              ; preds = %822
  %826 = add nsw i32 %778, 1
  %827 = call i32 @"\01_poll"(ptr noundef nonnull @rt_next_request.waiting, i32 noundef %826, i32 noundef 1000) #45
  %828 = icmp slt i32 %827, 1
  br i1 %828, label %829, label %846

829:                                              ; preds = %928, %964, %825, %849
  br label %81

830:                                              ; preds = %822
  %831 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %823
  %832 = load i32, ptr %831, align 16, !tbaa !334
  %833 = add nuw nsw i64 %823, 1
  %834 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %833
  store i32 %832, ptr %834, align 8, !tbaa !328
  %835 = getelementptr inbounds nuw i8, ptr %831, i64 40
  %836 = load i64, ptr %835, align 8, !tbaa !292
  %837 = icmp eq i64 %836, 0
  br i1 %837, label %838, label %843

838:                                              ; preds = %830
  %839 = getelementptr inbounds nuw i8, ptr %831, i64 89
  %840 = load i8, ptr %839, align 1, !tbaa !337, !range !223, !noundef !224
  %841 = trunc nuw i8 %840 to i1
  %842 = select i1 %841, i16 4, i16 1
  br label %843

843:                                              ; preds = %838, %830
  %844 = phi i16 [ 4, %830 ], [ %842, %838 ]
  %845 = getelementptr inbounds nuw i8, ptr %834, i64 4
  store i16 %844, ptr %845, align 4, !tbaa !330
  br label %822, !llvm.loop !338

846:                                              ; preds = %825, %867
  %847 = phi i64 [ %856, %867 ], [ 0, %825 ]
  %848 = icmp eq i64 %847, %790
  br i1 %848, label %849, label %855

849:                                              ; preds = %846
  %850 = load i16, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 6), align 2, !tbaa !339
  %851 = icmp ne i16 %850, 0
  %852 = load i32, ptr @connection_count, align 4
  %853 = icmp slt i32 %852, 1000
  %854 = select i1 %851, i1 %853, i1 false
  br i1 %854, label %928, label %829

855:                                              ; preds = %846
  %856 = add nuw nsw i64 %847, 1
  %857 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %856
  %858 = getelementptr inbounds nuw i8, ptr %857, i64 6
  %859 = load i16, ptr %858, align 2, !tbaa !339
  %860 = icmp eq i16 %859, 0
  br i1 %860, label %867, label %861

861:                                              ; preds = %855
  %862 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %847
  %863 = getelementptr inbounds nuw i8, ptr %862, i64 40
  %864 = load i64, ptr %863, align 8, !tbaa !292
  %865 = icmp eq i64 %864, 0
  br i1 %865, label %868, label %866

866:                                              ; preds = %861
  call fastcc void @send_out(ptr noundef nonnull %862)
  br label %867

867:                                              ; preds = %866, %927, %855
  br label %846, !llvm.loop !340

868:                                              ; preds = %861
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %869 = getelementptr inbounds nuw i8, ptr %862, i64 80
  %870 = load ptr, ptr %869, align 16, !tbaa !333
  %871 = icmp eq ptr %870, null
  br i1 %871, label %872, label %876

872:                                              ; preds = %868
  %873 = getelementptr inbounds nuw i8, ptr %862, i64 8
  %874 = getelementptr inbounds nuw i8, ptr %862, i64 16
  %875 = getelementptr inbounds nuw i8, ptr %862, i64 64
  br label %909

876:                                              ; preds = %868
  %877 = getelementptr inbounds nuw i8, ptr %862, i64 88
  %878 = load i8, ptr %877, align 8, !tbaa !341, !range !223, !noundef !224
  %879 = trunc nuw i8 %878 to i1
  br i1 %879, label %880, label %890

880:                                              ; preds = %876
  %881 = load ptr, ptr @tls_SSL_do_handshake, align 8, !tbaa !190
  %882 = call i32 %881(ptr noundef nonnull %870) #45
  %883 = icmp eq i32 %882, 1
  br i1 %883, label %888, label %884

884:                                              ; preds = %880
  %885 = call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %862, i32 noundef %882)
  br i1 %885, label %927, label %886

886:                                              ; preds = %884
  %887 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %887, align 8, !tbaa !295
  br label %927

888:                                              ; preds = %880
  %889 = getelementptr inbounds nuw i8, ptr %862, i64 89
  store i8 0, ptr %889, align 1, !tbaa !337
  store i8 0, ptr %877, align 8, !tbaa !341
  br label %890

890:                                              ; preds = %888, %876
  %891 = getelementptr inbounds nuw i8, ptr %862, i64 8
  %892 = getelementptr inbounds nuw i8, ptr %862, i64 16
  %893 = getelementptr inbounds nuw i8, ptr %862, i64 64
  br label %894

894:                                              ; preds = %906, %890
  %895 = load i64, ptr %892, align 16, !tbaa !294
  %896 = icmp ult i64 %895, 10551297
  br i1 %896, label %897, label %927

897:                                              ; preds = %894
  %898 = load ptr, ptr @tls_SSL_read, align 8, !tbaa !190
  %899 = load ptr, ptr %869, align 16, !tbaa !333
  %900 = call i32 %898(ptr noundef %899, ptr noundef nonnull %3, i32 noundef 16384) #45
  %901 = icmp sgt i32 %900, 0
  br i1 %901, label %906, label %902

902:                                              ; preds = %897
  %903 = call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %862, i32 noundef %900)
  br i1 %903, label %927, label %904

904:                                              ; preds = %902
  %905 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %905, align 8, !tbaa !295
  store i64 0, ptr %892, align 16, !tbaa !294
  br label %927

906:                                              ; preds = %897
  %907 = zext nneg i32 %900 to i64
  call fastcc void @put(ptr noundef nonnull %891, ptr noundef nonnull %3, i64 noundef %907)
  %908 = call i64 @time(ptr noundef null) #45
  store i64 %908, ptr %893, align 16, !tbaa !331
  br label %894, !llvm.loop !342

909:                                              ; preds = %917, %872
  %910 = load i64, ptr %874, align 16, !tbaa !294
  %911 = icmp ult i64 %910, 10551297
  br i1 %911, label %912, label %927

912:                                              ; preds = %909
  %913 = load i32, ptr %862, align 16, !tbaa !334
  %914 = call i64 @"\01_recv"(i32 noundef %913, ptr noundef nonnull %3, i64 noundef 16384, i32 noundef 0) #45
  %915 = trunc i64 %914 to i32
  %916 = icmp sgt i32 %915, 0
  br i1 %916, label %917, label %921

917:                                              ; preds = %912
  %918 = and i64 %914, 2147483647
  call fastcc void @put(ptr noundef nonnull %873, ptr noundef nonnull %3, i64 noundef %918)
  %919 = call i64 @time(ptr noundef null) #45
  store i64 %919, ptr %875, align 16, !tbaa !331
  %920 = icmp samesign ugt i32 %915, 16383
  br i1 %920, label %909, label %927, !llvm.loop !343

921:                                              ; preds = %912
  %922 = icmp eq i32 %915, 0
  br i1 %922, label %925, label %923

923:                                              ; preds = %921
  %924 = call fastcc zeroext i1 @would_wait()
  br i1 %924, label %927, label %925

925:                                              ; preds = %923, %921
  %926 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %926, align 8, !tbaa !295
  store i64 0, ptr %874, align 16, !tbaa !294
  br label %927

927:                                              ; preds = %894, %909, %917, %884, %886, %902, %904, %923, %925
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %867

928:                                              ; preds = %849, %964
  %929 = load i32, ptr @listener, align 4, !tbaa !6
  %930 = call i32 @"\01_accept"(i32 noundef %929, ptr noundef null, ptr noundef null) #45
  %931 = icmp eq i32 %930, -1
  br i1 %931, label %829, label %932

932:                                              ; preds = %928
  call fastcc void @never_wait(i32 noundef %930)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  store i32 1, ptr %2, align 4, !tbaa !6
  %933 = call i32 @setsockopt(i32 noundef %930, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4) #45
  %934 = call i32 @setsockopt(i32 noundef %930, i32 noundef 65535, i32 noundef 4130, ptr noundef nonnull %2, i32 noundef 4) #45
  %935 = call i32 (i32, i32, ...) @"\01_fcntl"(i32 noundef %930, i32 noundef 2, i32 noundef 1) #45
  %936 = load i32, ptr @connection_count, align 4, !tbaa !6
  %937 = sext i32 %936 to i64
  %938 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %937
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %938, i8 0, i64 96, i1 false)
  store i32 %930, ptr %938, align 16, !tbaa !334
  %939 = load ptr, ptr @tls_context, align 8, !tbaa !190
  %940 = icmp eq ptr %939, null
  br i1 %940, label %957, label %941

941:                                              ; preds = %932
  %942 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !190
  %943 = call ptr %942(ptr noundef nonnull %939) #45
  %944 = icmp eq ptr %943, null
  br i1 %944, label %945, label %948

945:                                              ; preds = %941
  %946 = call i32 @"\01_close"(i32 noundef %930) #45
  %947 = load i32, ptr @connection_count, align 4
  br label %964

948:                                              ; preds = %941
  %949 = load ptr, ptr @tls_SSL_set_fd, align 8, !tbaa !190
  %950 = call i32 %949(ptr noundef nonnull %943, i32 noundef %930) #45
  %951 = load ptr, ptr @tls_SSL_set_accept_state, align 8, !tbaa !190
  call void %951(ptr noundef nonnull %943) #45
  %952 = load i32, ptr @connection_count, align 4, !tbaa !6
  %953 = sext i32 %952 to i64
  %954 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %953
  %955 = getelementptr inbounds nuw i8, ptr %954, i64 80
  store ptr %943, ptr %955, align 16, !tbaa !333
  %956 = getelementptr inbounds nuw i8, ptr %954, i64 88
  store i8 1, ptr %956, align 8, !tbaa !341
  br label %957

957:                                              ; preds = %948, %932
  %958 = call i64 @time(ptr noundef null) #45
  %959 = load i32, ptr @connection_count, align 4, !tbaa !6
  %960 = add nsw i32 %959, 1
  store i32 %960, ptr @connection_count, align 4, !tbaa !6
  %961 = sext i32 %959 to i64
  %962 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %961
  %963 = getelementptr inbounds nuw i8, ptr %962, i64 64
  store i64 %958, ptr %963, align 16, !tbaa !331
  br label %964

964:                                              ; preds = %957, %945
  %965 = phi i32 [ %960, %957 ], [ %947, %945 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %966 = icmp slt i32 %965, 1000
  br i1 %966, label %928, label %829

967:                                              ; preds = %724, %748
  %968 = phi ptr [ %753, %748 ], [ %153, %724 ]
  ret ptr %968
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @send_out(ptr noundef captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %7

7:                                                ; preds = %40, %1
  %8 = load i64, ptr %2, align 8, !tbaa !344
  %9 = load i64, ptr %4, align 8, !tbaa !292
  %10 = icmp ult i64 %8, %9
  br i1 %10, label %11, label %45

11:                                               ; preds = %7
  %12 = sub nuw i64 %9, %8
  %13 = tail call i64 @llvm.umin.i64(i64 %12, i64 1048576)
  %14 = load ptr, ptr %5, align 8, !tbaa !333
  %15 = icmp eq ptr %14, null
  br i1 %15, label %22, label %16

16:                                               ; preds = %11
  %17 = trunc nuw nsw i64 %13 to i32
  %18 = load ptr, ptr @tls_SSL_write, align 8, !tbaa !190
  %19 = load ptr, ptr %3, align 8, !tbaa !335
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 %8
  %21 = tail call i32 %18(ptr noundef nonnull %14, ptr noundef %20, i32 noundef %17) #45
  br label %28

22:                                               ; preds = %11
  %23 = load i32, ptr %0, align 8, !tbaa !334
  %24 = load ptr, ptr %3, align 8, !tbaa !335
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %8
  %26 = tail call i64 @"\01_send"(i32 noundef %23, ptr noundef %25, i64 noundef %13, i32 noundef 524288) #45
  %27 = trunc i64 %26 to i32
  br label %28

28:                                               ; preds = %22, %16
  %29 = phi i32 [ %21, %16 ], [ %27, %22 ]
  %30 = icmp slt i32 %29, 1
  br i1 %30, label %31, label %40

31:                                               ; preds = %28
  %32 = load ptr, ptr %5, align 8, !tbaa !333
  %33 = icmp eq ptr %32, null
  br i1 %33, label %36, label %34

34:                                               ; preds = %31
  %35 = tail call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %0, i32 noundef %29)
  br i1 %35, label %46, label %38

36:                                               ; preds = %31
  %37 = tail call fastcc zeroext i1 @would_wait()
  br i1 %37, label %46, label %38

38:                                               ; preds = %34, %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %39, align 8, !tbaa !295
  br label %45

40:                                               ; preds = %28
  %41 = zext nneg i32 %29 to i64
  %42 = load i64, ptr %2, align 8, !tbaa !344
  %43 = add i64 %42, %41
  store i64 %43, ptr %2, align 8, !tbaa !344
  %44 = tail call i64 @time(ptr noundef null) #45
  store i64 %44, ptr %6, align 8, !tbaa !331
  br label %7

45:                                               ; preds = %7, %38
  store i64 0, ptr %2, align 8, !tbaa !344
  store i64 0, ptr %4, align 8, !tbaa !292
  br label %46

46:                                               ; preds = %34, %36, %45
  ret void
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @allowed_origin() unnamed_addr #38 {
  %1 = load ptr, ptr @allowed_origins, align 8, !tbaa !15
  %2 = icmp ne ptr %1, null
  %3 = load i8, ptr @asking_origin, align 16
  %4 = icmp ne i8 %3, 0
  %5 = select i1 %2, i1 %4, i1 false
  br i1 %5, label %6, label %24

6:                                                ; preds = %0, %21
  %7 = phi ptr [ %23, %21 ], [ %1, %0 ]
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %24, label %10

10:                                               ; preds = %6
  %11 = tail call i64 @strcspn(ptr noundef nonnull %7, ptr noundef nonnull @.str.6)
  %12 = icmp eq i64 %11, 1
  %13 = icmp eq i8 %8, 42
  %14 = and i1 %13, %12
  br i1 %14, label %24, label %15

15:                                               ; preds = %10
  %16 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) @asking_origin) #45
  %17 = icmp eq i64 %11, %16
  br i1 %17, label %18, label %21

18:                                               ; preds = %15
  %19 = tail call i32 @strncmp(ptr noundef nonnull %7, ptr noundef nonnull @asking_origin, i64 noundef %11) #45
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %24, label %21

21:                                               ; preds = %15, %18
  %22 = getelementptr i8, ptr %7, i64 %11
  %23 = getelementptr i8, ptr %22, i64 1
  br label %6, !llvm.loop !345

24:                                               ; preds = %10, %18, %6, %0
  %25 = phi ptr [ null, %0 ], [ null, %6 ], [ @asking_origin, %18 ], [ @.str.375, %10 ]
  ret ptr %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer(ptr noundef captures(address) %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(address_is_null) %3) unnamed_addr #35 {
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #45
  tail call fastcc void @answer_data(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, i64 noundef %5, ptr noundef %3)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc noundef nonnull ptr @reason(i64 noundef %0) unnamed_addr #42 {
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
  %23 = phi ptr [ @.str.408, %21 ], [ @.str.407, %20 ], [ @.str.389, %2 ], [ @.str.390, %3 ], [ @.str.391, %4 ], [ @.str.392, %5 ], [ @.str.393, %6 ], [ @.str.394, %7 ], [ @.str.395, %8 ], [ @.str.396, %9 ], [ @.str.397, %10 ], [ @.str.398, %11 ], [ @.str.399, %12 ], [ @.str.400, %13 ], [ @.str.401, %14 ], [ @.str.402, %15 ], [ @.str.403, %16 ], [ @.str.404, %17 ], [ @.str.405, %18 ], [ @.str.406, %19 ], [ @.str.388, %1 ]
  ret ptr %23
}

declare i64 @time(ptr noundef) local_unnamed_addr #10

declare i32 @"\01_poll"(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_route() local_unnamed_addr #43 {
  %1 = load ptr, ptr @route, align 8, !tbaa !15
  ret ptr %1
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_reply(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #35 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  store i64 %0, ptr %4, align 8, !tbaa !274
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %5, align 8, !tbaa !269
  %6 = tail call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %6, ptr %7, align 8, !tbaa !273
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store ptr @.str.9, ptr %8, align 8, !tbaa !272
  %9 = icmp eq i64 %2, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %3
  %11 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef ptrtoint (ptr @.str.150 to i64))
  store i64 ptrtoint (ptr @.str.151 to i64), ptr %11, align 8, !tbaa !20
  br label %12

12:                                               ; preds = %10, %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = alloca %struct.stat, align 8
  %4 = alloca [64 x i8], align 16
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca [16384 x i8], align 16
  %7 = alloca [300 x i8], align 16
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !273
  tail call fastcc void @check_headers(ptr noundef %9, i32 noundef %1)
  %10 = load i64, ptr %0, align 8, !tbaa !274
  %11 = add i64 %10, -600
  %12 = icmp ult i64 %11, -400
  br i1 %12, label %13, label %14

13:                                               ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.152, i32 noundef %1) #60
  unreachable

14:                                               ; preds = %2
  %15 = load ptr, ptr @asking, align 8, !tbaa !290
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %30

17:                                               ; preds = %14
  %18 = load i8, ptr @logs_requests, align 1, !tbaa !30, !range !223, !noundef !224
  %19 = trunc nuw i8 %18 to i1
  br i1 %19, label %20, label %145

20:                                               ; preds = %17
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %21 = load ptr, ptr @route, align 8, !tbaa !15
  %22 = tail call fastcc i64 @milliseconds()
  %23 = load i64, ptr @asked_at, align 8, !tbaa !20
  %24 = sub i64 %22, %23
  %25 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.153, ptr noundef %21, i64 noundef %24)
  %26 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %27 = call i32 @"\01_fputs"(ptr noundef nonnull %7, ptr noundef %26) #45
  %28 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %29 = call i32 @fflush(ptr noundef %28)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %145

30:                                               ; preds = %14
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %32 = load ptr, ptr %31, align 8, !tbaa !272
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
  %42 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.410)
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
  %54 = tail call i64 @strspn(ptr noundef nonnull %53, ptr noundef nonnull @.str.410) #45
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !19
  br label %35, !llvm.loop !346

57:                                               ; preds = %40
  %58 = tail call i64 @rt_file_exists(ptr noundef nonnull %32)
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %63, label %60

60:                                               ; preds = %57
  %61 = tail call ptr @"\01_fopen"(ptr noundef nonnull %32, ptr noundef nonnull @.str.24) #45
  %62 = icmp eq ptr %61, null
  br i1 %62, label %63, label %64

63:                                               ; preds = %60, %57, %40
  store i32 404, ptr @next_status, align 4, !tbaa !6
  tail call void @rt_fail(ptr noundef nonnull @.str.411, i32 noundef %1) #60
  unreachable

64:                                               ; preds = %60
  %65 = load ptr, ptr %8, align 8, !tbaa !273
  %66 = tail call ptr @rt_map_copy(ptr noundef %65)
  %67 = tail call fastcc zeroext i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.87)
  br i1 %67, label %95, label %68

68:                                               ; preds = %64
  %69 = tail call ptr @strrchr(ptr noundef nonnull readonly dereferenceable(1) %32, i32 noundef 46) #45
  %70 = tail call ptr @strrchr(ptr noundef nonnull readonly dereferenceable(1) %32, i32 noundef 47) #45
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
  %84 = load ptr, ptr %83, align 16, !tbaa !15
  %85 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %84) #45
  %86 = icmp eq i32 %85, 0
  %87 = add nuw nsw i64 %80, 1
  br i1 %86, label %88, label %79, !llvm.loop !347

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr %83, i64 8
  %90 = load ptr, ptr %89, align 8, !tbaa !15
  br label %91

91:                                               ; preds = %79, %88
  %92 = phi ptr [ %90, %88 ], [ @.str.361, %79 ]
  %93 = ptrtoint ptr %92 to i64
  %94 = tail call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.150 to i64))
  store i64 %93, ptr %94, align 8, !tbaa !20
  br label %95

95:                                               ; preds = %91, %64
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %96 = call i32 @"\01_stat$INODE64"(ptr noundef nonnull %32, ptr noundef nonnull %3) #45
  %97 = icmp eq i32 %96, 0
  br i1 %97, label %98, label %105

98:                                               ; preds = %95
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %100 = load i64, ptr %99, align 8, !tbaa !348
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 48
  %102 = load i64, ptr %101, align 8, !tbaa !349
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %103 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.470, i64 noundef %100, i64 noundef %102)
  %104 = call ptr @rt_copy(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %105

105:                                              ; preds = %98, %95
  %106 = phi ptr [ %104, %98 ], [ @.str.9, %95 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %107 = load i8, ptr %106, align 1, !tbaa !19
  %108 = icmp eq i8 %107, 0
  br i1 %108, label %125, label %109

109:                                              ; preds = %105
  %110 = load i64, ptr %0, align 8, !tbaa !274
  %111 = icmp eq i64 %110, 200
  br i1 %111, label %112, label %125

112:                                              ; preds = %109
  %113 = ptrtoint ptr %106 to i64
  %114 = call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.412 to i64))
  store i64 %113, ptr %114, align 8, !tbaa !20
  %115 = call fastcc zeroext i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.413)
  br i1 %115, label %118, label %116

116:                                              ; preds = %112
  %117 = call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.414 to i64))
  store i64 ptrtoint (ptr @.str.415 to i64), ptr %117, align 8, !tbaa !20
  br label %118

118:                                              ; preds = %116, %112
  %119 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %106, ptr noundef nonnull dereferenceable(1) @wished_tag) #45
  %120 = icmp eq i32 %119, 0
  br i1 %120, label %121, label %125

121:                                              ; preds = %118
  %122 = call i32 @fclose(ptr noundef nonnull %61)
  %123 = load ptr, ptr @asking, align 8, !tbaa !290
  call fastcc void @answer_data(ptr noundef %123, i64 noundef 304, ptr noundef nonnull @.str.9, i64 noundef 0, ptr noundef %66)
  %124 = load ptr, ptr @asking, align 8, !tbaa !290
  call fastcc void @send_out(ptr noundef %124)
  br label %145

125:                                              ; preds = %118, %109, %105
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  br label %126

126:                                              ; preds = %129, %125
  %127 = call i64 @fread(ptr noundef nonnull %6, i64 noundef 1, i64 noundef 16384, ptr noundef nonnull %61)
  %128 = icmp eq i64 %127, 0
  br i1 %128, label %130, label %129

129:                                              ; preds = %126
  call fastcc void @put(ptr noundef nonnull %5, ptr noundef nonnull %6, i64 noundef %127)
  br label %126, !llvm.loop !350

130:                                              ; preds = %126
  %131 = call i32 @fclose(ptr noundef nonnull %61)
  %132 = load ptr, ptr @asking, align 8, !tbaa !290
  %133 = load i64, ptr %0, align 8, !tbaa !274
  %134 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %135 = load i64, ptr %134, align 8, !tbaa !211
  %136 = icmp eq i64 %135, 0
  %137 = load ptr, ptr %5, align 8
  %138 = select i1 %136, ptr @.str.9, ptr %137
  call fastcc void @answer_data(ptr noundef %132, i64 noundef %133, ptr noundef %138, i64 noundef %135, ptr noundef %66)
  call void @free(ptr noundef %137)
  %139 = load ptr, ptr @asking, align 8, !tbaa !290
  call fastcc void @send_out(ptr noundef %139)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %145

140:                                              ; preds = %30
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %142 = load ptr, ptr %141, align 8, !tbaa !269
  %143 = load ptr, ptr %8, align 8, !tbaa !273
  tail call fastcc void @answer(ptr noundef nonnull %15, i64 noundef %10, ptr noundef %142, ptr noundef %143)
  %144 = load ptr, ptr @asking, align 8, !tbaa !290
  tail call fastcc void @send_out(ptr noundef %144)
  br label %145

145:                                              ; preds = %130, %121, %17, %20, %140
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @milliseconds() unnamed_addr #35 {
  %1 = alloca %struct.timespec, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %2 = call i32 @clock_gettime(i32 noundef 6, ptr noundef nonnull %1) #45
  %3 = load i64, ptr %1, align 8, !tbaa !170
  %4 = mul i64 %3, 1000
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !171
  %7 = udiv i64 %6, 1000000
  %8 = add i64 %7, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret i64 %8
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_save_upload(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca [16384 x i8], align 16
  %5 = tail call ptr @"\01_fopen"(ptr noundef %0, ptr noundef nonnull @.str.24) #45
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  %8 = tail call ptr @"\01_fopen"(ptr noundef %1, ptr noundef nonnull @.str.29) #45
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi ptr [ %8, %7 ], [ null, %3 ]
  %11 = icmp ne ptr %10, null
  %12 = select i1 %6, i1 %11, i1 false
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  br label %13

13:                                               ; preds = %18, %9
  %14 = phi i1 [ %12, %9 ], [ %20, %18 ]
  br i1 %14, label %15, label %21

15:                                               ; preds = %13
  %16 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 16384, ptr noundef %5)
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %21, label %18

18:                                               ; preds = %15
  %19 = call i64 @"\01_fwrite"(ptr noundef nonnull %4, i64 noundef 1, i64 noundef %16, ptr noundef %10) #45
  %20 = icmp eq i64 %19, %16
  br label %13, !llvm.loop !351

21:                                               ; preds = %13, %15
  br i1 %6, label %22, label %24

22:                                               ; preds = %21
  %23 = call i32 @fclose(ptr noundef nonnull %5)
  br label %24

24:                                               ; preds = %22, %21
  br i1 %11, label %25, label %29

25:                                               ; preds = %24
  %26 = call i32 @fclose(ptr noundef nonnull %10)
  %27 = icmp eq i32 %26, 0
  %28 = and i1 %14, %27
  br label %29

29:                                               ; preds = %25, %24
  %30 = phi i1 [ %14, %24 ], [ %28, %25 ]
  br i1 %6, label %32, label %31

31:                                               ; preds = %29
  call void @rt_fail(ptr noundef nonnull @.str.154, i32 noundef %2) #60
  unreachable

32:                                               ; preds = %29
  br i1 %30, label %35, label %33

33:                                               ; preds = %32
  %34 = call ptr @rt_join(ptr noundef nonnull @.str.30, ptr noundef %1)
  call void @rt_fail(ptr noundef %34, i32 noundef %2) #60
  unreachable

35:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer_problem() local_unnamed_addr #35 {
  %1 = alloca [300 x i8], align 16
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %10 = load i32, ptr @problem_line, align 4, !tbaa !6
  call fastcc void @write_place(ptr noundef %1, i32 noundef %10)
  %11 = load ptr, ptr @route, align 8, !tbaa !15
  %12 = call ptr @rt_join(ptr noundef nonnull @.str.155, ptr noundef %11)
  %13 = call ptr @rt_join(ptr noundef %12, ptr noundef nonnull %1)
  %14 = call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.5)
  %15 = load ptr, ptr @problem, align 8, !tbaa !15
  %16 = call ptr @rt_join(ptr noundef %14, ptr noundef %15)
  call void @rt_warn(ptr noundef %16)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  %17 = load ptr, ptr @asking, align 8, !tbaa !290
  %18 = icmp eq ptr %17, null
  br i1 %18, label %33, label %19

19:                                               ; preds = %9
  %20 = zext nneg i32 %2 to i64
  %21 = icmp eq i32 %2, 500
  br i1 %21, label %22, label %24

22:                                               ; preds = %19
  %23 = call fastcc ptr @reason(i64 noundef %20)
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
  call fastcc void @answer(ptr noundef nonnull %30, i64 noundef %29, ptr noundef %31, ptr noundef null)
  %32 = load ptr, ptr @asking, align 8, !tbaa !290
  call fastcc void @send_out(ptr noundef %32)
  br label %33

33:                                               ; preds = %9, %28
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #44

declare ptr @pthread_get_stackaddr_np(ptr noundef) local_unnamed_addr #10

declare ptr @pthread_self() local_unnamed_addr #10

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

; Function Attrs: nounwind
declare void @llvm.eh.unwind.init() #45

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #46

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect_from(ptr noundef %0) unnamed_addr #0 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !26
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
  %15 = load i64, ptr %14, align 8, !tbaa !26
  tail call fastcc void @mark(i64 noundef %15)
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = icmp ugt ptr %16, %5
  br i1 %17, label %18, label %12, !llvm.loop !352

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !26
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !28
  %25 = load ptr, ptr %24, align 8, !tbaa !190
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !26
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !353

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !157
  %33 = add i64 %31, -1
  store i64 %33, ptr @pending_count, align 8, !tbaa !26
  %34 = getelementptr inbounds nuw ptr, ptr %32, i64 %33
  %35 = load ptr, ptr %34, align 8, !tbaa !15
  %36 = ptrtoint ptr %35 to i64
  %37 = load i64, ptr @lowest, align 8, !tbaa !26
  %38 = icmp ule i64 %37, %36
  %39 = load i64, ptr @highest, align 8
  %40 = icmp ugt i64 %39, %36
  tail call void @llvm.assume(i1 %38)
  tail call void @llvm.assume(i1 %40)
  %41 = lshr i64 %36, 16
  %42 = mul i64 %41, -7046029254386353131
  %43 = lshr i64 %42, 20
  %44 = load i64, ptr @table_size, align 8, !tbaa !26
  %45 = add i64 %44, -1
  %46 = load ptr, ptr @table, align 8, !tbaa !38
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !36, !nonnull !224, !noundef !224
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !36
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %61 = load i64, ptr %60, align 8, !tbaa !354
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
  %71 = load i64, ptr %70, align 8, !tbaa !26
  tail call fastcc void @mark(i64 noundef %71)
  %72 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %73 = icmp ugt ptr %72, %62
  br i1 %73, label %74, label %68, !llvm.loop !352

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !26
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !355

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !36
  store ptr null, ptr @blocks, align 8, !tbaa !36
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(320) @free_cells, i8 0, i64 320, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %239, label %82

82:                                               ; preds = %79, %232
  %83 = phi i64 [ %234, %232 ], [ 0, %79 ]
  %84 = phi i64 [ %233, %232 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %232 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !37
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %88 = load i64, ptr %87, align 8, !tbaa !356
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %163, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %92 = load ptr, ptr %91, align 8, !tbaa !32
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
  %108 = load i8, ptr %107, align 1, !tbaa !19
  %109 = zext i8 %108 to i64
  %110 = add i64 %105, %109
  %111 = add nuw i64 %104, 1
  %112 = add i64 %106, 1
  %113 = icmp eq i64 %112, %93
  br i1 %113, label %114, label %103, !llvm.loop !357

114:                                              ; preds = %103, %97
  %115 = phi i64 [ %159, %97 ], [ %110, %103 ]
  %116 = icmp eq i64 %115, 0
  br i1 %116, label %163, label %170

117:                                              ; preds = %117, %95
  %118 = phi i64 [ 0, %95 ], [ %160, %117 ]
  %119 = phi i64 [ 0, %95 ], [ %159, %117 ]
  %120 = phi i64 [ 0, %95 ], [ %161, %117 ]
  %121 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %122 = load i8, ptr %121, align 1, !tbaa !19
  %123 = zext i8 %122 to i64
  %124 = add i64 %119, %123
  %125 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 1
  %127 = load i8, ptr %126, align 1, !tbaa !19
  %128 = zext i8 %127 to i64
  %129 = add i64 %124, %128
  %130 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 2
  %132 = load i8, ptr %131, align 1, !tbaa !19
  %133 = zext i8 %132 to i64
  %134 = add i64 %129, %133
  %135 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 3
  %137 = load i8, ptr %136, align 1, !tbaa !19
  %138 = zext i8 %137 to i64
  %139 = add i64 %134, %138
  %140 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 4
  %142 = load i8, ptr %141, align 1, !tbaa !19
  %143 = zext i8 %142 to i64
  %144 = add i64 %139, %143
  %145 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 5
  %147 = load i8, ptr %146, align 1, !tbaa !19
  %148 = zext i8 %147 to i64
  %149 = add i64 %144, %148
  %150 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 6
  %152 = load i8, ptr %151, align 1, !tbaa !19
  %153 = zext i8 %152 to i64
  %154 = add i64 %149, %153
  %155 = getelementptr inbounds nuw i8, ptr %92, i64 %118
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 7
  %157 = load i8, ptr %156, align 1, !tbaa !19
  %158 = zext i8 %157 to i64
  %159 = add i64 %154, %158
  %160 = add nuw i64 %118, 8
  %161 = add i64 %120, 8
  %162 = icmp eq i64 %161, %96
  br i1 %162, label %97, label %117, !llvm.loop !358

163:                                              ; preds = %114, %82
  %164 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !359
  %166 = icmp ugt i64 %165, 1
  br i1 %166, label %167, label %168

167:                                              ; preds = %163
  tail call void @free(ptr noundef nonnull %85)
  br label %232, !llvm.loop !360

168:                                              ; preds = %163
  %169 = load ptr, ptr @spare_blocks, align 8, !tbaa !36
  store ptr %169, ptr %85, align 8, !tbaa !37
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !36
  br label %232, !llvm.loop !360

170:                                              ; preds = %114
  %171 = getelementptr inbounds nuw i8, ptr %85, i64 8
  %172 = load i64, ptr %171, align 8, !tbaa !354
  %173 = mul i64 %172, %115
  %174 = add i64 %173, %83
  %175 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %176 = load i64, ptr %175, align 8, !tbaa !359
  %177 = add i64 %176, %84
  %178 = load ptr, ptr @blocks, align 8, !tbaa !36
  store ptr %178, ptr %85, align 8, !tbaa !37
  store ptr %85, ptr @blocks, align 8, !tbaa !36
  %179 = icmp ult i64 %172, 8257
  br i1 %179, label %180, label %231

180:                                              ; preds = %170
  %181 = lshr i64 %172, 3
  %182 = getelementptr inbounds nuw i8, ptr @class_of, i64 %181
  %183 = load i8, ptr %182, align 1, !tbaa !19
  %184 = zext i8 %183 to i64
  %185 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %184
  %186 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %187 = load i8, ptr %186, align 8, !tbaa !361, !range !223, !noundef !224
  %188 = zext nneg i8 %187 to i64
  %189 = getelementptr inbounds nuw ptr, ptr %185, i64 %188
  %190 = icmp ult i64 %115, %88
  br i1 %190, label %191, label %231

191:                                              ; preds = %180
  %192 = getelementptr inbounds nuw i8, ptr %85, i64 48
  %193 = and i64 %88, 1
  %194 = icmp eq i64 %193, 0
  br i1 %194, label %205, label %195

195:                                              ; preds = %191
  %196 = add nsw i64 %88, -1
  %197 = getelementptr inbounds nuw i8, ptr %92, i64 %196
  %198 = load i8, ptr %197, align 1, !tbaa !19
  %199 = icmp eq i8 %198, 0
  br i1 %199, label %200, label %205

200:                                              ; preds = %195
  %201 = load ptr, ptr %192, align 8, !tbaa !35
  %202 = mul i64 %196, %172
  %203 = getelementptr inbounds nuw i8, ptr %201, i64 %202
  %204 = load ptr, ptr %189, align 8, !tbaa !42
  store ptr %204, ptr %203, align 8, !tbaa !44
  store ptr %203, ptr %189, align 8, !tbaa !42
  br label %205

205:                                              ; preds = %195, %200, %191
  %206 = phi i64 [ %88, %191 ], [ %196, %200 ], [ %196, %195 ]
  %207 = icmp eq i64 %88, 1
  br i1 %207, label %231, label %208

208:                                              ; preds = %205, %229
  %209 = phi i64 [ %220, %229 ], [ %206, %205 ]
  %210 = add i64 %209, -1
  %211 = getelementptr inbounds nuw i8, ptr %92, i64 %210
  %212 = load i8, ptr %211, align 1, !tbaa !19
  %213 = icmp eq i8 %212, 0
  br i1 %213, label %214, label %219

214:                                              ; preds = %208
  %215 = load ptr, ptr %192, align 8, !tbaa !35
  %216 = mul i64 %210, %172
  %217 = getelementptr inbounds nuw i8, ptr %215, i64 %216
  %218 = load ptr, ptr %189, align 8, !tbaa !42
  store ptr %218, ptr %217, align 8, !tbaa !44
  store ptr %217, ptr %189, align 8, !tbaa !42
  br label %219

219:                                              ; preds = %214, %208
  %220 = add i64 %209, -2
  %221 = getelementptr inbounds nuw i8, ptr %92, i64 %220
  %222 = load i8, ptr %221, align 1, !tbaa !19
  %223 = icmp eq i8 %222, 0
  br i1 %223, label %224, label %229

224:                                              ; preds = %219
  %225 = load ptr, ptr %192, align 8, !tbaa !35
  %226 = mul i64 %220, %172
  %227 = getelementptr inbounds nuw i8, ptr %225, i64 %226
  %228 = load ptr, ptr %189, align 8, !tbaa !42
  store ptr %228, ptr %227, align 8, !tbaa !44
  store ptr %227, ptr %189, align 8, !tbaa !42
  br label %229

229:                                              ; preds = %224, %219
  %230 = icmp eq i64 %220, 0
  br i1 %230, label %231, label %208

231:                                              ; preds = %205, %229, %180, %170
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 %92, i8 noundef 0, i64 noundef %88, i1 noundef false) #45
  br label %232

232:                                              ; preds = %231, %168, %167
  %233 = phi i64 [ %177, %231 ], [ %84, %168 ], [ %84, %167 ]
  %234 = phi i64 [ %174, %231 ], [ %83, %168 ], [ %83, %167 ]
  %235 = icmp eq ptr %86, null
  br i1 %235, label %236, label %82

236:                                              ; preds = %232
  %237 = shl i64 %234, 1
  %238 = tail call i64 @llvm.umax.i64(i64 %237, i64 16777216)
  br label %239

239:                                              ; preds = %79, %236
  %240 = phi i64 [ 0, %79 ], [ %233, %236 ]
  %241 = phi i64 [ 16777216, %79 ], [ %238, %236 ]
  tail call fastcc void @table_rebuild(i64 noundef %240)
  store i64 0, ptr @allocated, align 8, !tbaa !26
  store i64 %241, ptr @next_collection, align 8, !tbaa !26
  ret void
}

; Function Attrs: nounwind uwtable
define internal fastcc void @mark(i64 noundef %0) unnamed_addr #6 {
  %2 = load i64, ptr @lowest, align 8, !tbaa !26
  %3 = icmp uge i64 %0, %2
  %4 = load i64, ptr @highest, align 8
  %5 = icmp ult i64 %0, %4
  %6 = select i1 %3, i1 %5, i1 false
  br i1 %6, label %7, label %83

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !26
  %12 = add i64 %11, -1
  %13 = load ptr, ptr @table, align 8, !tbaa !38
  %14 = and i64 %12, %10
  %15 = shl nuw nsw i64 %14, 4
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 %15
  %17 = load ptr, ptr %16, align 8, !tbaa !36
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
  %28 = load ptr, ptr %27, align 8, !tbaa !36
  %29 = icmp eq ptr %28, null
  br i1 %29, label %83, label %30, !llvm.loop !362

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !362

33:                                               ; preds = %30, %19
  %34 = phi i64 [ %15, %19 ], [ %26, %30 ]
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 %34
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !36
  %38 = icmp eq ptr %37, null
  br i1 %38, label %83, label %39

39:                                               ; preds = %33
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %41 = load ptr, ptr %40, align 8, !tbaa !35
  %42 = ptrtoint ptr %41 to i64
  %43 = icmp ult i64 %0, %42
  br i1 %43, label %83, label %44

44:                                               ; preds = %39
  %45 = sub nuw i64 %0, %42
  %46 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !354
  %48 = udiv i64 %45, %47
  %49 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %50 = load i64, ptr %49, align 8, !tbaa !356
  %51 = icmp ult i64 %48, %50
  br i1 %51, label %52, label %83

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %54 = load ptr, ptr %53, align 8, !tbaa !32
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %48
  %56 = load i8, ptr %55, align 1, !tbaa !19
  %57 = icmp eq i8 %56, 0
  br i1 %57, label %58, label %83

58:                                               ; preds = %52
  store i8 1, ptr %55, align 1, !tbaa !19
  %59 = getelementptr inbounds nuw i8, ptr %37, i64 32
  %60 = load i8, ptr %59, align 8, !tbaa !361, !range !223, !noundef !224
  %61 = trunc nuw i8 %60 to i1
  br i1 %61, label %62, label %83

62:                                               ; preds = %58
  %63 = load i64, ptr @pending_count, align 8, !tbaa !26
  %64 = load i64, ptr @pending_size, align 8, !tbaa !26
  %65 = icmp eq i64 %63, %64
  %66 = load ptr, ptr @pending, align 8, !tbaa !157
  br i1 %65, label %67, label %75

67:                                               ; preds = %62
  %68 = icmp eq i64 %63, 0
  %69 = shl i64 %63, 1
  %70 = select i1 %68, i64 4096, i64 %69
  store i64 %70, ptr @pending_size, align 8, !tbaa !26
  %71 = shl i64 %70, 3
  %72 = tail call ptr @realloc(ptr noundef %66, i64 noundef %71) #63
  store ptr %72, ptr @pending, align 8, !tbaa !157
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %67
  tail call fastcc void @out_of_memory() #60
  unreachable

75:                                               ; preds = %67, %62
  %76 = phi ptr [ %72, %67 ], [ %66, %62 ]
  %77 = load ptr, ptr %40, align 8, !tbaa !35
  %78 = load i64, ptr %46, align 8, !tbaa !354
  %79 = mul i64 %78, %48
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %79
  %81 = add i64 %63, 1
  store i64 %81, ptr @pending_count, align 8, !tbaa !26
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
  %4 = load i64, ptr @table_size, align 8, !tbaa !26
  %5 = icmp ult i64 %4, %3
  br i1 %5, label %6, label %13

6:                                                ; preds = %1, %6
  %7 = phi i64 [ %10, %6 ], [ %4, %1 ]
  %8 = icmp eq i64 %7, 0
  %9 = shl i64 %7, 1
  %10 = select i1 %8, i64 1024, i64 %9
  %11 = icmp ult i64 %10, %3
  br i1 %11, label %6, label %12, !llvm.loop !363

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !26
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !38
  tail call void @free(ptr noundef %15)
  %16 = shl i64 %14, 1
  %17 = tail call ptr @calloc(i64 noundef %16, i64 noundef 8) #65
  store ptr %17, ptr @table, align 8, !tbaa !38
  %18 = icmp eq ptr %17, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = load ptr, ptr @blocks, align 8, !tbaa !36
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
  store i64 %28, ptr @table_used, align 8, !tbaa !26
  ret void

29:                                               ; preds = %22, %67
  %30 = phi ptr [ %20, %22 ], [ %70, %67 ]
  %31 = phi i64 [ 0, %22 ], [ %69, %67 ]
  %32 = phi i64 [ %24, %22 ], [ %62, %67 ]
  %33 = phi i64 [ %23, %22 ], [ %68, %67 ]
  %34 = ptrtoint ptr %30 to i64
  %35 = lshr i64 %34, 16
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 24
  %37 = load i64, ptr %36, align 8, !tbaa !359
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
  %51 = load ptr, ptr %50, align 8, !tbaa !36
  %52 = icmp eq ptr %51, null
  %53 = add i64 %48, 1
  br i1 %52, label %54, label %46, !llvm.loop !40

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr %17, i64 %49
  %56 = inttoptr i64 %43 to ptr
  store ptr %56, ptr %55, align 8, !tbaa !36
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %30, ptr %57, align 8, !tbaa !36
  %58 = add nuw i64 %42, 1
  %59 = icmp eq i64 %58, %37
  br i1 %59, label %39, label %41, !llvm.loop !41

60:                                               ; preds = %39
  store i64 %34, ptr @lowest, align 8, !tbaa !26
  br label %61

61:                                               ; preds = %60, %39
  %62 = phi i64 [ %34, %60 ], [ %32, %39 ]
  %63 = shl i64 %37, 16
  %64 = add i64 %63, %34
  %65 = icmp ugt i64 %64, %33
  br i1 %65, label %66, label %67

66:                                               ; preds = %61
  store i64 %64, ptr @highest, align 8, !tbaa !26
  br label %67

67:                                               ; preds = %61, %66
  %68 = phi i64 [ %33, %61 ], [ %64, %66 ]
  %69 = add i64 %37, %31
  %70 = load ptr, ptr %30, align 8, !tbaa !36
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !364
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @aligned_alloc(i64 allocalign noundef, i64 noundef) local_unnamed_addr #47

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #48

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #48

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.163, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #60
  unreachable
}

declare ptr @"\01_fopen"(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #26 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @test_pipe, i64 4), align 4, !tbaa !6
  %2 = tail call i64 @"\01_write"(i32 noundef %1, ptr noundef nonnull @.str.9, i64 noundef 1) #45
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %5, label %4

4:                                                ; preds = %0
  tail call void @_Exit(i32 noundef 1) #62
  unreachable

5:                                                ; preds = %0, %5
  %6 = tail call i32 @"\01_pause"() #45
  br label %5
}

declare i64 @"\01_write"(i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #10

declare i32 @"\01_pause"() local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @fork() local_unnamed_addr #49

declare ptr @"\01_freopen"(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noreturn
declare void @_exit(i32 noundef) local_unnamed_addr #7

declare i32 @dup2(i32 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree
declare i32 @execvp(ptr noundef, ptr noundef) local_unnamed_addr #49

declare i32 @"\01_waitpid"(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #50 {
  %3 = alloca [64 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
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
  br i1 %27, label %44, label %4, !llvm.loop !365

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
  br i1 %69, label %28, label %44, !llvm.loop !366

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
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  br i1 %119, label %70, label %79, !llvm.loop !367
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #34 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #45
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 104
  store i64 %3, ptr %10, align 8, !tbaa !179
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 32
  br label %12

12:                                               ; preds = %25, %8
  %13 = phi i64 [ 0, %8 ], [ %26, %25 ]
  %14 = phi ptr [ %2, %8 ], [ %21, %25 ]
  %15 = phi i64 [ %3, %8 ], [ %22, %25 ]
  %16 = sub i64 64, %13
  %17 = tail call i64 @llvm.umin.i64(i64 %16, i64 %15)
  %18 = getelementptr inbounds nuw i8, ptr %11, i64 %13
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 %18, ptr noundef align 1 %14, i64 noundef %17, i1 noundef false) #45
  %19 = load i64, ptr %9, align 8, !tbaa !181
  %20 = add i64 %19, %17
  store i64 %20, ptr %9, align 8, !tbaa !181
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 %17
  %22 = sub i64 %15, %17
  %23 = icmp eq i64 %20, 64
  br i1 %23, label %24, label %25

24:                                               ; preds = %12
  call fastcc void @sha_compress(ptr noundef nonnull %6, ptr noundef %11)
  store i64 0, ptr %9, align 8, !tbaa !181
  br label %25

25:                                               ; preds = %24, %12
  %26 = phi i64 [ 0, %24 ], [ %20, %12 ]
  %27 = icmp eq i64 %22, 0
  br i1 %27, label %28, label %12, !llvm.loop !182

28:                                               ; preds = %25
  call fastcc void @sha_end(ptr noundef %6, ptr noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %31

29:                                               ; preds = %4
  %30 = call ptr @__memcpy_chk(ptr noundef nonnull %5, ptr noundef %2, i64 noundef %3, i64 noundef 64) #45
  br label %31

31:                                               ; preds = %29, %28
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %33 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %34 = load <16 x i8>, ptr %32, align 16, !tbaa !19
  %35 = xor <16 x i8> %33, splat (i8 54)
  %36 = xor <16 x i8> %34, splat (i8 54)
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %39 = load <16 x i8>, ptr %37, align 16, !tbaa !19
  %40 = load <16 x i8>, ptr %38, align 16, !tbaa !19
  %41 = xor <16 x i8> %39, splat (i8 54)
  %42 = xor <16 x i8> %40, splat (i8 54)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %0, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #45
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 0, ptr %43, align 8
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 104
  store i64 64, ptr %44, align 8, !tbaa !179
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %35, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %36, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %41, ptr %47, align 8
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %42, ptr %48, align 8
  store i64 64, ptr %43, align 8, !tbaa !181
  call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %45)
  store i64 0, ptr %43, align 8, !tbaa !181
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %50 = load <16 x i8>, ptr %5, align 16, !tbaa !19
  %51 = load <16 x i8>, ptr %49, align 16, !tbaa !19
  %52 = xor <16 x i8> %50, splat (i8 92)
  %53 = xor <16 x i8> %51, splat (i8 92)
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %55 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %56 = load <16 x i8>, ptr %54, align 16, !tbaa !19
  %57 = load <16 x i8>, ptr %55, align 16, !tbaa !19
  %58 = xor <16 x i8> %56, splat (i8 92)
  %59 = xor <16 x i8> %57, splat (i8 92)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %1, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 noundef 32, i1 noundef false) #45
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store i64 0, ptr %60, align 8
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 104
  store i64 64, ptr %61, align 8, !tbaa !179
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %52, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %53, ptr %63, align 8
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %58, ptr %64, align 8
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %59, ptr %65, align 8
  store i64 64, ptr %60, align 8, !tbaa !181
  call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %62)
  store i64 0, ptr %60, align 8, !tbaa !181
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_json_text(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = alloca [8 x i8], align 1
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
  br label %10, !llvm.loop !368

19:                                               ; preds = %10, %10, %10, %13
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 %12
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %12)
  %21 = load i8, ptr %20, align 1, !tbaa !19
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %33, label %23

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  switch i8 %21, label %28 [
    i8 10, label %24
    i8 9, label %25
    i8 13, label %26
    i8 34, label %27
    i8 92, label %27
  ]

24:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.197, i64 3, i1 false)
  br label %31

25:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.198, i64 3, i1 false)
  br label %31

26:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.199, i64 3, i1 false)
  br label %31

27:                                               ; preds = %23, %23
  store i8 92, ptr %3, align 1, !tbaa !19
  store i8 %21, ptr %4, align 1, !tbaa !19
  store i8 0, ptr %5, align 1, !tbaa !19
  br label %31

28:                                               ; preds = %23
  %29 = sext i8 %21 to i32
  %30 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 8, ptr noundef nonnull @.str.200, i32 noundef %29)
  br label %31

31:                                               ; preds = %24, %26, %28, %27, %25
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 1
  br label %6, !llvm.loop !369

33:                                               ; preds = %19, %6
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.2, i64 noundef 1)
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc zeroext i1 @is_type(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #40 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #45
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %12

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = load i8, ptr %7, align 1, !tbaa !19
  %9 = sext i8 %8 to i32
  %10 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.201, i32 %9, i64 5)
  %11 = icmp ne ptr %10, null
  br label %12

12:                                               ; preds = %6, %2
  %13 = phi i1 [ false, %2 ], [ %11, %6 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @time_text(ptr noundef readonly captures(none) %0) unnamed_addr #35 {
  %2 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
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
  %14 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %2, i64 noundef 64, ptr noundef nonnull @.str.202, i64 noundef %3, i64 noundef %5, i64 noundef %7, i64 noundef %9, i64 noundef %11, i64 noundef %13)
  %15 = call ptr @rt_copy(ptr noundef nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %15
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_accept(ptr noundef nonnull captures(none) %0, i8 noundef signext range(i8 34, 126) %1) unnamed_addr #36 {
  %3 = tail call fastcc signext i8 @json_next(ptr noundef %0)
  %4 = icmp eq i8 %3, %1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !214
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !214
  br label %9

9:                                                ; preds = %2, %5
  ret i1 %4
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_problem(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #37 {
  %3 = load ptr, ptr %0, align 8, !tbaa !212
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !214
  br label %6

6:                                                ; preds = %15, %2
  %7 = phi ptr [ %3, %2 ], [ %20, %15 ]
  %8 = phi i32 [ 1, %2 ], [ %19, %15 ]
  %9 = icmp ult ptr %7, %5
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !215
  %13 = load i8, ptr %12, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %24, label %21

15:                                               ; preds = %6
  %16 = load i8, ptr %7, align 1, !tbaa !19
  %17 = icmp eq i8 %16, 10
  %18 = zext i1 %17 to i32
  %19 = add nuw nsw i32 %8, %18
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1
  br label %6, !llvm.loop !370

21:                                               ; preds = %10
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %12)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.212)
  br label %24

24:                                               ; preds = %10, %21
  %25 = phi ptr [ %23, %21 ], [ @.str.9, %10 ]
  store i32 400, ptr @next_status, align 4, !tbaa !6
  %26 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %1)
  %27 = zext nneg i32 %8 to i64
  %28 = tail call ptr @rt_int_text(i64 noundef %27)
  %29 = tail call ptr @rt_join(ptr noundef %28, ptr noundef nonnull @.str.214)
  %30 = tail call ptr @rt_join(ptr noundef nonnull @.str.213, ptr noundef %29)
  %31 = tail call ptr @rt_join(ptr noundef %26, ptr noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !216
  tail call void @rt_fail(ptr noundef %31, i32 noundef %33) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_enter(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i32, ptr %2, align 4, !tbaa !217
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %2, align 4, !tbaa !217
  %5 = icmp sgt i32 %3, 499
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.215) #60
  unreachable

7:                                                ; preds = %1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_more(ptr noundef nonnull captures(none) %0, i8 noundef signext range(i8 93, 126) %1) unnamed_addr #35 {
  %3 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 44)
  br i1 %3, label %11, label %4

4:                                                ; preds = %2
  %5 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext %1)
  br i1 %5, label %7, label %6

6:                                                ; preds = %4
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %9 = load i32, ptr %8, align 4, !tbaa !217
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %8, align 4, !tbaa !217
  br label %11

11:                                               ; preds = %2, %7
  ret i1 %3
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @json_text(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 34)
  br i1 %2, label %4, label %3

3:                                                ; preds = %1
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !214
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
  br label %7, !llvm.loop !371

18:                                               ; preds = %7, %7
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %6 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  br label %24

24:                                               ; preds = %40, %18
  %25 = phi ptr [ %23, %18 ], [ %41, %40 ]
  %26 = load ptr, ptr %5, align 8, !tbaa !214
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
  store ptr %34, ptr %5, align 8, !tbaa !214
  %36 = load i8, ptr %26, align 1, !tbaa !19
  br label %37

37:                                               ; preds = %35, %93, %58
  %38 = phi i8 [ %59, %58 ], [ %94, %93 ], [ %36, %35 ]
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 1
  store i8 %38, ptr %25, align 1, !tbaa !19
  br label %40

40:                                               ; preds = %109, %37
  %41 = phi ptr [ %39, %37 ], [ %112, %109 ]
  br label %24, !llvm.loop !372

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 2
  store ptr %43, ptr %5, align 8, !tbaa !214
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.216, i64 %46
  %53 = load i8, ptr %52, align 1, !tbaa !19
  %54 = icmp eq i8 %53, %44
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 1
  %56 = select i1 %54, ptr %55, ptr %47
  %57 = add nuw nsw i64 %46, 2
  br label %45, !llvm.loop !373

58:                                               ; preds = %49
  %59 = load i8, ptr %47, align 1, !tbaa !19
  br label %37, !llvm.loop !372

60:                                               ; preds = %49
  store ptr %34, ptr %5, align 8, !tbaa !214
  %61 = icmp eq i8 %44, 117
  br i1 %61, label %63, label %62

62:                                               ; preds = %60
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

63:                                               ; preds = %60
  store ptr %43, ptr %5, align 8, !tbaa !214
  %64 = tail call fastcc i32 @json_code(ptr noundef %0)
  %65 = and i32 %64, -1024
  %66 = icmp eq i32 %65, 55296
  br i1 %66, label %67, label %86

67:                                               ; preds = %63
  %68 = load ptr, ptr %5, align 8, !tbaa !214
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
  store ptr %77, ptr %5, align 8, !tbaa !214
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
  br i1 %113, label %40, label %114, !llvm.loop !372

114:                                              ; preds = %109
  %115 = add nsw i32 %111, -1
  %116 = mul nuw nsw i32 %115, 6
  %117 = lshr i32 %96, %116
  %118 = trunc i32 %117 to i8
  %119 = and i8 %118, 63
  %120 = or disjoint i8 %119, -128
  store i8 %120, ptr %112, align 1, !tbaa !19
  br label %109, !llvm.loop !374

121:                                              ; preds = %24
  %122 = getelementptr inbounds nuw i8, ptr %26, i64 1
  store ptr %122, ptr %5, align 8, !tbaa !214
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %23
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_word(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #51 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = tail call fastcc signext i8 @json_next(ptr noundef %0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !214
  %7 = tail call i32 @strncmp(ptr noundef %6, ptr noundef nonnull %1, i64 noundef %3) #45
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 %3
  store ptr %10, ptr %5, align 8, !tbaa !214
  br label %11

11:                                               ; preds = %2, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_number(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !214
  %4 = load i8, ptr %3, align 1, !tbaa !19
  %5 = icmp eq i8 %4, 45
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store ptr %7, ptr %2, align 8, !tbaa !214
  br label %8

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %3, %1 ]
  %10 = tail call i64 @strspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.217) #45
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
  store ptr %16, ptr %2, align 8, !tbaa !214
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp ne i8 %17, 46
  br i1 %18, label %27, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 1
  store ptr %20, ptr %2, align 8, !tbaa !214
  %21 = tail call i64 @strspn(ptr noundef nonnull %20, ptr noundef nonnull @.str.217) #45
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  store ptr %25, ptr %2, align 8, !tbaa !214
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
  store ptr %31, ptr %2, align 8, !tbaa !214
  %32 = load i8, ptr %31, align 1, !tbaa !19
  switch i8 %32, label %35 [
    i8 43, label %33
    i8 45, label %33
  ]

33:                                               ; preds = %30, %30
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store ptr %34, ptr %2, align 8, !tbaa !214
  br label %35

35:                                               ; preds = %30, %33
  %36 = phi ptr [ %31, %30 ], [ %34, %33 ]
  %37 = tail call i64 @strspn(ptr noundef nonnull %36, ptr noundef nonnull @.str.217) #45
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 %37
  store ptr %41, ptr %2, align 8, !tbaa !214
  br label %42

42:                                               ; preds = %27, %40
  %43 = phi i1 [ false, %40 ], [ %18, %27 ]
  ret i1 %43
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @text_time(ptr noundef %0) unnamed_addr #35 {
  %2 = alloca [6 x i64], align 16
  %3 = alloca ptr, align 8
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 48, i1 noundef zeroext false)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %5, i8 0, i64 32, i1 false)
  store i64 1970, ptr %2, align 16
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 1, ptr %6, align 8
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 1, ptr %7, align 16
  br label %8

8:                                                ; preds = %19, %1
  %9 = phi i64 [ %28, %19 ], [ 0, %1 ]
  %10 = phi ptr [ %27, %19 ], [ %0, %1 ]
  %11 = icmp eq i64 %9, 6
  br i1 %11, label %30, label %12

12:                                               ; preds = %8
  %13 = load i8, ptr %10, align 1, !tbaa !19
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %30, label %15

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %16 = call i64 @strtoll(ptr noundef nonnull %10, ptr noundef nonnull %3, i32 noundef 10)
  %17 = load ptr, ptr %3, align 8, !tbaa !15
  %18 = icmp eq ptr %17, %10
  br i1 %18, label %29, label %19

19:                                               ; preds = %15
  %20 = icmp eq i64 %9, 0
  %21 = tail call i64 @llvm.abs.i64(i64 %16, i1 true)
  %22 = select i1 %20, i64 %16, i64 %21
  %23 = getelementptr inbounds nuw i64, ptr %2, i64 %9
  store i64 %22, ptr %23, align 8, !tbaa !20
  %24 = load i8, ptr %17, align 1, !tbaa !19
  %25 = icmp ne i8 %24, 0
  %26 = zext i1 %25 to i64
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %28 = add nuw nsw i64 %9, 1
  br label %8, !llvm.loop !375

29:                                               ; preds = %15
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %30

30:                                               ; preds = %12, %8, %29
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) %2, i64 noundef 48, i1 noundef false) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i32 @json_code(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !214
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
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

27:                                               ; preds = %22, %20, %15
  %28 = phi i32 [ %23, %22 ], [ %21, %20 ], [ %16, %15 ]
  %29 = shl i32 %7, 4
  %30 = add i32 %28, %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !214
  %32 = add nuw nsw i32 %6, 1
  br label %4, !llvm.loop !376
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_skip(ptr noundef nonnull %0) unnamed_addr #35 {
  %2 = tail call fastcc signext i8 @json_next(ptr noundef %0)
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
  %7 = load ptr, ptr %6, align 8, !tbaa !214
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !214
  tail call fastcc void @json_enter(ptr noundef %0)
  %9 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 93)
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %12 = load i32, ptr %11, align 4, !tbaa !217
  %13 = add nsw i32 %12, -1
  store i32 %13, ptr %11, align 4, !tbaa !217
  br label %44

14:                                               ; preds = %5, %14
  tail call fastcc void @json_skip(ptr noundef %0)
  %15 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef signext 93)
  br i1 %15, label %14, label %44, !llvm.loop !377

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !214
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store ptr %19, ptr %17, align 8, !tbaa !214
  tail call fastcc void @json_enter(ptr noundef %0)
  %20 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 125)
  br i1 %20, label %21, label %25

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %23 = load i32, ptr %22, align 4, !tbaa !217
  %24 = add nsw i32 %23, -1
  store i32 %24, ptr %22, align 4, !tbaa !217
  br label %44

25:                                               ; preds = %16, %30
  %26 = tail call fastcc signext i8 @json_next(ptr noundef %0)
  %27 = tail call fastcc ptr @json_text(ptr noundef %0)
  %28 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef signext 58)
  br i1 %28, label %30, label %29

29:                                               ; preds = %25
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

30:                                               ; preds = %25
  tail call fastcc void @json_skip(ptr noundef %0)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef signext 125)
  br i1 %31, label %25, label %44, !llvm.loop !378

32:                                               ; preds = %1
  %33 = add i8 %2, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %37

35:                                               ; preds = %1, %32
  %36 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  br label %44

37:                                               ; preds = %32
  %38 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.169)
  br i1 %38, label %44, label %39

39:                                               ; preds = %37
  %40 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.170)
  br i1 %40, label %44, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.195)
  br i1 %42, label %44, label %43

43:                                               ; preds = %41
  tail call fastcc void @json_broken(ptr noundef %0) #60
  unreachable

44:                                               ; preds = %30, %14, %3, %37, %39, %41, %35, %21, %10
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @without_password(ptr noundef %0) unnamed_addr #35 {
  %2 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.250) #45
  %3 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %0, i32 noundef 64) #45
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
define internal fastcc void @pg_do(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  %5 = tail call fastcc ptr @pg_run(ptr noundef %0, ptr noundef %1, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.251, i1 noundef zeroext false, i32 noundef %2)
  tail call void %4(ptr noundef %5) #45
  ret void
}

declare ptr @dlopen(ptr noundef, i32 noundef) local_unnamed_addr #10

declare ptr @dlsym(ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @database_problem(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) unnamed_addr #37 {
  %4 = load ptr, ptr @sql_errmsg, align 8, !tbaa !190
  %5 = tail call ptr %4(ptr noundef %0) #45
  %6 = tail call ptr @rt_copy(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %1, ptr noundef %6)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #60
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @pg_value(i64 noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = alloca [40 x i8], align 16
  %4 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.196)
  br i1 %4, label %5, label %8

5:                                                ; preds = %2
  %6 = inttoptr i64 %0 to ptr
  %7 = tail call fastcc ptr @time_text(ptr noundef %6)
  br label %26

8:                                                ; preds = %2
  %9 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.191)
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = inttoptr i64 %0 to ptr
  br label %26

12:                                               ; preds = %8
  %13 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.193)
  br i1 %13, label %14, label %18

14:                                               ; preds = %12
  %15 = and i64 %0, 1
  %16 = icmp eq i64 %15, 0
  %17 = select i1 %16, ptr @.str.280, ptr @.str.279
  br label %26

18:                                               ; preds = %12
  %19 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.194)
  br i1 %19, label %20, label %24

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %21 = bitcast i64 %0 to double
  %22 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 40, ptr noundef nonnull @.str.281, double noundef %21)
  %23 = call ptr @rt_copy(ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %26

24:                                               ; preds = %18
  %25 = tail call ptr @rt_int_text(i64 noundef %0)
  br label %26

26:                                               ; preds = %24, %20, %14, %10, %5
  %27 = phi ptr [ %7, %5 ], [ %11, %10 ], [ %17, %14 ], [ %23, %20 ], [ %25, %24 ]
  ret ptr %27
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_rows(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #35 {
  %3 = tail call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %5

5:                                                ; preds = %79, %2
  %6 = phi i32 [ 0, %2 ], [ %81, %79 ]
  %7 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !190
  %8 = tail call i32 %7(ptr noundef %1) #45
  %9 = icmp slt i32 %6, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %5
  %11 = load ptr, ptr @pg_PQclear, align 8, !tbaa !190
  tail call void %11(ptr noundef %1) #45
  ret ptr %3

12:                                               ; preds = %5
  %13 = load ptr, ptr %4, align 8, !tbaa !235
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !207
  %16 = shl i64 %15, 3
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %19 = ptrtoint ptr %13 to i64
  br label %20

20:                                               ; preds = %77, %12
  %21 = phi i64 [ %78, %77 ], [ 0, %12 ]
  %22 = load i64, ptr %14, align 8, !tbaa !207
  %23 = icmp sgt i64 %22, %21
  br i1 %23, label %24, label %79

24:                                               ; preds = %20
  %25 = load ptr, ptr %18, align 8, !tbaa !209
  %26 = getelementptr inbounds nuw %struct.Field, ptr %25, i64 %21
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !199
  %29 = load ptr, ptr @pg_PQgetisnull, align 8, !tbaa !190
  %30 = trunc nuw nsw i64 %21 to i32
  %31 = tail call i32 %29(ptr noundef %1, i32 noundef %6, i32 noundef %30) #45
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %56, label %33

33:                                               ; preds = %24
  %34 = load ptr, ptr %18, align 8, !tbaa !209
  %35 = getelementptr inbounds nuw %struct.Field, ptr %34, i64 %21
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load i8, ptr %36, align 8, !tbaa !200, !range !223, !noundef !224
  %38 = trunc nuw i8 %37 to i1
  br i1 %38, label %39, label %46

39:                                               ; preds = %33
  %40 = load ptr, ptr @set_default, align 8, !tbaa !190
  %41 = load ptr, ptr @shapes, align 8, !tbaa !191
  %42 = ptrtoint ptr %41 to i64
  %43 = sub i64 %19, %42
  %44 = sdiv exact i64 %43, 24
  %45 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  tail call void %40(i64 noundef %44, i64 noundef %21, ptr noundef %45) #45
  br label %77

46:                                               ; preds = %33
  %47 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.191)
  br i1 %47, label %48, label %50

48:                                               ; preds = %46
  %49 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %49, align 8, !tbaa !20
  br label %77

50:                                               ; preds = %46
  %51 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.196)
  br i1 %51, label %52, label %77

52:                                               ; preds = %50
  %53 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %54 = ptrtoint ptr %53 to i64
  %55 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %54, ptr %55, align 8, !tbaa !20
  br label %77

56:                                               ; preds = %24
  %57 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !190
  %58 = tail call ptr %57(ptr noundef %1, i32 noundef %6, i32 noundef %30) #45
  %59 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.196)
  br i1 %59, label %60, label %64

60:                                               ; preds = %56
  %61 = tail call fastcc ptr @text_time(ptr noundef %58)
  %62 = ptrtoint ptr %61 to i64
  %63 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %62, ptr %63, align 8, !tbaa !20
  br label %77

64:                                               ; preds = %56
  %65 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.191)
  br i1 %65, label %66, label %70

66:                                               ; preds = %64
  %67 = tail call ptr @rt_copy(ptr noundef %58)
  %68 = ptrtoint ptr %67 to i64
  %69 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %68, ptr %69, align 8, !tbaa !20
  br label %77

70:                                               ; preds = %64
  %71 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.194)
  %72 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  br i1 %71, label %73, label %75

73:                                               ; preds = %70
  %74 = tail call double @"\01_strtod"(ptr noundef %58, ptr noundef null) #45
  store double %74, ptr %72, align 1
  br label %77

75:                                               ; preds = %70
  %76 = tail call i64 @strtoll(ptr noundef captures(none) %58, ptr noundef null, i32 noundef 10)
  store i64 %76, ptr %72, align 8, !tbaa !20
  br label %77

77:                                               ; preds = %75, %73, %66, %60, %52, %50, %48, %39
  %78 = add nuw nsw i64 %21, 1
  br label %20, !llvm.loop !379

79:                                               ; preds = %20
  %80 = ptrtoint ptr %17 to i64
  tail call void @rt_list_add(ptr noundef %3, i64 noundef %80)
  %81 = add nuw nsw i32 %6, 1
  br label %5, !llvm.loop !380
}

declare ptr @mkdtemp(ptr noundef) local_unnamed_addr #10

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @refused(ptr noundef captures(address) initializes((72, 73)) %0, i32 noundef range(i32 400, 502) %1) unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %3, align 8, !tbaa !295
  %4 = zext nneg i32 %1 to i64
  %5 = tail call fastcc ptr @reason(i64 noundef %4)
  tail call fastcc void @answer(ptr noundef %0, i64 noundef %4, ptr noundef nonnull %5, ptr noundef null)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @read_pairs(ptr noundef readonly captures(address) %0, i64 noundef %1, ptr noundef captures(none) %2) unnamed_addr #35 {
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
  br label %7, !llvm.loop !381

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
  br label %19, !llvm.loop !382

28:                                               ; preds = %19, %22
  %29 = phi i64 [ %8, %19 ], [ %20, %22 ]
  %30 = icmp ult i64 %20, %8
  %31 = tail call fastcc ptr @decoded(ptr noundef %18, i64 noundef %29, i1 noundef zeroext true)
  br i1 %30, label %32, label %38

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 %29
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %35 = xor i64 %29, -1
  %36 = add i64 %8, %35
  %37 = tail call fastcc ptr @decoded(ptr noundef nonnull %34, i64 noundef %36, i1 noundef zeroext true)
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
  br label %4, !llvm.loop !383

52:                                               ; preds = %38, %4
  ret i1 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoull(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #19

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef ptr @header_part(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = tail call ptr @rt_lower(ptr noundef %0)
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  br label %5

5:                                                ; preds = %19, %2
  %6 = phi ptr [ %3, %2 ], [ %12, %19 ]
  %7 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %6, i32 noundef 59) #45
  %8 = icmp eq ptr %7, null
  br i1 %8, label %37, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %11 = tail call i64 @strspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.10) #45
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %13 = tail call i32 @strncmp(ptr noundef nonnull %12, ptr noundef nonnull %1, i64 noundef %4) #45
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %19

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 %4
  %17 = load i8, ptr %16, align 1, !tbaa !19
  %18 = icmp eq i8 %17, 61
  br i1 %18, label %20, label %19

19:                                               ; preds = %15, %9
  br label %5, !llvm.loop !384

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
  %31 = tail call i64 @strcspn(ptr noundef nonnull %30, ptr noundef nonnull @.str.2)
  %32 = tail call fastcc ptr @copy_part(ptr noundef nonnull %30, i64 noundef %31)
  br label %37

33:                                               ; preds = %20
  %34 = tail call i64 @strcspn(ptr noundef nonnull %26, ptr noundef nonnull @.str.365)
  %35 = tail call fastcc ptr @copy_part(ptr noundef nonnull %26, i64 noundef %34)
  %36 = tail call ptr @rt_trim(ptr noundef %35)
  br label %37

37:                                               ; preds = %5, %29, %33
  %38 = phi ptr [ %36, %33 ], [ %32, %29 ], [ null, %5 ]
  ret ptr %38
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @keep_upload(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i64 noundef %4) unnamed_addr #35 {
  %6 = alloca [1136 x i8], align 16
  %7 = load i8, ptr @upload_folder, align 16, !tbaa !19
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %9, label %16

9:                                                ; preds = %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) @upload_folder, ptr noundef nonnull align 1 dereferenceable(16) @.str.373, i64 16, i1 false)
  %10 = tail call ptr @mkdtemp(ptr noundef nonnull @upload_folder) #45
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  store i8 0, ptr @upload_folder, align 16, !tbaa !19
  br label %63

13:                                               ; preds = %9
  %14 = load i8, ptr @upload_folder, align 16, !tbaa !19
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %63, label %16

16:                                               ; preds = %13, %5
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %17 = load i64, ptr @keep_upload.count, align 8, !tbaa !20
  %18 = add i64 %17, 1
  store i64 %18, ptr @keep_upload.count, align 8, !tbaa !20
  %19 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 1136, ptr noundef nonnull @.str.374, ptr noundef nonnull @upload_folder, i64 noundef %18)
  %20 = call ptr @"\01_fopen"(ptr noundef nonnull %6, ptr noundef nonnull @.str.29) #45
  %21 = icmp eq ptr %20, null
  br i1 %21, label %28, label %22

22:                                               ; preds = %16
  %23 = call i64 @"\01_fwrite"(ptr noundef %3, i64 noundef 1, i64 noundef %4, ptr noundef nonnull %20) #45
  %24 = icmp eq i64 %23, %4
  %25 = call i32 @fclose(ptr noundef nonnull %20)
  %26 = icmp eq i32 %25, 0
  %27 = select i1 %26, i1 %24, i1 false
  br label %28

28:                                               ; preds = %16, %22
  %29 = phi i1 [ %27, %22 ], [ false, %16 ]
  %30 = load i32, ptr @upload_count, align 4, !tbaa !6
  %31 = load i32, ptr @upload_room, align 4, !tbaa !6
  %32 = icmp eq i32 %30, %31
  %33 = load ptr, ptr @upload_files, align 8, !tbaa !157
  br i1 %32, label %34, label %42

34:                                               ; preds = %28
  %35 = shl nsw i32 %30, 1
  %36 = add nsw i32 %35, 8
  store i32 %36, ptr @upload_room, align 4, !tbaa !6
  %37 = sext i32 %36 to i64
  %38 = shl nsw i64 %37, 3
  %39 = call ptr @realloc(ptr noundef %33, i64 noundef %38) #63
  store ptr %39, ptr @upload_files, align 8, !tbaa !157
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %42

41:                                               ; preds = %34
  call fastcc void @out_of_memory() #60
  unreachable

42:                                               ; preds = %34, %28
  %43 = phi ptr [ %39, %34 ], [ %33, %28 ]
  %44 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %6) #45
  %45 = add i64 %44, 1
  %46 = call ptr @malloc(i64 noundef %45) #64
  %47 = sext i32 %30 to i64
  %48 = getelementptr inbounds ptr, ptr %43, i64 %47
  store ptr %46, ptr %48, align 8, !tbaa !15
  %49 = icmp eq ptr %46, null
  br i1 %49, label %50, label %51

50:                                               ; preds = %42
  call fastcc void @out_of_memory() #60
  unreachable

51:                                               ; preds = %42
  %52 = add nsw i32 %30, 1
  store i32 %52, ptr @upload_count, align 4, !tbaa !6
  %53 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %46, ptr noundef nonnull dereferenceable(1) %6)
  br i1 %29, label %54, label %61

54:                                               ; preds = %51
  %55 = call fastcc ptr @rt_alloc(i64 noundef 40, i1 noundef zeroext true)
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
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %63

63:                                               ; preds = %12, %13, %61
  %64 = phi ptr [ %62, %61 ], [ null, %13 ], [ null, %12 ]
  ret ptr %64
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @decoded(ptr noundef readonly captures(address) %0, i64 noundef %1, i1 noundef zeroext %2) unnamed_addr #35 {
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
  %12 = load i8, ptr %8, align 1, !tbaa !19
  %13 = icmp eq i8 %12, 37
  br i1 %13, label %18, label %14

14:                                               ; preds = %11
  %15 = icmp eq i8 %12, 43
  %16 = and i1 %2, %15
  %17 = select i1 %16, i8 32, i8 %12
  store i8 %17, ptr %9, align 1, !tbaa !19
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
  %26 = load i8, ptr %23, align 1, !tbaa !19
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
  br label %18, !llvm.loop !385

46:                                               ; preds = %18
  %47 = icmp eq i32 %20, 0
  br i1 %47, label %56, label %48

48:                                               ; preds = %46
  %49 = trunc i32 %20 to i8
  store i8 %49, ptr %9, align 1, !tbaa !19
  %50 = getelementptr inbounds nuw i8, ptr %8, i64 2
  br label %51

51:                                               ; preds = %48, %14
  %52 = phi ptr [ %8, %14 ], [ %50, %48 ]
  %53 = getelementptr inbounds nuw i8, ptr %9, i64 1
  %54 = getelementptr inbounds nuw i8, ptr %52, i64 1
  br label %7, !llvm.loop !386

55:                                               ; preds = %7
  store i8 0, ptr %9, align 1, !tbaa !19
  br label %56

56:                                               ; preds = %46, %22, %35, %55
  %57 = phi ptr [ %5, %55 ], [ null, %22 ], [ null, %35 ], [ null, %46 ]
  ret ptr %57
}

; Function Attrs: minsize nofree norecurse nounwind memory(argmem: read) uwtable
define internal fastcc noundef ptr @find_bytes(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) unnamed_addr #52 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #45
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
  %15 = tail call i32 @memcmp(ptr noundef nonnull %10, ptr noundef nonnull %2, i64 noundef %4)
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %19, label %17

17:                                               ; preds = %9, %14
  %18 = add i64 %6, 1
  br label %5, !llvm.loop !387

19:                                               ; preds = %14, %5
  %20 = phi ptr [ null, %5 ], [ %10, %14 ]
  ret ptr %20
}

declare i64 @"\01_send"(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #10

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @tls_waits(ptr noundef captures(none) initializes((89, 90)) %0, i32 noundef range(i32 2, 1) %1) unnamed_addr #35 {
  %3 = load ptr, ptr @tls_SSL_get_error, align 8, !tbaa !190
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %5 = load ptr, ptr %4, align 8, !tbaa !333
  %6 = tail call i32 %3(ptr noundef %5, i32 noundef %1) #45
  %7 = icmp eq i32 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 89
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !337
  %10 = and i32 %6, -2
  %11 = icmp eq i32 %10, 2
  ret i1 %11
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @would_wait() unnamed_addr #35 {
  %1 = tail call ptr @__error() #45
  %2 = load i32, ptr %1, align 4, !tbaa !6
  %3 = icmp eq i32 %2, 35
  br i1 %3, label %12, label %4

4:                                                ; preds = %0
  %5 = tail call ptr @__error() #45
  %6 = load i32, ptr %5, align 4, !tbaa !6
  %7 = icmp eq i32 %6, 35
  br i1 %7, label %12, label %8

8:                                                ; preds = %4
  %9 = tail call ptr @__error() #45
  %10 = load i32, ptr %9, align 4, !tbaa !6
  %11 = icmp eq i32 %10, 4
  br label %12

12:                                               ; preds = %8, %4, %0
  %13 = phi i1 [ true, %4 ], [ true, %0 ], [ %11, %8 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer_data(ptr noundef captures(address) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(address_is_null) %4) unnamed_addr #35 {
  %6 = alloca [128 x i8], align 16
  %7 = alloca [300 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = trunc i64 %1 to i32
  %10 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.376, i32 noundef %9)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  %11 = call fastcc ptr @reason(i64 noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %11)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.119)
  %12 = icmp eq ptr %4, null
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 24
  br i1 %12, label %19, label %14

14:                                               ; preds = %5, %28
  %15 = phi i64 [ %17, %28 ], [ -1, %5 ]
  %16 = add nsw i64 %15, 1
  %17 = call i64 @rt_map_next(ptr noundef nonnull %4, i64 noundef %16)
  %18 = icmp sgt i64 %17, -1
  br i1 %18, label %20, label %19

19:                                               ; preds = %14, %5
  switch i64 %1, label %64 [
    i64 304, label %68
    i64 204, label %68
  ]

20:                                               ; preds = %14
  %21 = load ptr, ptr %13, align 8, !tbaa !111
  %22 = getelementptr inbounds nuw %struct.Entry, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !114
  %24 = inttoptr i64 %23 to ptr
  %25 = call ptr @rt_lower(ptr noundef %24)
  %26 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(15) @.str.349) #45
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %29

28:                                               ; preds = %59, %20, %29, %32
  br label %14, !llvm.loop !388

29:                                               ; preds = %20
  %30 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.362) #45
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %28, label %32

32:                                               ; preds = %29
  %33 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(18) @.str.348) #45
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %28, label %35

35:                                               ; preds = %32
  %36 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.312) #45
  %37 = icmp eq i32 %36, 0
  %38 = load ptr, ptr %13, align 8, !tbaa !111
  %39 = getelementptr inbounds nuw %struct.Entry, ptr %38, i64 %17
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !122
  %42 = inttoptr i64 %41 to ptr
  br label %43

43:                                               ; preds = %59, %35
  %44 = phi ptr [ %42, %35 ], [ %63, %59 ]
  br i1 %37, label %45, label %47

45:                                               ; preds = %43
  %46 = call i64 @strcspn(ptr noundef %44, ptr noundef nonnull @.str.6)
  br label %49

47:                                               ; preds = %43
  %48 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %44) #45
  br label %49

49:                                               ; preds = %47, %45
  %50 = phi i64 [ %46, %45 ], [ %48, %47 ]
  %51 = load ptr, ptr %13, align 8, !tbaa !111
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %17
  %53 = load i64, ptr %52, align 8, !tbaa !114
  %54 = inttoptr i64 %53 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %54)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.5)
  call fastcc void @put(ptr noundef nonnull %8, ptr noundef %44, i64 noundef %50)
  %55 = load i8, ptr @through_https, align 1, !range !223
  %56 = trunc nuw i8 %55 to i1
  %57 = select i1 %37, i1 %56, i1 false
  br i1 %57, label %58, label %59

58:                                               ; preds = %49
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.377)
  br label %59

59:                                               ; preds = %58, %49
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.119)
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %50
  %61 = load i8, ptr %60, align 1, !tbaa !19
  %62 = icmp eq i8 %61, 0
  %63 = getelementptr i8, ptr %60, i64 1
  br i1 %62, label %28, label %43

64:                                               ; preds = %19
  br i1 %12, label %67, label %65

65:                                               ; preds = %64
  %66 = call fastcc zeroext i1 @has_header(ptr noundef nonnull %4, ptr noundef nonnull @.str.87)
  br i1 %66, label %68, label %67

67:                                               ; preds = %65, %64
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.378)
  br label %68

68:                                               ; preds = %19, %19, %67, %65
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.379)
  %69 = load ptr, ptr @asking, align 8, !tbaa !290
  %70 = icmp eq ptr %0, %69
  br i1 %70, label %71, label %84

71:                                               ; preds = %68
  %72 = call fastcc ptr @allowed_origin()
  %73 = icmp eq ptr %72, null
  br i1 %73, label %84, label %74

74:                                               ; preds = %71
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.380)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %72)
  %75 = load i8, ptr %72, align 1
  %76 = icmp eq i8 %75, 42
  br i1 %76, label %77, label %82

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %79 = load i8, ptr %78, align 1
  %80 = icmp eq i8 %79, 0
  %81 = select i1 %80, ptr @.str.119, ptr @.str.381
  br label %82

82:                                               ; preds = %74, %77
  %83 = phi ptr [ @.str.381, %74 ], [ %81, %77 ]
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %83)
  br label %84

84:                                               ; preds = %68, %82, %71
  %85 = load i8, ptr @logs_requests, align 1, !tbaa !30, !range !223, !noundef !224
  %86 = trunc nuw i8 %85 to i1
  br i1 %86, label %87, label %104

87:                                               ; preds = %84
  %88 = load ptr, ptr @asking, align 8, !tbaa !290
  %89 = icmp eq ptr %0, %88
  %90 = load i8, ptr @asked_method, align 16
  %91 = icmp ne i8 %90, 0
  %92 = select i1 %89, i1 %91, i1 false
  %93 = icmp sgt i64 %1, 199
  %94 = and i1 %93, %92
  br i1 %94, label %95, label %104

95:                                               ; preds = %87
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %96 = call fastcc i64 @milliseconds()
  %97 = load i64, ptr @asked_at, align 8, !tbaa !20
  %98 = sub i64 %96, %97
  %99 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.382, ptr noundef nonnull @asked_method, ptr noundef nonnull @asked_path, i32 noundef %9, i64 noundef %98)
  %100 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %101 = call i32 @"\01_fputs"(ptr noundef nonnull %7, ptr noundef %100) #45
  %102 = load ptr, ptr @__stdoutp, align 8, !tbaa !17
  %103 = call i32 @fflush(ptr noundef %102)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %104

104:                                              ; preds = %95, %87, %84
  switch i64 %1, label %105 [
    i64 304, label %107
    i64 204, label %107
  ]

105:                                              ; preds = %104
  %106 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.383, i64 noundef %3)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  br label %107

107:                                              ; preds = %104, %104, %105
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %109 = load i8, ptr %108, align 8, !tbaa !295, !range !223, !noundef !224
  %110 = trunc nuw i8 %109 to i1
  %111 = select i1 %110, ptr @.str.384, ptr @.str.119
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %111)
  switch i64 %1, label %112 [
    i64 304, label %119
    i64 204, label %119
  ]

112:                                              ; preds = %107
  %113 = load ptr, ptr @asking, align 8, !tbaa !290
  %114 = icmp eq ptr %0, %113
  %115 = load i8, ptr @asking_head, align 1, !range !223
  %116 = trunc nuw i8 %115 to i1
  %117 = select i1 %114, i1 %116, i1 false
  br i1 %117, label %119, label %118

118:                                              ; preds = %112
  call fastcc void @put(ptr noundef nonnull %8, ptr noundef %2, i64 noundef %3)
  br label %119

119:                                              ; preds = %107, %107, %112, %118
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  ret void
}

declare i64 @"\01_recv"(i32 noundef, ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #10

declare i32 @"\01_accept"(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

declare i32 @clock_gettime(i32 noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #53

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.bswap.i16(i16) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #54

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias returned writeonly, ptr noalias readonly captures(none)) local_unnamed_addr #55

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #56

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #54

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcat(ptr noalias returned, ptr noalias readonly captures(none)) #55

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr noundef captures(none), i64 noundef, ptr noundef readonly captures(none), ptr noundef) #57

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #53

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #55

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare ptr @llvm.load.relative.i64(ptr, i64) #58

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { returns_twice "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nocallback nofree nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #26 = { noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #33 = { nofree nounwind memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { minsize nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { cold minsize noinline noreturn nounwind optsize uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #38 = { minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { nounwind }
attributes #46 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #47 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized,aligned") allocsize(1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #48 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #49 = { nofree "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #50 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #51 = { minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #52 = { minsize nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #53 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #54 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #55 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #56 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #57 = { nofree nounwind }
attributes #58 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #59 = { nounwind returns_twice }
attributes #60 = { cold noreturn }
attributes #61 = { noreturn nounwind }
attributes #62 = { cold noreturn nounwind }
attributes #63 = { allocsize(1) }
attributes #64 = { allocsize(0) }
attributes #65 = { allocsize(0,1) }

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
!18 = !{!"p1 _ZTS7__sFILE", !12, i64 0}
!19 = !{!8, !8, i64 0}
!20 = !{!21, !21, i64 0}
!21 = !{!"long long", !8, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"short", !8, i64 0}
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{!27, !27, i64 0}
!27 = !{!"long", !8, i64 0}
!28 = !{!29, !29, i64 0}
!29 = !{!"any p2 pointer", !12, i64 0}
!30 = !{!31, !31, i64 0}
!31 = !{!"_Bool", !8, i64 0}
!32 = !{!33, !16, i64 40}
!33 = !{!"Block", !34, i64 0, !27, i64 8, !27, i64 16, !27, i64 24, !31, i64 32, !16, i64 40, !16, i64 48}
!34 = !{!"p1 _ZTS5Block", !12, i64 0}
!35 = !{!33, !16, i64 48}
!36 = !{!34, !34, i64 0}
!37 = !{!33, !34, i64 0}
!38 = !{!39, !39, i64 0}
!39 = !{!"p2 _ZTS5Block", !29, i64 0}
!40 = distinct !{!40, !25}
!41 = distinct !{!41, !25}
!42 = !{!43, !43, i64 0}
!43 = !{!"p1 _ZTS4Cell", !12, i64 0}
!44 = !{!45, !43, i64 0}
!45 = !{!"Cell", !43, i64 0}
!46 = distinct !{!46, !47}
!47 = !{!"llvm.loop.unroll.disable"}
!48 = distinct !{!48, !25}
!49 = distinct !{!49, !25}
!50 = distinct !{!50, !25, !51, !52}
!51 = !{!"llvm.loop.isvectorized", i32 1}
!52 = !{!"llvm.loop.unroll.runtime.disable"}
!53 = distinct !{!53, !25, !52, !51}
!54 = distinct !{!54, !25}
!55 = distinct !{!55, !25}
!56 = distinct !{!56, !25, !51, !52}
!57 = distinct !{!57, !25, !52, !51}
!58 = distinct !{!58, !25}
!59 = distinct !{!59, !47}
!60 = distinct !{!60, !25}
!61 = distinct !{!61, !25}
!62 = distinct !{!62, !25}
!63 = distinct !{!63, !25}
!64 = distinct !{!64, !25, !51, !52}
!65 = distinct !{!65, !25, !52, !51}
!66 = distinct !{!66, !25}
!67 = distinct !{!67, !25}
!68 = distinct !{!68, !25}
!69 = distinct !{!69, !25}
!70 = distinct !{!70, !25}
!71 = distinct !{!71, !25}
!72 = !{!73, !21, i64 24}
!73 = !{!"List", !21, i64 0, !21, i64 8, !74, i64 16, !21, i64 24}
!74 = !{!"p1 long long", !12, i64 0}
!75 = !{!74, !74, i64 0}
!76 = !{!73, !21, i64 0}
!77 = !{!73, !74, i64 16}
!78 = !{!73, !21, i64 8}
!79 = distinct !{!79, !25}
!80 = distinct !{!80, !25}
!81 = distinct !{!81, !25}
!82 = distinct !{!82, !25}
!83 = distinct !{!83, !25}
!84 = distinct !{!84, !25}
!85 = distinct !{!85, !25, !86}
!86 = !{!"llvm.loop.peeled.count", i32 1}
!87 = distinct !{!87, !25, !86}
!88 = distinct !{!88, !25}
!89 = distinct !{!89, !25, !51, !52}
!90 = distinct !{!90, !25, !52, !51}
!91 = distinct !{!91, !25, !51, !52}
!92 = distinct !{!92, !25, !52, !51}
!93 = distinct !{!93, !25}
!94 = distinct !{!94, !25}
!95 = distinct !{!95, !25}
!96 = distinct !{!96, !25}
!97 = distinct !{!97, !25}
!98 = distinct !{!98, !25}
!99 = distinct !{!99, !25}
!100 = distinct !{!100, !25}
!101 = distinct !{!101, !25}
!102 = !{!103, !21, i64 48}
!103 = !{!"Map", !21, i64 0, !21, i64 8, !21, i64 16, !104, i64 24, !105, i64 32, !21, i64 40, !21, i64 48, !21, i64 56}
!104 = !{!"p1 _ZTS5Entry", !12, i64 0}
!105 = !{!"p1 int", !12, i64 0}
!106 = !{!103, !21, i64 56}
!107 = distinct !{!107, !25}
!108 = !{!103, !21, i64 0}
!109 = !{!103, !105, i64 32}
!110 = !{!103, !21, i64 40}
!111 = !{!103, !104, i64 24}
!112 = !{!113, !21, i64 16}
!113 = !{!"Entry", !21, i64 0, !21, i64 8, !21, i64 16}
!114 = !{!113, !21, i64 0}
!115 = !{!103, !21, i64 8}
!116 = !{!103, !21, i64 16}
!117 = distinct !{!117, !25}
!118 = !{i64 0, i64 8, !20, i64 8, i64 8, !20, i64 16, i64 8, !20}
!119 = distinct !{!119, !25}
!120 = distinct !{!120, !25}
!121 = distinct !{!121, !25}
!122 = !{!113, !21, i64 8}
!123 = distinct !{!123, !25}
!124 = distinct !{!124, !25}
!125 = distinct !{!125, !25}
!126 = distinct !{!126, !25}
!127 = distinct !{!127, !25}
!128 = distinct !{!128, !25}
!129 = distinct !{!129, !25}
!130 = distinct !{!130, !25}
!131 = distinct !{!131, !25}
!132 = distinct !{!132, !25, !51, !52}
!133 = distinct !{!133, !25, !52, !51}
!134 = distinct !{!134, !25}
!135 = distinct !{!135, !25}
!136 = distinct !{!136, !25, !86}
!137 = distinct !{!137, !25}
!138 = distinct !{!138, !25}
!139 = distinct !{!139, !25, !51, !52}
!140 = distinct !{!140, !25, !52, !51}
!141 = distinct !{!141, !25}
!142 = distinct !{!142, !25, !51, !52}
!143 = distinct !{!143, !25, !52, !51}
!144 = distinct !{!144, !25}
!145 = !{!146, !23, i64 4}
!146 = !{!"stat", !7, i64 0, !23, i64 4, !23, i64 6, !21, i64 8, !7, i64 16, !7, i64 20, !7, i64 24, !147, i64 32, !147, i64 48, !147, i64 64, !147, i64 80, !21, i64 96, !21, i64 104, !7, i64 112, !7, i64 116, !7, i64 120, !7, i64 124, !8, i64 128}
!147 = !{!"timespec", !27, i64 0, !27, i64 8}
!148 = distinct !{!148, !25}
!149 = distinct !{!149, !25}
!150 = distinct !{!150, !25}
!151 = distinct !{!151, !25}
!152 = distinct !{!152, !25}
!153 = distinct !{!153, !25}
!154 = distinct !{!154, !25}
!155 = distinct !{!155, !25}
!156 = distinct !{!156, !25}
!157 = !{!158, !158, i64 0}
!158 = !{!"p2 omnipotent char", !29, i64 0}
!159 = distinct !{!159, !25}
!160 = !{!161, !12, i64 0}
!161 = !{!"Launch", !12, i64 0, !7, i64 8, !158, i64 16, !7, i64 24}
!162 = !{!161, !7, i64 8}
!163 = !{!161, !158, i64 16}
!164 = !{!161, !7, i64 24}
!165 = !{!166, !166, i64 0}
!166 = !{!"p1 _ZTS17_opaque_pthread_t", !12, i64 0}
!167 = distinct !{!167, !25}
!168 = distinct !{!168, !25, !51, !52}
!169 = distinct !{!169, !25, !52, !51}
!170 = !{!147, !27, i64 0}
!171 = !{!147, !27, i64 8}
!172 = distinct !{!172, !25}
!173 = !{!174, !7, i64 12}
!174 = !{!"tm", !7, i64 0, !7, i64 4, !7, i64 8, !7, i64 12, !7, i64 16, !7, i64 20, !7, i64 24, !7, i64 28, !7, i64 32, !27, i64 40, !16, i64 48}
!175 = !{!174, !7, i64 8}
!176 = !{!174, !7, i64 4}
!177 = !{!174, !7, i64 0}
!178 = distinct !{!178, !25}
!179 = !{!180, !21, i64 104}
!180 = !{!"Sha", !8, i64 0, !8, i64 32, !27, i64 96, !21, i64 104}
!181 = !{!180, !27, i64 96}
!182 = distinct !{!182, !25}
!183 = distinct !{!183, !25}
!184 = distinct !{!184, !25}
!185 = distinct !{!185, !25}
!186 = !{i64 0, i64 32, !19, i64 32, i64 64, !19, i64 96, i64 8, !26, i64 104, i64 8, !20}
!187 = distinct !{!187, !25, !51, !52}
!188 = distinct !{!188, !25}
!189 = distinct !{!189, !25}
!190 = !{!12, !12, i64 0}
!191 = !{!192, !192, i64 0}
!192 = !{!"p1 _ZTS5Shape", !12, i64 0}
!193 = distinct !{!193, !25}
!194 = !{!195, !195, i64 0}
!195 = !{!"p1 _ZTS5Field", !12, i64 0}
!196 = distinct !{!196, !25}
!197 = !{!198, !16, i64 0}
!198 = !{!"Field", !16, i64 0, !16, i64 8, !31, i64 16}
!199 = !{!198, !16, i64 8}
!200 = !{!198, !31, i64 16}
!201 = distinct !{!201, !25}
!202 = !{!203, !16, i64 0}
!203 = !{!"Buffer", !16, i64 0, !27, i64 8, !27, i64 16}
!204 = distinct !{!204, !25}
!205 = distinct !{!205, !25}
!206 = distinct !{!206, !25}
!207 = !{!208, !21, i64 8}
!208 = !{!"Shape", !16, i64 0, !21, i64 8, !195, i64 16}
!209 = !{!208, !195, i64 16}
!210 = distinct !{!210, !25}
!211 = !{!203, !27, i64 8}
!212 = !{!213, !16, i64 0}
!213 = !{!"Reader", !16, i64 0, !16, i64 8, !16, i64 16, !7, i64 24, !7, i64 28}
!214 = !{!213, !16, i64 8}
!215 = !{!213, !16, i64 16}
!216 = !{!213, !7, i64 24}
!217 = !{!213, !7, i64 28}
!218 = distinct !{!218, !25}
!219 = distinct !{!219, !25}
!220 = !{!208, !16, i64 0}
!221 = distinct !{!221, !25}
!222 = distinct !{!222, !25}
!223 = !{i8 0, i8 2}
!224 = !{}
!225 = distinct !{!225, !25}
!226 = distinct !{!226, !25}
!227 = distinct !{!227, !25}
!228 = !{!229, !229, i64 0}
!229 = !{!"p1 _ZTS5Table", !12, i64 0}
!230 = !{!231, !232, i64 48}
!231 = !{!"Table", !229, i64 0, !16, i64 8, !12, i64 16, !192, i64 24, !21, i64 32, !16, i64 40, !232, i64 48}
!232 = !{!"p1 _ZTS4Link", !12, i64 0}
!233 = !{!231, !16, i64 8}
!234 = distinct !{!234, !25}
!235 = !{!231, !192, i64 24}
!236 = !{!232, !232, i64 0}
!237 = !{!238, !12, i64 0}
!238 = !{!"Link", !12, i64 0, !7, i64 8}
!239 = !{!231, !16, i64 40}
!240 = !{!231, !21, i64 32}
!241 = distinct !{!241, !25}
!242 = distinct !{!242, !25}
!243 = distinct !{!243, !25}
!244 = distinct !{!244, !25}
!245 = !{!231, !12, i64 16}
!246 = distinct !{!246, !25}
!247 = distinct !{!247, !25}
!248 = distinct !{!248, !25}
!249 = distinct !{!249, !25}
!250 = distinct !{!250, !25}
!251 = distinct !{!251, !25}
!252 = distinct !{!252, !25}
!253 = distinct !{!253, !25}
!254 = distinct !{!254, !25}
!255 = distinct !{!255, !25}
!256 = distinct !{!256, !25}
!257 = distinct !{!257, !25}
!258 = distinct !{!258, !25}
!259 = distinct !{!259, !25}
!260 = distinct !{!260, !25}
!261 = distinct !{!261, !25}
!262 = distinct !{!262, !25}
!263 = distinct !{!263, !25}
!264 = distinct !{!264, !25}
!265 = !{!238, !7, i64 8}
!266 = distinct !{!266, !25}
!267 = distinct !{!267, !25}
!268 = distinct !{!268, !25}
!269 = !{!270, !16, i64 8}
!270 = !{!"Response", !21, i64 0, !16, i64 8, !271, i64 16, !16, i64 24}
!271 = !{!"p1 _ZTS3Map", !12, i64 0}
!272 = !{!270, !16, i64 24}
!273 = !{!270, !271, i64 16}
!274 = !{!270, !21, i64 0}
!275 = distinct !{!275, !25}
!276 = distinct !{!276, !25}
!277 = distinct !{!277, !25}
!278 = distinct !{!278, !25}
!279 = distinct !{!279, !25}
!280 = !{!281, !8, i64 1}
!281 = !{!"sockaddr_in", !8, i64 0, !8, i64 1, !23, i64 2, !282, i64 4, !8, i64 8}
!282 = !{!"in_addr", !7, i64 0}
!283 = !{!281, !23, i64 2}
!284 = distinct !{!284, !25}
!285 = !{!203, !27, i64 16}
!286 = !{!287, !287, i64 0}
!287 = !{!"p1 _ZTS3Job", !12, i64 0}
!288 = distinct !{!288, !25}
!289 = distinct !{!289, !25}
!290 = !{!291, !291, i64 0}
!291 = !{!"p1 _ZTS10Connection", !12, i64 0}
!292 = !{!293, !27, i64 40}
!293 = !{!"Connection", !7, i64 0, !203, i64 8, !203, i64 32, !27, i64 56, !27, i64 64, !31, i64 72, !12, i64 80, !31, i64 88, !31, i64 89}
!294 = !{!293, !27, i64 16}
!295 = !{!293, !31, i64 72}
!296 = !{!293, !16, i64 8}
!297 = !{!298, !16, i64 0}
!298 = !{!"Request", !16, i64 0, !16, i64 8, !16, i64 16, !271, i64 24, !271, i64 32, !271, i64 40, !21, i64 48, !271, i64 56, !271, i64 64, !299, i64 72}
!299 = !{!"p1 _ZTS4List", !12, i64 0}
!300 = !{!298, !16, i64 16}
!301 = !{!298, !271, i64 24}
!302 = !{!298, !271, i64 32}
!303 = !{!298, !271, i64 40}
!304 = !{!298, !271, i64 56}
!305 = !{!298, !271, i64 64}
!306 = !{!298, !299, i64 72}
!307 = distinct !{!307, !25}
!308 = !{!298, !16, i64 8}
!309 = distinct !{!309, !25}
!310 = distinct !{!310, !25}
!311 = distinct !{!311, !25}
!312 = distinct !{!312, !25}
!313 = distinct !{!313, !25}
!314 = distinct !{!314, !25}
!315 = distinct !{!315, !25}
!316 = distinct !{!316, !25}
!317 = !{!298, !21, i64 48}
!318 = distinct !{!318, !25}
!319 = distinct !{!319, !25}
!320 = distinct !{!320, !25}
!321 = !{!322, !27, i64 16}
!322 = !{!"Job", !16, i64 0, !21, i64 8, !27, i64 16}
!323 = distinct !{!323, !25}
!324 = !{!322, !21, i64 8}
!325 = !{!271, !271, i64 0}
!326 = !{!299, !299, i64 0}
!327 = !{!322, !16, i64 0}
!328 = !{!329, !7, i64 0}
!329 = !{!"pollfd", !7, i64 0, !23, i64 4, !23, i64 6}
!330 = !{!329, !23, i64 4}
!331 = !{!293, !27, i64 64}
!332 = distinct !{!332, !25}
!333 = !{!293, !12, i64 80}
!334 = !{!293, !7, i64 0}
!335 = !{!293, !16, i64 32}
!336 = !{i64 0, i64 4, !6, i64 8, i64 8, !15, i64 16, i64 8, !26, i64 24, i64 8, !26, i64 32, i64 8, !15, i64 40, i64 8, !26, i64 48, i64 8, !26, i64 56, i64 8, !26, i64 64, i64 8, !26, i64 72, i64 1, !30, i64 80, i64 8, !190, i64 88, i64 1, !30, i64 89, i64 1, !30}
!337 = !{!293, !31, i64 89}
!338 = distinct !{!338, !25}
!339 = !{!329, !23, i64 6}
!340 = distinct !{!340, !25}
!341 = !{!293, !31, i64 88}
!342 = distinct !{!342, !25}
!343 = distinct !{!343, !25}
!344 = !{!293, !27, i64 56}
!345 = distinct !{!345, !25}
!346 = distinct !{!346, !25}
!347 = distinct !{!347, !25}
!348 = !{!146, !21, i64 96}
!349 = !{!146, !27, i64 48}
!350 = distinct !{!350, !25}
!351 = distinct !{!351, !25}
!352 = distinct !{!352, !25}
!353 = distinct !{!353, !25}
!354 = !{!33, !27, i64 8}
!355 = distinct !{!355, !25}
!356 = !{!33, !27, i64 16}
!357 = distinct !{!357, !47}
!358 = distinct !{!358, !25}
!359 = !{!33, !27, i64 24}
!360 = distinct !{!360, !25}
!361 = !{!33, !31, i64 32}
!362 = distinct !{!362, !25}
!363 = distinct !{!363, !25}
!364 = distinct !{!364, !25}
!365 = distinct !{!365, !25}
!366 = distinct !{!366, !25}
!367 = distinct !{!367, !25}
!368 = distinct !{!368, !25}
!369 = distinct !{!369, !25}
!370 = distinct !{!370, !25}
!371 = distinct !{!371, !25}
!372 = distinct !{!372, !25}
!373 = distinct !{!373, !25}
!374 = distinct !{!374, !25}
!375 = distinct !{!375, !25}
!376 = distinct !{!376, !25}
!377 = distinct !{!377, !25}
!378 = distinct !{!378, !25}
!379 = distinct !{!379, !25}
!380 = distinct !{!380, !25}
!381 = distinct !{!381, !25}
!382 = distinct !{!382, !25}
!383 = distinct !{!383, !25}
!384 = distinct !{!384, !25}
!385 = distinct !{!385, !25}
!386 = distinct !{!386, !25}
!387 = distinct !{!387, !25}
!388 = distinct !{!388, !25}

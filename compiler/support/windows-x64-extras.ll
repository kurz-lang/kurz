; translated from runtime.c 156440276
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-windows-gnu"

%struct.pollfd = type { i64, i16, i16 }
%struct.Connection = type { i64, %struct.Buffer, %struct.Buffer, i64, i64, i8, ptr, i8, i8 }
%struct.Buffer = type { ptr, i64, i64 }
%struct.Try = type { ptr, [8 x i8], [16 x %struct._SETJMP_FLOAT128] }
%struct._SETJMP_FLOAT128 = type { [2 x i64] }
%struct.Entry = type { i64, i64, i64 }
%struct.Pair = type { i64, i64, i32, i32 }
%struct._STARTUPINFOW = type { i32, ptr, ptr, ptr, i32, i32, i32, i32, i32, i32, i32, i32, i16, i16, ptr, ptr, ptr, ptr }
%struct._PROCESS_INFORMATION = type { ptr, ptr, i32, i32 }
%struct._SECURITY_ATTRIBUTES = type { i32, ptr, i32 }
%struct.timespec = type { i64, i32 }
%struct._SYSTEMTIME = type { i16, i16, i16, i16, i16, i16, i16, i16 }
%struct._FILETIME = type { i32, i32 }
%struct.Sha = type { [8 x i32], [64 x i8], i64, i64 }
%struct.Shape = type { ptr, i64, ptr }
%struct.Field = type { ptr, ptr, i8 }
%struct.Reader = type { ptr, ptr, ptr, i32, i32 }
%struct.WSAData = type { i16, i16, i16, i16, ptr, [257 x i8], [129 x i8] }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { %union.anon }
%union.anon = type { i32 }
%struct.Job = type { ptr, i64, i64 }
%struct._WIN32_FILE_ATTRIBUTE_DATA = type { i32, %struct._FILETIME, %struct._FILETIME, %struct._FILETIME, i32, i32 }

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
@.str.4 = private unnamed_addr constant [6 x i8] c"error\00", align 1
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
@.str.34 = private unnamed_addr constant [26 x i8] c"%lld passed, %lld failed\0A\00", align 1
@passed = internal unnamed_addr global i64 0, align 8
@failed = internal unnamed_addr global i64 0, align 8
@rt_random_bits.state = internal unnamed_addr global i64 0, align 8
@.str.35 = private unnamed_addr constant [38 x i8] c"random needs the smaller number first\00", align 1
@.str.36 = private unnamed_addr constant [4 x i8] c"UTC\00", align 1
@rt_zone_offset.open = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.set = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.get = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.shut = internal unnamed_addr global ptr null, align 8
@rt_zone_offset.official = internal unnamed_addr global ptr null, align 8
@.str.37 = private unnamed_addr constant [8 x i16] [i16 105, i16 99, i16 117, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.38 = private unnamed_addr constant [46 x i8] c"time zones need Windows 10 from 2019 or newer\00", align 1
@.str.39 = private unnamed_addr constant [15 x i8] c"ucal_setMillis\00", align 1
@.str.40 = private unnamed_addr constant [9 x i8] c"ucal_get\00", align 1
@.str.41 = private unnamed_addr constant [11 x i8] c"ucal_close\00", align 1
@.str.42 = private unnamed_addr constant [28 x i8] c"ucal_getCanonicalTimeZoneID\00", align 1
@.str.43 = private unnamed_addr constant [10 x i8] c"ucal_open\00", align 1
@.str.44 = private unnamed_addr constant [3 x i8] c"en\00", align 1
@.str.45 = private unnamed_addr constant [24 x i8] c"there is no time zone \22\00", align 1
@.str.46 = private unnamed_addr constant [41 x i8] c"\22; use a name such as Europe/Oslo or UTC\00", align 1
@.str.47 = private unnamed_addr constant [49 x i8] c"sqrt needs a number that is not below zero, not \00", align 1
@.str.48 = private unnamed_addr constant [36 x i8] c"log needs a number above zero, not \00", align 1
@.str.49 = private unnamed_addr constant [5 x i8] c"%.*f\00", align 1
@.str.50 = private unnamed_addr constant [60 x i8] c"wait needs a number of seconds that is not below zero, not \00", align 1
@.str.51 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.52 = private unnamed_addr constant [21 x i8] c"pbkdf2_sha256$%d$%s$\00", align 1
@.str.53 = private unnamed_addr constant [15 x i8] c"pbkdf2_sha256$\00", align 1
@set_default = internal unnamed_addr global ptr null, align 8
@shapes = internal unnamed_addr global ptr null, align 8
@shape_count = internal unnamed_addr global i64 0, align 8
@.str.54 = private unnamed_addr constant [12 x i8] c"postgres://\00", align 1
@.str.55 = private unnamed_addr constant [14 x i8] c"postgresql://\00", align 1
@.str.56 = private unnamed_addr constant [9 x i8] c":memory:\00", align 1
@tables = internal unnamed_addr global ptr null, align 8
@sql_open_v2 = internal unnamed_addr global ptr null, align 8
@.str.57 = private unnamed_addr constant [26 x i8] c"cannot open the database \00", align 1
@sql_errmsg = internal unnamed_addr global ptr null, align 8
@sql_busy_timeout = internal unnamed_addr global ptr null, align 8
@.str.58 = private unnamed_addr constant [28 x i8] c"CREATE TABLE IF NOT EXISTS \00", align 1
@.str.59 = private unnamed_addr constant [3 x i8] c"id\00", align 1
@.str.60 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.61 = private unnamed_addr constant [3 x i8] c" (\00", align 1
@.str.62 = private unnamed_addr constant [35 x i8] c" INTEGER PRIMARY KEY AUTOINCREMENT\00", align 1
@.str.63 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.64 = private unnamed_addr constant [19 x i8] c"PRAGMA table_info(\00", align 1
@.str.65 = private unnamed_addr constant [24 x i8] c"cannot read the table: \00", align 1
@sql_column_text = internal unnamed_addr global ptr null, align 8
@.str.66 = private unnamed_addr constant [13 x i8] c"ALTER TABLE \00", align 1
@.str.67 = private unnamed_addr constant [13 x i8] c" ADD COLUMN \00", align 1
@.str.68 = private unnamed_addr constant [8 x i8] c"SELECT \00", align 1
@.str.69 = private unnamed_addr constant [7 x i8] c" FROM \00", align 1
@.str.70 = private unnamed_addr constant [10 x i8] c"order by \00", align 1
@.str.71 = private unnamed_addr constant [7 x i8] c"limit \00", align 1
@.str.72 = private unnamed_addr constant [9 x i8] c" WHERE (\00", align 1
@.str.73 = private unnamed_addr constant [13 x i8] c" ORDER BY id\00", align 1
@.str.74 = private unnamed_addr constant [32 x i8] c"this condition is not correct: \00", align 1
@sql_bind_parameter_count = internal unnamed_addr global ptr null, align 8
@sql_finalize = internal unnamed_addr global ptr null, align 8
@.str.75 = private unnamed_addr constant [56 x i8] c"this condition has %d question marks, but got %d values\00", align 1
@.str.76 = private unnamed_addr constant [13 x i8] c"INSERT INTO \00", align 1
@.str.77 = private unnamed_addr constant [4 x i8] c", ?\00", align 1
@.str.78 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.str.79 = private unnamed_addr constant [11 x i8] c") VALUES (\00", align 1
@.str.80 = private unnamed_addr constant [16 x i8] c" DEFAULT VALUES\00", align 1
@.str.81 = private unnamed_addr constant [26 x i8] c"cannot add to the table: \00", align 1
@sql_last_insert_rowid = internal unnamed_addr global ptr null, align 8
@.str.82 = private unnamed_addr constant [8 x i8] c"UPDATE \00", align 1
@.str.83 = private unnamed_addr constant [6 x i8] c" SET \00", align 1
@.str.84 = private unnamed_addr constant [5 x i8] c" = ?\00", align 1
@.str.85 = private unnamed_addr constant [14 x i8] c" WHERE id = ?\00", align 1
@.str.86 = private unnamed_addr constant [27 x i8] c"cannot save to the table: \00", align 1
@sql_bind_int64 = internal unnamed_addr global ptr null, align 8
@sql_changes = internal unnamed_addr global ptr null, align 8
@.str.87 = private unnamed_addr constant [13 x i8] c"DELETE FROM \00", align 1
@.str.88 = private unnamed_addr constant [15 x i8] c" WHERE id = $1\00", align 1
@.str.89 = private unnamed_addr constant [26 x i8] c"cannot change the table: \00", align 1
@.str.90 = private unnamed_addr constant [22 x i8] c"SELECT COUNT(*) FROM \00", align 1
@pg_PQgetvalue = internal unnamed_addr global ptr null, align 8
@pg_PQclear = internal unnamed_addr global ptr null, align 8
@sql_column_int64 = internal unnamed_addr global ptr null, align 8
@.str.91 = private unnamed_addr constant [15 x i8] c"SAVEPOINT kurz\00", align 1
@.str.92 = private unnamed_addr constant [13 x i8] c"RELEASE kurz\00", align 1
@.str.93 = private unnamed_addr constant [31 x i8] c"ROLLBACK TO kurz; RELEASE kurz\00", align 1
@.str.94 = private unnamed_addr constant [9 x i8] c"https://\00", align 1
@.str.95 = private unnamed_addr constant [8 x i8] c"http://\00", align 1
@.str.96 = private unnamed_addr constant [7 x i8] c" \22\\\09\0D\0A\00", align 1
@.str.97 = private unnamed_addr constant [63 x i8] c"\22 is not a web address; it must start with https:// or http://\00", align 1
@.str.98 = private unnamed_addr constant [42 x i8] c"this is not a method, such as GET or POST\00", align 1
@.str.99 = private unnamed_addr constant [4 x i8] c"GET\00", align 1
@.str.100 = private unnamed_addr constant [13 x i8] c"content-type\00", align 1
@.str.101 = private unnamed_addr constant [32 x i8] c"Content-Type: application/json\0A\00", align 1
@.str.102 = private unnamed_addr constant [41 x i8] c"Content-Type: text/plain; charset=utf-8\0A\00", align 1
@.str.103 = private unnamed_addr constant [6 x i8] c"/sent\00", align 1
@.str.104 = private unnamed_addr constant [9 x i8] c"/headers\00", align 1
@.str.105 = private unnamed_addr constant [8 x i8] c"/answer\00", align 1
@.str.106 = private unnamed_addr constant [16 x i8] c"/answer_headers\00", align 1
@.str.107 = private unnamed_addr constant [5 x i8] c"/log\00", align 1
@.str.109 = private unnamed_addr constant [10 x i8] c"\\curl.exe\00", align 1
@.str.110 = private unnamed_addr constant [3 x i8] c"-q\00", align 1
@.str.111 = private unnamed_addr constant [4 x i8] c"-sS\00", align 1
@.str.112 = private unnamed_addr constant [10 x i8] c"--globoff\00", align 1
@.str.113 = private unnamed_addr constant [11 x i8] c"--max-time\00", align 1
@.str.114 = private unnamed_addr constant [3 x i8] c"60\00", align 1
@.str.115 = private unnamed_addr constant [8 x i8] c"--proto\00", align 1
@.str.116 = private unnamed_addr constant [12 x i8] c"=http,https\00", align 1
@.str.117 = private unnamed_addr constant [14 x i8] c"--proto-redir\00", align 1
@.str.118 = private unnamed_addr constant [3 x i8] c"-H\00", align 1
@.str.119 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.str.120 = private unnamed_addr constant [3 x i8] c"-D\00", align 1
@.str.121 = private unnamed_addr constant [3 x i8] c"-o\00", align 1
@.str.122 = private unnamed_addr constant [6 x i8] c"--url\00", align 1
@.str.123 = private unnamed_addr constant [5 x i8] c"HEAD\00", align 1
@.str.124 = private unnamed_addr constant [3 x i8] c"-I\00", align 1
@.str.125 = private unnamed_addr constant [3 x i8] c"-X\00", align 1
@.str.126 = private unnamed_addr constant [3 x i8] c"-L\00", align 1
@.str.127 = private unnamed_addr constant [14 x i8] c"--data-binary\00", align 1
@.str.128 = private unnamed_addr constant [62 x i8] c"the web needs the program curl, which is not on this computer\00", align 1
@.str.129 = private unnamed_addr constant [3 x i8] c") \00", align 1
@.str.130 = private unnamed_addr constant [14 x i8] c"cannot reach \00", align 1
@.str.131 = private unnamed_addr constant [21 x i8] c"something went wrong\00", align 1
@.str.132 = private unnamed_addr constant [26 x i8] c" did not answer with text\00", align 1
@.str.133 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1
@.str.134 = private unnamed_addr constant [6 x i8] c"HTTP/\00", align 1
@.str.135 = private unnamed_addr constant [2 x i8] c":\00", align 1
@tls_SSL_new = internal unnamed_addr global ptr null, align 8
@.str.136 = private unnamed_addr constant [213 x i8] c"HTTPS needs OpenSSL 3. On Linux, install the package libssl3 (or openssl); on a Mac: brew install openssl@3; on Windows, put libssl-3-x64.dll and libcrypto-3-x64.dll beside the program, or install Git for Windows\00", align 1
@tls_SSL_CTX_new = internal unnamed_addr global ptr null, align 8
@tls_TLS_server_method = internal unnamed_addr global ptr null, align 8
@.str.137 = private unnamed_addr constant [21 x i8] c"OpenSSL cannot start\00", align 1
@tls_SSL_CTX_ctrl = internal unnamed_addr global ptr null, align 8
@.str.138 = private unnamed_addr constant [30 x i8] c"there is no certificate file \00", align 1
@.str.139 = private unnamed_addr constant [22 x i8] c"there is no key file \00", align 1
@tls_SSL_CTX_use_certificate_chain_file = internal unnamed_addr global ptr null, align 8
@.str.140 = private unnamed_addr constant [81 x i8] c" is not a certificate in PEM form, which starts with -----BEGIN CERTIFICATE-----\00", align 1
@tls_SSL_CTX_use_PrivateKey_file = internal unnamed_addr global ptr null, align 8
@.str.141 = private unnamed_addr constant [73 x i8] c" is not a private key in PEM form without a password, or not the key of \00", align 1
@tls_SSL_CTX_check_private_key = internal unnamed_addr global ptr null, align 8
@.str.142 = private unnamed_addr constant [20 x i8] c" is not the key of \00", align 1
@tls_context = internal unnamed_addr global ptr null, align 8
@.str.143 = private unnamed_addr constant [35 x i8] c"a port is a number from 1 to 65535\00", align 1
@.str.144 = private unnamed_addr constant [10 x i8] c"localhost\00", align 1
@.str.145 = private unnamed_addr constant [10 x i8] c"127.0.0.1\00", align 1
@.str.146 = private unnamed_addr constant [94 x i8] c"the address must be like \22127.0.0.1\22, or \220.0.0.0\22 for every computer that can reach this one\00", align 1
@listener = internal unnamed_addr global i64 -1, align 8
@.str.147 = private unnamed_addr constant [49 x i8] c"cannot use port %d; is another program using it?\00", align 1
@.str.148 = private unnamed_addr constant [46 x i8] c"Serving on %s://%s:%d (press Ctrl+C to stop)\0A\00", align 1
@.str.149 = private unnamed_addr constant [6 x i8] c"https\00", align 1
@.str.150 = private unnamed_addr constant [5 x i8] c"http\00", align 1
@.str.151 = private unnamed_addr constant [8 x i8] c"0.0.0.0\00", align 1
@logs_requests = internal unnamed_addr global i8 1, align 1
@.str.152 = private unnamed_addr constant [5 x i8] c" \0D\0A,\00", align 1
@.str.153 = private unnamed_addr constant [73 x i8] c"allow_origin needs one site, such as \22https://myapp.com\22, or \22*\22 for all\00", align 1
@allowed_origins = internal unnamed_addr global ptr null, align 8
@.str.154 = private unnamed_addr constant [89 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~!$&'()*+/:<=>?@[]^`{|}\00", align 1
@.str.155 = private unnamed_addr constant [7 x i8] c"%%%02X\00", align 1
@rt_next_request.waiting = internal global [1001 x %struct.pollfd] zeroinitializer, align 16
@asking = internal unnamed_addr global ptr null, align 8
@connection_count = internal unnamed_addr global i32 0, align 4
@next_turn = internal unnamed_addr global i32 0, align 4
@connections = internal global [1000 x %struct.Connection] zeroinitializer, align 16
@asking_head = internal unnamed_addr global i8 0, align 1
@.str.156 = private unnamed_addr constant [30 x i8] c"access-control-request-method\00", align 1
@.str.157 = private unnamed_addr constant [8 x i8] c"OPTIONS\00", align 1
@.str.158 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Methods\00", align 1
@.str.159 = private unnamed_addr constant [30 x i8] c"GET, POST, PUT, PATCH, DELETE\00", align 1
@.str.160 = private unnamed_addr constant [31 x i8] c"access-control-request-headers\00", align 1
@.str.161 = private unnamed_addr constant [29 x i8] c"Access-Control-Allow-Headers\00", align 1
@.str.162 = private unnamed_addr constant [23 x i8] c"Access-Control-Max-Age\00", align 1
@.str.163 = private unnamed_addr constant [6 x i8] c"86400\00", align 1
@route = internal unnamed_addr global ptr @.str.9, align 8
@.str.164 = private unnamed_addr constant [13 x i8] c"Content-Type\00", align 1
@.str.165 = private unnamed_addr constant [17 x i8] c"application/json\00", align 1
@.str.166 = private unnamed_addr constant [53 x i8] c"the status of a response is a number from 200 to 599\00", align 1
@.str.167 = private unnamed_addr constant [14 x i8] c"%s (%llu ms)\0A\00", align 1
@asked_at = internal unnamed_addr global i64 0, align 8
@.str.168 = private unnamed_addr constant [79 x i8] c"this upload is gone: uploads can only be saved while their request is answered\00", align 1
@.str.169 = private unnamed_addr constant [10 x i8] c"error in \00", align 1
@.str.170 = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.str.171 = private unnamed_addr constant [20 x i8] c" in %.*s on line %d\00", align 1
@.str.172 = private unnamed_addr constant [12 x i8] c" on line %d\00", align 1
@class_sizes = internal unnamed_addr constant [20 x i16] [i16 16, i16 24, i16 32, i16 48, i16 64, i16 96, i16 128, i16 144, i16 192, i16 272, i16 384, i16 528, i16 768, i16 1088, i16 1536, i16 2112, i16 3072, i16 4160, i16 6144, i16 8256], align 16
@class_of = internal unnamed_addr global [1033 x i8] zeroinitializer, align 16
@watch_stack.watching = internal unnamed_addr global i1 false, align 1
@.str.173 = private unnamed_addr constant [60 x i8] c"a function calls itself too many times; check that it stops\00", align 1
@.str.174 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@.str.175 = private unnamed_addr constant [22 x i8] c"error: out of memory\0A\00", align 1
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
@.str.176 = private unnamed_addr constant [5 x i8] c"%.*g\00", align 1
@.str.177 = private unnamed_addr constant [3 x i8] c".e\00", align 1
@.str.178 = private unnamed_addr constant [3 x i8] c".0\00", align 1
@.str.179 = private unnamed_addr constant [38 x i8] c"there is no item %lld; there are %lld\00", align 1
@.str.180 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.str.181 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.182 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.str.183 = private unnamed_addr constant [4 x i8] c" = \00", align 1
@.str.184 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.str.185 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.186 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.187 = private unnamed_addr constant [8 x i8] c"nothing\00", align 1
@.str.188 = private unnamed_addr constant [3 x i8] c"\0A@\00", align 1
@model_depth = internal unnamed_addr global i32 0, align 4
@model_stack = internal unnamed_addr global [9 x i64] zeroinitializer, align 16
@.str.189 = private unnamed_addr constant [6 x i8] c"(...)\00", align 1
@.str.190 = private unnamed_addr constant [2 x i8] c"(\00", align 1
@.str.191 = private unnamed_addr constant [3 x i8] c"\09\0A\00", align 1
@.str.192 = private unnamed_addr constant [3 x i8] c",\0A\00", align 1
@.str.193 = private unnamed_addr constant [9 x i8] c"FAILED  \00", align 1
@.str.195 = private unnamed_addr constant [9 x i8] c"passed  \00", align 1
@.str.196 = private unnamed_addr constant [4 x i8] c" \09\22\00", align 1
@.str.197 = private unnamed_addr constant [3 x i8] c"\\\22\00", align 1
@__const.run_program.shared = private unnamed_addr constant { i32, [4 x i8], ptr, i32, [4 x i8] } { i32 24, [4 x i8] zeroinitializer, ptr null, i32 1, [4 x i8] zeroinitializer }, align 8
@.str.198 = private unnamed_addr constant [4 x i8] c"NUL\00", align 1
@.str.199 = private unnamed_addr constant [33 x i8] c" is too large for a whole number\00", align 1
@sha_start.first = internal unnamed_addr constant [8 x i32] [i32 1779033703, i32 -1150833019, i32 1013904242, i32 -1521486534, i32 1359893119, i32 -1694144372, i32 528734635, i32 1541459225], align 16
@SHA_ROUNDS = internal unnamed_addr constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 16
@.str.200 = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00", align 1
@secure_bytes.generate = internal unnamed_addr global ptr null, align 8
@.str.201 = private unnamed_addr constant [11 x i16] [i16 98, i16 99, i16 114, i16 121, i16 112, i16 116, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.202 = private unnamed_addr constant [16 x i8] c"BCryptGenRandom\00", align 1
@.str.203 = private unnamed_addr constant [40 x i8] c"cannot get random bytes from the system\00", align 1
@.str.204 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00", align 1
@.str.205 = private unnamed_addr constant [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00", align 1
@.str.206 = private unnamed_addr constant [5 x i8] c"\00\00\00\01\00", align 1
@.str.207 = private unnamed_addr constant [53 x i8] c"this is too deep for JSON; does a model hold itself?\00", align 1
@.str.208 = private unnamed_addr constant [2 x i8] c",\00", align 1
@.str.209 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.210 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.211 = private unnamed_addr constant [5 x i8] c"text\00", align 1
@.str.212 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.213 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.214 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.215 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.216 = private unnamed_addr constant [5 x i8] c"Time\00", align 1
@.str.217 = private unnamed_addr constant [3 x i8] c"\\n\00", align 1
@.str.218 = private unnamed_addr constant [3 x i8] c"\\t\00", align 1
@.str.219 = private unnamed_addr constant [3 x i8] c"\\r\00", align 1
@.str.220 = private unnamed_addr constant [7 x i8] c"\\u%04x\00", align 1
@.str.221 = private unnamed_addr constant [5 x i8] c"]}:?\00", align 1
@.str.222 = private unnamed_addr constant [42 x i8] c"%04lld-%02lld-%02lld %02lld:%02lld:%02lld\00", align 1
@.str.223 = private unnamed_addr constant [13 x i8] c"needs a list\00", align 1
@.str.224 = private unnamed_addr constant [12 x i8] c"needs a map\00", align 1
@.str.225 = private unnamed_addr constant [52 x i8] c"is not a whole number, but the keys of this map are\00", align 1
@.str.226 = private unnamed_addr constant [11 x i8] c"needs text\00", align 1
@.str.227 = private unnamed_addr constant [20 x i8] c"needs true or false\00", align 1
@.str.228 = private unnamed_addr constant [21 x i8] c"needs a whole number\00", align 1
@.str.229 = private unnamed_addr constant [15 x i8] c"needs a number\00", align 1
@.str.230 = private unnamed_addr constant [13 x i8] c"is too large\00", align 1
@.str.231 = private unnamed_addr constant [65 x i8] c"needs a date as text, such as \222026-12-21\22 or \222026-12-21 14:30\22\00", align 1
@.str.232 = private unnamed_addr constant [3 x i8] c"\22 \00", align 1
@.str.233 = private unnamed_addr constant [8 x i8] c" (line \00", align 1
@.str.234 = private unnamed_addr constant [14 x i8] c" of the JSON)\00", align 1
@.str.235 = private unnamed_addr constant [21 x i8] c"the JSON is too deep\00", align 1
@.str.236 = private unnamed_addr constant [17 x i8] c"\22\22\\\\//b\08f\0Cn\0Ar\0Dt\09\00", align 1
@.str.237 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.238 = private unnamed_addr constant [9 x i8] c"needs a \00", align 1
@.str.239 = private unnamed_addr constant [11 x i8] c"is missing\00", align 1
@.str.240 = private unnamed_addr constant [24 x i8] c"the JSON ends too early\00", align 1
@.str.241 = private unnamed_addr constant [29 x i8] c"the JSON is not correct at: \00", align 1
@pg_PQconnectdb = internal unnamed_addr global ptr null, align 8
@pg_PQstatus = internal unnamed_addr global ptr null, align 8
@pg_PQerrorMessage = internal unnamed_addr global ptr null, align 8
@.str.242 = private unnamed_addr constant [27 x i8] c"there is too little memory\00", align 1
@pg_PQfinish = internal unnamed_addr global ptr null, align 8
@.str.243 = private unnamed_addr constant [19 x i8] c"cannot connect to \00", align 1
@.str.244 = private unnamed_addr constant [35 x i8] c"SET client_min_messages TO warning\00", align 1
@.str.245 = private unnamed_addr constant [23 x i8] c" BIGSERIAL PRIMARY KEY\00", align 1
@.str.246 = private unnamed_addr constant [6 x i8] c" TEXT\00", align 1
@.str.247 = private unnamed_addr constant [18 x i8] c" DOUBLE PRECISION\00", align 1
@.str.248 = private unnamed_addr constant [8 x i8] c" BIGINT\00", align 1
@.str.249 = private unnamed_addr constant [109 x i8] c"SELECT column_name FROM information_schema.columns WHERE table_schema = current_schema() AND table_name = $1\00", align 1
@pg_PQntuples = internal unnamed_addr global ptr null, align 8
@.str.250 = private unnamed_addr constant [10 x i16] [i16 108, i16 105, i16 98, i16 112, i16 113, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.251 = private unnamed_addr constant [45 x i8] c"C:\\Program Files\\PostgreSQL\\%d\\bin\\libpq.dll\00", align 1
@.str.252 = private unnamed_addr constant [205 x i8] c"tables in PostgreSQL need libpq. On Linux, install the package libpq5 (or libpq); on a Mac: brew install libpq; on Windows, install PostgreSQL, or put libpq.dll and the files beside it next to the program\00", align 1
@.str.253 = private unnamed_addr constant [12 x i8] c"PQconnectdb\00", align 1
@.str.254 = private unnamed_addr constant [9 x i8] c"PQstatus\00", align 1
@.str.255 = private unnamed_addr constant [15 x i8] c"PQerrorMessage\00", align 1
@.str.256 = private unnamed_addr constant [13 x i8] c"PQexecParams\00", align 1
@pg_PQexecParams = internal unnamed_addr global ptr null, align 8
@.str.257 = private unnamed_addr constant [15 x i8] c"PQresultStatus\00", align 1
@pg_PQresultStatus = internal unnamed_addr global ptr null, align 8
@.str.258 = private unnamed_addr constant [10 x i8] c"PQntuples\00", align 1
@.str.259 = private unnamed_addr constant [11 x i8] c"PQgetvalue\00", align 1
@.str.260 = private unnamed_addr constant [12 x i8] c"PQgetisnull\00", align 1
@pg_PQgetisnull = internal unnamed_addr global ptr null, align 8
@.str.261 = private unnamed_addr constant [12 x i8] c"PQcmdTuples\00", align 1
@pg_PQcmdTuples = internal unnamed_addr global ptr null, align 8
@.str.262 = private unnamed_addr constant [19 x i8] c"PQresultErrorField\00", align 1
@pg_PQresultErrorField = internal unnamed_addr global ptr null, align 8
@.str.263 = private unnamed_addr constant [8 x i8] c"PQclear\00", align 1
@.str.264 = private unnamed_addr constant [9 x i8] c"PQfinish\00", align 1
@.str.265 = private unnamed_addr constant [31 x i8] c"this libpq is too old for Kurz\00", align 1
@.str.266 = private unnamed_addr constant [4 x i8] c"://\00", align 1
@.str.267 = private unnamed_addr constant [30 x i8] c"the database cannot do this: \00", align 1
@.str.268 = private unnamed_addr constant [15 x i16] [i16 119, i16 105, i16 110, i16 115, i16 113, i16 108, i16 105, i16 116, i16 101, i16 51, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.269 = private unnamed_addr constant [109 x i8] c"tables need SQLite, which is not on this computer; on Linux, install the package libsqlite3-0 or sqlite-libs\00", align 1
@.str.270 = private unnamed_addr constant [16 x i8] c"sqlite3_open_v2\00", align 1
@.str.271 = private unnamed_addr constant [13 x i8] c"sqlite3_exec\00", align 1
@sql_exec = internal unnamed_addr global ptr null, align 8
@.str.272 = private unnamed_addr constant [19 x i8] c"sqlite3_prepare_v2\00", align 1
@sql_prepare_v2 = internal unnamed_addr global ptr null, align 8
@.str.273 = private unnamed_addr constant [19 x i8] c"sqlite3_bind_int64\00", align 1
@.str.274 = private unnamed_addr constant [20 x i8] c"sqlite3_bind_double\00", align 1
@sql_bind_double = internal unnamed_addr global ptr null, align 8
@.str.275 = private unnamed_addr constant [18 x i8] c"sqlite3_bind_text\00", align 1
@sql_bind_text = internal unnamed_addr global ptr null, align 8
@.str.276 = private unnamed_addr constant [29 x i8] c"sqlite3_bind_parameter_count\00", align 1
@.str.277 = private unnamed_addr constant [13 x i8] c"sqlite3_step\00", align 1
@sql_step = internal unnamed_addr global ptr null, align 8
@.str.278 = private unnamed_addr constant [17 x i8] c"sqlite3_finalize\00", align 1
@.str.279 = private unnamed_addr constant [16 x i8] c"sqlite3_changes\00", align 1
@.str.280 = private unnamed_addr constant [21 x i8] c"sqlite3_busy_timeout\00", align 1
@.str.281 = private unnamed_addr constant [20 x i8] c"sqlite3_column_type\00", align 1
@sql_column_type = internal unnamed_addr global ptr null, align 8
@.str.282 = private unnamed_addr constant [21 x i8] c"sqlite3_column_int64\00", align 1
@.str.283 = private unnamed_addr constant [22 x i8] c"sqlite3_column_double\00", align 1
@sql_column_double = internal unnamed_addr global ptr null, align 8
@.str.284 = private unnamed_addr constant [20 x i8] c"sqlite3_column_text\00", align 1
@.str.285 = private unnamed_addr constant [26 x i8] c"sqlite3_last_insert_rowid\00", align 1
@.str.286 = private unnamed_addr constant [15 x i8] c"sqlite3_errmsg\00", align 1
@.str.287 = private unnamed_addr constant [6 x i8] c" REAL\00", align 1
@.str.288 = private unnamed_addr constant [9 x i8] c" INTEGER\00", align 1
@.str.289 = private unnamed_addr constant [27 x i8] c"UNIQUE constraint failed: \00", align 1
@.str.290 = private unnamed_addr constant [3 x i8] c" ,\00", align 1
@.str.291 = private unnamed_addr constant [6 x i8] c" and \00", align 1
@.str.292 = private unnamed_addr constant [9 x i8] c"another \00", align 1
@.str.293 = private unnamed_addr constant [19 x i8] c" already has this \00", align 1
@.str.294 = private unnamed_addr constant [4 x i8] c"$%d\00", align 1
@.str.295 = private unnamed_addr constant [2 x i8] c"1\00", align 1
@.str.296 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.297 = private unnamed_addr constant [6 x i8] c"%.17g\00", align 1
@.str.298 = private unnamed_addr constant [13 x i8] c"there is no \00", align 1
@.str.299 = private unnamed_addr constant [14 x i8] c" with the id \00", align 1
@.str.300 = private unnamed_addr constant [6 x i8] c"%s$%d\00", align 1
@.str.301 = private unnamed_addr constant [14 x i8] c" RETURNING id\00", align 1
@.str.302 = private unnamed_addr constant [79 x i8] c"SELECT setval(pg_get_serial_sequence($1, 'id'), GREATEST((SELECT MAX(id) FROM \00", align 1
@.str.303 = private unnamed_addr constant [7 x i8] c"), 1))\00", align 1
@.str.304 = private unnamed_addr constant [7 x i8] c" = $%d\00", align 1
@.str.305 = private unnamed_addr constant [16 x i8] c" WHERE id = $%d\00", align 1
@.str.306 = private unnamed_addr constant [35 x i8] c"CREATE UNIQUE INDEX IF NOT EXISTS \00", align 1
@.str.307 = private unnamed_addr constant [28 x i8] c"CREATE INDEX IF NOT EXISTS \00", align 1
@.str.308 = private unnamed_addr constant [16 x i8] c" has no field \22\00", align 1
@.str.309 = private unnamed_addr constant [2 x i8] c"_\00", align 1
@.str.310 = private unnamed_addr constant [48 x i8] c"this needs the names of fields, such as \22email\22\00", align 1
@.str.311 = private unnamed_addr constant [8 x i8] c"_unique\00", align 1
@.str.312 = private unnamed_addr constant [7 x i8] c"_index\00", align 1
@.str.313 = private unnamed_addr constant [5 x i8] c" ON \00", align 1
@.str.314 = private unnamed_addr constant [13 x i8] c"cannot make \00", align 1
@.str.315 = private unnamed_addr constant [30 x i8] c" unique, because some of the \00", align 1
@.str.316 = private unnamed_addr constant [24 x i8] c" items already share it\00", align 1
@.str.317 = private unnamed_addr constant [6 x i8] c"23505\00", align 1
@.str.318 = private unnamed_addr constant [6 x i8] c"Key (\00", align 1
@.str.319 = private unnamed_addr constant [6 x i8] c"value\00", align 1
@.str.320 = private unnamed_addr constant [7 x i8] c"ERROR:\00", align 1
@.str.321 = private unnamed_addr constant [17 x i8] c"SAVEPOINT kurz%d\00", align 1
@.str.322 = private unnamed_addr constant [6 x i8] c"BEGIN\00", align 1
@.str.323 = private unnamed_addr constant [25 x i8] c"RELEASE SAVEPOINT kurz%d\00", align 1
@.str.324 = private unnamed_addr constant [7 x i8] c"COMMIT\00", align 1
@.str.325 = private unnamed_addr constant [29 x i8] c"ROLLBACK TO SAVEPOINT kurz%d\00", align 1
@.str.326 = private unnamed_addr constant [9 x i8] c"ROLLBACK\00", align 1
@.str.327 = private unnamed_addr constant [78 x i8] c"!#$%&'*+-.^_`|~0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00", align 1
@.str.328 = private unnamed_addr constant [11 x i8] c"set-cookie\00", align 1
@.str.329 = private unnamed_addr constant [2 x i8] c"\0D\00", align 1
@.str.330 = private unnamed_addr constant [29 x i8] c"this header is not allowed: \00", align 1
@.str.331 = private unnamed_addr constant [12 x i8] c"kurz%016llx\00", align 1
@.str.332 = private unnamed_addr constant [31 x i8] c"cannot make a temporary folder\00", align 1
@.str.333 = private unnamed_addr constant [17 x i16] [i16 108, i16 105, i16 98, i16 115, i16 115, i16 108, i16 45, i16 51, i16 45, i16 120, i16 54, i16 52, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.334 = private unnamed_addr constant [50 x i16] [i16 67, i16 58, i16 92, i16 80, i16 114, i16 111, i16 103, i16 114, i16 97, i16 109, i16 32, i16 70, i16 105, i16 108, i16 101, i16 115, i16 92, i16 71, i16 105, i16 116, i16 92, i16 109, i16 105, i16 110, i16 103, i16 119, i16 54, i16 52, i16 92, i16 98, i16 105, i16 110, i16 92, i16 108, i16 105, i16 98, i16 115, i16 115, i16 108, i16 45, i16 51, i16 45, i16 120, i16 54, i16 52, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.335 = private unnamed_addr constant [52 x i16] [i16 67, i16 58, i16 92, i16 80, i16 114, i16 111, i16 103, i16 114, i16 97, i16 109, i16 32, i16 70, i16 105, i16 108, i16 101, i16 115, i16 92, i16 79, i16 112, i16 101, i16 110, i16 83, i16 83, i16 76, i16 45, i16 87, i16 105, i16 110, i16 54, i16 52, i16 92, i16 98, i16 105, i16 110, i16 92, i16 108, i16 105, i16 98, i16 115, i16 115, i16 108, i16 45, i16 51, i16 45, i16 120, i16 54, i16 52, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@.str.336 = private unnamed_addr constant [48 x i16] [i16 67, i16 58, i16 92, i16 80, i16 114, i16 111, i16 103, i16 114, i16 97, i16 109, i16 32, i16 70, i16 105, i16 108, i16 101, i16 115, i16 92, i16 79, i16 112, i16 101, i16 110, i16 83, i16 83, i16 76, i16 45, i16 87, i16 105, i16 110, i16 54, i16 52, i16 92, i16 108, i16 105, i16 98, i16 115, i16 115, i16 108, i16 45, i16 51, i16 45, i16 120, i16 54, i16 52, i16 46, i16 100, i16 108, i16 108, i16 0], align 2
@__const.load_tls.places.rel = private unnamed_addr constant [3 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.334 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.335 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.336 to i64), i64 ptrtoint (ptr @__const.load_tls.places.rel to i64)) to i32)], align 4
@.str.337 = private unnamed_addr constant [18 x i8] c"TLS_server_method\00", align 1
@.str.338 = private unnamed_addr constant [12 x i8] c"SSL_CTX_new\00", align 1
@.str.339 = private unnamed_addr constant [13 x i8] c"SSL_CTX_ctrl\00", align 1
@.str.340 = private unnamed_addr constant [35 x i8] c"SSL_CTX_use_certificate_chain_file\00", align 1
@.str.341 = private unnamed_addr constant [28 x i8] c"SSL_CTX_use_PrivateKey_file\00", align 1
@.str.342 = private unnamed_addr constant [26 x i8] c"SSL_CTX_check_private_key\00", align 1
@.str.343 = private unnamed_addr constant [8 x i8] c"SSL_new\00", align 1
@.str.344 = private unnamed_addr constant [11 x i8] c"SSL_set_fd\00", align 1
@tls_SSL_set_fd = internal unnamed_addr global ptr null, align 8
@.str.345 = private unnamed_addr constant [21 x i8] c"SSL_set_accept_state\00", align 1
@tls_SSL_set_accept_state = internal unnamed_addr global ptr null, align 8
@.str.346 = private unnamed_addr constant [17 x i8] c"SSL_do_handshake\00", align 1
@tls_SSL_do_handshake = internal unnamed_addr global ptr null, align 8
@.str.347 = private unnamed_addr constant [9 x i8] c"SSL_read\00", align 1
@tls_SSL_read = internal unnamed_addr global ptr null, align 8
@.str.348 = private unnamed_addr constant [10 x i8] c"SSL_write\00", align 1
@tls_SSL_write = internal unnamed_addr global ptr null, align 8
@.str.349 = private unnamed_addr constant [14 x i8] c"SSL_get_error\00", align 1
@tls_SSL_get_error = internal unnamed_addr global ptr null, align 8
@.str.350 = private unnamed_addr constant [9 x i8] c"SSL_free\00", align 1
@tls_SSL_free = internal unnamed_addr global ptr null, align 8
@job_count = internal unnamed_addr global i32 -1, align 4
@jobs = internal unnamed_addr global ptr null, align 8
@.str.351 = private unnamed_addr constant [7 x i8] c"EVERY \00", align 1
@.str.352 = private unnamed_addr constant [7 x i8] c"second\00", align 1
@.str.353 = private unnamed_addr constant [8 x i8] c"seconds\00", align 1
@.str.354 = private unnamed_addr constant [7 x i8] c"minute\00", align 1
@.str.355 = private unnamed_addr constant [8 x i8] c"minutes\00", align 1
@.str.356 = private unnamed_addr constant [5 x i8] c"hour\00", align 1
@.str.357 = private unnamed_addr constant [6 x i8] c"hours\00", align 1
@.str.358 = private unnamed_addr constant [4 x i8] c"day\00", align 1
@.str.359 = private unnamed_addr constant [5 x i8] c"days\00", align 1
@__const.find_jobs.units.rel = private unnamed_addr constant [8 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.352 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.353 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.354 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.355 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.356 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.357 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.358 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.359 to i64), i64 ptrtoint (ptr @__const.find_jobs.units.rel to i64)) to i32)], align 4
@__const.find_jobs.sizes = private unnamed_addr constant [8 x i64] [i64 1, i64 1, i64 60, i64 60, i64 3600, i64 3600, i64 86400, i64 86400], align 16
@.str.360 = private unnamed_addr constant [9 x i8] c"error: \22\00", align 1
@.str.361 = private unnamed_addr constant [73 x i8] c"\22 must be like \22EVERY 10 minutes\22, with seconds, minutes, hours or days\0A\00", align 1
@.str.362 = private unnamed_addr constant [5 x i8] c"\0D\0A\0D\0A\00", align 1
@.str.363 = private unnamed_addr constant [4 x i8] c" \0D\0A\00", align 1
@.str.364 = private unnamed_addr constant [11 x i8] c"HTTP/1.0\0D\0A\00", align 1
@.str.365 = private unnamed_addr constant [11 x i8] c"HTTP/1.1\0D\0A\00", align 1
@.str.366 = private unnamed_addr constant [18 x i8] c"transfer-encoding\00", align 1
@.str.367 = private unnamed_addr constant [15 x i8] c"content-length\00", align 1
@.str.368 = private unnamed_addr constant [7 x i8] c"expect\00", align 1
@.str.369 = private unnamed_addr constant [13 x i8] c"100-continue\00", align 1
@.str.370 = private unnamed_addr constant [26 x i8] c"HTTP/1.1 100 Continue\0D\0A\0D\0A\00", align 1
@.str.371 = private unnamed_addr constant [7 x i8] c"cookie\00", align 1
@.str.372 = private unnamed_addr constant [18 x i8] c"x-forwarded-proto\00", align 1
@through_https = internal unnamed_addr global i8 0, align 1
@wished_tag = internal global [128 x i8] zeroinitializer, align 16
@.str.373 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.374 = private unnamed_addr constant [14 x i8] c"if-none-match\00", align 1
@asking_origin = internal global [256 x i8] zeroinitializer, align 16
@.str.375 = private unnamed_addr constant [7 x i8] c"origin\00", align 1
@asked_method = internal global [16 x i8] zeroinitializer, align 16
@asked_path = internal global [200 x i8] zeroinitializer, align 16
@.str.376 = private unnamed_addr constant [20 x i8] c"multipart/form-data\00", align 1
@.str.377 = private unnamed_addr constant [9 x i8] c"boundary\00", align 1
@.str.378 = private unnamed_addr constant [34 x i8] c"application/x-www-form-urlencoded\00", align 1
@.str.379 = private unnamed_addr constant [25 x i8] c"application/octet-stream\00", align 1
@.str.380 = private unnamed_addr constant [11 x i8] c"connection\00", align 1
@.str.381 = private unnamed_addr constant [6 x i8] c"close\00", align 1
@upload_count = internal unnamed_addr global i32 0, align 4
@upload_files = internal unnamed_addr global ptr null, align 8
@.str.382 = private unnamed_addr constant [3 x i8] c" ;\00", align 1
@.str.383 = private unnamed_addr constant [2 x i8] c";\00", align 1
@.str.384 = private unnamed_addr constant [3 x i8] c"--\00", align 1
@.str.385 = private unnamed_addr constant [5 x i8] c"\0D\0A--\00", align 1
@.str.386 = private unnamed_addr constant [20 x i8] c"content-disposition\00", align 1
@.str.387 = private unnamed_addr constant [5 x i8] c"name\00", align 1
@.str.388 = private unnamed_addr constant [9 x i8] c"filename\00", align 1
@upload_folder = internal global [1104 x i8] zeroinitializer, align 16
@keep_upload.count = internal unnamed_addr global i64 0, align 8
@.str.391 = private unnamed_addr constant [14 x i8] c"%s/upload%llu\00", align 1
@upload_room = internal unnamed_addr global i32 0, align 4
@.str.392 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.393 = private unnamed_addr constant [13 x i8] c"HTTP/1.1 %d \00", align 1
@.str.394 = private unnamed_addr constant [9 x i8] c"; Secure\00", align 1
@.str.395 = private unnamed_addr constant [42 x i8] c"Content-Type: text/plain; charset=utf-8\0D\0A\00", align 1
@.str.396 = private unnamed_addr constant [34 x i8] c"X-Content-Type-Options: nosniff\0D\0A\00", align 1
@.str.397 = private unnamed_addr constant [30 x i8] c"Access-Control-Allow-Origin: \00", align 1
@.str.398 = private unnamed_addr constant [57 x i8] c"\0D\0AAccess-Control-Allow-Credentials: true\0D\0AVary: Origin\0D\0A\00", align 1
@.str.399 = private unnamed_addr constant [20 x i8] c"%s %s %d (%llu ms)\0A\00", align 1
@.str.400 = private unnamed_addr constant [23 x i8] c"Content-Length: %llu\0D\0A\00", align 1
@.str.401 = private unnamed_addr constant [22 x i8] c"Connection: close\0D\0A\0D\0A\00", align 1
@.str.402 = private unnamed_addr constant [3 x i8] c"/*\00", align 1
@.str.403 = private unnamed_addr constant [3 x i8] c"/:\00", align 1
@.str.404 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.405 = private unnamed_addr constant [3 x i8] c"OK\00", align 1
@.str.406 = private unnamed_addr constant [8 x i8] c"Created\00", align 1
@.str.407 = private unnamed_addr constant [11 x i8] c"No Content\00", align 1
@.str.408 = private unnamed_addr constant [18 x i8] c"Moved Permanently\00", align 1
@.str.409 = private unnamed_addr constant [6 x i8] c"Found\00", align 1
@.str.410 = private unnamed_addr constant [10 x i8] c"See Other\00", align 1
@.str.411 = private unnamed_addr constant [13 x i8] c"Not Modified\00", align 1
@.str.412 = private unnamed_addr constant [12 x i8] c"Bad Request\00", align 1
@.str.413 = private unnamed_addr constant [13 x i8] c"Unauthorized\00", align 1
@.str.414 = private unnamed_addr constant [10 x i8] c"Forbidden\00", align 1
@.str.415 = private unnamed_addr constant [10 x i8] c"Not Found\00", align 1
@.str.416 = private unnamed_addr constant [19 x i8] c"Method Not Allowed\00", align 1
@.str.417 = private unnamed_addr constant [9 x i8] c"Conflict\00", align 1
@.str.418 = private unnamed_addr constant [18 x i8] c"Content Too Large\00", align 1
@.str.419 = private unnamed_addr constant [22 x i8] c"Unprocessable Content\00", align 1
@.str.420 = private unnamed_addr constant [18 x i8] c"Too Many Requests\00", align 1
@.str.421 = private unnamed_addr constant [32 x i8] c"Request Header Fields Too Large\00", align 1
@.str.422 = private unnamed_addr constant [22 x i8] c"Internal Server Error\00", align 1
@.str.423 = private unnamed_addr constant [16 x i8] c"Not Implemented\00", align 1
@.str.424 = private unnamed_addr constant [20 x i8] c"Service Unavailable\00", align 1
@.str.425 = private unnamed_addr constant [7 x i8] c"Status\00", align 1
@.str.426 = private unnamed_addr constant [6 x i8] c"EVERY\00", align 1
@.str.427 = private unnamed_addr constant [3 x i8] c"/\\\00", align 1
@.str.428 = private unnamed_addr constant [22 x i8] c"there is no such file\00", align 1
@.str.429 = private unnamed_addr constant [5 x i8] c"ETag\00", align 1
@.str.430 = private unnamed_addr constant [14 x i8] c"cache-control\00", align 1
@.str.431 = private unnamed_addr constant [14 x i8] c"Cache-Control\00", align 1
@.str.432 = private unnamed_addr constant [9 x i8] c"no-cache\00", align 1
@type_of_file.types = internal unnamed_addr constant [29 x [2 x ptr]] [[2 x ptr] [ptr @.str.433, ptr @.str.434], [2 x ptr] [ptr @.str.435, ptr @.str.434], [2 x ptr] [ptr @.str.436, ptr @.str.437], [2 x ptr] [ptr @.str.438, ptr @.str.439], [2 x ptr] [ptr @.str.440, ptr @.str.439], [2 x ptr] [ptr @.str.441, ptr @.str.165], [2 x ptr] [ptr @.str.442, ptr @.str.443], [2 x ptr] [ptr @.str.444, ptr @.str.445], [2 x ptr] [ptr @.str.446, ptr @.str.447], [2 x ptr] [ptr @.str.448, ptr @.str.449], [2 x ptr] [ptr @.str.450, ptr @.str.451], [2 x ptr] [ptr @.str.452, ptr @.str.453], [2 x ptr] [ptr @.str.454, ptr @.str.453], [2 x ptr] [ptr @.str.455, ptr @.str.456], [2 x ptr] [ptr @.str.457, ptr @.str.458], [2 x ptr] [ptr @.str.459, ptr @.str.460], [2 x ptr] [ptr @.str.461, ptr @.str.462], [2 x ptr] [ptr @.str.463, ptr @.str.464], [2 x ptr] [ptr @.str.465, ptr @.str.466], [2 x ptr] [ptr @.str.467, ptr @.str.468], [2 x ptr] [ptr @.str.469, ptr @.str.470], [2 x ptr] [ptr @.str.471, ptr @.str.472], [2 x ptr] [ptr @.str.473, ptr @.str.474], [2 x ptr] [ptr @.str.475, ptr @.str.476], [2 x ptr] [ptr @.str.477, ptr @.str.478], [2 x ptr] [ptr @.str.479, ptr @.str.480], [2 x ptr] [ptr @.str.481, ptr @.str.482], [2 x ptr] [ptr @.str.483, ptr @.str.484], [2 x ptr] [ptr @.str.485, ptr @.str.486]], align 16
@.str.433 = private unnamed_addr constant [5 x i8] c"html\00", align 1
@.str.434 = private unnamed_addr constant [25 x i8] c"text/html; charset=utf-8\00", align 1
@.str.435 = private unnamed_addr constant [4 x i8] c"htm\00", align 1
@.str.436 = private unnamed_addr constant [4 x i8] c"css\00", align 1
@.str.437 = private unnamed_addr constant [24 x i8] c"text/css; charset=utf-8\00", align 1
@.str.438 = private unnamed_addr constant [3 x i8] c"js\00", align 1
@.str.439 = private unnamed_addr constant [31 x i8] c"text/javascript; charset=utf-8\00", align 1
@.str.440 = private unnamed_addr constant [4 x i8] c"mjs\00", align 1
@.str.441 = private unnamed_addr constant [5 x i8] c"json\00", align 1
@.str.442 = private unnamed_addr constant [4 x i8] c"txt\00", align 1
@.str.443 = private unnamed_addr constant [26 x i8] c"text/plain; charset=utf-8\00", align 1
@.str.444 = private unnamed_addr constant [4 x i8] c"csv\00", align 1
@.str.445 = private unnamed_addr constant [24 x i8] c"text/csv; charset=utf-8\00", align 1
@.str.446 = private unnamed_addr constant [4 x i8] c"xml\00", align 1
@.str.447 = private unnamed_addr constant [16 x i8] c"application/xml\00", align 1
@.str.448 = private unnamed_addr constant [4 x i8] c"svg\00", align 1
@.str.449 = private unnamed_addr constant [14 x i8] c"image/svg+xml\00", align 1
@.str.450 = private unnamed_addr constant [4 x i8] c"png\00", align 1
@.str.451 = private unnamed_addr constant [10 x i8] c"image/png\00", align 1
@.str.452 = private unnamed_addr constant [4 x i8] c"jpg\00", align 1
@.str.453 = private unnamed_addr constant [11 x i8] c"image/jpeg\00", align 1
@.str.454 = private unnamed_addr constant [5 x i8] c"jpeg\00", align 1
@.str.455 = private unnamed_addr constant [4 x i8] c"gif\00", align 1
@.str.456 = private unnamed_addr constant [10 x i8] c"image/gif\00", align 1
@.str.457 = private unnamed_addr constant [5 x i8] c"webp\00", align 1
@.str.458 = private unnamed_addr constant [11 x i8] c"image/webp\00", align 1
@.str.459 = private unnamed_addr constant [5 x i8] c"avif\00", align 1
@.str.460 = private unnamed_addr constant [11 x i8] c"image/avif\00", align 1
@.str.461 = private unnamed_addr constant [4 x i8] c"ico\00", align 1
@.str.462 = private unnamed_addr constant [13 x i8] c"image/x-icon\00", align 1
@.str.463 = private unnamed_addr constant [4 x i8] c"pdf\00", align 1
@.str.464 = private unnamed_addr constant [16 x i8] c"application/pdf\00", align 1
@.str.465 = private unnamed_addr constant [4 x i8] c"zip\00", align 1
@.str.466 = private unnamed_addr constant [16 x i8] c"application/zip\00", align 1
@.str.467 = private unnamed_addr constant [5 x i8] c"wasm\00", align 1
@.str.468 = private unnamed_addr constant [17 x i8] c"application/wasm\00", align 1
@.str.469 = private unnamed_addr constant [4 x i8] c"mp3\00", align 1
@.str.470 = private unnamed_addr constant [11 x i8] c"audio/mpeg\00", align 1
@.str.471 = private unnamed_addr constant [4 x i8] c"wav\00", align 1
@.str.472 = private unnamed_addr constant [10 x i8] c"audio/wav\00", align 1
@.str.473 = private unnamed_addr constant [4 x i8] c"ogg\00", align 1
@.str.474 = private unnamed_addr constant [10 x i8] c"audio/ogg\00", align 1
@.str.475 = private unnamed_addr constant [4 x i8] c"mp4\00", align 1
@.str.476 = private unnamed_addr constant [10 x i8] c"video/mp4\00", align 1
@.str.477 = private unnamed_addr constant [5 x i8] c"webm\00", align 1
@.str.478 = private unnamed_addr constant [11 x i8] c"video/webm\00", align 1
@.str.479 = private unnamed_addr constant [5 x i8] c"woff\00", align 1
@.str.480 = private unnamed_addr constant [10 x i8] c"font/woff\00", align 1
@.str.481 = private unnamed_addr constant [6 x i8] c"woff2\00", align 1
@.str.482 = private unnamed_addr constant [11 x i8] c"font/woff2\00", align 1
@.str.483 = private unnamed_addr constant [4 x i8] c"ttf\00", align 1
@.str.484 = private unnamed_addr constant [9 x i8] c"font/ttf\00", align 1
@.str.485 = private unnamed_addr constant [4 x i8] c"otf\00", align 1
@.str.486 = private unnamed_addr constant [9 x i8] c"font/otf\00", align 1
@.str.487 = private unnamed_addr constant [12 x i8] c"\22%llx-%llx\22\00", align 1

; Function Attrs: noinline nounwind uwtable
define internal i64 @rt_try(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = alloca %struct.Try, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = load ptr, ptr @trying, align 8, !tbaa !14
  store ptr %4, ptr %3, align 16, !tbaa !17
  store ptr %3, ptr @trying, align 8, !tbaa !14
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %6 = call i32 @_setjmp(ptr noundef nonnull %5, ptr noundef null) #56
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i64 %0(ptr noundef %1) #45
  br label %10

10:                                               ; preds = %2, %8
  %11 = phi i64 [ %9, %8 ], [ 1, %2 ]
  %12 = load ptr, ptr %3, align 16, !tbaa !17
  store ptr %12, ptr @trying, align 8, !tbaa !14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  tail call void @rt_fail(ptr noundef nonnull @.str, i32 noundef %2) #57
  unreachable

7:                                                ; preds = %3
  %8 = trunc nuw nsw i64 %0 to i32
  store i32 %8, ptr @next_status, align 4, !tbaa !10
  tail call void @rt_fail(ptr noundef %1, i32 noundef %2) #57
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
  tail call void @longjmp(ptr noundef nonnull %10, i32 noundef 1) #58
  unreachable

11:                                               ; preds = %2
  %12 = load ptr, ptr @test_name, align 8, !tbaa !19
  %13 = icmp eq ptr %12, null
  br i1 %13, label %15, label %14

14:                                               ; preds = %11
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef %1) #57
  unreachable

15:                                               ; preds = %11
  %16 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %17 = tail call i32 @fflush(ptr noundef %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %18 = call ptr @__acrt_iob_func(i32 noundef 2) #45
  %19 = call i32 @fputs(ptr noundef nonnull @.str.4, ptr noundef %18)
  %20 = call ptr @__acrt_iob_func(i32 noundef 2) #45
  %21 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %20)
  %22 = call ptr @__acrt_iob_func(i32 noundef 2) #45
  %23 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %22)
  %24 = call ptr @__acrt_iob_func(i32 noundef 2) #45
  %25 = call i32 @fputs(ptr noundef %0, ptr noundef %24)
  %26 = call ptr @__acrt_iob_func(i32 noundef 2) #45
  %27 = call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %26)
  call void @_Exit(i32 noundef 1) #59
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_not_nothing(ptr noundef readnone captures(address_is_null) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.1, ptr noundef %1)
  %7 = tail call ptr @rt_join(ptr noundef %6, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #57
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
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
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #57
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %5 = tail call i32 @fputs(ptr noundef nonnull @.str.193, ptr noundef %4)
  %6 = load ptr, ptr @test_name, align 8, !tbaa !19
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %8 = tail call i32 @fputs(ptr noundef %6, ptr noundef %7)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %22, label %10

10:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @write_place(ptr noundef %3, i32 noundef %1)
  %11 = load i32, ptr %3, align 16
  %12 = icmp eq i32 %11, 544108320
  %13 = select i1 %12, ptr @.str.60, ptr @.str.18
  %14 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %15 = call i32 @fputs(ptr noundef nonnull %13, ptr noundef %14)
  %16 = load i32, ptr %3, align 16
  %17 = icmp eq i32 %16, 544108320
  %18 = select i1 %17, i64 4, i64 1
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 %18
  %20 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %21 = call i32 @fputs(ptr noundef nonnull %19, ptr noundef %20)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %22

22:                                               ; preds = %10, %2
  %23 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %24 = call i32 @fputs(ptr noundef nonnull @.str.5, ptr noundef %23)
  %25 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %26 = call i32 @fputs(ptr noundef %0, ptr noundef %25)
  %27 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %28 = call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %27)
  %29 = call ptr @__acrt_iob_func(i32 noundef 1) #45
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
  %10 = phi ptr [ %11, %17 ], [ @.str.9, %5 ]
  %11 = phi ptr [ %21, %17 ], [ %3, %5 ]
  %12 = phi i32 [ %15, %17 ], [ 0, %5 ]
  %13 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 9) #45
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1
  %15 = tail call i32 @atoi(ptr noundef nonnull %14)
  %16 = icmp slt i32 %15, %1
  br i1 %16, label %17, label %24

17:                                               ; preds = %8
  %18 = tail call i64 @strcspn(ptr noundef nonnull %11, ptr noundef nonnull @.str.170)
  %19 = trunc i64 %18 to i32
  %20 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %11, i32 noundef 10) #45
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %22 = load i8, ptr %21, align 1, !tbaa !21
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
  %31 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.171, i32 noundef %27, ptr noundef nonnull %26, i32 noundef %30)
  br label %34

32:                                               ; preds = %2, %24
  %33 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %0, i64 noundef 300, ptr noundef nonnull @.str.172, i32 noundef %1)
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
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @GetCurrentThreadStackLimits(ptr noundef nonnull %2, ptr noundef nonnull %3) #45
  %4 = load i64, ptr %3, align 8, !tbaa !22
  %5 = inttoptr i64 %4 to ptr
  store ptr %5, ptr @stack_base, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  store i32 65536, ptr %1, align 4, !tbaa !24
  %6 = call i32 @SetThreadStackGuarantee(ptr noundef nonnull %1) #45
  %7 = load i1, ptr @watch_stack.watching, align 1
  br i1 %7, label %10, label %8

8:                                                ; preds = %0
  %9 = call ptr @AddVectoredExceptionHandler(i32 noundef 1, ptr noundef nonnull @broken_access) #45
  br label %10

10:                                               ; preds = %8, %0
  store i1 true, ptr @watch_stack.watching, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  br label %11

11:                                               ; preds = %24, %10
  %12 = phi i64 [ 0, %10 ], [ %32, %24 ]
  %13 = phi i64 [ 0, %10 ], [ %35, %24 ]
  %14 = shl nuw nsw i64 %13, 3
  %15 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %12
  %16 = load i16, ptr %15, align 2, !tbaa !26
  %17 = zext i16 %16 to i64
  %18 = icmp samesign ugt i64 %14, %17
  %19 = zext i1 %18 to i64
  %20 = add i64 %12, %19
  %21 = trunc i64 %20 to i8
  %22 = getelementptr inbounds nuw i8, ptr @class_of, i64 %13
  store i8 %21, ptr %22, align 2, !tbaa !21
  %23 = icmp eq i64 %13, 1032
  br i1 %23, label %36, label %24, !llvm.loop !28

24:                                               ; preds = %11
  %25 = or disjoint i64 %13, 1
  %26 = shl nuw nsw i64 %25, 3
  %27 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %20
  %28 = load i16, ptr %27, align 2, !tbaa !26
  %29 = zext i16 %28 to i64
  %30 = icmp samesign ugt i64 %26, %29
  %31 = zext i1 %30 to i64
  %32 = add i64 %20, %31
  %33 = trunc i64 %32 to i8
  %34 = getelementptr inbounds nuw i8, ptr @class_of, i64 %25
  store i8 %33, ptr %34, align 1, !tbaa !21
  %35 = add nuw nsw i64 %13, 2
  br label %11

36:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %37 = load i64, ptr @root_count, align 8, !tbaa !22
  %38 = icmp eq i64 %37, 4096
  br i1 %38, label %39, label %40

39:                                               ; preds = %36
  call fastcc void @out_of_memory() #57
  unreachable

40:                                               ; preds = %36
  %41 = add i64 %37, 1
  store i64 %41, ptr @root_count, align 8, !tbaa !22
  %42 = getelementptr inbounds nuw ptr, ptr @roots, i64 %37
  store ptr @problem, ptr %42, align 8, !tbaa !30
  %43 = call i32 @SetConsoleOutputCP(i32 noundef 65001) #45
  %44 = call i32 @SetConsoleCP(i32 noundef 65001) #45
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_root(ptr noundef %0) local_unnamed_addr #6 {
  %2 = load i64, ptr @root_count, align 8, !tbaa !22
  %3 = icmp eq i64 %2, 4096
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @out_of_memory() #57
  unreachable

5:                                                ; preds = %1
  %6 = add i64 %2, 1
  store i64 %6, ptr @root_count, align 8, !tbaa !22
  %7 = getelementptr inbounds nuw ptr, ptr @roots, i64 %2
  store ptr %0, ptr %7, align 8, !tbaa !30
  ret void
}

declare dllimport i32 @SetConsoleOutputCP(i32 noundef) local_unnamed_addr #9

declare dllimport i32 @SetConsoleCP(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal void @rt_end() local_unnamed_addr #6 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %2 = tail call i32 @fflush(ptr noundef %1)
  ret void
}

; Function Attrs: nounwind uwtable
define internal noundef i64 @rt_add(i64 noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %0, i64 %1)
  %5 = extractvalue { i64, i1 } %4, 1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #57
  unreachable

5:                                                ; preds = %3
  %6 = tail call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 0, i64 %0)
  %7 = extractvalue { i64, i1 } %6, 1
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %2) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.8, i32 noundef %2) #57
  unreachable

6:                                                ; preds = %3
  %7 = fdiv double %0, %1
  ret double %7
}

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @out_of_memory() unnamed_addr #5 {
  %1 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %2 = tail call i32 @fflush(ptr noundef %1)
  %3 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %4 = tail call i32 @fputs(ptr noundef nonnull @.str.175, ptr noundef %3)
  tail call void @_Exit(i32 noundef 1) #59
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
  br i1 %9, label %10, label %76

10:                                               ; preds = %8
  %11 = add i64 %0, 65632
  %12 = lshr i64 %11, 16
  %13 = and i64 %11, -65536
  %14 = tail call ptr @VirtualAlloc(ptr noundef null, i64 noundef range(i64 0, -65535) %13, i32 noundef 12288, i32 noundef 4) #45
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call fastcc void @out_of_memory() #57
  unreachable

17:                                               ; preds = %10
  %18 = zext i1 %1 to i8
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %20, align 8
  store i64 %3, ptr %19, align 8, !tbaa !22
  %21 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i64 1, ptr %21, align 8, !tbaa !22
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 32
  store i64 %12, ptr %22, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i8 %18, ptr %23, align 8, !tbaa !32
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 41
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %24, i8 0, i64 7, i1 false)
  store ptr %27, ptr %25, align 8, !tbaa !34
  store i8 0, ptr %27, align 8, !tbaa !21
  %28 = ptrtoint ptr %27 to i64
  %29 = and i64 %28, -16
  %30 = add i64 %29, 16
  %31 = inttoptr i64 %30 to ptr
  store ptr %31, ptr %26, align 8, !tbaa !37
  %32 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %32, ptr %14, align 8, !tbaa !39
  store ptr %14, ptr @blocks, align 8, !tbaa !38
  %33 = load i64, ptr @table_used, align 8, !tbaa !22
  %34 = add i64 %33, %12
  %35 = shl i64 %34, 1
  %36 = load i64, ptr @table_size, align 8, !tbaa !22
  %37 = icmp ugt i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %17
  tail call fastcc void @table_rebuild(i64 noundef %34)
  %39 = load ptr, ptr %26, align 8, !tbaa !37
  br label %220

40:                                               ; preds = %17
  %41 = ptrtoint ptr %14 to i64
  %42 = lshr i64 %41, 16
  %43 = icmp eq i64 %12, 0
  br i1 %43, label %47, label %44

44:                                               ; preds = %40
  %45 = add i64 %36, -1
  %46 = load ptr, ptr @table, align 8, !tbaa !40
  br label %50

47:                                               ; preds = %63, %40
  %48 = load i64, ptr @lowest, align 8, !tbaa !22
  %49 = icmp ugt i64 %48, %41
  br i1 %49, label %69, label %70

50:                                               ; preds = %63, %44
  %51 = phi i64 [ 0, %44 ], [ %67, %63 ]
  %52 = add nuw nsw i64 %51, %42
  %53 = mul i64 %52, -7046029254386353131
  %54 = lshr i64 %53, 20
  br label %55

55:                                               ; preds = %55, %50
  %56 = phi i64 [ %54, %50 ], [ %62, %55 ]
  %57 = and i64 %56, %45
  %58 = shl i64 %57, 4
  %59 = getelementptr inbounds nuw i8, ptr %46, i64 %58
  %60 = load ptr, ptr %59, align 8, !tbaa !38
  %61 = icmp eq ptr %60, null
  %62 = add i64 %57, 1
  br i1 %61, label %63, label %55, !llvm.loop !42

63:                                               ; preds = %55
  %64 = getelementptr inbounds nuw i8, ptr %46, i64 %58
  %65 = inttoptr i64 %52 to ptr
  store ptr %65, ptr %64, align 8, !tbaa !38
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 8
  store ptr %14, ptr %66, align 8, !tbaa !38
  %67 = add nuw nsw i64 %51, 1
  %68 = icmp eq i64 %67, %12
  br i1 %68, label %47, label %50, !llvm.loop !43

69:                                               ; preds = %47
  store i64 %41, ptr @lowest, align 8, !tbaa !22
  br label %70

70:                                               ; preds = %69, %47
  %71 = add i64 %13, %41
  %72 = load i64, ptr @highest, align 8, !tbaa !22
  %73 = icmp ugt i64 %71, %72
  br i1 %73, label %74, label %75

74:                                               ; preds = %70
  store i64 %71, ptr @highest, align 8, !tbaa !22
  br label %75

75:                                               ; preds = %74, %70
  store i64 %34, ptr @table_used, align 8, !tbaa !22
  br label %220

76:                                               ; preds = %8
  %77 = add nsw i64 %0, 8
  %78 = lshr i64 %77, 3
  %79 = getelementptr inbounds nuw i8, ptr @class_of, i64 %78
  %80 = load i8, ptr %79, align 1, !tbaa !21
  %81 = zext i8 %80 to i64
  %82 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %81
  %83 = zext i1 %1 to i64
  %84 = getelementptr inbounds nuw ptr, ptr %82, i64 %83
  %85 = load ptr, ptr %84, align 8, !tbaa !44
  %86 = icmp eq ptr %85, null
  br i1 %86, label %91, label %87

87:                                               ; preds = %76
  %88 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %81
  %89 = load i16, ptr %88, align 2, !tbaa !26
  %90 = zext i16 %89 to i64
  br label %216

91:                                               ; preds = %76
  %92 = zext i1 %1 to i8
  %93 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  %94 = icmp eq ptr %93, null
  br i1 %94, label %97, label %95

95:                                               ; preds = %91
  %96 = load ptr, ptr %93, align 8, !tbaa !39
  br label %118

97:                                               ; preds = %91
  %98 = tail call ptr @VirtualAlloc(ptr noundef null, i64 noundef 1048576, i32 noundef 12288, i32 noundef 4) #45
  %99 = icmp eq ptr %98, null
  br i1 %99, label %117, label %100

100:                                              ; preds = %97
  %101 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  store ptr %101, ptr %98, align 8, !tbaa !39
  %102 = getelementptr inbounds nuw i8, ptr %98, i64 65536
  store ptr %98, ptr %102, align 8, !tbaa !39
  %103 = getelementptr inbounds nuw i8, ptr %98, i64 131072
  store ptr %102, ptr %103, align 8, !tbaa !39
  %104 = getelementptr inbounds nuw i8, ptr %98, i64 196608
  store ptr %103, ptr %104, align 8, !tbaa !39
  %105 = getelementptr inbounds nuw i8, ptr %98, i64 262144
  store ptr %104, ptr %105, align 8, !tbaa !39
  %106 = getelementptr inbounds nuw i8, ptr %98, i64 327680
  store ptr %105, ptr %106, align 8, !tbaa !39
  %107 = getelementptr inbounds nuw i8, ptr %98, i64 393216
  store ptr %106, ptr %107, align 8, !tbaa !39
  %108 = getelementptr inbounds nuw i8, ptr %98, i64 458752
  store ptr %107, ptr %108, align 8, !tbaa !39
  %109 = getelementptr inbounds nuw i8, ptr %98, i64 524288
  store ptr %108, ptr %109, align 8, !tbaa !39
  %110 = getelementptr inbounds nuw i8, ptr %98, i64 589824
  store ptr %109, ptr %110, align 8, !tbaa !39
  %111 = getelementptr inbounds nuw i8, ptr %98, i64 655360
  store ptr %110, ptr %111, align 8, !tbaa !39
  %112 = getelementptr inbounds nuw i8, ptr %98, i64 720896
  store ptr %111, ptr %112, align 8, !tbaa !39
  %113 = getelementptr inbounds nuw i8, ptr %98, i64 786432
  store ptr %112, ptr %113, align 8, !tbaa !39
  %114 = getelementptr inbounds nuw i8, ptr %98, i64 851968
  store ptr %113, ptr %114, align 8, !tbaa !39
  %115 = getelementptr inbounds nuw i8, ptr %98, i64 917504
  store ptr %114, ptr %115, align 8, !tbaa !39
  %116 = getelementptr inbounds nuw i8, ptr %98, i64 983040
  store ptr %115, ptr %116, align 8, !tbaa !39
  br label %118

117:                                              ; preds = %97
  tail call fastcc void @out_of_memory() #57
  unreachable

118:                                              ; preds = %100, %95
  %119 = phi ptr [ %115, %100 ], [ %96, %95 ]
  %120 = phi ptr [ %116, %100 ], [ %93, %95 ]
  store ptr %119, ptr @spare_blocks, align 8, !tbaa !38
  %121 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %81
  %122 = load i16, ptr %121, align 2, !tbaa !26
  %123 = zext i16 %122 to i64
  %124 = zext i16 %122 to i32
  %125 = add nuw nsw i32 %124, 1
  %126 = udiv i32 65456, %125
  %127 = zext nneg i32 %126 to i64
  %128 = add nuw nsw i64 %123, 4294967295
  %129 = udiv i64 %128, %123
  store ptr null, ptr %120, align 8, !tbaa !38
  %130 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store i64 %129, ptr %130, align 8, !tbaa !22
  %131 = getelementptr inbounds nuw i8, ptr %120, i64 16
  store i64 %123, ptr %131, align 8, !tbaa !22
  %132 = getelementptr inbounds nuw i8, ptr %120, i64 24
  store i64 %127, ptr %132, align 8, !tbaa !22
  %133 = getelementptr inbounds nuw i8, ptr %120, i64 32
  store i64 1, ptr %133, align 8, !tbaa !22
  %134 = getelementptr inbounds nuw i8, ptr %120, i64 40
  store i8 %92, ptr %134, align 8, !tbaa !32
  %135 = getelementptr inbounds nuw i8, ptr %120, i64 41
  %136 = getelementptr inbounds nuw i8, ptr %120, i64 48
  %137 = getelementptr inbounds nuw i8, ptr %120, i64 56
  %138 = getelementptr inbounds nuw i8, ptr %120, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %135, i8 0, i64 7, i1 false)
  store ptr %138, ptr %136, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %138, i8 0, i64 %127, i1 false)
  %139 = ptrtoint ptr %138 to i64
  %140 = add i64 %139, 15
  %141 = add i64 %140, %127
  %142 = and i64 %141, -16
  %143 = inttoptr i64 %142 to ptr
  store ptr %143, ptr %137, align 8, !tbaa !37
  %144 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %144, ptr %120, align 8, !tbaa !39
  store ptr %120, ptr @blocks, align 8, !tbaa !38
  %145 = load i64, ptr @table_used, align 8, !tbaa !22
  %146 = add i64 %145, 1
  %147 = shl i64 %146, 1
  %148 = load i64, ptr @table_size, align 8, !tbaa !22
  %149 = icmp ugt i64 %147, %148
  br i1 %149, label %150, label %152

150:                                              ; preds = %118
  tail call fastcc void @table_rebuild(i64 noundef %146)
  %151 = load ptr, ptr %137, align 8, !tbaa !37
  br label %180

152:                                              ; preds = %118
  %153 = ptrtoint ptr %120 to i64
  %154 = lshr i64 %153, 16
  %155 = add i64 %148, -1
  %156 = load ptr, ptr @table, align 8, !tbaa !40
  %157 = mul i64 %154, -7046029254386353131
  %158 = lshr i64 %157, 20
  br label %159

159:                                              ; preds = %159, %152
  %160 = phi i64 [ %158, %152 ], [ %166, %159 ]
  %161 = and i64 %160, %155
  %162 = shl i64 %161, 4
  %163 = getelementptr inbounds nuw i8, ptr %156, i64 %162
  %164 = load ptr, ptr %163, align 8, !tbaa !38
  %165 = icmp eq ptr %164, null
  %166 = add i64 %161, 1
  br i1 %165, label %167, label %159, !llvm.loop !42

167:                                              ; preds = %159
  %168 = getelementptr inbounds nuw i8, ptr %156, i64 %162
  %169 = inttoptr i64 %154 to ptr
  store ptr %169, ptr %168, align 8, !tbaa !38
  %170 = getelementptr inbounds nuw i8, ptr %168, i64 8
  store ptr %120, ptr %170, align 8, !tbaa !38
  %171 = load i64, ptr @lowest, align 8, !tbaa !22
  %172 = icmp ugt i64 %171, %153
  br i1 %172, label %173, label %174

173:                                              ; preds = %167
  store i64 %153, ptr @lowest, align 8, !tbaa !22
  br label %174

174:                                              ; preds = %173, %167
  %175 = add i64 %153, 65536
  %176 = load i64, ptr @highest, align 8, !tbaa !22
  %177 = icmp ugt i64 %175, %176
  br i1 %177, label %178, label %179

178:                                              ; preds = %174
  store i64 %175, ptr @highest, align 8, !tbaa !22
  br label %179

179:                                              ; preds = %178, %174
  store i64 %146, ptr @table_used, align 8, !tbaa !22
  br label %180

180:                                              ; preds = %179, %150
  %181 = phi ptr [ %143, %179 ], [ %151, %150 ]
  %182 = load ptr, ptr %84, align 8, !tbaa !44
  %183 = and i64 %127, 3
  %184 = icmp eq i64 %183, 0
  br i1 %184, label %194, label %185

185:                                              ; preds = %180, %185
  %186 = phi ptr [ %191, %185 ], [ %182, %180 ]
  %187 = phi i64 [ %189, %185 ], [ %127, %180 ]
  %188 = phi i64 [ %192, %185 ], [ 0, %180 ]
  %189 = add i64 %187, -1
  %190 = mul i64 %189, %123
  %191 = getelementptr inbounds nuw i8, ptr %181, i64 %190
  store ptr %186, ptr %191, align 8, !tbaa !46
  %192 = add i64 %188, 1
  %193 = icmp eq i64 %192, %183
  br i1 %193, label %194, label %185, !llvm.loop !48

194:                                              ; preds = %185, %180
  %195 = phi ptr [ %182, %180 ], [ %191, %185 ]
  %196 = phi i64 [ %127, %180 ], [ %189, %185 ]
  %197 = add nsw i32 %126, -1
  %198 = icmp ult i32 %197, 3
  br i1 %198, label %215, label %199

199:                                              ; preds = %194, %199
  %200 = phi ptr [ %213, %199 ], [ %195, %194 ]
  %201 = phi i64 [ %211, %199 ], [ %196, %194 ]
  %202 = add i64 %201, -1
  %203 = mul i64 %202, %123
  %204 = getelementptr inbounds nuw i8, ptr %181, i64 %203
  store ptr %200, ptr %204, align 8, !tbaa !46
  %205 = add i64 %201, -2
  %206 = mul i64 %205, %123
  %207 = getelementptr inbounds nuw i8, ptr %181, i64 %206
  store ptr %204, ptr %207, align 8, !tbaa !46
  %208 = add i64 %201, -3
  %209 = mul i64 %208, %123
  %210 = getelementptr inbounds nuw i8, ptr %181, i64 %209
  store ptr %207, ptr %210, align 8, !tbaa !46
  %211 = add i64 %201, -4
  %212 = mul i64 %211, %123
  %213 = getelementptr inbounds nuw i8, ptr %181, i64 %212
  store ptr %210, ptr %213, align 8, !tbaa !46
  %214 = icmp eq i64 %211, 0
  br i1 %214, label %215, label %199, !llvm.loop !50

215:                                              ; preds = %199, %194
  store ptr %181, ptr %84, align 8, !tbaa !44
  br label %216

216:                                              ; preds = %87, %215
  %217 = phi i64 [ %90, %87 ], [ %123, %215 ]
  %218 = phi ptr [ %85, %87 ], [ %181, %215 ]
  %219 = load ptr, ptr %218, align 8, !tbaa !46
  store ptr %219, ptr %84, align 8, !tbaa !44
  br label %220

220:                                              ; preds = %75, %38, %216
  %221 = phi i64 [ %217, %216 ], [ %3, %38 ], [ %3, %75 ]
  %222 = phi ptr [ %218, %216 ], [ %39, %38 ], [ %31, %75 ]
  %223 = load i64, ptr @allocated, align 8, !tbaa !22
  %224 = add i64 %223, %221
  store i64 %224, ptr @allocated, align 8, !tbaa !22
  br i1 %1, label %225, label %226

225:                                              ; preds = %220
  tail call void @llvm.memset.p0.i64(ptr align 1 %222, i8 0, i64 %221, i1 false)
  br label %226

226:                                              ; preds = %225, %220
  ret ptr %222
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
  store i8 %11, ptr %13, align 1, !tbaa !21
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !51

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
  br i1 %42, label %43, label %29, !llvm.loop !52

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
  br i1 %56, label %57, label %48, !llvm.loop !55

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %59 = add i64 %58, 1
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr nonnull readonly align 16 %3, i64 %58, i1 false)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 %58
  store i8 0, ptr %61, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %60
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_dec_text(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %2) #45
  %4 = add i64 %3, 1
  %5 = call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr nonnull readonly align 16 %2, i64 %3, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 %3
  store i8 0, ptr %6, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc void @write_dec(ptr noundef %0, double noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.176, i32 noundef 15, double noundef %1)
  %4 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  %5 = fcmp oeq double %4, %1
  br i1 %5, label %13, label %6

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.176, i32 noundef 16, double noundef %1)
  %8 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  %9 = fcmp oeq double %8, %1
  br i1 %9, label %13, label %10

10:                                               ; preds = %6
  %11 = tail call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %0, i64 noundef 40, ptr noundef nonnull @.str.176, i32 noundef 17, double noundef %1)
  %12 = tail call double @strtod(ptr noundef captures(none) %0, ptr noundef null) #45
  br label %13

13:                                               ; preds = %10, %6, %2
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = fcmp ueq double %14, 0x7FF0000000000000
  br i1 %15, label %22, label %16

16:                                               ; preds = %13
  %17 = tail call ptr @strpbrk(ptr noundef %0, ptr noundef nonnull @.str.177) #45
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %22

19:                                               ; preds = %16
  %20 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %0)
  %21 = getelementptr inbounds i8, ptr %0, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %21, ptr noundef nonnull align 1 dereferenceable(3) @.str.178, i64 3, i1 false)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  %6 = call i32 @__stdio_common_vsprintf(i64 noundef 2, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %5) #45
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
  %27 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  %4 = alloca [20 x i8], align 16
  %5 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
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
  %20 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %19) #45
  br label %21

21:                                               ; preds = %10, %16
  %22 = phi i64 [ %20, %16 ], [ 40, %10 ]
  %23 = add i64 %22, %11
  %24 = add nuw nsw i64 %12, 1
  %25 = icmp eq i64 %24, %0
  br i1 %25, label %8, label %10, !llvm.loop !57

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
  store i8 %46, ptr %48, align 1, !tbaa !21
  %49 = udiv i64 %43, 10
  %50 = icmp ult i64 %43, 10
  br i1 %50, label %51, label %41, !llvm.loop !51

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
  br i1 %77, label %78, label %64, !llvm.loop !58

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
  br i1 %91, label %92, label %83, !llvm.loop !59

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
  %98 = load i64, ptr %37, align 8, !tbaa !22
  %99 = inttoptr i64 %98 to ptr
  %100 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %99) #45
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr nonnull align 1 %99, i64 %100, i1 false)
  br label %101

101:                                              ; preds = %92, %97, %94
  %102 = phi i64 [ %93, %92 ], [ %100, %97 ], [ %96, %94 ]
  %103 = getelementptr inbounds nuw i8, ptr %34, i64 %102
  %104 = add nuw nsw i64 %33, 1
  %105 = icmp eq i64 %104, %0
  br i1 %105, label %30, label %32, !llvm.loop !60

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
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %115
}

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
  tail call fastcc void @out_of_memory() #57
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
  br i1 %50, label %19, label %34, !llvm.loop !62

51:                                               ; preds = %2, %32
  %52 = phi ptr [ %14, %32 ], [ @.str.9, %2 ]
  ret ptr %52
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = sext i32 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal i64 @rt_text_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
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
  br i1 %13, label %14, label %4, !llvm.loop !63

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
  br i1 %15, label %16, label %6, !llvm.loop !63

16:                                               ; preds = %6
  %17 = icmp slt i64 %1, 0
  %18 = select i1 %17, i64 %12, i64 0
  %19 = add nsw i64 %18, %1
  %20 = icmp ult i64 %19, %12
  br i1 %20, label %23, label %21

21:                                               ; preds = %3, %16
  %22 = phi i64 [ %12, %16 ], [ 0, %3 ]
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %22, i32 noundef %2) #57
  unreachable

23:                                               ; preds = %16
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %29, label %40

25:                                               ; preds = %33
  %26 = icmp ult i64 %31, 2
  %27 = icmp eq i8 %36, 0
  %28 = or i1 %26, %27
  br i1 %28, label %38, label %29, !llvm.loop !64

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
  br i1 %37, label %33, label %25, !llvm.loop !65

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
  br i1 %46, label %42, label %47, !llvm.loop !65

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
  br i1 %15, label %16, label %6, !llvm.loop !63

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
  br i1 %34, label %35, label %46, !llvm.loop !64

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
  br i1 %45, label %41, label %33, !llvm.loop !65

46:                                               ; preds = %33, %35, %31
  %47 = phi i8 [ %4, %31 ], [ 0, %35 ], [ %44, %33 ]
  %48 = phi ptr [ %0, %31 ], [ %38, %35 ], [ %43, %33 ]
  %49 = sub nsw i64 %29, %23
  br label %52

50:                                               ; preds = %58
  %51 = icmp samesign ugt i64 %54, 1
  br i1 %51, label %52, label %63, !llvm.loop !64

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
  br i1 %62, label %58, label %50, !llvm.loop !65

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
  %72 = phi ptr [ %69, %63 ], [ @.str.9, %16 ]
  ret ptr %72
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_text_has(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = icmp ne ptr %3, null
  %5 = zext i1 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_starts_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3) #45
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i64
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strncmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal range(i64 0, 2) i64 @rt_ends_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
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
define internal i64 @rt_find(ptr noundef readonly %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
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
  br i1 %30, label %31, label %15, !llvm.loop !66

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
  br i1 %46, label %47, label %38, !llvm.loop !67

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
  br i1 %18, label %10, label %12, !llvm.loop !68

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
  %31 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %30, ptr noundef nonnull dereferenceable(1) %29) #45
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
  %42 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %41, ptr noundef nonnull dereferenceable(1) %1) #45
  %43 = icmp eq ptr %42, null
  br i1 %43, label %28, label %32, !llvm.loop !69

44:                                               ; preds = %7, %10, %3, %28
  %45 = phi ptr [ %25, %28 ], [ %0, %3 ], [ %0, %10 ], [ %0, %7 ]
  ret ptr %45
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias noundef readonly captures(none)) local_unnamed_addr #18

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
  br label %2, !llvm.loop !70

7:                                                ; preds = %2
  %8 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #45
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
  br i1 %17, label %18, label %10, !llvm.loop !71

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
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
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
  br i1 %18, label %19, label %8, !llvm.loop !72

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_upper(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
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
  br i1 %18, label %19, label %8, !llvm.loop !72

19:                                               ; preds = %15, %1
  ret ptr %4
}

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_title(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %0) #45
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
  br i1 %35, label %8, label %9, !llvm.loop !73
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_text_to_int(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = tail call ptr @_errno() #45
  store i32 0, ptr %4, align 4, !tbaa !10
  %5 = call i64 @strtoll(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 10)
  %6 = load ptr, ptr %3, align 8, !tbaa !19
  %7 = icmp eq ptr %6, %0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = tail call ptr @_errno() #45
  %10 = load i32, ptr %9, align 4, !tbaa !10
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %8
  %13 = tail call i64 @strspn(ptr noundef %6, ptr noundef nonnull @.str.10) #45
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 %13
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %12, %8, %2
  %18 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %19 = tail call ptr @rt_join(ptr noundef %18, ptr noundef nonnull @.str.11)
  tail call void @rt_fail(ptr noundef %19, i32 noundef %1) #57
  unreachable

20:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %5
}

declare dllimport ptr @_errno() local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local i64 @strtoll(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #19

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal double @rt_text_to_dec(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = call double @strtod(ptr noundef %0, ptr noundef nonnull %3) #45
  %5 = load ptr, ptr %3, align 8, !tbaa !19
  %6 = icmp eq ptr %5, %0
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = tail call i64 @strspn(ptr noundef %5, ptr noundef nonnull @.str.10) #45
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 %8
  %10 = load i8, ptr %9, align 1, !tbaa !21
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %7, %2
  %13 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %14 = tail call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.12)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %1) #57
  unreachable

15:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret double %4
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local double @strtod(ptr noundef readonly, ptr noundef captures(none)) local_unnamed_addr #19

; Function Attrs: nounwind uwtable
define internal i64 @rt_dec_to_int(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call double @llvm.fabs.f64(double %0)
  %4 = fcmp olt double %3, 0x43E0000000000000
  br i1 %4, label %6, label %5

5:                                                ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.7, i32 noundef %1) #57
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
  store i64 %1, ptr %13, align 8, !tbaa !74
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
  store ptr %19, ptr %22, align 8, !tbaa !77
  br label %23

23:                                               ; preds = %18, %12
  %24 = phi i64 [ 8, %12 ], [ %20, %18 ]
  %25 = phi i64 [ %0, %12 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !22
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !78
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_item(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !79
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !22
  ret i64 %6
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #57
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !79
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !22
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal void @rt_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i32 noundef %3) local_unnamed_addr #6 {
  %5 = load i64, ptr %0, align 8, !tbaa !78
  %6 = icmp ult i64 %1, %5
  br i1 %6, label %13, label %7

7:                                                ; preds = %4
  %8 = icmp slt i64 %1, 0
  %9 = select i1 %8, i64 %5, i64 0
  %10 = add nsw i64 %9, %1
  %11 = icmp ult i64 %10, %5
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %5, i32 noundef %3) #57
  unreachable

13:                                               ; preds = %7, %4
  %14 = phi i64 [ %1, %4 ], [ %10, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !79
  %17 = getelementptr inbounds i64, ptr %16, i64 %14
  store i64 %2, ptr %17, align 8, !tbaa !22
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !78
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !80
  %6 = icmp eq i64 %3, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %8 = load i64, ptr %0, align 8, !tbaa !78
  br label %9

9:                                                ; preds = %7, %2
  %10 = phi i64 [ %8, %7 ], [ %3, %2 ]
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !79
  %13 = add nsw i64 %10, 1
  store i64 %13, ptr %0, align 8, !tbaa !78
  %14 = getelementptr inbounds i64, ptr %12, i64 %10
  store i64 %1, ptr %14, align 8, !tbaa !22
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @grow(ptr noundef captures(none) %0) unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !80
  %4 = icmp eq i64 %3, 0
  %5 = shl nsw i64 %3, 1
  %6 = select i1 %4, i64 4, i64 %5
  %7 = shl i64 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !74
  %10 = icmp ne i64 %9, 0
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext %10)
  %12 = load i64, ptr %0, align 8, !tbaa !78
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !79
  %17 = shl i64 %12, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %16, i64 %17, i1 false)
  br label %18

18:                                               ; preds = %14, %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr %11, ptr %19, align 8, !tbaa !79
  store i64 %6, ptr %2, align 8, !tbaa !80
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_add_all(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %1, align 8, !tbaa !78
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
  %12 = load ptr, ptr %6, align 8, !tbaa !79
  %13 = getelementptr inbounds nuw i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8, !tbaa !22
  %15 = load i64, ptr %0, align 8, !tbaa !78
  %16 = load i64, ptr %7, align 8, !tbaa !80
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %10
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %19 = load i64, ptr %0, align 8, !tbaa !78
  br label %20

20:                                               ; preds = %10, %18
  %21 = phi i64 [ %19, %18 ], [ %15, %10 ]
  %22 = load ptr, ptr %8, align 8, !tbaa !79
  %23 = add nsw i64 %21, 1
  store i64 %23, ptr %0, align 8, !tbaa !78
  %24 = getelementptr inbounds i64, ptr %22, i64 %21
  store i64 %14, ptr %24, align 8, !tbaa !22
  %25 = add nuw nsw i64 %11, 1
  %26 = icmp eq i64 %25, %3
  br i1 %26, label %9, label %10, !llvm.loop !81
}

; Function Attrs: nounwind uwtable
define internal void @rt_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !80
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %3
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %9 = load i64, ptr %0, align 8, !tbaa !78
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
  %19 = load ptr, ptr %18, align 8, !tbaa !79
  %20 = add nsw i64 %11, 1
  store i64 %20, ptr %0, align 8, !tbaa !78
  %21 = getelementptr inbounds i64, ptr %19, i64 %11
  store i64 %2, ptr %21, align 8, !tbaa !22
  %22 = getelementptr inbounds i64, ptr %19, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %24 = load i64, ptr %0, align 8, !tbaa !78
  %25 = xor i64 %17, -1
  %26 = add i64 %24, %25
  %27 = shl i64 %26, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %23, ptr align 8 %22, i64 %27, i1 false)
  %28 = load ptr, ptr %18, align 8, !tbaa !79
  %29 = getelementptr inbounds i64, ptr %28, i64 %17
  store i64 %2, ptr %29, align 8, !tbaa !22
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_remove_at(ptr noundef captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
  %5 = icmp slt i64 %1, 0
  %6 = select i1 %5, i64 %4, i64 0
  %7 = add nsw i64 %6, %1
  %8 = icmp ult i64 %7, %4
  br i1 %8, label %10, label %9

9:                                                ; preds = %3
  tail call fastcc void @no_item(i64 noundef %1, i64 noundef %4, i32 noundef %2) #57
  unreachable

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !79
  %13 = getelementptr inbounds i64, ptr %12, i64 %7
  %14 = load i64, ptr %13, align 8, !tbaa !22
  %15 = add nsw i64 %4, -1
  store i64 %15, ptr %0, align 8, !tbaa !78
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %17 = sub nsw i64 %15, %7
  %18 = shl i64 %17, 3
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %13, ptr nonnull align 8 %16, i64 %18, i1 false)
  %19 = load ptr, ptr %11, align 8, !tbaa !79
  %20 = load i64, ptr %0, align 8, !tbaa !78
  %21 = getelementptr inbounds i64, ptr %19, i64 %20
  store i64 0, ptr %21, align 8, !tbaa !22
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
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
  %21 = load i64, ptr %20, align 8, !tbaa !74
  %22 = add i64 %19, -1
  %23 = icmp ult i64 %22, 8
  %24 = shl i64 %19, 3
  %25 = add i64 %24, 32
  %26 = select i1 %23, i64 %25, i64 32
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %26, i1 noundef zeroext true)
  br i1 %23, label %35, label %28

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %29, align 8, !tbaa !74
  br i1 %17, label %30, label %45

30:                                               ; preds = %28
  %31 = icmp ne i64 %21, 0
  %32 = tail call fastcc ptr @rt_alloc(i64 noundef %24, i1 noundef zeroext %31)
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %32, ptr %33, align 8, !tbaa !77
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %18, ptr %34, align 8, !tbaa !22
  br label %40

35:                                               ; preds = %3
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 32
  store i64 0, ptr %27, align 8, !tbaa !22
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 %19, ptr %37, align 8, !tbaa !22
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %36, ptr %38, align 8, !tbaa !77
  %39 = getelementptr inbounds nuw i8, ptr %27, i64 24
  store i64 %21, ptr %39, align 8, !tbaa !22
  br i1 %17, label %40, label %47

40:                                               ; preds = %30, %35
  %41 = phi ptr [ %32, %30 ], [ %36, %35 ]
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !79
  %44 = getelementptr inbounds i64, ptr %43, i64 %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %41, ptr align 8 %44, i64 %24, i1 false)
  br label %47

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %46, align 8, !tbaa !22
  br label %47

47:                                               ; preds = %45, %40, %35
  store i64 %19, ptr %27, align 8, !tbaa !78
  ret ptr %27
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %33

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !79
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
  br i1 %32, label %33, label %11, !llvm.loop !82

33:                                               ; preds = %27, %30, %3
  %34 = phi i64 [ -1, %3 ], [ -1, %30 ], [ %12, %27 ]
  ret i64 %34
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_sort(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %0, align 8, !tbaa !78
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
  %16 = load i64, ptr %15, align 8, !tbaa !74
  %17 = add nsw i64 %14, -1
  %18 = icmp ult i64 %17, 8
  %19 = shl i64 %14, 3
  %20 = add i64 %19, 32
  %21 = select i1 %18, i64 %20, i64 32
  %22 = tail call fastcc ptr @rt_alloc(i64 noundef %21, i1 noundef zeroext true)
  br i1 %18, label %30, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %24, align 8, !tbaa !74
  br i1 %12, label %25, label %40

25:                                               ; preds = %23
  %26 = icmp ne i64 %16, 0
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef zeroext %26)
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %27, ptr %28, align 8, !tbaa !77
  %29 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %13, ptr %29, align 8, !tbaa !22
  br label %35

30:                                               ; preds = %3
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 32
  store i64 0, ptr %22, align 8, !tbaa !22
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 %14, ptr %32, align 8, !tbaa !22
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr %31, ptr %33, align 8, !tbaa !77
  %34 = getelementptr inbounds nuw i8, ptr %22, i64 24
  store i64 %16, ptr %34, align 8, !tbaa !22
  br i1 %12, label %35, label %42

35:                                               ; preds = %30, %25
  %36 = phi ptr [ %27, %25 ], [ %31, %30 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !79
  %39 = getelementptr inbounds i64, ptr %38, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %36, ptr align 8 %39, i64 %19, i1 false)
  br label %42

40:                                               ; preds = %23
  %41 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 0, ptr %41, align 8, !tbaa !22
  br label %42

42:                                               ; preds = %30, %35, %40
  store i64 %14, ptr %22, align 8, !tbaa !78
  %43 = load i64, ptr %1, align 8, !tbaa !78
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
  %54 = load i64, ptr %53, align 8, !tbaa !74
  %55 = add i64 %52, -1
  %56 = icmp ult i64 %55, 8
  %57 = shl i64 %52, 3
  %58 = add i64 %57, 32
  %59 = select i1 %56, i64 %58, i64 32
  %60 = tail call fastcc ptr @rt_alloc(i64 noundef %59, i1 noundef zeroext true)
  br i1 %56, label %68, label %61

61:                                               ; preds = %42
  %62 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %62, align 8, !tbaa !74
  br i1 %50, label %63, label %78

63:                                               ; preds = %61
  %64 = icmp ne i64 %54, 0
  %65 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext %64)
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %65, ptr %66, align 8, !tbaa !77
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %51, ptr %67, align 8, !tbaa !22
  br label %73

68:                                               ; preds = %42
  %69 = getelementptr inbounds nuw i8, ptr %60, i64 32
  store i64 0, ptr %60, align 8, !tbaa !22
  %70 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %52, ptr %70, align 8, !tbaa !22
  %71 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %69, ptr %71, align 8, !tbaa !77
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 %54, ptr %72, align 8, !tbaa !22
  br i1 %50, label %73, label %80

73:                                               ; preds = %68, %63
  %74 = phi ptr [ %65, %63 ], [ %69, %68 ]
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !79
  %77 = getelementptr inbounds i64, ptr %76, i64 %44
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %74, ptr align 8 %77, i64 %57, i1 false)
  br label %80

78:                                               ; preds = %61
  %79 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 0, ptr %79, align 8, !tbaa !22
  br label %80

80:                                               ; preds = %68, %73, %78
  store i64 %52, ptr %60, align 8, !tbaa !78
  %81 = load i64, ptr %15, align 8, !tbaa !74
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
  store i64 %81, ptr %92, align 8, !tbaa !74
  %93 = icmp eq i64 %4, 0
  br i1 %93, label %94, label %101

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i64 0, ptr %95, align 8, !tbaa !22
  %96 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %97 = load i64, ptr %96, align 8, !tbaa !74
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 24
  store i64 %97, ptr %99, align 8, !tbaa !74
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
  store ptr %105, ptr %108, align 8, !tbaa !77
  %109 = getelementptr inbounds nuw i8, ptr %87, i64 %106
  store i64 %107, ptr %109, align 8, !tbaa !22
  %110 = getelementptr inbounds nuw i8, ptr %60, i64 24
  %111 = load i64, ptr %110, align 8, !tbaa !74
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
  store i64 %111, ptr %117, align 8, !tbaa !74
  %118 = icmp ne i64 %111, 0
  %119 = tail call fastcc ptr @rt_alloc(i64 noundef %84, i1 noundef zeroext %118)
  br label %120

120:                                              ; preds = %113, %116
  %121 = phi ptr [ %119, %116 ], [ %114, %113 ]
  %122 = phi i64 [ 8, %116 ], [ 24, %113 ]
  %123 = phi i64 [ %4, %116 ], [ %111, %113 ]
  %124 = getelementptr inbounds nuw i8, ptr %112, i64 16
  store ptr %121, ptr %124, align 8, !tbaa !77
  %125 = getelementptr inbounds nuw i8, ptr %112, i64 %122
  store i64 %123, ptr %125, align 8, !tbaa !22
  %126 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !79
  %128 = icmp sgt i64 %4, 1
  br i1 %128, label %129, label %211

129:                                              ; preds = %120
  %130 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !79
  %132 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %133 = load ptr, ptr %132, align 8, !tbaa !79
  %134 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !79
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
  br i1 %146, label %136, label %143, !llvm.loop !83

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
  br i1 %160, label %147, label %145, !llvm.loop !84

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
  %177 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %175, ptr noundef nonnull dereferenceable(1) %176) #45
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
  br i1 %209, label %158, label %162, !llvm.loop !85

210:                                              ; preds = %143
  store i64 %4, ptr %87, align 8, !tbaa !78
  br label %211

211:                                              ; preds = %94, %120, %143, %210
  %212 = phi ptr [ %87, %210 ], [ %22, %143 ], [ %22, %120 ], [ %22, %94 ]
  ret ptr %212
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_reverse(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !78
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load i64, ptr %3, align 8, !tbaa !74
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
  store i64 %4, ptr %15, align 8, !tbaa !74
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
  store ptr %21, ptr %24, align 8, !tbaa !77
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
  %29 = load i64, ptr %0, align 8, !tbaa !78
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %31, label %36

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !79
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !79
  br label %38

36:                                               ; preds = %38, %25
  %37 = phi i64 [ %29, %25 ], [ %47, %38 ]
  store i64 %37, ptr %10, align 8, !tbaa !78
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
  %47 = load i64, ptr %0, align 8, !tbaa !78
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %38, label %36, !llvm.loop !86
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = load i64, ptr %0, align 8, !tbaa !78
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !79
  %9 = load i64, ptr %8, align 8, !tbaa !22
  %10 = inttoptr i64 %9 to ptr
  %11 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %10) #45
  %12 = add i64 %11, 1
  %13 = icmp eq i64 %4, 1
  br i1 %13, label %14, label %28

14:                                               ; preds = %28, %6, %2
  %15 = phi i64 [ 1, %2 ], [ %12, %6 ], [ %36, %28 ]
  %16 = tail call fastcc ptr @rt_alloc(i64 noundef %15, i1 noundef zeroext false)
  %17 = load i64, ptr %0, align 8, !tbaa !78
  %18 = icmp sgt i64 %17, 0
  br i1 %18, label %19, label %39

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !79
  %22 = load i64, ptr %21, align 8, !tbaa !22
  %23 = inttoptr i64 %22 to ptr
  %24 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %23) #45
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr nonnull align 1 %23, i64 %24, i1 false)
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 %24
  %26 = load i64, ptr %0, align 8, !tbaa !78
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %41, label %39

28:                                               ; preds = %6, %28
  %29 = phi i64 [ %36, %28 ], [ %12, %6 ]
  %30 = phi i64 [ %37, %28 ], [ 1, %6 ]
  %31 = getelementptr inbounds nuw i64, ptr %8, i64 %30
  %32 = load i64, ptr %31, align 8, !tbaa !22
  %33 = inttoptr i64 %32 to ptr
  %34 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %33) #45
  %35 = add i64 %3, %29
  %36 = add i64 %35, %34
  %37 = add nuw nsw i64 %30, 1
  %38 = icmp eq i64 %37, %4
  br i1 %38, label %14, label %28, !llvm.loop !87

39:                                               ; preds = %41, %19, %14
  %40 = phi ptr [ %16, %14 ], [ %25, %19 ], [ %50, %41 ]
  store i8 0, ptr %40, align 1, !tbaa !21
  ret ptr %16

41:                                               ; preds = %19, %41
  %42 = phi i64 [ %51, %41 ], [ 1, %19 ]
  %43 = phi ptr [ %50, %41 ], [ %25, %19 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr nonnull align 1 %1, i64 %3, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 %3
  %45 = load ptr, ptr %20, align 8, !tbaa !79
  %46 = getelementptr inbounds nuw i64, ptr %45, i64 %42
  %47 = load i64, ptr %46, align 8, !tbaa !22
  %48 = inttoptr i64 %47 to ptr
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %48) #45
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull align 1 %48, i64 %49, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 %49
  %51 = add nuw nsw i64 %42, 1
  %52 = load i64, ptr %0, align 8, !tbaa !78
  %53 = icmp slt i64 %51, %52
  br i1 %53, label %41, label %39, !llvm.loop !89
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_top(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = or i64 %1, 4
  %5 = tail call ptr @rt_list_sort(ptr noundef %0, ptr noundef %0, i64 noundef %4)
  %6 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %7 = load i64, ptr %5, align 8, !tbaa !78
  %8 = tail call i64 @llvm.smin.i64(i64 %7, i64 0)
  %9 = tail call i64 @llvm.smin.i64(i64 %6, i64 %7)
  %10 = icmp sgt i64 %9, 0
  %11 = sub nsw i64 %9, %8
  %12 = select i1 %10, i64 %11, i64 0
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !74
  %15 = add i64 %12, -1
  %16 = icmp ult i64 %15, 8
  %17 = shl i64 %12, 3
  %18 = add i64 %17, 32
  %19 = select i1 %16, i64 %18, i64 32
  %20 = tail call fastcc ptr @rt_alloc(i64 noundef %19, i1 noundef zeroext true)
  br i1 %16, label %28, label %21

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %22, align 8, !tbaa !74
  br i1 %10, label %23, label %38

23:                                               ; preds = %21
  %24 = icmp ne i64 %14, 0
  %25 = tail call fastcc ptr @rt_alloc(i64 noundef %17, i1 noundef zeroext %24)
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !77
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %11, ptr %27, align 8, !tbaa !22
  br label %33

28:                                               ; preds = %3
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 32
  store i64 0, ptr %20, align 8, !tbaa !22
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %12, ptr %30, align 8, !tbaa !22
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %29, ptr %31, align 8, !tbaa !77
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i64 %14, ptr %32, align 8, !tbaa !22
  br i1 %10, label %33, label %40

33:                                               ; preds = %28, %23
  %34 = phi ptr [ %25, %23 ], [ %29, %28 ]
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !79
  %37 = getelementptr inbounds i64, ptr %36, i64 %8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %34, ptr align 8 %37, i64 %17, i1 false)
  br label %40

38:                                               ; preds = %21
  %39 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 0, ptr %39, align 8, !tbaa !22
  br label %40

40:                                               ; preds = %28, %33, %38
  store i64 %12, ptr %20, align 8, !tbaa !78
  ret ptr %20
}

; Function Attrs: nounwind uwtable
define internal i64 @rt_list_best(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = load i64, ptr %0, align 8, !tbaa !78
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %13, label %8

8:                                                ; preds = %5
  %9 = icmp sgt i64 %6, 1
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !79
  br label %20

13:                                               ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.13, i32 noundef %4) #57
  unreachable

14:                                               ; preds = %41, %8
  %15 = phi i64 [ 0, %8 ], [ %46, %41 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !79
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
  br i1 %48, label %14, label %20, !llvm.loop !90
}

; Function Attrs: nounwind uwtable
define internal noundef double @rt_average(double noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.14, i32 noundef %2) #57
  unreachable

6:                                                ; preds = %3
  %7 = sitofp i64 %1 to double
  %8 = fdiv double %0, %7
  ret double %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_count_true(ptr noundef readonly captures(none) %0) local_unnamed_addr #23 {
  %2 = load i64, ptr %0, align 8, !tbaa !78
  %3 = icmp sgt i64 %2, 0
  br i1 %3, label %4, label %29

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !79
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
  br i1 %21, label %22, label %10, !llvm.loop !91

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
  br i1 %38, label %29, label %31, !llvm.loop !92
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775807, -9223372036854775808) i64 @rt_steps(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #6 {
  %6 = icmp eq i64 %2, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #57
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
  tail call void @rt_fail(ptr noundef nonnull @.str.15, i32 noundef %4) #57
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
  tail call fastcc void @out_of_memory() #57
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
  store i64 0, ptr %41, align 8, !tbaa !74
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
  store ptr %48, ptr %51, align 8, !tbaa !77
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
  br i1 %72, label %73, label %60, !llvm.loop !93

73:                                               ; preds = %60
  %74 = icmp eq i64 %30, %55
  br i1 %74, label %77, label %75

75:                                               ; preds = %47, %73
  %76 = phi i64 [ 0, %47 ], [ %55, %73 ]
  br label %78

77:                                               ; preds = %78, %73, %43
  store i64 %30, ptr %36, align 8, !tbaa !78
  ret ptr %36

78:                                               ; preds = %75, %78
  %79 = phi i64 [ %83, %78 ], [ %76, %75 ]
  %80 = mul nsw i64 %79, %2
  %81 = add nsw i64 %80, %0
  %82 = getelementptr inbounds nuw i64, ptr %48, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !22
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %30
  br i1 %84, label %77, label %78, !llvm.loop !94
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
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !22
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %13, align 8, !tbaa !74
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
  store ptr %18, ptr %21, align 8, !tbaa !77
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
  br i1 %38, label %34, label %39, !llvm.loop !65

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
  %53 = load i64, ptr %8, align 8, !tbaa !78
  %54 = load i64, ptr %29, align 8, !tbaa !80
  %55 = icmp eq i64 %53, %54
  br i1 %55, label %64, label %67

56:                                               ; preds = %39
  %57 = add i64 %42, 1
  %58 = tail call fastcc ptr @rt_alloc(i64 noundef %57, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %58, ptr noundef nonnull readonly align 1 dereferenceable(1) %33, i64 %42, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 %42
  store i8 0, ptr %59, align 1, !tbaa !21
  %60 = ptrtoint ptr %58 to i64
  %61 = load i64, ptr %8, align 8, !tbaa !78
  %62 = load i64, ptr %29, align 8, !tbaa !80
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %67

64:                                               ; preds = %56, %46
  %65 = phi i64 [ %52, %46 ], [ %60, %56 ]
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %66 = load i64, ptr %8, align 8, !tbaa !78
  br label %67

67:                                               ; preds = %64, %56, %46
  %68 = phi i64 [ %53, %46 ], [ %61, %56 ], [ %66, %64 ]
  %69 = phi i64 [ %52, %46 ], [ %60, %56 ], [ %65, %64 ]
  %70 = load ptr, ptr %30, align 8, !tbaa !79
  %71 = add nsw i64 %68, 1
  store i64 %71, ptr %8, align 8, !tbaa !78
  %72 = getelementptr inbounds i64, ptr %70, i64 %68
  store i64 %69, ptr %72, align 8, !tbaa !22
  %73 = getelementptr inbounds nuw i8, ptr %33, i64 %42
  %74 = load i8, ptr %73, align 1, !tbaa !21
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %31, !llvm.loop !95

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
  store i64 0, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %2, ptr %11, align 8, !tbaa !22
  br label %17

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 0, ptr %13, align 8, !tbaa !74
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
  store ptr %18, ptr %21, align 8, !tbaa !77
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
  %35 = load i64, ptr %8, align 8, !tbaa !78
  %36 = load i64, ptr %29, align 8, !tbaa !80
  %37 = icmp eq i64 %35, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %31
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %39 = load i64, ptr %8, align 8, !tbaa !78
  br label %40

40:                                               ; preds = %31, %38
  %41 = phi i64 [ %39, %38 ], [ %35, %31 ]
  %42 = load ptr, ptr %30, align 8, !tbaa !79
  %43 = add nsw i64 %41, 1
  store i64 %43, ptr %8, align 8, !tbaa !78
  %44 = getelementptr inbounds i64, ptr %42, i64 %41
  store i64 %34, ptr %44, align 8, !tbaa !22
  %45 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %46 = load i8, ptr %45, align 1, !tbaa !21
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %31, !llvm.loop !96

48:                                               ; preds = %40, %22
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_split(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call void @rt_fail(ptr noundef nonnull @.str.16, i32 noundef %2) #57
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 1
  br i1 %8, label %12, label %9

9:                                                ; preds = %7
  %10 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) %1) #45
  %11 = icmp eq ptr %10, null
  br i1 %11, label %34, label %27

12:                                               ; preds = %7
  %13 = load i8, ptr %0, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %34, label %15

15:                                               ; preds = %12
  %16 = load i8, ptr %1, align 1, !tbaa !21
  br label %17

17:                                               ; preds = %15, %17
  %18 = phi i8 [ %13, %15 ], [ %25, %17 ]
  %19 = phi i64 [ 1, %15 ], [ %23, %17 ]
  %20 = phi ptr [ %0, %15 ], [ %24, %17 ]
  %21 = icmp eq i8 %18, %16
  %22 = zext i1 %21 to i64
  %23 = add nuw nsw i64 %19, %22
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %25 = load i8, ptr %24, align 1, !tbaa !21
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %34, label %17, !llvm.loop !97

27:                                               ; preds = %9, %27
  %28 = phi ptr [ %32, %27 ], [ %10, %9 ]
  %29 = phi i64 [ %30, %27 ], [ 1, %9 ]
  %30 = add nuw nsw i64 %29, 1
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %4
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %31, ptr noundef nonnull dereferenceable(1) %1) #45
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %27, !llvm.loop !98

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
  store i64 1, ptr %42, align 8, !tbaa !74
  %43 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext true)
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !77
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i64 %35, ptr %45, align 8, !tbaa !22
  %46 = add nsw i64 %35, -1
  br label %54

47:                                               ; preds = %34
  %48 = getelementptr inbounds nuw i8, ptr %40, i64 32
  store i64 0, ptr %40, align 8, !tbaa !22
  %49 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i64 %35, ptr %49, align 8, !tbaa !22
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr %48, ptr %50, align 8, !tbaa !77
  %51 = getelementptr inbounds nuw i8, ptr %40, i64 24
  store i64 1, ptr %51, align 8, !tbaa !22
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
  %62 = load i8, ptr %1, align 1, !tbaa !21
  %63 = sext i8 %62 to i32
  %64 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %60, i32 noundef %63) #45
  br label %67

65:                                               ; preds = %58
  %66 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %60, ptr noundef nonnull dereferenceable(1) %1) #45
  br label %67

67:                                               ; preds = %65, %61
  %68 = phi ptr [ %64, %61 ], [ %66, %65 ]
  %69 = ptrtoint ptr %68 to i64
  %70 = ptrtoint ptr %60 to i64
  %71 = sub i64 %69, %70
  %72 = add i64 %71, 1
  %73 = tail call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 1 %60, i64 %71, i1 false)
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 %71
  store i8 0, ptr %74, align 1, !tbaa !21
  %75 = ptrtoint ptr %73 to i64
  %76 = load i64, ptr %40, align 8, !tbaa !78
  %77 = load i64, ptr %57, align 8, !tbaa !80
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %67
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %80 = load i64, ptr %40, align 8, !tbaa !78
  br label %81

81:                                               ; preds = %67, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %67 ]
  %83 = load ptr, ptr %56, align 8, !tbaa !79
  %84 = add nsw i64 %82, 1
  store i64 %84, ptr %40, align 8, !tbaa !78
  %85 = getelementptr inbounds i64, ptr %83, i64 %82
  store i64 %75, ptr %85, align 8, !tbaa !22
  %86 = getelementptr inbounds nuw i8, ptr %68, i64 %4
  %87 = add nsw i64 %59, -1
  %88 = icmp eq i64 %87, 0
  br i1 %88, label %89, label %58, !llvm.loop !99

89:                                               ; preds = %81, %47
  %90 = phi ptr [ %50, %47 ], [ %56, %81 ]
  %91 = phi ptr [ %0, %47 ], [ %86, %81 ]
  %92 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %91) #45
  %93 = add i64 %92, 1
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %93, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %94, ptr nonnull readonly align 1 %91, i64 %92, i1 false)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 %92
  store i8 0, ptr %95, align 1, !tbaa !21
  %96 = load i64, ptr %40, align 8, !tbaa !78
  %97 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !80
  %99 = icmp eq i64 %96, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %89
  tail call fastcc void @grow(ptr noundef nonnull %40)
  %101 = load i64, ptr %40, align 8, !tbaa !78
  br label %102

102:                                              ; preds = %89, %100
  %103 = phi i64 [ %101, %100 ], [ %96, %89 ]
  %104 = ptrtoint ptr %94 to i64
  %105 = load ptr, ptr %90, align 8, !tbaa !79
  %106 = add nsw i64 %103, 1
  store i64 %106, ptr %40, align 8, !tbaa !78
  %107 = getelementptr inbounds i64, ptr %105, i64 %103
  store i64 %104, ptr %107, align 8, !tbaa !22
  ret ptr %40
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal ptr @rt_split_spaces(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %3, align 8, !tbaa !74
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
  br label %9, !llvm.loop !100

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
  br label %18, !llvm.loop !101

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
  %34 = load i64, ptr %2, align 8, !tbaa !78
  %35 = load i64, ptr %4, align 8, !tbaa !80
  %36 = icmp eq i64 %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %26
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %38 = load i64, ptr %2, align 8, !tbaa !78
  br label %39

39:                                               ; preds = %26, %37
  %40 = phi i64 [ %38, %37 ], [ %34, %26 ]
  %41 = load ptr, ptr %8, align 8, !tbaa !79
  %42 = add nsw i64 %40, 1
  store i64 %42, ptr %2, align 8, !tbaa !78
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
  store i64 1, ptr %3, align 8, !tbaa !74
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
  %11 = tail call i64 @strcspn(ptr noundef nonnull %10, ptr noundef nonnull @.str.6)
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
  %26 = load i64, ptr %2, align 8, !tbaa !78
  %27 = load i64, ptr %4, align 8, !tbaa !80
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %20
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %30 = load i64, ptr %2, align 8, !tbaa !78
  br label %31

31:                                               ; preds = %20, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %20 ]
  %33 = load ptr, ptr %8, align 8, !tbaa !79
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %2, align 8, !tbaa !78
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !22
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 %11
  %37 = load i8, ptr %36, align 1, !tbaa !21
  %38 = icmp eq i8 %37, 10
  %39 = zext i1 %38 to i64
  %40 = getelementptr i8, ptr %36, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = icmp eq i8 %41, 0
  br i1 %42, label %43, label %9, !llvm.loop !102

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
  tail call void @rt_fail(ptr noundef nonnull @.str.17, i32 noundef %2) #57
  unreachable

6:                                                ; preds = %3
  %7 = tail call ptr @rt_split_spaces(ptr noundef %0)
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store i64 1, ptr %9, align 8, !tbaa !74
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %10, align 8, !tbaa !22
  %11 = load i64, ptr %7, align 8, !tbaa !78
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
  %22 = load ptr, ptr %14, align 8, !tbaa !79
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
  br i1 %37, label %38, label %28, !llvm.loop !63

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr nonnull readonly align 1 %19, i64 %46, i1 false)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %46
  store i16 32, ptr %49, align 1
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %48) #45
  %51 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %25) #45
  %52 = add i64 %51, 1
  %53 = add i64 %52, %50
  %54 = tail call fastcc ptr @rt_alloc(i64 noundef %53, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %48, i64 %50, i1 false)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 %50
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %55, ptr nonnull readonly align 1 %25, i64 %52, i1 false)
  br label %68

56:                                               ; preds = %41
  %57 = ptrtoint ptr %19 to i64
  %58 = load i64, ptr %8, align 8, !tbaa !78
  %59 = load i64, ptr %10, align 8, !tbaa !80
  %60 = icmp eq i64 %58, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %56
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %62 = load i64, ptr %8, align 8, !tbaa !78
  br label %63

63:                                               ; preds = %56, %61
  %64 = phi i64 [ %62, %61 ], [ %58, %56 ]
  %65 = load ptr, ptr %15, align 8, !tbaa !79
  %66 = add nsw i64 %64, 1
  store i64 %66, ptr %8, align 8, !tbaa !78
  %67 = getelementptr inbounds i64, ptr %65, i64 %64
  store i64 %57, ptr %67, align 8, !tbaa !22
  br label %68

68:                                               ; preds = %63, %38, %45
  %69 = phi i64 [ %43, %45 ], [ %39, %38 ], [ %39, %63 ]
  %70 = phi ptr [ %54, %45 ], [ %25, %38 ], [ %25, %63 ]
  %71 = add nuw nsw i64 %21, 1
  %72 = load i64, ptr %7, align 8, !tbaa !78
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %18, label %16, !llvm.loop !103

74:                                               ; preds = %16
  %75 = ptrtoint ptr %70 to i64
  %76 = load i64, ptr %8, align 8, !tbaa !78
  %77 = load i64, ptr %10, align 8, !tbaa !80
  %78 = icmp eq i64 %76, %77
  br i1 %78, label %79, label %81

79:                                               ; preds = %74
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %80 = load i64, ptr %8, align 8, !tbaa !78
  br label %81

81:                                               ; preds = %74, %79
  %82 = phi i64 [ %80, %79 ], [ %76, %74 ]
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !79
  %85 = add nsw i64 %82, 1
  store i64 %85, ptr %8, align 8, !tbaa !78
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
  store i64 1, ptr %3, align 8, !tbaa !74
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
  br label %9, !llvm.loop !104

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
  br label %32, !llvm.loop !105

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
  %74 = load i64, ptr %2, align 8, !tbaa !78
  %75 = load i64, ptr %4, align 8, !tbaa !80
  %76 = icmp eq i64 %74, %75
  br i1 %76, label %77, label %79

77:                                               ; preds = %66
  tail call fastcc void @grow(ptr noundef nonnull %2)
  %78 = load i64, ptr %2, align 8, !tbaa !78
  br label %79

79:                                               ; preds = %66, %77
  %80 = phi i64 [ %78, %77 ], [ %74, %66 ]
  %81 = load ptr, ptr %8, align 8, !tbaa !79
  %82 = add nsw i64 %80, 1
  store i64 %82, ptr %2, align 8, !tbaa !78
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
  store i64 %0, ptr %4, align 8, !tbaa !106
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !110
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_place(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !106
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
  br i1 %19, label %22, label %10, !llvm.loop !111

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !112
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %72, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !113
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !114
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !10
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %72, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !115
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = sext i32 %46 to i64
  %49 = getelementptr %struct.Entry, ptr %43, i64 %48
  %50 = getelementptr i8, ptr %49, i64 -8
  %51 = load i64, ptr %50, align 8, !tbaa !116
  %52 = icmp eq i64 %51, %27
  br i1 %52, label %53, label %62

53:                                               ; preds = %45
  %54 = getelementptr i8, ptr %49, i64 -24
  %55 = load i64, ptr %54, align 8, !tbaa !118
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
  %74 = load i64, ptr %73, align 8, !tbaa !119
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %76 = load i64, ptr %75, align 8, !tbaa !120
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %83, label %78

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %80 = load ptr, ptr %79, align 8, !tbaa !115
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %82 = load ptr, ptr %81, align 8, !tbaa !113
  br label %188

83:                                               ; preds = %72
  %84 = shl nsw i64 %28, 1
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 8, %83 ], [ %88, %85 ]
  %87 = icmp slt i64 %86, %84
  %88 = shl i64 %86, 1
  br i1 %87, label %85, label %89, !llvm.loop !121

89:                                               ; preds = %85
  %90 = mul i64 %86, 24
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %92 = load i64, ptr %91, align 8, !tbaa !110
  %93 = icmp ne i64 %92, 0
  %94 = tail call fastcc ptr @rt_alloc(i64 noundef %90, i1 noundef zeroext %93)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %96 = load ptr, ptr %95, align 8, !tbaa !115
  %97 = shl i64 %86, 3
  %98 = tail call fastcc ptr @rt_alloc(i64 noundef %97, i1 noundef zeroext false)
  tail call void @llvm.memset.p0.i64(ptr align 4 %98, i8 0, i64 %97, i1 false)
  %99 = load i64, ptr %73, align 8, !tbaa !119
  %100 = icmp sgt i64 %99, 0
  br i1 %100, label %114, label %101

101:                                              ; preds = %89
  store ptr %94, ptr %95, align 8, !tbaa !115
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %102, align 8, !tbaa !113
  store i64 %86, ptr %75, align 8, !tbaa !120
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %103, align 8, !tbaa !114
  store i64 0, ptr %73, align 8, !tbaa !119
  br label %188

104:                                              ; preds = %126
  store ptr %94, ptr %95, align 8, !tbaa !115
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %98, ptr %105, align 8, !tbaa !113
  store i64 %86, ptr %75, align 8, !tbaa !120
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %88, ptr %106, align 8, !tbaa !114
  store i64 %128, ptr %73, align 8, !tbaa !119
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
  %120 = load i64, ptr %119, align 8, !tbaa !116
  %121 = icmp eq i64 %120, 0
  br i1 %121, label %126, label %122

122:                                              ; preds = %114
  %123 = add nsw i64 %117, 1
  %124 = getelementptr inbounds %struct.Entry, ptr %94, i64 %117
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %124, ptr noundef nonnull align 8 dereferenceable(24) %118, i64 24, i1 false), !tbaa.struct !122
  %125 = load i64, ptr %73, align 8, !tbaa !119
  br label %126

126:                                              ; preds = %122, %114
  %127 = phi i64 [ %125, %122 ], [ %115, %114 ]
  %128 = phi i64 [ %123, %122 ], [ %117, %114 ]
  %129 = add nuw nsw i64 %116, 1
  %130 = icmp slt i64 %129, %127
  br i1 %130, label %114, label %104, !llvm.loop !123

131:                                              ; preds = %161, %112
  %132 = phi i64 [ 0, %112 ], [ %165, %161 ]
  %133 = phi i64 [ 0, %112 ], [ %166, %161 ]
  %134 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %132
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 16
  %136 = load i64, ptr %135, align 8, !tbaa !116
  %137 = lshr i64 %136, 1
  br label %138

138:                                              ; preds = %138, %131
  %139 = phi i64 [ %137, %131 ], [ %144, %138 ]
  %140 = and i64 %139, %109
  %141 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %142 = load i32, ptr %141, align 4, !tbaa !10
  %143 = icmp eq i32 %142, 0
  %144 = add i64 %139, 1
  br i1 %143, label %145, label %138, !llvm.loop !124

145:                                              ; preds = %138
  %146 = getelementptr inbounds nuw i32, ptr %98, i64 %140
  %147 = trunc i64 %132 to i32
  %148 = or disjoint i32 %147, 1
  store i32 %148, ptr %146, align 4, !tbaa !10
  %149 = or disjoint i64 %132, 1
  %150 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %149
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load i64, ptr %151, align 8, !tbaa !116
  %153 = lshr i64 %152, 1
  br label %154

154:                                              ; preds = %154, %145
  %155 = phi i64 [ %153, %145 ], [ %160, %154 ]
  %156 = and i64 %155, %109
  %157 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %158 = load i32, ptr %157, align 4, !tbaa !10
  %159 = icmp eq i32 %158, 0
  %160 = add i64 %155, 1
  br i1 %159, label %161, label %154, !llvm.loop !124

161:                                              ; preds = %154
  %162 = getelementptr inbounds nuw i32, ptr %98, i64 %156
  %163 = trunc i64 %149 to i32
  %164 = add i32 %163, 1
  store i32 %164, ptr %162, align 4, !tbaa !10
  %165 = add nuw nsw i64 %132, 2
  %166 = add i64 %133, 2
  %167 = icmp eq i64 %166, %113
  br i1 %167, label %168, label %131, !llvm.loop !125

168:                                              ; preds = %161
  %169 = icmp eq i64 %110, 0
  br i1 %169, label %188, label %170

170:                                              ; preds = %168, %108
  %171 = phi i64 [ 0, %108 ], [ %165, %168 ]
  %172 = icmp ne i64 %110, 0
  tail call void @llvm.assume(i1 %172)
  %173 = getelementptr inbounds nuw %struct.Entry, ptr %94, i64 %171
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  %175 = load i64, ptr %174, align 8, !tbaa !116
  %176 = lshr i64 %175, 1
  br label %177

177:                                              ; preds = %177, %170
  %178 = phi i64 [ %176, %170 ], [ %183, %177 ]
  %179 = and i64 %178, %109
  %180 = getelementptr inbounds nuw i32, ptr %98, i64 %179
  %181 = load i32, ptr %180, align 4, !tbaa !10
  %182 = icmp eq i32 %181, 0
  %183 = add i64 %178, 1
  br i1 %182, label %184, label %177, !llvm.loop !124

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
  %195 = load i64, ptr %73, align 8, !tbaa !119
  %196 = add nsw i64 %195, 1
  store i64 %196, ptr %73, align 8, !tbaa !119
  %197 = getelementptr inbounds %struct.Entry, ptr %191, i64 %195
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 16
  %199 = load i64, ptr %198, align 8, !tbaa !116
  %200 = lshr i64 %199, 1
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %202 = load i64, ptr %201, align 8, !tbaa !114
  %203 = add nsw i64 %202, -1
  br label %204

204:                                              ; preds = %204, %188
  %205 = phi i64 [ %200, %188 ], [ %210, %204 ]
  %206 = and i64 %205, %203
  %207 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %208 = load i32, ptr %207, align 4, !tbaa !10
  %209 = icmp eq i32 %208, 0
  %210 = add i64 %205, 1
  br i1 %209, label %211, label %204, !llvm.loop !124

211:                                              ; preds = %204
  %212 = getelementptr inbounds nuw i32, ptr %189, i64 %206
  %213 = trunc i64 %195 to i32
  %214 = add i32 %213, 1
  store i32 %214, ptr %212, align 4, !tbaa !10
  %215 = load i64, ptr %0, align 8, !tbaa !112
  %216 = add nsw i64 %215, 1
  store i64 %216, ptr %0, align 8, !tbaa !112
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
  store i64 %2, ptr %9, align 8, !tbaa !74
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
define internal ptr @rt_map_map(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %6 = load i64, ptr %5, align 8, !tbaa !22
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %14

8:                                                ; preds = %4
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 48
  store i64 %2, ptr %10, align 8, !tbaa !106
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 56
  store i64 %3, ptr %11, align 8, !tbaa !110
  %12 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  %13 = ptrtoint ptr %9 to i64
  store i64 %13, ptr %12, align 8, !tbaa !22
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
  %5 = load i8, ptr %1, align 1, !tbaa !21
  switch i8 %5, label %58 [
    i8 91, label %6
    i8 123, label %23
  ]

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %8 = load i8, ptr %7, align 1, !tbaa !21
  switch i8 %8, label %58 [
    i8 91, label %9
    i8 123, label %9
  ]

9:                                                ; preds = %6, %6
  %10 = load i64, ptr %0, align 8, !tbaa !78
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %58

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %14

14:                                               ; preds = %12, %14
  %15 = phi i64 [ 0, %12 ], [ %20, %14 ]
  %16 = load ptr, ptr %13, align 8, !tbaa !79
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !22
  %19 = inttoptr i64 %18 to ptr
  tail call void @rt_text_keys(ptr noundef %19, ptr noundef nonnull %7)
  %20 = add nuw nsw i64 %15, 1
  %21 = load i64, ptr %0, align 8, !tbaa !78
  %22 = icmp slt i64 %20, %21
  br i1 %22, label %14, label %58, !llvm.loop !126

23:                                               ; preds = %4
  %24 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(7) @.str.19, i64 noundef 6) #45
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %31

26:                                               ; preds = %23
  %27 = load i64, ptr %0, align 8, !tbaa !112
  %28 = icmp eq i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store i64 1, ptr %30, align 8, !tbaa !106
  br label %31

31:                                               ; preds = %29, %26, %23
  %32 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(1) @.str.5) #45
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 2
  %34 = load i8, ptr %33, align 1, !tbaa !21
  switch i8 %34, label %58 [
    i8 91, label %35
    i8 123, label %35
  ]

35:                                               ; preds = %31, %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !119
  %38 = icmp sgt i64 %37, 0
  br i1 %38, label %39, label %58

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %41

41:                                               ; preds = %39, %54
  %42 = phi i64 [ %37, %39 ], [ %55, %54 ]
  %43 = phi i64 [ 0, %39 ], [ %56, %54 ]
  %44 = load ptr, ptr %40, align 8, !tbaa !115
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %43
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load i64, ptr %46, align 8, !tbaa !116
  %48 = icmp eq i64 %47, 0
  br i1 %48, label %54, label %49

49:                                               ; preds = %41
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !127
  %52 = inttoptr i64 %51 to ptr
  tail call void @rt_text_keys(ptr noundef %52, ptr noundef nonnull %33)
  %53 = load i64, ptr %36, align 8, !tbaa !119
  br label %54

54:                                               ; preds = %41, %49
  %55 = phi i64 [ %42, %41 ], [ %53, %49 ]
  %56 = add nuw nsw i64 %43, 1
  %57 = icmp slt i64 %56, %55
  br i1 %57, label %41, label %58, !llvm.loop !128

58:                                               ; preds = %54, %14, %35, %9, %31, %4, %6, %2
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_map_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call ptr @rt_map_place(ptr noundef %0, i64 noundef %1)
  store i64 %2, ptr %4, align 8, !tbaa !22
  ret void
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -2147483648, 2147483648) i64 @rt_map_find(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !106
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
  br i1 %19, label %22, label %10, !llvm.loop !111

20:                                               ; preds = %2
  %21 = xor i64 %1, -3750763034362895579
  br label %22

22:                                               ; preds = %10, %6, %20
  %23 = phi i64 [ %21, %20 ], [ -3750763034362895579, %6 ], [ %16, %10 ]
  %24 = mul i64 %23, -7046029254386353131
  %25 = lshr i64 %24, 32
  %26 = xor i64 %25, %24
  %27 = or i64 %26, 1
  %28 = load i64, ptr %0, align 8, !tbaa !112
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %68, label %30

30:                                               ; preds = %22
  %31 = lshr i64 %26, 1
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load ptr, ptr %32, align 8, !tbaa !113
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !114
  %36 = add nsw i64 %35, -1
  %37 = and i64 %36, %31
  %38 = getelementptr inbounds nuw i32, ptr %33, i64 %37
  %39 = load i32, ptr %38, align 4, !tbaa !10
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %68, label %41

41:                                               ; preds = %30
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !115
  %44 = inttoptr i64 %1 to ptr
  br label %45

45:                                               ; preds = %62, %41
  %46 = phi i32 [ %39, %41 ], [ %66, %62 ]
  %47 = phi i64 [ %31, %41 ], [ %63, %62 ]
  %48 = add nsw i32 %46, -1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.Entry, ptr %43, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load i64, ptr %51, align 8, !tbaa !116
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %54, label %62

54:                                               ; preds = %45
  %55 = load i64, ptr %50, align 8, !tbaa !118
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
  %8 = load i64, ptr %7, align 8, !tbaa !106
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
  tail call void @rt_fail(ptr noundef %19, i32 noundef %2) #57
  unreachable

20:                                               ; preds = %3
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %22 = load ptr, ptr %21, align 8, !tbaa !115
  %23 = getelementptr inbounds nuw %struct.Entry, ptr %22, i64 %4
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !127
  ret i64 %25
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_get_or(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #22 {
  %4 = tail call i64 @rt_map_find(ptr noundef %0, i64 noundef %1)
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %12, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !115
  %9 = getelementptr inbounds nuw %struct.Entry, ptr %8, i64 %4
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !127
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
  %7 = load ptr, ptr %6, align 8, !tbaa !115
  %8 = getelementptr inbounds nuw %struct.Entry, ptr %7, i64 %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %9 = load i64, ptr %0, align 8, !tbaa !112
  %10 = add nsw i64 %9, -1
  store i64 %10, ptr %0, align 8, !tbaa !112
  br label %11

11:                                               ; preds = %2, %5
  %12 = phi i64 [ 1, %5 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_copy(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load <2 x i64>, ptr %2, align 8, !tbaa !22
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store <2 x i64> %3, ptr %5, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !119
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
  %15 = load ptr, ptr %10, align 8, !tbaa !115
  %16 = getelementptr inbounds nuw %struct.Entry, ptr %15, i64 %14
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load i64, ptr %17, align 8, !tbaa !116
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %26, label %20

20:                                               ; preds = %12
  %21 = load i64, ptr %16, align 8, !tbaa !118
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %23 = load i64, ptr %22, align 8, !tbaa !127
  %24 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %21)
  store i64 %23, ptr %24, align 8, !tbaa !22
  %25 = load i64, ptr %6, align 8, !tbaa !119
  br label %26

26:                                               ; preds = %12, %20
  %27 = phi i64 [ %13, %12 ], [ %25, %20 ]
  %28 = add nuw nsw i64 %14, 1
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %12, label %11, !llvm.loop !129
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @rt_map_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !112
  ret i64 %2
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_map_next(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !119
  %5 = icmp slt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load ptr, ptr %7, align 8, !tbaa !115
  br label %9

9:                                                ; preds = %6, %15
  %10 = phi i64 [ %1, %6 ], [ %16, %15 ]
  %11 = getelementptr inbounds %struct.Entry, ptr %8, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load i64, ptr %12, align 8, !tbaa !116
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %9
  %16 = add i64 %10, 1
  %17 = icmp eq i64 %16, %4
  br i1 %17, label %18, label %9, !llvm.loop !130

18:                                               ; preds = %9, %15, %2
  %19 = phi i64 [ -1, %2 ], [ -1, %15 ], [ %10, %9 ]
  ret i64 %19
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !115
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !118
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal i64 @rt_map_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !115
  %5 = getelementptr inbounds %struct.Entry, ptr %4, i64 %1
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !127
  ret i64 %7
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !112
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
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
  store i64 0, ptr %10, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %2, ptr %13, align 8, !tbaa !22
  br label %20

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 %4, ptr %15, align 8, !tbaa !74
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
  store ptr %21, ptr %24, align 8, !tbaa !77
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !119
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
  %39 = load ptr, ptr %33, align 8, !tbaa !115
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !116
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !130

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %59, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = load i64, ptr %42, align 8, !tbaa !118
  %54 = load i64, ptr %10, align 8, !tbaa !78
  %55 = load i64, ptr %34, align 8, !tbaa !80
  %56 = icmp eq i64 %54, %55
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %58 = load i64, ptr %10, align 8, !tbaa !78
  br label %59

59:                                               ; preds = %52, %57
  %60 = phi i64 [ %58, %57 ], [ %54, %52 ]
  %61 = load ptr, ptr %35, align 8, !tbaa !79
  %62 = add nsw i64 %60, 1
  store i64 %62, ptr %10, align 8, !tbaa !78
  %63 = getelementptr inbounds i64, ptr %61, i64 %60
  store i64 %53, ptr %63, align 8, !tbaa !22
  %64 = add nuw nsw i64 %41, 1
  %65 = load i64, ptr %29, align 8, !tbaa !119
  %66 = icmp slt i64 %64, %65
  br i1 %66, label %36, label %51, !llvm.loop !131
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_values(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !112
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %4 = load i64, ptr %3, align 8, !tbaa !110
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
  store i64 %4, ptr %15, align 8, !tbaa !74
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
  store ptr %21, ptr %24, align 8, !tbaa !77
  br label %25

25:                                               ; preds = %14, %20
  %26 = phi i64 [ 8, %14 ], [ %22, %20 ]
  %27 = phi i64 [ 0, %14 ], [ %23, %20 ]
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 %26
  store i64 %27, ptr %28, align 8, !tbaa !22
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8, !tbaa !119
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
  %39 = load ptr, ptr %33, align 8, !tbaa !115
  br label %40

40:                                               ; preds = %46, %36
  %41 = phi i64 [ %38, %36 ], [ %47, %46 ]
  %42 = getelementptr inbounds %struct.Entry, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !116
  %45 = icmp eq i64 %44, 0
  br i1 %45, label %46, label %49

46:                                               ; preds = %40
  %47 = add i64 %41, 1
  %48 = icmp eq i64 %47, %37
  br i1 %48, label %51, label %40, !llvm.loop !130

49:                                               ; preds = %40
  %50 = icmp sgt i64 %41, -1
  br i1 %50, label %52, label %51

51:                                               ; preds = %49, %60, %46, %25
  ret ptr %10

52:                                               ; preds = %49
  %53 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !127
  %55 = load i64, ptr %10, align 8, !tbaa !78
  %56 = load i64, ptr %34, align 8, !tbaa !80
  %57 = icmp eq i64 %55, %56
  br i1 %57, label %58, label %60

58:                                               ; preds = %52
  tail call fastcc void @grow(ptr noundef nonnull %10)
  %59 = load i64, ptr %10, align 8, !tbaa !78
  br label %60

60:                                               ; preds = %52, %58
  %61 = phi i64 [ %59, %58 ], [ %55, %52 ]
  %62 = load ptr, ptr %35, align 8, !tbaa !79
  %63 = add nsw i64 %61, 1
  store i64 %63, ptr %10, align 8, !tbaa !78
  %64 = getelementptr inbounds i64, ptr %62, i64 %61
  store i64 %54, ptr %64, align 8, !tbaa !22
  %65 = add nuw nsw i64 %41, 1
  %66 = load i64, ptr %29, align 8, !tbaa !119
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %36, label %51, !llvm.loop !132
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_count(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48
  store i64 %1, ptr %4, align 8, !tbaa !106
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 56
  store i64 %1, ptr %5, align 8, !tbaa !110
  %6 = load i64, ptr %0, align 8, !tbaa !78
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %11

10:                                               ; preds = %11, %2
  ret ptr %3

11:                                               ; preds = %8, %11
  %12 = phi i64 [ 0, %8 ], [ %19, %11 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !79
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !22
  %16 = tail call ptr @rt_map_place(ptr noundef nonnull %3, i64 noundef %15)
  %17 = load i64, ptr %16, align 8, !tbaa !22
  %18 = add nsw i64 %17, 1
  store i64 %18, ptr %16, align 8, !tbaa !22
  %19 = add nuw nsw i64 %12, 1
  %20 = load i64, ptr %0, align 8, !tbaa !78
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %11, label %10, !llvm.loop !133
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_group(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48
  store i64 %2, ptr %5, align 8, !tbaa !106
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 56
  store i64 1, ptr %6, align 8, !tbaa !110
  %7 = load i64, ptr %1, align 8, !tbaa !78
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
  %16 = load ptr, ptr %10, align 8, !tbaa !79
  %17 = getelementptr inbounds nuw i64, ptr %16, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !22
  %19 = tail call ptr @rt_map_place(ptr noundef %4, i64 noundef %18)
  %20 = load i64, ptr %19, align 8, !tbaa !22
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %14
  %23 = load i64, ptr %11, align 8, !tbaa !74
  %24 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 24
  store i64 %23, ptr %25, align 8, !tbaa !74
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 0, ptr %26, align 8, !tbaa !22
  %27 = ptrtoint ptr %24 to i64
  store i64 %27, ptr %19, align 8, !tbaa !22
  br label %28

28:                                               ; preds = %22, %14
  %29 = phi i64 [ %27, %22 ], [ %20, %14 ]
  %30 = inttoptr i64 %29 to ptr
  %31 = load ptr, ptr %12, align 8, !tbaa !79
  %32 = getelementptr inbounds nuw i64, ptr %31, i64 %15
  %33 = load i64, ptr %32, align 8, !tbaa !22
  %34 = load i64, ptr %30, align 8, !tbaa !78
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !80
  %37 = icmp eq i64 %34, %36
  br i1 %37, label %38, label %40

38:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %30)
  %39 = load i64, ptr %30, align 8, !tbaa !78
  br label %40

40:                                               ; preds = %28, %38
  %41 = phi i64 [ %39, %38 ], [ %34, %28 ]
  %42 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !79
  %44 = add nsw i64 %41, 1
  store i64 %44, ptr %30, align 8, !tbaa !78
  %45 = getelementptr inbounds i64, ptr %43, i64 %41
  store i64 %33, ptr %45, align 8, !tbaa !22
  %46 = add nuw nsw i64 %15, 1
  %47 = load i64, ptr %1, align 8, !tbaa !78
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %14, label %13, !llvm.loop !134
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_map_with(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !106
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !74
  %9 = icmp ne i64 %8, 0
  %10 = zext i1 %9 to i64
  br label %11

11:                                               ; preds = %6, %2
  %12 = phi i64 [ 1, %2 ], [ %10, %6 ]
  %13 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 48
  store i64 %4, ptr %14, align 8, !tbaa !106
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 56
  store i64 %12, ptr %15, align 8, !tbaa !110
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !119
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
  %26 = load ptr, ptr %20, align 8, !tbaa !115
  br label %27

27:                                               ; preds = %33, %22
  %28 = phi i64 [ %24, %22 ], [ %34, %33 ]
  %29 = getelementptr inbounds %struct.Entry, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8, !tbaa !116
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %36

33:                                               ; preds = %27
  %34 = add i64 %28, 1
  %35 = icmp eq i64 %34, %23
  br i1 %35, label %38, label %27, !llvm.loop !130

36:                                               ; preds = %27
  %37 = icmp sgt i64 %28, -1
  br i1 %37, label %39, label %38

38:                                               ; preds = %36, %39, %33, %11
  ret ptr %13

39:                                               ; preds = %36
  %40 = load i64, ptr %29, align 8, !tbaa !118
  %41 = load ptr, ptr %21, align 8, !tbaa !79
  %42 = add nuw nsw i64 %25, 1
  %43 = getelementptr inbounds nuw i64, ptr %41, i64 %25
  %44 = load i64, ptr %43, align 8, !tbaa !22
  %45 = tail call ptr @rt_map_place(ptr noundef %13, i64 noundef %40)
  store i64 %44, ptr %45, align 8, !tbaa !22
  %46 = add nuw nsw i64 %28, 1
  %47 = load i64, ptr %16, align 8, !tbaa !119
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %22, label %38, !llvm.loop !135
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
  %18 = load i64, ptr %13, align 8, !tbaa !78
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
  %28 = load ptr, ptr %23, align 8, !tbaa !79
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %27
  %30 = load i64, ptr %29, align 8, !tbaa !22
  %31 = load ptr, ptr %24, align 8, !tbaa !115
  %32 = tail call i64 @rt_map_find(ptr noundef nonnull %0, i64 noundef %30)
  %33 = getelementptr inbounds %struct.Entry, ptr %31, i64 %32
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %35 = load i64, ptr %34, align 8, !tbaa !127
  %36 = tail call ptr @rt_map_place(ptr noundef nonnull %16, i64 noundef %30)
  store i64 %35, ptr %36, align 8, !tbaa !22
  %37 = add nuw nsw i64 %27, 1
  %38 = load i64, ptr %13, align 8, !tbaa !78
  %39 = icmp slt i64 %37, %38
  %40 = icmp slt i64 %37, %3
  %41 = and i1 %40, %39
  br i1 %41, label %26, label %25, !llvm.loop !136
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_show(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %1, i32 noundef 124) #45
  store ptr %3, ptr @model_shapes, align 8, !tbaa !19
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %5, align 8, !tbaa !74
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %6, align 8, !tbaa !22
  %7 = ptrtoint ptr %0 to i64
  tail call fastcc void @show(ptr noundef %4, i64 noundef %7, ptr noundef nonnull %1)
  %8 = tail call ptr @rt_list_join(ptr noundef %4, ptr noundef nonnull @.str.9)
  ret ptr %8
}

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
  br i1 %24, label %11, label %26, !llvm.loop !137

26:                                               ; preds = %11
  %27 = icmp eq i64 %1, 0
  br i1 %27, label %28, label %41

28:                                               ; preds = %26
  %29 = load i64, ptr %0, align 8, !tbaa !78
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !80
  %32 = icmp eq i64 %29, %31
  br i1 %32, label %33, label %35

33:                                               ; preds = %28
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %34 = load i64, ptr %0, align 8, !tbaa !78
  br label %35

35:                                               ; preds = %28, %33
  %36 = phi i64 [ %34, %33 ], [ %29, %28 ]
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !79
  %39 = add nsw i64 %36, 1
  store i64 %39, ptr %0, align 8, !tbaa !78
  %40 = getelementptr inbounds i64, ptr %38, i64 %36
  store i64 ptrtoint (ptr @.str.187 to i64), ptr %40, align 8, !tbaa !22
  br label %581

41:                                               ; preds = %26
  %42 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %43 = icmp eq ptr %42, null
  br i1 %43, label %60, label %44

44:                                               ; preds = %41
  %45 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %42, ptr noundef nonnull dereferenceable(1) @.str.188) #45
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
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = icmp eq i8 %55, 9
  br i1 %56, label %60, label %57

57:                                               ; preds = %52, %47
  %58 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %49, ptr noundef nonnull dereferenceable(1) @.str.188) #45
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
  %74 = load i64, ptr %0, align 8, !tbaa !78
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !80
  %77 = icmp eq i64 %74, %76
  br i1 %77, label %78, label %80

78:                                               ; preds = %70
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %79 = load i64, ptr %0, align 8, !tbaa !78
  br label %80

80:                                               ; preds = %70, %78
  %81 = phi i64 [ %79, %78 ], [ %74, %70 ]
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !79
  %84 = add nsw i64 %81, 1
  store i64 %84, ptr %0, align 8, !tbaa !78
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
  br i1 %109, label %110, label %96, !llvm.loop !138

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
  br i1 %132, label %118, label %124, !llvm.loop !139

133:                                              ; preds = %118
  %134 = load i64, ptr %0, align 8, !tbaa !78
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %136 = load i64, ptr %135, align 8, !tbaa !80
  %137 = icmp eq i64 %134, %136
  br i1 %137, label %138, label %140

138:                                              ; preds = %133
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %139 = load i64, ptr %0, align 8, !tbaa !78
  br label %140

140:                                              ; preds = %133, %138
  %141 = phi i64 [ %139, %138 ], [ %134, %133 ]
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !79
  %144 = add nsw i64 %141, 1
  store i64 %144, ptr %0, align 8, !tbaa !78
  %145 = getelementptr inbounds i64, ptr %143, i64 %141
  store i64 ptrtoint (ptr @.str.189 to i64), ptr %145, align 8, !tbaa !22
  br label %581

146:                                              ; preds = %118
  %147 = add nsw i32 %87, 1
  store i32 %147, ptr @model_depth, align 4, !tbaa !10
  %148 = sext i32 %87 to i64
  %149 = getelementptr inbounds i64, ptr @model_stack, i64 %148
  store i64 %1, ptr %149, align 8, !tbaa !22
  %150 = load i64, ptr %0, align 8, !tbaa !78
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %152 = load i64, ptr %151, align 8, !tbaa !80
  %153 = icmp eq i64 %150, %152
  br i1 %153, label %154, label %156

154:                                              ; preds = %146
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %155 = load i64, ptr %0, align 8, !tbaa !78
  br label %156

156:                                              ; preds = %146, %154
  %157 = phi i64 [ %155, %154 ], [ %150, %146 ]
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %159 = load ptr, ptr %158, align 8, !tbaa !79
  %160 = add nsw i64 %157, 1
  store i64 %160, ptr %0, align 8, !tbaa !78
  %161 = getelementptr inbounds i64, ptr %159, i64 %157
  store i64 ptrtoint (ptr @.str.190 to i64), ptr %161, align 8, !tbaa !22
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
  %170 = load i64, ptr %0, align 8, !tbaa !78
  %171 = load i64, ptr %151, align 8, !tbaa !80
  %172 = icmp eq i64 %170, %171
  br i1 %172, label %173, label %175

173:                                              ; preds = %169
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %174 = load i64, ptr %0, align 8, !tbaa !78
  br label %175

175:                                              ; preds = %169, %173
  %176 = phi i64 [ %174, %173 ], [ %170, %169 ]
  %177 = load ptr, ptr %158, align 8, !tbaa !79
  %178 = add nsw i64 %176, 1
  store i64 %178, ptr %0, align 8, !tbaa !78
  %179 = getelementptr inbounds i64, ptr %177, i64 %176
  store i64 ptrtoint (ptr @.str.63 to i64), ptr %179, align 8, !tbaa !22
  %180 = load i32, ptr @model_depth, align 4, !tbaa !10
  %181 = add nsw i32 %180, -1
  store i32 %181, ptr @model_depth, align 4, !tbaa !10
  br label %581

182:                                              ; preds = %165
  %183 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %166, i32 noundef 9) #45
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
  br label %185, !llvm.loop !140

190:                                              ; preds = %185, %185, %185
  %191 = icmp eq i64 %167, 0
  br i1 %191, label %203, label %192

192:                                              ; preds = %190
  %193 = load i64, ptr %0, align 8, !tbaa !78
  %194 = load i64, ptr %151, align 8, !tbaa !80
  %195 = icmp eq i64 %193, %194
  br i1 %195, label %196, label %198

196:                                              ; preds = %192
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %197 = load i64, ptr %0, align 8, !tbaa !78
  br label %198

198:                                              ; preds = %192, %196
  %199 = phi i64 [ %197, %196 ], [ %193, %192 ]
  %200 = load ptr, ptr %158, align 8, !tbaa !79
  %201 = add nsw i64 %199, 1
  store i64 %201, ptr %0, align 8, !tbaa !78
  %202 = getelementptr inbounds i64, ptr %200, i64 %199
  store i64 ptrtoint (ptr @.str.60 to i64), ptr %202, align 8, !tbaa !22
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
  %211 = load i64, ptr %0, align 8, !tbaa !78
  %212 = load i64, ptr %151, align 8, !tbaa !80
  %213 = icmp eq i64 %211, %212
  br i1 %213, label %214, label %216

214:                                              ; preds = %203
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %215 = load i64, ptr %0, align 8, !tbaa !78
  br label %216

216:                                              ; preds = %203, %214
  %217 = phi i64 [ %215, %214 ], [ %211, %203 ]
  %218 = load ptr, ptr %158, align 8, !tbaa !79
  %219 = add nsw i64 %217, 1
  store i64 %219, ptr %0, align 8, !tbaa !78
  %220 = getelementptr inbounds i64, ptr %218, i64 %217
  store i64 %210, ptr %220, align 8, !tbaa !22
  %221 = load i64, ptr %0, align 8, !tbaa !78
  %222 = load i64, ptr %151, align 8, !tbaa !80
  %223 = icmp eq i64 %221, %222
  br i1 %223, label %224, label %227

224:                                              ; preds = %216
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %225 = load i64, ptr %0, align 8, !tbaa !78
  %226 = load ptr, ptr %158, align 8, !tbaa !79
  br label %227

227:                                              ; preds = %216, %224
  %228 = phi ptr [ %226, %224 ], [ %218, %216 ]
  %229 = phi i64 [ %225, %224 ], [ %221, %216 ]
  %230 = add nsw i64 %229, 1
  store i64 %230, ptr %0, align 8, !tbaa !78
  %231 = getelementptr inbounds i64, ptr %228, i64 %229
  store i64 ptrtoint (ptr @.str.183 to i64), ptr %231, align 8, !tbaa !22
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
  br label %165, !llvm.loop !141

247:                                              ; preds = %3
  %248 = inttoptr i64 %1 to ptr
  %249 = load i64, ptr %0, align 8, !tbaa !78
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %251 = load i64, ptr %250, align 8, !tbaa !80
  %252 = icmp eq i64 %249, %251
  br i1 %252, label %253, label %255

253:                                              ; preds = %247
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %254 = load i64, ptr %0, align 8, !tbaa !78
  br label %255

255:                                              ; preds = %247, %253
  %256 = phi i64 [ %254, %253 ], [ %249, %247 ]
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %258 = load ptr, ptr %257, align 8, !tbaa !79
  %259 = add nsw i64 %256, 1
  store i64 %259, ptr %0, align 8, !tbaa !78
  %260 = getelementptr inbounds i64, ptr %258, i64 %256
  store i64 ptrtoint (ptr @.str.180 to i64), ptr %260, align 8, !tbaa !22
  %261 = load i64, ptr %248, align 8, !tbaa !78
  %262 = icmp sgt i64 %261, 0
  br i1 %262, label %263, label %270

263:                                              ; preds = %255
  %264 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %265 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %266 = load ptr, ptr %264, align 8, !tbaa !79
  %267 = load i64, ptr %266, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %267, ptr noundef nonnull %265)
  %268 = load i64, ptr %248, align 8, !tbaa !78
  %269 = icmp sgt i64 %268, 1
  br i1 %269, label %281, label %270

270:                                              ; preds = %288, %263, %255
  %271 = load i64, ptr %0, align 8, !tbaa !78
  %272 = load i64, ptr %250, align 8, !tbaa !80
  %273 = icmp eq i64 %271, %272
  br i1 %273, label %274, label %276

274:                                              ; preds = %270
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %275 = load i64, ptr %0, align 8, !tbaa !78
  br label %276

276:                                              ; preds = %270, %274
  %277 = phi i64 [ %275, %274 ], [ %271, %270 ]
  %278 = load ptr, ptr %257, align 8, !tbaa !79
  %279 = add nsw i64 %277, 1
  store i64 %279, ptr %0, align 8, !tbaa !78
  %280 = getelementptr inbounds i64, ptr %278, i64 %277
  store i64 ptrtoint (ptr @.str.181 to i64), ptr %280, align 8, !tbaa !22
  br label %581

281:                                              ; preds = %263, %288
  %282 = phi i64 [ %296, %288 ], [ 1, %263 ]
  %283 = load i64, ptr %0, align 8, !tbaa !78
  %284 = load i64, ptr %250, align 8, !tbaa !80
  %285 = icmp eq i64 %283, %284
  br i1 %285, label %286, label %288

286:                                              ; preds = %281
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %287 = load i64, ptr %0, align 8, !tbaa !78
  br label %288

288:                                              ; preds = %286, %281
  %289 = phi i64 [ %287, %286 ], [ %283, %281 ]
  %290 = load ptr, ptr %257, align 8, !tbaa !79
  %291 = add nsw i64 %289, 1
  store i64 %291, ptr %0, align 8, !tbaa !78
  %292 = getelementptr inbounds i64, ptr %290, i64 %289
  store i64 ptrtoint (ptr @.str.60 to i64), ptr %292, align 8, !tbaa !22
  %293 = load ptr, ptr %264, align 8, !tbaa !79
  %294 = getelementptr inbounds nuw i64, ptr %293, i64 %282
  %295 = load i64, ptr %294, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %0, i64 noundef %295, ptr noundef nonnull %265)
  %296 = add nuw nsw i64 %282, 1
  %297 = load i64, ptr %248, align 8, !tbaa !78
  %298 = icmp slt i64 %296, %297
  br i1 %298, label %281, label %270, !llvm.loop !142

299:                                              ; preds = %3
  %300 = inttoptr i64 %1 to ptr
  %301 = load i64, ptr %0, align 8, !tbaa !78
  %302 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %303 = load i64, ptr %302, align 8, !tbaa !80
  %304 = icmp eq i64 %301, %303
  br i1 %304, label %305, label %307

305:                                              ; preds = %299
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %306 = load i64, ptr %0, align 8, !tbaa !78
  br label %307

307:                                              ; preds = %299, %305
  %308 = phi i64 [ %306, %305 ], [ %301, %299 ]
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %310 = load ptr, ptr %309, align 8, !tbaa !79
  %311 = add nsw i64 %308, 1
  store i64 %311, ptr %0, align 8, !tbaa !78
  %312 = getelementptr inbounds i64, ptr %310, i64 %308
  store i64 ptrtoint (ptr @.str.182 to i64), ptr %312, align 8, !tbaa !22
  %313 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %314 = load i64, ptr %313, align 8, !tbaa !119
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
  %323 = load ptr, ptr %317, align 8, !tbaa !115
  br label %324

324:                                              ; preds = %330, %319
  %325 = phi i64 [ %321, %319 ], [ %331, %330 ]
  %326 = getelementptr inbounds %struct.Entry, ptr %323, i64 %325
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load i64, ptr %327, align 8, !tbaa !116
  %329 = icmp eq i64 %328, 0
  br i1 %329, label %330, label %333

330:                                              ; preds = %324
  %331 = add i64 %325, 1
  %332 = icmp eq i64 %331, %320
  br i1 %332, label %335, label %324, !llvm.loop !130

333:                                              ; preds = %324
  %334 = icmp sgt i64 %325, -1
  br i1 %334, label %346, label %335

335:                                              ; preds = %333, %436, %330, %307
  %336 = load i64, ptr %0, align 8, !tbaa !78
  %337 = load i64, ptr %302, align 8, !tbaa !80
  %338 = icmp eq i64 %336, %337
  br i1 %338, label %339, label %341

339:                                              ; preds = %335
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %340 = load i64, ptr %0, align 8, !tbaa !78
  br label %341

341:                                              ; preds = %335, %339
  %342 = phi i64 [ %340, %339 ], [ %336, %335 ]
  %343 = load ptr, ptr %309, align 8, !tbaa !79
  %344 = add nsw i64 %342, 1
  store i64 %344, ptr %0, align 8, !tbaa !78
  %345 = getelementptr inbounds i64, ptr %343, i64 %342
  store i64 ptrtoint (ptr @.str.184 to i64), ptr %345, align 8, !tbaa !22
  br label %581

346:                                              ; preds = %333
  br i1 %322, label %360, label %347

347:                                              ; preds = %346
  %348 = load i64, ptr %0, align 8, !tbaa !78
  %349 = load i64, ptr %302, align 8, !tbaa !80
  %350 = icmp eq i64 %348, %349
  br i1 %350, label %351, label %354

351:                                              ; preds = %347
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %352 = load i64, ptr %0, align 8, !tbaa !78
  %353 = load ptr, ptr %317, align 8, !tbaa !115
  br label %354

354:                                              ; preds = %347, %351
  %355 = phi ptr [ %353, %351 ], [ %323, %347 ]
  %356 = phi i64 [ %352, %351 ], [ %348, %347 ]
  %357 = load ptr, ptr %309, align 8, !tbaa !79
  %358 = add nsw i64 %356, 1
  store i64 %358, ptr %0, align 8, !tbaa !78
  %359 = getelementptr inbounds i64, ptr %357, i64 %356
  store i64 ptrtoint (ptr @.str.60 to i64), ptr %359, align 8, !tbaa !22
  br label %360

360:                                              ; preds = %354, %346
  %361 = phi ptr [ %355, %354 ], [ %323, %346 ]
  %362 = getelementptr inbounds nuw %struct.Entry, ptr %361, i64 %325
  %363 = load i64, ptr %362, align 8, !tbaa !118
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
  br i1 %387, label %373, label %400, !llvm.loop !143

389:                                              ; preds = %373
  %390 = load i64, ptr %0, align 8, !tbaa !78
  %391 = load i64, ptr %302, align 8, !tbaa !80
  %392 = icmp eq i64 %390, %391
  br i1 %392, label %393, label %395

393:                                              ; preds = %389
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %394 = load i64, ptr %0, align 8, !tbaa !78
  br label %395

395:                                              ; preds = %389, %393
  %396 = phi i64 [ %394, %393 ], [ %390, %389 ]
  %397 = load ptr, ptr %309, align 8, !tbaa !79
  %398 = add nsw i64 %396, 1
  store i64 %398, ptr %0, align 8, !tbaa !78
  %399 = getelementptr inbounds i64, ptr %397, i64 %396
  store i64 %363, ptr %399, align 8, !tbaa !22
  br label %401

400:                                              ; preds = %377, %366, %360
  tail call fastcc void @show(ptr noundef %0, i64 noundef %363, ptr noundef nonnull %318)
  br label %401

401:                                              ; preds = %400, %395
  %402 = load i64, ptr %0, align 8, !tbaa !78
  %403 = load i64, ptr %302, align 8, !tbaa !80
  %404 = icmp eq i64 %402, %403
  br i1 %404, label %405, label %407

405:                                              ; preds = %401
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %406 = load i64, ptr %0, align 8, !tbaa !78
  br label %407

407:                                              ; preds = %401, %405
  %408 = phi i64 [ %406, %405 ], [ %402, %401 ]
  %409 = load ptr, ptr %309, align 8, !tbaa !79
  %410 = add nsw i64 %408, 1
  store i64 %410, ptr %0, align 8, !tbaa !78
  %411 = getelementptr inbounds i64, ptr %409, i64 %408
  store i64 ptrtoint (ptr @.str.183 to i64), ptr %411, align 8, !tbaa !22
  %412 = load ptr, ptr %317, align 8, !tbaa !115
  %413 = getelementptr inbounds nuw %struct.Entry, ptr %412, i64 %325
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 8
  %415 = load i64, ptr %414, align 8, !tbaa !127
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
  %439 = load i64, ptr %313, align 8, !tbaa !119
  %440 = icmp slt i64 %438, %439
  br i1 %440, label %319, label %335, !llvm.loop !144

441:                                              ; preds = %3
  %442 = load i64, ptr %0, align 8, !tbaa !78
  %443 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %444 = load i64, ptr %443, align 8, !tbaa !80
  %445 = icmp eq i64 %442, %444
  br i1 %445, label %446, label %448

446:                                              ; preds = %441
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %447 = load i64, ptr %0, align 8, !tbaa !78
  br label %448

448:                                              ; preds = %441, %446
  %449 = phi i64 [ %447, %446 ], [ %442, %441 ]
  %450 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %451 = load ptr, ptr %450, align 8, !tbaa !79
  %452 = add nsw i64 %449, 1
  store i64 %452, ptr %0, align 8, !tbaa !78
  %453 = getelementptr inbounds i64, ptr %451, i64 %449
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %453, align 8, !tbaa !22
  %454 = load i64, ptr %0, align 8, !tbaa !78
  %455 = load i64, ptr %443, align 8, !tbaa !80
  %456 = icmp eq i64 %454, %455
  br i1 %456, label %457, label %460

457:                                              ; preds = %448
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %458 = load i64, ptr %0, align 8, !tbaa !78
  %459 = load ptr, ptr %450, align 8, !tbaa !79
  br label %460

460:                                              ; preds = %448, %457
  %461 = phi ptr [ %459, %457 ], [ %451, %448 ]
  %462 = phi i64 [ %458, %457 ], [ %454, %448 ]
  %463 = add nsw i64 %462, 1
  store i64 %463, ptr %0, align 8, !tbaa !78
  %464 = getelementptr inbounds i64, ptr %461, i64 %462
  store i64 %1, ptr %464, align 8, !tbaa !22
  %465 = load i64, ptr %0, align 8, !tbaa !78
  %466 = load i64, ptr %443, align 8, !tbaa !80
  %467 = icmp eq i64 %465, %466
  br i1 %467, label %468, label %471

468:                                              ; preds = %460
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %469 = load i64, ptr %0, align 8, !tbaa !78
  %470 = load ptr, ptr %450, align 8, !tbaa !79
  br label %471

471:                                              ; preds = %460, %468
  %472 = phi ptr [ %470, %468 ], [ %461, %460 ]
  %473 = phi i64 [ %469, %468 ], [ %465, %460 ]
  %474 = add nsw i64 %473, 1
  store i64 %474, ptr %0, align 8, !tbaa !78
  %475 = getelementptr inbounds i64, ptr %472, i64 %473
  store i64 ptrtoint (ptr @.str.2 to i64), ptr %475, align 8, !tbaa !22
  br label %581

476:                                              ; preds = %3
  %477 = bitcast i64 %1 to double
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call fastcc void @write_dec(ptr noundef nonnull %6, double noundef %477)
  %478 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #45
  %479 = add i64 %478, 1
  %480 = call fastcc ptr @rt_alloc(i64 noundef %479, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %480, ptr nonnull readonly align 16 %6, i64 %478, i1 false)
  %481 = getelementptr inbounds nuw i8, ptr %480, i64 %478
  store i8 0, ptr %481, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %482 = ptrtoint ptr %480 to i64
  %483 = load i64, ptr %0, align 8, !tbaa !78
  %484 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %485 = load i64, ptr %484, align 8, !tbaa !80
  %486 = icmp eq i64 %483, %485
  br i1 %486, label %487, label %489

487:                                              ; preds = %476
  call fastcc void @grow(ptr noundef nonnull %0)
  %488 = load i64, ptr %0, align 8, !tbaa !78
  br label %489

489:                                              ; preds = %476, %487
  %490 = phi i64 [ %488, %487 ], [ %483, %476 ]
  %491 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %492 = load ptr, ptr %491, align 8, !tbaa !79
  %493 = add nsw i64 %490, 1
  store i64 %493, ptr %0, align 8, !tbaa !78
  %494 = getelementptr inbounds i64, ptr %492, i64 %490
  store i64 %482, ptr %494, align 8, !tbaa !22
  br label %581

495:                                              ; preds = %3
  %496 = icmp eq i64 %1, 0
  %497 = select i1 %496, i64 ptrtoint (ptr @.str.186 to i64), i64 ptrtoint (ptr @.str.185 to i64)
  %498 = load i64, ptr %0, align 8, !tbaa !78
  %499 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %500 = load i64, ptr %499, align 8, !tbaa !80
  %501 = icmp eq i64 %498, %500
  br i1 %501, label %502, label %504

502:                                              ; preds = %495
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %503 = load i64, ptr %0, align 8, !tbaa !78
  br label %504

504:                                              ; preds = %495, %502
  %505 = phi i64 [ %503, %502 ], [ %498, %495 ]
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %507 = load ptr, ptr %506, align 8, !tbaa !79
  %508 = add nsw i64 %505, 1
  store i64 %508, ptr %0, align 8, !tbaa !78
  %509 = getelementptr inbounds i64, ptr %507, i64 %505
  store i64 %497, ptr %509, align 8, !tbaa !22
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
  store i8 %517, ptr %519, align 1, !tbaa !21
  %520 = udiv i64 %514, 10
  %521 = icmp ult i64 %514, 10
  br i1 %521, label %522, label %512, !llvm.loop !51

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
  br i1 %548, label %549, label %535, !llvm.loop !145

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
  br i1 %562, label %563, label %554, !llvm.loop !146

563:                                              ; preds = %554, %549, %525
  %564 = phi i64 [ %527, %525 ], [ %533, %549 ], [ %560, %554 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %565 = add i64 %564, 1
  %566 = tail call fastcc ptr @rt_alloc(i64 noundef %565, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %566, ptr nonnull readonly align 16 %5, i64 %564, i1 false)
  %567 = getelementptr inbounds nuw i8, ptr %566, i64 %564
  store i8 0, ptr %567, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %568 = ptrtoint ptr %566 to i64
  %569 = load i64, ptr %0, align 8, !tbaa !78
  %570 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %571 = load i64, ptr %570, align 8, !tbaa !80
  %572 = icmp eq i64 %569, %571
  br i1 %572, label %573, label %575

573:                                              ; preds = %563
  tail call fastcc void @grow(ptr noundef nonnull %0)
  %574 = load i64, ptr %0, align 8, !tbaa !78
  br label %575

575:                                              ; preds = %563, %573
  %576 = phi i64 [ %574, %573 ], [ %569, %563 ]
  %577 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %578 = load ptr, ptr %577, align 8, !tbaa !79
  %579 = add nsw i64 %576, 1
  store i64 %579, ptr %0, align 8, !tbaa !78
  %580 = getelementptr inbounds i64, ptr %578, i64 %576
  store i64 %568, ptr %580, align 8, !tbaa !22
  br label %581

581:                                              ; preds = %175, %140, %35, %276, %471, %504, %575, %489, %341
  ret void
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 0, 2) i64 @rt_same(i64 noundef %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #24 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #45
  store ptr %5, ptr @model_shapes, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20
  store i32 1, ptr %6, align 4, !tbaa !10
  %7 = call fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %8 = zext i1 %7 to i64
  ret i64 %8
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc zeroext i1 @same(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr dead_on_return noundef nonnull captures(none) %3) unnamed_addr #24 {
  %5 = alloca %struct.Pair, align 8
  %6 = alloca %struct.Pair, align 8
  %7 = alloca %struct.Pair, align 8
  %8 = alloca %struct.Pair, align 8
  %9 = load i8, ptr %2, align 1, !tbaa !21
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
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %13, ptr noundef nonnull dereferenceable(1) %14) #45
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
  %30 = load i64, ptr %3, align 8, !tbaa !147
  %31 = icmp eq i64 %0, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !149
  %35 = icmp eq i64 %1, %34
  br i1 %35, label %209, label %36

36:                                               ; preds = %32, %29
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %38 = load i32, ptr %37, align 8, !tbaa !150
  %39 = add nsw i32 %38, 1
  store i32 %39, ptr %37, align 8, !tbaa !150
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %41 = load i32, ptr %40, align 4, !tbaa !151
  %42 = icmp eq i32 %39, %41
  br i1 %42, label %43, label %46

43:                                               ; preds = %36
  %44 = shl nsw i32 %39, 1
  store i64 %0, ptr %3, align 8, !tbaa !22
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 %1, ptr %45, align 8, !tbaa !22
  store i32 %44, ptr %40, align 4, !tbaa !10
  br label %46

46:                                               ; preds = %43, %36
  %47 = load i8, ptr %2, align 1, !tbaa !21
  switch i8 %47, label %146 [
    i8 64, label %48
    i8 91, label %121
  ]

48:                                               ; preds = %46
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 1
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !152
  br label %50

50:                                               ; preds = %50, %48
  %51 = phi i64 [ 0, %48 ], [ %64, %50 ]
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !21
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
  br i1 %63, label %50, label %65, !llvm.loop !153

65:                                               ; preds = %50
  %66 = load ptr, ptr @model_shapes, align 8, !tbaa !19
  %67 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %66, ptr noundef nonnull dereferenceable(1) @.str.188) #45
  %68 = icmp eq ptr %67, null
  br i1 %68, label %119, label %69

69:                                               ; preds = %65, %79
  %70 = phi ptr [ %80, %79 ], [ %67, %65 ]
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 2
  %72 = tail call i32 @strncmp(ptr noundef nonnull %71, ptr noundef nonnull %49, i64 noundef %51) #45
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %79

74:                                               ; preds = %69
  %75 = getelementptr i8, ptr %70, i64 %51
  %76 = getelementptr i8, ptr %75, i64 2
  %77 = load i8, ptr %76, align 1, !tbaa !21
  %78 = icmp eq i8 %77, 9
  br i1 %78, label %82, label %79

79:                                               ; preds = %74, %69
  %80 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %71, ptr noundef nonnull dereferenceable(1) @.str.188) #45
  %81 = icmp eq ptr %80, null
  br i1 %81, label %119, label %69, !llvm.loop !154

82:                                               ; preds = %74
  %83 = getelementptr inbounds nuw i8, ptr %70, i64 3
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 %51
  %85 = inttoptr i64 %0 to ptr
  %86 = inttoptr i64 %1 to ptr
  br label %87

87:                                               ; preds = %111, %82
  %88 = phi ptr [ %84, %82 ], [ %117, %111 ]
  %89 = phi i64 [ 0, %82 ], [ %118, %111 ]
  %90 = load i8, ptr %88, align 1, !tbaa !21
  switch i8 %90, label %91 [
    i8 0, label %119
    i8 10, label %119
  ]

91:                                               ; preds = %87
  %92 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %88, i32 noundef 9) #45
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 1
  %94 = load i8, ptr %93, align 1, !tbaa !21
  %95 = icmp eq i8 %94, 98
  %96 = getelementptr inbounds nuw i64, ptr %85, i64 %89
  br i1 %95, label %97, label %103

97:                                               ; preds = %91
  %98 = load i8, ptr %96, align 1, !tbaa !21
  %99 = zext i8 %98 to i64
  %100 = getelementptr inbounds nuw i64, ptr %86, i64 %89
  %101 = load i8, ptr %100, align 1, !tbaa !21
  %102 = zext i8 %101 to i64
  br label %107

103:                                              ; preds = %91
  %104 = load i64, ptr %96, align 8, !tbaa !22
  %105 = getelementptr inbounds nuw i64, ptr %86, i64 %89
  %106 = load i64, ptr %105, align 8, !tbaa !22
  br label %107

107:                                              ; preds = %103, %97
  %108 = phi i64 [ %99, %97 ], [ %104, %103 ]
  %109 = phi i64 [ %102, %97 ], [ %106, %103 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !152
  %110 = call fastcc zeroext i1 @same(i64 noundef %108, i64 noundef %109, ptr noundef nonnull %93, ptr dead_on_return noundef %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br i1 %110, label %111, label %119

111:                                              ; preds = %107
  %112 = tail call i64 @strcspn(ptr noundef nonnull %93, ptr noundef nonnull @.str.191)
  %113 = getelementptr inbounds nuw i8, ptr %93, i64 %112
  %114 = load i8, ptr %113, align 1, !tbaa !21
  %115 = icmp eq i8 %114, 9
  %116 = zext i1 %115 to i64
  %117 = getelementptr inbounds nuw i8, ptr %113, i64 %116
  %118 = add nuw nsw i64 %89, 1
  br label %87, !llvm.loop !155

119:                                              ; preds = %79, %87, %87, %107, %65
  %120 = phi i1 [ false, %65 ], [ true, %87 ], [ true, %87 ], [ false, %107 ], [ false, %79 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %209

121:                                              ; preds = %46
  %122 = inttoptr i64 %0 to ptr
  %123 = inttoptr i64 %1 to ptr
  %124 = load i64, ptr %122, align 8, !tbaa !78
  %125 = load i64, ptr %123, align 8, !tbaa !78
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
  %135 = load i64, ptr %122, align 8, !tbaa !78
  %136 = icmp slt i64 %134, %135
  br i1 %136, label %137, label %209, !llvm.loop !156

137:                                              ; preds = %129, %133
  %138 = phi i64 [ 0, %129 ], [ %134, %133 ]
  %139 = load ptr, ptr %130, align 8, !tbaa !79
  %140 = getelementptr inbounds nuw i64, ptr %139, i64 %138
  %141 = load i64, ptr %140, align 8, !tbaa !22
  %142 = load ptr, ptr %131, align 8, !tbaa !79
  %143 = getelementptr inbounds nuw i64, ptr %142, i64 %138
  %144 = load i64, ptr %143, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !152
  %145 = call fastcc zeroext i1 @same(i64 noundef %141, i64 noundef %144, ptr noundef nonnull %132, ptr dead_on_return noundef %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br i1 %145, label %133, label %209

146:                                              ; preds = %46
  %147 = inttoptr i64 %0 to ptr
  %148 = inttoptr i64 %1 to ptr
  %149 = load i64, ptr %147, align 8, !tbaa !112
  %150 = load i64, ptr %148, align 8, !tbaa !112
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
  %160 = load i64, ptr %153, align 8, !tbaa !119
  %161 = icmp slt i64 %159, %160
  br i1 %161, label %162, label %209

162:                                              ; preds = %157
  %163 = load ptr, ptr %154, align 8, !tbaa !115
  br label %164

164:                                              ; preds = %170, %162
  %165 = phi i64 [ %159, %162 ], [ %171, %170 ]
  %166 = getelementptr inbounds %struct.Entry, ptr %163, i64 %165
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %168 = load i64, ptr %167, align 8, !tbaa !116
  %169 = icmp eq i64 %168, 0
  br i1 %169, label %170, label %173

170:                                              ; preds = %164
  %171 = add i64 %165, 1
  %172 = icmp eq i64 %171, %160
  br i1 %172, label %209, label %164, !llvm.loop !130

173:                                              ; preds = %164
  %174 = icmp slt i64 %165, 0
  br i1 %174, label %209, label %175

175:                                              ; preds = %173
  %176 = load i64, ptr %166, align 8, !tbaa !118
  %177 = tail call i64 @rt_map_find(ptr noundef nonnull %148, i64 noundef %176)
  %178 = icmp slt i64 %177, 0
  br i1 %178, label %209, label %179, !llvm.loop !157

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr %166, i64 8
  %181 = load i64, ptr %180, align 8, !tbaa !127
  %182 = load ptr, ptr %155, align 8, !tbaa !115
  %183 = getelementptr inbounds nuw %struct.Entry, ptr %182, i64 %177
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 8
  %185 = load i64, ptr %184, align 8, !tbaa !127
  %186 = load i8, ptr %156, align 1, !tbaa !21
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
  %200 = load i8, ptr %199, align 1, !tbaa !21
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !152
  %208 = call fastcc zeroext i1 @same(i64 noundef %181, i64 noundef %185, ptr noundef nonnull %207, ptr dead_on_return noundef %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  br i1 %208, label %157, label %209, !llvm.loop !157

209:                                              ; preds = %137, %133, %157, %173, %175, %206, %170, %127, %146, %121, %32, %10, %12, %119, %27, %21, %17
  %210 = phi i1 [ %28, %27 ], [ %20, %17 ], [ %22, %21 ], [ %16, %12 ], [ %120, %119 ], [ true, %32 ], [ false, %146 ], [ true, %10 ], [ true, %173 ], [ false, %121 ], [ true, %170 ], [ true, %127 ], [ true, %157 ], [ false, %175 ], [ false, %206 ], [ %145, %133 ], [ %145, %137 ]
  ret i1 %210
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal range(i64 -9223372036854775808, 9223372036854775807) i64 @rt_list_find_same(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #24 {
  %4 = alloca %struct.Pair, align 8
  %5 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 124) #45
  store ptr %5, ptr @model_shapes, align 8, !tbaa !19
  %6 = load i64, ptr %0, align 8, !tbaa !78
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %21

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %11

11:                                               ; preds = %8, %17
  %12 = phi i64 [ 0, %8 ], [ %18, %17 ]
  %13 = load ptr, ptr %9, align 8, !tbaa !79
  %14 = getelementptr inbounds nuw i64, ptr %13, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(20) %4, i8 0, i64 20, i1 false)
  store i32 1, ptr %10, align 4, !tbaa !10
  %16 = call fastcc zeroext i1 @same(i64 noundef %15, i64 noundef %1, ptr noundef nonnull %2, ptr dead_on_return noundef %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br i1 %16, label %21, label %17

17:                                               ; preds = %11
  %18 = add nuw nsw i64 %12, 1
  %19 = load i64, ptr %0, align 8, !tbaa !78
  %20 = icmp slt i64 %18, %19
  br i1 %20, label %11, label %21, !llvm.loop !158

21:                                               ; preds = %11, %17, %3
  %22 = phi i64 [ -1, %3 ], [ -1, %17 ], [ %12, %11 ]
  ret i64 %22
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_list_texts(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load i64, ptr %0, align 8, !tbaa !78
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
  store i64 1, ptr %14, align 8, !tbaa !74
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
  store ptr %19, ptr %22, align 8, !tbaa !77
  br label %23

23:                                               ; preds = %13, %18
  %24 = phi i64 [ 8, %13 ], [ %20, %18 ]
  %25 = phi i64 [ 0, %13 ], [ %21, %18 ]
  %26 = getelementptr inbounds nuw i8, ptr %9, i64 %24
  store i64 %25, ptr %26, align 8, !tbaa !22
  %27 = load i64, ptr %0, align 8, !tbaa !78
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %32

31:                                               ; preds = %32, %23
  ret ptr %9

32:                                               ; preds = %29, %32
  %33 = phi i64 [ 0, %29 ], [ %37, %32 ]
  %34 = load ptr, ptr %30, align 8, !tbaa !79
  %35 = getelementptr inbounds nuw i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !22
  tail call fastcc void @show(ptr noundef nonnull %9, i64 noundef %36, ptr noundef %1)
  %37 = add nuw nsw i64 %33, 1
  %38 = load i64, ptr %0, align 8, !tbaa !78
  %39 = icmp slt i64 %37, %38
  br i1 %39, label %32, label %31, !llvm.loop !159
}

; Function Attrs: nounwind uwtable
define internal void @rt_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %3 = tail call i32 @fputs(ptr noundef %0, ptr noundef %2)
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
  store i8 %11, ptr %13, align 1, !tbaa !21
  %14 = udiv i64 %8, 10
  %15 = icmp ult i64 %8, 10
  br i1 %15, label %16, label %6, !llvm.loop !51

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
  br i1 %42, label %43, label %29, !llvm.loop !160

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
  br i1 %56, label %57, label %48, !llvm.loop !161

57:                                               ; preds = %48, %43, %19
  %58 = phi i64 [ %21, %19 ], [ %27, %43 ], [ %54, %48 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58
  store i8 0, ptr %59, align 1, !tbaa !21
  %60 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %61 = call i32 @fputs(ptr noundef nonnull %3, ptr noundef %60)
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
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %9 = tail call i32 @fputs(ptr noundef %6, ptr noundef %8)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_print_dec(double noundef %0) local_unnamed_addr #6 {
  %2 = alloca [40 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @write_dec(ptr noundef nonnull %2, double noundef %0)
  %3 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %4 = call i32 @fputs(ptr noundef nonnull %2, ptr noundef %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret void
}

; Function Attrs: noreturn nounwind uwtable
define internal void @rt_exit(i64 noundef %0) local_unnamed_addr #26 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.22, i32 noundef 0) #57
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = trunc i64 %0 to i32
  tail call void @_Exit(i32 noundef %8) #58
  unreachable
}

; Function Attrs: cold noreturn nounwind uwtable
define internal void @rt_exit_message(ptr noundef readonly captures(none) %0) local_unnamed_addr #27 {
  %2 = load ptr, ptr @test_name, align 8, !tbaa !19
  %3 = icmp eq ptr %2, null
  br i1 %3, label %5, label %4

4:                                                ; preds = %1
  tail call fastcc void @test_failed(ptr noundef %0, i32 noundef 0) #57
  unreachable

5:                                                ; preds = %1
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %7 = tail call i32 @fflush(ptr noundef %6)
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %9 = tail call i32 @fputs(ptr noundef %0, ptr noundef %8)
  %10 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %11 = tail call i32 @fputc(i32 10, ptr %10)
  tail call void @_Exit(i32 noundef 1) #59
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @rt_warn(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %3 = tail call i32 @fflush(ptr noundef %2)
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %7 = tail call i32 @fputc(i32 10, ptr %6)
  ret void
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_ask(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call dereferenceable_or_null(64) ptr @malloc(i64 noundef 64) #60
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %5 = tail call i32 @fputs(ptr noundef %0, ptr noundef %4)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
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
  %19 = tail call ptr @realloc(ptr noundef nonnull %11, i64 noundef %18) #61
  %20 = icmp eq ptr %19, null
  br i1 %20, label %26, label %21

21:                                               ; preds = %17, %14
  %22 = phi i64 [ %18, %17 ], [ %10, %14 ]
  %23 = phi ptr [ %19, %17 ], [ %11, %14 ]
  %24 = trunc i32 %13 to i8
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 %12
  store i8 %24, ptr %25, align 1, !tbaa !21
  br label %9, !llvm.loop !162

26:                                               ; preds = %17, %2
  tail call fastcc void @out_of_memory() #57
  unreachable

27:                                               ; preds = %9, %9
  %28 = icmp eq i32 %13, -1
  %29 = icmp eq i64 %12, 0
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @rt_fail(ptr noundef nonnull @.str.23, i32 noundef %1) #57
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @getchar() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #29

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #30

; Function Attrs: nounwind uwtable
define internal i64 @rt_ask_number(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  br label %4

4:                                                ; preds = %19, %2
  %5 = tail call ptr @rt_ask(ptr noundef %0, i32 noundef %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %6 = tail call ptr @_errno() #45
  store i32 0, ptr %6, align 4, !tbaa !10
  %7 = call i64 @strtoll(ptr noundef %5, ptr noundef nonnull %3, i32 noundef 10)
  %8 = load ptr, ptr %3, align 8, !tbaa !19
  %9 = icmp eq ptr %8, %5
  br i1 %9, label %19, label %10

10:                                               ; preds = %4
  %11 = tail call ptr @_errno() #45
  %12 = load i32, ptr %11, align 4, !tbaa !10
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %19

14:                                               ; preds = %10
  %15 = tail call i64 @strspn(ptr noundef %8, ptr noundef nonnull @.str.10) #45
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 0
  br i1 %18, label %21, label %19

19:                                               ; preds = %4, %10, %14
  %20 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) @.str.24)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %4

21:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret i64 %7
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_file_exists(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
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
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #45
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #45
  %13 = tail call ptr @_wfopen(ptr noundef %6, ptr noundef %11) #45
  ret ptr %13
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @fclose(ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #57
  unreachable

7:                                                ; preds = %2
  %8 = tail call dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #60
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
  br i1 %27, label %28, label %10, !llvm.loop !163

28:                                               ; preds = %24, %7
  tail call fastcc void @out_of_memory() #57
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr nonnull readonly align 1 %38, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 %39
  store i8 0, ptr %42, align 1, !tbaa !21
  tail call void @free(ptr noundef nonnull %13)
  %43 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %41) #45
  %44 = icmp eq i64 %43, %39
  br i1 %44, label %47, label %45

45:                                               ; preds = %36
  %46 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.28)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %1) #57
  unreachable

47:                                               ; preds = %36
  ret ptr %41
}

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_read_or(ptr noundef %0, ptr noundef readnone captures(ret: address, provenance) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %4 = tail call ptr @rt_read(ptr noundef %0, i32 noundef %1)
  store ptr %4, ptr %3, align 8, !tbaa !19
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 1, ptr %6, align 8, !tbaa !74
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
  store i64 1, ptr %15, align 8, !tbaa !74
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %16, align 8, !tbaa !22
  %17 = call fastcc ptr @csv_cell(ptr noundef %3)
  %18 = load i64, ptr %14, align 8, !tbaa !78
  %19 = load i64, ptr %16, align 8, !tbaa !80
  %20 = icmp eq i64 %18, %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %12
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %22 = load i64, ptr %14, align 8, !tbaa !78
  br label %23

23:                                               ; preds = %12, %21
  %24 = phi i64 [ %22, %21 ], [ %18, %12 ]
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  br label %26

26:                                               ; preds = %41, %23
  %27 = phi i64 [ %24, %23 ], [ %42, %41 ]
  %28 = phi ptr [ %17, %23 ], [ %37, %41 ]
  %29 = ptrtoint ptr %28 to i64
  %30 = load ptr, ptr %25, align 8, !tbaa !79
  %31 = add nsw i64 %27, 1
  store i64 %31, ptr %14, align 8, !tbaa !78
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
  %38 = load i64, ptr %14, align 8, !tbaa !78
  %39 = load i64, ptr %16, align 8, !tbaa !80
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %43, label %41

41:                                               ; preds = %35, %43
  %42 = phi i64 [ %44, %43 ], [ %38, %35 ]
  br label %26, !llvm.loop !164

43:                                               ; preds = %35
  tail call fastcc void @grow(ptr noundef nonnull %14)
  %44 = load i64, ptr %14, align 8, !tbaa !78
  br label %41

45:                                               ; preds = %26
  %46 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store ptr %46, ptr %3, align 8, !tbaa !19
  br label %47

47:                                               ; preds = %26, %45
  %48 = phi ptr [ %46, %45 ], [ %33, %26 ]
  %49 = load i64, ptr %14, align 8, !tbaa !78
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %56

51:                                               ; preds = %47
  %52 = load i64, ptr %30, align 8, !tbaa !22
  %53 = inttoptr i64 %52 to ptr
  %54 = load i8, ptr %53, align 1, !tbaa !21
  %55 = icmp eq i8 %54, 0
  br i1 %55, label %100, label %56, !llvm.loop !165

56:                                               ; preds = %51, %47
  %57 = icmp eq ptr %13, null
  br i1 %57, label %100, label %58, !llvm.loop !165

58:                                               ; preds = %56
  %59 = load i64, ptr %13, align 8, !tbaa !78
  %60 = icmp sgt i64 %49, %59
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.29)
  tail call void @rt_fail(ptr noundef %62, i32 noundef %1) #57
  unreachable

63:                                               ; preds = %58
  %64 = tail call fastcc ptr @rt_alloc(i64 noundef 64, i1 noundef zeroext true)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 48
  store i64 1, ptr %65, align 8, !tbaa !106
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 56
  store i64 1, ptr %66, align 8, !tbaa !110
  %67 = load i64, ptr %13, align 8, !tbaa !78
  %68 = icmp sgt i64 %67, 0
  br i1 %68, label %69, label %71

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %83

71:                                               ; preds = %94, %63
  %72 = ptrtoint ptr %64 to i64
  %73 = load i64, ptr %5, align 8, !tbaa !78
  %74 = load i64, ptr %7, align 8, !tbaa !80
  %75 = icmp eq i64 %73, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %71
  tail call fastcc void @grow(ptr noundef nonnull %5)
  %77 = load i64, ptr %5, align 8, !tbaa !78
  br label %78

78:                                               ; preds = %71, %76
  %79 = phi i64 [ %77, %76 ], [ %73, %71 ]
  %80 = load ptr, ptr %11, align 8, !tbaa !79
  %81 = add nsw i64 %79, 1
  store i64 %81, ptr %5, align 8, !tbaa !78
  %82 = getelementptr inbounds i64, ptr %80, i64 %79
  store i64 %72, ptr %82, align 8, !tbaa !22
  br label %100

83:                                               ; preds = %69, %94
  %84 = phi i64 [ 0, %69 ], [ %97, %94 ]
  %85 = load ptr, ptr %70, align 8, !tbaa !79
  %86 = getelementptr inbounds nuw i64, ptr %85, i64 %84
  %87 = load i64, ptr %86, align 8, !tbaa !22
  %88 = load i64, ptr %14, align 8, !tbaa !78
  %89 = icmp slt i64 %84, %88
  br i1 %89, label %90, label %94

90:                                               ; preds = %83
  %91 = load ptr, ptr %25, align 8, !tbaa !79
  %92 = getelementptr inbounds nuw i64, ptr %91, i64 %84
  %93 = load i64, ptr %92, align 8, !tbaa !22
  br label %94

94:                                               ; preds = %83, %90
  %95 = phi i64 [ %93, %90 ], [ ptrtoint (ptr @.str.9 to i64), %83 ]
  %96 = tail call ptr @rt_map_place(ptr noundef %64, i64 noundef %87)
  store i64 %95, ptr %96, align 8, !tbaa !22
  %97 = add nuw nsw i64 %84, 1
  %98 = load i64, ptr %13, align 8, !tbaa !78
  %99 = icmp slt i64 %97, %98
  br i1 %99, label %83, label %71, !llvm.loop !166

100:                                              ; preds = %56, %51, %78
  %101 = phi ptr [ %13, %78 ], [ %13, %51 ], [ %14, %56 ]
  %102 = load i8, ptr %48, align 1, !tbaa !21
  %103 = icmp eq i8 %102, 0
  br i1 %103, label %104, label %12

104:                                              ; preds = %100, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @csv_cell(ptr noundef nonnull captures(none) %0) unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !19
  %3 = load i8, ptr %2, align 1, !tbaa !21
  %4 = icmp eq i8 %3, 34
  br i1 %4, label %23, label %5

5:                                                ; preds = %1
  %6 = tail call i64 @strcspn(ptr noundef nonnull %2, ptr noundef nonnull @.str.192)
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
  br label %25, !llvm.loop !167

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
  br i1 %48, label %40, label %49, !llvm.loop !168

49:                                               ; preds = %40, %37
  %50 = phi ptr [ %38, %37 ], [ %44, %40 ]
  store i8 0, ptr %50, align 1, !tbaa !21
  %51 = tail call i64 @strcspn(ptr noundef nonnull %27, ptr noundef nonnull @.str.192)
  %52 = getelementptr inbounds nuw i8, ptr %27, i64 %51
  store ptr %52, ptr %0, align 8, !tbaa !19
  br label %53

53:                                               ; preds = %49, %18
  %54 = phi ptr [ %21, %18 ], [ %38, %49 ]
  ret ptr %54
}

; Function Attrs: nounwind uwtable
define internal void @rt_write(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.30)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %13, label %6

6:                                                ; preds = %3
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %8 = tail call i64 @fwrite(ptr noundef nonnull %1, i64 noundef 1, i64 noundef %7, ptr noundef nonnull %4)
  %9 = icmp eq i64 %8, %7
  %10 = tail call i32 @fclose(ptr noundef nonnull %4)
  %11 = icmp eq i32 %10, 0
  %12 = and i1 %9, %11
  br i1 %12, label %15, label %13

13:                                               ; preds = %3, %6
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %14, i32 noundef %2) #57
  unreachable

15:                                               ; preds = %6
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define internal ptr @rt_read_bytes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [4096 x i8], align 16
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %2
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.26, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %1) #57
  unreachable

8:                                                ; preds = %2
  %9 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 0, ptr %10, align 8, !tbaa !74
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %11, align 8, !tbaa !22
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
  br i1 %18, label %38, label %19, !llvm.loop !169

19:                                               ; preds = %14, %16
  %20 = phi i64 [ %12, %14 ], [ %17, %16 ]
  br label %21

21:                                               ; preds = %19, %31
  %22 = phi i64 [ 0, %19 ], [ %36, %31 ]
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 %22
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = zext i8 %24 to i64
  %26 = load i64, ptr %9, align 8, !tbaa !78
  %27 = load i64, ptr %11, align 8, !tbaa !80
  %28 = icmp eq i64 %26, %27
  br i1 %28, label %29, label %31

29:                                               ; preds = %21
  tail call fastcc void @grow(ptr noundef nonnull %9)
  %30 = load i64, ptr %9, align 8, !tbaa !78
  br label %31

31:                                               ; preds = %21, %29
  %32 = phi i64 [ %30, %29 ], [ %26, %21 ]
  %33 = load ptr, ptr %15, align 8, !tbaa !79
  %34 = add nsw i64 %32, 1
  store i64 %34, ptr %9, align 8, !tbaa !78
  %35 = getelementptr inbounds i64, ptr %33, i64 %32
  store i64 %25, ptr %35, align 8, !tbaa !22
  %36 = add nuw i64 %22, 1
  %37 = icmp eq i64 %36, %20
  br i1 %37, label %16, label %21, !llvm.loop !170

38:                                               ; preds = %16, %8
  %39 = tail call i32 @fclose(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %9
}

; Function Attrs: nounwind uwtable
define internal void @rt_write_bytes(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = load i64, ptr %1, align 8, !tbaa !78
  %5 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %6 = tail call ptr @malloc(i64 noundef %5) #60
  %7 = icmp eq ptr %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %3
  %9 = icmp sgt i64 %4, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !79
  br label %18

13:                                               ; preds = %3
  tail call fastcc void @out_of_memory() #57
  unreachable

14:                                               ; preds = %29, %8
  %15 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.30)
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
  %25 = tail call ptr @rt_join(ptr noundef nonnull @.str.32, ptr noundef %24)
  %26 = tail call ptr @rt_int_text(i64 noundef %19)
  %27 = tail call ptr @rt_join(ptr noundef nonnull @.str.33, ptr noundef %26)
  %28 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %27)
  tail call void @rt_fail(ptr noundef %28, i32 noundef %2) #57
  unreachable

29:                                               ; preds = %18
  %30 = trunc nuw i64 %21 to i8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 %19
  store i8 %30, ptr %31, align 1, !tbaa !21
  %32 = add nuw nsw i64 %19, 1
  %33 = icmp eq i64 %32, %4
  br i1 %33, label %14, label %18, !llvm.loop !171

34:                                               ; preds = %14
  %35 = load i64, ptr %1, align 8, !tbaa !78
  %36 = tail call i64 @fwrite(ptr noundef nonnull %6, i64 noundef 1, i64 noundef %35, ptr noundef nonnull %15)
  %37 = load i64, ptr %1, align 8, !tbaa !78
  %38 = icmp eq i64 %36, %37
  %39 = tail call i32 @fclose(ptr noundef nonnull %15)
  %40 = icmp eq i32 %39, 0
  %41 = select i1 %40, i1 %38, i1 false
  tail call void @free(ptr noundef nonnull %6)
  br i1 %41, label %44, label %42

42:                                               ; preds = %17, %34
  %43 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %43, i32 noundef %2) #57
  unreachable

44:                                               ; preds = %34
  ret void
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_delete_file(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #45
  %7 = tail call i32 @DeleteFileW(ptr noundef %5) #45
  %8 = icmp ne i32 %7, 0
  %9 = zext i1 %8 to i64
  ret i64 %9
}

declare dllimport i32 @DeleteFileW(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal fastcc noundef ptr @wide(ptr noundef %0) unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #45
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_move_file(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %4 = sext i32 %3 to i64
  %5 = shl nsw i64 %4, 1
  %6 = tail call fastcc ptr @rt_alloc(i64 noundef %5, i1 noundef zeroext false)
  %7 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %6, i32 noundef %3) #45
  %8 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %9 = sext i32 %8 to i64
  %10 = shl nsw i64 %9, 1
  %11 = tail call fastcc ptr @rt_alloc(i64 noundef %10, i1 noundef zeroext false)
  %12 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %1, i32 noundef -1, ptr noundef %11, i32 noundef %8) #45
  %13 = tail call i32 @MoveFileExW(ptr noundef %6, ptr noundef %11, i32 noundef 1) #45
  %14 = icmp ne i32 %13, 0
  %15 = zext i1 %14 to i64
  ret i64 %15
}

declare dllimport i32 @MoveFileExW(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_make_folder(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #45
  %7 = tail call i32 @CreateDirectoryW(ptr noundef %5, ptr noundef null) #45
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %13

9:                                                ; preds = %1
  %10 = tail call i32 @GetLastError() #45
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
  store ptr %1, ptr @argument_values, align 8, !tbaa !172
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @rt_test(ptr noundef %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = load ptr, ptr @stack_base, align 8, !tbaa !19
  store ptr %0, ptr @test_name, align 8, !tbaa !19
  %4 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 67108864, ptr noundef nonnull @start_test, ptr noundef %1, i32 noundef 65536, ptr noundef null) #45
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #57
  unreachable

7:                                                ; preds = %2
  %8 = tail call i32 @WaitForSingleObject(ptr noundef nonnull %4, i32 noundef -1) #45
  %9 = tail call i32 @CloseHandle(ptr noundef nonnull %4) #45
  store ptr null, ptr @test_name, align 8, !tbaa !19
  store ptr null, ptr @trying, align 8, !tbaa !14
  store ptr %3, ptr @stack_base, align 8, !tbaa !19
  ret void
}

declare dllimport ptr @CreateThread(ptr noundef, i64 noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal noundef i32 @start_test(ptr noundef readonly captures(none) %0) #26 {
  %2 = alloca i32, align 4
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @GetCurrentThreadStackLimits(ptr noundef nonnull %3, ptr noundef nonnull %4) #45
  %5 = load i64, ptr %4, align 8, !tbaa !22
  %6 = inttoptr i64 %5 to ptr
  store ptr %6, ptr @stack_base, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  store i32 65536, ptr %2, align 4, !tbaa !24
  %7 = call i32 @SetThreadStackGuarantee(ptr noundef nonnull %2) #45
  %8 = load i1, ptr @watch_stack.watching, align 1
  br i1 %8, label %11, label %9

9:                                                ; preds = %1
  %10 = call ptr @AddVectoredExceptionHandler(i32 noundef 1, ptr noundef nonnull @broken_access) #45
  br label %11

11:                                               ; preds = %9, %1
  store i1 true, ptr @watch_stack.watching, align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  br label %12

12:                                               ; preds = %25, %11
  %13 = phi i64 [ 0, %11 ], [ %33, %25 ]
  %14 = phi i64 [ 0, %11 ], [ %36, %25 ]
  %15 = shl nuw nsw i64 %14, 3
  %16 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %13
  %17 = load i16, ptr %16, align 2, !tbaa !26
  %18 = zext i16 %17 to i64
  %19 = icmp samesign ugt i64 %15, %18
  %20 = zext i1 %19 to i64
  %21 = add i64 %13, %20
  %22 = trunc i64 %21 to i8
  %23 = getelementptr inbounds nuw i8, ptr @class_of, i64 %14
  store i8 %22, ptr %23, align 2, !tbaa !21
  %24 = icmp eq i64 %14, 1032
  br i1 %24, label %37, label %25, !llvm.loop !28

25:                                               ; preds = %12
  %26 = or disjoint i64 %14, 1
  %27 = shl nuw nsw i64 %26, 3
  %28 = getelementptr inbounds nuw i16, ptr @class_sizes, i64 %21
  %29 = load i16, ptr %28, align 2, !tbaa !26
  %30 = zext i16 %29 to i64
  %31 = icmp samesign ugt i64 %27, %30
  %32 = zext i1 %31 to i64
  %33 = add i64 %21, %32
  %34 = trunc i64 %33 to i8
  %35 = getelementptr inbounds nuw i8, ptr @class_of, i64 %26
  store i8 %34, ptr %35, align 1, !tbaa !21
  %36 = add nuw nsw i64 %14, 2
  br label %12

37:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void %0() #45
  %38 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %39 = call i64 @fwrite(ptr nonnull @.str.195, i64 8, i64 1, ptr %38)
  %40 = load ptr, ptr @test_name, align 8, !tbaa !19
  %41 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %42 = call i32 @fputs(ptr noundef %40, ptr noundef %41)
  %43 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %44 = call i32 @fputc(i32 10, ptr %43)
  %45 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %46 = call i32 @fflush(ptr noundef %45)
  %47 = load i64, ptr @passed, align 8, !tbaa !22
  %48 = add nsw i64 %47, 1
  store i64 %48, ptr @passed, align 8, !tbaa !22
  call void @ExitThread(i32 noundef 0) #58
  unreachable
}

declare dllimport i32 @WaitForSingleObject(ptr noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i32 @CloseHandle(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i32 0, 2) i32 @rt_tests_end() local_unnamed_addr #6 {
  %1 = alloca [80 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %2 = load i64, ptr @passed, align 8, !tbaa !22
  %3 = load i64, ptr @failed, align 8, !tbaa !22
  %4 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %1, i64 noundef 80, ptr noundef nonnull @.str.34, i64 noundef %2, i64 noundef %3)
  %5 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %6 = call i32 @fputs(ptr noundef nonnull %1, ptr noundef %5)
  %7 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %8 = call i32 @fflush(ptr noundef %7)
  %9 = load i64, ptr @failed, align 8, !tbaa !22
  %10 = icmp ne i64 %9, 0
  %11 = zext i1 %10 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret i32 %11
}

; Function Attrs: nounwind uwtable
define internal i32 @rt_main(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  store i32 %0, ptr %4, align 4, !tbaa !10
  %5 = tail call ptr @GetCommandLineW() #45
  %6 = call ptr @CommandLineToArgvW(ptr noundef %5, ptr noundef nonnull %4) #45
  %7 = load i32, ptr %4, align 4, !tbaa !10
  %8 = sext i32 %7 to i64
  %9 = shl nsw i64 %8, 3
  %10 = call ptr @malloc(i64 noundef %9) #60
  %11 = icmp sgt i32 %7, 0
  br i1 %11, label %17, label %12

12:                                               ; preds = %17, %3
  %13 = phi i32 [ %7, %3 ], [ %28, %17 ]
  %14 = add nsw i32 %13, -1
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %16 = call i32 %2(i32 noundef %14, ptr noundef nonnull %15) #45
  ret i32 %16

17:                                               ; preds = %3, %17
  %18 = phi i64 [ %27, %17 ], [ 0, %3 ]
  %19 = getelementptr inbounds nuw ptr, ptr %6, i64 %18
  %20 = load ptr, ptr %19, align 8, !tbaa !174
  %21 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %20, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #45
  %22 = sext i32 %21 to i64
  %23 = call ptr @malloc(i64 noundef %22) #60
  %24 = getelementptr inbounds nuw ptr, ptr %10, i64 %18
  store ptr %23, ptr %24, align 8, !tbaa !19
  %25 = load ptr, ptr %19, align 8, !tbaa !174
  %26 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef %25, i32 noundef -1, ptr noundef %23, i32 noundef %21, ptr noundef null, ptr noundef null) #45
  %27 = add nuw nsw i64 %18, 1
  %28 = load i32, ptr %4, align 4, !tbaa !10
  %29 = sext i32 %28 to i64
  %30 = icmp slt i64 %27, %29
  br i1 %30, label %17, label %12, !llvm.loop !176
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
  store i64 1, ptr %13, align 8, !tbaa !74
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
  store ptr %18, ptr %21, align 8, !tbaa !77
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
  %34 = load ptr, ptr @argument_values, align 8, !tbaa !172
  %35 = getelementptr inbounds nuw ptr, ptr %34, i64 %33
  %36 = load ptr, ptr %35, align 8, !tbaa !19
  %37 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %36) #45
  %38 = add i64 %37, 1
  %39 = tail call fastcc ptr @rt_alloc(i64 noundef %38, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %39, ptr nonnull readonly align 1 %36, i64 %37, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %37
  store i8 0, ptr %40, align 1, !tbaa !21
  %41 = ptrtoint ptr %39 to i64
  %42 = load i64, ptr %8, align 8, !tbaa !78
  %43 = load i64, ptr %29, align 8, !tbaa !80
  %44 = icmp eq i64 %42, %43
  br i1 %44, label %45, label %47

45:                                               ; preds = %32
  tail call fastcc void @grow(ptr noundef nonnull %8)
  %46 = load i64, ptr %8, align 8, !tbaa !78
  br label %47

47:                                               ; preds = %32, %45
  %48 = phi i64 [ %46, %45 ], [ %42, %32 ]
  %49 = load ptr, ptr %30, align 8, !tbaa !79
  %50 = add nsw i64 %48, 1
  store i64 %50, ptr %8, align 8, !tbaa !78
  %51 = getelementptr inbounds i64, ptr %49, i64 %48
  store i64 %41, ptr %51, align 8, !tbaa !22
  %52 = add nuw nsw i64 %33, 1
  %53 = load i32, ptr @argument_count, align 4, !tbaa !10
  %54 = sext i32 %53 to i64
  %55 = icmp slt i64 %52, %54
  br i1 %55, label %32, label %31, !llvm.loop !177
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
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %9 = tail call i32 @fflush(ptr noundef %8)
  %10 = load i64, ptr %0, align 8, !tbaa !78
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %17

14:                                               ; preds = %40, %3
  %15 = phi ptr [ @.str.9, %3 ], [ %53, %40 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(104) %4, i8 0, i64 104, i1 false)
  store i32 104, ptr %4, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %16 = icmp eq ptr %2, null
  br i1 %16, label %78, label %58

17:                                               ; preds = %12, %40
  %18 = phi i64 [ 0, %12 ], [ %55, %40 ]
  %19 = phi ptr [ @.str.9, %12 ], [ %53, %40 ]
  %20 = load ptr, ptr %13, align 8, !tbaa !79
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %18
  %22 = load i64, ptr %21, align 8, !tbaa !22
  %23 = inttoptr i64 %22 to ptr
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = icmp eq i8 %24, 0
  br i1 %25, label %29, label %26

26:                                               ; preds = %17
  %27 = tail call ptr @strpbrk(ptr noundef nonnull %23, ptr noundef nonnull @.str.196) #45
  %28 = icmp eq ptr %27, null
  br i1 %28, label %40, label %29

29:                                               ; preds = %26, %17
  %30 = tail call ptr @rt_replace(ptr noundef nonnull %23, ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.197)
  %31 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %30) #45
  %32 = add i64 %31, 1
  %33 = add i64 %31, 2
  %34 = tail call fastcc ptr @rt_alloc(i64 noundef %33, i1 noundef zeroext false)
  store i8 34, ptr %34, align 1
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %35, ptr nonnull readonly align 1 %30, i64 %32, i1 false)
  %36 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %34) #45
  %37 = add i64 %36, 2
  %38 = tail call fastcc ptr @rt_alloc(i64 noundef %37, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %38, ptr nonnull readonly align 1 %34, i64 %36, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 %36
  store i16 34, ptr %39, align 1
  br label %40

40:                                               ; preds = %29, %26
  %41 = phi ptr [ %38, %29 ], [ %23, %26 ]
  %42 = icmp eq i64 %18, 0
  %43 = select i1 %42, ptr @.str.9, ptr @.str.18
  %44 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %19) #45
  %45 = select i1 %42, i64 1, i64 2
  %46 = add i64 %44, %45
  %47 = tail call fastcc ptr @rt_alloc(i64 noundef %46, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %47, ptr nonnull readonly align 1 %19, i64 %44, i1 false)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 %44
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %48, ptr noundef nonnull readonly align 1 dereferenceable(1) %43, i64 %45, i1 false)
  %49 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %47) #45
  %50 = tail call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %41) #45
  %51 = add i64 %50, 1
  %52 = add i64 %51, %49
  %53 = tail call fastcc ptr @rt_alloc(i64 noundef %52, i1 noundef zeroext false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %53, ptr nonnull readonly align 1 %47, i64 %49, i1 false)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 %49
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr nonnull readonly align 1 %41, i64 %51, i1 false)
  %55 = add nuw nsw i64 %18, 1
  %56 = load i64, ptr %0, align 8, !tbaa !78
  %57 = icmp slt i64 %55, %56
  br i1 %57, label %17, label %14, !llvm.loop !178

58:                                               ; preds = %14
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) @__const.run_program.shared, i64 24, i1 false)
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 60
  store i32 256, ptr %59, align 4, !tbaa !179
  %60 = load i8, ptr %1, align 1, !tbaa !21
  %61 = icmp eq i8 %60, 0
  %62 = select i1 %61, ptr @.str.198, ptr %1
  %63 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %62, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %64 = sext i32 %63 to i64
  %65 = shl nsw i64 %64, 1
  %66 = tail call fastcc ptr @rt_alloc(i64 noundef %65, i1 noundef zeroext false)
  %67 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %62, i32 noundef -1, ptr noundef %66, i32 noundef %63) #45
  %68 = call ptr @CreateFileW(ptr noundef %66, i32 noundef -2147483648, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 3, i32 noundef 0, ptr noundef null) #45
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 80
  store ptr %68, ptr %69, align 8, !tbaa !181
  %70 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %71 = sext i32 %70 to i64
  %72 = shl nsw i64 %71, 1
  %73 = call fastcc ptr @rt_alloc(i64 noundef %72, i1 noundef zeroext false)
  %74 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %2, i32 noundef -1, ptr noundef %73, i32 noundef %70) #45
  %75 = call ptr @CreateFileW(ptr noundef %73, i32 noundef 1073741824, i32 noundef 1, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0, ptr noundef null) #45
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 96
  store ptr %75, ptr %76, align 8, !tbaa !182
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 88
  store ptr %75, ptr %77, align 8, !tbaa !183
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %78

78:                                               ; preds = %58, %14
  %79 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %15, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %80 = sext i32 %79 to i64
  %81 = shl nsw i64 %80, 1
  %82 = call fastcc ptr @rt_alloc(i64 noundef %81, i1 noundef zeroext false)
  %83 = call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %15, i32 noundef -1, ptr noundef %82, i32 noundef %79) #45
  %84 = call i32 @CreateProcessW(ptr noundef null, ptr noundef %82, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %5) #45
  %85 = icmp eq i32 %84, 0
  br i1 %16, label %93, label %86

86:                                               ; preds = %78
  %87 = getelementptr inbounds nuw i8, ptr %4, i64 80
  %88 = load ptr, ptr %87, align 8, !tbaa !181
  %89 = call i32 @CloseHandle(ptr noundef %88) #45
  %90 = getelementptr inbounds nuw i8, ptr %4, i64 88
  %91 = load ptr, ptr %90, align 8, !tbaa !183
  %92 = call i32 @CloseHandle(ptr noundef %91) #45
  br label %93

93:                                               ; preds = %86, %78
  br i1 %85, label %106, label %94

94:                                               ; preds = %93
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  store i32 1, ptr %7, align 4, !tbaa !24
  %95 = load ptr, ptr %5, align 8, !tbaa !184
  %96 = call i32 @WaitForSingleObject(ptr noundef %95, i32 noundef -1) #45
  %97 = load ptr, ptr %5, align 8, !tbaa !184
  %98 = call i32 @GetExitCodeProcess(ptr noundef %97, ptr noundef nonnull %7) #45
  %99 = load ptr, ptr %5, align 8, !tbaa !184
  %100 = call i32 @CloseHandle(ptr noundef %99) #45
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %102 = load ptr, ptr %101, align 8, !tbaa !186
  %103 = call i32 @CloseHandle(ptr noundef %102) #45
  %104 = load i32, ptr %7, align 4, !tbaa !24
  %105 = zext i32 %104 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %106

106:                                              ; preds = %93, %94
  %107 = phi i64 [ %105, %94 ], [ -1, %93 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  %5 = call i32 @_timespec64_get(ptr noundef nonnull %1, i32 noundef 1) #45
  %6 = load i64, ptr %1, align 8, !tbaa !187
  %7 = shl i64 %6, 30
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !189
  %10 = sext i32 %9 to i64
  %11 = ptrtoint ptr %1 to i64
  %12 = xor i64 %7, %11
  %13 = xor i64 %12, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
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
  tail call void @rt_fail(ptr noundef nonnull @.str.35, i32 noundef %2) #57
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %16 = call i32 @_timespec64_get(ptr noundef nonnull %5, i32 noundef 1) #45
  %17 = load i64, ptr %5, align 8, !tbaa !187
  %18 = shl i64 %17, 30
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load i32, ptr %19, align 8, !tbaa !189
  %21 = sext i32 %20 to i64
  %22 = ptrtoint ptr %5 to i64
  %23 = xor i64 %18, %22
  %24 = xor i64 %23, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %46 = call i32 @_timespec64_get(ptr noundef nonnull %4, i32 noundef 1) #45
  %47 = load i64, ptr %4, align 8, !tbaa !187
  %48 = shl i64 %47, 30
  %49 = load i32, ptr %39, align 8, !tbaa !189
  %50 = sext i32 %49 to i64
  %51 = xor i64 %48, %40
  %52 = xor i64 %51, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
  br i1 %64, label %65, label %42, !llvm.loop !190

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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  call void @GetLocalTime(ptr noundef nonnull %1) #45
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 10
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %5 = load i16, ptr %4, align 2, !tbaa !191
  %6 = load <2 x i16>, ptr %1, align 4, !tbaa !26
  %7 = zext <2 x i16> %6 to <2 x i64>
  %8 = load <2 x i16>, ptr %2, align 2, !tbaa !26
  %9 = zext <2 x i16> %8 to <2 x i64>
  %10 = load <2 x i16>, ptr %3, align 2, !tbaa !26
  %11 = call fastcc ptr @rt_alloc(i64 noundef 88, i1 noundef zeroext true)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 7, ptr %13, align 8, !tbaa !22
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store ptr %12, ptr %14, align 8, !tbaa !77
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store i64 0, ptr %15, align 8, !tbaa !22
  store <2 x i64> %7, ptr %12, align 8, !tbaa !22
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 48
  store <2 x i64> %9, ptr %16, align 8, !tbaa !22
  %17 = getelementptr inbounds nuw i8, ptr %11, i64 64
  %18 = zext <2 x i16> %10 to <2 x i64>
  store <2 x i64> %18, ptr %17, align 8, !tbaa !22
  %19 = zext i16 %5 to i64
  store i64 7, ptr %11, align 8, !tbaa !78
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 80
  store i64 %19, ptr %20, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret ptr %11
}

declare dllimport void @GetLocalTime(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 -11644473600, 1833029933771) i64 @rt_unix_now() local_unnamed_addr #6 {
  %1 = alloca %struct._FILETIME, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #45
  call void @GetSystemTimeAsFileTime(ptr noundef nonnull %1) #45
  %2 = load i64, ptr %1, align 8
  %3 = udiv i64 %2, 10000000
  %4 = add nsw i64 %3, -11644473600
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  ret i64 %4
}

declare dllimport void @GetSystemTimeAsFileTime(ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal range(i64 -4294967, 4294968) i64 @rt_zone_offset(ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #6 {
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  %6 = alloca [128 x i16], align 16
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.36) #45
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %68, label %9

9:                                                ; preds = %3
  %10 = load ptr, ptr @rt_zone_offset.open, align 8, !tbaa !193
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %22

12:                                               ; preds = %9
  %13 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.37, ptr noundef null, i32 noundef 2048) #45
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call void @rt_fail(ptr noundef nonnull @.str.38, i32 noundef %2) #57
  unreachable

16:                                               ; preds = %12
  %17 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.39) #45
  store ptr %17, ptr @rt_zone_offset.set, align 8, !tbaa !193
  %18 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.40) #45
  store ptr %18, ptr @rt_zone_offset.get, align 8, !tbaa !193
  %19 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.41) #45
  store ptr %19, ptr @rt_zone_offset.shut, align 8, !tbaa !193
  %20 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.42) #45
  store ptr %20, ptr @rt_zone_offset.official, align 8, !tbaa !193
  %21 = tail call ptr @GetProcAddress(ptr noundef nonnull %13, ptr noundef nonnull @.str.43) #45
  store ptr %21, ptr @rt_zone_offset.open, align 8, !tbaa !193
  br label %22

22:                                               ; preds = %16, %9
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  store i32 0, ptr %4, align 4, !tbaa !10
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i8 1, ptr %5, align 1, !tbaa !21
  %23 = load i8, ptr %0, align 1, !tbaa !21
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  br label %41

26:                                               ; preds = %22
  %27 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %28 = sext i32 %27 to i64
  %29 = shl nsw i64 %28, 1
  %30 = tail call fastcc ptr @rt_alloc(i64 noundef %29, i1 noundef zeroext false)
  %31 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %0, i32 noundef -1, ptr noundef %30, i32 noundef %27) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %32 = icmp eq ptr %30, null
  br i1 %32, label %41, label %33

33:                                               ; preds = %26
  %34 = load ptr, ptr @rt_zone_offset.official, align 8, !tbaa !193
  %35 = call i32 %34(ptr noundef nonnull %30, i32 noundef -1, ptr noundef nonnull %6, i32 noundef 128, ptr noundef nonnull %5, ptr noundef nonnull %4) #45
  %36 = load i32, ptr %4, align 4, !tbaa !10
  %37 = load i8, ptr %5, align 1
  %38 = icmp slt i32 %36, 1
  %39 = icmp ne i8 %37, 0
  %40 = select i1 %38, i1 %39, i1 false
  br i1 %40, label %41, label %65

41:                                               ; preds = %26, %25, %33
  %42 = phi ptr [ %30, %33 ], [ null, %25 ], [ null, %26 ]
  %43 = load ptr, ptr @rt_zone_offset.open, align 8, !tbaa !193
  %44 = call ptr %43(ptr noundef %42, i32 noundef -1, ptr noundef nonnull @.str.44, i32 noundef 0, ptr noundef nonnull %4) #45
  %45 = icmp ne ptr %44, null
  %46 = load i32, ptr %4, align 4
  %47 = icmp slt i32 %46, 1
  %48 = select i1 %45, i1 %47, i1 false
  br i1 %48, label %49, label %65

49:                                               ; preds = %41
  %50 = load ptr, ptr @rt_zone_offset.set, align 8, !tbaa !193
  %51 = sitofp i64 %1 to double
  %52 = fmul double %51, 1.000000e+03
  call void %50(ptr noundef nonnull %44, double noundef %52, ptr noundef nonnull %4) #45
  %53 = load ptr, ptr @rt_zone_offset.get, align 8, !tbaa !193
  %54 = call i32 %53(ptr noundef nonnull %44, i32 noundef 15, ptr noundef nonnull %4) #45
  %55 = load ptr, ptr @rt_zone_offset.get, align 8, !tbaa !193
  %56 = call i32 %55(ptr noundef nonnull %44, i32 noundef 16, ptr noundef nonnull %4) #45
  %57 = load ptr, ptr @rt_zone_offset.shut, align 8, !tbaa !193
  call void %57(ptr noundef nonnull %44) #45
  %58 = load i32, ptr %4, align 4, !tbaa !10
  %59 = icmp sgt i32 %58, 0
  br i1 %59, label %65, label %60

60:                                               ; preds = %49
  %61 = sext i32 %54 to i64
  %62 = sext i32 %56 to i64
  %63 = add nsw i64 %62, %61
  %64 = sdiv i64 %63, 1000
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %68

65:                                               ; preds = %33, %49, %41
  %66 = call ptr @rt_join(ptr noundef nonnull @.str.45, ptr noundef nonnull %0)
  %67 = call ptr @rt_join(ptr noundef %66, ptr noundef nonnull @.str.46)
  call void @rt_fail(ptr noundef %67, i32 noundef %2) #57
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
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.47, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #57
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @sqrt(double noundef %0) #45, !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sqrt(double noundef) local_unnamed_addr #31

; Function Attrs: nounwind uwtable
define internal noundef double @rt_log(double noundef %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = fcmp ogt double %0, 0.000000e+00
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call ptr @rt_dec_text(double noundef %0)
  %6 = tail call ptr @rt_join(ptr noundef nonnull @.str.48, ptr noundef %5)
  tail call void @rt_fail(ptr noundef %6, i32 noundef %1) #57
  unreachable

7:                                                ; preds = %2
  %8 = tail call double @llvm.log.f64(double %0), !tbaa !10
  ret double %8
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_power(double noundef %0, double noundef %1) local_unnamed_addr #32 {
  %3 = tail call double @pow(double noundef %0, double noundef %1) #45, !tbaa !10
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @pow(double noundef, double noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_exp(double noundef %0) local_unnamed_addr #32 {
  %2 = tail call double @exp(double noundef %0) #45, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @exp(double noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_sin(double noundef %0) local_unnamed_addr #32 {
  %2 = tail call double @sin(double noundef %0) #45, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sin(double noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_cos(double noundef %0) local_unnamed_addr #32 {
  %2 = tail call double @cos(double noundef %0) #45, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @cos(double noundef) local_unnamed_addr #31

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define internal double @rt_tan(double noundef %0) local_unnamed_addr #32 {
  %2 = tail call double @tan(double noundef %0) #45, !tbaa !10
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @tan(double noundef) local_unnamed_addr #31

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
  %17 = tail call double @pow(double noundef 1.000000e+01, double noundef %16) #45, !tbaa !10
  %18 = fdiv double %0, %17
  %19 = tail call double @llvm.round.f64(double %18)
  %20 = fmul double %17, %19
  br label %25

21:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %22 = trunc nuw nsw i64 %1 to i32
  %23 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 400, ptr noundef nonnull @.str.49, i32 noundef %22, double noundef %0)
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.199)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #57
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.199)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #57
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
  %8 = tail call ptr @rt_join(ptr noundef %7, ptr noundef nonnull @.str.199)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #57
  unreachable

9:                                                ; preds = %2
  %10 = fptosi double %3 to i64
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: nounwind uwtable
define internal noundef ptr @rt_environment(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0) #45
  %3 = sext i32 %2 to i64
  %4 = shl nsw i64 %3, 1
  %5 = tail call fastcc ptr @rt_alloc(i64 noundef %4, i1 noundef zeroext false)
  %6 = tail call i32 @MultiByteToWideChar(i32 noundef 65001, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef %5, i32 noundef %2) #45
  %7 = tail call ptr @_wgetenv(ptr noundef %5) #45
  %8 = icmp eq ptr %7, null
  br i1 %8, label %14, label %9

9:                                                ; preds = %1
  %10 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %7, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #45
  %11 = sext i32 %10 to i64
  %12 = tail call fastcc ptr @rt_alloc(i64 noundef %11, i1 noundef zeroext false)
  %13 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %7, i32 noundef -1, ptr noundef %12, i32 noundef %10, ptr noundef null, ptr noundef null) #45
  br label %14

14:                                               ; preds = %1, %9
  %15 = phi ptr [ %12, %9 ], [ @.str.9, %1 ]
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
  %8 = tail call ptr @rt_join(ptr noundef nonnull @.str.50, ptr noundef %7)
  tail call void @rt_fail(ptr noundef %8, i32 noundef %1) #57
  unreachable

9:                                                ; preds = %2
  %10 = fmul double %0, 1.000000e+03
  %11 = fptoui double %10 to i32
  tail call void @Sleep(i32 noundef %11) #45
  ret void
}

declare dllimport void @Sleep(i32 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal ptr @rt_sha256(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = alloca %struct.Sha, align 8
  %3 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 96
  store i64 0, ptr %4, align 8
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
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
  %27 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %28

28:                                               ; preds = %28, %26
  %29 = phi i64 [ 0, %26 ], [ %57, %28 ]
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 %29
  %31 = load i8, ptr %30, align 2, !tbaa !21
  %32 = lshr i8 %31, 4
  %33 = zext nneg i8 %32 to i64
  %34 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %33
  %35 = load i8, ptr %34, align 1, !tbaa !21
  %36 = shl nuw nsw i64 %29, 1
  %37 = getelementptr inbounds nuw i8, ptr %27, i64 %36
  store i8 %35, ptr %37, align 1, !tbaa !21
  %38 = and i8 %31, 15
  %39 = zext nneg i8 %38 to i64
  %40 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %39
  %41 = load i8, ptr %40, align 1, !tbaa !21
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 %41, ptr %42, align 1, !tbaa !21
  %43 = or disjoint i64 %29, 1
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = lshr i8 %45, 4
  %47 = zext nneg i8 %46 to i64
  %48 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %47
  %49 = load i8, ptr %48, align 1, !tbaa !21
  %50 = shl nuw nsw i64 %43, 1
  %51 = getelementptr inbounds nuw i8, ptr %27, i64 %50
  store i8 %49, ptr %51, align 1, !tbaa !21
  %52 = and i8 %45, 15
  %53 = zext nneg i8 %52 to i64
  %54 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %53
  %55 = load i8, ptr %54, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 %55, ptr %56, align 1, !tbaa !21
  %57 = add nuw nsw i64 %29, 2
  %58 = icmp eq i64 %57, 32
  br i1 %58, label %59, label %28, !llvm.loop !198

59:                                               ; preds = %28
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 64
  store i8 0, ptr %60, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_end(ptr noundef nonnull captures(none) %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #33 {
  %3 = alloca [72 x i8], align 16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %5 = load i64, ptr %4, align 8, !tbaa !194
  %6 = shl i64 %5, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) %3, i8 0, i64 72, i1 false)
  store i8 -128, ptr %3, align 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %8 = load i64, ptr %7, align 8, !tbaa !196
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
  store i64 %36, ptr %4, align 8, !tbaa !194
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
  %48 = load i64, ptr %7, align 8, !tbaa !196
  %49 = add i64 %48, %46
  store i64 %49, ptr %7, align 8, !tbaa !196
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %46
  %51 = sub i64 %44, %46
  %52 = icmp eq i64 %49, 64
  br i1 %52, label %53, label %54

53:                                               ; preds = %41
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %40)
  store i64 0, ptr %7, align 8, !tbaa !196
  br label %54

54:                                               ; preds = %53, %41
  %55 = phi i64 [ 0, %53 ], [ %49, %41 ]
  %56 = icmp eq i64 %51, 0
  br i1 %56, label %38, label %41, !llvm.loop !197

57:                                               ; preds = %58
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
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
  br i1 %84, label %57, label %58, !llvm.loop !199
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
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %56 = tail call fastcc ptr @rt_alloc(i64 noundef 65, i1 noundef zeroext false)
  br label %57

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %86, %57 ]
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 %58
  %60 = load i8, ptr %59, align 2, !tbaa !21
  %61 = lshr i8 %60, 4
  %62 = zext nneg i8 %61 to i64
  %63 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %62
  %64 = load i8, ptr %63, align 1, !tbaa !21
  %65 = shl nuw nsw i64 %58, 1
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 %65
  store i8 %64, ptr %66, align 1, !tbaa !21
  %67 = and i8 %60, 15
  %68 = zext nneg i8 %67 to i64
  %69 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !21
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 1
  store i8 %70, ptr %71, align 1, !tbaa !21
  %72 = or disjoint i64 %58, 1
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 %72
  %74 = load i8, ptr %73, align 1, !tbaa !21
  %75 = lshr i8 %74, 4
  %76 = zext nneg i8 %75 to i64
  %77 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %76
  %78 = load i8, ptr %77, align 1, !tbaa !21
  %79 = shl nuw nsw i64 %72, 1
  %80 = getelementptr inbounds nuw i8, ptr %56, i64 %79
  store i8 %78, ptr %80, align 1, !tbaa !21
  %81 = and i8 %74, 15
  %82 = zext nneg i8 %81 to i64
  %83 = getelementptr inbounds nuw i8, ptr @.str.200, i64 %82
  %84 = load i8, ptr %83, align 1, !tbaa !21
  %85 = getelementptr inbounds nuw i8, ptr %80, i64 1
  store i8 %84, ptr %85, align 1, !tbaa !21
  %86 = add nuw nsw i64 %58, 2
  %87 = icmp eq i64 %86, 32
  br i1 %87, label %88, label %57, !llvm.loop !198

88:                                               ; preds = %57
  %89 = getelementptr inbounds nuw i8, ptr %56, i64 64
  store i8 0, ptr %89, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %56
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_secret(i32 noundef %0) local_unnamed_addr #6 {
  %2 = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !193
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %15

5:                                                ; preds = %1
  %6 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.201, ptr noundef null, i32 noundef 2048) #45
  %7 = icmp eq ptr %6, null
  br i1 %7, label %10, label %8

8:                                                ; preds = %5
  %9 = tail call ptr @GetProcAddress(ptr noundef nonnull %6, ptr noundef nonnull @.str.202) #45
  store ptr %9, ptr @secure_bytes.generate, align 8, !tbaa !193
  br label %12

10:                                               ; preds = %5
  %11 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !193
  br label %12

12:                                               ; preds = %10, %8
  %13 = phi ptr [ %11, %10 ], [ %9, %8 ]
  %14 = icmp eq ptr %13, null
  br i1 %14, label %19, label %15

15:                                               ; preds = %12, %1
  %16 = phi ptr [ %13, %12 ], [ %3, %1 ]
  %17 = call i32 %16(ptr noundef null, ptr noundef nonnull %2, i32 noundef 32, i32 noundef 2) #45
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %20, label %19

19:                                               ; preds = %15, %12
  call void @rt_fail(ptr noundef nonnull @.str.203, i32 noundef %0) #57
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
  %44 = getelementptr inbounds nuw i8, ptr @.str.204, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = getelementptr inbounds nuw i8, ptr %23, i64 1
  store i8 %45, ptr %23, align 1, !tbaa !21
  %47 = lshr i32 %41, 12
  %48 = and i32 %47, 63
  %49 = zext nneg i32 %48 to i64
  %50 = getelementptr inbounds nuw i8, ptr @.str.204, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !21
  %52 = getelementptr inbounds nuw i8, ptr %23, i64 2
  store i8 %51, ptr %46, align 1, !tbaa !21
  %53 = lshr i32 %41, 6
  %54 = and i32 %53, 63
  %55 = zext nneg i32 %54 to i64
  %56 = getelementptr inbounds nuw i8, ptr @.str.204, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = getelementptr inbounds nuw i8, ptr %23, i64 3
  store i8 %57, ptr %52, align 1, !tbaa !21
  br i1 %34, label %59, label %66

59:                                               ; preds = %40
  %60 = and i32 %41, 63
  %61 = zext nneg i32 %60 to i64
  %62 = getelementptr inbounds nuw i8, ptr @.str.204, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = getelementptr inbounds nuw i8, ptr %23, i64 4
  store i8 %63, ptr %58, align 1, !tbaa !21
  %65 = add nuw nsw i64 %24, 3
  br label %22

66:                                               ; preds = %40
  store i8 0, ptr %58, align 1, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %21
}

; Function Attrs: nounwind uwtable
define internal ptr @rt_hash_password(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = alloca [22 x i8], align 16
  %4 = alloca [32 x i8], align 16
  %5 = alloca [23 x i8], align 16
  %6 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %7 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !193
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %19

9:                                                ; preds = %2
  %10 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.201, ptr noundef null, i32 noundef 2048) #45
  %11 = icmp eq ptr %10, null
  br i1 %11, label %14, label %12

12:                                               ; preds = %9
  %13 = tail call ptr @GetProcAddress(ptr noundef nonnull %10, ptr noundef nonnull @.str.202) #45
  store ptr %13, ptr @secure_bytes.generate, align 8, !tbaa !193
  br label %16

14:                                               ; preds = %9
  %15 = load ptr, ptr @secure_bytes.generate, align 8, !tbaa !193
  br label %16

16:                                               ; preds = %14, %12
  %17 = phi ptr [ %15, %14 ], [ %13, %12 ]
  %18 = icmp eq ptr %17, null
  br i1 %18, label %23, label %19

19:                                               ; preds = %16, %2
  %20 = phi ptr [ %17, %16 ], [ %7, %2 ]
  %21 = call i32 %20(ptr noundef null, ptr noundef nonnull %3, i32 noundef 22, i32 noundef 2) #45
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %80, label %23

23:                                               ; preds = %19, %16
  call void @rt_fail(ptr noundef nonnull @.str.203, i32 noundef %1) #57
  unreachable

24:                                               ; preds = %80
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 22
  store i8 0, ptr %25, align 2, !tbaa !21
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef nonnull %5, i64 noundef 600000, ptr noundef %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %26 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 64, ptr noundef nonnull @.str.52, i32 noundef 600000, ptr noundef nonnull %5)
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
  %50 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !21
  %52 = getelementptr inbounds nuw i8, ptr %29, i64 1
  store i8 %51, ptr %29, align 1, !tbaa !21
  %53 = lshr i32 %47, 12
  %54 = and i32 %53, 63
  %55 = zext nneg i32 %54 to i64
  %56 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %55
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store i8 %57, ptr %52, align 1, !tbaa !21
  %59 = lshr i32 %47, 6
  %60 = and i32 %59, 63
  %61 = zext nneg i32 %60 to i64
  %62 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %61
  %63 = load i8, ptr %62, align 1, !tbaa !21
  %64 = getelementptr inbounds nuw i8, ptr %29, i64 3
  store i8 %63, ptr %58, align 1, !tbaa !21
  br i1 %40, label %65, label %72

65:                                               ; preds = %46
  %66 = and i32 %47, 63
  %67 = zext nneg i32 %66 to i64
  %68 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %67
  %69 = load i8, ptr %68, align 1, !tbaa !21
  %70 = getelementptr inbounds nuw i8, ptr %29, i64 4
  store i8 %69, ptr %64, align 1, !tbaa !21
  %71 = add nuw nsw i64 %30, 3
  br label %28

72:                                               ; preds = %46
  store i8 61, ptr %64, align 1, !tbaa !21
  %73 = getelementptr inbounds nuw i8, ptr %29, i64 4
  store i8 0, ptr %73, align 1, !tbaa !21
  %74 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %6) #45
  %75 = call i64 @strlen(ptr noundef nonnull readonly dereferenceable(1) %27) #45
  %76 = add i64 %75, 1
  %77 = add i64 %76, %74
  %78 = call fastcc ptr @rt_alloc(i64 noundef %77, i1 noundef zeroext false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %78, ptr nonnull readonly align 16 %6, i64 %74, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 %74
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %79, ptr nonnull readonly align 1 %27, i64 %76, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret ptr %78

80:                                               ; preds = %19, %80
  %81 = phi i64 [ %97, %80 ], [ 0, %19 ]
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 %81
  %83 = load i8, ptr %82, align 2, !tbaa !21
  %84 = urem i8 %83, 62
  %85 = zext nneg i8 %84 to i64
  %86 = getelementptr inbounds nuw i8, ptr @.str.51, i64 %85
  %87 = load i8, ptr %86, align 1, !tbaa !21
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 %81
  store i8 %87, ptr %88, align 2, !tbaa !21
  %89 = or disjoint i64 %81, 1
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 %89
  %91 = load i8, ptr %90, align 1, !tbaa !21
  %92 = urem i8 %91, 62
  %93 = zext nneg i8 %92 to i64
  %94 = getelementptr inbounds nuw i8, ptr @.str.51, i64 %93
  %95 = load i8, ptr %94, align 1, !tbaa !21
  %96 = getelementptr inbounds nuw i8, ptr %5, i64 %89
  store i8 %95, ptr %96, align 1, !tbaa !21
  %97 = add nuw nsw i64 %81, 2
  %98 = icmp eq i64 %97, 22
  br i1 %98, label %24, label %80, !llvm.loop !200
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @pbkdf2(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef range(i64 1, 100000001) %2, ptr noundef nonnull captures(none) %3) unnamed_addr #34 {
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(112) %5, i64 112, i1 false), !tbaa.struct !201
  %13 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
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
  %50 = phi ptr [ @.str.206, %42 ], [ %57, %61 ]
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call fastcc void @sha_end(ptr noundef %7, ptr noundef %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %3, ptr noundef nonnull align 16 dereferenceable(32) %8, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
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
  br i1 %170, label %171, label %150, !llvm.loop !202

171:                                              ; preds = %150
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  %172 = add nuw nsw i64 %109, 1
  %173 = icmp eq i64 %172, %2
  br i1 %173, label %107, label %108, !llvm.loop !203
}

; Function Attrs: nounwind uwtable
define internal range(i64 0, 2) i64 @rt_check_password(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #6 {
  %3 = alloca ptr, align 8
  %4 = alloca [32 x i8], align 16
  %5 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(15) @.str.53, i64 noundef 14) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %102

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 14
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %9 = call i64 @strtoll(ptr noundef nonnull %8, ptr noundef nonnull %3, i32 noundef 10)
  %10 = load ptr, ptr %3, align 8, !tbaa !19
  %11 = icmp eq ptr %10, %8
  br i1 %11, label %100, label %12

12:                                               ; preds = %7
  %13 = load i8, ptr %10, align 1, !tbaa !21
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %25, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %25
  store i8 0, ptr %28, align 1, !tbaa !21
  call fastcc void @pbkdf2(ptr noundef %0, ptr noundef %27, i64 noundef %9, ptr noundef %4)
  %29 = tail call fastcc ptr @rt_alloc(i64 noundef 45, i1 noundef zeroext false)
  br label %30

30:                                               ; preds = %67, %22
  %31 = phi ptr [ %29, %22 ], [ %72, %67 ]
  %32 = phi i64 [ 0, %22 ], [ %73, %67 ]
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 %32
  %34 = load i8, ptr %33, align 1, !tbaa !21
  %35 = zext i8 %34 to i32
  %36 = shl nuw nsw i32 %35, 16
  %37 = getelementptr inbounds nuw i8, ptr %33, i64 1
  %38 = load i8, ptr %37, align 1, !tbaa !21
  %39 = zext i8 %38 to i32
  %40 = shl nuw nsw i32 %39, 8
  %41 = or disjoint i32 %40, %36
  %42 = icmp samesign ult i64 %32, 30
  br i1 %42, label %43, label %48

43:                                               ; preds = %30
  %44 = getelementptr inbounds nuw i8, ptr %33, i64 2
  %45 = load i8, ptr %44, align 1, !tbaa !21
  %46 = zext i8 %45 to i32
  %47 = or disjoint i32 %41, %46
  br label %48

48:                                               ; preds = %43, %30
  %49 = phi i32 [ %47, %43 ], [ %41, %30 ]
  %50 = lshr i32 %49, 18
  %51 = zext nneg i32 %50 to i64
  %52 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %51
  %53 = load i8, ptr %52, align 1, !tbaa !21
  %54 = getelementptr inbounds nuw i8, ptr %31, i64 1
  store i8 %53, ptr %31, align 1, !tbaa !21
  %55 = lshr i32 %49, 12
  %56 = and i32 %55, 63
  %57 = zext nneg i32 %56 to i64
  %58 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !21
  %60 = getelementptr inbounds nuw i8, ptr %31, i64 2
  store i8 %59, ptr %54, align 1, !tbaa !21
  %61 = lshr i32 %49, 6
  %62 = and i32 %61, 63
  %63 = zext nneg i32 %62 to i64
  %64 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !21
  %66 = getelementptr inbounds nuw i8, ptr %31, i64 3
  store i8 %65, ptr %60, align 1, !tbaa !21
  br i1 %42, label %67, label %74

67:                                               ; preds = %48
  %68 = and i32 %49, 63
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i8, ptr @.str.205, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !21
  %72 = getelementptr inbounds nuw i8, ptr %31, i64 4
  store i8 %71, ptr %66, align 1, !tbaa !21
  %73 = add nuw nsw i64 %32, 3
  br label %30

74:                                               ; preds = %48
  store i8 61, ptr %66, align 1, !tbaa !21
  %75 = getelementptr inbounds nuw i8, ptr %31, i64 4
  store i8 0, ptr %75, align 1, !tbaa !21
  %76 = getelementptr inbounds nuw i8, ptr %20, i64 1
  %77 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #45
  %78 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %29) #45
  %79 = icmp eq i64 %77, %78
  br i1 %79, label %80, label %98

80:                                               ; preds = %74
  %81 = load i8, ptr %29, align 1, !tbaa !21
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
  %91 = load i8, ptr %90, align 1, !tbaa !21
  %92 = xor i8 %91, %87
  %93 = or i8 %92, %89
  %94 = add i64 %88, 1
  %95 = getelementptr inbounds nuw i8, ptr %29, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !21
  %97 = icmp eq i8 %96, 0
  br i1 %97, label %83, label %86, !llvm.loop !204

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
define internal void @rt_models(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #35 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %4 = add i64 %3, 1
  %5 = tail call ptr @malloc(i64 noundef %4) #60
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  tail call fastcc void @out_of_memory() #57
  unreachable

8:                                                ; preds = %2
  %9 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %0) #45
  store ptr %1, ptr @set_default, align 8, !tbaa !193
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
  %19 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 10) #45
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
  %28 = tail call ptr @realloc(ptr noundef %14, i64 noundef %27) #61
  store ptr %28, ptr @shapes, align 8, !tbaa !205
  %29 = udiv i64 %22, 3
  %30 = mul i64 %29, 24
  %31 = add i64 %30, 24
  %32 = tail call ptr @malloc(i64 noundef %31) #60
  %33 = icmp ne ptr %28, null
  %34 = icmp ne ptr %32, null
  %35 = and i1 %33, %34
  br i1 %35, label %42, label %41

36:                                               ; preds = %20
  %37 = icmp eq i8 %23, 9
  %38 = zext i1 %37 to i64
  %39 = add nuw nsw i64 %22, %38
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 1
  br label %20, !llvm.loop !207

41:                                               ; preds = %25
  tail call fastcc void @out_of_memory() #57
  unreachable

42:                                               ; preds = %25
  %43 = add nsw i64 %13, 1
  store i64 %43, ptr @shape_count, align 8, !tbaa !22
  %44 = getelementptr inbounds %struct.Shape, ptr %28, i64 %13
  store ptr %15, ptr %44, align 8, !tbaa !19
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  store i64 %29, ptr %45, align 8, !tbaa !22
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 16
  store ptr %32, ptr %46, align 8, !tbaa !208
  %47 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %15, i32 noundef 9) #45
  br label %48

48:                                               ; preds = %54, %42
  %49 = phi ptr [ %47, %42 ], [ %66, %54 ]
  %50 = phi i64 [ 0, %42 ], [ %67, %54 ]
  %51 = icmp eq i64 %50, %29
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %19, i64 1
  br label %12, !llvm.loop !210

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %49, align 1, !tbaa !21
  %56 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %50
  store ptr %55, ptr %56, align 8, !tbaa !211
  %57 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %55, i32 noundef 9) #45
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %57, align 1, !tbaa !21
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  store ptr %58, ptr %59, align 8, !tbaa !213
  %60 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %58, i32 noundef 9) #45
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %60, align 1, !tbaa !21
  %62 = load i8, ptr %61, align 1, !tbaa !21
  %63 = icmp eq i8 %62, 49
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %65 = zext i1 %63 to i8
  store i8 %65, ptr %64, align 8, !tbaa !214
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2
  %67 = add nuw nsw i64 %50, 1
  br label %48, !llvm.loop !215

68:                                               ; preds = %12
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_to_json(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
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
  %10 = load ptr, ptr %0, align 8, !tbaa !216
  tail call void @free(ptr noundef %10)
  tail call void @rt_fail(ptr noundef nonnull @.str.207, i32 noundef %4) #57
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
  %20 = load i64, ptr %14, align 8, !tbaa !78
  %21 = icmp slt i64 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = icmp eq i64 %20, 0
  %24 = select i1 %23, ptr @.str.209, ptr @.str.181
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %24)
  br label %165

25:                                               ; preds = %18
  %26 = icmp eq i64 %19, 0
  %27 = select i1 %26, ptr @.str.180, ptr @.str.208
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %27, i64 noundef 1)
  %28 = load ptr, ptr %15, align 8, !tbaa !79
  %29 = getelementptr inbounds nuw i64, ptr %28, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !22
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %30, ptr noundef nonnull %16, i32 noundef %17, i32 noundef %4)
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !218

32:                                               ; preds = %11
  %33 = inttoptr i64 %1 to ptr
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %37 = add nsw i32 %3, 1
  br label %38

38:                                               ; preds = %58, %32
  %39 = phi i64 [ -1, %32 ], [ %42, %58 ]
  %40 = phi ptr [ @.str.182, %32 ], [ @.str.208, %58 ]
  %41 = add nsw i64 %39, 1
  %42 = tail call i64 @rt_map_next(ptr noundef %33, i64 noundef %41)
  %43 = icmp sgt i64 %42, -1
  br i1 %43, label %48, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %33, align 8, !tbaa !112
  %46 = icmp eq i64 %45, 0
  %47 = select i1 %46, ptr @.str.210, ptr @.str.184
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %47)
  br label %165

48:                                               ; preds = %38
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %40, i64 noundef 1)
  %49 = load i64, ptr %34, align 8, !tbaa !106
  %50 = icmp eq i64 %49, 0
  %51 = load ptr, ptr %35, align 8, !tbaa !115
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %42
  %53 = load i64, ptr %52, align 8, !tbaa !118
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
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.135, i64 noundef 1)
  %60 = load ptr, ptr %35, align 8, !tbaa !115
  %61 = getelementptr inbounds nuw %struct.Entry, ptr %60, i64 %42
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !127
  %64 = tail call fastcc ptr @after_type(ptr noundef nonnull %36)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %63, ptr noundef nonnull %65, i32 noundef %37, i32 noundef %4)
  br label %38, !llvm.loop !219

66:                                               ; preds = %11
  %67 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.211)
  br i1 %67, label %68, label %70

68:                                               ; preds = %66
  %69 = inttoptr i64 %1 to ptr
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %69)
  br label %165

70:                                               ; preds = %66
  %71 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.212)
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
  store i8 %79, ptr %81, align 1, !tbaa !21
  %82 = udiv i64 %76, 10
  %83 = icmp ult i64 %76, 10
  br i1 %83, label %84, label %74, !llvm.loop !51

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
  br i1 %98, label %99, label %90, !llvm.loop !220

99:                                               ; preds = %90, %87
  %100 = phi i64 [ %88, %87 ], [ %96, %90 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %100)
  br label %165

101:                                              ; preds = %70
  %102 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.213)
  br i1 %102, label %103, label %107

103:                                              ; preds = %101
  %104 = and i64 %1, 1
  %105 = icmp eq i64 %104, 0
  %106 = select i1 %105, ptr @.str.186, ptr @.str.185
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %106)
  br label %165

107:                                              ; preds = %101
  %108 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.214)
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
  %115 = phi ptr [ %7, %113 ], [ @.str.215, %109 ]
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %115)
  br label %165

116:                                              ; preds = %107
  %117 = icmp eq i64 %1, 0
  br i1 %117, label %138, label %118

118:                                              ; preds = %116
  %119 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %2, ptr noundef nonnull @.str.216)
  br i1 %119, label %120, label %139

120:                                              ; preds = %118
  %121 = inttoptr i64 %1 to ptr
  %122 = tail call fastcc ptr @time_text(ptr noundef nonnull %121)
  %123 = getelementptr inbounds nuw i8, ptr %121, i64 24
  %124 = load i64, ptr %123, align 8, !tbaa !22
  %125 = icmp eq i64 %124, 0
  br i1 %125, label %126, label %136

126:                                              ; preds = %120
  %127 = getelementptr inbounds nuw i8, ptr %121, i64 32
  %128 = load i64, ptr %127, align 8, !tbaa !22
  %129 = icmp eq i64 %128, 0
  br i1 %129, label %130, label %136

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %121, i64 40
  %132 = load i64, ptr %131, align 8, !tbaa !22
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
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull @.str.215)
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
  %147 = load i64, ptr %141, align 8, !tbaa !221
  %148 = icmp slt i64 %146, %147
  br i1 %148, label %152, label %149

149:                                              ; preds = %145
  %150 = icmp eq i64 %147, 0
  %151 = select i1 %150, ptr @.str.210, ptr @.str.184
  tail call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %151)
  br label %165

152:                                              ; preds = %145
  %153 = icmp eq i64 %146, 0
  %154 = select i1 %153, ptr @.str.182, ptr @.str.208
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %154, i64 noundef 1)
  %155 = load ptr, ptr %142, align 8, !tbaa !223
  %156 = getelementptr inbounds nuw %struct.Field, ptr %155, i64 %146
  %157 = load ptr, ptr %156, align 8, !tbaa !211
  tail call fastcc void @put_json_text(ptr noundef %0, ptr noundef %157)
  tail call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull @.str.135, i64 noundef 1)
  %158 = getelementptr inbounds nuw i64, ptr %143, i64 %146
  %159 = load i64, ptr %158, align 8, !tbaa !22
  %160 = load ptr, ptr %142, align 8, !tbaa !223
  %161 = getelementptr inbounds nuw %struct.Field, ptr %160, i64 %146
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 8
  %163 = load ptr, ptr %162, align 8, !tbaa !213
  tail call fastcc void @put_json(ptr noundef %0, i64 noundef %159, ptr noundef %163, i32 noundef %144, i32 noundef %4)
  %164 = add nuw nsw i64 %146, 1
  br label %145, !llvm.loop !224

165:                                              ; preds = %44, %99, %114, %138, %149, %136, %103, %68, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @take_text(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #35 {
  %2 = load ptr, ptr %0, align 8, !tbaa !216
  %3 = icmp eq ptr %2, null
  %4 = select i1 %3, ptr @.str.9, ptr %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !225
  %7 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef %6)
  %8 = load ptr, ptr %0, align 8, !tbaa !216
  tail call void @free(ptr noundef %8)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  ret ptr %7
}

; Function Attrs: minsize nounwind uwtable
define internal i64 @rt_from_json(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.Reader, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  store ptr %0, ptr %4, align 8, !tbaa !226
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %0, ptr %5, align 8, !tbaa !228
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr @.str.9, ptr %6, align 8, !tbaa !229
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i32 %2, ptr %7, align 8, !tbaa !230
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 28
  store i32 0, ptr %8, align 4, !tbaa !231
  %9 = call fastcc i64 @json_value(ptr noundef %4, ptr noundef %1)
  %10 = call fastcc i8 @json_next(ptr noundef %4)
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %3
  call fastcc void @json_broken(ptr noundef %4) #57
  unreachable

13:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret i64 %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %1) unnamed_addr #35 {
  %3 = alloca ptr, align 8
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %2
  tail call fastcc void @json_broken(ptr noundef %0) #57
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
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.223) #57
  unreachable

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %14 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.212)
  br i1 %14, label %21, label %15

15:                                               ; preds = %12
  %16 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.214)
  br i1 %16, label %21, label %17

17:                                               ; preds = %15
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %13, ptr noundef nonnull @.str.213)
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
  %27 = load i32, ptr %26, align 4, !tbaa !231
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %26, align 4, !tbaa !231
  br label %32

29:                                               ; preds = %21, %29
  %30 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %13)
  tail call void @rt_list_add(ptr noundef %23, i64 noundef %30)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %31, label %29, label %32, !llvm.loop !232

32:                                               ; preds = %29, %25
  %33 = ptrtoint ptr %23 to i64
  br label %265

34:                                               ; preds = %7
  %35 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 123)
  br i1 %35, label %37, label %36

36:                                               ; preds = %34
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.224) #57
  unreachable

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 1
  %39 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %38, ptr noundef nonnull @.str.211)
  %40 = zext i1 %39 to i64
  %41 = tail call ptr @rt_map(i64 noundef %40, i64 noundef 1)
  %42 = tail call fastcc ptr @after_type(ptr noundef nonnull %38)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 2
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !229
  tail call fastcc void @json_enter(ptr noundef %0)
  %46 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %46, label %49, label %47

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 48
  br label %53

49:                                               ; preds = %37
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %51 = load i32, ptr %50, align 4, !tbaa !231
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %50, align 4, !tbaa !231
  br label %87

53:                                               ; preds = %47, %79
  %54 = tail call fastcc i8 @json_next(ptr noundef %0)
  %55 = tail call fastcc ptr @json_text(ptr noundef %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  store ptr @.str.9, ptr %3, align 8, !tbaa !19
  store ptr %55, ptr %44, align 8, !tbaa !229
  %56 = tail call ptr @_errno() #45
  store i32 0, ptr %56, align 4, !tbaa !10
  %57 = load i64, ptr %48, align 8, !tbaa !106
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %75

59:                                               ; preds = %53
  %60 = call i64 @strtoll(ptr noundef %55, ptr noundef nonnull %3, i32 noundef 10)
  %61 = load i64, ptr %48, align 8, !tbaa !106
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
  %71 = tail call ptr @_errno() #45
  %72 = load i32, ptr %71, align 4, !tbaa !10
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %75, label %74

74:                                               ; preds = %70, %66, %63
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.225) #57
  unreachable

75:                                               ; preds = %53, %70, %59
  %76 = phi i64 [ %60, %59 ], [ %60, %70 ], [ 0, %53 ]
  %77 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %77, label %79, label %78

78:                                               ; preds = %75
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

79:                                               ; preds = %75
  %80 = load i64, ptr %48, align 8, !tbaa !106
  %81 = icmp eq i64 %80, 0
  %82 = ptrtoint ptr %55 to i64
  %83 = select i1 %81, i64 %76, i64 %82
  %84 = tail call fastcc i64 @json_value(ptr noundef %0, ptr noundef nonnull %43)
  %85 = tail call ptr @rt_map_place(ptr noundef nonnull %41, i64 noundef %83)
  store i64 %84, ptr %85, align 8, !tbaa !22
  store ptr %45, ptr %44, align 8, !tbaa !229
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %86 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %86, label %53, label %87, !llvm.loop !233

87:                                               ; preds = %79, %49
  %88 = ptrtoint ptr %41 to i64
  br label %265

89:                                               ; preds = %7
  %90 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.211)
  br i1 %90, label %91, label %97

91:                                               ; preds = %89
  %92 = icmp eq i8 %4, 34
  br i1 %92, label %94, label %93

93:                                               ; preds = %91
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.226) #57
  unreachable

94:                                               ; preds = %91
  %95 = tail call fastcc ptr @json_text(ptr noundef %0)
  %96 = ptrtoint ptr %95 to i64
  br label %265

97:                                               ; preds = %89
  %98 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.213)
  br i1 %98, label %99, label %104

99:                                               ; preds = %97
  %100 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.185)
  br i1 %100, label %265, label %101

101:                                              ; preds = %99
  %102 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.186)
  br i1 %102, label %265, label %103

103:                                              ; preds = %101
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.227) #57
  unreachable

104:                                              ; preds = %97
  %105 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.212)
  br i1 %105, label %108, label %106

106:                                              ; preds = %104
  %107 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.214)
  br i1 %107, label %108, label %131

108:                                              ; preds = %106, %104
  %109 = icmp ne i8 %4, 45
  %110 = add i8 %4, -58
  %111 = icmp ult i8 %110, -10
  %112 = and i1 %109, %111
  br i1 %112, label %113, label %115

113:                                              ; preds = %108
  %114 = select i1 %105, ptr @.str.228, ptr @.str.229
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %114) #57
  unreachable

115:                                              ; preds = %108
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %117 = load ptr, ptr %116, align 8, !tbaa !228
  %118 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  %119 = tail call ptr @_errno() #45
  store i32 0, ptr %119, align 4, !tbaa !10
  br i1 %105, label %120, label %128

120:                                              ; preds = %115
  %121 = tail call i64 @strtoll(ptr noundef captures(none) %117, ptr noundef null, i32 noundef 10)
  br i1 %118, label %122, label %126

122:                                              ; preds = %120
  %123 = tail call ptr @_errno() #45
  %124 = load i32, ptr %123, align 4, !tbaa !10
  %125 = icmp eq i32 %124, 0
  br i1 %125, label %265, label %126

126:                                              ; preds = %122, %120
  %127 = phi ptr [ @.str.230, %122 ], [ @.str.228, %120 ]
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull %127) #57
  unreachable

128:                                              ; preds = %115
  %129 = tail call double @strtod(ptr noundef captures(none) %117, ptr noundef null) #45
  %130 = bitcast double %129 to i64
  br label %265

131:                                              ; preds = %106
  %132 = tail call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @.str.221)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 %132
  %134 = load i8, ptr %133, align 1, !tbaa !21
  %135 = icmp eq i8 %134, 63
  br i1 %135, label %136, label %138

136:                                              ; preds = %131
  %137 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.215)
  br i1 %137, label %265, label %138

138:                                              ; preds = %136, %131
  %139 = tail call fastcc zeroext i1 @is_type(ptr noundef nonnull %1, ptr noundef nonnull @.str.216)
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
  %150 = load i8, ptr %149, align 1, !tbaa !21
  %151 = icmp eq i8 %150, 45
  br i1 %151, label %152, label %156

152:                                              ; preds = %148
  %153 = getelementptr inbounds nuw i8, ptr %145, i64 7
  %154 = load i8, ptr %153, align 1, !tbaa !21
  %155 = icmp eq i8 %154, 45
  br i1 %155, label %157, label %156

156:                                              ; preds = %152, %148, %144
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.231) #57
  unreachable

157:                                              ; preds = %152
  %158 = tail call fastcc ptr @text_time(ptr noundef nonnull %145)
  %159 = ptrtoint ptr %158 to i64
  br label %265

160:                                              ; preds = %138
  %161 = tail call fastcc ptr @find_shape(ptr noundef nonnull %1)
  %162 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 123)
  br i1 %162, label %166, label %163

163:                                              ; preds = %160
  %164 = load ptr, ptr %161, align 8, !tbaa !234
  %165 = tail call ptr @rt_join(ptr noundef nonnull @.str.238, ptr noundef %164)
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef %165) #57
  unreachable

166:                                              ; preds = %160
  %167 = getelementptr inbounds nuw i8, ptr %161, i64 8
  %168 = load i64, ptr %167, align 8, !tbaa !221
  %169 = icmp eq i64 %168, 0
  %170 = shl i64 %168, 3
  %171 = select i1 %169, i64 8, i64 %170
  %172 = tail call fastcc ptr @rt_alloc(i64 noundef %171, i1 noundef zeroext true)
  %173 = load i64, ptr %167, align 8, !tbaa !221
  %174 = add i64 %173, 1
  %175 = tail call fastcc ptr @rt_alloc(i64 noundef %174, i1 noundef zeroext false)
  %176 = load i64, ptr %167, align 8, !tbaa !221
  %177 = add i64 %176, 1
  tail call void @llvm.memset.p0.i64(ptr align 1 %175, i8 0, i64 %177, i1 false)
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %179 = load ptr, ptr %178, align 8, !tbaa !229
  tail call fastcc void @json_enter(ptr noundef nonnull %0)
  %180 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %180, label %183, label %181

181:                                              ; preds = %166
  %182 = getelementptr inbounds nuw i8, ptr %161, i64 16
  br label %187

183:                                              ; preds = %166
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %185 = load i32, ptr %184, align 4, !tbaa !231
  %186 = add nsw i32 %185, -1
  store i32 %186, ptr %184, align 4, !tbaa !231
  br label %222

187:                                              ; preds = %181, %220
  %188 = tail call fastcc i8 @json_next(ptr noundef nonnull %0)
  %189 = tail call fastcc ptr @json_text(ptr noundef nonnull %0)
  %190 = tail call fastcc zeroext i1 @json_accept(ptr noundef nonnull %0, i8 noundef 58)
  br i1 %190, label %191, label %194

191:                                              ; preds = %187
  %192 = load i64, ptr %167, align 8, !tbaa !221
  %193 = tail call i64 @llvm.smax.i64(i64 %192, i64 0)
  br label %195

194:                                              ; preds = %187
  tail call fastcc void @json_broken(ptr noundef nonnull %0) #57
  unreachable

195:                                              ; preds = %191, %204
  %196 = phi i64 [ %205, %204 ], [ 0, %191 ]
  %197 = icmp eq i64 %196, %193
  br i1 %197, label %206, label %198

198:                                              ; preds = %195
  %199 = load ptr, ptr %182, align 8, !tbaa !223
  %200 = getelementptr inbounds nuw %struct.Field, ptr %199, i64 %196
  %201 = load ptr, ptr %200, align 8, !tbaa !211
  %202 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %201, ptr noundef nonnull dereferenceable(1) %189) #45
  %203 = icmp eq i32 %202, 0
  br i1 %203, label %206, label %204

204:                                              ; preds = %198
  %205 = add nuw i64 %196, 1
  br label %195, !llvm.loop !235

206:                                              ; preds = %198, %195
  %207 = phi i64 [ %196, %198 ], [ %193, %195 ]
  %208 = icmp eq i64 %207, %192
  br i1 %208, label %209, label %210

209:                                              ; preds = %206
  tail call fastcc void @json_skip(ptr noundef nonnull %0)
  br label %220

210:                                              ; preds = %206
  %211 = tail call fastcc zeroext i1 @json_word(ptr noundef nonnull %0, ptr noundef nonnull @.str.215)
  br i1 %211, label %220, label %212

212:                                              ; preds = %210
  store ptr %189, ptr %178, align 8, !tbaa !229
  %213 = load ptr, ptr %182, align 8, !tbaa !223
  %214 = getelementptr inbounds nuw %struct.Field, ptr %213, i64 %207
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 8
  %216 = load ptr, ptr %215, align 8, !tbaa !213
  %217 = tail call fastcc i64 @json_value(ptr noundef nonnull %0, ptr noundef %216)
  %218 = getelementptr inbounds nuw i64, ptr %172, i64 %207
  store i64 %217, ptr %218, align 8, !tbaa !22
  %219 = getelementptr inbounds nuw i8, ptr %175, i64 %207
  store i8 1, ptr %219, align 1, !tbaa !32
  br label %220

220:                                              ; preds = %212, %210, %209
  store ptr %179, ptr %178, align 8, !tbaa !229
  %221 = tail call fastcc zeroext i1 @json_more(ptr noundef nonnull %0, i8 noundef 125)
  br i1 %221, label %187, label %222, !llvm.loop !236

222:                                              ; preds = %220, %183
  %223 = getelementptr inbounds nuw i8, ptr %161, i64 16
  %224 = ptrtoint ptr %161 to i64
  br label %225

225:                                              ; preds = %257, %222
  %226 = phi i64 [ 0, %222 ], [ %258, %257 ]
  %227 = load i64, ptr %167, align 8, !tbaa !221
  %228 = icmp slt i64 %226, %227
  br i1 %228, label %237, label %229

229:                                              ; preds = %225
  %230 = load ptr, ptr @set_default, align 8, !tbaa !193
  %231 = load ptr, ptr @shapes, align 8, !tbaa !205
  %232 = ptrtoint ptr %231 to i64
  %233 = sub i64 %224, %232
  %234 = sdiv exact i64 %233, 24
  %235 = tail call ptr %230(i64 noundef %234, i64 noundef -1, ptr noundef %172) #45
  %236 = icmp eq ptr %235, null
  br i1 %236, label %263, label %259

237:                                              ; preds = %225
  %238 = getelementptr inbounds nuw i8, ptr %175, i64 %226
  %239 = load i8, ptr %238, align 1, !tbaa !32, !range !237, !noundef !238
  %240 = trunc nuw i8 %239 to i1
  br i1 %240, label %257, label %241

241:                                              ; preds = %237
  %242 = load ptr, ptr %223, align 8, !tbaa !223
  %243 = getelementptr inbounds nuw %struct.Field, ptr %242, i64 %226
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 16
  %245 = load i8, ptr %244, align 8, !tbaa !214, !range !237, !noundef !238
  %246 = trunc nuw i8 %245 to i1
  br i1 %246, label %249, label %247

247:                                              ; preds = %241
  %248 = load ptr, ptr %243, align 8, !tbaa !211
  store ptr %248, ptr %178, align 8, !tbaa !229
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull @.str.239) #57
  unreachable

249:                                              ; preds = %241
  %250 = load ptr, ptr @set_default, align 8, !tbaa !193
  %251 = load ptr, ptr @shapes, align 8, !tbaa !205
  %252 = ptrtoint ptr %251 to i64
  %253 = sub i64 %224, %252
  %254 = sdiv exact i64 %253, 24
  %255 = getelementptr inbounds nuw i64, ptr %172, i64 %226
  %256 = tail call ptr %250(i64 noundef %254, i64 noundef %226, ptr noundef %255) #45
  br label %257

257:                                              ; preds = %249, %237
  %258 = add nuw nsw i64 %226, 1
  br label %225, !llvm.loop !239

259:                                              ; preds = %229
  %260 = load i8, ptr %235, align 1, !tbaa !21
  %261 = icmp eq i8 %260, 0
  br i1 %261, label %263, label %262

262:                                              ; preds = %259
  tail call fastcc void @json_problem(ptr noundef nonnull %0, ptr noundef nonnull %235) #57
  unreachable

263:                                              ; preds = %229, %259
  %264 = ptrtoint ptr %172 to i64
  br label %265

265:                                              ; preds = %136, %128, %122, %101, %99, %263, %157, %94, %87, %32
  %266 = phi i64 [ %33, %32 ], [ %88, %87 ], [ %96, %94 ], [ %264, %263 ], [ 1, %99 ], [ 0, %101 ], [ %121, %122 ], [ %159, %157 ], [ %130, %128 ], [ 0, %136 ]
  ret i64 %266
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc range(i8 14, 9) i8 @json_next(ptr noundef nonnull captures(none) %0) unnamed_addr #36 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !228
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
  store ptr %8, ptr %2, align 8, !tbaa !228
  br label %4, !llvm.loop !240

9:                                                ; preds = %4
  ret i8 %6
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_broken(ptr noundef nonnull captures(none) initializes((16, 24)) %0) unnamed_addr #37 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store ptr @.str.9, ptr %2, align 8, !tbaa !229
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !228
  %5 = load i8, ptr %4, align 1, !tbaa !21
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.240) #57
  unreachable

8:                                                ; preds = %1
  %9 = tail call fastcc ptr @copy_part(ptr noundef nonnull %4, i64 noundef 1)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.241, ptr noundef %9)
  %11 = tail call ptr @rt_join(ptr noundef %10, ptr noundef nonnull @.str.9)
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef %11) #57
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca [96 x i8], align 16
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca %struct.Buffer, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %struct.Buffer, align 8
  %9 = alloca %struct.Buffer, align 8
  %10 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(12) @.str.54, i64 noundef 11) #45
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %3
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(14) @.str.55, i64 noundef 13) #45
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %231

15:                                               ; preds = %12, %3
  %16 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !193
  %17 = icmp eq ptr %16, null
  br i1 %17, label %19, label %18

18:                                               ; preds = %34, %15
  br label %87

19:                                               ; preds = %15
  %20 = tail call ptr @LoadLibraryW(ptr noundef nonnull @.str.250) #45
  br label %21

21:                                               ; preds = %28, %19
  %22 = phi i32 [ 18, %19 ], [ %32, %28 ]
  %23 = phi ptr [ %20, %19 ], [ %31, %28 ]
  %24 = icmp eq ptr %23, null
  %25 = icmp samesign ugt i32 %22, 11
  %26 = select i1 %24, i1 %25, i1 false
  br i1 %26, label %28, label %27

27:                                               ; preds = %21
  br i1 %24, label %33, label %34

28:                                               ; preds = %21
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.251, i32 noundef %22)
  %30 = call fastcc ptr @wide(ptr noundef nonnull %4)
  %31 = call ptr @LoadLibraryExW(ptr noundef %30, ptr noundef null, i32 noundef 8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  %32 = add nsw i32 %22, -1
  br label %21, !llvm.loop !241

33:                                               ; preds = %27
  call void @rt_fail(ptr noundef nonnull @.str.252, i32 noundef %2) #57
  unreachable

34:                                               ; preds = %27
  %35 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.253) #45
  store ptr %35, ptr @pg_PQconnectdb, align 8, !tbaa !193
  %36 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.254) #45
  store ptr %36, ptr @pg_PQstatus, align 8, !tbaa !193
  %37 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.255) #45
  store ptr %37, ptr @pg_PQerrorMessage, align 8, !tbaa !193
  %38 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.256) #45
  store ptr %38, ptr @pg_PQexecParams, align 8, !tbaa !193
  %39 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.257) #45
  store ptr %39, ptr @pg_PQresultStatus, align 8, !tbaa !193
  %40 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.258) #45
  store ptr %40, ptr @pg_PQntuples, align 8, !tbaa !193
  %41 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.259) #45
  store ptr %41, ptr @pg_PQgetvalue, align 8, !tbaa !193
  %42 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.260) #45
  store ptr %42, ptr @pg_PQgetisnull, align 8, !tbaa !193
  %43 = insertelement <8 x ptr> poison, ptr %35, i64 0
  %44 = insertelement <8 x ptr> %43, ptr %36, i64 1
  %45 = insertelement <8 x ptr> %44, ptr %37, i64 2
  %46 = insertelement <8 x ptr> %45, ptr %38, i64 3
  %47 = insertelement <8 x ptr> %46, ptr %39, i64 4
  %48 = insertelement <8 x ptr> %47, ptr %40, i64 5
  %49 = insertelement <8 x ptr> %48, ptr %41, i64 6
  %50 = insertelement <8 x ptr> %49, ptr %42, i64 7
  %51 = icmp ne <8 x ptr> %50, zeroinitializer
  %52 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.261) #45
  store ptr %52, ptr @pg_PQcmdTuples, align 8, !tbaa !193
  %53 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.262) #45
  store ptr %53, ptr @pg_PQresultErrorField, align 8, !tbaa !193
  %54 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.263) #45
  store ptr %54, ptr @pg_PQclear, align 8, !tbaa !193
  %55 = call ptr @GetProcAddress(ptr noundef nonnull %23, ptr noundef nonnull @.str.264) #45
  store ptr %55, ptr @pg_PQfinish, align 8, !tbaa !193
  %56 = insertelement <4 x ptr> poison, ptr %52, i64 0
  %57 = insertelement <4 x ptr> %56, ptr %53, i64 1
  %58 = insertelement <4 x ptr> %57, ptr %54, i64 2
  %59 = insertelement <4 x ptr> %58, ptr %55, i64 3
  %60 = icmp ne <4 x ptr> %59, zeroinitializer
  %61 = shufflevector <4 x i1> %60, <4 x i1> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>
  %62 = and <8 x i1> %51, %61
  %63 = shufflevector <8 x i1> %62, <8 x i1> %51, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 12, i32 13, i32 14, i32 15>
  %64 = bitcast <8 x i1> %63 to i8
  %65 = icmp eq i8 %64, -1
  br i1 %65, label %18, label %66

66:                                               ; preds = %34
  store ptr null, ptr @pg_PQconnectdb, align 8, !tbaa !193
  call void @rt_fail(ptr noundef nonnull @.str.265, i32 noundef %2) #57
  unreachable

67:                                               ; preds = %80, %87
  %68 = phi ptr [ %88, %87 ], [ %69, %80 ]
  %69 = load ptr, ptr %68, align 8, !tbaa !242
  %70 = icmp eq ptr %69, null
  br i1 %70, label %90, label %71

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %69, i64 48
  %73 = load ptr, ptr %72, align 8, !tbaa !244
  %74 = icmp eq ptr %73, null
  br i1 %74, label %80, label %75

75:                                               ; preds = %71
  %76 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %77 = load ptr, ptr %76, align 8, !tbaa !247
  %78 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %77, ptr noundef nonnull dereferenceable(1) %0) #45
  %79 = icmp eq i32 %78, 0
  br i1 %79, label %81, label %80

80:                                               ; preds = %75, %71
  br label %67, !llvm.loop !248

81:                                               ; preds = %75
  %82 = getelementptr inbounds nuw i8, ptr %69, i64 24
  %83 = load ptr, ptr %82, align 8, !tbaa !249
  %84 = load ptr, ptr %83, align 8, !tbaa !234
  %85 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %84, ptr noundef nonnull dereferenceable(1) %1) #45
  %86 = icmp eq i32 %85, 0
  br i1 %86, label %405, label %87, !llvm.loop !248

87:                                               ; preds = %18, %81
  %88 = phi ptr [ @tables, %18 ], [ %69, %81 ]
  %89 = phi ptr [ null, %18 ], [ %73, %81 ]
  br label %67

90:                                               ; preds = %67
  %91 = call fastcc ptr @find_shape(ptr noundef %1)
  %92 = call dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #62
  %93 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %94 = add i64 %93, 1
  %95 = call ptr @malloc(i64 noundef %94) #60
  %96 = icmp ne ptr %92, null
  %97 = icmp ne ptr %95, null
  %98 = and i1 %96, %97
  br i1 %98, label %100, label %99

99:                                               ; preds = %90
  call fastcc void @out_of_memory() #57
  unreachable

100:                                              ; preds = %90
  %101 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %95, ptr noundef nonnull dereferenceable(1) %0) #45
  %102 = load ptr, ptr @tables, align 8, !tbaa !242
  store ptr %102, ptr %92, align 8, !tbaa !242
  %103 = getelementptr inbounds nuw i8, ptr %92, i64 8
  store ptr %95, ptr %103, align 8, !tbaa !19
  %104 = getelementptr inbounds nuw i8, ptr %92, i64 24
  store ptr %91, ptr %104, align 8, !tbaa !205
  %105 = getelementptr inbounds nuw i8, ptr %92, i64 32
  %106 = getelementptr inbounds nuw i8, ptr %92, i64 40
  %107 = getelementptr inbounds nuw i8, ptr %92, i64 48
  store ptr %89, ptr %107, align 8, !tbaa !250
  %108 = icmp eq ptr %89, null
  br i1 %108, label %109, label %134

109:                                              ; preds = %100
  %110 = load ptr, ptr @pg_PQconnectdb, align 8, !tbaa !193
  %111 = call ptr %110(ptr noundef nonnull %0) #45
  %112 = icmp eq ptr %111, null
  br i1 %112, label %123, label %113

113:                                              ; preds = %109
  %114 = load ptr, ptr @pg_PQstatus, align 8, !tbaa !193
  %115 = call i32 %114(ptr noundef nonnull %111) #45
  %116 = icmp eq i32 %115, 0
  br i1 %116, label %129, label %117

117:                                              ; preds = %113
  %118 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !193
  %119 = call ptr %118(ptr noundef nonnull %111) #45
  %120 = call ptr @rt_copy(ptr noundef %119)
  %121 = call ptr @rt_trim(ptr noundef %120)
  %122 = load ptr, ptr @pg_PQfinish, align 8, !tbaa !193
  call void %122(ptr noundef nonnull %111) #45
  br label %123

123:                                              ; preds = %117, %109
  %124 = phi ptr [ %121, %117 ], [ @.str.242, %109 ]
  %125 = call fastcc ptr @without_password(ptr noundef nonnull %0)
  %126 = call ptr @rt_join(ptr noundef nonnull @.str.243, ptr noundef %125)
  %127 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %124)
  %128 = call ptr @rt_join(ptr noundef %126, ptr noundef %127)
  call void @rt_fail(ptr noundef %128, i32 noundef %2) #57
  unreachable

129:                                              ; preds = %113
  %130 = call dereferenceable_or_null(16) ptr @calloc(i64 noundef 1, i64 noundef 16) #62
  %131 = icmp eq ptr %130, null
  br i1 %131, label %132, label %133

132:                                              ; preds = %129
  call fastcc void @out_of_memory() #57
  unreachable

133:                                              ; preds = %129
  store ptr %111, ptr %130, align 8, !tbaa !251
  store ptr %130, ptr %107, align 8, !tbaa !244
  call fastcc void @pg_do(ptr noundef nonnull %92, ptr noundef nonnull @.str.244, i32 noundef %2)
  br label %134

134:                                              ; preds = %133, %100
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.58)
  %135 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %135)
  %136 = getelementptr inbounds nuw i8, ptr %91, i64 8
  %137 = getelementptr inbounds nuw i8, ptr %91, i64 16
  br label %138

138:                                              ; preds = %180, %134
  %139 = phi i64 [ 0, %134 ], [ %183, %180 ]
  %140 = load i64, ptr %136, align 8, !tbaa !221
  %141 = icmp slt i64 %139, %140
  br i1 %141, label %148, label %142

142:                                              ; preds = %138
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.63)
  %143 = load ptr, ptr %6, align 8, !tbaa !216
  store ptr %143, ptr %106, align 8, !tbaa !253
  %144 = call fastcc ptr @take_text(ptr noundef %5)
  call fastcc void @pg_do(ptr noundef nonnull %92, ptr noundef %144, i32 noundef %2)
  %145 = call fastcc ptr @pg_values(i32 noundef 1)
  store ptr %1, ptr %145, align 8, !tbaa !19
  %146 = call fastcc ptr @pg_run(ptr noundef nonnull %92, ptr noundef nonnull @.str.249, ptr noundef nonnull %145, i32 noundef 1, ptr noundef nonnull @.str.65, i1 noundef zeroext false, i32 noundef %2)
  %147 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %184

148:                                              ; preds = %138
  %149 = load ptr, ptr %137, align 8, !tbaa !223
  %150 = getelementptr inbounds nuw %struct.Field, ptr %149, i64 %139
  %151 = load ptr, ptr %150, align 8, !tbaa !211
  %152 = call fastcc ptr @quoted(ptr noundef %151)
  %153 = load ptr, ptr %137, align 8, !tbaa !223
  %154 = getelementptr inbounds nuw %struct.Field, ptr %153, i64 %139
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 8
  %156 = load ptr, ptr %155, align 8, !tbaa !213
  %157 = load ptr, ptr %154, align 8, !tbaa !211
  %158 = load i8, ptr %157, align 1
  %159 = icmp eq i8 %158, 105
  br i1 %159, label %160, label %169

160:                                              ; preds = %148
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 1
  %162 = load i8, ptr %161, align 1
  %163 = icmp eq i8 %162, 100
  br i1 %163, label %164, label %169

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr %157, i64 2
  %166 = load i8, ptr %165, align 1
  %167 = icmp eq i8 %166, 0
  br i1 %167, label %168, label %169

168:                                              ; preds = %164
  store i64 %139, ptr %105, align 8, !tbaa !254
  br label %169

169:                                              ; preds = %168, %164, %160, %148
  %170 = phi i1 [ false, %164 ], [ true, %168 ], [ false, %148 ], [ false, %160 ]
  %171 = icmp eq i64 %139, 0
  %172 = select i1 %171, ptr @.str.61, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %172)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %152)
  br i1 %170, label %180, label %173

173:                                              ; preds = %169
  %174 = call fastcc zeroext i1 @is_type(ptr noundef %156, ptr noundef nonnull @.str.211)
  br i1 %174, label %180, label %175

175:                                              ; preds = %173
  %176 = call fastcc zeroext i1 @is_type(ptr noundef %156, ptr noundef nonnull @.str.216)
  br i1 %176, label %180, label %177

177:                                              ; preds = %175
  %178 = call fastcc zeroext i1 @is_type(ptr noundef %156, ptr noundef nonnull @.str.214)
  %179 = select i1 %178, ptr @.str.247, ptr @.str.248
  br label %180

180:                                              ; preds = %177, %175, %173, %169
  %181 = phi ptr [ @.str.245, %169 ], [ %179, %177 ], [ @.str.246, %175 ], [ @.str.246, %173 ]
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %181)
  %182 = select i1 %171, ptr @.str.9, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %182)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %152)
  %183 = add nuw nsw i64 %139, 1
  br label %138, !llvm.loop !255

184:                                              ; preds = %191, %142
  %185 = phi i32 [ 0, %142 ], [ %196, %191 ]
  %186 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !193
  %187 = call i32 %186(ptr noundef %146) #45
  %188 = icmp slt i32 %185, %187
  br i1 %188, label %191, label %189

189:                                              ; preds = %184
  %190 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  call void %190(ptr noundef %146) #45
  br label %197

191:                                              ; preds = %184
  %192 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !193
  %193 = call ptr %192(ptr noundef %146, i32 noundef %185, i32 noundef 0) #45
  %194 = call ptr @rt_copy(ptr noundef %193)
  %195 = ptrtoint ptr %194 to i64
  call void @rt_list_add(ptr noundef %147, i64 noundef %195)
  %196 = add nuw nsw i32 %185, 1
  br label %184, !llvm.loop !256

197:                                              ; preds = %229, %189
  %198 = phi i64 [ 0, %189 ], [ %230, %229 ]
  %199 = load i64, ptr %136, align 8, !tbaa !221
  %200 = icmp slt i64 %198, %199
  br i1 %200, label %202, label %201

201:                                              ; preds = %197
  store ptr %92, ptr @tables, align 8, !tbaa !242
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %405

202:                                              ; preds = %197
  %203 = load ptr, ptr %137, align 8, !tbaa !223
  %204 = getelementptr inbounds nuw %struct.Field, ptr %203, i64 %198
  %205 = load ptr, ptr %204, align 8, !tbaa !211
  %206 = ptrtoint ptr %205 to i64
  %207 = call i64 @rt_list_find(ptr noundef %147, i64 noundef %206, i64 noundef 2)
  %208 = icmp sgt i64 %207, -1
  br i1 %208, label %229, label %209

209:                                              ; preds = %202
  %210 = getelementptr inbounds nuw i8, ptr %204, i64 8
  %211 = load ptr, ptr %210, align 8, !tbaa !213
  %212 = call fastcc ptr @quoted(ptr noundef %1)
  %213 = call ptr @rt_join(ptr noundef nonnull @.str.66, ptr noundef %212)
  %214 = load ptr, ptr %137, align 8, !tbaa !223
  %215 = getelementptr inbounds nuw %struct.Field, ptr %214, i64 %198
  %216 = load ptr, ptr %215, align 8, !tbaa !211
  %217 = call fastcc ptr @quoted(ptr noundef %216)
  %218 = call ptr @rt_join(ptr noundef nonnull @.str.67, ptr noundef %217)
  %219 = call ptr @rt_join(ptr noundef %213, ptr noundef %218)
  %220 = call fastcc zeroext i1 @is_type(ptr noundef %211, ptr noundef nonnull @.str.211)
  br i1 %220, label %226, label %221

221:                                              ; preds = %209
  %222 = call fastcc zeroext i1 @is_type(ptr noundef %211, ptr noundef nonnull @.str.216)
  br i1 %222, label %226, label %223

223:                                              ; preds = %221
  %224 = call fastcc zeroext i1 @is_type(ptr noundef %211, ptr noundef nonnull @.str.214)
  %225 = select i1 %224, ptr @.str.247, ptr @.str.248
  br label %226

226:                                              ; preds = %223, %221, %209
  %227 = phi ptr [ %225, %223 ], [ @.str.246, %221 ], [ @.str.246, %209 ]
  %228 = call ptr @rt_join(ptr noundef %219, ptr noundef nonnull %227)
  call fastcc void @pg_do(ptr noundef nonnull %92, ptr noundef %228, i32 noundef %2)
  br label %229

229:                                              ; preds = %226, %202
  %230 = add nuw nsw i64 %198, 1
  br label %197, !llvm.loop !257

231:                                              ; preds = %12
  %232 = load ptr, ptr @sql_errmsg, align 8, !tbaa !193
  %233 = icmp eq ptr %232, null
  br i1 %233, label %234, label %256

234:                                              ; preds = %231
  %235 = tail call ptr @LoadLibraryExW(ptr noundef nonnull @.str.268, ptr noundef null, i32 noundef 2048) #45
  %236 = icmp eq ptr %235, null
  br i1 %236, label %237, label %238

237:                                              ; preds = %234
  tail call void @rt_fail(ptr noundef nonnull @.str.269, i32 noundef %2) #57
  unreachable

238:                                              ; preds = %234
  %239 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.270) #45
  store ptr %239, ptr @sql_open_v2, align 8, !tbaa !193
  %240 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.271) #45
  store ptr %240, ptr @sql_exec, align 8, !tbaa !193
  %241 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.272) #45
  store ptr %241, ptr @sql_prepare_v2, align 8, !tbaa !193
  %242 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.273) #45
  store ptr %242, ptr @sql_bind_int64, align 8, !tbaa !193
  %243 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.274) #45
  store ptr %243, ptr @sql_bind_double, align 8, !tbaa !193
  %244 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.275) #45
  store ptr %244, ptr @sql_bind_text, align 8, !tbaa !193
  %245 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.276) #45
  store ptr %245, ptr @sql_bind_parameter_count, align 8, !tbaa !193
  %246 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.277) #45
  store ptr %246, ptr @sql_step, align 8, !tbaa !193
  %247 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.278) #45
  store ptr %247, ptr @sql_finalize, align 8, !tbaa !193
  %248 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.279) #45
  store ptr %248, ptr @sql_changes, align 8, !tbaa !193
  %249 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.280) #45
  store ptr %249, ptr @sql_busy_timeout, align 8, !tbaa !193
  %250 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.281) #45
  store ptr %250, ptr @sql_column_type, align 8, !tbaa !193
  %251 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.282) #45
  store ptr %251, ptr @sql_column_int64, align 8, !tbaa !193
  %252 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.283) #45
  store ptr %252, ptr @sql_column_double, align 8, !tbaa !193
  %253 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.284) #45
  store ptr %253, ptr @sql_column_text, align 8, !tbaa !193
  %254 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.285) #45
  store ptr %254, ptr @sql_last_insert_rowid, align 8, !tbaa !193
  %255 = tail call ptr @GetProcAddress(ptr noundef nonnull %235, ptr noundef nonnull @.str.286) #45
  store ptr %255, ptr @sql_errmsg, align 8, !tbaa !193
  br label %256

256:                                              ; preds = %231, %238
  %257 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(9) @.str.56) #45
  %258 = freeze i32 %257
  %259 = icmp eq i32 %258, 0
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  store ptr null, ptr %7, align 8, !tbaa !193
  br i1 %259, label %282, label %260

260:                                              ; preds = %256, %272
  %261 = phi ptr [ %274, %272 ], [ null, %256 ]
  %262 = phi ptr [ %265, %272 ], [ @tables, %256 ]
  br label %263

263:                                              ; preds = %260, %267
  %264 = phi ptr [ %265, %267 ], [ %262, %260 ]
  %265 = load ptr, ptr %264, align 8, !tbaa !242
  %266 = icmp eq ptr %265, null
  br i1 %266, label %280, label %267

267:                                              ; preds = %263
  %268 = getelementptr inbounds nuw i8, ptr %265, i64 8
  %269 = load ptr, ptr %268, align 8, !tbaa !247
  %270 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %269, ptr noundef nonnull dereferenceable(1) %0) #45
  %271 = icmp eq i32 %270, 0
  br i1 %271, label %272, label %263, !llvm.loop !258

272:                                              ; preds = %267
  %273 = getelementptr inbounds nuw i8, ptr %265, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !259
  store ptr %274, ptr %7, align 8, !tbaa !193
  %275 = getelementptr inbounds nuw i8, ptr %265, i64 24
  %276 = load ptr, ptr %275, align 8, !tbaa !249
  %277 = load ptr, ptr %276, align 8, !tbaa !234
  %278 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %277, ptr noundef nonnull dereferenceable(1) %1) #45
  %279 = icmp eq i32 %278, 0
  br i1 %279, label %403, label %260, !llvm.loop !258

280:                                              ; preds = %263
  %281 = icmp eq ptr %261, null
  br i1 %281, label %282, label %298

282:                                              ; preds = %256, %280
  %283 = load ptr, ptr @sql_open_v2, align 8, !tbaa !193
  %284 = call i32 %283(ptr noundef nonnull %0, ptr noundef nonnull %7, i32 noundef 6, ptr noundef null) #45
  %285 = icmp eq i32 %284, 0
  br i1 %285, label %294, label %286

286:                                              ; preds = %282
  %287 = call ptr @rt_join(ptr noundef nonnull @.str.57, ptr noundef nonnull %0)
  %288 = load ptr, ptr @sql_errmsg, align 8, !tbaa !193
  %289 = load ptr, ptr %7, align 8, !tbaa !193
  %290 = call ptr %288(ptr noundef %289) #45
  %291 = call ptr @rt_copy(ptr noundef %290)
  %292 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %291)
  %293 = call ptr @rt_join(ptr noundef %287, ptr noundef %292)
  call void @rt_fail(ptr noundef %293, i32 noundef %2) #57
  unreachable

294:                                              ; preds = %282
  %295 = load ptr, ptr @sql_busy_timeout, align 8, !tbaa !193
  %296 = load ptr, ptr %7, align 8, !tbaa !193
  %297 = call i32 %295(ptr noundef %296, i32 noundef 5000) #45
  br label %298

298:                                              ; preds = %294, %280
  %299 = call fastcc ptr @find_shape(ptr noundef %1)
  %300 = call dereferenceable_or_null(56) ptr @calloc(i64 noundef 1, i64 noundef 56) #62
  %301 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #45
  %302 = add i64 %301, 1
  %303 = call ptr @malloc(i64 noundef %302) #60
  %304 = icmp ne ptr %300, null
  %305 = icmp ne ptr %303, null
  %306 = and i1 %304, %305
  br i1 %306, label %308, label %307

307:                                              ; preds = %298
  call fastcc void @out_of_memory() #57
  unreachable

308:                                              ; preds = %298
  %309 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %303, ptr noundef nonnull dereferenceable(1) %0) #45
  %310 = load ptr, ptr @tables, align 8, !tbaa !242
  %311 = load ptr, ptr %7, align 8, !tbaa !193
  store ptr %310, ptr %300, align 8, !tbaa !242
  %312 = getelementptr inbounds nuw i8, ptr %300, i64 8
  store ptr %303, ptr %312, align 8, !tbaa !19
  %313 = getelementptr inbounds nuw i8, ptr %300, i64 16
  store ptr %311, ptr %313, align 8, !tbaa !193
  %314 = getelementptr inbounds nuw i8, ptr %300, i64 24
  store ptr %299, ptr %314, align 8, !tbaa !205
  %315 = getelementptr inbounds nuw i8, ptr %300, i64 32
  %316 = getelementptr inbounds nuw i8, ptr %300, i64 40
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.58)
  %317 = call fastcc ptr @quoted(ptr noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %317)
  %318 = getelementptr inbounds nuw i8, ptr %299, i64 8
  %319 = getelementptr inbounds nuw i8, ptr %299, i64 16
  br label %320

320:                                              ; preds = %362, %308
  %321 = phi i64 [ 0, %308 ], [ %365, %362 ]
  %322 = load i64, ptr %318, align 8, !tbaa !221
  %323 = icmp slt i64 %321, %322
  br i1 %323, label %333, label %324

324:                                              ; preds = %320
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.63)
  %325 = load ptr, ptr %9, align 8, !tbaa !216
  store ptr %325, ptr %316, align 8, !tbaa !253
  %326 = load ptr, ptr %7, align 8, !tbaa !193
  %327 = call fastcc ptr @take_text(ptr noundef %8)
  call fastcc void @run_sql(ptr noundef %326, ptr noundef %327, i32 noundef %2)
  %328 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %329 = call fastcc ptr @quoted(ptr noundef %1)
  %330 = call ptr @rt_join(ptr noundef nonnull @.str.64, ptr noundef %329)
  %331 = call ptr @rt_join(ptr noundef %330, ptr noundef nonnull @.str.63)
  %332 = call fastcc ptr @prepare(ptr noundef nonnull %300, ptr noundef %331, ptr noundef nonnull @.str.65, i32 noundef %2)
  br label %366

333:                                              ; preds = %320
  %334 = load ptr, ptr %319, align 8, !tbaa !223
  %335 = getelementptr inbounds nuw %struct.Field, ptr %334, i64 %321
  %336 = load ptr, ptr %335, align 8, !tbaa !211
  %337 = call fastcc ptr @quoted(ptr noundef %336)
  %338 = load ptr, ptr %319, align 8, !tbaa !223
  %339 = getelementptr inbounds nuw %struct.Field, ptr %338, i64 %321
  %340 = load ptr, ptr %339, align 8, !tbaa !211
  %341 = load i8, ptr %340, align 1
  %342 = icmp eq i8 %341, 105
  br i1 %342, label %343, label %352

343:                                              ; preds = %333
  %344 = getelementptr inbounds nuw i8, ptr %340, i64 1
  %345 = load i8, ptr %344, align 1
  %346 = icmp eq i8 %345, 100
  br i1 %346, label %347, label %352

347:                                              ; preds = %343
  %348 = getelementptr inbounds nuw i8, ptr %340, i64 2
  %349 = load i8, ptr %348, align 1
  %350 = icmp eq i8 %349, 0
  br i1 %350, label %351, label %352

351:                                              ; preds = %347
  store i64 %321, ptr %315, align 8, !tbaa !254
  br label %352

352:                                              ; preds = %343, %333, %351, %347
  %353 = phi i1 [ false, %347 ], [ true, %351 ], [ false, %333 ], [ false, %343 ]
  %354 = icmp eq i64 %321, 0
  %355 = select i1 %354, ptr @.str.61, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %355)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %337)
  br i1 %353, label %362, label %356

356:                                              ; preds = %352
  %357 = load ptr, ptr %319, align 8, !tbaa !223
  %358 = getelementptr inbounds nuw %struct.Field, ptr %357, i64 %321
  %359 = getelementptr inbounds nuw i8, ptr %358, i64 8
  %360 = load ptr, ptr %359, align 8, !tbaa !213
  %361 = call fastcc ptr @column_type(ptr noundef %360)
  br label %362

362:                                              ; preds = %352, %356
  %363 = phi ptr [ %361, %356 ], [ @.str.62, %352 ]
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %363)
  %364 = select i1 %354, ptr @.str.9, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull %364)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %337)
  %365 = add nuw nsw i64 %321, 1
  br label %320, !llvm.loop !260

366:                                              ; preds = %368, %324
  %367 = call fastcc zeroext i1 @step(ptr noundef nonnull %300, ptr noundef %332, i32 noundef %2)
  br i1 %367, label %368, label %373

368:                                              ; preds = %366
  %369 = load ptr, ptr @sql_column_text, align 8, !tbaa !193
  %370 = call ptr %369(ptr noundef %332, i32 noundef 1) #45
  %371 = call ptr @rt_copy(ptr noundef %370)
  %372 = ptrtoint ptr %371 to i64
  call void @rt_list_add(ptr noundef %328, i64 noundef %372)
  br label %366, !llvm.loop !261

373:                                              ; preds = %366, %401
  %374 = phi i64 [ %402, %401 ], [ 0, %366 ]
  %375 = load i64, ptr %318, align 8, !tbaa !221
  %376 = icmp slt i64 %374, %375
  br i1 %376, label %378, label %377

377:                                              ; preds = %373
  store ptr %300, ptr @tables, align 8, !tbaa !242
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  br label %403

378:                                              ; preds = %373
  %379 = load ptr, ptr %319, align 8, !tbaa !223
  %380 = getelementptr inbounds nuw %struct.Field, ptr %379, i64 %374
  %381 = load ptr, ptr %380, align 8, !tbaa !211
  %382 = ptrtoint ptr %381 to i64
  %383 = call i64 @rt_list_find(ptr noundef %328, i64 noundef %382, i64 noundef 2)
  %384 = icmp sgt i64 %383, -1
  br i1 %384, label %401, label %385

385:                                              ; preds = %378
  %386 = call fastcc ptr @quoted(ptr noundef %1)
  %387 = call ptr @rt_join(ptr noundef nonnull @.str.66, ptr noundef %386)
  %388 = call ptr @rt_join(ptr noundef %387, ptr noundef nonnull @.str.67)
  %389 = load ptr, ptr %7, align 8, !tbaa !193
  %390 = load ptr, ptr %319, align 8, !tbaa !223
  %391 = getelementptr inbounds nuw %struct.Field, ptr %390, i64 %374
  %392 = load ptr, ptr %391, align 8, !tbaa !211
  %393 = call fastcc ptr @quoted(ptr noundef %392)
  %394 = call ptr @rt_join(ptr noundef %388, ptr noundef %393)
  %395 = load ptr, ptr %319, align 8, !tbaa !223
  %396 = getelementptr inbounds nuw %struct.Field, ptr %395, i64 %374
  %397 = getelementptr inbounds nuw i8, ptr %396, i64 8
  %398 = load ptr, ptr %397, align 8, !tbaa !213
  %399 = call fastcc ptr @column_type(ptr noundef %398)
  %400 = call ptr @rt_join(ptr noundef %394, ptr noundef nonnull %399)
  call fastcc void @run_sql(ptr noundef %389, ptr noundef %400, i32 noundef %2)
  br label %401

401:                                              ; preds = %378, %385
  %402 = add nuw nsw i64 %374, 1
  br label %373, !llvm.loop !262

403:                                              ; preds = %272, %377
  %404 = phi ptr [ %300, %377 ], [ %265, %272 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %405

405:                                              ; preds = %81, %201, %403
  %406 = phi ptr [ %404, %403 ], [ %92, %201 ], [ %69, %81 ]
  ret ptr %406
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @find_shape(ptr noundef readonly captures(none) %0) unnamed_addr #38 {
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
  %10 = load ptr, ptr %9, align 8, !tbaa !234
  %11 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef %10)
  %12 = add nuw i64 %6, 1
  br i1 %11, label %13, label %5, !llvm.loop !263

13:                                               ; preds = %5, %8
  %14 = phi ptr [ %9, %8 ], [ null, %5 ]
  ret ptr %14
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #39

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @put_text(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  tail call fastcc void @put(ptr noundef %0, ptr noundef nonnull %1, i64 noundef %3)
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @quoted(ptr noundef readonly captures(none) %0) unnamed_addr #35 {
  %2 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef %0)
  %3 = tail call ptr @rt_join(ptr noundef %2, ptr noundef nonnull @.str.2)
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc nonnull ptr @column_type(ptr noundef readonly captures(none) %0) unnamed_addr #40 {
  %2 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.211)
  br i1 %2, label %8, label %3

3:                                                ; preds = %1
  %4 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.216)
  br i1 %4, label %8, label %5

5:                                                ; preds = %3
  %6 = tail call fastcc zeroext i1 @is_type(ptr noundef %0, ptr noundef nonnull @.str.214)
  %7 = select i1 %6, ptr @.str.287, ptr @.str.288
  br label %8

8:                                                ; preds = %1, %3, %5
  %9 = phi ptr [ %7, %5 ], [ @.str.246, %3 ], [ @.str.246, %1 ]
  ret ptr %9
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @run_sql(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = load ptr, ptr @sql_exec, align 8, !tbaa !193
  %5 = tail call i32 %4(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null) #45
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  tail call fastcc void @database_problem(ptr noundef %0, ptr noundef nonnull @.str.267, i32 noundef %2) #57
  unreachable

8:                                                ; preds = %3
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @prepare(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3) unnamed_addr #35 {
  %5 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store ptr null, ptr %5, align 8, !tbaa !193
  %6 = load ptr, ptr @sql_prepare_v2, align 8, !tbaa !193
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !259
  %9 = call i32 %6(ptr noundef %8, ptr noundef %1, i32 noundef -1, ptr noundef nonnull %5, ptr noundef null) #45
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %4
  %12 = load ptr, ptr %7, align 8, !tbaa !259
  call fastcc void @database_problem(ptr noundef %12, ptr noundef %2, i32 noundef %3) #57
  unreachable

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8, !tbaa !193
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  ret ptr %14
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @step(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = alloca %struct.Buffer, align 8
  %5 = load ptr, ptr @sql_step, align 8, !tbaa !193
  %6 = tail call i32 %5(ptr noundef %1) #45
  %7 = icmp eq i32 %6, 100
  br i1 %7, label %56, label %8

8:                                                ; preds = %3
  %9 = icmp eq i32 %6, 101
  br i1 %9, label %53, label %10

10:                                               ; preds = %8
  %11 = load ptr, ptr @sql_errmsg, align 8, !tbaa !193
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !259
  %14 = tail call ptr %11(ptr noundef %13) #45
  %15 = tail call ptr @rt_copy(ptr noundef %14)
  %16 = load ptr, ptr @sql_finalize, align 8, !tbaa !193
  %17 = tail call i32 %16(ptr noundef %1) #45
  %18 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %15, ptr noundef nonnull dereferenceable(27) @.str.289, i64 noundef 26) #45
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
  %25 = load i8, ptr %24, align 1, !tbaa !21
  %26 = icmp eq i8 %25, 0
  br i1 %26, label %27, label %35

27:                                               ; preds = %23
  store i32 409, ptr @next_status, align 4, !tbaa !10
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %29 = load ptr, ptr %28, align 8, !tbaa !249
  %30 = load ptr, ptr %29, align 8, !tbaa !234
  %31 = tail call ptr @rt_join(ptr noundef nonnull @.str.292, ptr noundef %30)
  %32 = tail call ptr @rt_join(ptr noundef %31, ptr noundef nonnull @.str.293)
  %33 = call fastcc ptr @take_text(ptr noundef %4)
  %34 = tail call ptr @rt_join(ptr noundef %32, ptr noundef %33)
  tail call void @rt_fail(ptr noundef %34, i32 noundef %2) #57
  unreachable

35:                                               ; preds = %23
  %36 = tail call i64 @strspn(ptr noundef nonnull %24, ptr noundef nonnull @.str.290) #45
  %37 = getelementptr inbounds nuw i8, ptr %24, i64 %36
  %38 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.208)
  %39 = tail call ptr @memchr(ptr noundef nonnull %37, i32 noundef 46, i64 noundef %38) #45
  %40 = icmp eq ptr %39, null
  %41 = getelementptr inbounds nuw i8, ptr %39, i64 1
  %42 = select i1 %40, ptr %37, ptr %41
  %43 = load i64, ptr %22, align 8, !tbaa !225
  %44 = icmp eq i64 %43, 0
  %45 = select i1 %44, ptr @.str.9, ptr @.str.291
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %45)
  %46 = ptrtoint ptr %42 to i64
  %47 = ptrtoint ptr %37 to i64
  %48 = add i64 %38, %47
  %49 = sub i64 %48, %46
  call fastcc void @put(ptr noundef nonnull %4, ptr noundef nonnull %42, i64 noundef %49)
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 %38
  br label %23, !llvm.loop !264

51:                                               ; preds = %10
  %52 = tail call ptr @rt_join(ptr noundef nonnull @.str.267, ptr noundef nonnull %15)
  tail call void @rt_fail(ptr noundef %52, i32 noundef %2) #57
  unreachable

53:                                               ; preds = %8
  %54 = load ptr, ptr @sql_finalize, align 8, !tbaa !193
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
  %12 = load ptr, ptr %11, align 8, !tbaa !244
  %13 = icmp eq ptr %12, null
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.68)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %15 = load ptr, ptr %14, align 8, !tbaa !253
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %15)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.69)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %17 = load ptr, ptr %16, align 8, !tbaa !249
  %18 = load ptr, ptr %17, align 8, !tbaa !234
  %19 = tail call fastcc ptr @quoted(ptr noundef %18)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef %19)
  %20 = tail call ptr @rt_lower(ptr noundef %1)
  br label %21

21:                                               ; preds = %45, %5
  %22 = phi i1 [ false, %5 ], [ %29, %45 ]
  %23 = phi i64 [ 0, %5 ], [ %46, %45 ]
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 %23
  %25 = load i8, ptr %24, align 1, !tbaa !21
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
  %33 = load i8, ptr %32, align 1, !tbaa !21
  %34 = icmp eq i8 %33, 32
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ true, %28 ], [ %34, %31 ]
  %37 = xor i1 %29, true
  %38 = select i1 %37, i1 %36, i1 false
  br i1 %38, label %39, label %45

39:                                               ; preds = %35
  %40 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.70, i64 noundef 9) #45
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %47, label %42

42:                                               ; preds = %39
  %43 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.71, i64 noundef 6) #45
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %47, label %45

45:                                               ; preds = %42, %35
  %46 = add i64 %23, 1
  br label %21, !llvm.loop !265

47:                                               ; preds = %42, %39, %21
  %48 = tail call fastcc ptr @copy_part(ptr noundef %1, i64 noundef %23)
  %49 = tail call ptr @rt_trim(ptr noundef %48)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 %23
  %51 = load i8, ptr %49, align 1, !tbaa !21
  %52 = icmp eq i8 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %47
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.72)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull %49)
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.63)
  br label %54

54:                                               ; preds = %53, %47
  %55 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(10) @.str.70, i64 noundef 9) #45
  %56 = icmp eq i32 %55, 0
  br i1 %56, label %58, label %57

57:                                               ; preds = %54
  call fastcc void @put_text(ptr noundef nonnull %9, ptr noundef nonnull @.str.73)
  br label %58

58:                                               ; preds = %57, %54
  %59 = load i8, ptr %50, align 1, !tbaa !21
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
  %69 = load i8, ptr %68, align 1, !tbaa !21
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
  %77 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 16, ptr noundef nonnull @.str.294, i32 noundef %76)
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
  br label %65, !llvm.loop !266

84:                                               ; preds = %65
  %85 = call fastcc ptr @take_text(ptr noundef %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %86 = sext i32 %66 to i64
  %87 = load i64, ptr %2, align 8, !tbaa !78
  %88 = icmp eq i64 %87, %86
  br i1 %88, label %92, label %89

89:                                               ; preds = %84
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  %90 = trunc i64 %87 to i32
  %91 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %8, i64 noundef 96, ptr noundef nonnull @.str.75, i32 noundef %66, i32 noundef %90)
  call void @rt_fail(ptr noundef nonnull %8, i32 noundef %4) #57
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
  %102 = load ptr, ptr %94, align 8, !tbaa !79
  %103 = getelementptr inbounds nuw i64, ptr %102, i64 %98
  %104 = load i64, ptr %103, align 8, !tbaa !22
  %105 = call fastcc ptr @pg_value(i64 noundef %104, ptr noundef %99)
  %106 = getelementptr inbounds nuw ptr, ptr %93, i64 %98
  store ptr %105, ptr %106, align 8, !tbaa !19
  %107 = call fastcc ptr @after_type(ptr noundef %99)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 1
  %109 = add nuw nsw i64 %98, 1
  br label %97, !llvm.loop !267

110:                                              ; preds = %97
  %111 = call fastcc ptr @pg_run(ptr noundef readonly %0, ptr noundef %85, ptr noundef %93, i32 noundef %66, ptr noundef nonnull @.str.74, i1 noundef zeroext false, i32 noundef %4)
  %112 = call fastcc ptr @pg_rows(ptr noundef readonly %0, ptr noundef %111)
  br label %149

113:                                              ; preds = %62
  %114 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %63, ptr noundef nonnull @.str.74, i32 noundef %4)
  %115 = load ptr, ptr @sql_bind_parameter_count, align 8, !tbaa !193
  %116 = tail call i32 %115(ptr noundef %114) #45
  %117 = sext i32 %116 to i64
  %118 = load i64, ptr %2, align 8, !tbaa !78
  %119 = icmp eq i64 %118, %117
  br i1 %119, label %120, label %124

120:                                              ; preds = %113
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %122 = tail call i32 @llvm.smax.i32(i32 %116, i32 0)
  %123 = zext nneg i32 %122 to i64
  br label %130

124:                                              ; preds = %113
  %125 = load ptr, ptr @sql_finalize, align 8, !tbaa !193
  %126 = tail call i32 %125(ptr noundef %114) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %127 = load i64, ptr %2, align 8, !tbaa !78
  %128 = trunc i64 %127 to i32
  %129 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %10, i64 noundef 96, ptr noundef nonnull @.str.75, i32 noundef %116, i32 noundef %128)
  call void @rt_fail(ptr noundef nonnull %10, i32 noundef %4) #57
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
  %138 = load ptr, ptr %121, align 8, !tbaa !79
  %139 = getelementptr inbounds nuw i64, ptr %138, i64 %131
  %140 = load i64, ptr %139, align 8, !tbaa !22
  %141 = trunc nuw i64 %137 to i32
  tail call fastcc void @bind_value(ptr noundef %114, i32 noundef %141, i64 noundef %140, ptr noundef %132)
  %142 = tail call fastcc ptr @after_type(ptr noundef %132)
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 1
  br label %130, !llvm.loop !268

144:                                              ; preds = %146, %134
  %145 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %114, i32 noundef %4)
  br i1 %145, label %146, label %149

146:                                              ; preds = %144
  %147 = tail call fastcc ptr @read_row(ptr noundef %0, ptr noundef %114)
  %148 = ptrtoint ptr %147 to i64
  tail call void @rt_list_add(ptr noundef %135, i64 noundef %148)
  br label %144, !llvm.loop !269

149:                                              ; preds = %144, %110
  %150 = phi ptr [ %112, %110 ], [ %135, %144 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  ret ptr %150
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @bind_value(ptr noundef %0, i32 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) unnamed_addr #35 {
  %5 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.216)
  br i1 %5, label %6, label %11

6:                                                ; preds = %4
  %7 = load ptr, ptr @sql_bind_text, align 8, !tbaa !193
  %8 = inttoptr i64 %2 to ptr
  %9 = tail call fastcc ptr @time_text(ptr noundef %8)
  %10 = tail call i32 %7(ptr noundef %0, i32 noundef %1, ptr noundef %9, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #45
  br label %29

11:                                               ; preds = %4
  %12 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.211)
  br i1 %12, label %13, label %17

13:                                               ; preds = %11
  %14 = load ptr, ptr @sql_bind_text, align 8, !tbaa !193
  %15 = inttoptr i64 %2 to ptr
  %16 = tail call i32 %14(ptr noundef %0, i32 noundef %1, ptr noundef %15, i32 noundef -1, ptr noundef nonnull inttoptr (i64 -1 to ptr)) #45
  br label %29

17:                                               ; preds = %11
  %18 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.214)
  br i1 %18, label %19, label %23

19:                                               ; preds = %17
  %20 = load ptr, ptr @sql_bind_double, align 8, !tbaa !193
  %21 = bitcast i64 %2 to double
  %22 = tail call i32 %20(ptr noundef %0, i32 noundef %1, double noundef %21) #45
  br label %29

23:                                               ; preds = %17
  %24 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !193
  %25 = tail call fastcc zeroext i1 @is_type(ptr noundef %3, ptr noundef nonnull @.str.213)
  %26 = and i64 %2, 1
  %27 = select i1 %25, i64 %26, i64 %2
  %28 = tail call i32 %24(ptr noundef %0, i32 noundef %1, i64 noundef %27) #45
  br label %29

29:                                               ; preds = %13, %23, %19, %6
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc noundef nonnull ptr @after_type(ptr noundef readonly captures(ret: address, provenance) %0) unnamed_addr #16 {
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
define internal fastcc ptr @read_row(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !249
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !221
  %7 = shl i64 %6, 3
  %8 = tail call fastcc ptr @rt_alloc(i64 noundef %7, i1 noundef zeroext true)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = ptrtoint ptr %4 to i64
  br label %11

11:                                               ; preds = %74, %2
  %12 = phi i64 [ %75, %74 ], [ 0, %2 ]
  %13 = load i64, ptr %5, align 8, !tbaa !221
  %14 = icmp sgt i64 %13, %12
  br i1 %14, label %16, label %15

15:                                               ; preds = %11
  ret ptr %8

16:                                               ; preds = %11
  %17 = load ptr, ptr %9, align 8, !tbaa !223
  %18 = getelementptr inbounds nuw %struct.Field, ptr %17, i64 %12
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %20 = load ptr, ptr %19, align 8, !tbaa !213
  %21 = load ptr, ptr @sql_column_type, align 8, !tbaa !193
  %22 = trunc nuw nsw i64 %12 to i32
  %23 = tail call i32 %21(ptr noundef %1, i32 noundef %22) #45
  %24 = icmp eq i32 %23, 5
  br i1 %24, label %25, label %49

25:                                               ; preds = %16
  %26 = load ptr, ptr %9, align 8, !tbaa !223
  %27 = getelementptr inbounds nuw %struct.Field, ptr %26, i64 %12
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load i8, ptr %28, align 8, !tbaa !214, !range !237, !noundef !238
  %30 = trunc nuw i8 %29 to i1
  br i1 %30, label %31, label %39

31:                                               ; preds = %25
  %32 = load ptr, ptr @set_default, align 8, !tbaa !193
  %33 = load ptr, ptr @shapes, align 8, !tbaa !205
  %34 = ptrtoint ptr %33 to i64
  %35 = sub i64 %10, %34
  %36 = sdiv exact i64 %35, 24
  %37 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  %38 = tail call ptr %32(i64 noundef %36, i64 noundef %12, ptr noundef %37) #45
  br label %74

39:                                               ; preds = %25
  %40 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.211)
  br i1 %40, label %41, label %43

41:                                               ; preds = %39
  %42 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %42, align 8, !tbaa !22
  br label %74

43:                                               ; preds = %39
  %44 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.216)
  br i1 %44, label %45, label %74

45:                                               ; preds = %43
  %46 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %47 = ptrtoint ptr %46 to i64
  %48 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %47, ptr %48, align 8, !tbaa !22
  br label %74

49:                                               ; preds = %16
  %50 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.216)
  br i1 %50, label %51, label %57

51:                                               ; preds = %49
  %52 = load ptr, ptr @sql_column_text, align 8, !tbaa !193
  %53 = tail call ptr %52(ptr noundef %1, i32 noundef %22) #45
  %54 = tail call fastcc ptr @text_time(ptr noundef %53)
  %55 = ptrtoint ptr %54 to i64
  %56 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %55, ptr %56, align 8, !tbaa !22
  br label %74

57:                                               ; preds = %49
  %58 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.211)
  br i1 %58, label %59, label %65

59:                                               ; preds = %57
  %60 = load ptr, ptr @sql_column_text, align 8, !tbaa !193
  %61 = tail call ptr %60(ptr noundef %1, i32 noundef %22) #45
  %62 = tail call ptr @rt_copy(ptr noundef %61)
  %63 = ptrtoint ptr %62 to i64
  %64 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  store i64 %63, ptr %64, align 8, !tbaa !22
  br label %74

65:                                               ; preds = %57
  %66 = tail call fastcc zeroext i1 @is_type(ptr noundef %20, ptr noundef nonnull @.str.214)
  %67 = getelementptr inbounds nuw i64, ptr %8, i64 %12
  br i1 %66, label %68, label %71

68:                                               ; preds = %65
  %69 = load ptr, ptr @sql_column_double, align 8, !tbaa !193
  %70 = tail call double %69(ptr noundef %1, i32 noundef %22) #45
  store double %70, ptr %67, align 8
  br label %74

71:                                               ; preds = %65
  %72 = load ptr, ptr @sql_column_int64, align 8, !tbaa !193
  %73 = tail call i64 %72(ptr noundef %1, i32 noundef %22) #45
  store i64 %73, ptr %67, align 8, !tbaa !22
  br label %74

74:                                               ; preds = %51, %68, %71, %59, %31, %43, %45, %41
  %75 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !270
}

; Function Attrs: minsize nounwind uwtable
define internal nonnull ptr @rt_table_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = tail call fastcc ptr @find_row(ptr noundef %0, i64 noundef %1, i32 noundef %2)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @no_row(ptr noundef %0, i64 noundef %1, i32 noundef %2) #57
  unreachable

7:                                                ; preds = %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @find_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #35 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %5 = load ptr, ptr %4, align 8, !tbaa !244
  %6 = icmp eq ptr %5, null
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %8 = load ptr, ptr %7, align 8, !tbaa !253
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.68, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %9, ptr noundef nonnull @.str.69)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !249
  %13 = load ptr, ptr %12, align 8, !tbaa !234
  %14 = tail call fastcc ptr @quoted(ptr noundef %13)
  br i1 %6, label %29, label %15

15:                                               ; preds = %3
  %16 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.88)
  %17 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %16)
  %18 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %19 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %19, ptr %18, align 8, !tbaa !19
  %20 = tail call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %17, ptr noundef nonnull %18, i32 noundef 1, ptr noundef nonnull @.str.65, i1 noundef zeroext false, i32 noundef %2)
  %21 = tail call fastcc ptr @pg_rows(ptr noundef nonnull readonly %0, ptr noundef %20)
  %22 = load i64, ptr %21, align 8, !tbaa !78
  %23 = icmp eq i64 %22, 0
  br i1 %23, label %40, label %24

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !79
  %27 = load i64, ptr %26, align 8, !tbaa !22
  %28 = inttoptr i64 %27 to ptr
  br label %40

29:                                               ; preds = %3
  %30 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.85)
  %31 = tail call ptr @rt_join(ptr noundef %10, ptr noundef %30)
  %32 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %31, ptr noundef nonnull @.str.65, i32 noundef %2)
  %33 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !193
  %34 = tail call i32 %33(ptr noundef %32, i32 noundef 1, i64 noundef %1) #45
  %35 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %32, i32 noundef %2)
  br i1 %35, label %36, label %40

36:                                               ; preds = %29
  %37 = tail call fastcc ptr @read_row(ptr noundef nonnull %0, ptr noundef %32)
  %38 = load ptr, ptr @sql_finalize, align 8, !tbaa !193
  %39 = tail call i32 %38(ptr noundef %32) #45
  br label %40

40:                                               ; preds = %24, %15, %36, %29
  %41 = phi ptr [ null, %29 ], [ %37, %36 ], [ %28, %24 ], [ null, %15 ]
  ret ptr %41
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_row(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) unnamed_addr #37 {
  store i32 404, ptr @next_status, align 4, !tbaa !10
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load ptr, ptr %4, align 8, !tbaa !249
  %6 = load ptr, ptr %5, align 8, !tbaa !234
  %7 = tail call ptr @rt_join(ptr noundef nonnull @.str.298, ptr noundef %6)
  %8 = tail call ptr @rt_int_text(i64 noundef %1)
  %9 = tail call ptr @rt_join(ptr noundef nonnull @.str.299, ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef %7, ptr noundef %9)
  tail call void @rt_fail(ptr noundef %10, i32 noundef %2) #57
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
  %10 = load ptr, ptr %9, align 8, !tbaa !244
  %11 = icmp eq ptr %10, null
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load ptr, ptr %12, align 8, !tbaa !249
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %15 = load i64, ptr %14, align 8, !tbaa !254
  %16 = getelementptr inbounds i64, ptr %1, i64 %15
  %17 = load i64, ptr %16, align 8, !tbaa !22
  %18 = icmp eq i64 %17, 0
  br i1 %11, label %85, label %19

19:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !221
  %22 = trunc i64 %21 to i32
  %23 = tail call fastcc ptr @pg_values(i32 noundef %22)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.76)
  %24 = load ptr, ptr %13, align 8, !tbaa !234
  %25 = tail call fastcc ptr @quoted(ptr noundef %24)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %25)
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %27

27:                                               ; preds = %57, %19
  %28 = phi i64 [ 0, %19 ], [ %59, %57 ]
  %29 = phi i32 [ 0, %19 ], [ %58, %57 ]
  %30 = load i64, ptr %20, align 8, !tbaa !221
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %34, label %32

32:                                               ; preds = %27
  %33 = icmp eq i32 %29, 0
  br i1 %33, label %62, label %60

34:                                               ; preds = %27
  %35 = load i64, ptr %14, align 8, !tbaa !254
  %36 = icmp eq i64 %28, %35
  %37 = select i1 %36, i1 %18, i1 false
  br i1 %37, label %57, label %38

38:                                               ; preds = %34
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %39 = icmp eq i32 %29, 0
  %40 = select i1 %39, ptr @.str.9, ptr @.str.60
  %41 = add nsw i32 %29, 1
  %42 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 16, ptr noundef nonnull @.str.300, ptr noundef nonnull %40, i32 noundef %41)
  %43 = select i1 %39, ptr @.str.61, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %43)
  %44 = load ptr, ptr %26, align 8, !tbaa !223
  %45 = getelementptr inbounds nuw %struct.Field, ptr %44, i64 %28
  %46 = load ptr, ptr %45, align 8, !tbaa !211
  %47 = call fastcc ptr @quoted(ptr noundef %46)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %6)
  %48 = getelementptr inbounds nuw i64, ptr %1, i64 %28
  %49 = load i64, ptr %48, align 8, !tbaa !22
  %50 = load ptr, ptr %26, align 8, !tbaa !223
  %51 = getelementptr inbounds nuw %struct.Field, ptr %50, i64 %28
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %53 = load ptr, ptr %52, align 8, !tbaa !213
  %54 = call fastcc ptr @pg_value(i64 noundef %49, ptr noundef %53)
  %55 = sext i32 %29 to i64
  %56 = getelementptr inbounds ptr, ptr %23, i64 %55
  store ptr %54, ptr %56, align 8, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %57

57:                                               ; preds = %38, %34
  %58 = phi i32 [ %29, %34 ], [ %41, %38 ]
  %59 = add nuw nsw i64 %28, 1
  br label %27, !llvm.loop !271

60:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.79)
  %61 = load ptr, ptr %5, align 8, !tbaa !216
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %61)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.63)
  br label %64

62:                                               ; preds = %32
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.80)
  %63 = load ptr, ptr %5, align 8, !tbaa !216
  br label %64

64:                                               ; preds = %62, %60
  %65 = phi ptr [ %63, %62 ], [ %61, %60 ]
  call void @free(ptr noundef %65)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.301)
  %66 = call fastcc ptr @take_text(ptr noundef %4)
  %67 = call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %66, ptr noundef %23, i32 noundef %29, ptr noundef nonnull @.str.81, i1 noundef zeroext false, i32 noundef %2)
  %68 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !193
  %69 = call ptr %68(ptr noundef %67, i32 noundef 0, i32 noundef 0) #45
  %70 = call i64 @strtoll(ptr noundef captures(none) %69, ptr noundef null, i32 noundef 10)
  %71 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  call void %71(ptr noundef %67) #45
  br i1 %18, label %82, label %72

72:                                               ; preds = %64
  %73 = call fastcc ptr @pg_values(i32 noundef 1)
  %74 = load ptr, ptr %13, align 8, !tbaa !234
  %75 = call fastcc ptr @quoted(ptr noundef %74)
  store ptr %75, ptr %73, align 8, !tbaa !19
  %76 = load ptr, ptr %13, align 8, !tbaa !234
  %77 = call fastcc ptr @quoted(ptr noundef %76)
  %78 = call ptr @rt_join(ptr noundef nonnull @.str.302, ptr noundef %77)
  %79 = call ptr @rt_join(ptr noundef %78, ptr noundef nonnull @.str.303)
  %80 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  %81 = call fastcc ptr @pg_run(ptr noundef nonnull readonly %0, ptr noundef %79, ptr noundef nonnull %73, i32 noundef 1, ptr noundef nonnull @.str.81, i1 noundef zeroext false, i32 noundef %2)
  call void %80(ptr noundef %81) #45
  br label %82

82:                                               ; preds = %64, %72
  %83 = load i64, ptr %14, align 8, !tbaa !254
  %84 = getelementptr inbounds i64, ptr %1, i64 %83
  store i64 %70, ptr %84, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %154

85:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.76)
  %86 = load ptr, ptr %13, align 8, !tbaa !234
  %87 = tail call fastcc ptr @quoted(ptr noundef %86)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %87)
  %88 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %89 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %90 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %91

91:                                               ; preds = %111, %85
  %92 = phi i64 [ 0, %85 ], [ %112, %111 ]
  %93 = load i64, ptr %88, align 8, !tbaa !221
  %94 = icmp slt i64 %92, %93
  br i1 %94, label %98, label %95

95:                                               ; preds = %91
  %96 = load i64, ptr %89, align 8, !tbaa !225
  %97 = icmp eq i64 %96, 0
  br i1 %97, label %115, label %113

98:                                               ; preds = %91
  %99 = load i64, ptr %14, align 8, !tbaa !254
  %100 = icmp eq i64 %92, %99
  %101 = select i1 %100, i1 %18, i1 false
  br i1 %101, label %111, label %102

102:                                              ; preds = %98
  %103 = load i64, ptr %89, align 8, !tbaa !225
  %104 = icmp eq i64 %103, 0
  %105 = select i1 %104, ptr @.str.61, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %105)
  %106 = load ptr, ptr %90, align 8, !tbaa !223
  %107 = getelementptr inbounds nuw %struct.Field, ptr %106, i64 %92
  %108 = load ptr, ptr %107, align 8, !tbaa !211
  %109 = tail call fastcc ptr @quoted(ptr noundef %108)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %109)
  %110 = select i1 %104, ptr @.str.78, ptr @.str.77
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %110)
  br label %111

111:                                              ; preds = %98, %102
  %112 = add nuw nsw i64 %92, 1
  br label %91, !llvm.loop !272

113:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.79)
  %114 = load ptr, ptr %8, align 8, !tbaa !216
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %114)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.63)
  br label %117

115:                                              ; preds = %95
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.80)
  %116 = load ptr, ptr %8, align 8, !tbaa !216
  br label %117

117:                                              ; preds = %115, %113
  %118 = phi ptr [ %116, %115 ], [ %114, %113 ]
  tail call void @free(ptr noundef %118)
  %119 = call fastcc ptr @take_text(ptr noundef %7)
  %120 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %119, ptr noundef nonnull @.str.81, i32 noundef %2)
  br label %121

121:                                              ; preds = %140, %117
  %122 = phi i32 [ 1, %117 ], [ %141, %140 ]
  %123 = phi i64 [ 0, %117 ], [ %142, %140 ]
  %124 = load i64, ptr %88, align 8, !tbaa !221
  %125 = icmp slt i64 %123, %124
  br i1 %125, label %128, label %126

126:                                              ; preds = %121
  %127 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %120, i32 noundef %2)
  br i1 %18, label %143, label %150

128:                                              ; preds = %121
  %129 = load i64, ptr %14, align 8, !tbaa !254
  %130 = icmp eq i64 %123, %129
  %131 = select i1 %130, i1 %18, i1 false
  br i1 %131, label %140, label %132

132:                                              ; preds = %128
  %133 = add nsw i32 %122, 1
  %134 = getelementptr inbounds nuw i64, ptr %1, i64 %123
  %135 = load i64, ptr %134, align 8, !tbaa !22
  %136 = load ptr, ptr %90, align 8, !tbaa !223
  %137 = getelementptr inbounds nuw %struct.Field, ptr %136, i64 %123
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 8
  %139 = load ptr, ptr %138, align 8, !tbaa !213
  tail call fastcc void @bind_value(ptr noundef %120, i32 noundef %122, i64 noundef %135, ptr noundef %139)
  br label %140

140:                                              ; preds = %132, %128
  %141 = phi i32 [ %122, %128 ], [ %133, %132 ]
  %142 = add nuw nsw i64 %123, 1
  br label %121, !llvm.loop !273

143:                                              ; preds = %126
  %144 = load ptr, ptr @sql_last_insert_rowid, align 8, !tbaa !193
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %146 = load ptr, ptr %145, align 8, !tbaa !259
  %147 = tail call i64 %144(ptr noundef %146) #45
  %148 = load i64, ptr %14, align 8, !tbaa !254
  %149 = getelementptr inbounds i64, ptr %1, i64 %148
  store i64 %147, ptr %149, align 8, !tbaa !22
  br label %150

150:                                              ; preds = %143, %126
  %151 = load i64, ptr %14, align 8, !tbaa !254
  %152 = getelementptr inbounds i64, ptr %1, i64 %151
  %153 = load i64, ptr %152, align 8, !tbaa !22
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
  %9 = load ptr, ptr %8, align 8, !tbaa !244
  %10 = icmp eq ptr %9, null
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load ptr, ptr %11, align 8, !tbaa !249
  br i1 %10, label %65, label %13

13:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, i8 0, i64 24, i1 false)
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !221
  %16 = trunc i64 %15 to i32
  %17 = add nsw i32 %16, 1
  %18 = tail call fastcc ptr @pg_values(i32 noundef %17)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull @.str.82)
  %19 = load ptr, ptr %12, align 8, !tbaa !234
  %20 = tail call fastcc ptr @quoted(ptr noundef %19)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %20)
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %22

22:                                               ; preds = %26, %13
  %23 = phi i64 [ 0, %13 ], [ %44, %26 ]
  %24 = load i64, ptr %14, align 8, !tbaa !221
  %25 = icmp slt i64 %23, %24
  br i1 %25, label %26, label %45

26:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %27 = trunc i64 %23 to i32
  %28 = add nsw i32 %27, 1
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %5, i64 noundef 16, ptr noundef nonnull @.str.304, i32 noundef %28)
  %30 = icmp eq i64 %23, 0
  %31 = select i1 %30, ptr @.str.83, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %31)
  %32 = load ptr, ptr %21, align 8, !tbaa !223
  %33 = getelementptr inbounds nuw %struct.Field, ptr %32, i64 %23
  %34 = load ptr, ptr %33, align 8, !tbaa !211
  %35 = call fastcc ptr @quoted(ptr noundef %34)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef %35)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %5)
  %36 = getelementptr inbounds nuw i64, ptr %1, i64 %23
  %37 = load i64, ptr %36, align 8, !tbaa !22
  %38 = load ptr, ptr %21, align 8, !tbaa !223
  %39 = getelementptr inbounds nuw %struct.Field, ptr %38, i64 %23
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load ptr, ptr %40, align 8, !tbaa !213
  %42 = call fastcc ptr @pg_value(i64 noundef %37, ptr noundef %41)
  %43 = getelementptr inbounds nuw ptr, ptr %18, i64 %23
  store ptr %42, ptr %43, align 8, !tbaa !19
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %44 = add nuw nsw i64 %23, 1
  br label %22, !llvm.loop !274

45:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %46 = trunc i64 %24 to i32
  %47 = add nsw i32 %46, 1
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 24, ptr noundef nonnull @.str.305, i32 noundef %47)
  call fastcc void @put_text(ptr noundef nonnull %4, ptr noundef nonnull %6)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %50 = load i64, ptr %49, align 8, !tbaa !254
  %51 = getelementptr inbounds i64, ptr %1, i64 %50
  %52 = load i64, ptr %51, align 8, !tbaa !22
  %53 = call ptr @rt_int_text(i64 noundef %52)
  %54 = load i64, ptr %14, align 8, !tbaa !221
  %55 = getelementptr inbounds ptr, ptr %18, i64 %54
  store ptr %53, ptr %55, align 8, !tbaa !19
  %56 = call fastcc ptr @take_text(ptr noundef %4)
  %57 = load i64, ptr %14, align 8, !tbaa !221
  %58 = trunc i64 %57 to i32
  %59 = add nsw i32 %58, 1
  %60 = call fastcc zeroext i1 @pg_changed(ptr noundef readonly %0, ptr noundef %56, ptr noundef %18, i32 noundef %59, ptr noundef nonnull @.str.86, i32 noundef %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br i1 %60, label %118, label %61

61:                                               ; preds = %45
  %62 = load i64, ptr %49, align 8, !tbaa !254
  %63 = getelementptr inbounds i64, ptr %1, i64 %62
  %64 = load i64, ptr %63, align 8, !tbaa !22
  call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %64, i32 noundef %2) #57
  unreachable

65:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.82)
  %66 = load ptr, ptr %12, align 8, !tbaa !234
  %67 = tail call fastcc ptr @quoted(ptr noundef %66)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %67)
  %68 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %12, i64 16
  br label %70

70:                                               ; preds = %77, %65
  %71 = phi i64 [ 0, %65 ], [ %84, %77 ]
  %72 = load i64, ptr %68, align 8, !tbaa !221
  %73 = icmp slt i64 %71, %72
  br i1 %73, label %77, label %74

74:                                               ; preds = %70
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.85)
  %75 = call fastcc ptr @take_text(ptr noundef %7)
  %76 = tail call fastcc ptr @prepare(ptr noundef %0, ptr noundef %75, ptr noundef nonnull @.str.86, i32 noundef %2)
  br label %85

77:                                               ; preds = %70
  %78 = icmp eq i64 %71, 0
  %79 = select i1 %78, ptr @.str.83, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %79)
  %80 = load ptr, ptr %69, align 8, !tbaa !223
  %81 = getelementptr inbounds nuw %struct.Field, ptr %80, i64 %71
  %82 = load ptr, ptr %81, align 8, !tbaa !211
  %83 = tail call fastcc ptr @quoted(ptr noundef %82)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %83)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull @.str.84)
  %84 = add nuw nsw i64 %71, 1
  br label %70, !llvm.loop !275

85:                                               ; preds = %104, %74
  %86 = phi i64 [ %105, %104 ], [ 0, %74 ]
  %87 = load i64, ptr %68, align 8, !tbaa !221
  %88 = icmp sgt i64 %87, %86
  br i1 %88, label %104, label %89

89:                                               ; preds = %85
  %90 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !193
  %91 = trunc i64 %87 to i32
  %92 = add nsw i32 %91, 1
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %94 = load i64, ptr %93, align 8, !tbaa !254
  %95 = getelementptr inbounds i64, ptr %1, i64 %94
  %96 = load i64, ptr %95, align 8, !tbaa !22
  %97 = tail call i32 %90(ptr noundef %76, i32 noundef %92, i64 noundef %96) #45
  %98 = tail call fastcc zeroext i1 @step(ptr noundef %0, ptr noundef %76, i32 noundef %2)
  %99 = load ptr, ptr @sql_changes, align 8, !tbaa !193
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !259
  %102 = tail call i32 %99(ptr noundef %101) #45
  %103 = icmp eq i32 %102, 0
  br i1 %103, label %113, label %117

104:                                              ; preds = %85
  %105 = add nuw nsw i64 %86, 1
  %106 = getelementptr inbounds nuw i64, ptr %1, i64 %86
  %107 = load i64, ptr %106, align 8, !tbaa !22
  %108 = load ptr, ptr %69, align 8, !tbaa !223
  %109 = getelementptr inbounds nuw %struct.Field, ptr %108, i64 %86
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load ptr, ptr %110, align 8, !tbaa !213
  %112 = trunc nuw i64 %105 to i32
  tail call fastcc void @bind_value(ptr noundef %76, i32 noundef %112, i64 noundef %107, ptr noundef %111)
  br label %85, !llvm.loop !276

113:                                              ; preds = %89
  %114 = load i64, ptr %93, align 8, !tbaa !254
  %115 = getelementptr inbounds i64, ptr %1, i64 %114
  %116 = load i64, ptr %115, align 8, !tbaa !22
  tail call fastcc void @no_row(ptr noundef nonnull %0, i64 noundef %116, i32 noundef %2) #57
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
  %5 = load ptr, ptr %4, align 8, !tbaa !244
  %6 = icmp eq ptr %5, null
  br i1 %6, label %17, label %7

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @pg_values(i32 noundef 1)
  %9 = tail call ptr @rt_int_text(i64 noundef %1)
  store ptr %9, ptr %8, align 8, !tbaa !19
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !249
  %12 = load ptr, ptr %11, align 8, !tbaa !234
  %13 = tail call fastcc ptr @quoted(ptr noundef %12)
  %14 = tail call ptr @rt_join(ptr noundef nonnull @.str.87, ptr noundef %13)
  %15 = tail call ptr @rt_join(ptr noundef %14, ptr noundef nonnull @.str.88)
  %16 = tail call fastcc zeroext i1 @pg_changed(ptr noundef nonnull %0, ptr noundef %15, ptr noundef nonnull %8, i32 noundef 1, ptr noundef nonnull @.str.89, i32 noundef %2)
  br label %33

17:                                               ; preds = %3
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %19 = load ptr, ptr %18, align 8, !tbaa !249
  %20 = load ptr, ptr %19, align 8, !tbaa !234
  %21 = tail call fastcc ptr @quoted(ptr noundef %20)
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.87, ptr noundef %21)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.85)
  %24 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %23, ptr noundef nonnull @.str.89, i32 noundef %2)
  %25 = load ptr, ptr @sql_bind_int64, align 8, !tbaa !193
  %26 = tail call i32 %25(ptr noundef %24, i32 noundef 1, i64 noundef %1) #45
  %27 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %24, i32 noundef %2)
  %28 = load ptr, ptr @sql_changes, align 8, !tbaa !193
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !259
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
  %8 = load ptr, ptr @pg_PQcmdTuples, align 8, !tbaa !193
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
  %18 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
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
  %9 = load ptr, ptr %8, align 8, !tbaa !249
  %10 = load ptr, ptr %9, align 8, !tbaa !234
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %10)
  %11 = select i1 %2, ptr @.str.306, ptr @.str.307
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 8
  br label %13

13:                                               ; preds = %47, %4
  %14 = phi ptr [ %1, %4 ], [ %52, %47 ]
  %15 = load i8, ptr %14, align 1, !tbaa !21
  %16 = icmp eq i8 %15, 0
  br i1 %16, label %53, label %17

17:                                               ; preds = %13
  %18 = tail call i64 @strspn(ptr noundef nonnull %14, ptr noundef nonnull @.str.290) #45
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 %18
  %20 = tail call i64 @strcspn(ptr noundef nonnull %19, ptr noundef nonnull @.str.290)
  %21 = icmp eq i64 %20, 0
  br i1 %21, label %53, label %22

22:                                               ; preds = %17
  %23 = tail call fastcc ptr @copy_part(ptr noundef nonnull %19, i64 noundef %20)
  %24 = load ptr, ptr %8, align 8, !tbaa !249
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !221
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
  %35 = load ptr, ptr %27, align 8, !tbaa !223
  %36 = getelementptr inbounds nuw %struct.Field, ptr %35, i64 %31
  %37 = load ptr, ptr %36, align 8, !tbaa !211
  %38 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(1) %23) #45
  %39 = icmp eq i32 %38, 0
  %40 = or i1 %30, %39
  %41 = add nuw i64 %31, 1
  br label %29, !llvm.loop !277

42:                                               ; preds = %33
  %43 = load ptr, ptr %24, align 8, !tbaa !234
  %44 = tail call ptr @rt_join(ptr noundef %43, ptr noundef nonnull @.str.308)
  %45 = tail call ptr @rt_join(ptr noundef %44, ptr noundef %23)
  %46 = tail call ptr @rt_join(ptr noundef %45, ptr noundef nonnull @.str.2)
  tail call void @rt_fail(ptr noundef %46, i32 noundef %3) #57
  unreachable

47:                                               ; preds = %33
  %48 = load i64, ptr %12, align 8, !tbaa !225
  %49 = icmp eq i64 %48, 0
  %50 = select i1 %49, ptr @.str.9, ptr @.str.60
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef nonnull %50)
  %51 = tail call fastcc ptr @quoted(ptr noundef %23)
  call fastcc void @put_text(ptr noundef nonnull %7, ptr noundef %51)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull @.str.309)
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef %23)
  %52 = getelementptr inbounds nuw i8, ptr %19, i64 %20
  br label %13, !llvm.loop !278

53:                                               ; preds = %17, %13
  %54 = load i64, ptr %12, align 8, !tbaa !225
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %57

56:                                               ; preds = %53
  tail call void @rt_fail(ptr noundef nonnull @.str.310, i32 noundef %3) #57
  unreachable

57:                                               ; preds = %53
  %58 = select i1 %2, ptr @.str.311, ptr @.str.312
  call fastcc void @put_text(ptr noundef nonnull %6, ptr noundef nonnull %58)
  %59 = call fastcc ptr @take_text(ptr noundef %6)
  %60 = tail call fastcc ptr @quoted(ptr noundef %59)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %60)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.313)
  %61 = load ptr, ptr %8, align 8, !tbaa !249
  %62 = load ptr, ptr %61, align 8, !tbaa !234
  %63 = tail call fastcc ptr @quoted(ptr noundef %62)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %63)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.61)
  %64 = call fastcc ptr @take_text(ptr noundef %7)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef %64)
  call fastcc void @put_text(ptr noundef nonnull %5, ptr noundef nonnull @.str.63)
  %65 = call fastcc ptr @take_text(ptr noundef %5)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %67 = load ptr, ptr %66, align 8, !tbaa !244
  %68 = icmp eq ptr %67, null
  br i1 %68, label %74, label %69

69:                                               ; preds = %57
  %70 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %65, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.9, i1 noundef zeroext true, i32 noundef %3)
  %71 = icmp eq ptr %70, null
  br i1 %71, label %80, label %72

72:                                               ; preds = %69
  %73 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  tail call void %73(ptr noundef nonnull %70) #45
  br label %101

74:                                               ; preds = %57
  %75 = load ptr, ptr @sql_exec, align 8, !tbaa !193
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !259
  %78 = tail call i32 %75(ptr noundef %77, ptr noundef %65, ptr noundef null, ptr noundef null, ptr noundef null) #45
  %79 = icmp eq i32 %78, 0
  br i1 %79, label %101, label %80

80:                                               ; preds = %69, %74
  br i1 %2, label %81, label %88

81:                                               ; preds = %80
  %82 = tail call ptr @rt_join(ptr noundef nonnull @.str.314, ptr noundef %1)
  %83 = tail call ptr @rt_join(ptr noundef %82, ptr noundef nonnull @.str.315)
  %84 = load ptr, ptr %8, align 8, !tbaa !249
  %85 = load ptr, ptr %84, align 8, !tbaa !234
  %86 = tail call ptr @rt_join(ptr noundef %85, ptr noundef nonnull @.str.316)
  %87 = tail call ptr @rt_join(ptr noundef %83, ptr noundef %86)
  tail call void @rt_fail(ptr noundef %87, i32 noundef %3) #57
  unreachable

88:                                               ; preds = %80
  %89 = load ptr, ptr %66, align 8, !tbaa !244
  %90 = icmp eq ptr %89, null
  br i1 %90, label %98, label %91

91:                                               ; preds = %88
  %92 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !193
  %93 = load ptr, ptr %89, align 8, !tbaa !251
  %94 = tail call ptr %92(ptr noundef %93) #45
  %95 = tail call ptr @rt_copy(ptr noundef %94)
  %96 = tail call ptr @rt_trim(ptr noundef %95)
  %97 = tail call ptr @rt_join(ptr noundef nonnull @.str.267, ptr noundef %96)
  tail call void @rt_fail(ptr noundef %97, i32 noundef %3) #57
  unreachable

98:                                               ; preds = %88
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !259
  tail call fastcc void @database_problem(ptr noundef %100, ptr noundef nonnull @.str.267, i32 noundef %3) #57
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
  %4 = load ptr, ptr %3, align 8, !tbaa !244
  %5 = icmp eq ptr %4, null
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !249
  %8 = load ptr, ptr %7, align 8, !tbaa !234
  %9 = tail call fastcc ptr @quoted(ptr noundef %8)
  %10 = tail call ptr @rt_join(ptr noundef nonnull @.str.90, ptr noundef %9)
  br i1 %5, label %17, label %11

11:                                               ; preds = %2
  %12 = tail call fastcc ptr @pg_run(ptr noundef nonnull %0, ptr noundef %10, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.65, i1 noundef zeroext false, i32 noundef %1)
  %13 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !193
  %14 = tail call ptr %13(ptr noundef %12, i32 noundef 0, i32 noundef 0) #45
  %15 = tail call i64 @strtoll(ptr noundef captures(none) %14, ptr noundef null, i32 noundef 10)
  %16 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  tail call void %16(ptr noundef %12) #45
  br label %24

17:                                               ; preds = %2
  %18 = tail call fastcc ptr @prepare(ptr noundef nonnull %0, ptr noundef %10, ptr noundef nonnull @.str.65, i32 noundef %1)
  %19 = tail call fastcc zeroext i1 @step(ptr noundef nonnull %0, ptr noundef %18, i32 noundef %1)
  %20 = load ptr, ptr @sql_column_int64, align 8, !tbaa !193
  %21 = tail call i64 %20(ptr noundef %18, i32 noundef 0) #45
  %22 = load ptr, ptr @sql_finalize, align 8, !tbaa !193
  %23 = tail call i32 %22(ptr noundef %18) #45
  br label %24

24:                                               ; preds = %17, %11
  %25 = phi i64 [ %15, %11 ], [ %21, %17 ]
  ret i64 %25
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_run(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef readonly captures(none) %4, i1 noundef zeroext %5, i32 noundef %6) unnamed_addr #35 {
  %8 = load ptr, ptr @pg_PQexecParams, align 8, !tbaa !193
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %10 = load ptr, ptr %9, align 8, !tbaa !244
  %11 = load ptr, ptr %10, align 8, !tbaa !251
  %12 = tail call ptr %8(ptr noundef %11, ptr noundef %1, i32 noundef %3, ptr noundef null, ptr noundef %2, ptr noundef null, ptr noundef null, i32 noundef 0) #45
  %13 = icmp eq ptr %12, null
  br i1 %13, label %36, label %14

14:                                               ; preds = %7
  %15 = load ptr, ptr @pg_PQresultStatus, align 8, !tbaa !193
  %16 = tail call i32 %15(ptr noundef nonnull %12) #45
  %17 = add i32 %16, -1
  %18 = icmp ult i32 %17, 2
  br i1 %18, label %76, label %19

19:                                               ; preds = %14
  %20 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !193
  %21 = tail call ptr %20(ptr noundef nonnull %12, i32 noundef 67) #45
  %22 = icmp eq ptr %21, null
  br i1 %22, label %27, label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !193
  %25 = tail call ptr %24(ptr noundef nonnull %12, i32 noundef 67) #45
  %26 = tail call ptr @rt_copy(ptr noundef %25)
  br label %27

27:                                               ; preds = %19, %23
  %28 = phi ptr [ @.str.9, %19 ], [ %26, %23 ]
  %29 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !193
  %30 = tail call ptr %29(ptr noundef nonnull %12, i32 noundef 68) #45
  %31 = icmp eq ptr %30, null
  br i1 %31, label %36, label %32

32:                                               ; preds = %27
  %33 = load ptr, ptr @pg_PQresultErrorField, align 8, !tbaa !193
  %34 = tail call ptr %33(ptr noundef nonnull %12, i32 noundef 68) #45
  %35 = tail call ptr @rt_copy(ptr noundef %34)
  br label %36

36:                                               ; preds = %7, %27, %32
  %37 = phi ptr [ %28, %32 ], [ %28, %27 ], [ @.str.9, %7 ]
  %38 = phi ptr [ %35, %32 ], [ @.str.9, %27 ], [ @.str.9, %7 ]
  %39 = load ptr, ptr @pg_PQerrorMessage, align 8, !tbaa !193
  %40 = load ptr, ptr %9, align 8, !tbaa !244
  %41 = load ptr, ptr %40, align 8, !tbaa !251
  %42 = tail call ptr %39(ptr noundef %41) #45
  %43 = tail call ptr @rt_copy(ptr noundef %42)
  %44 = tail call ptr @rt_trim(ptr noundef %43)
  br i1 %13, label %47, label %45

45:                                               ; preds = %36
  %46 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  tail call void %46(ptr noundef nonnull %12) #45
  br label %47

47:                                               ; preds = %45, %36
  br i1 %5, label %76, label %48

48:                                               ; preds = %47
  %49 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %37, ptr noundef nonnull dereferenceable(6) @.str.317) #45
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %67

51:                                               ; preds = %48
  %52 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %38, ptr noundef nonnull dereferenceable(1) @.str.318) #45
  %53 = icmp eq ptr %52, null
  br i1 %53, label %59, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 5
  %56 = tail call i64 @strcspn(ptr noundef nonnull %55, ptr noundef nonnull @.str.63)
  %57 = tail call fastcc ptr @copy_part(ptr noundef nonnull %55, i64 noundef %56)
  %58 = tail call ptr @rt_replace(ptr noundef %57, ptr noundef nonnull @.str.60, ptr noundef nonnull @.str.291)
  br label %59

59:                                               ; preds = %51, %54
  %60 = phi ptr [ %58, %54 ], [ @.str.319, %51 ]
  store i32 409, ptr @next_status, align 4, !tbaa !10
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load ptr, ptr %61, align 8, !tbaa !249
  %63 = load ptr, ptr %62, align 8, !tbaa !234
  %64 = tail call ptr @rt_join(ptr noundef nonnull @.str.292, ptr noundef %63)
  %65 = tail call ptr @rt_join(ptr noundef %64, ptr noundef nonnull @.str.293)
  %66 = tail call ptr @rt_join(ptr noundef %65, ptr noundef %60)
  tail call void @rt_fail(ptr noundef %66, i32 noundef %6) #57
  unreachable

67:                                               ; preds = %48
  %68 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %44, ptr noundef nonnull dereferenceable(7) @.str.320, i64 noundef 6) #45
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw i8, ptr %44, i64 6
  %72 = tail call ptr @rt_trim(ptr noundef nonnull %71)
  br label %73

73:                                               ; preds = %70, %67
  %74 = phi ptr [ %44, %67 ], [ %72, %70 ]
  %75 = tail call ptr @rt_join(ptr noundef %4, ptr noundef %74)
  tail call void @rt_fail(ptr noundef %75, i32 noundef %6) #57
  unreachable

76:                                               ; preds = %47, %14
  %77 = phi ptr [ %12, %14 ], [ null, %47 ]
  ret ptr %77
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_start(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !244
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !259
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.91, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @pg_changes(ptr noundef readonly captures(none) %0, i32 noundef range(i32 -1, 2) %1, i32 noundef %2) unnamed_addr #35 {
  %4 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load ptr, ptr %5, align 8, !tbaa !244
  %7 = icmp sgt i32 %1, 0
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %9 = load i32, ptr %8, align 8, !tbaa !279
  br i1 %7, label %10, label %19

10:                                               ; preds = %3
  %11 = icmp eq i32 %9, 0
  br i1 %11, label %14, label %12

12:                                               ; preds = %10
  %13 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.321, i32 noundef %9)
  br label %16

14:                                               ; preds = %10
  %15 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.322)
  br label %16

16:                                               ; preds = %14, %12
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %17 = load i32, ptr %8, align 8, !tbaa !279
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %8, align 8, !tbaa !279
  br label %42

19:                                               ; preds = %3
  %20 = icmp sgt i32 %9, 0
  br i1 %20, label %21, label %23

21:                                               ; preds = %19
  %22 = add nsw i32 %9, -1
  store i32 %22, ptr %8, align 8, !tbaa !279
  br label %23

23:                                               ; preds = %21, %19
  %24 = phi i32 [ %22, %21 ], [ %9, %19 ]
  %25 = icmp eq i32 %1, 0
  br i1 %25, label %26, label %33

26:                                               ; preds = %23
  %27 = icmp eq i32 %24, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %26
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.323, i32 noundef %24)
  br label %32

30:                                               ; preds = %26
  %31 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.324)
  br label %32

32:                                               ; preds = %30, %28
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %42

33:                                               ; preds = %23
  %34 = load ptr, ptr @problem, align 8, !tbaa !19
  %35 = icmp eq i32 %24, 0
  br i1 %35, label %40, label %36

36:                                               ; preds = %33
  %37 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.325, i32 noundef %24)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  %38 = load i32, ptr %8, align 8, !tbaa !279
  %39 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.323, i32 noundef %38)
  call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef %2)
  br label %41

40:                                               ; preds = %33
  tail call fastcc void @pg_do(ptr noundef nonnull %0, ptr noundef nonnull @.str.326, i32 noundef %2)
  br label %41

41:                                               ; preds = %40, %36
  store ptr %34, ptr @problem, align 8, !tbaa !19
  br label %42

42:                                               ; preds = %41, %32, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_keep(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !244
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %1)
  br label %10

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !259
  tail call fastcc void @run_sql(ptr noundef %9, ptr noundef nonnull @.str.92, i32 noundef %1)
  br label %10

10:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_changes_undo(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load ptr, ptr %3, align 8, !tbaa !244
  %5 = icmp eq ptr %4, null
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @pg_changes(ptr noundef nonnull %0, i32 noundef -1, i32 noundef %1)
  br label %11

7:                                                ; preds = %2
  %8 = load ptr, ptr @problem, align 8, !tbaa !19
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !259
  tail call fastcc void @run_sql(ptr noundef %10, ptr noundef nonnull @.str.93, i32 noundef %1)
  store ptr %8, ptr @problem, align 8, !tbaa !19
  br label %11

11:                                               ; preds = %7, %6
  ret void
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal void @rt_fail_again() local_unnamed_addr #37 {
  %1 = load i32, ptr @problem_status, align 4, !tbaa !10
  store i32 %1, ptr @next_status, align 4, !tbaa !10
  %2 = load ptr, ptr @problem, align 8, !tbaa !19
  %3 = load i32, ptr @problem_line, align 4, !tbaa !10
  tail call void @rt_fail(ptr noundef %2, i32 noundef %3) #57
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_send(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #35 {
  %6 = alloca [261 x i16], align 16
  %7 = alloca [1104 x i8], align 16
  %8 = alloca %struct.Buffer, align 8
  %9 = alloca [260 x i16], align 16
  %10 = alloca [1040 x i8], align 16
  %11 = alloca [18 x ptr], align 16
  %12 = alloca [5 x ptr], align 16
  %13 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(9) @.str.94, i64 noundef 8) #45
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %18, label %15

15:                                               ; preds = %5
  %16 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.95, i64 noundef 7) #45
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %18, label %21

18:                                               ; preds = %15, %5
  %19 = tail call ptr @strpbrk(ptr noundef nonnull %1, ptr noundef nonnull @.str.96) #45
  %20 = icmp eq ptr %19, null
  br i1 %20, label %24, label %21

21:                                               ; preds = %18, %15
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %1)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.97)
  tail call void @rt_fail(ptr noundef %23, i32 noundef %4) #57
  unreachable

24:                                               ; preds = %18
  %25 = tail call fastcc zeroext i1 @is_token(ptr noundef %0)
  br i1 %25, label %27, label %26

26:                                               ; preds = %24
  tail call void @rt_fail(ptr noundef nonnull @.str.98, i32 noundef %4) #57
  unreachable

27:                                               ; preds = %24
  tail call fastcc void @check_headers(ptr noundef %3, i32 noundef %4)
  %28 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(4) @.str.99) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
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
  %40 = load ptr, ptr %29, align 8, !tbaa !115
  %41 = getelementptr inbounds nuw %struct.Entry, ptr %40, i64 %33
  %42 = load i64, ptr %41, align 8, !tbaa !118
  %43 = inttoptr i64 %42 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %43)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.5)
  %44 = load ptr, ptr %29, align 8, !tbaa !115
  %45 = getelementptr inbounds nuw %struct.Entry, ptr %44, i64 %33
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !127
  %48 = inttoptr i64 %47 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %48)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.6)
  br label %30, !llvm.loop !280

49:                                               ; preds = %35
  %50 = tail call fastcc zeroext i1 @has_header(ptr noundef %3, ptr noundef nonnull @.str.100)
  br i1 %50, label %56, label %51

51:                                               ; preds = %49
  %52 = load i8, ptr %2, align 1, !tbaa !21
  %53 = and i8 %52, -33
  %54 = icmp eq i8 %53, 91
  %55 = select i1 %54, ptr @.str.101, ptr @.str.102
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %55)
  br label %56

56:                                               ; preds = %51, %49, %35
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %57 = call i32 @GetTempPathW(i32 noundef 261, ptr noundef nonnull %6) #45
  %58 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %6, i32 noundef -1, ptr noundef nonnull %7, i32 noundef 1104, ptr noundef null, ptr noundef null) #45
  %59 = sext i32 %58 to i64
  %60 = getelementptr i8, ptr %7, i64 %59
  %61 = getelementptr i8, ptr %60, i64 -1
  %62 = sub nsw i64 1105, %59
  %63 = call i64 @rt_random_bits()
  %64 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %61, i64 noundef %62, ptr noundef nonnull @.str.331, i64 noundef %63)
  %65 = call fastcc ptr @wide(ptr noundef nonnull %7)
  %66 = call i32 @CreateDirectoryW(ptr noundef %65, ptr noundef null) #45
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %68, label %69

68:                                               ; preds = %56
  call void @rt_fail(ptr noundef nonnull @.str.332, i32 noundef %4) #57
  unreachable

69:                                               ; preds = %56
  %70 = call ptr @rt_copy(ptr noundef nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  %71 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.103)
  %72 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.104)
  %73 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.105)
  %74 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.106)
  %75 = call ptr @rt_join(ptr noundef %70, ptr noundef nonnull @.str.107)
  %76 = call fastcc zeroext i1 @write_file(ptr noundef %71, ptr noundef nonnull %2)
  br i1 %76, label %77, label %82

77:                                               ; preds = %69
  %78 = call fastcc ptr @take_text(ptr noundef %8)
  %79 = call fastcc zeroext i1 @write_file(ptr noundef %72, ptr noundef %78)
  br i1 %79, label %80, label %82

80:                                               ; preds = %77
  %81 = call fastcc zeroext i1 @write_file(ptr noundef %73, ptr noundef nonnull @.str.9)
  br label %82

82:                                               ; preds = %80, %77, %69
  %83 = phi i1 [ false, %77 ], [ false, %69 ], [ %81, %80 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %84 = call i32 @GetSystemDirectoryW(ptr noundef nonnull %9, i32 noundef 260) #45
  %85 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %9, i32 noundef -1, ptr noundef nonnull %10, i32 noundef 1040, ptr noundef null, ptr noundef null) #45
  %86 = call ptr @rt_join(ptr noundef nonnull %10, ptr noundef nonnull @.str.109)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  store ptr %86, ptr %11, align 16, !tbaa !19
  %87 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store ptr @.str.110, ptr %87, align 8, !tbaa !19
  %88 = getelementptr inbounds nuw i8, ptr %11, i64 16
  store ptr @.str.111, ptr %88, align 16, !tbaa !19
  %89 = getelementptr inbounds nuw i8, ptr %11, i64 24
  store ptr @.str.112, ptr %89, align 8, !tbaa !19
  %90 = getelementptr inbounds nuw i8, ptr %11, i64 32
  store ptr @.str.113, ptr %90, align 16, !tbaa !19
  %91 = getelementptr inbounds nuw i8, ptr %11, i64 40
  store ptr @.str.114, ptr %91, align 8, !tbaa !19
  %92 = getelementptr inbounds nuw i8, ptr %11, i64 48
  store ptr @.str.115, ptr %92, align 16, !tbaa !19
  %93 = getelementptr inbounds nuw i8, ptr %11, i64 56
  store ptr @.str.116, ptr %93, align 8, !tbaa !19
  %94 = getelementptr inbounds nuw i8, ptr %11, i64 64
  store ptr @.str.117, ptr %94, align 16, !tbaa !19
  %95 = getelementptr inbounds nuw i8, ptr %11, i64 72
  store ptr @.str.116, ptr %95, align 8, !tbaa !19
  %96 = getelementptr inbounds nuw i8, ptr %11, i64 80
  store ptr @.str.118, ptr %96, align 16, !tbaa !19
  %97 = getelementptr inbounds nuw i8, ptr %11, i64 88
  %98 = call ptr @rt_join(ptr noundef nonnull @.str.119, ptr noundef %72)
  store ptr %98, ptr %97, align 8, !tbaa !19
  %99 = getelementptr inbounds nuw i8, ptr %11, i64 96
  store ptr @.str.120, ptr %99, align 16, !tbaa !19
  %100 = getelementptr inbounds nuw i8, ptr %11, i64 104
  store ptr %74, ptr %100, align 8, !tbaa !19
  %101 = getelementptr inbounds nuw i8, ptr %11, i64 112
  store ptr @.str.121, ptr %101, align 16, !tbaa !19
  %102 = getelementptr inbounds nuw i8, ptr %11, i64 120
  store ptr %73, ptr %102, align 8, !tbaa !19
  %103 = getelementptr inbounds nuw i8, ptr %11, i64 128
  store ptr @.str.122, ptr %103, align 16, !tbaa !19
  %104 = getelementptr inbounds nuw i8, ptr %11, i64 136
  store ptr %1, ptr %104, align 8, !tbaa !19
  %105 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  br label %106

106:                                              ; preds = %112, %82
  %107 = phi i64 [ 0, %82 ], [ %116, %112 ]
  %108 = icmp eq i64 %107, 18
  br i1 %108, label %109, label %112

109:                                              ; preds = %106
  %110 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(5) @.str.123) #45
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %123, label %117

112:                                              ; preds = %106
  %113 = getelementptr inbounds nuw ptr, ptr %11, i64 %107
  %114 = load ptr, ptr %113, align 8, !tbaa !19
  %115 = ptrtoint ptr %114 to i64
  call void @rt_list_add(ptr noundef %105, i64 noundef %115)
  %116 = add nuw nsw i64 %107, 1
  br label %106, !llvm.loop !281

117:                                              ; preds = %109
  br i1 %36, label %118, label %121

118:                                              ; preds = %117
  %119 = load i8, ptr %2, align 1, !tbaa !21
  %120 = icmp eq i8 %119, 0
  br i1 %120, label %125, label %121

121:                                              ; preds = %118, %117
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.125 to i64))
  %122 = ptrtoint ptr %0 to i64
  br label %123

123:                                              ; preds = %109, %121
  %124 = phi i64 [ %122, %121 ], [ ptrtoint (ptr @.str.124 to i64), %109 ]
  call void @rt_list_add(ptr noundef %105, i64 noundef %124)
  br i1 %36, label %125, label %126

125:                                              ; preds = %118, %123
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.126 to i64))
  br label %126

126:                                              ; preds = %125, %123
  %127 = load i8, ptr %2, align 1, !tbaa !21
  %128 = icmp eq i8 %127, 0
  br i1 %128, label %132, label %129

129:                                              ; preds = %126
  call void @rt_list_add(ptr noundef %105, i64 noundef ptrtoint (ptr @.str.127 to i64))
  %130 = call ptr @rt_join(ptr noundef nonnull @.str.119, ptr noundef %71)
  %131 = ptrtoint ptr %130 to i64
  call void @rt_list_add(ptr noundef %105, i64 noundef %131)
  br label %132

132:                                              ; preds = %129, %126
  br i1 %83, label %133, label %135

133:                                              ; preds = %132
  %134 = call fastcc i64 @run_program(ptr noundef %105, ptr noundef nonnull @.str.9, ptr noundef %75)
  br label %135

135:                                              ; preds = %132, %133
  %136 = phi i64 [ %134, %133 ], [ 1, %132 ]
  %137 = call fastcc ptr @read_file(ptr noundef %73)
  %138 = call fastcc ptr @read_file(ptr noundef %74)
  %139 = call fastcc ptr @read_file(ptr noundef %75)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #45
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
  %149 = call i32 @RemoveDirectoryW(ptr noundef %148) #45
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
  br label %144, !llvm.loop !282

155:                                              ; preds = %147, %147
  call void @rt_fail(ptr noundef nonnull @.str.128, i32 noundef %4) #57
  unreachable

156:                                              ; preds = %147
  %157 = icmp eq ptr %139, null
  br i1 %157, label %160, label %158

158:                                              ; preds = %156
  %159 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %139, ptr noundef nonnull dereferenceable(1) @.str.129) #45
  br label %160

160:                                              ; preds = %156, %158
  %161 = phi ptr [ %159, %158 ], [ null, %156 ]
  %162 = call ptr @rt_join(ptr noundef nonnull @.str.130, ptr noundef nonnull %1)
  %163 = icmp eq ptr %161, null
  br i1 %163, label %167, label %164

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr %161, i64 2
  %166 = call ptr @rt_trim(ptr noundef nonnull %165)
  br label %167

167:                                              ; preds = %160, %164
  %168 = phi ptr [ %166, %164 ], [ @.str.131, %160 ]
  %169 = call ptr @rt_join(ptr noundef nonnull @.str.5, ptr noundef %168)
  %170 = call ptr @rt_join(ptr noundef %162, ptr noundef %169)
  call void @rt_fail(ptr noundef %170, i32 noundef %4) #57
  unreachable

171:                                              ; preds = %147
  %172 = icmp eq ptr %137, null
  br i1 %172, label %173, label %175

173:                                              ; preds = %171
  %174 = call ptr @rt_join(ptr noundef nonnull %1, ptr noundef nonnull @.str.132)
  call void @rt_fail(ptr noundef %174, i32 noundef %4) #57
  unreachable

175:                                              ; preds = %171
  %176 = call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 8
  store ptr %137, ptr %177, align 8, !tbaa !283
  %178 = getelementptr inbounds nuw i8, ptr %176, i64 24
  store ptr @.str.9, ptr %178, align 8, !tbaa !286
  %179 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %180 = getelementptr inbounds nuw i8, ptr %176, i64 16
  store ptr %179, ptr %180, align 8, !tbaa !287
  %181 = icmp eq ptr %138, null
  %182 = select i1 %181, ptr @.str.9, ptr %138
  br label %183

183:                                              ; preds = %214, %175
  %184 = phi ptr [ %182, %175 ], [ %217, %214 ]
  %185 = load i8, ptr %184, align 1, !tbaa !21
  %186 = icmp eq i8 %185, 0
  br i1 %186, label %187, label %188

187:                                              ; preds = %183
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  ret ptr %176

188:                                              ; preds = %183
  %189 = call i64 @strcspn(ptr noundef nonnull %184, ptr noundef nonnull @.str.133)
  %190 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %184, ptr noundef nonnull dereferenceable(6) @.str.134, i64 noundef 5) #45
  %191 = icmp eq i32 %190, 0
  br i1 %191, label %192, label %197

192:                                              ; preds = %188
  %193 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  store ptr %193, ptr %180, align 8, !tbaa !287
  %194 = call i64 @strcspn(ptr noundef nonnull %184, ptr noundef nonnull @.str.18)
  %195 = getelementptr inbounds nuw i8, ptr %184, i64 %194
  %196 = call i64 @strtoll(ptr noundef nonnull captures(none) %195, ptr noundef null, i32 noundef 10)
  store i64 %196, ptr %176, align 8, !tbaa !288
  br label %214

197:                                              ; preds = %188
  %198 = call ptr @memchr(ptr noundef nonnull %184, i32 noundef 58, i64 noundef %189) #45
  %199 = icmp eq ptr %198, null
  br i1 %199, label %214, label %200

200:                                              ; preds = %197
  %201 = call i64 @strcspn(ptr noundef nonnull %184, ptr noundef nonnull @.str.135)
  %202 = getelementptr inbounds nuw i8, ptr %184, i64 %201
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 1
  %204 = xor i64 %201, -1
  %205 = add i64 %189, %204
  %206 = call fastcc ptr @copy_part(ptr noundef nonnull %203, i64 noundef %205)
  %207 = call ptr @rt_trim(ptr noundef %206)
  %208 = load ptr, ptr %180, align 8, !tbaa !287
  %209 = call fastcc ptr @copy_part(ptr noundef nonnull %184, i64 noundef %201)
  %210 = call ptr @rt_lower(ptr noundef %209)
  %211 = ptrtoint ptr %210 to i64
  %212 = ptrtoint ptr %207 to i64
  %213 = call ptr @rt_map_place(ptr noundef %208, i64 noundef %211)
  store i64 %212, ptr %213, align 8, !tbaa !22
  br label %214

214:                                              ; preds = %197, %200, %192
  %215 = getelementptr inbounds nuw i8, ptr %184, i64 %189
  %216 = call i64 @strspn(ptr noundef nonnull %215, ptr noundef nonnull @.str.133) #45
  %217 = getelementptr inbounds nuw i8, ptr %215, i64 %216
  br label %183, !llvm.loop !289
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strpbrk(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: minsize mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define internal fastcc zeroext i1 @is_token(ptr noundef readonly captures(none) %0) unnamed_addr #40 {
  %2 = load i8, ptr %0, align 1, !tbaa !21
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %9, label %4

4:                                                ; preds = %1
  %5 = tail call i64 @strspn(ptr noundef nonnull %0, ptr noundef nonnull @.str.327) #45
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !21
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
  %11 = load ptr, ptr %3, align 8, !tbaa !115
  %12 = getelementptr inbounds nuw %struct.Entry, ptr %11, i64 %7
  %13 = load i64, ptr %12, align 8, !tbaa !118
  %14 = inttoptr i64 %13 to ptr
  %15 = tail call fastcc zeroext i1 @is_token(ptr noundef %14)
  br i1 %15, label %16, label %31

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !127
  %19 = inttoptr i64 %18 to ptr
  %20 = tail call ptr @rt_lower(ptr noundef %14)
  %21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %20, ptr noundef nonnull dereferenceable(11) @.str.328) #45
  %22 = icmp eq i32 %21, 0
  %23 = select i1 %22, ptr @.str.329, ptr @.str.133
  %24 = tail call ptr @strpbrk(ptr noundef %19, ptr noundef nonnull %23) #45
  %25 = icmp eq ptr %24, null
  br i1 %25, label %4, label %26, !llvm.loop !290

26:                                               ; preds = %16
  %27 = load ptr, ptr %3, align 8, !tbaa !115
  %28 = getelementptr inbounds nuw %struct.Entry, ptr %27, i64 %7
  %29 = load i64, ptr %28, align 8, !tbaa !118
  %30 = inttoptr i64 %29 to ptr
  br label %31, !llvm.loop !290

31:                                               ; preds = %10, %26
  %32 = phi ptr [ %30, %26 ], [ %14, %10 ]
  %33 = tail call ptr @rt_join(ptr noundef nonnull @.str.330, ptr noundef %32)
  tail call void @rt_fail(ptr noundef %33, i32 noundef %1) #57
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
  %10 = load ptr, ptr %3, align 8, !tbaa !115
  %11 = getelementptr inbounds nuw %struct.Entry, ptr %10, i64 %7
  %12 = load i64, ptr %11, align 8, !tbaa !118
  %13 = inttoptr i64 %12 to ptr
  %14 = tail call ptr @rt_lower(ptr noundef %13)
  %15 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %14, ptr noundef nonnull dereferenceable(1) %1) #45
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %4, !llvm.loop !291

17:                                               ; preds = %4, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @write_file(ptr noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.30)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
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
define internal fastcc ptr @read_file(ptr noundef %0) unnamed_addr #35 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4096 x i8], align 16
  %4 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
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
  br label %7, !llvm.loop !292

11:                                               ; preds = %7
  %12 = tail call i32 @fclose(ptr noundef nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !225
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

declare dllimport i32 @RemoveDirectoryW(ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @memchr(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #12

; Function Attrs: minsize nounwind uwtable
define internal void @rt_use_https(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !193
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %59

6:                                                ; preds = %3
  %7 = tail call ptr @LoadLibraryW(ptr noundef nonnull @.str.333) #45
  br label %8

8:                                                ; preds = %15, %6
  %9 = phi ptr [ %7, %6 ], [ %18, %15 ]
  %10 = phi i64 [ 0, %6 ], [ %19, %15 ]
  %11 = icmp eq ptr %9, null
  %12 = icmp samesign ult i64 %10, 3
  %13 = select i1 %11, i1 %12, i1 false
  br i1 %13, label %15, label %14

14:                                               ; preds = %8
  br i1 %11, label %58, label %20

15:                                               ; preds = %8
  %16 = shl i64 %10, 2
  %17 = call ptr @llvm.load.relative.i64(ptr @__const.load_tls.places.rel, i64 %16)
  %18 = tail call ptr @LoadLibraryExW(ptr noundef %17, ptr noundef null, i32 noundef 8) #45
  %19 = add nuw nsw i64 %10, 1
  br label %8, !llvm.loop !293

20:                                               ; preds = %14
  %21 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.337) #45
  store ptr %21, ptr @tls_TLS_server_method, align 8, !tbaa !193
  %22 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.338) #45
  store ptr %22, ptr @tls_SSL_CTX_new, align 8, !tbaa !193
  %23 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.339) #45
  store ptr %23, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !193
  %24 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.340) #45
  store ptr %24, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !193
  %25 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.341) #45
  store ptr %25, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !193
  %26 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.342) #45
  store ptr %26, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !193
  %27 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.343) #45
  store ptr %27, ptr @tls_SSL_new, align 8, !tbaa !193
  %28 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.344) #45
  store ptr %28, ptr @tls_SSL_set_fd, align 8, !tbaa !193
  %29 = insertelement <8 x ptr> poison, ptr %21, i64 0
  %30 = insertelement <8 x ptr> %29, ptr %22, i64 1
  %31 = insertelement <8 x ptr> %30, ptr %23, i64 2
  %32 = insertelement <8 x ptr> %31, ptr %24, i64 3
  %33 = insertelement <8 x ptr> %32, ptr %25, i64 4
  %34 = insertelement <8 x ptr> %33, ptr %26, i64 5
  %35 = insertelement <8 x ptr> %34, ptr %27, i64 6
  %36 = insertelement <8 x ptr> %35, ptr %28, i64 7
  %37 = icmp ne <8 x ptr> %36, zeroinitializer
  %38 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.345) #45
  store ptr %38, ptr @tls_SSL_set_accept_state, align 8, !tbaa !193
  %39 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.346) #45
  store ptr %39, ptr @tls_SSL_do_handshake, align 8, !tbaa !193
  %40 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.347) #45
  store ptr %40, ptr @tls_SSL_read, align 8, !tbaa !193
  %41 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.348) #45
  store ptr %41, ptr @tls_SSL_write, align 8, !tbaa !193
  %42 = insertelement <4 x ptr> poison, ptr %38, i64 0
  %43 = insertelement <4 x ptr> %42, ptr %39, i64 1
  %44 = insertelement <4 x ptr> %43, ptr %40, i64 2
  %45 = insertelement <4 x ptr> %44, ptr %41, i64 3
  %46 = icmp ne <4 x ptr> %45, zeroinitializer
  %47 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.349) #45
  store ptr %47, ptr @tls_SSL_get_error, align 8, !tbaa !193
  %48 = icmp ne ptr %47, null
  %49 = tail call ptr @GetProcAddress(ptr noundef nonnull %9, ptr noundef nonnull @.str.350) #45
  store ptr %49, ptr @tls_SSL_free, align 8, !tbaa !193
  %50 = icmp ne ptr %49, null
  %51 = shufflevector <4 x i1> %46, <4 x i1> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>
  %52 = and <8 x i1> %37, %51
  %53 = shufflevector <8 x i1> %52, <8 x i1> %37, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 12, i32 13, i32 14, i32 15>
  %54 = bitcast <8 x i1> %53 to i8
  %55 = icmp eq i8 %54, -1
  %56 = and i1 %55, %48
  %57 = and i1 %56, %50
  br i1 %57, label %59, label %58

58:                                               ; preds = %14, %20
  tail call void @rt_fail(ptr noundef nonnull @.str.136, i32 noundef %2) #57
  unreachable

59:                                               ; preds = %20, %3
  %60 = load ptr, ptr @tls_SSL_CTX_new, align 8, !tbaa !193
  %61 = load ptr, ptr @tls_TLS_server_method, align 8, !tbaa !193
  %62 = tail call ptr %61() #45
  %63 = tail call ptr %60(ptr noundef %62) #45
  %64 = icmp eq ptr %63, null
  br i1 %64, label %65, label %66

65:                                               ; preds = %59
  tail call void @rt_fail(ptr noundef nonnull @.str.137, i32 noundef %2) #57
  unreachable

66:                                               ; preds = %59
  %67 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !193
  %68 = tail call i32 %67(ptr noundef nonnull %63, i32 noundef 123, i32 noundef 771, ptr noundef null) #45
  %69 = load ptr, ptr @tls_SSL_CTX_ctrl, align 8, !tbaa !193
  %70 = tail call i32 %69(ptr noundef nonnull %63, i32 noundef 33, i32 noundef 3, ptr noundef null) #45
  %71 = tail call i64 @rt_file_exists(ptr noundef %0)
  %72 = icmp eq i64 %71, 0
  br i1 %72, label %73, label %75

73:                                               ; preds = %66
  %74 = tail call ptr @rt_join(ptr noundef nonnull @.str.138, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %74, i32 noundef %2) #57
  unreachable

75:                                               ; preds = %66
  %76 = tail call i64 @rt_file_exists(ptr noundef %1)
  %77 = icmp eq i64 %76, 0
  br i1 %77, label %78, label %80

78:                                               ; preds = %75
  %79 = tail call ptr @rt_join(ptr noundef nonnull @.str.139, ptr noundef %1)
  tail call void @rt_fail(ptr noundef %79, i32 noundef %2) #57
  unreachable

80:                                               ; preds = %75
  %81 = load ptr, ptr @tls_SSL_CTX_use_certificate_chain_file, align 8, !tbaa !193
  %82 = tail call i32 %81(ptr noundef nonnull %63, ptr noundef %0) #45
  %83 = icmp eq i32 %82, 1
  br i1 %83, label %86, label %84

84:                                               ; preds = %80
  %85 = tail call ptr @rt_join(ptr noundef %0, ptr noundef nonnull @.str.140)
  tail call void @rt_fail(ptr noundef %85, i32 noundef %2) #57
  unreachable

86:                                               ; preds = %80
  %87 = load ptr, ptr @tls_SSL_CTX_use_PrivateKey_file, align 8, !tbaa !193
  %88 = tail call i32 %87(ptr noundef nonnull %63, ptr noundef %1, i32 noundef 1) #45
  %89 = icmp eq i32 %88, 1
  br i1 %89, label %93, label %90

90:                                               ; preds = %86
  %91 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.141)
  %92 = tail call ptr @rt_join(ptr noundef %91, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %92, i32 noundef %2) #57
  unreachable

93:                                               ; preds = %86
  %94 = load ptr, ptr @tls_SSL_CTX_check_private_key, align 8, !tbaa !193
  %95 = tail call i32 %94(ptr noundef nonnull %63) #45
  %96 = icmp eq i32 %95, 1
  br i1 %96, label %100, label %97

97:                                               ; preds = %93
  %98 = tail call ptr @rt_join(ptr noundef %1, ptr noundef nonnull @.str.142)
  %99 = tail call ptr @rt_join(ptr noundef %98, ptr noundef %0)
  tail call void @rt_fail(ptr noundef %99, i32 noundef %2) #57
  unreachable

100:                                              ; preds = %93
  store ptr %63, ptr @tls_context, align 8, !tbaa !193
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_open(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca %struct.WSAData, align 8
  %5 = alloca %struct.sockaddr_in, align 4
  %6 = alloca i32, align 4
  %7 = alloca [128 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %8 = call i32 @WSAStartup(i16 noundef 514, ptr noundef nonnull %4) #45
  %9 = add i64 %0, -65536
  %10 = icmp ult i64 %9, -65535
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @rt_fail(ptr noundef nonnull @.str.143, i32 noundef %2) #57
  unreachable

12:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %13, i8 0, i64 12, i1 false)
  store i16 2, ptr %5, align 4, !tbaa !294
  %14 = trunc nuw i64 %0 to i16
  %15 = call i16 @htons(i16 noundef %14) #45
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 2
  store i16 %15, ptr %16, align 2, !tbaa !297
  %17 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(10) @.str.144) #45
  %18 = icmp eq i32 %17, 0
  %19 = select i1 %18, ptr @.str.145, ptr %1
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %21 = call i32 @inet_pton(i32 noundef 2, ptr noundef nonnull %19, ptr noundef nonnull %20) #45
  %22 = icmp eq i32 %21, 1
  br i1 %22, label %24, label %23

23:                                               ; preds = %12
  call void @rt_fail(ptr noundef nonnull @.str.146, i32 noundef %2) #57
  unreachable

24:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  store i32 1, ptr %6, align 4, !tbaa !10
  %25 = call i64 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 0) #45
  store i64 %25, ptr @listener, align 8, !tbaa !22
  %26 = call i32 @setsockopt(i64 noundef %25, i32 noundef 65535, i32 noundef -5, ptr noundef nonnull %6, i32 noundef 4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %27 = load i64, ptr @listener, align 8, !tbaa !22
  %28 = icmp eq i64 %27, -1
  br i1 %28, label %36, label %29

29:                                               ; preds = %24
  %30 = call i32 @bind(i64 noundef %27, ptr noundef nonnull %5, i32 noundef 16) #45
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %29
  %33 = load i64, ptr @listener, align 8, !tbaa !22
  %34 = call i32 @listen(i64 noundef %33, i32 noundef 128) #45
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %32, %29, %24
  %37 = trunc nuw nsw i64 %0 to i32
  %38 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 128, ptr noundef nonnull @.str.147, i32 noundef %37)
  call void @rt_fail(ptr noundef nonnull %7, i32 noundef %2) #57
  unreachable

39:                                               ; preds = %32
  %40 = load i64, ptr @listener, align 8, !tbaa !22
  call fastcc void @never_wait(i64 noundef %40)
  %41 = load ptr, ptr @tls_context, align 8, !tbaa !193
  %42 = icmp eq ptr %41, null
  %43 = select i1 %42, ptr @.str.150, ptr @.str.149
  %44 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %1, ptr noundef nonnull dereferenceable(8) @.str.151) #45
  %45 = icmp eq i32 %44, 0
  %46 = select i1 %45, ptr @.str.144, ptr %1
  %47 = trunc nuw nsw i64 %0 to i32
  %48 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 128, ptr noundef nonnull @.str.148, ptr noundef nonnull %43, ptr noundef nonnull %46, i32 noundef %47)
  %49 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %50 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %49)
  %51 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %52 = call i32 @fflush(ptr noundef %51)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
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
define internal fastcc void @never_wait(i64 noundef %0) unnamed_addr #35 {
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  store i32 1, ptr %2, align 4, !tbaa !24
  %3 = call i32 @ioctlsocket(i64 noundef %0, i32 noundef -2147195266, ptr noundef nonnull %2) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @rt_log_requests(i64 noundef %0) local_unnamed_addr #41 {
  %2 = trunc i64 %0 to i8
  %3 = and i8 %2, 1
  store i8 %3, ptr @logs_requests, align 1, !tbaa !32
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_allow_origin(ptr noundef readonly %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = load i8, ptr %0, align 1, !tbaa !21
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = tail call ptr @strpbrk(ptr noundef nonnull %0, ptr noundef nonnull @.str.152) #45
  %7 = icmp eq ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %5, %2
  tail call void @rt_fail(ptr noundef nonnull @.str.153, i32 noundef %1) #57
  unreachable

9:                                                ; preds = %5
  %10 = load ptr, ptr @allowed_origins, align 8, !tbaa !19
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
  %19 = tail call ptr @realloc(ptr noundef %10, i64 noundef %18) #61
  store ptr %19, ptr @allowed_origins, align 8, !tbaa !19
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %14
  tail call fastcc void @out_of_memory() #57
  unreachable

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 %15
  store i8 0, ptr %23, align 1, !tbaa !21
  %24 = tail call ptr @strcat(ptr noundef nonnull dereferenceable(1) %19, ptr noundef nonnull dereferenceable(1) %0) #45
  %25 = tail call i64 @strlen(ptr nonnull dereferenceable(1) %19)
  %26 = getelementptr inbounds i8, ptr %19, i64 %25
  store i16 10, ptr %26, align 1
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcat(ptr noalias noundef returned, ptr noalias noundef readonly captures(none)) local_unnamed_addr #18

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_cookie_value(ptr noundef readonly captures(none) %0) local_unnamed_addr #35 {
  %2 = alloca %struct.Buffer, align 8
  %3 = alloca [4 x i8], align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  br label %4

4:                                                ; preds = %20, %1
  %5 = phi ptr [ %0, %1 ], [ %21, %20 ]
  %6 = load i8, ptr %5, align 1, !tbaa !21
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !225
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %24, label %22

12:                                               ; preds = %4
  %13 = sext i8 %6 to i32
  %14 = call ptr @memchr(ptr nonnull dereferenceable(1) @.str.154, i32 %13, i64 89)
  %15 = icmp eq ptr %14, null
  br i1 %15, label %17, label %16

16:                                               ; preds = %12
  call fastcc void @put(ptr noundef nonnull %2, ptr noundef nonnull %5, i64 noundef 1)
  br label %20

17:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %18 = zext i8 %6 to i32
  %19 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 4, ptr noundef nonnull @.str.155, i32 noundef %18)
  call fastcc void @put_text(ptr noundef nonnull %2, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %20

20:                                               ; preds = %16, %17
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 1
  br label %4, !llvm.loop !298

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
  %5 = load i64, ptr %4, align 8, !tbaa !225
  %6 = add i64 %2, 1
  %7 = add i64 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !299
  %10 = icmp ugt i64 %7, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !216
  br i1 %10, label %12, label %19

12:                                               ; preds = %3
  %13 = shl i64 %7, 1
  store i64 %13, ptr %8, align 8, !tbaa !299
  %14 = tail call ptr @realloc(ptr noundef %11, i64 noundef %13) #61
  store ptr %14, ptr %0, align 8, !tbaa !216
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  %17 = load i64, ptr %4, align 8, !tbaa !225
  br label %19

18:                                               ; preds = %12
  tail call fastcc void @out_of_memory() #57
  unreachable

19:                                               ; preds = %16, %3
  %20 = phi i64 [ %17, %16 ], [ %5, %3 ]
  %21 = phi ptr [ %14, %16 ], [ %11, %3 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %22, ptr align 1 %1, i64 %2, i1 false)
  %23 = load i64, ptr %4, align 8, !tbaa !225
  %24 = add i64 %23, %2
  store i64 %24, ptr %4, align 8, !tbaa !225
  %25 = load ptr, ptr %0, align 8, !tbaa !216
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %24
  store i8 0, ptr %26, align 1, !tbaa !21
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal ptr @rt_next_request(ptr noundef readonly captures(none) %0) local_unnamed_addr #35 {
  %2 = alloca i32, align 4
  %3 = alloca [16384 x i8], align 16
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = load i32, ptr @job_count, align 4, !tbaa !10
  %7 = icmp sgt i32 %6, -1
  br i1 %7, label %79, label %8

8:                                                ; preds = %1
  store i32 0, ptr @job_count, align 4, !tbaa !10
  %9 = load i64, ptr %0, align 8, !tbaa !78
  %10 = add i64 %9, 1
  %11 = tail call ptr @calloc(i64 noundef %10, i64 noundef 24) #62
  store ptr %11, ptr @jobs, align 8, !tbaa !300
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %16

15:                                               ; preds = %8
  tail call fastcc void @out_of_memory() #57
  unreachable

16:                                               ; preds = %76, %13
  %17 = phi i64 [ %77, %76 ], [ %9, %13 ]
  %18 = phi i64 [ %78, %76 ], [ 0, %13 ]
  %19 = icmp slt i64 %18, %17
  br i1 %19, label %20, label %79

20:                                               ; preds = %16
  %21 = load ptr, ptr %14, align 8, !tbaa !79
  %22 = getelementptr inbounds nuw i64, ptr %21, i64 %18
  %23 = load i64, ptr %22, align 8, !tbaa !22
  %24 = inttoptr i64 %23 to ptr
  %25 = tail call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %24, ptr noundef nonnull dereferenceable(7) @.str.351, i64 noundef 6) #45
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %27, label %76

27:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 6
  %29 = call i64 @strtoll(ptr noundef nonnull %28, ptr noundef nonnull %5, i32 noundef 10)
  %30 = load ptr, ptr %5, align 8, !tbaa !19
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
  %51 = load i64, ptr %50, align 8, !tbaa !22
  br label %52

52:                                               ; preds = %49, %44
  %53 = phi i64 [ %35, %44 ], [ %51, %49 ]
  %54 = add nuw nsw i64 %34, 1
  br label %33, !llvm.loop !302

55:                                               ; preds = %37
  %56 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %57 = tail call i32 @fflush(ptr noundef %56)
  %58 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %59 = tail call i32 @fputs(ptr noundef nonnull @.str.360, ptr noundef %58)
  %60 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %61 = tail call i32 @fputs(ptr noundef nonnull %24, ptr noundef %60)
  %62 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %63 = tail call i32 @fputs(ptr noundef nonnull @.str.361, ptr noundef %62)
  tail call void @_Exit(i32 noundef 1) #59
  unreachable

64:                                               ; preds = %37
  %65 = load ptr, ptr @jobs, align 8, !tbaa !300
  %66 = load i32, ptr @job_count, align 4, !tbaa !10
  %67 = add nsw i32 %66, 1
  store i32 %67, ptr @job_count, align 4, !tbaa !10
  %68 = sext i32 %66 to i64
  %69 = getelementptr inbounds %struct.Job, ptr %65, i64 %68
  %70 = mul nsw i64 %35, %39
  %71 = tail call i64 @_time64(ptr noundef null) #45
  %72 = add nsw i64 %71, %70
  store ptr %24, ptr %69, align 8, !tbaa !19
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 8
  store i64 %70, ptr %73, align 8, !tbaa !22
  %74 = getelementptr inbounds nuw i8, ptr %69, i64 16
  store i64 %72, ptr %74, align 8, !tbaa !22
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  %75 = load i64, ptr %0, align 8, !tbaa !78
  br label %76

76:                                               ; preds = %64, %20
  %77 = phi i64 [ %17, %20 ], [ %75, %64 ]
  %78 = add nuw nsw i64 %18, 1
  br label %16, !llvm.loop !303

79:                                               ; preds = %16, %1
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %81

81:                                               ; preds = %829, %79
  store ptr null, ptr @asking, align 8, !tbaa !304
  br label %82

82:                                               ; preds = %731, %81
  %83 = phi i32 [ 0, %81 ], [ %732, %731 ]
  %84 = load i32, ptr @connection_count, align 4, !tbaa !10
  %85 = icmp slt i32 %83, %84
  br i1 %85, label %86, label %733

86:                                               ; preds = %82
  %87 = load i32, ptr @next_turn, align 4, !tbaa !10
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
  %98 = load i64, ptr %92, align 8, !tbaa !306
  %99 = icmp eq i64 %98, 0
  br i1 %99, label %100, label %731

100:                                              ; preds = %97
  %101 = load i64, ptr %94, align 16, !tbaa !308
  %102 = icmp eq i64 %101, 0
  br i1 %102, label %731, label %103

103:                                              ; preds = %100
  %104 = load i8, ptr %95, align 8, !tbaa !309, !range !237, !noundef !238
  %105 = trunc nuw i8 %104 to i1
  br i1 %105, label %552, label %106

106:                                              ; preds = %103
  %107 = load ptr, ptr %93, align 8, !tbaa !310
  %108 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %107, ptr noundef nonnull dereferenceable(1) @.str.362) #45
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
  %127 = call i64 @strcspn(ptr noundef %126, ptr noundef nonnull @.str.363)
  %128 = icmp eq i64 %127, 0
  br i1 %128, label %133, label %129

129:                                              ; preds = %124
  %130 = getelementptr inbounds nuw i8, ptr %126, i64 %127
  %131 = load i8, ptr %130, align 1, !tbaa !21
  %132 = icmp eq i8 %131, 32
  br i1 %132, label %134, label %133

133:                                              ; preds = %129, %124
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

134:                                              ; preds = %129
  %135 = getelementptr inbounds nuw i8, ptr %130, i64 1
  %136 = call i64 @strcspn(ptr noundef nonnull %135, ptr noundef nonnull @.str.363)
  %137 = load i8, ptr %135, align 1, !tbaa !21
  %138 = icmp eq i8 %137, 47
  br i1 %138, label %139, label %143

139:                                              ; preds = %134
  %140 = getelementptr inbounds nuw i8, ptr %135, i64 %136
  %141 = load i8, ptr %140, align 1, !tbaa !21
  %142 = icmp eq i8 %141, 32
  br i1 %142, label %144, label %143

143:                                              ; preds = %139, %134
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr %140, i64 1
  %146 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.364, i64 noundef 10) #45
  %147 = icmp eq i32 %146, 0
  br i1 %147, label %152, label %148

148:                                              ; preds = %144
  %149 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %145, ptr noundef nonnull dereferenceable(11) @.str.365, i64 noundef 10) #45
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %152, label %151

151:                                              ; preds = %148
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

152:                                              ; preds = %148, %144
  %153 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef zeroext true)
  %154 = call fastcc ptr @copy_part(ptr noundef nonnull %126, i64 noundef %127)
  store ptr %154, ptr %153, align 8, !tbaa !311
  %155 = getelementptr inbounds nuw i8, ptr %153, i64 16
  store ptr @.str.9, ptr %155, align 8, !tbaa !314
  %156 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %157 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %156, ptr %157, align 8, !tbaa !315
  %158 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 32
  store ptr %158, ptr %159, align 8, !tbaa !316
  %160 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %161 = getelementptr inbounds nuw i8, ptr %153, i64 40
  store ptr %160, ptr %161, align 8, !tbaa !317
  %162 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %163 = getelementptr inbounds nuw i8, ptr %153, i64 56
  store ptr %162, ptr %163, align 8, !tbaa !318
  %164 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %165 = getelementptr inbounds nuw i8, ptr %153, i64 64
  store ptr %164, ptr %165, align 8, !tbaa !319
  %166 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  %167 = getelementptr inbounds nuw i8, ptr %153, i64 72
  store ptr %166, ptr %167, align 8, !tbaa !320
  br label %168

168:                                              ; preds = %175, %152
  %169 = phi i64 [ 0, %152 ], [ %176, %175 ]
  %170 = icmp eq i64 %169, %136
  br i1 %170, label %177, label %171

171:                                              ; preds = %168
  %172 = getelementptr inbounds nuw i8, ptr %135, i64 %169
  %173 = load i8, ptr %172, align 1, !tbaa !21
  %174 = icmp eq i8 %173, 63
  br i1 %174, label %177, label %175

175:                                              ; preds = %171
  %176 = add i64 %169, 1
  br label %168, !llvm.loop !321

177:                                              ; preds = %171, %168
  %178 = phi i64 [ %169, %171 ], [ %136, %168 ]
  %179 = icmp ult i64 %178, %136
  %180 = call fastcc ptr @copy_part(ptr noundef nonnull %135, i64 noundef %178)
  %181 = getelementptr inbounds nuw i8, ptr %153, i64 8
  store ptr %180, ptr %181, align 8, !tbaa !322
  br i1 %179, label %182, label %190

182:                                              ; preds = %177
  %183 = getelementptr inbounds nuw i8, ptr %135, i64 %178
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 1
  %185 = xor i64 %178, -1
  %186 = add i64 %136, %185
  %187 = load ptr, ptr %159, align 8, !tbaa !316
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
  %196 = load i8, ptr %193, align 1, !tbaa !21
  %197 = icmp eq i8 %196, 0
  br i1 %197, label %259, label %198

198:                                              ; preds = %192
  %199 = call i64 @strcspn(ptr noundef nonnull %193, ptr noundef nonnull @.str.133)
  br label %200

200:                                              ; preds = %207, %198
  %201 = phi i64 [ 0, %198 ], [ %208, %207 ]
  %202 = icmp eq i64 %201, %199
  br i1 %202, label %218, label %203

203:                                              ; preds = %200
  %204 = getelementptr inbounds nuw i8, ptr %193, i64 %201
  %205 = load i8, ptr %204, align 1, !tbaa !21
  %206 = icmp eq i8 %205, 58
  br i1 %206, label %209, label %207

207:                                              ; preds = %203
  %208 = add i64 %201, 1
  br label %200, !llvm.loop !323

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
  %230 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(18) @.str.366) #45
  %231 = icmp eq i32 %230, 0
  br i1 %231, label %232, label %233

232:                                              ; preds = %229
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 501)
  br label %552

233:                                              ; preds = %229
  %234 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %221, ptr noundef nonnull dereferenceable(15) @.str.367) #45
  %235 = icmp eq i32 %234, 0
  br i1 %235, label %236, label %251

236:                                              ; preds = %233
  br i1 %195, label %245, label %237

237:                                              ; preds = %236
  %238 = load i8, ptr %226, align 1, !tbaa !21
  %239 = icmp eq i8 %238, 0
  br i1 %239, label %245, label %240

240:                                              ; preds = %237
  %241 = call i64 @strspn(ptr noundef nonnull %226, ptr noundef nonnull @.str.237) #45
  %242 = getelementptr inbounds nuw i8, ptr %226, i64 %241
  %243 = load i8, ptr %242, align 1, !tbaa !21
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
  %254 = load ptr, ptr %161, align 8, !tbaa !317
  %255 = ptrtoint ptr %221 to i64
  %256 = ptrtoint ptr %226 to i64
  %257 = call ptr @rt_map_place(ptr noundef %254, i64 noundef %255)
  store i64 %256, ptr %257, align 8, !tbaa !22
  %258 = getelementptr i8, ptr %211, i64 2
  br label %192, !llvm.loop !324

259:                                              ; preds = %192
  %260 = icmp ugt i64 %194, 10485760
  br i1 %260, label %261, label %262

261:                                              ; preds = %259
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 413)
  br label %552

262:                                              ; preds = %259
  %263 = load i64, ptr %94, align 16, !tbaa !308
  %264 = add nuw nsw i64 %194, %121
  %265 = icmp ult i64 %263, %264
  br i1 %265, label %266, label %279

266:                                              ; preds = %262
  %267 = load ptr, ptr %161, align 8, !tbaa !317
  %268 = call i64 @rt_map_get_or(ptr noundef %267, i64 noundef ptrtoint (ptr @.str.368 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %269 = inttoptr i64 %268 to ptr
  %270 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %269, ptr noundef nonnull dereferenceable(13) @.str.369) #45
  %271 = icmp eq i32 %270, 0
  %272 = icmp eq i64 %263, %121
  %273 = and i1 %272, %271
  br i1 %273, label %274, label %552

274:                                              ; preds = %266
  %275 = load i64, ptr %92, align 8, !tbaa !306
  %276 = icmp eq i64 %275, 0
  br i1 %276, label %277, label %555

277:                                              ; preds = %274
  %278 = getelementptr inbounds nuw i8, ptr %91, i64 32
  call fastcc void @put_text(ptr noundef nonnull %278, ptr noundef nonnull @.str.370)
  br label %552

279:                                              ; preds = %262, %284
  %280 = phi i64 [ %292, %284 ], [ 0, %262 ]
  %281 = load i32, ptr @upload_count, align 4, !tbaa !10
  %282 = sext i32 %281 to i64
  %283 = icmp slt i64 %280, %282
  br i1 %283, label %284, label %293

284:                                              ; preds = %279
  %285 = load ptr, ptr @upload_files, align 8, !tbaa !172
  %286 = getelementptr inbounds nuw ptr, ptr %285, i64 %280
  %287 = load ptr, ptr %286, align 8, !tbaa !19
  %288 = call i64 @rt_delete_file(ptr noundef %287)
  %289 = load ptr, ptr @upload_files, align 8, !tbaa !172
  %290 = getelementptr inbounds nuw ptr, ptr %289, i64 %280
  %291 = load ptr, ptr %290, align 8, !tbaa !19
  call void @free(ptr noundef %291)
  %292 = add nuw nsw i64 %280, 1
  br label %279, !llvm.loop !325

293:                                              ; preds = %279
  store i32 0, ptr @upload_count, align 4, !tbaa !10
  %294 = load ptr, ptr %161, align 8, !tbaa !317
  %295 = call i64 @rt_map_get_or(ptr noundef %294, i64 noundef ptrtoint (ptr @.str.371 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %296 = inttoptr i64 %295 to ptr
  %297 = load ptr, ptr %163, align 8, !tbaa !318
  br label %298

298:                                              ; preds = %349, %293
  %299 = phi ptr [ %296, %293 ], [ %350, %349 ]
  %300 = load i8, ptr %299, align 1, !tbaa !21
  %301 = icmp eq i8 %300, 0
  br i1 %301, label %351, label %302

302:                                              ; preds = %298
  %303 = call i64 @strspn(ptr noundef nonnull %299, ptr noundef nonnull @.str.382) #45
  %304 = getelementptr inbounds nuw i8, ptr %299, i64 %303
  %305 = call i64 @strcspn(ptr noundef nonnull %304, ptr noundef nonnull @.str.383)
  br label %306

306:                                              ; preds = %313, %302
  %307 = phi i64 [ 0, %302 ], [ %314, %313 ]
  %308 = icmp eq i64 %307, %305
  br i1 %308, label %349, label %309

309:                                              ; preds = %306
  %310 = getelementptr inbounds nuw i8, ptr %304, i64 %307
  %311 = load i8, ptr %310, align 1, !tbaa !21
  %312 = icmp eq i8 %311, 61
  br i1 %312, label %315, label %313

313:                                              ; preds = %309
  %314 = add i64 %307, 1
  br label %306, !llvm.loop !326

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
  %327 = load i8, ptr %323, align 1, !tbaa !21
  %328 = icmp eq i8 %327, 34
  br i1 %328, label %329, label %338

329:                                              ; preds = %326
  %330 = getelementptr i8, ptr %323, i64 %324
  %331 = getelementptr i8, ptr %330, i64 -1
  %332 = load i8, ptr %331, align 1, !tbaa !21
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
  store i64 %347, ptr %348, align 8, !tbaa !22
  br label %349

349:                                              ; preds = %306, %338, %315
  %350 = getelementptr inbounds nuw i8, ptr %304, i64 %305
  br label %298, !llvm.loop !327

351:                                              ; preds = %298
  %352 = load ptr, ptr @tls_context, align 8, !tbaa !193
  %353 = icmp eq ptr %352, null
  %354 = load ptr, ptr %161, align 8, !tbaa !317
  br i1 %353, label %355, label %363

355:                                              ; preds = %351
  %356 = call i64 @rt_map_get_or(ptr noundef %354, i64 noundef ptrtoint (ptr @.str.372 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %357 = inttoptr i64 %356 to ptr
  %358 = call ptr @rt_lower(ptr noundef %357)
  %359 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %358, ptr noundef nonnull dereferenceable(6) @.str.149) #45
  %360 = icmp eq i32 %359, 0
  %361 = zext i1 %360 to i8
  %362 = load ptr, ptr %161, align 8, !tbaa !317
  br label %363

363:                                              ; preds = %355, %351
  %364 = phi ptr [ %354, %351 ], [ %362, %355 ]
  %365 = phi i8 [ 1, %351 ], [ %361, %355 ]
  store i8 %365, ptr @through_https, align 1, !tbaa !32
  %366 = call i64 @rt_map_get_or(ptr noundef %364, i64 noundef ptrtoint (ptr @.str.374 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %367 = inttoptr i64 %366 to ptr
  %368 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @wished_tag, i64 noundef 128, ptr noundef nonnull @.str.373, ptr noundef %367)
  %369 = load ptr, ptr %161, align 8, !tbaa !317
  %370 = call i64 @rt_map_get_or(ptr noundef %369, i64 noundef ptrtoint (ptr @.str.375 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %371 = inttoptr i64 %370 to ptr
  %372 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asking_origin, i64 noundef 256, ptr noundef nonnull @.str.373, ptr noundef %371)
  %373 = load ptr, ptr %153, align 8, !tbaa !311
  %374 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_method, i64 noundef 16, ptr noundef nonnull @.str.373, ptr noundef %373)
  %375 = load ptr, ptr %181, align 8, !tbaa !322
  %376 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull @asked_path, i64 noundef 200, ptr noundef nonnull @.str.373, ptr noundef %375)
  %377 = call i64 @GetTickCount64() #45
  store i64 %377, ptr @asked_at, align 8, !tbaa !22
  %378 = load ptr, ptr %161, align 8, !tbaa !317
  %379 = call i64 @rt_map_get_or(ptr noundef %378, i64 noundef ptrtoint (ptr @.str.100 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %380 = inttoptr i64 %379 to ptr
  %381 = call ptr @rt_lower(ptr noundef %380)
  store ptr @.str.9, ptr %155, align 8, !tbaa !314
  %382 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(20) @.str.376, i64 noundef 19) #45
  %383 = icmp eq i32 %382, 0
  br i1 %383, label %384, label %521

384:                                              ; preds = %363
  %385 = call fastcc ptr @header_part(ptr noundef %380, ptr noundef nonnull @.str.377)
  %386 = icmp eq ptr %385, null
  br i1 %386, label %520, label %387

387:                                              ; preds = %384
  %388 = load i8, ptr %385, align 1, !tbaa !21
  %389 = icmp eq i8 %388, 0
  br i1 %389, label %520, label %390

390:                                              ; preds = %387
  %391 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %392 = call ptr @rt_join(ptr noundef nonnull @.str.384, ptr noundef nonnull readonly %385)
  %393 = call ptr @rt_join(ptr noundef nonnull @.str.385, ptr noundef nonnull readonly %385)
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
  %407 = call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.384, i64 noundef 2)
  %408 = icmp eq i32 %407, 0
  br i1 %408, label %543, label %409

409:                                              ; preds = %406
  %410 = call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %402, ptr noundef nonnull dereferenceable(2) @.str.133, i64 noundef 2)
  %411 = icmp eq i32 %410, 0
  br i1 %411, label %412, label %520

412:                                              ; preds = %409
  %413 = getelementptr inbounds nuw i8, ptr %402, i64 2
  %414 = ptrtoint ptr %413 to i64
  %415 = sub i64 %400, %414
  %416 = call fastcc ptr @find_bytes(ptr noundef nonnull %413, i64 noundef %415, ptr noundef nonnull @.str.362)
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
  %432 = phi ptr [ %469, %468 ], [ @.str.379, %424 ]
  %433 = phi ptr [ %470, %468 ], [ @.str.9, %424 ]
  %434 = load i8, ptr %431, align 1, !tbaa !21
  %435 = icmp eq i8 %434, 0
  br i1 %435, label %436, label %442

436:                                              ; preds = %430
  %437 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.387)
  %438 = call fastcc ptr @header_part(ptr noundef %433, ptr noundef nonnull @.str.388)
  %439 = ptrtoint ptr %428 to i64
  %440 = sub i64 %439, %426
  %441 = icmp eq ptr %437, null
  br i1 %441, label %520, label %474

442:                                              ; preds = %430
  %443 = call i64 @strcspn(ptr noundef nonnull %431, ptr noundef nonnull @.str.133)
  br label %444

444:                                              ; preds = %451, %442
  %445 = phi i64 [ 0, %442 ], [ %452, %451 ]
  %446 = icmp eq i64 %445, %443
  br i1 %446, label %468, label %447

447:                                              ; preds = %444
  %448 = getelementptr inbounds nuw i8, ptr %431, i64 %445
  %449 = load i8, ptr %448, align 1, !tbaa !21
  %450 = icmp eq i8 %449, 58
  br i1 %450, label %453, label %451

451:                                              ; preds = %447
  %452 = add i64 %445, 1
  br label %444, !llvm.loop !328

453:                                              ; preds = %447
  %454 = getelementptr inbounds nuw i8, ptr %431, i64 %445
  %455 = call fastcc ptr @copy_part(ptr noundef nonnull %431, i64 noundef %445)
  %456 = call ptr @rt_lower(ptr noundef %455)
  %457 = getelementptr inbounds nuw i8, ptr %454, i64 1
  %458 = xor i64 %445, -1
  %459 = add i64 %443, %458
  %460 = call fastcc ptr @copy_part(ptr noundef nonnull %457, i64 noundef %459)
  %461 = call ptr @rt_trim(ptr noundef %460)
  %462 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(20) @.str.386) #45
  %463 = icmp eq i32 %462, 0
  br i1 %463, label %468, label %464

464:                                              ; preds = %453
  %465 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %456, ptr noundef nonnull dereferenceable(13) @.str.100) #45
  %466 = icmp eq i32 %465, 0
  %467 = select i1 %466, ptr %461, ptr %432
  br label %468

468:                                              ; preds = %444, %464, %453
  %469 = phi ptr [ %467, %464 ], [ %432, %453 ], [ %432, %444 ]
  %470 = phi ptr [ %433, %464 ], [ %461, %453 ], [ %433, %444 ]
  %471 = getelementptr inbounds nuw i8, ptr %431, i64 %443
  %472 = call i64 @strspn(ptr noundef nonnull %471, ptr noundef nonnull @.str.133) #45
  %473 = getelementptr inbounds nuw i8, ptr %471, i64 %472
  br label %430, !llvm.loop !329

474:                                              ; preds = %436
  %475 = icmp eq ptr %438, null
  br i1 %475, label %508, label %476

476:                                              ; preds = %474, %488
  %477 = phi ptr [ %489, %488 ], [ %438, %474 ]
  %478 = phi ptr [ %490, %488 ], [ %438, %474 ]
  %479 = load i8, ptr %478, align 1, !tbaa !21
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
  br label %476, !llvm.loop !330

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
  %506 = load ptr, ptr %167, align 8, !tbaa !320
  %507 = ptrtoint ptr %503 to i64
  call void @rt_list_add(ptr noundef %506, i64 noundef %507)
  br label %517

508:                                              ; preds = %474
  %509 = call fastcc ptr @copy_part(ptr noundef nonnull %425, i64 noundef %440)
  %510 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %509) #45
  %511 = icmp eq i64 %510, %440
  br i1 %511, label %512, label %520

512:                                              ; preds = %508
  %513 = load ptr, ptr %165, align 8, !tbaa !319
  %514 = ptrtoint ptr %437 to i64
  %515 = ptrtoint ptr %509 to i64
  %516 = call ptr @rt_map_place(ptr noundef %513, i64 noundef %514)
  store i64 %515, ptr %516, align 8, !tbaa !22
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
  store ptr %523, ptr %155, align 8, !tbaa !314
  %527 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %381, ptr noundef nonnull dereferenceable(34) @.str.378, i64 noundef 33) #45
  %528 = icmp eq i32 %527, 0
  br i1 %528, label %529, label %543

529:                                              ; preds = %526
  %530 = load ptr, ptr %165, align 8, !tbaa !319
  %531 = call fastcc zeroext i1 @read_pairs(ptr noundef nonnull %523, i64 noundef %194, ptr noundef %530)
  br i1 %531, label %543, label %532

532:                                              ; preds = %529
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 400)
  br label %552

533:                                              ; preds = %521
  %534 = load i8, ptr %380, align 1, !tbaa !21
  %535 = icmp eq i8 %534, 0
  %536 = select i1 %535, ptr @.str.379, ptr %380
  %537 = call fastcc ptr @keep_upload(ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.9, ptr noundef nonnull %536, ptr noundef nonnull %522, i64 noundef %194)
  %538 = icmp eq ptr %537, null
  br i1 %538, label %539, label %540

539:                                              ; preds = %533
  call fastcc void @refused(ptr noundef nonnull %91, i32 noundef 500)
  br label %552

540:                                              ; preds = %533
  %541 = load ptr, ptr %167, align 8, !tbaa !320
  %542 = ptrtoint ptr %537 to i64
  call void @rt_list_add(ptr noundef %541, i64 noundef %542)
  br label %543

543:                                              ; preds = %406, %540, %529, %526
  %544 = load ptr, ptr %161, align 8, !tbaa !317
  %545 = call i64 @rt_map_get_or(ptr noundef %544, i64 noundef ptrtoint (ptr @.str.380 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %546 = inttoptr i64 %545 to ptr
  %547 = call ptr @rt_lower(ptr noundef %546)
  br i1 %147, label %556, label %548

548:                                              ; preds = %543
  %549 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %547, ptr noundef nonnull dereferenceable(1) @.str.381) #45
  %550 = icmp ne ptr %549, null
  %551 = zext i1 %550 to i8
  br label %556

552:                                              ; preds = %103, %116, %112, %113, %123, %133, %143, %151, %189, %261, %539, %266, %277, %532, %520, %218, %245, %232, %228
  %553 = load i64, ptr %92, align 8, !tbaa !306
  %554 = icmp eq i64 %553, 0
  br i1 %554, label %731, label %555

555:                                              ; preds = %274, %552
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %731

556:                                              ; preds = %548, %543
  %557 = phi i8 [ 1, %543 ], [ %551, %548 ]
  store i8 %557, ptr %95, align 8, !tbaa !309
  %558 = getelementptr inbounds nuw i8, ptr %107, i64 %121
  %559 = getelementptr inbounds nuw i8, ptr %558, i64 %194
  %560 = load i64, ptr %94, align 16, !tbaa !308
  %561 = sub i64 %560, %264
  %562 = add i64 %561, 1
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %107, ptr nonnull align 1 %559, i64 %562, i1 false)
  %563 = load i64, ptr %94, align 16, !tbaa !308
  %564 = sub i64 %563, %264
  store i64 %564, ptr %94, align 16, !tbaa !308
  store ptr %91, ptr @asking, align 8, !tbaa !304
  %565 = load ptr, ptr %153, align 8, !tbaa !311
  %566 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(5) @.str.123) #45
  %567 = icmp eq i32 %566, 0
  %568 = zext i1 %567 to i8
  store i8 %568, ptr @asking_head, align 1, !tbaa !32
  store i32 %96, ptr @next_turn, align 4, !tbaa !10
  %569 = load ptr, ptr %161, align 8, !tbaa !317
  %570 = call i64 @rt_map_get_or(ptr noundef %569, i64 noundef ptrtoint (ptr @.str.156 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %571 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %565, ptr noundef nonnull dereferenceable(8) @.str.157) #45
  %572 = icmp eq i32 %571, 0
  br i1 %572, label %574, label %573

573:                                              ; preds = %578, %574, %556
  br label %596

574:                                              ; preds = %556
  %575 = inttoptr i64 %570 to ptr
  %576 = load i8, ptr %575, align 1, !tbaa !21
  %577 = icmp eq i8 %576, 0
  br i1 %577, label %573, label %578

578:                                              ; preds = %574
  %579 = call fastcc ptr @allowed_origin()
  %580 = icmp eq ptr %579, null
  br i1 %580, label %573, label %581

581:                                              ; preds = %578
  %582 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %583 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.158 to i64))
  store i64 ptrtoint (ptr @.str.159 to i64), ptr %583, align 8, !tbaa !22
  %584 = load ptr, ptr %161, align 8, !tbaa !317
  %585 = call i64 @rt_map_get_or(ptr noundef %584, i64 noundef ptrtoint (ptr @.str.160 to i64), i64 noundef ptrtoint (ptr @.str.9 to i64))
  %586 = inttoptr i64 %585 to ptr
  %587 = load i8, ptr %586, align 1, !tbaa !21
  %588 = icmp eq i8 %587, 0
  br i1 %588, label %594, label %589

589:                                              ; preds = %581
  %590 = call ptr @strpbrk(ptr noundef nonnull %586, ptr noundef nonnull @.str.133) #45
  %591 = icmp eq ptr %590, null
  br i1 %591, label %592, label %594

592:                                              ; preds = %589
  %593 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.161 to i64))
  store i64 %585, ptr %593, align 8, !tbaa !22
  br label %594

594:                                              ; preds = %592, %589, %581
  %595 = call ptr @rt_map_place(ptr noundef %582, i64 noundef ptrtoint (ptr @.str.162 to i64))
  store i64 ptrtoint (ptr @.str.163 to i64), ptr %595, align 8, !tbaa !22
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
  %603 = load i64, ptr %0, align 8, !tbaa !78
  %604 = icmp slt i64 %601, %603
  br i1 %604, label %605, label %725

605:                                              ; preds = %600
  %606 = load ptr, ptr %80, align 8, !tbaa !79
  %607 = getelementptr inbounds nuw i64, ptr %606, i64 %601
  %608 = load i64, ptr %607, align 8, !tbaa !22
  %609 = inttoptr i64 %608 to ptr
  %610 = call i64 @strcspn(ptr noundef %609, ptr noundef nonnull @.str.18)
  %611 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.402) #45
  %612 = icmp eq ptr %611, null
  br i1 %612, label %613, label %617

613:                                              ; preds = %605
  %614 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(1) @.str.403) #45
  %615 = icmp ne ptr %614, null
  %616 = zext i1 %615 to i32
  br label %617

617:                                              ; preds = %613, %605
  %618 = phi i32 [ %616, %613 ], [ 2, %605 ]
  %619 = icmp eq i32 %618, %597
  br i1 %619, label %620, label %721

620:                                              ; preds = %617
  %621 = getelementptr inbounds nuw i8, ptr %609, i64 %610
  %622 = load i8, ptr %621, align 1, !tbaa !21
  %623 = icmp eq i8 %622, 0
  br i1 %623, label %721, label %624

624:                                              ; preds = %620
  %625 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %609, ptr noundef nonnull dereferenceable(7) @.str.351, i64 noundef 6) #45
  %626 = icmp eq i32 %625, 0
  br i1 %626, label %721, label %627

627:                                              ; preds = %624
  %628 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %629 = load ptr, ptr %181, align 8, !tbaa !322
  br label %630

630:                                              ; preds = %675, %627
  %631 = phi ptr [ %629, %627 ], [ %683, %675 ]
  %632 = phi ptr [ %621, %627 ], [ %676, %675 ]
  %633 = getelementptr inbounds nuw i8, ptr %632, i64 1
  %634 = call i64 @strcspn(ptr noundef nonnull %633, ptr noundef nonnull @.str.404)
  %635 = call i64 @strcspn(ptr noundef %631, ptr noundef nonnull @.str.404)
  %636 = call fastcc ptr @decoded(ptr noundef %631, i64 noundef %635, i1 noundef zeroext false)
  %637 = icmp eq ptr %636, null
  br i1 %637, label %721, label %638

638:                                              ; preds = %630
  %639 = icmp ugt i64 %634, 1
  br i1 %639, label %640, label %669

640:                                              ; preds = %638
  %641 = load i8, ptr %633, align 1, !tbaa !21
  switch i8 %641, label %669 [
    i8 42, label %642
    i8 58, label %660
  ]

642:                                              ; preds = %640
  %643 = getelementptr inbounds nuw i8, ptr %633, i64 %634
  %644 = load i8, ptr %643, align 1, !tbaa !21
  %645 = icmp eq i8 %644, 0
  br i1 %645, label %646, label %669

646:                                              ; preds = %642
  %647 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %631) #45
  %648 = call fastcc ptr @decoded(ptr noundef nonnull %631, i64 noundef %647, i1 noundef zeroext false)
  %649 = icmp eq ptr %648, null
  br i1 %649, label %721, label %650

650:                                              ; preds = %646
  %651 = load i8, ptr %648, align 1, !tbaa !21
  %652 = icmp eq i8 %651, 0
  br i1 %652, label %721, label %653

653:                                              ; preds = %650
  %654 = getelementptr inbounds nuw i8, ptr %632, i64 2
  %655 = add i64 %634, -1
  %656 = call fastcc ptr @copy_part(ptr noundef nonnull %654, i64 noundef %655)
  %657 = ptrtoint ptr %656 to i64
  %658 = ptrtoint ptr %648 to i64
  %659 = call ptr @rt_map_place(ptr noundef %628, i64 noundef %657)
  store i64 %658, ptr %659, align 8, !tbaa !22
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
  store i64 %667, ptr %668, align 8, !tbaa !22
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
  %678 = load i8, ptr %676, align 1, !tbaa !21
  %679 = icmp eq i8 %678, 0
  %680 = load i8, ptr %677, align 1, !tbaa !21
  %681 = icmp eq i8 %680, 0
  %682 = select i1 %679, i1 true, i1 %681
  %683 = getelementptr inbounds nuw i8, ptr %677, i64 1
  br i1 %682, label %684, label %630

684:                                              ; preds = %675
  %685 = icmp eq i8 %678, %680
  br i1 %685, label %686, label %721

686:                                              ; preds = %684, %653
  %687 = load i8, ptr @asking_head, align 1, !tbaa !32, !range !237, !noundef !238
  %688 = trunc nuw i8 %687 to i1
  br i1 %688, label %691, label %689

689:                                              ; preds = %686
  %690 = load ptr, ptr %153, align 8, !tbaa !311
  br label %691

691:                                              ; preds = %689, %686
  %692 = phi ptr [ %690, %689 ], [ @.str.99, %686 ]
  %693 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %692) #45
  %694 = icmp eq i64 %693, %610
  br i1 %694, label %695, label %721

695:                                              ; preds = %691
  %696 = call i32 @strncmp(ptr noundef nonnull %692, ptr noundef nonnull %609, i64 noundef %610) #45
  %697 = icmp eq i32 %696, 0
  br i1 %697, label %698, label %721

698:                                              ; preds = %695
  %699 = getelementptr inbounds nuw i8, ptr %153, i64 24
  store ptr %628, ptr %699, align 8, !tbaa !315
  %700 = call i64 @rt_map_find(ptr noundef %628, i64 noundef ptrtoint (ptr @.str.59 to i64))
  %701 = icmp sgt i64 %700, -1
  br i1 %701, label %702, label %724

702:                                              ; preds = %698
  %703 = getelementptr inbounds nuw i8, ptr %628, i64 24
  %704 = load ptr, ptr %703, align 8, !tbaa !115
  %705 = getelementptr inbounds nuw %struct.Entry, ptr %704, i64 %700
  %706 = getelementptr inbounds nuw i8, ptr %705, i64 8
  %707 = load i64, ptr %706, align 8, !tbaa !127
  %708 = inttoptr i64 %707 to ptr
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %709 = call i64 @strtoll(ptr noundef %708, ptr noundef nonnull %4, i32 noundef 10)
  %710 = load i8, ptr %708, align 1, !tbaa !21
  %711 = add i8 %710, -48
  %712 = icmp ult i8 %711, 10
  br i1 %712, label %713, label %718

713:                                              ; preds = %702
  %714 = load ptr, ptr %4, align 8, !tbaa !19
  %715 = load i8, ptr %714, align 1, !tbaa !21
  %716 = icmp eq i8 %715, 0
  %717 = select i1 %716, i64 %709, i64 0
  br label %718

718:                                              ; preds = %713, %702
  %719 = phi i64 [ 0, %702 ], [ %717, %713 ]
  %720 = getelementptr inbounds nuw i8, ptr %153, i64 48
  store i64 %719, ptr %720, align 8, !tbaa !331
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %724

721:                                              ; preds = %672, %669, %660, %630, %695, %691, %684, %650, %646, %624, %620, %617
  %722 = phi i32 [ %602, %617 ], [ 405, %695 ], [ 405, %691 ], [ %602, %684 ], [ %602, %620 ], [ %602, %624 ], [ %602, %646 ], [ %602, %650 ], [ %602, %630 ], [ %602, %660 ], [ %602, %669 ], [ %602, %672 ]
  %723 = add nuw nsw i64 %601, 1
  br label %600, !llvm.loop !332

724:                                              ; preds = %698, %718
  store ptr %609, ptr @route, align 8, !tbaa !19
  br label %965

725:                                              ; preds = %600
  %726 = add nuw nsw i32 %597, 1
  br label %596, !llvm.loop !333

727:                                              ; preds = %596
  %728 = zext nneg i32 %598 to i64
  %729 = call fastcc ptr @reason(i64 noundef %728)
  call fastcc void @answer(ptr noundef nonnull %91, i64 noundef %728, ptr noundef nonnull %729, ptr noundef null)
  br label %730

730:                                              ; preds = %594, %727
  store ptr null, ptr @asking, align 8, !tbaa !304
  call fastcc void @send_out(ptr noundef nonnull %91)
  br label %97

731:                                              ; preds = %100, %97, %552, %555
  %732 = add nuw nsw i32 %83, 1
  br label %82, !llvm.loop !334

733:                                              ; preds = %82
  %734 = call i64 @_time64(ptr noundef null) #45
  %735 = load i32, ptr @job_count, align 4, !tbaa !10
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
  %745 = load i64, ptr %744, align 8, !tbaa !335
  %746 = icmp slt i64 %734, %745
  %747 = add nuw nsw i64 %740, 1
  br i1 %746, label %739, label %748, !llvm.loop !337

748:                                              ; preds = %742
  %749 = getelementptr inbounds nuw i8, ptr %743, i64 16
  %750 = getelementptr inbounds nuw i8, ptr %743, i64 8
  %751 = load i64, ptr %750, align 8, !tbaa !338
  %752 = add nsw i64 %751, %734
  store i64 %752, ptr %749, align 8, !tbaa !335
  %753 = call fastcc ptr @rt_alloc(i64 noundef 80, i1 noundef zeroext true)
  %754 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %755 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %756 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %757 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %758 = call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %759 = call ptr @rt_list(i64 noundef 0, i64 noundef 1)
  store ptr @.str.426, ptr %753, align 8, !tbaa !19
  %760 = getelementptr inbounds nuw i8, ptr %753, i64 8
  store ptr @.str.9, ptr %760, align 8, !tbaa !19
  %761 = getelementptr inbounds nuw i8, ptr %753, i64 16
  store ptr @.str.9, ptr %761, align 8, !tbaa !19
  %762 = getelementptr inbounds nuw i8, ptr %753, i64 24
  store ptr %754, ptr %762, align 8, !tbaa !339
  %763 = getelementptr inbounds nuw i8, ptr %753, i64 32
  store ptr %755, ptr %763, align 8, !tbaa !339
  %764 = getelementptr inbounds nuw i8, ptr %753, i64 40
  store ptr %756, ptr %764, align 8, !tbaa !339
  %765 = getelementptr inbounds nuw i8, ptr %753, i64 48
  store i64 0, ptr %765, align 8, !tbaa !22
  %766 = getelementptr inbounds nuw i8, ptr %753, i64 56
  store ptr %757, ptr %766, align 8, !tbaa !339
  %767 = getelementptr inbounds nuw i8, ptr %753, i64 64
  store ptr %758, ptr %767, align 8, !tbaa !339
  %768 = getelementptr inbounds nuw i8, ptr %753, i64 72
  store ptr %759, ptr %768, align 8, !tbaa !340
  %769 = load ptr, ptr @jobs, align 8, !tbaa !300
  %770 = getelementptr inbounds nuw %struct.Job, ptr %769, i64 %740
  %771 = load ptr, ptr %770, align 8, !tbaa !341
  store ptr %771, ptr @route, align 8, !tbaa !19
  store ptr null, ptr @asking, align 8, !tbaa !304
  %772 = call i64 @GetTickCount64() #45
  store i64 %772, ptr @asked_at, align 8, !tbaa !22
  br label %965

773:                                              ; preds = %739
  %774 = call i64 @_time64(ptr noundef null) #45
  %775 = load i32, ptr @connection_count, align 4, !tbaa !10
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
  %786 = load i64, ptr @listener, align 8, !tbaa !22
  store i64 %786, ptr @rt_next_request.waiting, align 16, !tbaa !342
  %787 = icmp slt i32 %778, 1000
  %788 = select i1 %787, i16 768, i16 0
  store i16 %788, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 8), align 8, !tbaa !344
  %789 = call i32 @llvm.smax.i32(i32 %778, i32 0)
  %790 = zext nneg i32 %789 to i64
  br label %822

791:                                              ; preds = %780
  %792 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %782
  %793 = getelementptr inbounds nuw i8, ptr %792, i64 72
  %794 = load i8, ptr %793, align 8, !tbaa !309, !range !237, !noundef !238
  %795 = trunc nuw i8 %794 to i1
  br i1 %795, label %796, label %800

796:                                              ; preds = %791
  %797 = getelementptr inbounds nuw i8, ptr %792, i64 40
  %798 = load i64, ptr %797, align 8, !tbaa !306
  %799 = icmp eq i64 %798, 0
  br i1 %799, label %805, label %800

800:                                              ; preds = %796, %791
  %801 = getelementptr inbounds nuw i8, ptr %792, i64 64
  %802 = load i64, ptr %801, align 16, !tbaa !345
  %803 = sub nsw i64 %774, %802
  %804 = icmp sgt i64 %803, 30
  br i1 %804, label %805, label %780, !llvm.loop !346

805:                                              ; preds = %800, %796
  %806 = getelementptr inbounds nuw i8, ptr %792, i64 80
  %807 = load ptr, ptr %806, align 16, !tbaa !347
  %808 = icmp eq ptr %807, null
  br i1 %808, label %811, label %809

809:                                              ; preds = %805
  %810 = load ptr, ptr @tls_SSL_free, align 8, !tbaa !193
  call void %810(ptr noundef nonnull %807) #45
  br label %811

811:                                              ; preds = %805, %809
  %812 = load i64, ptr %792, align 16, !tbaa !348
  %813 = call i32 @closesocket(i64 noundef %812) #45
  %814 = getelementptr inbounds nuw i8, ptr %792, i64 8
  %815 = load ptr, ptr %814, align 8, !tbaa !310
  call void @free(ptr noundef %815)
  %816 = getelementptr inbounds nuw i8, ptr %792, i64 32
  %817 = load ptr, ptr %816, align 16, !tbaa !349
  call void @free(ptr noundef %817)
  %818 = load i32, ptr @connection_count, align 4, !tbaa !10
  %819 = add nsw i32 %818, -1
  store i32 %819, ptr @connection_count, align 4, !tbaa !10
  %820 = sext i32 %819 to i64
  %821 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %820
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %792, ptr noundef nonnull align 16 dereferenceable(96) %821, i64 96, i1 false), !tbaa.struct !350
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %821, i8 0, i64 96, i1 false)
  br label %777, !llvm.loop !346

822:                                              ; preds = %843, %785
  %823 = phi i64 [ %833, %843 ], [ 0, %785 ]
  %824 = icmp eq i64 %823, %790
  br i1 %824, label %825, label %830

825:                                              ; preds = %822
  %826 = add nsw i32 %778, 1
  %827 = call i32 @WSAPoll(ptr noundef nonnull @rt_next_request.waiting, i32 noundef %826, i32 noundef 1000) #45
  %828 = icmp slt i32 %827, 1
  br i1 %828, label %829, label %846

829:                                              ; preds = %927, %962, %825, %849
  br label %81

830:                                              ; preds = %822
  %831 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %823
  %832 = load i64, ptr %831, align 16, !tbaa !348
  %833 = add nuw nsw i64 %823, 1
  %834 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %833
  store i64 %832, ptr %834, align 16, !tbaa !342
  %835 = getelementptr inbounds nuw i8, ptr %831, i64 40
  %836 = load i64, ptr %835, align 8, !tbaa !306
  %837 = icmp eq i64 %836, 0
  br i1 %837, label %838, label %843

838:                                              ; preds = %830
  %839 = getelementptr inbounds nuw i8, ptr %831, i64 89
  %840 = load i8, ptr %839, align 1, !tbaa !351, !range !237, !noundef !238
  %841 = trunc nuw i8 %840 to i1
  %842 = select i1 %841, i16 16, i16 768
  br label %843

843:                                              ; preds = %838, %830
  %844 = phi i16 [ 16, %830 ], [ %842, %838 ]
  %845 = getelementptr inbounds nuw i8, ptr %834, i64 8
  store i16 %844, ptr %845, align 8, !tbaa !344
  br label %822, !llvm.loop !352

846:                                              ; preds = %825, %867
  %847 = phi i64 [ %856, %867 ], [ 0, %825 ]
  %848 = icmp eq i64 %847, %790
  br i1 %848, label %849, label %855

849:                                              ; preds = %846
  %850 = load i16, ptr getelementptr inbounds nuw (i8, ptr @rt_next_request.waiting, i64 10), align 2, !tbaa !353
  %851 = icmp ne i16 %850, 0
  %852 = load i32, ptr @connection_count, align 4
  %853 = icmp slt i32 %852, 1000
  %854 = select i1 %851, i1 %853, i1 false
  br i1 %854, label %927, label %829

855:                                              ; preds = %846
  %856 = add nuw nsw i64 %847, 1
  %857 = getelementptr inbounds nuw %struct.pollfd, ptr @rt_next_request.waiting, i64 %856
  %858 = getelementptr inbounds nuw i8, ptr %857, i64 10
  %859 = load i16, ptr %858, align 2, !tbaa !353
  %860 = icmp eq i16 %859, 0
  br i1 %860, label %867, label %861

861:                                              ; preds = %855
  %862 = getelementptr inbounds nuw %struct.Connection, ptr @connections, i64 %847
  %863 = getelementptr inbounds nuw i8, ptr %862, i64 40
  %864 = load i64, ptr %863, align 8, !tbaa !306
  %865 = icmp eq i64 %864, 0
  br i1 %865, label %868, label %866

866:                                              ; preds = %861
  call fastcc void @send_out(ptr noundef nonnull %862)
  br label %867

867:                                              ; preds = %866, %926, %855
  br label %846, !llvm.loop !354

868:                                              ; preds = %861
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %869 = getelementptr inbounds nuw i8, ptr %862, i64 80
  %870 = load ptr, ptr %869, align 16, !tbaa !347
  %871 = icmp eq ptr %870, null
  br i1 %871, label %872, label %876

872:                                              ; preds = %868
  %873 = getelementptr inbounds nuw i8, ptr %862, i64 8
  %874 = getelementptr inbounds nuw i8, ptr %862, i64 16
  %875 = getelementptr inbounds nuw i8, ptr %862, i64 64
  br label %909

876:                                              ; preds = %868
  %877 = getelementptr inbounds nuw i8, ptr %862, i64 88
  %878 = load i8, ptr %877, align 8, !tbaa !355, !range !237, !noundef !238
  %879 = trunc nuw i8 %878 to i1
  br i1 %879, label %880, label %890

880:                                              ; preds = %876
  %881 = load ptr, ptr @tls_SSL_do_handshake, align 8, !tbaa !193
  %882 = call i32 %881(ptr noundef nonnull %870) #45
  %883 = icmp eq i32 %882, 1
  br i1 %883, label %888, label %884

884:                                              ; preds = %880
  %885 = call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %862, i32 noundef %882)
  br i1 %885, label %926, label %886

886:                                              ; preds = %884
  %887 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %887, align 8, !tbaa !309
  br label %926

888:                                              ; preds = %880
  %889 = getelementptr inbounds nuw i8, ptr %862, i64 89
  store i8 0, ptr %889, align 1, !tbaa !351
  store i8 0, ptr %877, align 8, !tbaa !355
  br label %890

890:                                              ; preds = %888, %876
  %891 = getelementptr inbounds nuw i8, ptr %862, i64 8
  %892 = getelementptr inbounds nuw i8, ptr %862, i64 16
  %893 = getelementptr inbounds nuw i8, ptr %862, i64 64
  br label %894

894:                                              ; preds = %906, %890
  %895 = load i64, ptr %892, align 16, !tbaa !308
  %896 = icmp ult i64 %895, 10551297
  br i1 %896, label %897, label %926

897:                                              ; preds = %894
  %898 = load ptr, ptr @tls_SSL_read, align 8, !tbaa !193
  %899 = load ptr, ptr %869, align 16, !tbaa !347
  %900 = call i32 %898(ptr noundef %899, ptr noundef nonnull %3, i32 noundef 16384) #45
  %901 = icmp sgt i32 %900, 0
  br i1 %901, label %906, label %902

902:                                              ; preds = %897
  %903 = call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %862, i32 noundef %900)
  br i1 %903, label %926, label %904

904:                                              ; preds = %902
  %905 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %905, align 8, !tbaa !309
  store i64 0, ptr %892, align 16, !tbaa !308
  br label %926

906:                                              ; preds = %897
  %907 = zext nneg i32 %900 to i64
  call fastcc void @put(ptr noundef nonnull %891, ptr noundef nonnull %3, i64 noundef %907)
  %908 = call i64 @_time64(ptr noundef null) #45
  store i64 %908, ptr %893, align 16, !tbaa !345
  br label %894, !llvm.loop !356

909:                                              ; preds = %916, %872
  %910 = load i64, ptr %874, align 16, !tbaa !308
  %911 = icmp ult i64 %910, 10551297
  br i1 %911, label %912, label %926

912:                                              ; preds = %909
  %913 = load i64, ptr %862, align 16, !tbaa !348
  %914 = call i32 @recv(i64 noundef %913, ptr noundef nonnull %3, i32 noundef 16384, i32 noundef 0) #45
  %915 = icmp sgt i32 %914, 0
  br i1 %915, label %916, label %920

916:                                              ; preds = %912
  %917 = zext nneg i32 %914 to i64
  call fastcc void @put(ptr noundef nonnull %873, ptr noundef nonnull %3, i64 noundef %917)
  %918 = call i64 @_time64(ptr noundef null) #45
  store i64 %918, ptr %875, align 16, !tbaa !345
  %919 = icmp samesign ugt i32 %914, 16383
  br i1 %919, label %909, label %926, !llvm.loop !357

920:                                              ; preds = %912
  %921 = icmp eq i32 %914, 0
  br i1 %921, label %924, label %922

922:                                              ; preds = %920
  %923 = call fastcc zeroext i1 @would_wait()
  br i1 %923, label %926, label %924

924:                                              ; preds = %922, %920
  %925 = getelementptr inbounds nuw i8, ptr %862, i64 72
  store i8 1, ptr %925, align 8, !tbaa !309
  store i64 0, ptr %874, align 16, !tbaa !308
  br label %926

926:                                              ; preds = %894, %909, %916, %884, %886, %902, %904, %922, %924
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %867

927:                                              ; preds = %849, %962
  %928 = load i64, ptr @listener, align 8, !tbaa !22
  %929 = call i64 @accept(i64 noundef %928, ptr noundef null, ptr noundef null) #45
  %930 = icmp eq i64 %929, -1
  br i1 %930, label %829, label %931

931:                                              ; preds = %927
  call fastcc void @never_wait(i64 noundef %929)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  store i32 1, ptr %2, align 4, !tbaa !10
  %932 = call i32 @setsockopt(i64 noundef %929, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4) #45
  %933 = load i32, ptr @connection_count, align 4, !tbaa !10
  %934 = sext i32 %933 to i64
  %935 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %934
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %935, i8 0, i64 96, i1 false)
  store i64 %929, ptr %935, align 16, !tbaa !348
  %936 = load ptr, ptr @tls_context, align 8, !tbaa !193
  %937 = icmp eq ptr %936, null
  br i1 %937, label %955, label %938

938:                                              ; preds = %931
  %939 = load ptr, ptr @tls_SSL_new, align 8, !tbaa !193
  %940 = call ptr %939(ptr noundef nonnull %936) #45
  %941 = icmp eq ptr %940, null
  br i1 %941, label %942, label %945

942:                                              ; preds = %938
  %943 = call i32 @closesocket(i64 noundef %929) #45
  %944 = load i32, ptr @connection_count, align 4
  br label %962

945:                                              ; preds = %938
  %946 = load ptr, ptr @tls_SSL_set_fd, align 8, !tbaa !193
  %947 = trunc i64 %929 to i32
  %948 = call i32 %946(ptr noundef nonnull %940, i32 noundef %947) #45
  %949 = load ptr, ptr @tls_SSL_set_accept_state, align 8, !tbaa !193
  call void %949(ptr noundef nonnull %940) #45
  %950 = load i32, ptr @connection_count, align 4, !tbaa !10
  %951 = sext i32 %950 to i64
  %952 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %951
  %953 = getelementptr inbounds nuw i8, ptr %952, i64 80
  store ptr %940, ptr %953, align 16, !tbaa !347
  %954 = getelementptr inbounds nuw i8, ptr %952, i64 88
  store i8 1, ptr %954, align 8, !tbaa !355
  br label %955

955:                                              ; preds = %945, %931
  %956 = call i64 @_time64(ptr noundef null) #45
  %957 = load i32, ptr @connection_count, align 4, !tbaa !10
  %958 = add nsw i32 %957, 1
  store i32 %958, ptr @connection_count, align 4, !tbaa !10
  %959 = sext i32 %957 to i64
  %960 = getelementptr inbounds %struct.Connection, ptr @connections, i64 %959
  %961 = getelementptr inbounds nuw i8, ptr %960, i64 64
  store i64 %956, ptr %961, align 16, !tbaa !345
  br label %962

962:                                              ; preds = %955, %942
  %963 = phi i32 [ %958, %955 ], [ %944, %942 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  %964 = icmp slt i32 %963, 1000
  br i1 %964, label %927, label %829

965:                                              ; preds = %724, %748
  %966 = phi ptr [ %753, %748 ], [ %153, %724 ]
  ret ptr %966
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @send_out(ptr noundef captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %7

7:                                                ; preds = %37, %1
  %8 = load i64, ptr %2, align 8, !tbaa !358
  %9 = load i64, ptr %4, align 8, !tbaa !306
  %10 = icmp ult i64 %8, %9
  br i1 %10, label %11, label %42

11:                                               ; preds = %7
  %12 = sub nuw i64 %9, %8
  %13 = tail call i64 @llvm.umin.i64(i64 %12, i64 1048576)
  %14 = trunc nuw nsw i64 %13 to i32
  %15 = load ptr, ptr %5, align 8, !tbaa !347
  %16 = icmp eq ptr %15, null
  %17 = load ptr, ptr %3, align 8, !tbaa !349
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %8
  br i1 %16, label %22, label %19

19:                                               ; preds = %11
  %20 = load ptr, ptr @tls_SSL_write, align 8, !tbaa !193
  %21 = tail call i32 %20(ptr noundef nonnull %15, ptr noundef %18, i32 noundef %14) #45
  br label %25

22:                                               ; preds = %11
  %23 = load i64, ptr %0, align 8, !tbaa !348
  %24 = tail call i32 @send(i64 noundef %23, ptr noundef %18, i32 noundef %14, i32 noundef 0) #45
  br label %25

25:                                               ; preds = %22, %19
  %26 = phi i32 [ %21, %19 ], [ %24, %22 ]
  %27 = icmp slt i32 %26, 1
  br i1 %27, label %28, label %37

28:                                               ; preds = %25
  %29 = load ptr, ptr %5, align 8, !tbaa !347
  %30 = icmp eq ptr %29, null
  br i1 %30, label %33, label %31

31:                                               ; preds = %28
  %32 = tail call fastcc zeroext i1 @tls_waits(ptr noundef nonnull %0, i32 noundef %26)
  br i1 %32, label %43, label %35

33:                                               ; preds = %28
  %34 = tail call fastcc zeroext i1 @would_wait()
  br i1 %34, label %43, label %35

35:                                               ; preds = %31, %33
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %36, align 8, !tbaa !309
  br label %42

37:                                               ; preds = %25
  %38 = zext nneg i32 %26 to i64
  %39 = load i64, ptr %2, align 8, !tbaa !358
  %40 = add i64 %39, %38
  store i64 %40, ptr %2, align 8, !tbaa !358
  %41 = tail call i64 @_time64(ptr noundef null) #45
  store i64 %41, ptr %6, align 8, !tbaa !345
  br label %7

42:                                               ; preds = %7, %35
  store i64 0, ptr %2, align 8, !tbaa !358
  store i64 0, ptr %4, align 8, !tbaa !306
  br label %43

43:                                               ; preds = %31, %33, %42
  ret void
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef ptr @allowed_origin() unnamed_addr #38 {
  %1 = load ptr, ptr @allowed_origins, align 8, !tbaa !19
  %2 = icmp ne ptr %1, null
  %3 = load i8, ptr @asking_origin, align 16
  %4 = icmp ne i8 %3, 0
  %5 = select i1 %2, i1 %4, i1 false
  br i1 %5, label %6, label %24

6:                                                ; preds = %0, %21
  %7 = phi ptr [ %23, %21 ], [ %1, %0 ]
  %8 = load i8, ptr %7, align 1, !tbaa !21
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
  br label %6, !llvm.loop !359

24:                                               ; preds = %10, %18, %6, %0
  %25 = phi ptr [ null, %0 ], [ null, %6 ], [ @asking_origin, %18 ], [ @.str.392, %10 ]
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
  %23 = phi ptr [ @.str.425, %21 ], [ @.str.424, %20 ], [ @.str.406, %2 ], [ @.str.407, %3 ], [ @.str.408, %4 ], [ @.str.409, %5 ], [ @.str.410, %6 ], [ @.str.411, %7 ], [ @.str.412, %8 ], [ @.str.413, %9 ], [ @.str.414, %10 ], [ @.str.415, %11 ], [ @.str.416, %12 ], [ @.str.417, %13 ], [ @.str.418, %14 ], [ @.str.419, %15 ], [ @.str.420, %16 ], [ @.str.421, %17 ], [ @.str.422, %18 ], [ @.str.423, %19 ], [ @.str.405, %1 ]
  ret ptr %23
}

declare dso_local i64 @_time64(ptr noundef) local_unnamed_addr #9

declare dso_local i32 @WSAPoll(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal ptr @rt_route() local_unnamed_addr #43 {
  %1 = load ptr, ptr @route, align 8, !tbaa !19
  ret ptr %1
}

; Function Attrs: minsize nounwind uwtable
define internal noundef ptr @rt_reply(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #35 {
  %4 = tail call fastcc ptr @rt_alloc(i64 noundef 32, i1 noundef zeroext true)
  store i64 %0, ptr %4, align 8, !tbaa !288
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %5, align 8, !tbaa !283
  %6 = tail call ptr @rt_map(i64 noundef 1, i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %6, ptr %7, align 8, !tbaa !287
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store ptr @.str.9, ptr %8, align 8, !tbaa !286
  %9 = icmp eq i64 %2, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %3
  %11 = tail call ptr @rt_map_place(ptr noundef %6, i64 noundef ptrtoint (ptr @.str.164 to i64))
  store i64 ptrtoint (ptr @.str.165 to i64), ptr %11, align 8, !tbaa !22
  br label %12

12:                                               ; preds = %10, %3
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #35 {
  %3 = alloca %struct._WIN32_FILE_ATTRIBUTE_DATA, align 4
  %4 = alloca [64 x i8], align 16
  %5 = alloca %struct.Buffer, align 8
  %6 = alloca [16384 x i8], align 16
  %7 = alloca [300 x i8], align 16
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !287
  tail call fastcc void @check_headers(ptr noundef %9, i32 noundef %1)
  %10 = load i64, ptr %0, align 8, !tbaa !288
  %11 = add i64 %10, -600
  %12 = icmp ult i64 %11, -400
  br i1 %12, label %13, label %14

13:                                               ; preds = %2
  tail call void @rt_fail(ptr noundef nonnull @.str.166, i32 noundef %1) #57
  unreachable

14:                                               ; preds = %2
  %15 = load ptr, ptr @asking, align 8, !tbaa !304
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %30

17:                                               ; preds = %14
  %18 = load i8, ptr @logs_requests, align 1, !tbaa !32, !range !237, !noundef !238
  %19 = trunc nuw i8 %18 to i1
  br i1 %19, label %20, label %152

20:                                               ; preds = %17
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %21 = load ptr, ptr @route, align 8, !tbaa !19
  %22 = tail call i64 @GetTickCount64() #45
  %23 = load i64, ptr @asked_at, align 8, !tbaa !22
  %24 = sub i64 %22, %23
  %25 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.167, ptr noundef %21, i64 noundef %24)
  %26 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %27 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %26)
  %28 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %29 = call i32 @fflush(ptr noundef %28)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %152

30:                                               ; preds = %14
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %32 = load ptr, ptr %31, align 8, !tbaa !286
  %33 = load i8, ptr %32, align 1, !tbaa !21
  %34 = icmp eq i8 %33, 0
  br i1 %34, label %147, label %35

35:                                               ; preds = %30, %51
  %36 = phi i8 [ %56, %51 ], [ %33, %30 ]
  %37 = phi ptr [ %55, %51 ], [ %32, %30 ]
  %38 = phi i1 [ %52, %51 ], [ true, %30 ]
  %39 = icmp eq i8 %36, 0
  br i1 %39, label %40, label %41

40:                                               ; preds = %35
  br i1 %38, label %57, label %63

41:                                               ; preds = %35
  %42 = tail call i64 @strcspn(ptr noundef nonnull %37, ptr noundef nonnull @.str.427)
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
  %54 = tail call i64 @strspn(ptr noundef nonnull %53, ptr noundef nonnull @.str.427) #45
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 %54
  %56 = load i8, ptr %55, align 1, !tbaa !21
  br label %35, !llvm.loop !360

57:                                               ; preds = %40
  %58 = tail call i64 @rt_file_exists(ptr noundef nonnull %32)
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %63, label %60

60:                                               ; preds = %57
  %61 = tail call fastcc ptr @open_file(ptr noundef nonnull %32, ptr noundef nonnull @.str.25)
  %62 = icmp eq ptr %61, null
  br i1 %62, label %63, label %64

63:                                               ; preds = %60, %57, %40
  store i32 404, ptr @next_status, align 4, !tbaa !10
  tail call void @rt_fail(ptr noundef nonnull @.str.428, i32 noundef %1) #57
  unreachable

64:                                               ; preds = %60
  %65 = load ptr, ptr %8, align 8, !tbaa !287
  %66 = tail call ptr @rt_map_copy(ptr noundef %65)
  %67 = tail call fastcc zeroext i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.100)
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
  %84 = load ptr, ptr %83, align 16, !tbaa !19
  %85 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %78, ptr noundef nonnull dereferenceable(1) %84) #45
  %86 = icmp eq i32 %85, 0
  %87 = add nuw nsw i64 %80, 1
  br i1 %86, label %88, label %79, !llvm.loop !361

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr %83, i64 8
  %90 = load ptr, ptr %89, align 8, !tbaa !19
  br label %91

91:                                               ; preds = %79, %88
  %92 = phi ptr [ %90, %88 ], [ @.str.379, %79 ]
  %93 = ptrtoint ptr %92 to i64
  %94 = tail call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.164 to i64))
  store i64 %93, ptr %94, align 8, !tbaa !22
  br label %95

95:                                               ; preds = %91, %64
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %96 = tail call fastcc ptr @wide(ptr noundef nonnull %32)
  %97 = call i32 @GetFileAttributesExW(ptr noundef %96, i32 noundef 0, ptr noundef nonnull %3) #45
  %98 = icmp eq i32 %97, 0
  br i1 %98, label %112, label %99

99:                                               ; preds = %95
  %100 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %101 = load i32, ptr %100, align 4, !tbaa !362
  %102 = zext i32 %101 to i64
  %103 = shl nuw i64 %102, 32
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %105 = load i32, ptr %104, align 4, !tbaa !365
  %106 = zext i32 %105 to i64
  %107 = or disjoint i64 %103, %106
  %108 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %109 = load i64, ptr %108, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %110 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 64, ptr noundef nonnull @.str.487, i64 noundef %107, i64 noundef %109)
  %111 = call ptr @rt_copy(ptr noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  br label %112

112:                                              ; preds = %99, %95
  %113 = phi ptr [ %111, %99 ], [ @.str.9, %95 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %114 = load i8, ptr %113, align 1, !tbaa !21
  %115 = icmp eq i8 %114, 0
  br i1 %115, label %132, label %116

116:                                              ; preds = %112
  %117 = load i64, ptr %0, align 8, !tbaa !288
  %118 = icmp eq i64 %117, 200
  br i1 %118, label %119, label %132

119:                                              ; preds = %116
  %120 = ptrtoint ptr %113 to i64
  %121 = call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.429 to i64))
  store i64 %120, ptr %121, align 8, !tbaa !22
  %122 = call fastcc zeroext i1 @has_header(ptr noundef %66, ptr noundef nonnull @.str.430)
  br i1 %122, label %125, label %123

123:                                              ; preds = %119
  %124 = call ptr @rt_map_place(ptr noundef %66, i64 noundef ptrtoint (ptr @.str.431 to i64))
  store i64 ptrtoint (ptr @.str.432 to i64), ptr %124, align 8, !tbaa !22
  br label %125

125:                                              ; preds = %123, %119
  %126 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %113, ptr noundef nonnull dereferenceable(1) @wished_tag) #45
  %127 = icmp eq i32 %126, 0
  br i1 %127, label %128, label %132

128:                                              ; preds = %125
  %129 = call i32 @fclose(ptr noundef nonnull %61)
  %130 = load ptr, ptr @asking, align 8, !tbaa !304
  call fastcc void @answer_data(ptr noundef %130, i64 noundef 304, ptr noundef nonnull @.str.9, i64 noundef 0, ptr noundef %66)
  %131 = load ptr, ptr @asking, align 8, !tbaa !304
  call fastcc void @send_out(ptr noundef %131)
  br label %152

132:                                              ; preds = %125, %116, %112
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  br label %133

133:                                              ; preds = %136, %132
  %134 = call i64 @fread(ptr noundef nonnull %6, i64 noundef 1, i64 noundef 16384, ptr noundef nonnull %61)
  %135 = icmp eq i64 %134, 0
  br i1 %135, label %137, label %136

136:                                              ; preds = %133
  call fastcc void @put(ptr noundef nonnull %5, ptr noundef nonnull %6, i64 noundef %134)
  br label %133, !llvm.loop !366

137:                                              ; preds = %133
  %138 = call i32 @fclose(ptr noundef nonnull %61)
  %139 = load ptr, ptr @asking, align 8, !tbaa !304
  %140 = load i64, ptr %0, align 8, !tbaa !288
  %141 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %142 = load i64, ptr %141, align 8, !tbaa !225
  %143 = icmp eq i64 %142, 0
  %144 = load ptr, ptr %5, align 8
  %145 = select i1 %143, ptr @.str.9, ptr %144
  call fastcc void @answer_data(ptr noundef %139, i64 noundef %140, ptr noundef %145, i64 noundef %142, ptr noundef %66)
  call void @free(ptr noundef %144)
  %146 = load ptr, ptr @asking, align 8, !tbaa !304
  call fastcc void @send_out(ptr noundef %146)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %152

147:                                              ; preds = %30
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %149 = load ptr, ptr %148, align 8, !tbaa !283
  %150 = load ptr, ptr %8, align 8, !tbaa !287
  tail call fastcc void @answer(ptr noundef nonnull %15, i64 noundef %10, ptr noundef %149, ptr noundef %150)
  %151 = load ptr, ptr @asking, align 8, !tbaa !304
  tail call fastcc void @send_out(ptr noundef %151)
  br label %152

152:                                              ; preds = %137, %128, %17, %20, %147
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_save_upload(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #35 {
  %4 = alloca [16384 x i8], align 16
  %5 = tail call fastcc ptr @open_file(ptr noundef %0, ptr noundef nonnull @.str.25)
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  %8 = tail call fastcc ptr @open_file(ptr noundef %1, ptr noundef nonnull @.str.30)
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
  %19 = call i64 @fwrite(ptr noundef nonnull %4, i64 noundef 1, i64 noundef %16, ptr noundef %10)
  %20 = icmp eq i64 %19, %16
  br label %13, !llvm.loop !367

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
  tail call void @rt_fail(ptr noundef nonnull @.str.168, i32 noundef %2) #57
  unreachable

32:                                               ; preds = %29
  br i1 %30, label %35, label %33

33:                                               ; preds = %32
  %34 = tail call ptr @rt_join(ptr noundef nonnull @.str.31, ptr noundef %1)
  tail call void @rt_fail(ptr noundef %34, i32 noundef %2) #57
  unreachable

35:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal void @rt_answer_problem() local_unnamed_addr #35 {
  %1 = alloca [300 x i8], align 16
  %2 = load i32, ptr @problem_status, align 4, !tbaa !10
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
  %10 = load i32, ptr @problem_line, align 4, !tbaa !10
  call fastcc void @write_place(ptr noundef %1, i32 noundef %10)
  %11 = load ptr, ptr @route, align 8, !tbaa !19
  %12 = call ptr @rt_join(ptr noundef nonnull @.str.169, ptr noundef %11)
  %13 = call ptr @rt_join(ptr noundef %12, ptr noundef nonnull %1)
  %14 = call ptr @rt_join(ptr noundef %13, ptr noundef nonnull @.str.5)
  %15 = load ptr, ptr @problem, align 8, !tbaa !19
  %16 = call ptr @rt_join(ptr noundef %14, ptr noundef %15)
  call void @rt_warn(ptr noundef %16)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #45
  %17 = load ptr, ptr @asking, align 8, !tbaa !304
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
  %27 = load ptr, ptr @problem, align 8, !tbaa !19
  br label %28

28:                                               ; preds = %24, %22
  %29 = phi i64 [ 500, %22 ], [ %25, %24 ]
  %30 = phi ptr [ %17, %22 ], [ %26, %24 ]
  %31 = phi ptr [ %23, %22 ], [ %27, %24 ]
  call fastcc void @answer(ptr noundef nonnull %30, i64 noundef %29, ptr noundef %31, ptr noundef null)
  %32 = load ptr, ptr @asking, align 8, !tbaa !304
  call fastcc void @send_out(ptr noundef %32)
  br label %33

33:                                               ; preds = %9, %28
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare dso_local i32 @atoi(ptr noundef captures(none)) local_unnamed_addr #44

declare dllimport void @GetCurrentThreadStackLimits(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @SetThreadStackGuarantee(ptr noundef) local_unnamed_addr #9

declare dllimport ptr @AddVectoredExceptionHandler(i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define internal noundef i32 @broken_access(ptr noundef readonly captures(none) %0) #6 {
  %2 = load ptr, ptr %0, align 8, !tbaa !368
  %3 = load i32, ptr %2, align 8, !tbaa !372
  %4 = icmp eq i32 %3, -1073741571
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  tail call fastcc void @stack_full() #57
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
  tail call fastcc void @test_failed(ptr noundef nonnull @.str.173, i32 noundef 0) #57
  unreachable

4:                                                ; preds = %0
  %5 = tail call ptr @__acrt_iob_func(i32 noundef 1) #45
  %6 = tail call i32 @fflush(ptr noundef %5)
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %8 = tail call i32 @fputs(ptr noundef nonnull @.str.174, ptr noundef %7)
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %10 = tail call i32 @fputs(ptr noundef nonnull @.str.173, ptr noundef %9)
  %11 = tail call ptr @__acrt_iob_func(i32 noundef 2) #45
  %12 = tail call i32 @fputs(ptr noundef nonnull @.str.6, ptr noundef %11)
  tail call void @_Exit(i32 noundef 1) #59
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [1 x ptr], align 8
  tail call void @llvm.eh.unwind.init()
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %3 = tail call ptr @llvm.frameaddress.p0(i32 0)
  store volatile ptr %3, ptr %1, align 8, !tbaa !19
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %4 = load volatile ptr, ptr %1, align 8, !tbaa !19
  %5 = icmp ult ptr %2, %4
  br i1 %5, label %8, label %6

6:                                                ; preds = %0
  %7 = load volatile ptr, ptr %1, align 8, !tbaa !19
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
  br i1 %17, label %18, label %12, !llvm.loop !374

18:                                               ; preds = %12, %4
  %19 = load i64, ptr @pending_count, align 8, !tbaa !22
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %79, label %30

21:                                               ; preds = %1, %21
  %22 = phi i64 [ %27, %21 ], [ 0, %1 ]
  %23 = getelementptr inbounds nuw ptr, ptr @roots, i64 %22
  %24 = load ptr, ptr %23, align 8, !tbaa !30
  %25 = load ptr, ptr %24, align 8, !tbaa !193
  %26 = ptrtoint ptr %25 to i64
  tail call fastcc void @mark(i64 noundef %26)
  %27 = add nuw i64 %22, 1
  %28 = load i64, ptr @root_count, align 8, !tbaa !22
  %29 = icmp ult i64 %27, %28
  br i1 %29, label %21, label %4, !llvm.loop !375

30:                                               ; preds = %18, %76
  %31 = phi i64 [ %77, %76 ], [ %19, %18 ]
  %32 = load ptr, ptr @pending, align 8, !tbaa !172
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
  %46 = load ptr, ptr @table, align 8, !tbaa !40
  br label %47

47:                                               ; preds = %47, %30
  %48 = phi i64 [ %55, %47 ], [ %43, %30 ]
  %49 = and i64 %48, %45
  %50 = shl i64 %49, 4
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %52 = load ptr, ptr %51, align 8, !tbaa !38, !nonnull !238, !noundef !238
  %53 = ptrtoint ptr %52 to i64
  %54 = icmp eq i64 %41, %53
  %55 = add i64 %49, 1
  br i1 %54, label %56, label %47

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr %46, i64 %50
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load ptr, ptr %58, align 8, !tbaa !38
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load i64, ptr %60, align 8, !tbaa !376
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
  br i1 %73, label %74, label %68, !llvm.loop !374

74:                                               ; preds = %68
  %75 = load i64, ptr @pending_count, align 8, !tbaa !22
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ %33, %56 ]
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %30, !llvm.loop !377

79:                                               ; preds = %76, %18
  %80 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr null, ptr @blocks, align 8, !tbaa !38
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(320) @free_cells, i8 0, i64 320, i1 false)
  %81 = icmp eq ptr %80, null
  br i1 %81, label %240, label %82

82:                                               ; preds = %79, %233
  %83 = phi i64 [ %235, %233 ], [ 0, %79 ]
  %84 = phi i64 [ %234, %233 ], [ 0, %79 ]
  %85 = phi ptr [ %86, %233 ], [ %80, %79 ]
  %86 = load ptr, ptr %85, align 8, !tbaa !39
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 24
  %88 = load i64, ptr %87, align 8, !tbaa !378
  %89 = icmp eq i64 %88, 0
  br i1 %89, label %163, label %90

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 48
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
  br i1 %113, label %114, label %103, !llvm.loop !379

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
  br i1 %162, label %97, label %117, !llvm.loop !380

163:                                              ; preds = %114, %82
  %164 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %165 = load i64, ptr %164, align 8, !tbaa !381
  %166 = icmp ugt i64 %165, 1
  br i1 %166, label %167, label %169

167:                                              ; preds = %163
  %168 = tail call i32 @VirtualFree(ptr noundef nonnull %85, i64 noundef 0, i32 noundef 32768) #45
  br label %233, !llvm.loop !382

169:                                              ; preds = %163
  %170 = load ptr, ptr @spare_blocks, align 8, !tbaa !38
  store ptr %170, ptr %85, align 8, !tbaa !39
  store ptr %85, ptr @spare_blocks, align 8, !tbaa !38
  br label %233, !llvm.loop !382

171:                                              ; preds = %114
  %172 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %173 = load i64, ptr %172, align 8, !tbaa !376
  %174 = mul i64 %173, %115
  %175 = add i64 %174, %83
  %176 = getelementptr inbounds nuw i8, ptr %85, i64 32
  %177 = load i64, ptr %176, align 8, !tbaa !381
  %178 = add i64 %177, %84
  %179 = load ptr, ptr @blocks, align 8, !tbaa !38
  store ptr %179, ptr %85, align 8, !tbaa !39
  store ptr %85, ptr @blocks, align 8, !tbaa !38
  %180 = icmp ult i64 %173, 8257
  br i1 %180, label %181, label %232

181:                                              ; preds = %171
  %182 = lshr i64 %173, 3
  %183 = getelementptr inbounds nuw i8, ptr @class_of, i64 %182
  %184 = load i8, ptr %183, align 1, !tbaa !21
  %185 = zext i8 %184 to i64
  %186 = getelementptr inbounds nuw [2 x ptr], ptr @free_cells, i64 %185
  %187 = getelementptr inbounds nuw i8, ptr %85, i64 40
  %188 = load i8, ptr %187, align 8, !tbaa !383, !range !237, !noundef !238
  %189 = zext nneg i8 %188 to i64
  %190 = getelementptr inbounds nuw ptr, ptr %186, i64 %189
  %191 = icmp ult i64 %115, %88
  br i1 %191, label %192, label %232

192:                                              ; preds = %181
  %193 = getelementptr inbounds nuw i8, ptr %85, i64 56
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
  %202 = load ptr, ptr %193, align 8, !tbaa !37
  %203 = mul i64 %197, %173
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 %203
  %205 = load ptr, ptr %190, align 8, !tbaa !44
  store ptr %205, ptr %204, align 8, !tbaa !46
  store ptr %204, ptr %190, align 8, !tbaa !44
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
  %216 = load ptr, ptr %193, align 8, !tbaa !37
  %217 = mul i64 %211, %173
  %218 = getelementptr inbounds nuw i8, ptr %216, i64 %217
  %219 = load ptr, ptr %190, align 8, !tbaa !44
  store ptr %219, ptr %218, align 8, !tbaa !46
  store ptr %218, ptr %190, align 8, !tbaa !44
  br label %220

220:                                              ; preds = %215, %209
  %221 = add i64 %210, -2
  %222 = getelementptr inbounds nuw i8, ptr %92, i64 %221
  %223 = load i8, ptr %222, align 1, !tbaa !21
  %224 = icmp eq i8 %223, 0
  br i1 %224, label %225, label %230

225:                                              ; preds = %220
  %226 = load ptr, ptr %193, align 8, !tbaa !37
  %227 = mul i64 %221, %173
  %228 = getelementptr inbounds nuw i8, ptr %226, i64 %227
  %229 = load ptr, ptr %190, align 8, !tbaa !44
  store ptr %229, ptr %228, align 8, !tbaa !46
  store ptr %228, ptr %190, align 8, !tbaa !44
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
  br i1 %6, label %7, label %85

7:                                                ; preds = %1
  %8 = lshr i64 %0, 16
  %9 = mul i64 %8, -7046029254386353131
  %10 = lshr i64 %9, 20
  %11 = load i64, ptr @table_size, align 8, !tbaa !22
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
  br i1 %29, label %85, label %30, !llvm.loop !384

30:                                               ; preds = %22
  %31 = ptrtoint ptr %28 to i64
  %32 = icmp eq i64 %8, %31
  br i1 %32, label %33, label %22, !llvm.loop !384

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
  %47 = load i64, ptr %46, align 8, !tbaa !385
  %48 = mul i64 %47, %45
  %49 = lshr i64 %48, 32
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 24
  %51 = load i64, ptr %50, align 8, !tbaa !378
  %52 = icmp ult i64 %49, %51
  br i1 %52, label %53, label %85

53:                                               ; preds = %44
  %54 = getelementptr inbounds nuw i8, ptr %37, i64 48
  %55 = load ptr, ptr %54, align 8, !tbaa !34
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 %49
  %57 = load i8, ptr %56, align 1, !tbaa !21
  %58 = icmp eq i8 %57, 0
  br i1 %58, label %59, label %85

59:                                               ; preds = %53
  store i8 1, ptr %56, align 1, !tbaa !21
  %60 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %61 = load i8, ptr %60, align 8, !tbaa !383, !range !237, !noundef !238
  %62 = trunc nuw i8 %61 to i1
  br i1 %62, label %63, label %85

63:                                               ; preds = %59
  %64 = load i64, ptr @pending_count, align 8, !tbaa !22
  %65 = load i64, ptr @pending_size, align 8, !tbaa !22
  %66 = icmp eq i64 %64, %65
  %67 = load ptr, ptr @pending, align 8, !tbaa !172
  br i1 %66, label %68, label %76

68:                                               ; preds = %63
  %69 = icmp eq i64 %64, 0
  %70 = shl i64 %64, 1
  %71 = select i1 %69, i64 4096, i64 %70
  store i64 %71, ptr @pending_size, align 8, !tbaa !22
  %72 = shl i64 %71, 3
  %73 = tail call ptr @realloc(ptr noundef %67, i64 noundef %72) #61
  store ptr %73, ptr @pending, align 8, !tbaa !172
  %74 = icmp eq ptr %73, null
  br i1 %74, label %75, label %76

75:                                               ; preds = %68
  tail call fastcc void @out_of_memory() #57
  unreachable

76:                                               ; preds = %68, %63
  %77 = phi ptr [ %73, %68 ], [ %67, %63 ]
  %78 = load ptr, ptr %40, align 8, !tbaa !37
  %79 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %80 = load i64, ptr %79, align 8, !tbaa !376
  %81 = mul i64 %80, %49
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 %81
  %83 = add i64 %64, 1
  store i64 %83, ptr @pending_count, align 8, !tbaa !22
  %84 = getelementptr inbounds nuw ptr, ptr %77, i64 %64
  store ptr %82, ptr %84, align 8, !tbaa !19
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
  br i1 %11, label %6, label %12, !llvm.loop !386

12:                                               ; preds = %6
  store i64 %10, ptr @table_size, align 8, !tbaa !22
  br label %13

13:                                               ; preds = %12, %1
  %14 = phi i64 [ %10, %12 ], [ %4, %1 ]
  %15 = load ptr, ptr @table, align 8, !tbaa !40
  tail call void @free(ptr noundef %15)
  %16 = shl i64 %14, 1
  %17 = tail call ptr @calloc(i64 noundef %16, i64 noundef 8) #62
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
  tail call fastcc void @out_of_memory() #57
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
  %37 = load i64, ptr %36, align 8, !tbaa !381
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
  %70 = load ptr, ptr %30, align 8, !tbaa !38
  %71 = icmp eq ptr %70, null
  br i1 %71, label %27, label %29, !llvm.loop !387
}

declare dllimport i32 @VirtualFree(ptr noundef, i64 noundef, i32 noundef) local_unnamed_addr #9

declare dllimport ptr @VirtualAlloc(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #47

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #47

; Function Attrs: cold noinline noreturn nounwind optsize uwtable
define internal fastcc void @no_item(i64 noundef %0, i64 noundef %1, i32 noundef %2) unnamed_addr #5 {
  %4 = alloca [96 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %5 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %4, i64 noundef 96, ptr noundef nonnull @.str.179, i64 noundef %0, i64 noundef %1)
  call void @rt_fail(ptr noundef nonnull %4, i32 noundef %2) #57
  unreachable
}

declare dllimport ptr @_wfopen(ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @MultiByteToWideChar(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: noreturn nounwind uwtable
define internal fastcc void @end_test() unnamed_addr #26 {
  tail call void @ExitThread(i32 noundef 0) #58
  unreachable
}

; Function Attrs: noreturn
declare dllimport void @ExitThread(i32 noundef) local_unnamed_addr #48

declare dllimport ptr @CreateFileW(ptr noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @CreateProcessW(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @GetExitCodeProcess(ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @sha_compress(ptr noundef nonnull captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #33 {
  %3 = alloca [64 x i32], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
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
  br i1 %27, label %44, label %4, !llvm.loop !388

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
  br i1 %69, label %28, label %44, !llvm.loop !389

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
  br i1 %119, label %70, label %79, !llvm.loop !390
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @hmac_start(ptr noundef nonnull captures(none) %0, ptr noundef nonnull captures(none) %1, ptr noundef readonly captures(none) %2, i64 noundef %3) unnamed_addr #33 {
  %5 = alloca [64 x i8], align 16
  %6 = alloca %struct.Sha, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, i8 0, i64 64, i1 false)
  %7 = icmp ugt i64 %3, 64
  br i1 %7, label %8, label %29

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef nonnull align 16 dereferenceable(32) @sha_start.first, i64 32, i1 false)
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
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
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
  store i64 64, ptr %43, align 8, !tbaa !194
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store <16 x i8> %34, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 48
  store <16 x i8> %35, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  store <16 x i8> %40, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 80
  store <16 x i8> %41, ptr %47, align 8
  store i64 64, ptr %42, align 8, !tbaa !196
  tail call fastcc void @sha_compress(ptr noundef nonnull %0, ptr noundef %44)
  store i64 0, ptr %42, align 8, !tbaa !196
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
  store i64 64, ptr %60, align 8, !tbaa !194
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store <16 x i8> %51, ptr %61, align 8
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 48
  store <16 x i8> %52, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 64
  store <16 x i8> %57, ptr %63, align 8
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store <16 x i8> %58, ptr %64, align 8
  store i64 64, ptr %59, align 8, !tbaa !196
  tail call fastcc void @sha_compress(ptr noundef nonnull %1, ptr noundef %61)
  store i64 0, ptr %59, align 8, !tbaa !196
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
  br label %10, !llvm.loop !391

19:                                               ; preds = %10, %10, %10, %13
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 %12
  call fastcc void @put(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %12)
  %21 = load i8, ptr %20, align 1, !tbaa !21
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.217, i64 3, i1 false) #45
  br label %31

25:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.218, i64 3, i1 false) #45
  br label %31

26:                                               ; preds = %23
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.219, i64 3, i1 false) #45
  br label %31

27:                                               ; preds = %23, %23
  store i8 92, ptr %3, align 1, !tbaa !21
  store i8 %21, ptr %4, align 1, !tbaa !21
  store i8 0, ptr %5, align 1, !tbaa !21
  br label %31

28:                                               ; preds = %23
  %29 = sext i8 %21 to i32
  %30 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 8, ptr noundef nonnull @.str.220, i32 noundef %29)
  br label %31

31:                                               ; preds = %24, %26, %28, %27, %25
  call fastcc void @put_text(ptr noundef nonnull %0, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 1
  br label %6, !llvm.loop !392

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
  %8 = load i8, ptr %7, align 1, !tbaa !21
  %9 = sext i8 %8 to i32
  %10 = tail call ptr @memchr(ptr nonnull dereferenceable(1) @.str.221, i32 %9, i64 5)
  %11 = icmp ne ptr %10, null
  br label %12

12:                                               ; preds = %6, %2
  %13 = phi i1 [ false, %2 ], [ %11, %6 ]
  ret i1 %13
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @time_text(ptr noundef readonly captures(none) %0) unnamed_addr #35 {
  %2 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  %3 = load i64, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !22
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !22
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %11 = load i64, ptr %10, align 8, !tbaa !22
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %13 = load i64, ptr %12, align 8, !tbaa !22
  %14 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %2, i64 noundef 64, ptr noundef nonnull @.str.222, i64 noundef %3, i64 noundef %5, i64 noundef %7, i64 noundef %9, i64 noundef %11, i64 noundef %13)
  %15 = call ptr @rt_copy(ptr noundef nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %15
}

; Function Attrs: minsize nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_accept(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 34, 126) %1) unnamed_addr #36 {
  %3 = tail call fastcc i8 @json_next(ptr noundef %0)
  %4 = icmp eq i8 %3, %1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !228
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !228
  br label %9

9:                                                ; preds = %2, %5
  ret i1 %4
}

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @json_problem(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #37 {
  %3 = load ptr, ptr %0, align 8, !tbaa !226
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !228
  br label %6

6:                                                ; preds = %15, %2
  %7 = phi ptr [ %3, %2 ], [ %20, %15 ]
  %8 = phi i32 [ 1, %2 ], [ %19, %15 ]
  %9 = icmp ult ptr %7, %5
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !229
  %13 = load i8, ptr %12, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %24, label %21

15:                                               ; preds = %6
  %16 = load i8, ptr %7, align 1, !tbaa !21
  %17 = icmp eq i8 %16, 10
  %18 = zext i1 %17 to i32
  %19 = add nuw nsw i32 %8, %18
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1
  br label %6, !llvm.loop !393

21:                                               ; preds = %10
  %22 = tail call ptr @rt_join(ptr noundef nonnull @.str.2, ptr noundef nonnull %12)
  %23 = tail call ptr @rt_join(ptr noundef %22, ptr noundef nonnull @.str.232)
  br label %24

24:                                               ; preds = %10, %21
  %25 = phi ptr [ %23, %21 ], [ @.str.9, %10 ]
  store i32 400, ptr @next_status, align 4, !tbaa !10
  %26 = tail call ptr @rt_join(ptr noundef %25, ptr noundef %1)
  %27 = zext nneg i32 %8 to i64
  %28 = tail call ptr @rt_int_text(i64 noundef %27)
  %29 = tail call ptr @rt_join(ptr noundef %28, ptr noundef nonnull @.str.234)
  %30 = tail call ptr @rt_join(ptr noundef nonnull @.str.233, ptr noundef %29)
  %31 = tail call ptr @rt_join(ptr noundef %26, ptr noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = load i32, ptr %32, align 8, !tbaa !230
  tail call void @rt_fail(ptr noundef %31, i32 noundef %33) #57
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_enter(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %3 = load i32, ptr %2, align 4, !tbaa !231
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %2, align 4, !tbaa !231
  %5 = icmp sgt i32 %3, 499
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  tail call fastcc void @json_problem(ptr noundef %0, ptr noundef nonnull @.str.235) #57
  unreachable

7:                                                ; preds = %1
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_more(ptr noundef nonnull captures(none) %0, i8 noundef range(i8 93, 126) %1) unnamed_addr #35 {
  %3 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 44)
  br i1 %3, label %11, label %4

4:                                                ; preds = %2
  %5 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef %1)
  br i1 %5, label %7, label %6

6:                                                ; preds = %4
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %9 = load i32, ptr %8, align 4, !tbaa !231
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %8, align 4, !tbaa !231
  br label %11

11:                                               ; preds = %2, %7
  ret i1 %3
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @json_text(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 34)
  br i1 %2, label %4, label %3

3:                                                ; preds = %1
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !228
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
  br label %7, !llvm.loop !394

18:                                               ; preds = %7, %7
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %6 to i64
  %21 = sub i64 %19, %20
  %22 = add i64 %21, 1
  %23 = tail call fastcc ptr @rt_alloc(i64 noundef %22, i1 noundef zeroext false)
  br label %24

24:                                               ; preds = %40, %18
  %25 = phi ptr [ %23, %18 ], [ %41, %40 ]
  %26 = load ptr, ptr %5, align 8, !tbaa !228
  %27 = load i8, ptr %26, align 1, !tbaa !21
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %121, label %29

29:                                               ; preds = %24
  %30 = icmp ult i8 %27, 32
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

32:                                               ; preds = %29
  %33 = icmp eq i8 %27, 92
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 1
  br i1 %33, label %42, label %35

35:                                               ; preds = %32
  store ptr %34, ptr %5, align 8, !tbaa !228
  %36 = load i8, ptr %26, align 1, !tbaa !21
  br label %37

37:                                               ; preds = %35, %93, %58
  %38 = phi i8 [ %59, %58 ], [ %94, %93 ], [ %36, %35 ]
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 1
  store i8 %38, ptr %25, align 1, !tbaa !21
  br label %40

40:                                               ; preds = %109, %37
  %41 = phi ptr [ %39, %37 ], [ %112, %109 ]
  br label %24, !llvm.loop !395

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 2
  store ptr %43, ptr %5, align 8, !tbaa !228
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
  %52 = getelementptr inbounds nuw i8, ptr @.str.236, i64 %46
  %53 = load i8, ptr %52, align 1, !tbaa !21
  %54 = icmp eq i8 %53, %44
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 1
  %56 = select i1 %54, ptr %55, ptr %47
  %57 = add nuw nsw i64 %46, 2
  br label %45, !llvm.loop !396

58:                                               ; preds = %49
  %59 = load i8, ptr %47, align 1, !tbaa !21
  br label %37, !llvm.loop !395

60:                                               ; preds = %49
  store ptr %34, ptr %5, align 8, !tbaa !228
  %61 = icmp eq i8 %44, 117
  br i1 %61, label %63, label %62

62:                                               ; preds = %60
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

63:                                               ; preds = %60
  store ptr %43, ptr %5, align 8, !tbaa !228
  %64 = tail call fastcc i32 @json_code(ptr noundef %0)
  %65 = and i32 %64, -1024
  %66 = icmp eq i32 %65, 55296
  br i1 %66, label %67, label %86

67:                                               ; preds = %63
  %68 = load ptr, ptr %5, align 8, !tbaa !228
  %69 = load i8, ptr %68, align 1, !tbaa !21
  %70 = icmp eq i8 %69, 92
  br i1 %70, label %71, label %75

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 1
  %73 = load i8, ptr %72, align 1, !tbaa !21
  %74 = icmp eq i8 %73, 117
  br i1 %74, label %76, label %75

75:                                               ; preds = %71, %67
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %68, i64 2
  store ptr %77, ptr %5, align 8, !tbaa !228
  %78 = tail call fastcc i32 @json_code(ptr noundef %0)
  %79 = add i32 %78, -57344
  %80 = icmp ult i32 %79, -1024
  br i1 %80, label %81, label %82

81:                                               ; preds = %76
  tail call fastcc void @json_broken(ptr noundef %0) #57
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
  tail call fastcc void @json_broken(ptr noundef %0) #57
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
  br i1 %113, label %40, label %114, !llvm.loop !395

114:                                              ; preds = %109
  %115 = add nsw i32 %111, -1
  %116 = mul nuw nsw i32 %115, 6
  %117 = lshr i32 %96, %116
  %118 = trunc i32 %117 to i8
  %119 = and i8 %118, 63
  %120 = or disjoint i8 %119, -128
  store i8 %120, ptr %112, align 1, !tbaa !21
  br label %109, !llvm.loop !397

121:                                              ; preds = %24
  %122 = getelementptr inbounds nuw i8, ptr %26, i64 1
  store ptr %122, ptr %5, align 8, !tbaa !228
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %23
}

; Function Attrs: minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef zeroext i1 @json_word(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #49 {
  %3 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %1) #45
  %4 = tail call fastcc i8 @json_next(ptr noundef %0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !228
  %7 = tail call i32 @strncmp(ptr noundef %6, ptr noundef nonnull %1, i64 noundef %3) #45
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 %3
  store ptr %10, ptr %5, align 8, !tbaa !228
  br label %11

11:                                               ; preds = %2, %9
  ret i1 %8
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc noundef zeroext i1 @json_number(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !228
  %4 = load i8, ptr %3, align 1, !tbaa !21
  %5 = icmp eq i8 %4, 45
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store ptr %7, ptr %2, align 8, !tbaa !228
  br label %8

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %3, %1 ]
  %10 = tail call i64 @strspn(ptr noundef nonnull %9, ptr noundef nonnull @.str.237) #45
  switch i64 %10, label %11 [
    i64 0, label %14
    i64 1, label %15
  ]

11:                                               ; preds = %8
  %12 = load i8, ptr %9, align 1, !tbaa !21
  %13 = icmp eq i8 %12, 48
  br i1 %13, label %14, label %15

14:                                               ; preds = %8, %11
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

15:                                               ; preds = %8, %11
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %10
  store ptr %16, ptr %2, align 8, !tbaa !228
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp ne i8 %17, 46
  br i1 %18, label %27, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %16, i64 1
  store ptr %20, ptr %2, align 8, !tbaa !228
  %21 = tail call i64 @strspn(ptr noundef nonnull %20, ptr noundef nonnull @.str.237) #45
  %22 = icmp eq i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 %21
  store ptr %25, ptr %2, align 8, !tbaa !228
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
  store ptr %31, ptr %2, align 8, !tbaa !228
  %32 = load i8, ptr %31, align 1, !tbaa !21
  switch i8 %32, label %35 [
    i8 43, label %33
    i8 45, label %33
  ]

33:                                               ; preds = %30, %30
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 2
  store ptr %34, ptr %2, align 8, !tbaa !228
  br label %35

35:                                               ; preds = %30, %33
  %36 = phi ptr [ %31, %30 ], [ %34, %33 ]
  %37 = tail call i64 @strspn(ptr noundef nonnull %36, ptr noundef nonnull @.str.237) #45
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 %37
  store ptr %41, ptr %2, align 8, !tbaa !228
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
  %13 = load i8, ptr %10, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %30, label %15

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %16 = call i64 @strtoll(ptr noundef nonnull %10, ptr noundef nonnull %3, i32 noundef 10)
  %17 = load ptr, ptr %3, align 8, !tbaa !19
  %18 = icmp eq ptr %17, %10
  br i1 %18, label %29, label %19

19:                                               ; preds = %15
  %20 = icmp eq i64 %9, 0
  %21 = tail call i64 @llvm.abs.i64(i64 %16, i1 true)
  %22 = select i1 %20, i64 %16, i64 %21
  %23 = getelementptr inbounds nuw i64, ptr %2, i64 %9
  store i64 %22, ptr %23, align 8, !tbaa !22
  %24 = load i8, ptr %17, align 1, !tbaa !21
  %25 = icmp ne i8 %24, 0
  %26 = zext i1 %25 to i64
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  %28 = add nuw nsw i64 %9, 1
  br label %8, !llvm.loop !398

29:                                               ; preds = %15
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  br label %30

30:                                               ; preds = %12, %8, %29
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) %2, i64 48, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  ret ptr %4
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc i32 @json_code(ptr noundef nonnull captures(none) %0) unnamed_addr #35 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !228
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
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

27:                                               ; preds = %22, %20, %15
  %28 = phi i32 [ %23, %22 ], [ %21, %20 ], [ %16, %15 ]
  %29 = shl i32 %7, 4
  %30 = add i32 %28, %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 1
  store ptr %31, ptr %2, align 8, !tbaa !228
  %32 = add nuw nsw i32 %6, 1
  br label %4, !llvm.loop !399
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @json_skip(ptr noundef nonnull %0) unnamed_addr #35 {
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
  %7 = load ptr, ptr %6, align 8, !tbaa !228
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 1
  store ptr %8, ptr %6, align 8, !tbaa !228
  tail call fastcc void @json_enter(ptr noundef %0)
  %9 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 93)
  br i1 %9, label %10, label %14

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %12 = load i32, ptr %11, align 4, !tbaa !231
  %13 = add nsw i32 %12, -1
  store i32 %13, ptr %11, align 4, !tbaa !231
  br label %44

14:                                               ; preds = %5, %14
  tail call fastcc void @json_skip(ptr noundef %0)
  %15 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 93)
  br i1 %15, label %14, label %44, !llvm.loop !400

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !228
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store ptr %19, ptr %17, align 8, !tbaa !228
  tail call fastcc void @json_enter(ptr noundef %0)
  %20 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 125)
  br i1 %20, label %21, label %25

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %23 = load i32, ptr %22, align 4, !tbaa !231
  %24 = add nsw i32 %23, -1
  store i32 %24, ptr %22, align 4, !tbaa !231
  br label %44

25:                                               ; preds = %16, %30
  %26 = tail call fastcc i8 @json_next(ptr noundef %0)
  %27 = tail call fastcc ptr @json_text(ptr noundef %0)
  %28 = tail call fastcc zeroext i1 @json_accept(ptr noundef %0, i8 noundef 58)
  br i1 %28, label %30, label %29

29:                                               ; preds = %25
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

30:                                               ; preds = %25
  tail call fastcc void @json_skip(ptr noundef %0)
  %31 = tail call fastcc zeroext i1 @json_more(ptr noundef %0, i8 noundef 125)
  br i1 %31, label %25, label %44, !llvm.loop !401

32:                                               ; preds = %1
  %33 = add i8 %2, -48
  %34 = icmp ult i8 %33, 10
  br i1 %34, label %35, label %37

35:                                               ; preds = %1, %32
  %36 = tail call fastcc zeroext i1 @json_number(ptr noundef %0)
  br label %44

37:                                               ; preds = %32
  %38 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.185)
  br i1 %38, label %44, label %39

39:                                               ; preds = %37
  %40 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.186)
  br i1 %40, label %44, label %41

41:                                               ; preds = %39
  %42 = tail call fastcc zeroext i1 @json_word(ptr noundef %0, ptr noundef nonnull @.str.215)
  br i1 %42, label %44, label %43

43:                                               ; preds = %41
  tail call fastcc void @json_broken(ptr noundef %0) #57
  unreachable

44:                                               ; preds = %30, %14, %3, %37, %39, %41, %35, %21, %10
  ret void
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @without_password(ptr noundef %0) unnamed_addr #35 {
  %2 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(1) @.str.266) #45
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
  %4 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  %5 = tail call fastcc ptr @pg_run(ptr noundef %0, ptr noundef %1, ptr noundef null, i32 noundef 0, ptr noundef nonnull @.str.267, i1 noundef zeroext false, i32 noundef %2)
  tail call void %4(ptr noundef %5) #45
  ret void
}

declare dllimport ptr @LoadLibraryW(ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #12

; Function Attrs: cold minsize noinline noreturn nounwind optsize uwtable
define internal fastcc void @database_problem(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) unnamed_addr #37 {
  %4 = load ptr, ptr @sql_errmsg, align 8, !tbaa !193
  %5 = tail call ptr %4(ptr noundef %0) #45
  %6 = tail call ptr @rt_copy(ptr noundef %5)
  %7 = tail call ptr @rt_join(ptr noundef %1, ptr noundef %6)
  tail call void @rt_fail(ptr noundef %7, i32 noundef %2) #57
  unreachable
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @pg_value(i64 noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
  %3 = alloca [40 x i8], align 16
  %4 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.216)
  br i1 %4, label %5, label %8

5:                                                ; preds = %2
  %6 = inttoptr i64 %0 to ptr
  %7 = tail call fastcc ptr @time_text(ptr noundef %6)
  br label %26

8:                                                ; preds = %2
  %9 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.211)
  br i1 %9, label %10, label %12

10:                                               ; preds = %8
  %11 = inttoptr i64 %0 to ptr
  br label %26

12:                                               ; preds = %8
  %13 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.213)
  br i1 %13, label %14, label %18

14:                                               ; preds = %12
  %15 = and i64 %0, 1
  %16 = icmp eq i64 %15, 0
  %17 = select i1 %16, ptr @.str.296, ptr @.str.295
  br label %26

18:                                               ; preds = %12
  %19 = tail call fastcc zeroext i1 @is_type(ptr noundef %1, ptr noundef nonnull @.str.214)
  br i1 %19, label %20, label %24

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %21 = bitcast i64 %0 to double
  %22 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %3, i64 noundef 40, ptr noundef nonnull @.str.297, double noundef %21)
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

5:                                                ; preds = %80, %2
  %6 = phi i32 [ 0, %2 ], [ %82, %80 ]
  %7 = load ptr, ptr @pg_PQntuples, align 8, !tbaa !193
  %8 = tail call i32 %7(ptr noundef %1) #45
  %9 = icmp slt i32 %6, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %5
  %11 = load ptr, ptr @pg_PQclear, align 8, !tbaa !193
  tail call void %11(ptr noundef %1) #45
  ret ptr %3

12:                                               ; preds = %5
  %13 = load ptr, ptr %4, align 8, !tbaa !249
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !221
  %16 = shl i64 %15, 3
  %17 = tail call fastcc ptr @rt_alloc(i64 noundef %16, i1 noundef zeroext true)
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %19 = ptrtoint ptr %13 to i64
  br label %20

20:                                               ; preds = %78, %12
  %21 = phi i64 [ %79, %78 ], [ 0, %12 ]
  %22 = load i64, ptr %14, align 8, !tbaa !221
  %23 = icmp sgt i64 %22, %21
  br i1 %23, label %24, label %80

24:                                               ; preds = %20
  %25 = load ptr, ptr %18, align 8, !tbaa !223
  %26 = getelementptr inbounds nuw %struct.Field, ptr %25, i64 %21
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !213
  %29 = load ptr, ptr @pg_PQgetisnull, align 8, !tbaa !193
  %30 = trunc nuw nsw i64 %21 to i32
  %31 = tail call i32 %29(ptr noundef %1, i32 noundef %6, i32 noundef %30) #45
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %57, label %33

33:                                               ; preds = %24
  %34 = load ptr, ptr %18, align 8, !tbaa !223
  %35 = getelementptr inbounds nuw %struct.Field, ptr %34, i64 %21
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load i8, ptr %36, align 8, !tbaa !214, !range !237, !noundef !238
  %38 = trunc nuw i8 %37 to i1
  br i1 %38, label %39, label %47

39:                                               ; preds = %33
  %40 = load ptr, ptr @set_default, align 8, !tbaa !193
  %41 = load ptr, ptr @shapes, align 8, !tbaa !205
  %42 = ptrtoint ptr %41 to i64
  %43 = sub i64 %19, %42
  %44 = sdiv exact i64 %43, 24
  %45 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  %46 = tail call ptr %40(i64 noundef %44, i64 noundef %21, ptr noundef %45) #45
  br label %78

47:                                               ; preds = %33
  %48 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.211)
  br i1 %48, label %49, label %51

49:                                               ; preds = %47
  %50 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 ptrtoint (ptr @.str.9 to i64), ptr %50, align 8, !tbaa !22
  br label %78

51:                                               ; preds = %47
  %52 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.216)
  br i1 %52, label %53, label %78

53:                                               ; preds = %51
  %54 = tail call fastcc ptr @text_time(ptr noundef nonnull @.str.9)
  %55 = ptrtoint ptr %54 to i64
  %56 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %55, ptr %56, align 8, !tbaa !22
  br label %78

57:                                               ; preds = %24
  %58 = load ptr, ptr @pg_PQgetvalue, align 8, !tbaa !193
  %59 = tail call ptr %58(ptr noundef %1, i32 noundef %6, i32 noundef %30) #45
  %60 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.216)
  br i1 %60, label %61, label %65

61:                                               ; preds = %57
  %62 = tail call fastcc ptr @text_time(ptr noundef %59)
  %63 = ptrtoint ptr %62 to i64
  %64 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %63, ptr %64, align 8, !tbaa !22
  br label %78

65:                                               ; preds = %57
  %66 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.211)
  br i1 %66, label %67, label %71

67:                                               ; preds = %65
  %68 = tail call ptr @rt_copy(ptr noundef %59)
  %69 = ptrtoint ptr %68 to i64
  %70 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  store i64 %69, ptr %70, align 8, !tbaa !22
  br label %78

71:                                               ; preds = %65
  %72 = tail call fastcc zeroext i1 @is_type(ptr noundef %28, ptr noundef nonnull @.str.214)
  %73 = getelementptr inbounds nuw i64, ptr %17, i64 %21
  br i1 %72, label %74, label %76

74:                                               ; preds = %71
  %75 = tail call double @strtod(ptr noundef captures(none) %59, ptr noundef null) #45
  store double %75, ptr %73, align 8
  br label %78

76:                                               ; preds = %71
  %77 = tail call i64 @strtoll(ptr noundef captures(none) %59, ptr noundef null, i32 noundef 10)
  store i64 %77, ptr %73, align 8, !tbaa !22
  br label %78

78:                                               ; preds = %76, %74, %67, %61, %53, %51, %49, %39
  %79 = add nuw nsw i64 %21, 1
  br label %20, !llvm.loop !402

80:                                               ; preds = %20
  %81 = ptrtoint ptr %17 to i64
  tail call void @rt_list_add(ptr noundef %3, i64 noundef %81)
  %82 = add nuw nsw i32 %6, 1
  br label %5, !llvm.loop !403
}

declare dllimport i32 @GetTempPathW(i32 noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i32 @ioctlsocket(i64 noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @refused(ptr noundef captures(address) initializes((72, 73)) %0, i32 noundef range(i32 400, 502) %1) unnamed_addr #35 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 72
  store i8 1, ptr %3, align 8, !tbaa !309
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
  %13 = load i8, ptr %12, align 1, !tbaa !21
  %14 = icmp eq i8 %13, 38
  br i1 %14, label %17, label %15

15:                                               ; preds = %11
  %16 = add nuw i64 %8, 1
  br label %7, !llvm.loop !404

17:                                               ; preds = %7, %11
  %18 = getelementptr i8, ptr %0, i64 %5
  br label %19

19:                                               ; preds = %26, %17
  %20 = phi i64 [ 0, %17 ], [ %27, %26 ]
  %21 = icmp eq i64 %20, %8
  br i1 %21, label %28, label %22

22:                                               ; preds = %19
  %23 = getelementptr i8, ptr %18, i64 %20
  %24 = load i8, ptr %23, align 1, !tbaa !21
  %25 = icmp eq i8 %24, 61
  br i1 %25, label %28, label %26

26:                                               ; preds = %22
  %27 = add i64 %20, 1
  br label %19, !llvm.loop !405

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
  store i64 %47, ptr %48, align 8, !tbaa !22
  br label %49

49:                                               ; preds = %45, %43
  %50 = add i64 %5, 1
  %51 = add i64 %50, %8
  br label %4, !llvm.loop !406

52:                                               ; preds = %38, %4
  ret i1 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare dso_local i64 @strtoull(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #19

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @header_part(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #35 {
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
  %17 = load i8, ptr %16, align 1, !tbaa !21
  %18 = icmp eq i8 %17, 61
  br i1 %18, label %20, label %19

19:                                               ; preds = %15, %9
  br label %5, !llvm.loop !407

20:                                               ; preds = %15
  %21 = ptrtoint ptr %12 to i64
  %22 = ptrtoint ptr %3 to i64
  %23 = sub i64 %21, %22
  %24 = getelementptr inbounds i8, ptr %0, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %4
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 1
  %27 = load i8, ptr %26, align 1, !tbaa !21
  %28 = icmp eq i8 %27, 34
  br i1 %28, label %29, label %33

29:                                               ; preds = %20
  %30 = getelementptr inbounds nuw i8, ptr %25, i64 2
  %31 = tail call i64 @strcspn(ptr noundef nonnull %30, ptr noundef nonnull @.str.2)
  %32 = tail call fastcc ptr @copy_part(ptr noundef nonnull %30, i64 noundef %31)
  br label %37

33:                                               ; preds = %20
  %34 = tail call i64 @strcspn(ptr noundef nonnull %26, ptr noundef nonnull @.str.383)
  %35 = tail call fastcc ptr @copy_part(ptr noundef nonnull %26, i64 noundef %34)
  %36 = tail call ptr @rt_trim(ptr noundef %35)
  br label %37

37:                                               ; preds = %5, %29, %33
  %38 = phi ptr [ %36, %33 ], [ %32, %29 ], [ null, %5 ]
  ret ptr %38
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc ptr @keep_upload(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4) unnamed_addr #35 {
  %6 = alloca [261 x i16], align 16
  %7 = alloca [1136 x i8], align 16
  %8 = load i8, ptr @upload_folder, align 16, !tbaa !21
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %10, label %26

10:                                               ; preds = %5
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %11 = call i32 @GetTempPathW(i32 noundef 261, ptr noundef nonnull %6) #45
  %12 = call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %6, i32 noundef -1, ptr noundef nonnull @upload_folder, i32 noundef 1064, ptr noundef null, ptr noundef null) #45
  %13 = sext i32 %12 to i64
  %14 = getelementptr i8, ptr @upload_folder, i64 %13
  %15 = getelementptr i8, ptr %14, i64 -1
  %16 = sub nsw i64 1105, %13
  %17 = call i64 @rt_random_bits()
  %18 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef %15, i64 noundef %16, ptr noundef nonnull @.str.331, i64 noundef %17)
  %19 = call fastcc ptr @wide(ptr noundef nonnull @upload_folder)
  %20 = call i32 @CreateDirectoryW(ptr noundef %19, ptr noundef null) #45
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %10
  store i8 0, ptr @upload_folder, align 16, !tbaa !21
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %73

23:                                               ; preds = %10
  %24 = load i8, ptr @upload_folder, align 16, !tbaa !21
  %25 = icmp eq i8 %24, 0
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br i1 %25, label %73, label %26

26:                                               ; preds = %23, %5
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %27 = load i64, ptr @keep_upload.count, align 8, !tbaa !22
  %28 = add i64 %27, 1
  store i64 %28, ptr @keep_upload.count, align 8, !tbaa !22
  %29 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 1136, ptr noundef nonnull @.str.391, ptr noundef nonnull @upload_folder, i64 noundef %28)
  %30 = call fastcc ptr @open_file(ptr noundef nonnull %7, ptr noundef nonnull @.str.30)
  %31 = icmp eq ptr %30, null
  br i1 %31, label %38, label %32

32:                                               ; preds = %26
  %33 = call i64 @fwrite(ptr noundef %3, i64 noundef 1, i64 noundef %4, ptr noundef nonnull %30)
  %34 = icmp eq i64 %33, %4
  %35 = call i32 @fclose(ptr noundef nonnull %30)
  %36 = icmp eq i32 %35, 0
  %37 = and i1 %34, %36
  br label %38

38:                                               ; preds = %26, %32
  %39 = phi i1 [ %37, %32 ], [ false, %26 ]
  %40 = load i32, ptr @upload_count, align 4, !tbaa !10
  %41 = load i32, ptr @upload_room, align 4, !tbaa !10
  %42 = icmp eq i32 %40, %41
  %43 = load ptr, ptr @upload_files, align 8, !tbaa !172
  br i1 %42, label %44, label %52

44:                                               ; preds = %38
  %45 = shl nsw i32 %40, 1
  %46 = add nsw i32 %45, 8
  store i32 %46, ptr @upload_room, align 4, !tbaa !10
  %47 = sext i32 %46 to i64
  %48 = shl nsw i64 %47, 3
  %49 = call ptr @realloc(ptr noundef %43, i64 noundef %48) #61
  store ptr %49, ptr @upload_files, align 8, !tbaa !172
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %44
  call fastcc void @out_of_memory() #57
  unreachable

52:                                               ; preds = %44, %38
  %53 = phi ptr [ %49, %44 ], [ %43, %38 ]
  %54 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %7) #45
  %55 = add i64 %54, 1
  %56 = call ptr @malloc(i64 noundef %55) #60
  %57 = sext i32 %40 to i64
  %58 = getelementptr inbounds ptr, ptr %53, i64 %57
  store ptr %56, ptr %58, align 8, !tbaa !19
  %59 = icmp eq ptr %56, null
  br i1 %59, label %60, label %61

60:                                               ; preds = %52
  call fastcc void @out_of_memory() #57
  unreachable

61:                                               ; preds = %52
  %62 = add nsw i32 %40, 1
  store i32 %62, ptr @upload_count, align 4, !tbaa !10
  %63 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %56, ptr noundef nonnull dereferenceable(1) %7) #45
  br i1 %39, label %64, label %71

64:                                               ; preds = %61
  %65 = call fastcc ptr @rt_alloc(i64 noundef 40, i1 noundef zeroext true)
  %66 = call ptr @rt_copy(ptr noundef nonnull %7)
  store ptr %0, ptr %65, align 8, !tbaa !19
  %67 = getelementptr inbounds nuw i8, ptr %65, i64 8
  store ptr %1, ptr %67, align 8, !tbaa !19
  %68 = getelementptr inbounds nuw i8, ptr %65, i64 16
  store ptr %2, ptr %68, align 8, !tbaa !19
  %69 = getelementptr inbounds nuw i8, ptr %65, i64 24
  store i64 %4, ptr %69, align 8, !tbaa !22
  %70 = getelementptr inbounds nuw i8, ptr %65, i64 32
  store ptr %66, ptr %70, align 8, !tbaa !19
  br label %71

71:                                               ; preds = %61, %64
  %72 = phi ptr [ %65, %64 ], [ null, %61 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %73

73:                                               ; preds = %22, %23, %71
  %74 = phi ptr [ %72, %71 ], [ null, %23 ], [ null, %22 ]
  ret ptr %74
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
  br label %18, !llvm.loop !408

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
  br label %7, !llvm.loop !409

55:                                               ; preds = %7
  store i8 0, ptr %9, align 1, !tbaa !21
  br label %56

56:                                               ; preds = %46, %22, %35, %55
  %57 = phi ptr [ %5, %55 ], [ null, %22 ], [ null, %35 ], [ null, %46 ]
  ret ptr %57
}

; Function Attrs: minsize nofree norecurse nounwind memory(argmem: read) uwtable
define internal fastcc noundef ptr @find_bytes(ptr noundef readonly captures(ret: address, provenance) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) unnamed_addr #50 {
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %2) #45
  br label %5

5:                                                ; preds = %17, %3
  %6 = phi i64 [ 0, %3 ], [ %18, %17 ]
  %7 = add i64 %6, %4
  %8 = icmp ugt i64 %7, %1
  br i1 %8, label %19, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %11 = load i8, ptr %10, align 1, !tbaa !21
  %12 = load i8, ptr %2, align 1, !tbaa !21
  %13 = icmp eq i8 %11, %12
  br i1 %13, label %14, label %17

14:                                               ; preds = %9
  %15 = tail call i32 @memcmp(ptr noundef nonnull %10, ptr noundef nonnull %2, i64 noundef %4)
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %19, label %17

17:                                               ; preds = %9, %14
  %18 = add i64 %6, 1
  br label %5, !llvm.loop !410

19:                                               ; preds = %14, %5
  %20 = phi ptr [ null, %5 ], [ %10, %14 ]
  ret ptr %20
}

declare dllimport i32 @send(i64 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @tls_waits(ptr noundef captures(none) initializes((89, 90)) %0, i32 noundef range(i32 2, 1) %1) unnamed_addr #35 {
  %3 = load ptr, ptr @tls_SSL_get_error, align 8, !tbaa !193
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %5 = load ptr, ptr %4, align 8, !tbaa !347
  %6 = tail call i32 %3(ptr noundef %5, i32 noundef %1) #45
  %7 = icmp eq i32 %6, 3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 89
  %9 = zext i1 %7 to i8
  store i8 %9, ptr %8, align 1, !tbaa !351
  %10 = and i32 %6, -2
  %11 = icmp eq i32 %10, 2
  ret i1 %11
}

; Function Attrs: minsize nounwind uwtable
define internal fastcc zeroext i1 @would_wait() unnamed_addr #35 {
  %1 = tail call i32 @WSAGetLastError() #45
  %2 = icmp eq i32 %1, 10035
  ret i1 %2
}

declare dllimport i32 @WSAGetLastError() local_unnamed_addr #9

; Function Attrs: minsize nounwind uwtable
define internal fastcc void @answer_data(ptr noundef captures(address) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(address_is_null) %4) unnamed_addr #35 {
  %6 = alloca [128 x i8], align 16
  %7 = alloca [300 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = trunc i64 %1 to i32
  %10 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.393, i32 noundef %9)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  %11 = call fastcc ptr @reason(i64 noundef %1)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %11)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.133)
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
  %21 = load ptr, ptr %13, align 8, !tbaa !115
  %22 = getelementptr inbounds nuw %struct.Entry, ptr %21, i64 %17
  %23 = load i64, ptr %22, align 8, !tbaa !118
  %24 = inttoptr i64 %23 to ptr
  %25 = call ptr @rt_lower(ptr noundef %24)
  %26 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(15) @.str.367) #45
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %29

28:                                               ; preds = %59, %20, %29, %32
  br label %14, !llvm.loop !411

29:                                               ; preds = %20
  %30 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.380) #45
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %28, label %32

32:                                               ; preds = %29
  %33 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(18) @.str.366) #45
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %28, label %35

35:                                               ; preds = %32
  %36 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %25, ptr noundef nonnull dereferenceable(11) @.str.328) #45
  %37 = icmp eq i32 %36, 0
  %38 = load ptr, ptr %13, align 8, !tbaa !115
  %39 = getelementptr inbounds nuw %struct.Entry, ptr %38, i64 %17
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !127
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
  %51 = load ptr, ptr %13, align 8, !tbaa !115
  %52 = getelementptr inbounds nuw %struct.Entry, ptr %51, i64 %17
  %53 = load i64, ptr %52, align 8, !tbaa !118
  %54 = inttoptr i64 %53 to ptr
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef %54)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.5)
  call fastcc void @put(ptr noundef nonnull %8, ptr noundef %44, i64 noundef %50)
  %55 = load i8, ptr @through_https, align 1, !range !237
  %56 = trunc nuw i8 %55 to i1
  %57 = select i1 %37, i1 %56, i1 false
  br i1 %57, label %58, label %59

58:                                               ; preds = %49
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.394)
  br label %59

59:                                               ; preds = %58, %49
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.133)
  %60 = getelementptr inbounds nuw i8, ptr %44, i64 %50
  %61 = load i8, ptr %60, align 1, !tbaa !21
  %62 = icmp eq i8 %61, 0
  %63 = getelementptr i8, ptr %60, i64 1
  br i1 %62, label %28, label %43

64:                                               ; preds = %19
  br i1 %12, label %67, label %65

65:                                               ; preds = %64
  %66 = call fastcc zeroext i1 @has_header(ptr noundef nonnull %4, ptr noundef nonnull @.str.100)
  br i1 %66, label %68, label %67

67:                                               ; preds = %65, %64
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.395)
  br label %68

68:                                               ; preds = %19, %19, %67, %65
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.396)
  %69 = load ptr, ptr @asking, align 8, !tbaa !304
  %70 = icmp eq ptr %0, %69
  br i1 %70, label %71, label %84

71:                                               ; preds = %68
  %72 = call fastcc ptr @allowed_origin()
  %73 = icmp eq ptr %72, null
  br i1 %73, label %84, label %74

74:                                               ; preds = %71
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull @.str.397)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %72)
  %75 = load i8, ptr %72, align 1
  %76 = icmp eq i8 %75, 42
  br i1 %76, label %77, label %82

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %79 = load i8, ptr %78, align 1
  %80 = icmp eq i8 %79, 0
  %81 = select i1 %80, ptr @.str.133, ptr @.str.398
  br label %82

82:                                               ; preds = %74, %77
  %83 = phi ptr [ @.str.398, %74 ], [ %81, %77 ]
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %83)
  br label %84

84:                                               ; preds = %68, %82, %71
  %85 = load i8, ptr @logs_requests, align 1, !tbaa !32, !range !237, !noundef !238
  %86 = trunc nuw i8 %85 to i1
  br i1 %86, label %87, label %104

87:                                               ; preds = %84
  %88 = load ptr, ptr @asking, align 8, !tbaa !304
  %89 = icmp eq ptr %0, %88
  %90 = load i8, ptr @asked_method, align 16
  %91 = icmp ne i8 %90, 0
  %92 = select i1 %89, i1 %91, i1 false
  %93 = icmp sgt i64 %1, 199
  %94 = and i1 %93, %92
  br i1 %94, label %95, label %104

95:                                               ; preds = %87
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %96 = call i64 @GetTickCount64() #45
  %97 = load i64, ptr @asked_at, align 8, !tbaa !22
  %98 = sub i64 %96, %97
  %99 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %7, i64 noundef 300, ptr noundef nonnull @.str.399, ptr noundef nonnull @asked_method, ptr noundef nonnull @asked_path, i32 noundef %9, i64 noundef %98)
  %100 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %101 = call i32 @fputs(ptr noundef nonnull %7, ptr noundef %100)
  %102 = call ptr @__acrt_iob_func(i32 noundef 1) #45
  %103 = call i32 @fflush(ptr noundef %102)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  br label %104

104:                                              ; preds = %95, %87, %84
  switch i64 %1, label %105 [
    i64 304, label %107
    i64 204, label %107
  ]

105:                                              ; preds = %104
  %106 = call i32 (ptr, i64, ptr, ...) @write_text(ptr noundef nonnull %6, i64 noundef 128, ptr noundef nonnull @.str.400, i64 noundef %3)
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %6)
  br label %107

107:                                              ; preds = %104, %104, %105
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %109 = load i8, ptr %108, align 8, !tbaa !309, !range !237, !noundef !238
  %110 = trunc nuw i8 %109 to i1
  %111 = select i1 %110, ptr @.str.401, ptr @.str.133
  call fastcc void @put_text(ptr noundef nonnull %8, ptr noundef nonnull %111)
  switch i64 %1, label %112 [
    i64 304, label %119
    i64 204, label %119
  ]

112:                                              ; preds = %107
  %113 = load ptr, ptr @asking, align 8, !tbaa !304
  %114 = icmp eq ptr %0, %113
  %115 = load i8, ptr @asking_head, align 1, !range !237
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

declare dllimport i32 @closesocket(i64 noundef) local_unnamed_addr #9

declare dllimport i32 @recv(i64 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #9

declare dllimport i64 @accept(i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dllimport i64 @GetTickCount64() local_unnamed_addr #9

declare dllimport i32 @GetFileAttributesExW(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #51

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #52

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #53

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #52

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #52

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #54

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #52

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #51

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare ptr @llvm.load.relative.i64(ptr, i64) #55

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
attributes #16 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold noreturn nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
attributes #47 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #48 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #49 = { minsize nofree norecurse nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #50 = { minsize nofree norecurse nounwind memory(argmem: read) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #51 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #52 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #53 = { nofree nounwind }
attributes #54 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #55 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #56 = { nounwind returns_twice }
attributes #57 = { cold noreturn }
attributes #58 = { noreturn nounwind }
attributes #59 = { cold noreturn nounwind }
attributes #60 = { allocsize(0) }
attributes #61 = { allocsize(1) }
attributes #62 = { allocsize(0,1) }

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
!25 = !{!"long", !12, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"short", !12, i64 0}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!31, !31, i64 0}
!31 = !{!"any p2 pointer", !16, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"_Bool", !12, i64 0}
!34 = !{!35, !20, i64 48}
!35 = !{!"Block", !36, i64 0, !23, i64 8, !23, i64 16, !23, i64 24, !23, i64 32, !33, i64 40, !20, i64 48, !20, i64 56}
!36 = !{!"p1 _ZTS5Block", !16, i64 0}
!37 = !{!35, !20, i64 56}
!38 = !{!36, !36, i64 0}
!39 = !{!35, !36, i64 0}
!40 = !{!41, !41, i64 0}
!41 = !{!"p2 _ZTS5Block", !31, i64 0}
!42 = distinct !{!42, !29}
!43 = distinct !{!43, !29}
!44 = !{!45, !45, i64 0}
!45 = !{!"p1 _ZTS4Cell", !16, i64 0}
!46 = !{!47, !45, i64 0}
!47 = !{!"Cell", !45, i64 0}
!48 = distinct !{!48, !49}
!49 = !{!"llvm.loop.unroll.disable"}
!50 = distinct !{!50, !29}
!51 = distinct !{!51, !29}
!52 = distinct !{!52, !29, !53, !54}
!53 = !{!"llvm.loop.isvectorized", i32 1}
!54 = !{!"llvm.loop.unroll.runtime.disable"}
!55 = distinct !{!55, !29, !54, !53}
!56 = distinct !{!56, !29}
!57 = distinct !{!57, !29}
!58 = distinct !{!58, !29, !53, !54}
!59 = distinct !{!59, !29, !54, !53}
!60 = distinct !{!60, !29}
!61 = distinct !{!61, !49}
!62 = distinct !{!62, !29}
!63 = distinct !{!63, !29}
!64 = distinct !{!64, !29}
!65 = distinct !{!65, !29}
!66 = distinct !{!66, !29, !53, !54}
!67 = distinct !{!67, !29, !54, !53}
!68 = distinct !{!68, !29}
!69 = distinct !{!69, !29}
!70 = distinct !{!70, !29}
!71 = distinct !{!71, !29}
!72 = distinct !{!72, !29}
!73 = distinct !{!73, !29}
!74 = !{!75, !23, i64 24}
!75 = !{!"List", !23, i64 0, !23, i64 8, !76, i64 16, !23, i64 24}
!76 = !{!"p1 long long", !16, i64 0}
!77 = !{!76, !76, i64 0}
!78 = !{!75, !23, i64 0}
!79 = !{!75, !76, i64 16}
!80 = !{!75, !23, i64 8}
!81 = distinct !{!81, !29}
!82 = distinct !{!82, !29}
!83 = distinct !{!83, !29}
!84 = distinct !{!84, !29}
!85 = distinct !{!85, !29}
!86 = distinct !{!86, !29}
!87 = distinct !{!87, !29, !88}
!88 = !{!"llvm.loop.peeled.count", i32 1}
!89 = distinct !{!89, !29, !88}
!90 = distinct !{!90, !29}
!91 = distinct !{!91, !29, !53, !54}
!92 = distinct !{!92, !29, !54, !53}
!93 = distinct !{!93, !29, !53, !54}
!94 = distinct !{!94, !29, !54, !53}
!95 = distinct !{!95, !29}
!96 = distinct !{!96, !29}
!97 = distinct !{!97, !29}
!98 = distinct !{!98, !29}
!99 = distinct !{!99, !29}
!100 = distinct !{!100, !29}
!101 = distinct !{!101, !29}
!102 = distinct !{!102, !29}
!103 = distinct !{!103, !29}
!104 = distinct !{!104, !29}
!105 = distinct !{!105, !29}
!106 = !{!107, !23, i64 48}
!107 = !{!"Map", !23, i64 0, !23, i64 8, !23, i64 16, !108, i64 24, !109, i64 32, !23, i64 40, !23, i64 48, !23, i64 56}
!108 = !{!"p1 _ZTS5Entry", !16, i64 0}
!109 = !{!"p1 int", !16, i64 0}
!110 = !{!107, !23, i64 56}
!111 = distinct !{!111, !29}
!112 = !{!107, !23, i64 0}
!113 = !{!107, !109, i64 32}
!114 = !{!107, !23, i64 40}
!115 = !{!107, !108, i64 24}
!116 = !{!117, !23, i64 16}
!117 = !{!"Entry", !23, i64 0, !23, i64 8, !23, i64 16}
!118 = !{!117, !23, i64 0}
!119 = !{!107, !23, i64 8}
!120 = !{!107, !23, i64 16}
!121 = distinct !{!121, !29}
!122 = !{i64 0, i64 8, !22, i64 8, i64 8, !22, i64 16, i64 8, !22}
!123 = distinct !{!123, !29}
!124 = distinct !{!124, !29}
!125 = distinct !{!125, !29}
!126 = distinct !{!126, !29}
!127 = !{!117, !23, i64 8}
!128 = distinct !{!128, !29}
!129 = distinct !{!129, !29}
!130 = distinct !{!130, !29}
!131 = distinct !{!131, !29}
!132 = distinct !{!132, !29}
!133 = distinct !{!133, !29}
!134 = distinct !{!134, !29}
!135 = distinct !{!135, !29}
!136 = distinct !{!136, !29}
!137 = distinct !{!137, !29}
!138 = distinct !{!138, !29, !53, !54}
!139 = distinct !{!139, !29, !54, !53}
!140 = distinct !{!140, !29}
!141 = distinct !{!141, !29}
!142 = distinct !{!142, !29, !88}
!143 = distinct !{!143, !29}
!144 = distinct !{!144, !29}
!145 = distinct !{!145, !29, !53, !54}
!146 = distinct !{!146, !29, !54, !53}
!147 = !{!148, !23, i64 0}
!148 = !{!"Pair", !23, i64 0, !23, i64 8, !11, i64 16, !11, i64 20}
!149 = !{!148, !23, i64 8}
!150 = !{!148, !11, i64 16}
!151 = !{!148, !11, i64 20}
!152 = !{i64 0, i64 8, !22, i64 8, i64 8, !22, i64 16, i64 4, !10, i64 20, i64 4, !10}
!153 = distinct !{!153, !29}
!154 = distinct !{!154, !29}
!155 = distinct !{!155, !29}
!156 = distinct !{!156, !29}
!157 = distinct !{!157, !29}
!158 = distinct !{!158, !29}
!159 = distinct !{!159, !29}
!160 = distinct !{!160, !29, !53, !54}
!161 = distinct !{!161, !29, !54, !53}
!162 = distinct !{!162, !29}
!163 = distinct !{!163, !29}
!164 = distinct !{!164, !29}
!165 = distinct !{!165, !29}
!166 = distinct !{!166, !29}
!167 = distinct !{!167, !29}
!168 = distinct !{!168, !29}
!169 = distinct !{!169, !29}
!170 = distinct !{!170, !29}
!171 = distinct !{!171, !29}
!172 = !{!173, !173, i64 0}
!173 = !{!"p2 omnipotent char", !31, i64 0}
!174 = !{!175, !175, i64 0}
!175 = !{!"p1 short", !16, i64 0}
!176 = distinct !{!176, !29}
!177 = distinct !{!177, !29}
!178 = distinct !{!178, !29}
!179 = !{!180, !25, i64 60}
!180 = !{!"_STARTUPINFOW", !25, i64 0, !175, i64 8, !175, i64 16, !175, i64 24, !25, i64 32, !25, i64 36, !25, i64 40, !25, i64 44, !25, i64 48, !25, i64 52, !25, i64 56, !25, i64 60, !27, i64 64, !27, i64 66, !20, i64 72, !16, i64 80, !16, i64 88, !16, i64 96}
!181 = !{!180, !16, i64 80}
!182 = !{!180, !16, i64 96}
!183 = !{!180, !16, i64 88}
!184 = !{!185, !16, i64 0}
!185 = !{!"_PROCESS_INFORMATION", !16, i64 0, !16, i64 8, !25, i64 16, !25, i64 20}
!186 = !{!185, !16, i64 8}
!187 = !{!188, !23, i64 0}
!188 = !{!"timespec", !23, i64 0, !25, i64 8}
!189 = !{!188, !25, i64 8}
!190 = distinct !{!190, !29}
!191 = !{!192, !27, i64 14}
!192 = !{!"_SYSTEMTIME", !27, i64 0, !27, i64 2, !27, i64 4, !27, i64 6, !27, i64 8, !27, i64 10, !27, i64 12, !27, i64 14}
!193 = !{!16, !16, i64 0}
!194 = !{!195, !23, i64 104}
!195 = !{!"Sha", !12, i64 0, !12, i64 32, !23, i64 96, !23, i64 104}
!196 = !{!195, !23, i64 96}
!197 = distinct !{!197, !29}
!198 = distinct !{!198, !29}
!199 = distinct !{!199, !29}
!200 = distinct !{!200, !29}
!201 = !{i64 0, i64 32, !21, i64 32, i64 64, !21, i64 96, i64 8, !22, i64 104, i64 8, !22}
!202 = distinct !{!202, !29, !53, !54}
!203 = distinct !{!203, !29}
!204 = distinct !{!204, !29}
!205 = !{!206, !206, i64 0}
!206 = !{!"p1 _ZTS5Shape", !16, i64 0}
!207 = distinct !{!207, !29}
!208 = !{!209, !209, i64 0}
!209 = !{!"p1 _ZTS5Field", !16, i64 0}
!210 = distinct !{!210, !29}
!211 = !{!212, !20, i64 0}
!212 = !{!"Field", !20, i64 0, !20, i64 8, !33, i64 16}
!213 = !{!212, !20, i64 8}
!214 = !{!212, !33, i64 16}
!215 = distinct !{!215, !29}
!216 = !{!217, !20, i64 0}
!217 = !{!"Buffer", !20, i64 0, !23, i64 8, !23, i64 16}
!218 = distinct !{!218, !29}
!219 = distinct !{!219, !29}
!220 = distinct !{!220, !29}
!221 = !{!222, !23, i64 8}
!222 = !{!"Shape", !20, i64 0, !23, i64 8, !209, i64 16}
!223 = !{!222, !209, i64 16}
!224 = distinct !{!224, !29}
!225 = !{!217, !23, i64 8}
!226 = !{!227, !20, i64 0}
!227 = !{!"Reader", !20, i64 0, !20, i64 8, !20, i64 16, !11, i64 24, !11, i64 28}
!228 = !{!227, !20, i64 8}
!229 = !{!227, !20, i64 16}
!230 = !{!227, !11, i64 24}
!231 = !{!227, !11, i64 28}
!232 = distinct !{!232, !29}
!233 = distinct !{!233, !29}
!234 = !{!222, !20, i64 0}
!235 = distinct !{!235, !29}
!236 = distinct !{!236, !29}
!237 = !{i8 0, i8 2}
!238 = !{}
!239 = distinct !{!239, !29}
!240 = distinct !{!240, !29}
!241 = distinct !{!241, !29}
!242 = !{!243, !243, i64 0}
!243 = !{!"p1 _ZTS5Table", !16, i64 0}
!244 = !{!245, !246, i64 48}
!245 = !{!"Table", !243, i64 0, !20, i64 8, !16, i64 16, !206, i64 24, !23, i64 32, !20, i64 40, !246, i64 48}
!246 = !{!"p1 _ZTS4Link", !16, i64 0}
!247 = !{!245, !20, i64 8}
!248 = distinct !{!248, !29}
!249 = !{!245, !206, i64 24}
!250 = !{!246, !246, i64 0}
!251 = !{!252, !16, i64 0}
!252 = !{!"Link", !16, i64 0, !11, i64 8}
!253 = !{!245, !20, i64 40}
!254 = !{!245, !23, i64 32}
!255 = distinct !{!255, !29}
!256 = distinct !{!256, !29}
!257 = distinct !{!257, !29}
!258 = distinct !{!258, !29}
!259 = !{!245, !16, i64 16}
!260 = distinct !{!260, !29}
!261 = distinct !{!261, !29}
!262 = distinct !{!262, !29}
!263 = distinct !{!263, !29}
!264 = distinct !{!264, !29}
!265 = distinct !{!265, !29}
!266 = distinct !{!266, !29}
!267 = distinct !{!267, !29}
!268 = distinct !{!268, !29}
!269 = distinct !{!269, !29}
!270 = distinct !{!270, !29}
!271 = distinct !{!271, !29}
!272 = distinct !{!272, !29}
!273 = distinct !{!273, !29}
!274 = distinct !{!274, !29}
!275 = distinct !{!275, !29}
!276 = distinct !{!276, !29}
!277 = distinct !{!277, !29}
!278 = distinct !{!278, !29}
!279 = !{!252, !11, i64 8}
!280 = distinct !{!280, !29}
!281 = distinct !{!281, !29}
!282 = distinct !{!282, !29}
!283 = !{!284, !20, i64 8}
!284 = !{!"Response", !23, i64 0, !20, i64 8, !285, i64 16, !20, i64 24}
!285 = !{!"p1 _ZTS3Map", !16, i64 0}
!286 = !{!284, !20, i64 24}
!287 = !{!284, !285, i64 16}
!288 = !{!284, !23, i64 0}
!289 = distinct !{!289, !29}
!290 = distinct !{!290, !29}
!291 = distinct !{!291, !29}
!292 = distinct !{!292, !29}
!293 = distinct !{!293, !29}
!294 = !{!295, !27, i64 0}
!295 = !{!"sockaddr_in", !27, i64 0, !27, i64 2, !296, i64 4, !12, i64 8}
!296 = !{!"in_addr", !12, i64 0}
!297 = !{!295, !27, i64 2}
!298 = distinct !{!298, !29}
!299 = !{!217, !23, i64 16}
!300 = !{!301, !301, i64 0}
!301 = !{!"p1 _ZTS3Job", !16, i64 0}
!302 = distinct !{!302, !29}
!303 = distinct !{!303, !29}
!304 = !{!305, !305, i64 0}
!305 = !{!"p1 _ZTS10Connection", !16, i64 0}
!306 = !{!307, !23, i64 40}
!307 = !{!"Connection", !23, i64 0, !217, i64 8, !217, i64 32, !23, i64 56, !23, i64 64, !33, i64 72, !16, i64 80, !33, i64 88, !33, i64 89}
!308 = !{!307, !23, i64 16}
!309 = !{!307, !33, i64 72}
!310 = !{!307, !20, i64 8}
!311 = !{!312, !20, i64 0}
!312 = !{!"Request", !20, i64 0, !20, i64 8, !20, i64 16, !285, i64 24, !285, i64 32, !285, i64 40, !23, i64 48, !285, i64 56, !285, i64 64, !313, i64 72}
!313 = !{!"p1 _ZTS4List", !16, i64 0}
!314 = !{!312, !20, i64 16}
!315 = !{!312, !285, i64 24}
!316 = !{!312, !285, i64 32}
!317 = !{!312, !285, i64 40}
!318 = !{!312, !285, i64 56}
!319 = !{!312, !285, i64 64}
!320 = !{!312, !313, i64 72}
!321 = distinct !{!321, !29}
!322 = !{!312, !20, i64 8}
!323 = distinct !{!323, !29}
!324 = distinct !{!324, !29}
!325 = distinct !{!325, !29}
!326 = distinct !{!326, !29}
!327 = distinct !{!327, !29}
!328 = distinct !{!328, !29}
!329 = distinct !{!329, !29}
!330 = distinct !{!330, !29}
!331 = !{!312, !23, i64 48}
!332 = distinct !{!332, !29}
!333 = distinct !{!333, !29}
!334 = distinct !{!334, !29}
!335 = !{!336, !23, i64 16}
!336 = !{!"Job", !20, i64 0, !23, i64 8, !23, i64 16}
!337 = distinct !{!337, !29}
!338 = !{!336, !23, i64 8}
!339 = !{!285, !285, i64 0}
!340 = !{!313, !313, i64 0}
!341 = !{!336, !20, i64 0}
!342 = !{!343, !23, i64 0}
!343 = !{!"pollfd", !23, i64 0, !27, i64 8, !27, i64 10}
!344 = !{!343, !27, i64 8}
!345 = !{!307, !23, i64 64}
!346 = distinct !{!346, !29}
!347 = !{!307, !16, i64 80}
!348 = !{!307, !23, i64 0}
!349 = !{!307, !20, i64 32}
!350 = !{i64 0, i64 8, !22, i64 8, i64 8, !19, i64 16, i64 8, !22, i64 24, i64 8, !22, i64 32, i64 8, !19, i64 40, i64 8, !22, i64 48, i64 8, !22, i64 56, i64 8, !22, i64 64, i64 8, !22, i64 72, i64 1, !32, i64 80, i64 8, !193, i64 88, i64 1, !32, i64 89, i64 1, !32}
!351 = !{!307, !33, i64 89}
!352 = distinct !{!352, !29}
!353 = !{!343, !27, i64 10}
!354 = distinct !{!354, !29}
!355 = !{!307, !33, i64 88}
!356 = distinct !{!356, !29}
!357 = distinct !{!357, !29}
!358 = !{!307, !23, i64 56}
!359 = distinct !{!359, !29}
!360 = distinct !{!360, !29}
!361 = distinct !{!361, !29}
!362 = !{!363, !25, i64 28}
!363 = !{!"_WIN32_FILE_ATTRIBUTE_DATA", !25, i64 0, !364, i64 4, !364, i64 12, !364, i64 20, !25, i64 28, !25, i64 32}
!364 = !{!"_FILETIME", !25, i64 0, !25, i64 4}
!365 = !{!363, !25, i64 32}
!366 = distinct !{!366, !29}
!367 = distinct !{!367, !29}
!368 = !{!369, !370, i64 0}
!369 = !{!"_EXCEPTION_POINTERS", !370, i64 0, !371, i64 8}
!370 = !{!"p1 _ZTS17_EXCEPTION_RECORD", !16, i64 0}
!371 = !{!"p1 _ZTS8_CONTEXT", !16, i64 0}
!372 = !{!373, !25, i64 0}
!373 = !{!"_EXCEPTION_RECORD", !25, i64 0, !25, i64 4, !370, i64 8, !16, i64 16, !25, i64 24, !12, i64 32}
!374 = distinct !{!374, !29}
!375 = distinct !{!375, !29}
!376 = !{!35, !23, i64 16}
!377 = distinct !{!377, !29}
!378 = !{!35, !23, i64 24}
!379 = distinct !{!379, !49}
!380 = distinct !{!380, !29}
!381 = !{!35, !23, i64 32}
!382 = distinct !{!382, !29}
!383 = !{!35, !33, i64 40}
!384 = distinct !{!384, !29}
!385 = !{!35, !23, i64 8}
!386 = distinct !{!386, !29}
!387 = distinct !{!387, !29}
!388 = distinct !{!388, !29}
!389 = distinct !{!389, !29}
!390 = distinct !{!390, !29}
!391 = distinct !{!391, !29}
!392 = distinct !{!392, !29}
!393 = distinct !{!393, !29}
!394 = distinct !{!394, !29}
!395 = distinct !{!395, !29}
!396 = distinct !{!396, !29}
!397 = distinct !{!397, !29}
!398 = distinct !{!398, !29}
!399 = distinct !{!399, !29}
!400 = distinct !{!400, !29}
!401 = distinct !{!401, !29}
!402 = distinct !{!402, !29}
!403 = distinct !{!403, !29}
!404 = distinct !{!404, !29}
!405 = distinct !{!405, !29}
!406 = distinct !{!406, !29}
!407 = distinct !{!407, !29}
!408 = distinct !{!408, !29}
!409 = distinct !{!409, !29}
!410 = distinct !{!410, !29}
!411 = distinct !{!411, !29}
